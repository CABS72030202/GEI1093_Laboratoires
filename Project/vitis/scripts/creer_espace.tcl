# creer_espace.tcl - Crée l'espace de travail Vitis complet du projet (XSCT, Vitis 2022.2)
#
#   Dans Vitis : Xilinx > XSCT Console, puis
#     source C:/chemin/vers/Project/vitis/scripts/creer_espace.tcl
#   Pour choisir un autre dossier : set WS C:/mon_ws   avant le source.
#
# Crée, à partir du .xsa d'intégration :
#   Platform_R5   (psu_cortexr5_0, FreeRTOS + lwIP)  -> App_r5    (partie 3)
#   Platform_A53  (psu_cortexa53_0, standalone)      -> a53_meca  (parties 1 et 2)
#   Platform_R5_1 (psu_cortexr5_1, standalone)       -> r5_ctrl   (parties 1 et 2)
# avec les réglages de BSP de vitis/README.md et SYNC_TEST_MODE=0, puis compile tout.

set SCRIPTS [file dirname [file normalize [info script]]]
set PROJET  [file normalize [file join $SCRIPTS .. ..]]
set XSA     [file join $PROJET "Env Claude" INTEGRATION Zuboard_Vivado design_1_wrapper.xsa]
set P1      [file join $PROJET "Env Claude" "0_PARTIE 1"]
if {![info exists WS]} { set WS C:/vitis_ws_essai }

proc etape {msg} { puts "\n=== $msg" }
proc copier {fichiers dest} {
    foreach f $fichiers { file copy -force $f $dest; puts "  copie : [file tail $f]" }
}

etape "Espace de travail : $WS"
file mkdir $WS
setws $WS

# ---------------------------------------------------------------- R5 n° 0
etape "Platform_R5 (psu_cortexr5_0, FreeRTOS + lwIP)"
platform create -name Platform_R5 -hw $XSA -proc psu_cortexr5_0 -os freertos10_xilinx -out $WS -no-boot-bsp
platform write
bsp setlib -name lwip211
bsp config api_mode SOCKET_API
bsp config phy_link_speed CONFIG_LINKSPEED100
bsp write
platform generate

etape "App_r5 (modèle FreeRTOS lwIP Echo Server, puis sources du dépôt)"
app create -name App_r5 -platform Platform_R5 -template {FreeRTOS lwIP Echo Server} -lang c
copier [glob -directory [file join $PROJET vitis App_r5] *.c *.h *.ld] [file join $WS App_r5 src]
# main.c inclut netif/xemacpsif.h, dont xpqueue.h inclut "debug.h" : ce fichier est dans include/lwip.
app config -name App_r5 include-path [file join $WS Platform_R5 export Platform_R5 sw Platform_R5 freertos10_xilinx_domain bspinclude include lwip]
app config -name App_r5 libraries m
# Le modèle peut avoir remis ses propres réglages : on réapplique la vitesse du lien.
platform active Platform_R5
bsp config phy_link_speed CONFIG_LINKSPEED100
bsp write
platform generate

# ---------------------------------------------------------------- A53
etape "Platform_A53 (psu_cortexa53_0, standalone)"
platform create -name Platform_A53 -hw $XSA -proc psu_cortexa53_0 -os standalone -out $WS -no-boot-bsp
platform write
platform generate

etape "a53_meca"
app create -name a53_meca -platform Platform_A53 -template {Empty Application(C)} -lang c
copier [glob -directory [file join $P1 1_2_ModeleMec a53] *.c *.h] [file join $WS a53_meca src]
copier [list [file join $PROJET vitis a53_meca src sync_shared.h] [file join $PROJET vitis a53_meca src lscript.ld]] [file join $WS a53_meca src]
app config -name a53_meca define-compiler-symbols SYNC_TEST_MODE=0
app config -name a53_meca libraries m

# ---------------------------------------------------------------- R5 n° 1
etape "Platform_R5_1 (psu_cortexr5_1, standalone, USE_AMP=1)"
platform create -name Platform_R5_1 -hw $XSA -proc psu_cortexr5_1 -os standalone -out $WS -no-boot-bsp
platform write
bsp config -append extra_compiler_flags "-DUSE_AMP=1"
bsp write
platform generate

etape "r5_ctrl"
app create -name r5_ctrl -platform Platform_R5_1 -template {Empty Application(C)} -lang c
copier [glob -directory [file join $P1 1_3_ModeleControle r5] *.c *.h] [file join $WS r5_ctrl src]
copier [list [file join $PROJET vitis r5_ctrl src sync_shared.h] [file join $PROJET vitis r5_ctrl src lscript.ld]] [file join $WS r5_ctrl src]
app config -name r5_ctrl define-compiler-symbols SYNC_TEST_MODE=0
app config -name r5_ctrl libraries m

# ---------------------------------------------------------------- Compilation
foreach a {App_r5 a53_meca r5_ctrl} {
    etape "Compilation de $a"
    app build -name $a
}
etape "Terminé. Pour lancer la carte : source [file join $SCRIPTS lancer_essai.tcl]"
