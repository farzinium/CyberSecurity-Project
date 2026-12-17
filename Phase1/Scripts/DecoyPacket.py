from scapy.all import IP, TCP

packet = (
    IP(src="192.168.1.203", dst="192.168.1.199") /
    TCP(sport=45000, dport=8000, flags="S")
)

packet.show()
real_packet = (
    IP(src="192.168.1.197", dst="192.168.1.199") /
    TCP(sport=45000, dport=8000, flags="S")
)

real_packet.show()