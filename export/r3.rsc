# 2026-12-12 00:02:52 by RouterOS 7.24.6
# system id = lOcAQlbLZbF
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
/ip pool
add name=pool-laterano ranges=192.194.2.10-192.194.2.126
add name=pool-yan ranges=192.194.2.138-192.194.2.158
/ip dhcp-server
add address-pool=pool-laterano interface=ether4 lease-time=1h name=\
    dhcp-laterano
add address-pool=pool-yan interface=ether1 lease-time=1h name=dhcp-yan
/routing ospf instance
add name=ospf1 router-id=3.3.3.3
/routing ospf area
add instance=ospf1 name=backbone
/ip address
add address=192.194.2.129/27 comment="LAN SRV-Yan" interface=ether1 network=\
    192.194.2.128
add address=192.194.2.198/30 comment="Link R2-R3" interface=ether2 network=\
    192.194.2.196
add address=192.194.2.194/30 comment="Link R1-R3" interface=ether3 network=\
    192.194.2.192
add address=192.194.2.1/25 comment="LAN Laterano" interface=ether4 network=\
    192.194.2.0
add address=192.194.2.163/27 comment=Backbone interface=ether5 network=\
    192.194.2.160
/ip dhcp-server lease
add address=192.194.2.130 comment=SRV-Yan mac-address=02:42:FA:A2:E7:00 \
    server=dhcp-yan
/ip dhcp-server network
add address=192.194.2.0/25 comment="LAN Laterano" dns-server=192.194.2.130 \
    gateway=192.194.2.1
add address=192.194.2.128/27 comment="LAN Yan" dns-server=192.194.2.130 \
    gateway=192.194.2.129
/ip firewall filter
add action=accept chain=forward comment="F: established,related" \
    connection-state=established,related
add action=drop chain=forward comment="F: invalid" connection-state=invalid
add action=accept chain=forward comment="F: SRV-Yan DNS udp" dst-address=\
    192.194.2.130 dst-port=53 protocol=udp
add action=accept chain=forward comment="F: SRV-Yan DNS tcp, HTTP" \
    dst-address=192.194.2.130 dst-port=53,80 protocol=tcp
add action=accept chain=forward comment="F: SRV-Yan ICMP" dst-address=\
    192.194.2.130 protocol=icmp
add action=accept chain=forward comment="F: SRV-Yan SSH dari RhodesIsland" \
    dst-address=192.194.2.130 dst-port=22 protocol=tcp src-address=\
    192.194.0.0/24
add action=drop chain=forward comment="F: SRV-Yan lainnya" dst-address=\
    192.194.2.130 log=yes log-prefix=DROP-SRVYAN
/routing ospf interface-template
add area=backbone comment="link ke R2" interfaces=ether2 type=ptp
add area=backbone comment="link ke R1" interfaces=ether3 type=ptp
add area=backbone comment="LAN Yan" interfaces=ether1 passive
add area=backbone comment="LAN Laterano" interfaces=ether4 passive
add area=backbone comment=Backbone interfaces=ether5 passive
/system identity
set name=R3
