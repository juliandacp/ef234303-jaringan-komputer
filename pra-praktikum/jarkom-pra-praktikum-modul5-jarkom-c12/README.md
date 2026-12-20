| Name           | NRP        | Kelas     |
| ---            | ---        | ----------|
| Julianda Caesar Prakoso | 5025251028 | C |

> [!IMPORTANT]
> Remember to use the IP prefix allocation provided earlier for this pre-lab assignment (pra-praktikan) and for future ones.
> Access it on [Linktree](https://linktr.ee/jarkom)

> [!TIP]
> **Due Date : 10th December 2026, 23.00 WIB**

#### Put your GNS3 Project files here (gdrive or github upload)!

[pra-praktikum-modul-5.gns3project](https://drive.google.com/file/d/1Z33GzFe3QGbR0ocINW5-op3RSbvlf4IT/view?usp=drive_link)

---

## Bagian A - Perhitungan VLSM, Topologi GNS3, dan Verifikasi Link Virtual

> [!NOTE]
> Bagian ini menjadi acuan alamat untuk seluruh bagian berikutnya (B, C, D, E).
>
> *This section serves as the address reference for all following sections (B, C, D, E).*

### Problem A.1 - Perhitungan VLSM dan Tabel Alokasi

> Blok induk `[IP Prefix].0.0/23` harus dibagi untuk lima segmen: tiga LAN ruang (IF-105, Ruang Dosen, IF-106) dan dua link point-to-point antar-router (Link R1-R2, Link R2-R3).
>
> *The parent block `[IP Prefix].0.0/23` must be divided into five segments: three room LANs (IF-105, Lecturer Room, IF-106) and two point-to-point links between routers (Link R1-R2, Link R2-R3).*

#### Langkah Kerja - (a)

**Answer:**

Kebutuhan alamat setiap segmen (jumlah client + 1 alamat gateway untuk LAN, 2 alamat untuk link point-to-point)

![image](assets/soal-a/01.jpeg)


#### Langkah Kerja - (b)

**Answer:**

Host bit (n) terkecil yang memenuhi 2^n - 2 >= kebutuhan alamat, prefix = 32 - n, beserta subnet mask

![image](assets/soal-a/02.jpeg)

#### Langkah Kerja - (c)

**Answer:**

Put your segment ordering here (from largest to smallest address requirement)

1. IF-105 — 101 alamat (/25)
2. Ruang Dosen — 76 alamat (/25)
3. IF-106 — 46 alamat (/26)
4. Link R2 - R3 — 2 alamat (/30)
5. Link R1 - R2 — 2 alamat (/30)

#### Langkah Kerja - (d)

**Answer: (fill the table and provide your VLSM calculation by hand)**

| No | Segmen | Kebutuhan Host | Prefix (/xx) | Network Address | Broadcast Address | Pool DHCP |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | IF-105 | 100 | /25 | 10.166.0.0 | 10.166.0.127 | 10.166.0.10 - 10.166.0.126 |
| 2 | Ruang Dosen | 75 | /25 | 10.166.0.128 | 10.166.0.255 | 10.166.0.138 - 10.166.0.254 |
| 3 | IF-106 | 45 | /26 | 10.166.1.0 | 10.166.1.63 | 10.166.1.21 - 10.166.1.62 |
| 4 | Link R2-R3 | 2 | /30 | 10.166.1.64 | - | - |
| 5 | Link R1-R2 | 2 | /30 | 10.166.1.68 | - | - |

Put your handwritten VLSM calculation photo / screenshot here

![image](assets/soal-a/03.jpeg)

![image](assets/soal-a/04.jpeg)

#### Langkah Kerja - (e)

**Answer:**

Alamat interface router pada setiap segmen (LAN: host pertama; link /30: router bernomor lebih kecil pakai host pertama, bernomor lebih besar pakai host kedua)

1. IF-105 (10.166.0.0/25):

   R2 (ether1): 10.166.0.1/25 (host pertama)

2. Ruang Dosen (10.166.0.128/25):

   R1 (ether1): 10.166.0.129/25 (host pertama)

3. IF-106 (10.166.1.0/26):

   R3 (ether1): 10.166.1.1/26 (host pertama)

4. Link R2 - R3 (10.166.1.64/30):

   R2 (ether3): 10.166.1.65/30 (host pertama, karena R2 lebih kecil dari R3)

   R3 (ether2): 10.166.1.66/30 (host kedua, karena R3 lebih besar dari R2)

5. Link R1 - R2 (10.166.1.68/30):

   R1 (ether2): 10.166.1.69/30 (host pertama, karena R1 lebih kecil dari R2)

   R2 (ether2): 10.166.1.70/30 (host kedua, karena R2 lebih besar dari R1)

Pool DHCP (sisakan beberapa alamat awal untuk alamat tetap, sehingga static lease SRV-Yan berada di luar pool)

1. IF-105 (R2): 10.166.0.10 - 10.166.0.126 (menyisakan .0.2 s.d. .0.9 untuk alamat tetap)

2. Ruang Dosen (R1): 10.166.0.138 - 10.166.0.254 (menyisakan .0.130 s.d. .0.137 untuk alamat tetap)

3. IF-106 (R3): 10.166.1.21 - 10.166.1.62 (menyisakan .1.2 s.d. .1.20 untuk alamat tetap, sehingga static lease SRV-Yan di 10.166.1.20 berada di luar pool)


### Problem A.2 - Pembuatan Topologi GNS3 dan Verifikasi Link Virtual

> Bangun topologi di GNS3 mengikuti Tabel Alokasi Acuan hasil Problem A.1.
>
> *Build the topology in GNS3 following the Reference Allocation Table from Problem A.1.*

#### Langkah Kerja - (a)

**Answer:**

- Three MikroTik CHR nodes (R1, R2, R3) with 5 network adapters each, named R1/R2/R3

  ![image](assets/soal-a/05.png)

- Switch and client hosts added per the Part A figure (Kazdel, Aegir, Lungmen, SRV-Yan)

  ![image](assets/soal-a/06.png)

#### Langkah Kerja - (b)

**Answer:**

- R1 ether2 connected to R2 ether2, and R2 ether3 connected to R3 ether2

  ![image](assets/soal-a/05.png)

- ether1 of each router connected to its room switch

  ![image](assets/soal-a/07.png)

#### Langkah Kerja - (c)

**Answer:**

- /ip dhcp-client remove [find]
- /system identity set name=R1 (R2 and R3 accordingly)

  ![image](assets/soal-a/08.png)

  ![image](assets/soal-a/09.png)

  ![image](assets/soal-a/10.png)

#### Langkah Kerja - (d)

**Answer:**

- /interface print on R1 and R2, with interface flags noted
  
  ![image](assets/soal-a/11.png)

  ![image](assets/soal-a/12.png)

#### Langkah Kerja - (e)

**Answer:**

- /ip neighbor print and /interface print on R1 right after the R1-R2 link is Suspended (~1 minute)

  ![image](assets/soal-a/13.png)

- /ip neighbor print and /interface print on R1 after the link is Resumed (neighbor reappears)

  ![image](assets/soal-a/14.png)

## Bagian B - Static Routing pada Chain Topology dan DHCP Lokal

### Problem B.1 - Alamat Interface, Connected Route, dan DHCP Server Lokal

> Setiap router diberi alamat interface sesuai tabel alokasi acuan, kemudian menjalankan DHCP server bagi ruangnya sendiri. SRV-Yan selalu memperoleh alamat yang sama melalui static lease. Belum ada satu pun static route yang dipasang.
>
> *Each router is given an interface address according to the reference allocation table, then runs a DHCP server for its own room. SRV-Yan always obtains the same address through a static lease. No static route is installed yet.*

#### Langkah Kerja - (a)

**Answer:**

- /ip address print on R1, R2, R3 (interface addresses assigned)
  
  ![image](assets/soal-b/01.png)

  ![image](assets/soal-b/02.png)

  ![image](assets/soal-b/03.png)

#### Langkah Kerja - (b)

**Answer:**

- /ip route print on R1, R2, R3 (connected route only, no static route yet)

  ![image](assets/soal-b/04.png)

  ![image](assets/soal-b/05.png)

  ![image](assets/soal-b/06.png)

#### Langkah Kerja - (c)

**Answer:**

- /ip pool, /ip dhcp-server, /ip dhcp-server network add on R1, R2, R3 (per Pool DHCP column of the allocation table)

  ![image](assets/soal-b/07.png)

  ![image](assets/soal-b/08.png)

  ![image](assets/soal-b/09.png)

#### Langkah Kerja - (d)

**Answer:**

- /ip dhcp-server lease add on R3 so SRV-Yan always obtains [IP Prefix].1.20 via its MAC address

  ![image](assets/soal-b/10.png)

  ![image](assets/soal-b/11.png)

#### Langkah Kerja - (e)

**Answer:**

- ip addr flush / udhcpc on Kazdel, Aegir, Lungmen, SRV-Yan
- ip -br addr; ip route on each host (recorded addresses)
  
  ![image](assets/soal-b/12.png)

  ![image](assets/soal-b/13.png)

  ![image](assets/soal-b/14.png)

  ![image](assets/soal-b/15.png)

#### Langkah Kerja - (f)

**Answer:**

- /ip dhcp-server lease print on R1, R2, R3
  
  ![image](assets/soal-b/16.png)

  ![image](assets/soal-b/17.png)

  ![image](assets/soal-b/18.png)

#### Langkah Kerja - (g)

**Answer - Prediksi dan hasil ping dari Kazdel:**

| No | Pengujian | Prediksi (dan alasan) | Hasil |
| --- | --- | --- | --- |
| 1 | `ping -c 3 [IP Prefix].1.69` | Berhasil (Reply diterima). 10.166.1.69 adalah alamat interface ether2 milik R1. Paket dari Kazdel dikirim ke default gateway R1 (10.166.0.129), dan R1 langsung mengenali tujuan tersebut sebagai alamat IP lokalnya sendiri sehingga membalas Echo Reply. | ![image](assets/soal-b/19.png) |
| 2 | `ping -c 3 [IP Prefix].1.70` | Gagal (Timeout / 100% packet loss). Paket Echo Request dari Kazdel berhasil diteruskan R1 ke ether2 R2 (10.166.1.70) karena subnet 10.166.1.68/30 terhubung langsung ke R1. Namun, R2 belum memiliki static route menuju LAN Ruang Dosen (10.166.0.128/25), sehingga R2 tidak tahu jalan pulang untuk mengirimkan Echo Reply kembali ke Kazdel. | ![image](assets/soal-b/20.png) |
| 3 | `ping -c 3 [IP Prefix].1.20` | Gagal (Destination Net Unreachable dari R1). 10.166.1.20 berada di subnet IF-106 (10.166.1.0/26) di belakang R3. Karena R1 belum memiliki static route menuju 10.166.1.0/26, R1 langsung menjatuhkan paket di hop pertama dan mengirimkan pesan ICMP Destination Net Unreachable kembali ke Kazdel. | ![image](assets/soal-b/21.png) |

### Problem B.2 - Static Route Multi-Hop, Forward dan Return Path, dan Anatomi Datagram

> Static route dipasang pada R1 dan R2. R3 belum memiliki static route. Amati di router mana reply ping terhenti, lalu lengkapi static route pada R3 dan verifikasi path serta anatomi datagram melalui capture Wireshark (filter `icmp`).
>
> *Static routes are installed on R1 and R2. R3 has no static route yet. Observe at which router the ping reply stops, then complete R3's static route and verify the path and datagram anatomy through Wireshark captures (filter `icmp`).*

#### Langkah Kerja - (a)

**Answer:**

- static route added on R1 (IF-105, IF-106 via R2) and on R2 (Ruang Dosen via R1, IF-106 via R3)

  ![image](assets/soal-b/22.png)

  ![image](assets/soal-b/23.png)

#### Langkah Kerja - (b)

**Answer:**

```
Pengujian ping dari Kazdel menuju SRV-Yan diprediksi akan gagal (mengalami request timeout) dengan paket balasan (reply) yang berhenti di router R3. Hal ini terjadi karena jalur berangkat (forward path) sudah lengkap berkat konfigurasi static route pada R1 dan R2 sehingga paket Echo Request dari Kazdel berhasil tiba di SRV-Yan, namun jalur pulang (return path) terputus akibat R3 belum memiliki entri rute menuju jaringan LAN Ruang Dosen (10.166.0.128/25). Akibatnya, saat SRV-Yan mengirimkan Echo Reply melalui default gateway-nya, R3 tidak mengetahui arah penerusan paket tersebut dan langsung menjatuhkannya (drop).
```

**Verifikasi:**

- ping -c 3 [IP Prefix].1.20 from Kazdel
  
  ![image](assets/soal-b/24.png)

- /tool traceroute <IP Kazdel> from R3

  ![image](assets/soal-b/25.png)


#### Langkah Kerja - (c)

**Answer:**

- static route added on R3 (Ruang Dosen via R2, IF-105 via R2)

  ![image](assets/soal-b/26.png)

- repeated ping test from Kazdel to SRV-Yan

  ![image](assets/soal-b/27.png)

#### Langkah Kerja - (d)

**Answer:**

- traceroute -n from Kazdel to Aegir and to [IP Prefix].1.20 (SRV-Yan)

  ![image](assets/soal-b/28.png)

- traceroute -n from SRV-Yan to Kazdel (reverse direction)

  ![image](assets/soal-b/29.png)

#### Langkah Kerja - (e)

**Answer:**

- Wireshark Start capture set up on link L1 (LAN Ruang Dosen), L6 (R1-R2), and L7 (R2-R3), display filter icmp

  ![image](assets/soal-b/30.png)

  ![image](assets/soal-b/31.png)

  ![image](assets/soal-b/32.png)

#### Langkah Kerja - (f)

**Answer:**

```
Nilai Time to Live (TTL) paket Echo Request dari Kazdel diprediksi akan menurun sebesar 1 pada setiap perpindahan hop router. Karena Kazdel menggunakan sistem operasi berbasis Linux dengan nilai awal TTL sebesar 64, paket yang tertangkap pada titik pengamatan pertama di link L1 (Kazdel–R1) akan memiliki nilai TTL 64 karena belum melewati router mana pun. Setelah paket diproses dan diteruskan oleh R1 menuju R2 melalui link L6 (R1–R2), nilai TTL tersebut berkurang menjadi 63, dan selanjutnya turun kembali menjadi 62 saat paket diteruskan oleh R2 menuju R3 pada link L7 (R2–R3). Sejalan dengan pengurangan TTL di setiap hop, nilai Header Checksum IPv4 pada ketiga titik juga akan ikut berubah karena router menghitung ulang checksum header setiap kali field TTL diperbarui, sementara nilai Protocol tetap konstan pada angka 1 (ICMP).
```

**Hasil Observasi (screenshot):**

| No | Titik Pengamatan | Time to Live | Protocol | Header Checksum |
| --- | --- | --- | --- | --- |
| 1 | L1 (LAN Ruang Dosen) | 64 | ICMP (1) | 0x31cc |
| 2 | L6 (R1-R2) | 63 | ICMP (1) | 0x32cc |
| 3 | L7 (R2-R3) | 62 | ICMP (1) | 0x33cc |

L1 (LAN Ruang Dosen)

![image](assets/soal-b/33.png)

L6 (R1-R2)

![image](assets/soal-b/34.png)

L7 (R2-R3)

![image](assets/soal-b/35.png)

#### Langkah Kerja - (g)

**Answer:**

Put confirmation here that the three captures were stopped (Stop capture on each link)

![image](assets/soal-b/36.png)

### Problem B.3 - Route Summarization dan Longest Prefix Match

> Pada R1, route menuju IF-105 dan IF-106 digantikan oleh satu summary route. Diamati apakah LAN Ruang Dosen dan link R1-R2 tetap terjangkau tanpa routing loop, kemudian diuji perilaku Longest Prefix Match dengan menambahkan host route `/32` bertipe blackhole.
>
> *On R1, the routes to IF-105 and IF-106 are replaced by a single summary route. It is observed whether the Lecturer Room LAN and the R1-R2 link remain reachable without a routing loop, then Longest Prefix Match behavior is tested by adding a `/32` blackhole host route.*

#### Langkah Kerja - (a)

**Answer:**

```
Untuk menentukan summary route pada R1, kedua alamat jaringan yaitu IF-105 (10.166.0.0/25) dan IF-106 (10.166.1.0/26) dibandingkan dari bit paling kiri hingga ditemukan bit pertama yang berbeda. Kedua oktet pertama bernilai identik (16 bit pertama sama), sedangkan pada oktet ketiga representasi biner untuk angka 0 adalah 00000000 dan untuk angka 1 adalah 00000001. Ketika dibandingkan dari kiri ke kanan, tujuh bit awal pada oktet ketiga bernilai sama (0000000) dan perbedaan pertama muncul pada bit ke-24 (0 berbanding 1). Dengan demikian, panjang prefix terpanjang yang mencakup kedua segmen tersebut adalah $16 + 7 = 23$ bit (/23), dan dengan mengubah seluruh bit sisa dari posisi ke-24 hingga ke-32 menjadi nol, diperoleh alamat summary route yaitu 10.166.0.0/23
```

#### Langkah Kerja - (b)

**Answer:**

- /ip route remove [find where comment~"via R2"] and /ip route add (summary route) on R1
- /ip route print on R1
  
  ![image](assets/soal-b/37.png)

#### Langkah Kerja - (c)

**Answer:**

```
Untuk tujuan 10.166.0.130, R1 diprediksi akan menggunakan connected route milik LAN Ruang Dosen yaitu 10.166.0.128/25 melalui interface ether1, bukan summary route 10.166.0.0/23 yang mengarah ke R2. Hal ini terjadi karena mekanisme pemilihan rute pada router menerapkan prinsip Longest Prefix Match (LPM), di mana entri rute dengan panjang prefix paling spesifik (paling panjang) selalu diprioritaskan dibandingkan entri yang lebih umum. Karena prefix /25 lebih spesifik daripada /23 (selain juga memiliki administrative distance 0 untuk connected route dibandingkan 1 untuk static route), R1 langsung meneruskan paket menuju jaringan lokalnya sendiri melalui ether1 tanpa pernah melemparnya kembali ke R2, sehingga routing loop tidak akan terjadi.
```

**Verifikasi:**

- /ip route print on R1
  
  ![image](assets/soal-b/38.png)

  Berdasarkan hasil /ip route print pada R1, terlihat entri summary static route 10.166.0.0/23 melalui gateway 10.166.1.70 (dengan distance=1) dan connected route 10.166.0.128/25 melalui interface ether1 (dengan distance=0) tampil bersamaan di dalam tabel routing. Ketika terdapat paket dengan alamat tujuan 10.166.0.130, R1 memilih entri DAc 10.166.0.128/25 melalui ether1 karena mekanisme pemilihan rute router menerapkan prinsip Longest Prefix Match (LPM), di mana prefix /25 lebih panjang dan lebih spesifik dibandingkan /23 (selain didukung oleh nilai distance 0 yang lebih kecil daripada 1). Dengan demikian, paket langsung diteruskan ke segmen LAN Ruang Dosen pada ether1 tanpa pernah dilempar kembali ke R2, sehingga routing loop tidak terjadi.

#### Langkah Kerja - (d)

**Answer:**

- verification that Aegir and SRV-Yan remain reachable from Kazdel

  ![image](assets/soal-b/39.png)

#### Langkah Kerja - (e)

**Answer:**

```
Setelah host route 10.166.1.20/32 bertipe blackhole ditambahkan pada R1, pengujian ping dari Kazdel menuju SRV-Yan (10.166.1.20) diprediksi gagal karena berdasarkan prinsip Longest Prefix Match (LPM), rute /32 yang paling spesifik memprioritaskan paket tujuan 10.166.1.20 untuk langsung dijatuhkan (discard) oleh R1 tanpa diteruskan ke R2. Sebaliknya, pengujian menuju R3 ether1 (10.166.1.1) dan R2 ether1 (10.166.0.1) diprediksi tetap berhasil karena kedua alamat tersebut tidak cocok dengan entri /32 dan tetap dicocokkan dengan summary route 10.166.0.0/23 untuk diteruskan secara normal melalui R2.
```

**Verifikasi:**

- /ip route add dst-address=[IP Prefix].1.20/32 blackhole on R1

  ![image](assets/soal-b/40.png)

- ping -c 3 to [IP Prefix].1.20, [IP Prefix].1.1, [IP Prefix].0.1 from Kazdel

  ![image](assets/soal-b/41.png)

#### Langkah Kerja - (f)

**Answer:**

- /ip route remove [find where comment="uji LPM"] on R1, connectivity restored
  
  ![image](assets/soal-b/42.png)

## Bagian C - Dynamic Routing OSPF pada Chain Topology

### Problem C.1 - Kegagalan Link pada Static Routing

> Sebelum OSPF diterapkan, jaringan static routing diuji terhadap kegagalan logis pada link R2-R3: link tetap berstatus aktif, tetapi neighbor tidak berfungsi.
>
> *Before OSPF is applied, the static routing network is tested against a logical failure on the R2-R3 link: the link remains active, but the neighbor stops functioning.*

#### Langkah Kerja - (a)

**Answer:**

- ping -O [IP Prefix].1.20 from Kazdel running continuously, all replies received

  ![image](assets/soal-c/01.png)


#### Langkah Kerja - (b)

**Answer:**

- /ip address disable [find where interface=ether2] on R3

  ![image](assets/soal-c/02.png)

- /interface print on R1 and R2 (link still running)
- /ip route print where dst-address~"[IP Prefix]." on R1 and R2

  ![image](assets/soal-c/03.png)

  ![image](assets/soal-c/04.png)

- continuous ping result during the logical failure

  ![image](assets/soal-c/05.png)

#### Langkah Kerja - (c)

**Answer:**

- /ip address enable [find where interface=ether2] on R3

  ![image](assets/soal-c/06.png)

- continuous ping result after recovery

  ![image](assets/soal-c/07.png)


### Problem C.2 - OSPF pada Chain Topology

> Seluruh static route digantikan oleh OSPF. Setiap router hanya meng-advertise interface miliknya sendiri, dan routing table dibentuk secara otomatis melalui pertukaran informasi antar-router.
>
> *All static routes are replaced by OSPF. Each router only advertises its own interfaces, and the routing table is formed automatically through information exchange between routers.*

#### Langkah Kerja - (a)

**Answer:**

- /ip route remove [find where static] on R1, R2, R3
- /ip route print (connected route only)

  ![image](assets/soal-c/08.png)

  ![image](assets/soal-c/09.png)

  ![image](assets/soal-c/10.png)

#### Langkah Kerja - (b)

**Answer:**

- /routing ospf instance add (router-id=1.1.1.1 / 2.2.2.2 / 3.3.3.3) and /routing ospf area add on R1, R2, R3

  ![image](assets/soal-c/11.png)

  ![image](assets/soal-c/12.png)

  ![image](assets/soal-c/13.png)

- /routing ospf interface-template on R1, R2, R3 (inter-router links as type=ptp, ether1 as passive)

  ![image](assets/soal-c/14.png)

  ![image](assets/soal-c/15.png)

  ![image](assets/soal-c/16.png)

#### Langkah Kerja - (c)

**Answer:**

```
Pada topologi chain yang telah dikonfigurasi dengan OSPF single-area (backbone), jumlah neighbor yang terbentuk pada R1 diprediksi sebanyak 1 neighbor (yakni R2 dengan router-id 2.2.2.2 melalui ether2), pada R2 sebanyak 2 neighbor (yakni R1 melalui ether2 dan R3 melalui ether3), serta pada R3 sebanyak 1 neighbor (yakni R2 melalui ether2), sementara seluruh interface ether1 tidak membentuk neighbor karena berstatus passive interface. Selanjutnya, R1 diprediksi akan mempelajari 3 buah route dinamis OSPF (DAo) yang seluruhnya mengarah ke R2 (10.166.1.70) sebagai next-hop, yaitu jaringan LAN IF-105 (10.166.0.0/25), link inter-router R2–R3 (10.166.1.64/30), dan jaringan LAN IF-106 (10.166.1.0/26). 
```

**Verifikasi:**

- /routing ospf neighbor print
- /routing ospf interface print
- /ip route print where ospf

  ![image](assets/soal-c/17.png)

  ![image](assets/soal-c/18.png)

  ![image](assets/soal-c/19.png)

- comparison of R1's routing table with the end of Part B

  Jika dibandingkan dengan tabel routing R1 pada akhir Bagian B, perbedaannya terletak pada perubahan sumber rute serta tingkat spesifisitas prefix: pada akhir Bagian B jaringan tujuan digabungkan menjadi satu entri statis (summary route) 10.166.0.0/23 (AS, distance 1), sedangkan pada OSPF setiap segmen jaringan dipelajari secara otomatis sebagai entri terpisah sesuai panjang prefix aslinya (/25, /26, dan /30) dengan tanda DAo dan nilai administrative distance 110.

#### Langkah Kerja - (d)

**Answer:**

- /ip address disable [find where interface=ether2] on R3, recorded duration until the IF-106 route disappears from R1's routing table

  ![image](assets/soal-c/20.png)

  ![image](assets/soal-c/21.png)

  Setelah alamat IP pada interface ether2 R3 dinonaktifkan, dibutuhkan waktu sekitar 40 detik hingga rute menuju jaringan IF-106 (10.166.1.0/26) menghilang dari tabel routing R1. Hal ini terjadi karena R2 harus menunggu berakhirnya timer Dead Interval OSPF (40 detik) akibat terhentinya pengiriman paket Hello dari R3 sebelum menyatakan neighbor tersebut down dan menyebarkan pembaruan LSA ke R1.

- /ip address enable [find where interface=ether2] on R3, recorded duration until the IF-106 route reappears

  ![image](assets/soal-c/22.png)

  ![image](assets/soal-c/23.png)

  Setelah alamat IP pada interface ether2 R3 diaktifkan kembali, rute menuju jaringan IF-106 (10.166.1.0/26) muncul kembali pada tabel routing R1 dalam waktu sekitar 3 detik karena paket Hello dari R3 segera diterima R2 untuk membentuk ulang adjacency OSPF dan menyebarkan pembaruan topologi secara dinamis.

## Bagian D - Layanan Jaringan pada Topologi Routed

put your GNS3 topology screenshot for Part D here (with Node NAT attached to R1 ether3)

![image](assets/soal-d/01.png)

### Problem D.1 - Koneksi Ke Internet (NAT)

> Node NAT ditambahkan dan dihubungkan ke ether3 R1 melalui DHCP client. Rule firewall MASQUERADE dipasang agar seluruh jaringan dapat mengakses internet, dan default route didistribusikan ke R2 dan R3 melalui OSPF.
>
> *A NAT node is added and connected to R1's ether3 via DHCP client. A MASQUERADE firewall rule is installed so the whole network can access the internet, and the default route is redistributed to R2 and R3 through OSPF.*

#### Langkah Kerja - (a)

**Answer:**

- Node NAT added and connected to R1 ether3

  ![image](assets/soal-d/02.png)

#### Langkah Kerja - (b)

**Answer:**

- /ip dhcp-client add interface=ether3 on R1
- /ip dhcp-client print
- /ip route print where dst-address=0.0.0.0/0

  ![image](assets/soal-d/03.png)

#### Langkah Kerja - (c)

**Answer:**

- /ip firewall nat add chain=srcnat out-interface=ether3 action=masquerade on R1
- /tool fetch url="http://google.com" mode=http on R1

  ![image](assets/soal-d/04.png)

#### Langkah Kerja - (d)

**Answer:**

- /routing ospf instance set [find name=ospf1] redistribute-default=as-type-1 on R1

  ![image](assets/soal-d/05.png)

- /ip route print where ospf and /ip route print where dst-address=0.0.0.0/0 on R2 and R3

  ![image](assets/soal-d/06.png)

  ![image](assets/soal-d/07.png)

- ping -c 3 8.8.8.8 from Aegir / SRV-Yan

  ![image](assets/soal-d/08.png)

  ![image](assets/soal-d/09.png)

### Problem D.2 - DNS Server dan HTTP Server

> SRV-Yan dijadikan DNS server authoritative untuk zona `netics.org` dan HTTP server untuk `www.netics.org`. Kedua nama, `ns1.netics.org` dan `www.netics.org`, menunjuk ke `[IP Prefix].1.20`. Layanan diuji dari SRV-Yan sendiri, kemudian dari Ruang Dosen dengan menyebutkan alamat DNS server secara eksplisit.
>
> *SRV-Yan is made the authoritative DNS server for the `netics.org` zone and the HTTP server for `www.netics.org`. Both names, `ns1.netics.org` and `www.netics.org`, point to `[IP Prefix].1.20`. The service is tested from SRV-Yan itself, then from the Lecturer Room by explicitly specifying the DNS server address.*

**Langkah Kerja (DNS Server - SRV-Yan):**

#### Langkah Kerja - (a)

**Answer:**

- apk add nginx bind on SRV-Yan

  ![image](assets/soal-d/10.png)

- SRV-Yan address still [IP Prefix].1.20/26, gateway [IP Prefix].1.1, reaches Ruang Dosen (ping -c 3 [IP Prefix].0.129)

  ![image](assets/soal-d/11.png)

#### Langkah Kerja - (b)

**Answer:**

- /root/named.conf zone definition for netics.org

  ![image](assets/soal-d/12.png)

- /root/db.netics.org zone file (ns1 and www -> [IP Prefix].1.20)

  ![image](assets/soal-d/13.png)

#### Langkah Kerja - (c)

**Answer:**

- named-checkconf /root/named.conf
- named-checkzone netics.org /root/db.netics.org

  ![image](assets/soal-d/14.png)

#### Langkah Kerja - (d)

**Answer:**

- named -c /root/named.conf running in a tmux split pane

  ![image](assets/soal-d/15.png)

**Langkah Kerja (HTTP Server - SRV-Yan):**

#### Langkah Kerja - (e)

**Answer:**

- /root/index.html content (with your Github team name)

  ![image](assets/soal-d/16.png)

#### Langkah Kerja - (f)

**Answer:**

- /root/nginx.conf content

  ![image](assets/soal-d/17.png)

#### Langkah Kerja - (g)

**Answer:**

- nginx -c /root/nginx.conf -g "daemon off;" running (alongside named, in tmux)

  ![image](assets/soal-d/18.png)

**Langkah Kerja Pengujian:**

#### Langkah Kerja - (h)

**Answer:**

```
Kazdel tidak dapat me-resolve www.netics.org tanpa menyebutkan alamat DNS server secara eksplisit. Penyebabnya adalah konfigurasi /etc/resolv.conf pada Kazdel belum diarahkan ke alamat IP DNS server lokal (10.166.1.20), melainkan masih kosong atau menggunakan resolver publik bawaan DHCP (seperti 8.8.8.8 / gateway NAT) yang tidak mengenal zona internal netics.org. Sebaliknya, ketika alamat 10.166.1.20 disebutkan secara eksplisit pada perintah kueri DNS, resolusi domain www.netics.org akan berhasil mengembalikan IP 10.166.1.20 karena kueri langsung dikirimkan ke BIND yang aktif berjalan pada SRV-Yan.
```

**Verifikasi:**

- nslookup www.netics.org
- nslookup www.netics.org [IP Prefix].1.20

  ![image](assets/soal-d/19.png)

#### Langkah Kerja - (i)

**Answer:**

- curl http://[IP Prefix].1.20

  ![image](assets/soal-d/20.png)

### Problem D.3 - Distribusi DNS melalui DHCP

> Alamat DNS server didistribusikan oleh DHCP server lokal pada setiap router, sehingga seluruh host di ketiga ruang dapat mengakses `http://www.netics.org` tanpa konfigurasi manual.
>
> *The DNS server address is distributed by the local DHCP server on each router, so every host in the three rooms can access `http://www.netics.org` without manual configuration.*

#### Langkah Kerja - (a)

**Answer:**

- /ip dhcp-server network set [find] dns-server=[IP Prefix].1.20 on R1, R2, R3
- /ip dhcp-server network print

  ![image](assets/soal-d/21.png)

  ![image](assets/soal-d/22.png)

  ![image](assets/soal-d/23.png)

#### Langkah Kerja - (b)

**Answer:**

- ip addr flush / udhcpc -q on Kazdel, Aegir, Lungmen, SRV-Yan
- cat /etc/resolv.conf on each host

  ![image](assets/soal-d/24.png)

  ![image](assets/soal-d/25.png)

  ![image](assets/soal-d/26.png)

  ![image](assets/soal-d/27.png)

#### Langkah Kerja - (c)

**Answer - Verifikasi berlapis dari setiap host:**

| Host | `nslookup www.netics.org` | `curl http://www.netics.org` |
| --- | --- | --- |
| Kazdel | ![image](assets/soal-d/28.png) | ![image](assets/soal-d/29.png) |
| Aegir | ![image](assets/soal-d/30.png) | ![image](assets/soal-d/31.png) |
| Lungmen | ![image](assets/soal-d/32.png) | ![image](assets/soal-d/33.png) |
| SRV-Yan | ![image](assets/soal-d/34.png) | ![image](assets/soal-d/35.png) |

put your web browser access screenshot here as well

- Kazdel

  ![image](assets/soal-d/36.png)

- Aegir

  ![image](assets/soal-d/37.png)

- Lungmen

  ![image](assets/soal-d/38.png)

## Bagian E - Firewall Pembatasan Antar-Subnet

> IF-105 hanya boleh menggunakan layanan DNS dan HTTP pada SRV-Yan. Ruang Dosen tidak dibatasi dan merupakan satu-satunya ruang yang boleh mengelola SRV-Yan melalui SSH. Policy diterapkan pada R3 (melindungi SRV-Yan di sisi tujuan) dan R2 (membatasi IF-105 di sisi sumber).
>
> *IF-105 may only use the DNS and HTTP services on SRV-Yan. The Lecturer Room is unrestricted and is the only room allowed to manage SRV-Yan via SSH. The policy is applied on R3 (protecting SRV-Yan on the destination side) and R2 (restricting IF-105 on the source side).*

**Answer - Tabel Policy (acuan):**

| No | Sumber -> Tujuan | Layanan | Keputusan |
| --- | --- | --- | --- |
| 1 | Seluruh ruang -> SRV-Yan | DNS (UDP/TCP 53), HTTP (TCP 80), ICMP | Izinkan |
| 2 | Ruang Dosen -> SRV-Yan | SSH (TCP 22) | Izinkan |
| 3 | Ruang lain -> SRV-Yan | Layanan selain di atas | Tolak |
| 4 | IF-105 -> seluruh tujuan selain SRV-Yan | Seluruh layanan | Tolak |
| 5 | Ruang Dosen dan IF-106 -> IF-105 | Seluruh layanan | Izinkan |

### Problem E.1 - Policy Akses Antar-Subnet

#### Langkah Kerja - (a)

**Answer:**

- /ip firewall filter rules on R3 protecting SRV-Yan (established/related, invalid, DNS, HTTP, ICMP, SSH from Ruang Dosen, drop+log the rest)

  ![image](assets/soal-e/01.png)

#### Langkah Kerja - (b)

**Answer:**

- /ip firewall filter rules on R2 restricting IF-105 (established/related, invalid, DNS, HTTP, ICMP to SRV-Yan only, drop+log the rest from ether1)

  ![image](assets/soal-e/02.png)

#### Langkah Kerja - (c)

**Answer:**

- SSH server setup on SRV-Yan (ssh-keygen -A, sshd_config, passwd root, /usr/sbin/sshd -D -f /root/sshd_config)

  ![image](assets/soal-e/03.png)

  ![image](assets/soal-e/04.png)

#### Langkah Kerja - (d)

**Answer - Tabel Pengujian:**

| No | Dari | Pengujian | Prediksi | Hasil |
| --- | --- | --- | --- | --- |
| 1 | Aegir | `nslookup www.netics.org` | Berhasil | ![image](assets/soal-e/05.png) |
| 2 | Aegir | `curl http://www.netics.org` | Berhasil | ![image](assets/soal-e/06.png) |
| 3 | Aegir | `ping [IP Prefix].1.20` | Berhasil | ![image](assets/soal-e/07.png) |
| 4 | Aegir | `ssh <user>@[IP Prefix].1.20` | Gagal | ![image](assets/soal-e/08.png) |
| 5 | Aegir | `ping <IP Kazdel>` | Gagal | ![image](assets/soal-e/09.png) |
| 6 | Aegir | `ping [IP Prefix].0.1` (gateway sendiri) | Berhasil | ![image](assets/soal-e/10.png) |
| 7 | Kazdel | `ping <IP Aegir>` | Berhasil | ![image](assets/soal-e/11.png) |
| 8 | Kazdel | `ssh <user>@[IP Prefix].1.20` | Berhasil | ![image](assets/soal-e/12.png) |
| 9 | Lungmen | `ssh <user>@[IP Prefix].1.20` | Berhasil | ![image](assets/soal-e/13.png) |

#### Langkah Kerja - (e)

**Answer:**

- /ip firewall filter print stats on R2 and R3
- /log print where message~"DROP"

  ![image](assets/soal-e/14.png)

  ![image](assets/soal-e/15.png)

AJK
