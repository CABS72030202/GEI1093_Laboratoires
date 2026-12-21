# lire_phy.tcl - Lit l'état de la puce Ethernet KSZ9131 (lien, délais RGMII) sans rien modifier
source [file join [file dirname [info script]] phy_outils.tcl]
connect
targets -set -nocase -filter {name =~ "*R5*#0"}
puts "PHY : [phy_etat]  (TXDLL bit 12 = 0 : délai d'émission actif)"
ping_essai "après lancement"
