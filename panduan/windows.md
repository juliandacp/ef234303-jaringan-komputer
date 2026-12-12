# Panduan Praktikum Final Jarkom - Bagian B (SRV-Yan: Windows)

Panduan implementasi riil di RouterBOARD + switch Mercusys + PC fisik, diadaptasi dari konfigurasi Bagian A (GNS3, prefix `192.194.0.0/22`). Router dikelola dari laptop Windows memakai **Winbox**, dan SRV-Yan berjalan di **Windows** (BIND dan nginx versi Windows). Untuk SRV-Yan di Ubuntu, lihat `ubuntu.md`.

> **Catatan penting:** soal Bagian B menyebut SRV-Yan memakai **VM Ubuntu (bridged ke port Ethernet)** dengan bind9/named dan nginx. Konfirmasikan ke asisten apakah SRV-Yan di Windows diperbolehkan. Jika tidak, pakai `ubuntu.md`. Selain itu, BIND resmi hanya menyediakan build Windows sampai cabang 9.16, jadi setup Windows lebih rawan masalah dibanding Ubuntu.

---

## Perbedaan Bagian A (GNS3) dan Bagian B (riil)

| Hal                | Bagian A (GNS3)                    | Bagian B (riil)                                                                  |
| ------------------ | ---------------------------------- | -------------------------------------------------------------------------------- |
| Router             | MikroTik CHR                       | MikroTik RouterBOARD, di-reset dulu, dikelola lewat **Winbox** dari laptop Windows via jaringan Backbone |
| Client uji         | netics-pc (Linux, `udhcpc`)        | PC LP **Windows** (Aegir / Lungmen / Kazdel), pakai `ipconfig`                   |
| SRV-Yan            | netics-pc (Alpine, `apk`)          | Laptop kelompok, **Windows** (BIND 9.16 + nginx versi Windows)                                                                       |
| MAC static lease   | `02:42:fa:a2:e7:00` (milik GNS3)   | MAC asli SRV-Yan (lihat Langkah 4)                                               |
| Uplink / NAT       | Node NAT1                          | Kabel WAN ITS dari ruang LP2 ke R1 ether4                                        |
| Backbone           | Tidak ada switch                   | Switch Mercusys: ether5 R1/R2/R3 + laptop manajemen                              |

---

## Topologi Fisik

### Pemetaan Port

| Link           | Ujung 1             | Ujung 2                                      |
| -------------- | ------------------- | -------------------------------------------- |
| LAN RhodesIsland | R1 ether1         | PC client                                    |
| Link R1-R2     | R1 ether2           | R2 ether2                                    |
| Link R1-R3     | R1 ether3           | R3 ether3                                    |
| Link R2-R3     | R2 ether3           | R3 ether2                                    |
| LAN Ursus      | R2 ether4           | PC client                                    |
| LAN SRV-Yan    | R3 ether1           | SRV-Yan                                      |
| LAN Laterano   | R3 ether4           | PC client                                    |
| Backbone       | R1/R2/R3 ether5     | Switch Mercusys (port bebas) + laptop manajemen |
| WAN ITS        | R1 ether4           | Kabel ethernet WAN ITS (ruang LP2)           |

### Perangkat

| Perangkat                  | Peran                                                                                   |
| -------------------------- | --------------------------------------------------------------------------------------- |
| Laptop manajemen (Windows) | Winbox ke R1-R3 lewat Backbone, IP statis `192.194.2.170/27`                            |
| Laptop SRV-Yan             | Laptop kelompok, **Windows** (BIND 9.16 + nginx versi Windows). **Harus laptop yang berbeda** dengan laptop manajemen                       |
| PC LP Aegir / Lungmen / Kazdel | Client uji (Windows). Pasangkan ke segmen RhodesIsland / Ursus / Laterano sesuai soal |

> Nama segmen di semua command (RhodesIsland, Ursus, Laterano) mengikuti Bagian A. Aturan firewall bergantung pada peran segmen (RhodesIsland boleh SSH ke SRV-Yan, Ursus dibatasi), jadi pastikan PC yang dicolok ke tiap port sudah dicatat.

### Pembagian Subnet (prefix `192.194.0.0/22`)

