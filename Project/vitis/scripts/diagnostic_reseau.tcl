# diagnostic_reseau.tcl - État de la liaison Ethernet côté PC (aucun changement de configuration)
# Carte réseau du PC reliée à la ZUBoard : celle qui a une adresse 192.168.1.x.
# Pour l'imposer : set CARTE_PC "Ethernet 5" avant le source.
if {![info exists CARTE_PC]} {
    catch {exec powershell -NoProfile -Command "(Get-NetIPAddress -AddressFamily IPv4 | Where-Object { \$_.IPAddress -like '192.168.1.*' } | Select-Object -First 1).InterfaceAlias"} CARTE_PC
    set CARTE_PC [string trim $CARTE_PC]
}
puts "Carte réseau du PC : $CARTE_PC"
proc cmd {titre args} { puts "=== $titre"; catch {exec {*}$args} s; puts $s }
cmd "Cartes réseau (état, vitesse)" powershell -NoProfile -Command "Get-NetAdapter -Name '$CARTE_PC' | Format-List Name,Status,LinkSpeed,FullDuplex,MediaConnectionState; Get-NetAdapterAdvancedProperty -Name '$CARTE_PC' | Format-Table -AutoSize DisplayName,DisplayValue | Out-String -Width 200"
cmd "Ping 192.168.1.10" ping -n 3 192.168.1.10
cmd "Table ARP" arp -a
cmd "Routes 192.168.1.x" route print 192.168.1.*
