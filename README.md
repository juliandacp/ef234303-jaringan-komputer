# Command Praktikum Final - 192.194

## Pembagian Subnet

| Segmen        | Kebutuhan Host | Prefix | Network Address | Broadcast Address | Pool DHCP                     |
| ------------- | -------------- | ------ | --------------- | ----------------- | ----------------------------- |
| RhodeIsland   | 220            | /24    | 192.194.0.0     | 192.194.0.255     | 192.194.0.10 - 192.194.0.254  |
| Ursus         | 150            | /24    | 192.194.1.0     | 192.194.1.255     | 192.194.1.10 - 192.194.1.254  |
| Laterano      | 75             | /25    | 192.194.2.0     | 192.194.2.127     | 192.194.2.10 - 192.194.2.126  |
| Yan           | 20             | /27    | 192.194.2.128   | 192.194.2.159     | 192.194.2.138 - 192.194.2.158 |
| Backbone      | >= 16          | /27    | 192.194.2.160   | 192.194.2.191     | -                             |
| Link R1-R3    | 2              | /30    | 192.194.2.192   | 192.194.2.195     | -                             |
| Link R2-R3    | 2              | /30    | 192.194.2.196   | 192.194.2.199     | -                             |
| Link R1-R2    | 2              | /30    | 192.194.2.200   | 192.194.2.203     | -                             |

---

## A1 (Identitas Router)

```
/ip dhcp-client remove [find]
/system identity set name=R3
/interface print
```

## A2 & A3 (IP Address)

```
#R1
/ip address
add address=192.194.0.1/24 interface=ether1 comment="LAN RhodesIsland"
add address=192.194.2.201/30 interface=ether2 comment="Link R1-R2"
add address=192.194.2.193/30 interface=ether3 comment="Link R1-R3"
add address=192.194.2.161/27 interface=ether5 comment="Backbone"
```

```
#R2
/ip address
add address=192.194.2.202/30 interface=ether2 comment="Link R1-R2"
add address=192.194.2.197/30 interface=ether3 comment="Link R2-R3"
add address=192.194.1.1/24 interface=ether4 comment="LAN Ursus"
add address=192.194.2.162/27 interface=ether5 comment="Backbone"
```

```
#R3
/ip address
add address=192.194.2.129/27 interface=ether1 comment="LAN SRV-Yan"
add address=192.194.2.198/30 interface=ether2 comment="Link R2-R3"
add address=192.194.2.194/30 interface=ether3 comment="Link R1-R3"
add address=192.194.2.1/25 interface=ether4 comment="LAN Laterano"
add address=192.194.2.163/27 interface=ether5 comment="Backbone"
```

### Tes Ping

```
#R1
/ping 192.194.2.162 count=3
/ping 192.194.2.163 count=3
```

```
#R2
/ping 192.194.2.162 count=3
/ping 192.194.2.163 count=3
```

```
#R3
/ping 192.194.2.161 count=3
/ping 192.194.2.162 count=3
```

## A4 (DHCP Server & Static Lease SRV-Yan)

```
#R1
/ip pool add name=pool-rhodes ranges=192.194.0.10-192.194.0.254
/ip dhcp-server add name=dhcp-rhodes interface=ether1 address-pool=pool-rhodes lease-time=1h disabled=no
/ip dhcp-server network add address=192.194.0.0/24 gateway=192.194.0.1 comment="LAN RhodesIsland"
```

```
#R2
/ip pool add name=pool-ursus ranges=192.194.1.10-192.194.1.254
/ip dhcp-server add name=dhcp-ursus interface=ether4 address-pool=pool-ursus lease-time=1h disabled=no
/ip dhcp-server network add address=192.194.1.0/24 gateway=192.194.1.1 comment="LAN Ursus"
```