| Segmen      | Kebutuhan Host | Prefix | Network Address | Broadcast Address | Pool DHCP                     |
| ----------- | -------------- | ------ | --------------- | ----------------- | ----------------------------- |
| RhodesIsland | 220           | /24    | 192.194.0.0     | 192.194.0.255     | 192.194.0.10 - 192.194.0.254  |
| Ursus       | 150            | /24    | 192.194.1.0     | 192.194.1.255     | 192.194.1.10 - 192.194.1.254  |
| Laterano    | 75             | /25    | 192.194.2.0     | 192.194.2.127     | 192.194.2.10 - 192.194.2.126  |
| Yan         | 20             | /27    | 192.194.2.128   | 192.194.2.159     | 192.194.2.138 - 192.194.2.158 |
| Backbone    | >= 16          | /27    | 192.194.2.160   | 192.194.2.191     | -                             |
| Link R1-R3  | 2              | /30    | 192.194.2.192   | 192.194.2.195     | -                             |
| Link R2-R3  | 2              | /30    | 192.194.2.196   | 192.194.2.199     | -                             |
| Link R1-R2  | 2              | /30    | 192.194.2.200   | 192.194.2.203     | -                             |

Alamat penting: SRV-Yan `192.194.2.130` (static lease), Backbone R1 `.161`, R2 `.162`, R3 `.163`, laptop manajemen `.170`.

---

## Persiapan Sebelum Hari H

- Laptop manajemen: `winbox.exe` (unduh dari mikrotik.com), kabel LAN, folder ini + `export/`.
- Semua PC Windows yang dipakai tes: matikan **Wi-Fi** saat pengujian (kalau tidak, ping ke `8.8.8.8` dan DNS bisa "lolos" lewat Wi-Fi dan membuat hasil uji firewall salah).
- Laptop SRV-Yan: install BIND 9.16 (Windows), nginx (Windows), dan OpenSSH Server sebelum hari H (lihat Langkah 7.1), karena di ruang praktikum internet baru tersedia setelah router selesai dikonfigurasi.
- Cek versi RouterOS setelah router terhubung: `/system resource print`. Command di panduan ini untuk **RouterOS v7** (sama seperti hasil export GNS3, 7.24.6). Kalau versinya 6.x, pakai bagian OSPF di **Lampiran A**.

---

## Langkah 1 - Reset & Identitas Router (A1)

Colokkan semua kabel sesuai tabel. Colokkan ether5 R1/R2/R3 dan laptop manajemen ke Switch Mercusys.

1. Buka Winbox, tab **Neighbors**, klik **Refresh**. Pilih router (cocokkan kolom MAC dengan stiker di badan RouterBOARD), lalu **Connect**. Login `admin`, password kosong.
2. Buka **New Terminal**, lalu reset tanpa konfigurasi default:

```
/system reset-configuration no-defaults=yes skip-backup=yes
```

Jawab `y`. Router reboot dan Winbox terputus. Connect ulang lewat **Neighbors**.

3. Beri identitas (satu router satu terminal):

```
#R1
/ip dhcp-client remove [find]
/system identity set name=R1
/interface print
```

```
#R2
/ip dhcp-client remove [find]
/system identity set name=R2
/interface print
```

```
#R3
/ip dhcp-client remove [find]
/system identity set name=R3
/interface print
```

Router yang sudah diberi nama akan tampil dengan nama barunya di Neighbors, sehingga yang masih bernama `MikroTik` adalah yang belum dikerjakan.

---

## Langkah 2 - Alamat ether5 & Akses Winbox lewat Backbone

Beri alamat ether5 dulu (masih lewat koneksi MAC di Winbox):

```
#R1
/ip address add address=192.194.2.161/27 interface=ether5 comment="Backbone"
```

```
#R2
/ip address add address=192.194.2.162/27 interface=ether5 comment="Backbone"
```

```
#R3
/ip address add address=192.194.2.163/27 interface=ether5 comment="Backbone"
```

Lalu atur IP statis laptop manajemen (CMD sebagai Administrator; nama adapter cek dengan `netsh interface show interface`):

```
netsh interface ip set address name="Ethernet" static 192.194.2.170 255.255.255.224
ping 192.194.2.161
ping 192.194.2.162
ping 192.194.2.163
```

