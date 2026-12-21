# diagnostic_reseau.tcl - État de la liaison Ethernet côté PC (aucun changement de configuration)
proc cmd {titre args} { puts "=== $titre"; catch {exec {*}$args} s; puts $s }
cmd "Cartes réseau (état, vitesse)" powershell -NoProfile -Command "Get-NetAdapter -Name 'Ethernet 5' | Format-List Name,Status,LinkSpeed,FullDuplex,MediaConnectionState; Get-NetAdapterAdvancedProperty -Name 'Ethernet 5' | Format-Table -AutoSize DisplayName,DisplayValue | Out-String -Width 200"
cmd "Ping 192.168.1.10" ping -n 3 192.168.1.10
cmd "Table ARP" arp -a
cmd "Routes 192.168.1.x" route print 192.168.1.*