```
#R3
/ip pool add name=pool-laterano ranges=192.194.2.10-192.194.2.126
/ip dhcp-server add name=dhcp-laterano interface=ether4 address-pool=pool-laterano lease-time=1h disabled=no
/ip dhcp-server network add address=192.194.2.0/25 gateway=192.194.2.1 comment="LAN Laterano"

/ip pool add name=pool-yan ranges=192.194.2.138-192.194.2.158
/ip dhcp-server add name=dhcp-yan interface=ether1 address-pool=pool-yan lease-time=1h disabled=no
/ip dhcp-server network add address=192.194.2.128/27 gateway=192.194.2.129 comment="LAN Yan"
```

```
#SRV-Yan
ip link show eth0 -> 02:42:fa:a2:e7:00
```

```
#R3
/ip dhcp-server lease add address=192.194.2.130 mac-address=02:42:fa:a2:e7:00 server=dhcp-yan comment="SRV-Yan"
```

```
#Semua Client
ip addr flush dev eth0
udhcpc -i eth0
ip -br addr; ip route
```

## A5 & A6 (Dynamic Routing OSPF & Verifikasi Ping Antar-Client)

```
#R1
/routing ospf instance add name=ospf1 version=2 router-id=1.1.1.1
/routing ospf area add name=backbone area-id=0.0.0.0 instance=ospf1
/routing ospf interface-template
add area=backbone interfaces=ether2 type=ptp comment="link ke R2"
add area=backbone interfaces=ether3 type=ptp comment="link ke R3"
add area=backbone interfaces=ether1 passive comment="LAN RhodesIsland"
add area=backbone interfaces=ether5 passive comment="Backbone"
```

```
#R2
/routing ospf instance add name=ospf1 version=2 router-id=2.2.2.2
/routing ospf area add name=backbone area-id=0.0.0.0 instance=ospf1
/routing ospf interface-template
add area=backbone interfaces=ether2 type=ptp comment="link ke R1"
add area=backbone interfaces=ether3 type=ptp comment="link ke R3"
add area=backbone interfaces=ether4 passive comment="LAN Ursus"
add area=backbone interfaces=ether5 passive comment="Backbone"
```

```
#R3
/routing ospf instance add name=ospf1 version=2 router-id=3.3.3.3
/routing ospf area add name=backbone area-id=0.0.0.0 instance=ospf1
/routing ospf interface-template
add area=backbone interfaces=ether2 type=ptp comment="link ke R2"
add area=backbone interfaces=ether3 type=ptp comment="link ke R1"
add area=backbone interfaces=ether1 passive comment="LAN Yan"
add area=backbone interfaces=ether4 passive comment="LAN Laterano"
add area=backbone interfaces=ether5 passive comment="Backbone"
```

### Verifikasi

```
/routing ospf neighbor print
/ip route print where ospf
```

### Tes Ping

```
ping -c 3 192.194.2.130
```

## A7 (Uplink NAT1 pada R1 & Redistribusi Default Route OSPF)

```
#R1
/ip dhcp-client
add interface=ether4 disabled=no comment="uplink ke Node NAT"
/ip dhcp-client print
/ip route print where dst-address=0.0.0.0/0
/ip firewall nat
add chain=srcnat out-interface=ether4 action=masquerade comment="NAT internet via ether4"
/routing ospf instance
set [find name=ospf1] originate-default=if-installed
```

```
#R2 & R3
/ip route print where dst-address=0.0.0.0/0
```

```
#SRV-Yan
ping -c 3 8.8.8.8
```

## A8 (Konfigurasi DNS & HTTP di SRV-Yan)

```
echo "nameserver 8.8.8.8" > /etc/resolv.conf
apk update
apk add nginx bind
```

```
cat << 'EOF' > /root/named.conf
options {
    directory "/root";
    pid-file "/root/named.pid";
    listen-on { any; };
    listen-on-v6 { none; };
    allow-query { any; };
    allow-transfer { none; };
    forwarders { 1.1.1.1; 8.8.8.8; };
    recursion yes;
};
zone "netics.org" {
    type master;
    file "/root/db.netics.org";
};
EOF
```