Setelah ping berhasil, **kelola router lewat IP**, bukan MAC (ini syarat soal): di Winbox isi kolom **Connect To** dengan `192.194.2.161` (R1), `192.194.2.162` (R2), `192.194.2.163` (R3). Buka satu jendela Winbox per router.

Kembalikan IP laptop ke DHCP setelah praktikum: `netsh interface ip set address name="Ethernet" dhcp`

---

## Langkah 3 - Alamat Interface Lain (A2 & A3)

ether5 sudah diberi alamat di Langkah 2, jadi di sini tidak diulang.

```
#R1
/ip address
add address=192.194.0.1/24 interface=ether1 comment="LAN RhodesIsland"
add address=192.194.2.201/30 interface=ether2 comment="Link R1-R2"
add address=192.194.2.193/30 interface=ether3 comment="Link R1-R3"
```

```
#R2
/ip address
add address=192.194.2.202/30 interface=ether2 comment="Link R1-R2"
add address=192.194.2.197/30 interface=ether3 comment="Link R2-R3"
add address=192.194.1.1/24 interface=ether4 comment="LAN Ursus"
```

```
#R3
/ip address
add address=192.194.2.129/27 interface=ether1 comment="LAN SRV-Yan"
add address=192.194.2.198/30 interface=ether2 comment="Link R2-R3"
add address=192.194.2.194/30 interface=ether3 comment="Link R1-R3"
add address=192.194.2.1/25 interface=ether4 comment="LAN Laterano"
```

### Tes Ping Backbone (bukti R1, R2, R3 saling ping)

```
#R1
/ping 192.194.2.162 count=3
/ping 192.194.2.163 count=3
```

```
#R2
/ping 192.194.2.161 count=3
/ping 192.194.2.163 count=3
```

```
#R3
/ping 192.194.2.161 count=3
/ping 192.194.2.162 count=3
```

---

## Langkah 4 - DHCP Server & Static Lease SRV-Yan (A4)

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

### Static lease SRV-Yan (BEDA dari Bagian A)

SRV-Yan memakai MAC **adapter Ethernet** laptop yang dicolok ke R3 ether1 (bukan MAC Wi-Fi). Di CMD laptop SRV-Yan:

```
getmac /v /fo list
ipconfig /all
```

Ambil *Physical Address* adapter Ethernet (format Windows `AA-BB-CC-DD-EE-FF`), lalu ganti tanda `-` menjadi `:` untuk MikroTik (`AA:BB:CC:DD:EE:FF`).

```
#R3
/ip dhcp-server lease add address=192.194.2.130 mac-address=AA:BB:CC:DD:EE:FF server=dhcp-yan comment="SRV-Yan"
```

Ganti `AA:BB:CC:DD:EE:FF` dengan MAC SRV-Yan. Alamat `.130` berada di luar pool (`.138-.158`), sesuai syarat soal.

Kalau SRV-Yan sudah terlanjur mendapat alamat dari pool sebelum lease dibuat, hapus lease dinamisnya (atau lewat Winbox: **IP > DHCP Server > Leases**):

```
/ip dhcp-server lease print
/ip dhcp-server lease remove [find mac-address=AA:BB:CC:DD:EE:FF dynamic=yes]
```

Setelah lease dibuat, minta alamat ulang di laptop SRV-Yan (CMD/PowerShell sebagai Administrator; ganti `Ethernet` jika nama adapter berbeda):

```
ipconfig /release "Ethernet"
ipconfig /renew "Ethernet"
ipconfig /all
```

Hasilnya harus `192.194.2.130` dengan gateway `192.194.2.129`.

---

## Langkah 5 - Dynamic Routing OSPF & Verifikasi Ping Antar-Client (A5 & A6)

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

### Persiapan PC client Windows (Aegir / Lungmen / Kazdel)

Jalankan di **CMD sebagai Administrator** pada setiap PC client:

```
netsh interface set interface name="Wi-Fi" admin=disabled
netsh advfirewall firewall add rule name="Allow ICMPv4 In" protocol=icmpv4:8,any dir=in action=allow
ipconfig /release
ipconfig /renew
ipconfig /all
```

