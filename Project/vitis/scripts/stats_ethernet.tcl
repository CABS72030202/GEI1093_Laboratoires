# stats_ethernet.tcl - Compteurs Ethernet de la carte (GEM2, 0xFF0D0000) et du PC (Ethernet 5)
# pendant un ping, sans réinitialiser la carte.
connect
targets -set -nocase -filter {name =~ "*R5*#0"}
proc lire {off} { return [lindex [mrd -force -value [expr {0xFF0D0000 + $off}]] 0] }
set noms {0x108 "trames émises" 0x10C "diffusions émises" 0x158 "trames reçues" 0x15C "diffusions reçues"
          0x11C "sous-alimentations TX" 0x120 "collisions simples" 0x12C "collisions tardives" 0x134 "erreurs porteuse"
          0x190 "erreurs FCS" 0x198 "erreurs de symbole" 0x1A0 "manques de ressources RX" 0x1A4 "débordements RX"}
proc stats_pc {} {
    catch {exec powershell -NoProfile -Command "Get-NetAdapterStatistics -Name 'Ethernet 5' | Format-List ReceivedUnicastPackets,ReceivedBroadcastPackets,ReceivedDiscardedPackets,ReceivedPacketErrors,SentUnicastPackets,SentBroadcastPackets,OutboundDiscardedPackets,OutboundPacketErrors | Out-String"} s
    return [string trim $s]
}
puts [format "network_config = 0x%08x  network_status = 0x%08x" [lire 0x004] [lire 0x008]]
foreach {o n} $noms { lire $o }
puts "=== PC avant\n[stats_pc]"
catch {exec ping -n 10 192.168.1.10} s; puts "=== Ping\n$s"
puts "=== PC après\n[stats_pc]"
puts "=== Carte pendant le ping"
foreach {o n} $noms { puts [format "%-26s %u" $n [lire $o]] }
