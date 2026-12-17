# lancer_r5.tcl - a lancer dans XSCT apres chaque Run de Vitis
#   source C:/Users/yoyol/workspace/lancer_r5.tcl
#
# 1. Verifie si le R5 n. 1 traite ses interruptions (compteur de pas du R5
#    en memoire partagee, lu deux fois a 100 ms d'intervalle).
#      - S'il avance : le R5 fonctionne deja (TCM deja initialisees depuis la
#        mise sous tension). On NE le recharge PAS : l'arreter au milieu de
#        son interruption laisse l'IRQ 121 bloquee dans le GIC.
#      - S'il n'avance pas : le R5 est plante (data abort des TCM, ECC non
#        initialise). On initialise les TCM et on recharge r5_ctrl.elf.
# 2. Remet les statistiques a zero par la cible PSU (sans perturber l'A53).
# 3. Definit les commandes : etat, stats n, suivi n, wref w, tload t.
#
# Memoire partagee (sync_shared.h) : 0xFFFC0000 magic, +0x04 cmd_seq,
# +0x08 w_ref, +0x0C T_load, +0x10 stats A53, +0x40 stats R5 (steps en premier).

set ELF_R5 C:/Users/yoyol/workspace/r5_ctrl/Debug/r5_ctrl.elf

connect
targets -set -filter {name =~ "PSU"}

# --- 1. Etat du R5 -----------------------------------------------------------
set n1 [mrd -force -value 0xFFFC0040]
after 100
set n2 [mrd -force -value 0xFFFC0040]

if {$n2 != $n1} {
    puts "R5 : fonctionne deja ([expr {$n2 - $n1}] pas en 100 ms) -> pas de rechargement."
} else {
    puts "R5 : bloque (compteur de pas fige a $n1) -> initialisation des TCM et rechargement."
    targets -set -filter {name =~ "Cortex-R5 #1"}
    catch {stop}
    rst -processor
    mwr -force 0x0 0 0x4000
    mwr -force 0x20000 0 0x4000
    dow $ELF_R5
    con
    after 2000
    targets -set -filter {name =~ "PSU"}
    set n1 [mrd -force -value 0xFFFC0040]
    after 100
    set n2 [mrd -force -value 0xFFFC0040]
    if {$n2 != $n1} {
        puts "R5 : relance, il fonctionne ([expr {$n2 - $n1}] pas en 100 ms)."
    } else {
        puts "ATTENTION : le R5 ne traite toujours pas ses interruptions."
        puts "            Relance tout depuis Vitis (Run, Reset entire system)."
    }
}

# --- 2. Statistiques a zero (cible PSU) ---------------------------------------
mwr -force 0xFFFC0010 {0 0 0 0 0xFFFFFFFF 0 0}
mwr -force 0xFFFC0030 {0 0 0 0}
mwr -force 0xFFFC0040 {0 0 0 0 0xFFFFFFFF 0 0}
mwr -force 0xFFFC0060 {0 0 0 0}

# --- 3. Commandes ---------------------------------------------------------------
# Conversions : Q16.16 signe -> reel, et 32 bits -> float
proc q16 {x} { if {$x >= 0x80000000} {set x [expr {$x - 0x100000000}]}; return [expr {$x / 65536.0}] }
proc f32 {x} { binary scan [binary format i $x] f v; return $v }

# etat : un instantane des registres de sync_core (IA, IL, VC, WM en Q16.16 ; WL en float)
proc etat {} { set a [mrd -force -value 0xA0010020 3]; set b [mrd -force -value 0xA0010030 2]; puts [format "ia=%7.2f A | iL=%7.2f A | vC=%7.2f V | wm=%7.2f rad/s | wL=%7.2f rad/s" [q16 [lindex $a 0]] [q16 [lindex $a 1]] [q16 [lindex $a 2]] [q16 [lindex $b 0]] [f32 [lindex $b 1]]] }

# stats n : moyenne, minimum et maximum sur n instantanes espaces de 20 ms
proc stats {n} { foreach k {ia iL vC wL} {set s($k) 0.0; set mn($k) 1e9; set mx($k) -1e9}; for {set i 0} {$i < $n} {incr i} { set a [mrd -force -value 0xA0010020 3]; set b [mrd -force -value 0xA0010030 2]; set v(ia) [q16 [lindex $a 0]]; set v(iL) [q16 [lindex $a 1]]; set v(vC) [q16 [lindex $a 2]]; set v(wL) [f32 [lindex $b 1]]; foreach k {ia iL vC wL} { set s($k) [expr {$s($k)+$v($k)}]; if {$v($k)<$mn($k)} {set mn($k) $v($k)}; if {$v($k)>$mx($k)} {set mx($k) $v($k)} }; after 20 }; foreach k {ia iL vC wL} { puts [format "%-3s moy %8.2f  min %8.2f  max %8.2f" $k [expr {$s($k)/$n}] $mn($k) $mx($k)] } }

# suivi n : n instantanes espaces d'environ 50 ms, avec le temps ecoule (horloge du PC)
proc suivi {n} { set t0 [clock milliseconds]; for {set i 0} {$i < $n} {incr i} { puts -nonewline [format "t=%5.2f s | " [expr {([clock milliseconds]-$t0)/1000.0}]]; etat; after 50 } }

# Consignes (memoire partagee en OCM)
proc wref {w} { set b [binary format f $w]; binary scan $b i x; mwr -force 0xFFFC0008 [expr {$x & 0xFFFFFFFF}]; puts "w_ref = $w rad/s" }
proc tload {t} { set b [binary format f $t]; binary scan $b i x; mwr -force 0xFFFC000C [expr {$x & 0xFFFFFFFF}]; puts "T_load = $t N.m" }

puts "Pret : statistiques a zero. Commandes : etat, stats 200, suivi 80, wref 100, tload 10"