Penjelasan: Wi-Fi dimatikan agar tes tidak bocor lewat jalur lain, dan Windows Firewall secara bawaan **memblokir ping masuk**, jadi rule ICMP wajib ditambahkan agar ping antar-client bisa berhasil. Adapter kabel harus mode DHCP (bawaan). Aktifkan Wi-Fi lagi setelah praktikum: `netsh interface set interface name="Wi-Fi" admin=enabled`

### Tes Ping Antar-Client (sebelum firewall dipasang)

Ganti `x` dengan alamat yang tampil di `ipconfig` masing-masing PC:

```
ping 192.194.0.x
ping 192.194.1.x
ping 192.194.2.x
ping 192.194.2.130
tracert 192.194.2.130
```

---

## Langkah 6 - Uplink WAN ITS pada R1 & Default Route OSPF (A7)

Colokkan kabel WAN ITS (dari ruang LP2) ke **R1 ether4**, lalu:

```
#R1
/ip dhcp-client
add interface=ether4 disabled=no comment="uplink ke WAN ITS"
/ip dhcp-client print
/ip route print where dst-address=0.0.0.0/0
/ip firewall nat
add chain=srcnat out-interface=ether4 action=masquerade comment="NAT internet via ether4"
/routing ospf instance
set [find name=ospf1] originate-default=if-installed
```

Pastikan status DHCP client `bound` dan `/ping 8.8.8.8 count=3` dari R1 berhasil.

```
#R2 & R3
/ip route print where dst-address=0.0.0.0/0
```

Dari SRV-Yan: `ping 8.8.8.8` (Wi-Fi laptop harus mati).

---

## Langkah 7 - SRV-Yan di Windows: DNS (BIND) & HTTP (nginx) (A8)

Semua command di bagian ini dijalankan di **laptop SRV-Yan** (bukan laptop manajemen), memakai **PowerShell sebagai Administrator**. Pastikan Ethernet laptop sudah mendapat `192.194.2.130` (Langkah 4) dan Wi-Fi dimatikan.

### 7.1 Software (install SEBELUM hari H, saat ada internet)

- **BIND 9.16.x untuk Windows (x64, zip)** dari halaman download ISC (isc.org/download). Cabang 9.16 adalah yang terakhir dengan dukungan Windows native; BIND 9.18 ke atas tidak punya build Windows. Ekstrak ke `C:\bind`.
- **nginx for Windows (zip)** dari nginx.org/en/download.html. Ekstrak ke `C:\nginx`.
- **OpenSSH Server** (fitur bawaan Windows), install lewat 7.5.

Cari lokasi `named.exe` (nama folder bisa berbeda antar versi zip):

```
$BIND = (Get-ChildItem C:\bind -Recurse -Filter named.exe | Select-Object -First 1).DirectoryName
$BIND
```

Variabel `$BIND` hanya berlaku di jendela PowerShell yang sama, jadi jalankan ulang baris di atas jika membuka jendela baru.

### 7.2 Konfigurasi BIND (named.conf.options, named.conf.local, db.netics.org)

File dibuat dengan encoding ASCII (tanpa BOM) karena BIND bisa gagal membaca file ber-BOM.

```
New-Item -ItemType Directory -Force C:\bind\etc | Out-Null

@'
options {
    directory "C:/bind/etc";
    listen-on { any; };
    listen-on-v6 { none; };
    allow-query { any; };
    allow-transfer { none; };
    forwarders { 1.1.1.1; 8.8.8.8; };
    recursion yes;
};
'@ | Set-Content -Encoding ascii C:\bind\etc\named.conf.options

@'
zone "netics.org" {
    type master;
    file "db.netics.org";
};
'@ | Set-Content -Encoding ascii C:\bind\etc\named.conf.local

@'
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
'@ | Set-Content -Encoding ascii C:\bind\etc\db.netics.org

@'
include "C:/bind/etc/named.conf.options";
include "C:/bind/etc/named.conf.local";
'@ | Set-Content -Encoding ascii C:\bind\etc\named.conf
```

Cek lalu jalankan (biarkan jendela ini tetap terbuka selama praktikum; pesan peringatan soal `rndc.key` boleh diabaikan):

```
& "$BIND\named-checkconf.exe" C:\bind\etc\named.conf
& "$BIND\named-checkzone.exe" netics.org C:\bind\etc\db.netics.org
& "$BIND\named.exe" -g -c C:\bind\etc\named.conf
```

