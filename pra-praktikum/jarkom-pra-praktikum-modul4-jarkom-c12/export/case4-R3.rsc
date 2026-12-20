# 2026-11-25 14:43:40 by RouterOS 7.24.6
# system id = 3vpUz1MWHlP
#
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no disabled=yes
set [ find default-name=ether3 ] disable-running-check=no disabled=yes
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
/routing ospf instance
add name=ospf1 router-id=3.3.3.3
/routing ospf area
add instance=ospf1 name=backbone
/ip address
add address=10.166.20.1/26 comment="LAN IF-106" interface=ether1 network=\
    10.166.20.0
add address=10.166.20.166/30 comment="link ke R2" interface=ether2 network=\
    10.166.20.164
add address=10.166.20.170/30 comment="link ke R1" interface=ether3 network=\
    10.166.20.168
add address=10.166.20.147/29 comment="Backbone A" interface=ether4 network=\
    10.166.20.144
add address=10.166.20.155/29 comment="Backbone B" interface=ether5 network=\
    10.166.20.152
/routing ospf interface-template
add area=backbone comment="link inter-router" interfaces=ether2,ether3 type=\
    ptp
add area=backbone comment=LAN interfaces=ether1 passive
add area=backbone comment="backbone ganda" interfaces=ether4,ether5
/system identity
set name=R3