```
cat << 'EOF' > /root/db.netics.org
$TTL 86400
@ IN SOA ns1.netics.org. admin.netics.org. (
    1 ; serial
    3600 ; refresh
    1800 ; retry
    604800 ; expire
    86400 ) ; minimum
    IN NS ns1.netics.org.
ns1 IN A 192.194.2.130
www IN A 192.194.2.130
EOF
```

```
named-checkconf /root/named.conf
named-checkzone netics.org /root/db.netics.org
named -c /root/named.conf
```

```
cat << 'EOF' > /root/index.html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>www.netics.org</title>
    <style>
        * {
            box-sizing: border-box;
        }
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            color: #1e293b;
        }
        .container {
            max-width: 600px;
            margin: 20px;
            padding: 45px 35px;
            text-align: center;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        }
        h1 {
            margin-bottom: 15px;
            color: #2563eb;
            font-size: 2rem;
        }
        p {
            color: #64748b;
            line-height: 1.7;
        }
        .message {
            margin: 25px 0;
            font-size: 1.1rem;
            color: #334155;
        }
        .footer {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #e2e8f0;
            font-size: 0.9rem;
        }
        .highlight {
            font-weight: bold;
            color: #2563eb;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Selamat! </h1>
        <p class="message">
            Sudah berhasil menamatkan
            <span class="highlight">Praktikum Jarkom</span>!
        </p>
        <div class="footer">
            <p>
                Hosted on <span class="highlight">SRV-Yan</span><br>
                <span class="highlight">C02</span>
            </p>
        </div>
    </div>
</body>
</html>
EOF
```

```
cat << 'EOF' > /root/nginx.conf
worker_processes 1;
pid /root/nginx.pid;
error_log /root/error.log;
events {
    worker_connections 1024;
}
http {
    default_type text/html;
    access_log /root/access.log;
    server {
        listen 80;
        server_name www.netics.org;
        root /root;
        index index.html;
    }
}
EOF
```

```
nginx -c /root/nginx.conf
chmod +x /root
chmod +x /root/index.html
```

### Verifikasi

```
nslookup www.netics.org 192.194.2.130
curl http://192.194.2.130
```

## A9 (Distribusi DNS Server ke Seluruh LAN via DHCP)

```
#R1, R2, dan R3
/ip dhcp-server network set [find] dns-server=192.194.2.130
/ip dhcp-server network print
```

```
#Semua Client
ip addr flush dev eth0
udhcpc -i eth0 -q
cat /etc/resolv.conf
nslookup www.netics.org
curl http://www.netics.org
```

## A10 (Firewall Filter)

```
#R3
/ip firewall filter
add chain=forward connection-state=established,related action=accept comment="F: established,related"
add chain=forward connection-state=invalid action=drop comment="F: invalid"
add chain=forward dst-address=192.194.2.130 protocol=udp dst-port=53 action=accept comment="F: SRV-Yan DNS udp"
add chain=forward dst-address=192.194.2.130 protocol=tcp dst-port=53,80 action=accept comment="F: SRV-Yan DNS tcp, HTTP"
add chain=forward dst-address=192.194.2.130 protocol=icmp action=accept comment="F: SRV-Yan ICMP"
add chain=forward src-address=192.194.0.0/24 dst-address=192.194.2.130 protocol=tcp dst-port=22 action=accept comment="F: SRV-Yan SSH dari RhodesIsland"
add chain=forward dst-address=192.194.2.130 action=drop log=yes log-prefix="DROP-SRVYAN" comment="F: SRV-Yan lainnya"
```

