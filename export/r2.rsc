# 2026-12-12 00:01:46 by RouterOS 7.24.6
# system id = 2QDTRYHPbmA
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
/ip pool
add name=pool-ursus ranges=192.194.1.10-192.194.1.254
/ip dhcp-server
add address-pool=pool-ursus interface=ether4 lease-time=1h name=dhcp-ursus
/routing ospf instance
add name=ospf1 router-id=2.2.2.2
/routing ospf area
add instance=ospf1 name=backbone
/ip address
add address=192.194.2.202/30 comment="Link R1-R2" interface=ether2 network=\
    192.194.2.200
add address=192.194.2.197/30 comment="Link R2-R3" interface=ether3 network=\
    192.194.2.196
add address=192.194.1.1/24 comment="LAN Ursus" interface=ether4 network=\
    192.194.1.0
add address=192.194.2.162/27 comment=Backbone interface=ether5 network=\
    192.194.2.160
/ip dhcp-server network
add address=192.194.1.0/24 comment="LAN Ursus" dns-server=192.194.2.130 \
    gateway=192.194.1.1
/ip firewall filter
add action=accept chain=forward comment="F: established,related" \
    connection-state=established,related
add action=drop chain=forward comment="F: invalid" connection-state=invalid
add action=accept chain=forward comment="F: Ursus DNS udp" dst-address=\
    192.194.2.130 dst-port=53 in-interface=ether4 protocol=udp
add action=accept chain=forward comment="F: Ursus DNS tcp, HTTP" dst-address=\
    192.194.2.130 dst-port=53,80 in-interface=ether4 protocol=tcp
add action=accept chain=forward comment="F: Ursus ICMP ke SRV-Yan" \
    dst-address=192.194.2.130 in-interface=ether4 protocol=icmp
add action=drop chain=forward comment="F: Ursus lainnya" in-interface=ether4 \
    log=yes log-prefix=DROP-URSUS
/routing ospf interface-template
add area=backbone comment="link ke R1" interfaces=ether2 type=ptp
add area=backbone comment="link ke R3" interfaces=ether3 type=ptp
add area=backbone comment="LAN Ursus" interfaces=ether4 passive
add area=backbone comment=Backbone interfaces=ether5 passive
/system identity
set name=R2
