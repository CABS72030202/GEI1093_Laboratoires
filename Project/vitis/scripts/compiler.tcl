# compiler.tcl - Recompile les applications de l'espace créé par creer_espace.tcl
#   source .../compiler.tcl          (toutes)
#   set APPS {App_r5}; source ...    (seulement certaines)
# Si une compilation échoue, la sortie complète du compilateur (make) est affichée.
if {![info exists WS]} { set WS C:/vitis_ws_essai }
if {![info exists APPS]} { set APPS {App_r5 a53_meca r5_ctrl} }
setws $WS
# Chemin d'inclusion requis par App_r5 (voir creer_espace.tcl), ajouté s'il manque.
set lwip_inc [file join $WS Platform_R5 export Platform_R5 sw Platform_R5 freertos10_xilinx_domain bspinclude include lwip]
if {[lsearch $APPS App_r5] >= 0 && [string first $lwip_inc [app config -name App_r5 include-path]] < 0} {
    app config -name App_r5 include-path $lwip_inc
    puts "Chemin d'inclusion ajouté à App_r5 : $lwip_inc"
}
foreach a $APPS {
    puts "\n=== Compilation de $a"
    if {[catch {app build -name $a} err]} { puts "ERREUR : $err" }
    set elf [file join $WS $a Debug $a.elf]
    if {[file exists $elf]} {
        puts "OK : $elf"
    } else {
        puts "ECHEC : $elf absent. Sortie de make :"
        catch {exec make -C [file join $WS $a Debug] all 2>@1} sortie
        puts $sortie
    }
}