```
#R2
/ip firewall filter
add chain=forward connection-state=established,related action=accept comment="F: established,related"
add chain=forward connection-state=invalid action=drop comment="F: invalid"
add chain=forward in-interface=ether4 dst-address=192.194.2.130 protocol=udp dst-port=53 action=accept comment="F: Ursus DNS udp"
add chain=forward in-interface=ether4 dst-address=192.194.2.130 protocol=tcp dst-port=53,80 action=accept comment="F: Ursus DNS tcp, HTTP"
add chain=forward in-interface=ether4 dst-address=192.194.2.130 protocol=icmp action=accept comment="F: Ursus ICMP ke SRV-Yan"
add chain=forward in-interface=ether4 action=drop log=yes log-prefix="DROP-URSUS" comment="F: Ursus lainnya"
```

```
#SRV-Yan
apk add openssh-server
ssh-keygen -A
cp /etc/ssh/ssh_host_*_key /etc/ssh/ssh_host_*_key.pub /root/
cat > /root/sshd_config << 'EOF'
Port 22
ListenAddress 0.0.0.0
HostKey /root/ssh_host_rsa_key
HostKey /root/ssh_host_ed25519_key
PidFile /root/sshd.pid
PermitRootLogin yes
PasswordAuthentication yes
EOF
echo "nameserver 8.8.8.8" > /etc/resolv.conf
apk update
apk del openssh-client openssh-client-default openssh-client-common
apk add openssh-server openssh-client
ssh-keygen -A
cp /etc/ssh/ssh_host_*_key /etc/ssh/ssh_host_*_key.pub /root/
passwd root
/usr/sbin/sshd -f /root/sshd_config
```

### Uji Policy Firewall & Cek Log

- Dari RhodesIsland: `ssh root@192.194.2.130` (harus berhasil), `ping 192.194.1.x` ke Ursus (harus berhasil).
- Dari Laterano: `ssh root@192.194.2.130` (harus gagal/timeout), `ping 192.194.1.x` ke Ursus (harus berhasil).
- Dari Ursus: `curl http://www.netics.org` (harus berhasil), `ping 192.194.0.x` ke RhodesIsland atau `ping 8.8.8.8` (harus gagal/timeout).

```
#R2
/log print where message~"DROP-URSUS"
/ip firewall filter print stats
```

```
#R3
/log print where message~"DROP-SRVYAN"
/ip firewall filter print stats
```

## A11 (Backup Biner & Export Script)

```
#R1
/system backup save name=R1-backup
/export file=R1-config
```

```
#R2
/system backup save name=R2-backup
/export file=R2-config
```

```
#R3
/system backup save name=R3-backup
/export file=R3-config
```

### Verifikasi File Tersimpan

```
/file print
```

---

## Optional

```
#1. File named.conf.options (Pengaturan Global & Forwarders)
cat << 'EOF' > /root/named.conf.options
options {
    directory "/root";
    pid-file "/root/named.pid";
    listen-on { any; };
    listen-on-v6 { none; };
    allow-query { any; };
    allow-transfer { none; };
    forwarders { 1.1.1.1; 8.8.8.8; };
    recursion yes;
};
EOF
```

```
#2. File named.conf.local (Deklarasi Zona netics.org)
cat << 'EOF' > /root/named.conf.local
zone "netics.org" {
    type master;
    file "/root/db.netics.org";
};
EOF
```

```
#3. File db.netics.org (Isi Record DNS)
cat << 'EOF' > /root/db.netics.org
$TTL 86400
@ IN SOA ns1.netics.org. admin.netics.org. (
    1 ; serial
    3600 ; refresh
    1800 ; retry
    604800 ; expire
    86400 ) ; minimum
    IN NS ns1.netics.org.
ns1 IN A 192.194.2.130
www IN A 192.194.2.130
EOF
```

```
#4. File induk named.conf yang menggabungkan .options dan .local
cat << 'EOF' > /root/named.conf
include "/root/named.conf.options";
include "/root/named.conf.local";
EOF
```

---

## Export .rsc

File hasil export konfigurasi ada di folder [`export/`](./export):

- [`export/r1.rsc`](./export/r1.rsc)
- [`export/r2.rsc`](./export/r2.rsc)
- [`export/r3.rsc`](./export/r3.rsc)
