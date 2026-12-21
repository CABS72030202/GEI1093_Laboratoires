# stats_ethernet.tcl - Compteurs Ethernet de la carte (GEM2, 0xFF0D0000) et de la carte réseau du PC
# pendant un ping, sans réinitialiser la carte.
# Carte réseau du PC reliée à la ZUBoard : celle qui a une adresse 192.168.1.x.
# Pour l'imposer : set CARTE_PC "Ethernet 5" avant le source.
if {![info exists CARTE_PC]} {
    catch {exec powershell -NoProfile -Command "(Get-NetIPAddress -AddressFamily IPv4 | Where-Object { \$_.IPAddress -like '192.168.1.*' } | Select-Object -First 1).InterfaceAlias"} CARTE_PC
    set CARTE_PC [string trim $CARTE_PC]
}
puts "Carte réseau du PC : $CARTE_PC"
connect
targets -set -nocase -filter {name =~ "*R5*#0"}
proc lire {off} { return [lindex [mrd -force -value [expr {0xFF0D0000 + $off}]] 0] }
set noms {0x108 "trames émises" 0x10C "diffusions émises" 0x158 "trames reçues" 0x15C "diffusions reçues"
          0x134 "sous-alimentations TX" 0x138 "collisions simples" 0x144 "collisions tardives" 0x14C "erreurs porteuse"
          0x190 "erreurs FCS" 0x198 "erreurs de symbole" 0x1A0 "manques de ressources RX" 0x1A4 "débordements RX"}
proc stats_pc {} {
    global CARTE_PC
    catch {exec powershell -NoProfile -Command "Get-NetAdapterStatistics -Name '$CARTE_PC' | Format-List ReceivedUnicastPackets,ReceivedBroadcastPackets,ReceivedDiscardedPackets,ReceivedPacketErrors,SentUnicastPackets,SentBroadcastPackets,OutboundDiscardedPackets,OutboundPacketErrors | Out-String"} s
    return [string trim $s]
}
puts [format "network_config = 0x%08x  network_status = 0x%08x" [lire 0x004] [lire 0x008]]
foreach {o n} $noms { lire $o }
puts "=== PC avant\n[stats_pc]"
catch {exec ping -n 10 192.168.1.10} s; puts "=== Ping\n$s"
puts "=== PC après\n[stats_pc]"
puts "=== Carte pendant le ping"
foreach {o n} $noms { puts [format "%-26s %u" $n [lire $o]] }