### 7.3 Konfigurasi nginx (index.html & nginx.conf)

Buka **jendela PowerShell baru** (Administrator) untuk langkah ini.

```
@'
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
'@ | Set-Content -Encoding ascii C:\nginx\html\index.html

Copy-Item C:\nginx\conf\nginx.conf C:\nginx\conf\nginx.conf.bak

@'
worker_processes 1;
events {
    worker_connections 1024;
}
http {
    include mime.types;
    default_type text/html;
    server {
        listen 80;
        server_name www.netics.org;
        root C:/nginx/html;
        index index.html;
    }
}
'@ | Set-Content -Encoding ascii C:\nginx\conf\nginx.conf

cd C:\nginx
.\nginx.exe -t
Start-Process .\nginx.exe
```

Setelah ubah konfigurasi: `.\nginx.exe -s reload`. Untuk berhenti: `.\nginx.exe -s stop`. nginx harus dijalankan dari folder `C:\nginx`.

### 7.4 Windows Firewall di SRV-Yan

Tanpa rule ini, semua tes dari PC lain akan timeout meskipun router sudah benar.

```
netsh advfirewall firewall add rule name="SRV-Yan DNS UDP" dir=in action=allow protocol=UDP localport=53
netsh advfirewall firewall add rule name="SRV-Yan DNS TCP" dir=in action=allow protocol=TCP localport=53
netsh advfirewall firewall add rule name="SRV-Yan HTTP" dir=in action=allow protocol=TCP localport=80
netsh advfirewall firewall add rule name="SRV-Yan SSH" dir=in action=allow protocol=TCP localport=22
netsh advfirewall firewall add rule name="SRV-Yan ICMPv4" dir=in action=allow protocol=icmpv4:8,any
```

### 7.5 OpenSSH Server (untuk tes SSH dari RhodesIsland)

```
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
Start-Service sshd
Set-Service -Name sshd -StartupType Automatic
Get-Service sshd
whoami
```

