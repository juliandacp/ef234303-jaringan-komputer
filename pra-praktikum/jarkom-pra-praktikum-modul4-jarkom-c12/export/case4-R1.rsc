# 2026-11-25 14:40:31 by RouterOS 7.24.6
# system id = fmAfmdIebXB
#
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no disabled=yes
set [ find default-name=ether3 ] disable-running-check=no disabled=yes
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
/routing ospf instance
add name=ospf1 router-id=1.1.1.1
/routing ospf area
add instance=ospf1 name=backbone
/ip address
add address=10.166.20.129/28 comment="LAN Ruang Dosen" interface=ether1 \
    network=10.166.20.128
add address=10.166.20.161/30 comment="link ke R2" interface=ether2 network=\
    10.166.20.160
add address=10.166.20.169/30 comment="link ke R3" interface=ether3 network=\
    10.166.20.168
add address=10.166.20.145/29 comment="Backbone A" interface=ether4 network=\
    10.166.20.144
add address=10.166.20.153/29 comment="Backbone B" interface=ether5 network=\
    10.166.20.152
/routing ospf interface-template
add area=backbone comment="link inter-router" interfaces=ether2,ether3 type=\
    ptp
add area=backbone comment=LAN interfaces=ether1 passive
add area=backbone comment="backbone ganda" interfaces=ether4,ether5 priority=\
    0
/system identity
set name=R1
/system keymat-provider
add disabled=yes key-size=0 name=default qkd-cache-size=0 qkd-certificate=*0 \
    type=qkd