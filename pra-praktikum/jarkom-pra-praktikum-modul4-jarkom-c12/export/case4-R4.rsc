# 2026-11-25 14:44:11 by RouterOS 7.24.6
# system id = 38VcheTRZ1E
#
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
/routing ospf instance
add name=ospf1 router-id=4.4.4.4
/routing ospf area
add instance=ospf1 name=backbone
/ip address
add address=10.166.20.193/26 comment="LAN Ruang Baca" interface=ether1 \
    network=10.166.20.192
add address=10.166.20.148/29 comment="Backbone A" interface=ether4 network=\
    10.166.20.144
add address=10.166.20.156/29 comment="Backbone B" interface=ether5 network=\
    10.166.20.152
/routing ospf interface-template
add area=backbone comment="backbone ganda" interfaces=ether4,ether5
add area=backbone comment=LAN interfaces=ether1 passive
/system identity
set name=R4