Login SSH memakai akun Windows lokal di laptop ini (hasil `whoami`, bagian setelah `\`) beserta passwordnya. Akun tanpa password tidak bisa dipakai untuk SSH.

### 7.6 Verifikasi di SRV-Yan

```
netstat -ano | findstr ":53 :80 :22"
nslookup www.netics.org 127.0.0.1
curl.exe http://127.0.0.1
```

Jika port 53 atau 80 sudah dipakai proses lain, cari PID-nya dengan `netstat -ano | findstr ":53 "` lalu `tasklist /fi "PID eq <PID>"` (penyebab umum: IIS di port 80, Internet Connection Sharing di port 53).

Verifikasi dari PC client (Langkah 8):

```
nslookup www.netics.org 192.194.2.130
curl.exe http://192.194.2.130
```

---

## Langkah 8 - Distribusi DNS Server ke Seluruh LAN via DHCP (A9)

```
#R1, R2, dan R3
/ip dhcp-server network set [find] dns-server=192.194.2.130
/ip dhcp-server network print
```

Di **semua PC client** (CMD sebagai Administrator):

```
ipconfig /release
ipconfig /renew
ipconfig /all
ipconfig /flushdns
nslookup www.netics.org
curl.exe http://www.netics.org
```

Pada `ipconfig /all`, baris **DNS Servers** harus `192.194.2.130`. Di CMD boleh `curl`, tetapi di PowerShell `curl` adalah alias `Invoke-WebRequest`, jadi tulis `curl.exe`.

---

## Langkah 9 - Firewall Filter (A10)

Filter hanya memakai chain `forward`, jadi akses Winbox ke router (chain `input`) tidak terpengaruh.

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

Urutan rule penting (first match): `established,related` harus paling atas, supaya balasan dari Ursus ke ping RhodesIsland/Laterano tetap lolos, dan rule drop terakhir ada di paling bawah. Cek urutan dengan `/ip firewall filter print`.

### Uji Policy Firewall & Cek Log (dari PC Windows)

| Dari | Tes | Hasil yang diharapkan |
| ---- | --- | --------------------- |
| RhodesIsland | `ssh USER@192.194.2.130` | berhasil |
| RhodesIsland | `ping 192.194.1.x` (Ursus) | berhasil |
| Laterano | `ssh -o ConnectTimeout=5 USER@192.194.2.130` | gagal / timeout |
| Laterano | `ping 192.194.1.x` (Ursus) | berhasil |
| Ursus | `curl.exe http://www.netics.org` | berhasil |
| Ursus | `ping 192.194.0.x` (RhodesIsland) atau `ping 8.8.8.8` | gagal / timeout |
| Semua PC | `ping 192.194.2.130`, `nslookup www.netics.org` | berhasil |

Alternatif tes port tanpa SSH client (PowerShell): `Test-NetConnection 192.194.2.130 -Port 22` (lihat `TcpTestSucceeded`).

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

---

## Langkah 10 - Backup Biner & Export Script (A11)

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

### Verifikasi file tersimpan

```
/file print
```

Untuk mengambil file ke laptop manajemen: di Winbox buka **Files**, lalu seret (drag and drop) `R1-backup.backup` dan `R1-config.rsc` (dan milik R2/R3) ke folder di laptop.

---

## Checklist Bukti untuk Penilaian Asisten

- Identitas R1/R2/R3 benar, dan Winbox terhubung lewat IP Backbone (`192.194.2.161-163`)
- Ping antar-router lewat Backbone berhasil
- `/ip dhcp-server lease print` menunjukkan SRV-Yan `192.194.2.130` (static lease, MAC asli)
- `/routing ospf neighbor print` berstatus Full, tidak ada static route antar-router
- Seluruh client saling ping (sebelum firewall), R2/R3 punya default route dari OSPF
- `nslookup www.netics.org` dan `curl.exe http://www.netics.org` berhasil di semua client
- Hasil uji tabel firewall + log `DROP-URSUS` / `DROP-SRVYAN`
- File backup `.backup` dan export `.rsc` ada di `/file print`

---

## Troubleshooting

| Gejala | Penyebab umum | Solusi |
| ------ | ------------- | ------ |
| Router tidak muncul di Neighbors | Kabel ether5 / laptop belum di switch Mercusys | Cek kabel dan lampu port; Neighbors bekerja lewat MAC, tidak butuh IP |
| Winbox via IP gagal | IP laptop manajemen tidak satu subnet Backbone | `ipconfig`, pastikan `192.194.2.170/27`, lalu `ping 192.194.2.161` |
| OSPF neighbor tidak Full | `type=ptp` / router-id tidak sesuai, kabel link salah | `/routing ospf neighbor print`, cek tabel Pemetaan Port dan router-id unik |
| PC client dapat `169.254.x.x` | DHCP server belum jalan atau salah interface | `/ip dhcp-server print` (tidak boleh ada status disabled/invalid), cek kabel |
| Ping antar PC Windows timeout padahal routing benar | Windows Firewall memblokir ICMP masuk | `netsh advfirewall firewall add rule name="Allow ICMPv4 In" protocol=icmpv4:8,any dir=in action=allow` |
| Ursus masih bisa `ping 8.8.8.8` | Wi-Fi PC masih aktif | Matikan Wi-Fi: `netsh interface set interface name="Wi-Fi" admin=disabled` |
| R2/R3 tidak punya default route | R1 belum `bound` di ether4 / `originate-default` belum diset | `/ip dhcp-client print` di R1, ulang `set [find name=ospf1] originate-default=if-installed` |
| `nslookup` tidak mendapat jawaban dari `192.194.2.130` | DNS server belum jalan, atau firewall di SRV-Yan menutup port 53 | Cek service DNS di SRV-Yan; tes dulu `nslookup www.netics.org 127.0.0.1` di SRV-Yan |
| Client masih memakai DNS lama | Cache / lease lama | `ipconfig /release`, `ipconfig /renew`, `ipconfig /flushdns` |
| SRV-Yan tidak mendapat `.130` | MAC di lease salah, atau sudah ada lease dinamis | Cocokkan MAC (`:` bukan `-`), hapus lease dinamis (Langkah 4), renew lagi |
| Rule firewall tidak mengenai paket | Urutan rule salah | `/ip firewall filter print`, pindahkan dengan `move` atau drag di Winbox |
| `named.exe` gagal start / port 53 terpakai | Ada proses lain di port 53 (mis. Internet Connection Sharing) | Jalankan `netstat -ano`, cari port 53, cek PID dengan `tasklist` |
| `named` menolak konfigurasi | File ber-BOM atau path salah | Buat ulang file dengan `-Encoding ascii`, lalu `named-checkconf.exe` |
| Semua tes ke SRV-Yan timeout padahal router benar | Windows Firewall di SRV-Yan | Tambahkan rule Langkah 7.4 |
| nginx tidak mau start | Port 80 terpakai (mis. IIS) atau tidak dijalankan dari `C:\nginx` | Lihat `C:\nginx\logs\error.log`, jalankan dari folder `C:\nginx` |
| SSH menolak password | Akun Microsoft/akun tanpa password | Pakai akun lokal yang berpassword (`whoami`) |

---

## Lampiran A - OSPF untuk RouterOS v6

Pakai bagian ini **hanya jika** `/system resource print` menunjukkan versi 6.x (sintaks v7 `interface-template` tidak ada di v6). Ganti seluruh isi Langkah 5 bagian OSPF dengan:

```
#R1
/routing ospf instance set [find default=yes] router-id=1.1.1.1
/routing ospf network
add network=192.194.2.200/30 area=backbone comment="link ke R2"
add network=192.194.2.192/30 area=backbone comment="link ke R3"
add network=192.194.0.0/24 area=backbone comment="LAN RhodesIsland"
add network=192.194.2.160/27 area=backbone comment="Backbone"
/routing ospf interface
add interface=ether2 network-type=point-to-point
add interface=ether3 network-type=point-to-point
add interface=ether1 passive=yes
add interface=ether5 passive=yes
```

```
#R2
/routing ospf instance set [find default=yes] router-id=2.2.2.2
/routing ospf network
add network=192.194.2.200/30 area=backbone comment="link ke R1"
add network=192.194.2.196/30 area=backbone comment="link ke R3"
add network=192.194.1.0/24 area=backbone comment="LAN Ursus"
add network=192.194.2.160/27 area=backbone comment="Backbone"
/routing ospf interface
add interface=ether2 network-type=point-to-point
add interface=ether3 network-type=point-to-point
add interface=ether4 passive=yes
add interface=ether5 passive=yes
```

```
#R3
/routing ospf instance set [find default=yes] router-id=3.3.3.3
/routing ospf network
add network=192.194.2.196/30 area=backbone comment="link ke R2"
add network=192.194.2.192/30 area=backbone comment="link ke R1"
add network=192.194.2.128/27 area=backbone comment="LAN Yan"
add network=192.194.2.0/25 area=backbone comment="LAN Laterano"
add network=192.194.2.160/27 area=backbone comment="Backbone"
/routing ospf interface
add interface=ether2 network-type=point-to-point
add interface=ether3 network-type=point-to-point
add interface=ether1 passive=yes
add interface=ether4 passive=yes
add interface=ether5 passive=yes
```

Untuk default route di Langkah 6, di v6 perintahnya menjadi: `/routing ospf instance set [find default=yes] originate-default=if-installed`. Verifikasi v6: `/routing ospf neighbor print` dan `/ip route print where ospf`.

---

## Lampiran B - Opsi Cepat: Import File .rsc

Folder `export/` berisi `r1.rsc`, `r2.rsc`, `r3.rsc` hasil export Bagian A (RouterOS v7). Bisa dipakai untuk mempercepat, dengan syarat:

1. Router sudah di-reset, diberi identitas, dan ether5 sudah beralamat (Langkah 1-2), supaya Winbox via Backbone tetap hidup.
2. Di `r3.rsc`, ganti MAC `02:42:FA:A2:E7:00` dengan MAC asli SRV-Yan sebelum import.
3. Seret file `.rsc` ke jendela **Files** di Winbox, lalu:

```
/import file-name=r1.rsc
```

4. Baris yang sudah ada (misalnya alamat ether5 atau identitas) bisa memunculkan pesan `failure`; periksa hasilnya dengan `/export` dan tambahkan manual yang gagal. Jika baris `/interface ethernet set ... disable-running-check=no` ditolak di RouterBOARD, hapus baris itu dari file.
5. Setelah import, tetap lakukan verifikasi tiap langkah (OSPF neighbor, ping, DHCP lease, firewall).
