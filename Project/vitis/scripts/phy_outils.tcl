# phy_outils.tcl - Accès MDIO à la puce Ethernet KSZ9131 (adresse 7) via le GEM2, et ping de test.
set GEM 0xFF0D0000
set PHY 7
proc attendre {} { global GEM; for {set i 0} {$i < 1000} {incr i} { if {[lindex [mrd -force -value [expr {$GEM+8}]] 0] & 4} return } }
proc lire {reg} { global GEM PHY; attendre
    mwr -force [expr {$GEM+0x34}] [expr {(1<<30)|(2<<28)|($PHY<<23)|($reg<<18)|(2<<16)}]; attendre
    return [expr {[lindex [mrd -force -value [expr {$GEM+0x34}]] 0] & 0xFFFF}] }
proc ecrire {reg val} { global GEM PHY; attendre
    mwr -force [expr {$GEM+0x34}] [expr {(1<<30)|(1<<28)|($PHY<<23)|($reg<<18)|(2<<16)|($val & 0xFFFF)}]; attendre }
proc mmd_lire {dev reg} { ecrire 13 $dev; ecrire 14 $reg; ecrire 13 [expr {0x4000|$dev}]; return [lire 14] }
proc mmd_ecrire {dev reg val} { ecrire 13 $dev; ecrire 14 $reg; ecrire 13 [expr {0x4000|$dev}]; ecrire 14 $val }
proc phy_etat {} { return [format "BMSR=%04x R31=%04x RXDLL=%04x TXDLL=%04x" [lire 1] [lire 31] [mmd_lire 2 76] [mmd_lire 2 77]] }
proc phy_delais_on {} { foreach r {76 77} { mmd_ecrire 2 $r [expr {[mmd_lire 2 $r] & ~0x1000}] } }
proc compteurs {} { global GEM; return [format "émises %u, reçues %u, sous-alim. TX %u" \
    [lindex [mrd -force -value [expr {$GEM+0x108}]] 0] [lindex [mrd -force -value [expr {$GEM+0x158}]] 0] [lindex [mrd -force -value [expr {$GEM+0x134}]] 0]] }
proc ping_essai {titre} { compteurs; catch {exec ping -n 6 192.168.1.10} s; set n ?
    regexp {Received = (\d+)} $s -> n; puts "=== Ping $titre : réponses $n/6 ; carte : [compteurs]" }
