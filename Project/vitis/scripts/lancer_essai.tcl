# lancer_essai.tcl - Lance les trois cœurs sur la ZUBoard par JTAG (XSCT, Vitis 2022.2)
#
#   source C:/chemin/vers/Project/vitis/scripts/lancer_essai.tcl
#   (même valeur de WS que pour creer_espace.tcl)
#
# Séquence reprise du script de débogage généré par Vitis pour l'exemple du cours :
# reset, bitstream, psu_init, mode split des R5, initialisation des TCM (ECC),
# puis R5 n° 0 (App_r5), A53 (a53_meca) et R5 n° 1 (r5_ctrl), dans cet ordre.

if {![info exists WS]} { set WS C:/vitis_ws_essai }
set HW [file join $WS Platform_A53 hw]

connect
# hw_server vient peut-être de démarrer : on attend que la carte apparaisse (jusqu'à 20 s).
for {set i 0} {$i < 20} {incr i} {
    if {![catch {targets -filter {name =~ "APU*"}} t] && $t ne ""} { break }
    after 1000
}
puts "Cibles JTAG :\n[targets]"
source [file join $::env(XILINX_VITIS) scripts vitis util zynqmp_utils.tcl]
source [file join $::env(XILINX_VITIS) scripts vitis util fsbl.tcl]

targets -set -nocase -filter {name =~ "APU*"}
rst -system
after 3000

targets -set -nocase -filter {name =~ "*PL*"}
fpga -file [file join $HW design_1_wrapper.bit]

targets -set -nocase -filter {name =~ "APU*"}
loadhw -hw [file join $HW design_1_wrapper.xsa] -mem-ranges [list {0x80000000 0xbfffffff} {0x400000000 0x5ffffffff} {0x1000000000 0x7fffffffff}] -regs
configparams force-mem-access 1
source [file join $HW psu_init.tcl]
psu_init
after 1000
psu_ps_pl_isolation_removal
after 1000
psu_ps_pl_reset_config
# psu_protection volontairement omis : les protections XMPU/XPPU bloquaient le DMA Ethernet (comme dans un lancement Vitis par défaut)

# Les deux R5 en mode séparé (split). Leurs TCM sont initialisées au lancement (voir lancer).
if {[catch {enable_split_mode} err]} { puts "ATTENTION : mode split non activé : $err" }


# Méthode validée par la partie 1 (lancer_r5.tcl) : on remet les TCM du R5 à zéro
# depuis le R5 lui-même (ATCM à 0x0, BTCM à 0x20000, 64 Ko chacune), ce qui initialise
# leur ECC. XFsbl_TcmInit bloquait sur les TCM du R5 n° 1.
proc lancer {filtre elf {tcm 0}} {
    targets -set -nocase -filter "name =~ \"$filtre\""
    rst -processor
    if {$tcm} {
        mwr -force 0x0 0 0x4000
        mwr -force 0x20000 0 0x4000
    }
    dow $elf
    con
    puts "Lancé : [file tail $elf]"
    after 500
}
# Console série ouverte avant le lancement, pour garder les messages de démarrage
# (état du PHY et adresse IP du R5 n° 0). set COM COMxx avant le source pour un autre port.
if {![info exists COM]} { set COM COM15 }
set console ""
if {[catch {
    set console [open "\\\\.\\$COM" r+]
    fconfigure $console -mode 115200,n,8,1 -blocking 0 -translation auto -buffering none
} err]} { puts "Console série $COM indisponible : $err"; set console "" }
lancer "*R5*#0"  [file join $WS App_r5   Debug App_r5.elf] 1
lancer "*A53*#0" [file join $WS a53_meca Debug a53_meca.elf]
lancer "*R5*#1"  [file join $WS r5_ctrl  Debug r5_ctrl.elf] 1
configparams force-mem-access 0

if {$console ne ""} {
    puts "=== Console série $COM (15 s après le lancement)"
    set fin [expr {[clock milliseconds] + 15000}]
    while {[clock milliseconds] < $fin} {
        if {[catch {read $console} d]} { puts "(lecture de la console interrompue : $d)"; break }
        if {$d ne ""} { puts -nonewline $d }
        after 50
    }
    close $console
    puts "\n=== Fin de la console"
}

# Vérification : le compteur de pas de l'A53 et du R5 n° 1 doit avancer (mémoire partagée).
targets -set -nocase -filter {name =~ "PSU"}
after 2000
set a1 [mrd -force -value 0xFFFC0010]; set r1 [mrd -force -value 0xFFFC0040]
after 1000
set a2 [mrd -force -value 0xFFFC0010]; set r2 [mrd -force -value 0xFFFC0040]
puts "Pas en 1 s : A53 [expr {$a2 - $a1}], R5 n° 1 [expr {$r2 - $r1}] (environ 100 000 attendus)"

# Vérification du réseau : la carte (lwIP) doit répondre au ping après quelques secondes.
after 5000
catch {exec ping -n 3 192.168.1.10} sortie
if {[string match "*TTL=*" $sortie]} { puts "Ping 192.168.1.10 : OK\n$sortie" } else { puts "Ping 192.168.1.10 : ECHEC (la carte ne répond pas)\n$sortie" }
