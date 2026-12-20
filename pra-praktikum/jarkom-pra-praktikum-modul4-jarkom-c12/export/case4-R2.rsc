# 2026-11-25 14:43:01 by RouterOS 7.24.6
# system id = YujsC2nEOUA
#
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no disabled=yes
set [ find default-name=ether3 ] disable-running-check=no disabled=yes
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
/routing ospf instance
add name=ospf1 router-id=2.2.2.2
/routing ospf area
add instance=ospf1 name=backbone
/ip address
add address=10.166.20.65/26 comment="LAN IF-105" interface=ether1 network=\
    10.166.20.64
add address=10.166.20.162/30 comment="link ke R1" interface=ether2 network=\
    10.166.20.160
add address=10.166.20.165/30 comment="link ke R3" interface=ether3 network=\
    10.166.20.164
add address=10.166.20.146/29 comment="Backbone A" interface=ether4 network=\
    10.166.20.144
add address=10.166.20.154/29 comment="Backbone B" interface=ether5 network=\
    10.166.20.152
/routing ospf interface-template
add area=backbone comment="link inter-router" interfaces=ether2,ether3 type=\
    ptp
add area=backbone comment=LAN interfaces=ether1 passive
add area=backbone comment="backbone ganda" interfaces=ether4,ether5
/system identity
set name=R2