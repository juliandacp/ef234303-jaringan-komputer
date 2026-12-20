| Name                    | NRP        | Kelas     |
| ---                     | ---        | ----------|
| Julianda Caesar Prakoso | 5025251028 | C         |

> [!IMPORTANT]
> Remember to use the IP prefix allocation provided earlier for this pre-lab assignment (pra-praktikan) and for future ones.
> Access it on [Linktree](https://linktr.ee/jarkom)

> [!TIP]
> **Due Date : `26th November 2026, 23.00 WIB`**

#### Put your GNS3 Project files here (gdrive or github upload)!

[pra-praktikum-modul-4.gns3project](https://drive.google.com/file/d/1FKvQBI8g1I-Qgoovy8fieGw2XmNP3-VQ/view?usp=drive_link)

---

## Bagian A - Perencanaan: VLSM, Interface, dan Routing Table

> [!NOTE]
> Bagian ini dikerjakan di atas kertas (boleh tulisan tangan yang difoto dengan jelas) dan menjadi acuan alamat untuk Bagian B, C, dan D.
> 
> *This section is to be completed on paper (handwritten work is acceptable, provided it is clearly photographed) and will serve as a reference for Sections B, C, and D.*

### Problem A.1 - Perhitungan VLSM untuk Seluruh Segmen

> Sebuah kompleks laboratorium memperoleh satu alokasi alamat `[IP Prefix].20.0/24` untuk melayani tiga ruang, yaitu Ruang Kelas IF-106 (±50 perangkat), Ruang Kelas IF-105 (±40 perangkat), dan Ruang Dosen (±10 perangkat). Router setiap ruang dihubungkan melalui tiga link point-to-point (R1–R2, R2–R3, dan R3–R1), serta melalui dua shared backbone segment (Backbone A dan Backbone B) yang dirancang dapat menampung hingga enam router. Sisa alokasi dicadangkan untuk penambahan Ruang Baca (±35 perangkat) pada Bagian D. Hitunglah pembagian VLSM untuk seluruh segmen tersebut.
> 
> *A laboratory complex receives a single allocation, [IP Prefix].20.0/24, to serve three rooms: Classroom IF-106 (±50 devices), Classroom IF-105 (±40 devices), and the Lecturer Room (±10 devices). The routers of each room are connected through three point-to-point links (R1–R2, R2–R3, and R3–R1) and through two shared backbone segments (Backbone A and Backbone B) designed to accommodate up to six routers. The remaining space is reserved for the Reading Room (±35 devices) added in Part D. Calculate the VLSM division for all segments.*

**Langkah Kerja:**
> Silahkan mengikuti langkah kerja yang diberikan dalam soal pra-praktikum modul 4 di bagian Problem A.1
>
> *Please follow the work steps given in the module 4 pre-practicum questions in the Problem A.1 section*

**Answer: (fill the table and provide your VLSM calculation by hand)**

| No | Segmen | Kebutuhan Host | Prefix (/xx) | Network Address | Broadcast Address |
| --- | --- | --- | --- | --- | --- |
| 1 | IF-106 | ±50 | /26 | 10.166.20.0 | 10.166.20.63 |
| 2 | IF-105 | ±40 | /26 | 10.166.20.64 | 10.166.20.127 |
| 3 | Ruang Dosen | ±10 | /28 | 10.166.20.128 | 10.166.20.143 |
| 4 | Backbone A | hingga 6 router | /29 | 10.166.20.144 | 10.166.20.151 |
| 5 | Backbone B | hingga 6 router | /29 | 10.166.20.152 | 10.166.20.159 |
| 6 | Link R1–R2 | 2 | /30 | 10.166.20.160 | 10.166.20.163 |
| 7 | Link R2–R3 | 2 | /30 | 10.166.20.164 | 10.166.20.167 |
| 8 | Link R3–R1 | 2 | /30 | 10.166.20.168 | 10.166.20.171 |
| 9 | Ruang Baca (cadangan) | ±35 | /26 | 10.166.20.192 | 10.166.20.255 |

**VLSM Calculation**

![image](assets/soal-a/01.jpeg)

![image](assets/soal-a/02.jpeg)

### Problem A.2 - Rencana Interface dan Routing Table: Chain Topology

> Pada tahap awal (Bagian B), ketiga router disusun dalam chain topology: R1 terhubung ke R2 melalui link R1–R2, dan R2 terhubung ke R3 melalui link R2–R3. Link R3–R1 belum dipasang. Susunlah rencana alamat setiap interface dan routing table yang seharusnya terbentuk pada setiap router.
> 
> *In the initial stage (Part B), the three routers are arranged in a chain topology: R1 connects to R2 through link R1–R2, and R2 connects to R3 through link R2–R3. Link R3–R1 is not installed yet. Prepare the address plan for every interface and the routing table that should be formed on each router.*

**Langkah Kerja:**
> Silahkan mengikuti langkah kerja yang diberikan dalam soal pra-praktikum modul 4 di bagian Problem A.2
>
> *Please follow the work steps given in the module 4 pre-practicum questions in the Problem A.2 section*

**Answer - Tabel Alokasi Interface (rencana):**

| Router | ether1 (LAN) | ether2 | ether3 |
| --- | --- | --- | --- |
| R1 | 10.166.20.129/28 | 10.166.20.161/30 | - (not used yet) |
| R2 | 10.166.20.65/26 | 10.166.20.162/30 | 10.166.20.165/30 |
| R3 | 10.166.20.1/26 | 10.166.20.166/30 | - (not used yet) |

**Answer - Routing Table (rencana):**

> Metode dapat diisi seperti "Terhubung Langsung" atau "Static".

| Router | Destination Network | Next Hop | Outgoing Interface | Metode |
| --- | --- | --- | --- | --- |
| R1 | Ruang Dosen | - | ether1 | Terhubung Langsung |
| R1 | Link R1–R2 | - | ether2 | Terhubung Langsung |
| R1 | IF-105 | 10.166.20.162/30 | ether2 | Static |
| R1 | IF-106 | 10.166.20.162/30 | ether2 | Static |
| R2 | IF-105 | - | ether1 | Terhubung Langsung |
| R2 | Link R1–R2 | - | ether2 | Terhubung Langsung |
| R2 | Link R2–R3 | - | ether3 | Terhubung Langsung |
| R2 | Ruang Dosen | 10.166.20.161/30 | ether2 | Static |
| R2 | IF-106 | 10.166.20.166/30 | ether3 | Static |
| R3 | IF-106 | - | ether1 | Terhubung Langsung |
| R3 | Link R2–R3 | - | ether2 | Terhubung Langsung |
| R3 | Ruang Dosen | 10.166.20.165/30 | ether2 | Static |
| R3 | IF-105 | 10.166.20.165/30 | ether2 | Static |

### Problem A.3 - Beban Konfigurasi Static Routing

> Pengelola jaringan perlu memperkirakan beban pengelolaan static routing apabila jumlah ruang terus bertambah. Diasumsikan setiap router melayani tepat satu LAN dan seluruh router saling terjangkau. Hitunglah jumlah static route yang diperlukan untuk berbagai jumlah router.
> 
> *The network administrator needs to estimate the static routing management workload as the number of rooms keeps growing. Assume each router serves exactly one LAN and all routers must reach each other. Calculate the number of static routes required for different numbers of routers.*

**Langkah Kerja:**
> Silahkan mengikuti langkah kerja yang diberikan dalam soal pra-praktikum modul 4 di bagian Problem A.3
> 
> *Please follow the work steps given in the module 4 pre-practicum questions in the Problem A.3 section*

**Answer:**

| Jumlah Router (n) | Static Route per Router | Total Tanpa Cadangan | Total Dengan Cadangan | Router yang Diubah saat Menambah 1 Ruang |
| --- | --- | --- | --- | --- |
| 3 | 2 | 6 | 12 | 4 |
| 4 | 3 | 12 | 24 | 5 |
| 10 | 9 | 90 | 180 | 11 |
| n | n - 1 | n(n - 1) | 2n(n - 1) | n + 1 |

## Bagian B - Static Routing pada Chain Topology

### Tabel Alokasi Acuan

> Tabel berikut merupakan alokasi acuan yang digunakan pada seluruh langkah kerja di Bagian B, C, dan D. Silahkan diisi berdasarkan hasil perhitungan pada problem A.1 dan A.2 dan kolom alamat yang digunakan bisa menyesuaikan dengan menggunakan IP Prefix masing-masing.
> 
> *The following table serves as a reference for the allocations to be used throughout the work steps in Sections B, C, and D. Please fill it in based on the calculation results from problems A.1 and A.2; the address columns may be adjusted according to the respective IP prefixes.*

| Segmen | Blok VLSM (/xx) | Alamat IP yang Digunakan |
| --- | --- | --- |
| IF-106 | 10.166.20.0/26 | R3 (ether1): [10.166.20.1] <br> Kazdel (eth0): [10.166.20.10] |
| IF-105 | 10.166.20.64/26 | R2 (ether1): [10.166.20.65] <br> Yan (eth0): [10.166.20.70] |
| Ruang Dosen | 10.166.20.128/28 | R1 (ether1): [10.166.20.129] <br> Lungmen (eth0): [10.166.20.130] <br> Laterano (eth0): [10.166.20.131] |
| Backbone A | 10.166.20.144/29 | R1: [10.166.20.145] / R2: [10.166.20.146] / R3: [10.166.20.147] / R4: [10.166.20.148] (all ether4) |
| Backbone B | 10.166.20.152/29 | R1: [10.166.20.153] / R2: [10.166.20.154] / R3: [10.166.20.155] / R4: [10.166.20.156] (all ether5) |
| Link R1–R2 | 10.166.20.160/30 | R1 (ether2): [10.166.20.161] <br> R2 (ether2): [10.166.20.162] |
| Link R2–R3 | 10.166.20.164/30 | R2 (ether3): [10.166.20.165] <br> R3 (ether2): [10.166.20.166] |
| Link R3–R1 | 10.166.20.168/30 | R1 (ether3): [10.166.20.169] <br> R3 (ether3): [10.166.20.170] |
| Ruang Baca | 10.166.20.192/26 | R4 (ether1): [10.166.20.193] <br> Higashi (eth0): [10.166.20.200] |


### Problem B.1 - Membangun Chain Topology dan Mengamati Connected Route

> Bangunlah topologi sesuai Gambar B.1. Seluruh router dimulai dari konfigurasi kosong, kemudian diberi identitas dan alamat interface sesuai Tabel Alokasi Acuan. Belum ada satu pun static route yang dipasang. Amati isi routing table awal dan uji konektivitas antar ruang.
> 
> *Build the topology shown in Figure B.1. All routers start from an empty configuration, then receive an identity and interface addresses according to the Reference Allocation Table. No static route is installed yet. Observe the initial routing table and test connectivity between rooms.*

**Answer:**

| No | Parameter/Aspek | Field/Perintah | Hasil Observasi (screenshot) |
| --- | --- | --- | --- |
| 1 | Alamat interface R1, R2, R3 | `/ip address print` | ![image](assets/soal-b/01.png) <br>![image](assets/soal-b/02.png) <br>![image](assets/soal-b/03.png) |
| 2 | Routing table awal | `/ip route print` | ![image](assets/soal-b/04.png) <br>![image](assets/soal-b/05.png) <br>![image](assets/soal-b/06.png) |
| 3 | Hasil ping ke R2 (.162) | `ping` | **Prediksi** <br>Prediksi ping -c 3 10.166.20.162 (menuju interface ether2 R2), pengujian ping ini diprediksi akan gagal (request timeout / 100% packet loss). Secara forward path, paket ICMP Echo Request dari Laterano berhasil diteruskan oleh R1 menuju R2 karena jaringan 10.166.20.160/30 terhubung langsung (directly connected) pada interface ether2 R1. Namun, ketika R2 hendak mengirimkan balasan (ICMP Echo Reply) kembali ke alamat asal Laterano (10.166.20.131), R2 memeriksa routing table-nya dan tidak menemukan entri rute menuju jaringan Ruang Dosen (10.166.20.128/28), sehingga paket balasan tersebut dibuang (drop) oleh R2. <br><br>Prediksi ping -c 3 10.166.20.70 (menuju host Yan di IF-105), pengujian ping ini juga diprediksi gagal dengan pesan balasan Destination Net Unreachable. Paket dari Laterano dikirimkan terlebih dahulu ke default gateway-nya, yaitu R1 (10.166.20.129). Karena R1 saat ini hanya memiliki informasi rute untuk jaringan yang terhubung langsung dengannya (10.166.20.128/28 dan 10.166.20.160/30) serta belum memiliki static route menuju jaringan LAN IF-105 (10.166.20.64/26), R1 menolak (drop) paket tersebut pada hop pertama dan mengirimkan notifikasi Destination Net Unreachable kembali ke Laterano. <br><br> ![image](assets/soal-b/07.png) <br>Hasil pengujian ping dari host Laterano (10.166.20.131) membuktikan bahwa komunikasi antar-subnet memerlukan ketersediaan jalur pergi (forward route) maupun jalur pulang (return route) pada setiap router yang dilalui. Pada pengujian pertama menuju interface ether2 R2 (10.166.20.162), paket ICMP Echo Request berhasil diteruskan oleh R1 ke R2 karena jaringan 10.166.20.160/30 berstatus directly connected pada R1, namun pengujian berakhir dengan request timeout (100% packet loss) karena R2 belum memiliki entri rute menuju jaringan Ruang Dosen (10.166.20.128/28) sehingga paket balasan (Echo Reply) dibuang oleh R2. Sementara itu, pada pengujian kedua menuju alamat 10.166.20.30, kegagalan langsung terjadi pada hop pertama dengan munculnya pesan Destination Net Unreachable dari R1 (10.166.20.129), sebab routing table R1 saat ini hanya mengenal jaringan yang terhubung langsung dengannya dan tidak mengetahui jalur menuju subnet tujuan tersebut. |

### Problem B.2 - Static Route Multi-Hop, Forward dan Return Path, dan Anatomi Datagram

> Pasanglah static route sesuai rencana Problem A.2 agar ketiga ruang saling terjangkau. Pemasangan dilakukan secara bertahap untuk membuktikan bahwa return route sama pentingnya dengan forward route. Selanjutnya, amati perjalanan sebuah datagram di setiap hop melalui capture Wireshark (filter `icmp`).
> 
> *Install static routes according to the Problem A.2 plan so that the three rooms can reach each other. The routes are installed gradually to prove that the return route is as important as the forward route. Then observe the journey of one datagram at every hop through Wireshark captures.*

**Answer:**

| No | Parameter/Aspek | Field/Perintah | Hasil Observasi (screenshot) |
| --- | --- | --- | --- |
| 1 | Prediksi ping ke Kazdel sebelum R3 dikonfigurasi | - | Ping dari Laterano ke Kazdel akan gagal (100% packet loss) |
| 2 | Hasil ping dan traceroute dari R3 | `ping`, `/tool traceroute` | ![image](assets/soal-b/08.png) <br>![image](assets/soal-b/09.png) |
| 3 | Routing table R1, R2, R3 lengkap | `/ip route print` | ![image](assets/soal-b/10.png) <br>![image](assets/soal-b/11.png) <br>![image](assets/soal-b/12.png)|
| 4 | Path Ruang Dosen → IF-105 | `mtr` | ![image](assets/soal-b/13.png) |
| 5 | Path Ruang Dosen → IF-106 | `mtr` | ![image](assets/soal-b/14.png) |
| 6 | Path IF-106 → Ruang Dosen | `mtr` | ![image](assets/soal-b/15.png) |
| 7 | TTL pada LAN Ruang Dosen, link R1–R2, link R2–R3 | `ip.ttl` | ![image](assets/soal-b/16.png) <br>![image](assets/soal-b/17.png) <br>![image](assets/soal-b/18.png) |
| 8 | Protocol dan Header Checksum pada ketiga capture | `ip.proto`, `ip.checksum` | ![image](assets/soal-b/19.png) <br>![image](assets/soal-b/20.png) <br>![image](assets/soal-b/21.png) |

### Problem B.3 - Manipulasi Route: Summarization, Longest Prefix Match, dan Routing Loop

> Setelah seluruh ruang saling terjangkau, path datagram dimanipulasi secara sengaja untuk memahami cara router memilih route. Setiap manipulasi diawali dengan prediksi dan diakhiri dengan pengembalian konfigurasi ke kondisi semula.
> 
> *After all rooms can reach each other, the datagram path is deliberately manipulated to understand how routers choose routes. Each manipulation starts with a prediction and ends by restoring the configuration to its original state.*

**Answer:**

| No | Parameter/Aspek | Field/Perintah | Hasil Observasi (screenshot) |
| --- | --- | --- | --- |
| 1 | Routing table R1 setelah summarization | `/ip route print` | ![image](assets/soal-b/22.png) |
| 2 | Konektivitas ke IF-105 dan IF-106 setelah summarization | `ping` | ![image](assets/soal-b/23.png) |
| 3 | Prediksi dan hasil uji LPM (.10, .1, .70) | `ping` | **Prediksi** <br>Ketika pengujian ping dilakukan dari Laterano setelah penambahan host route 10.166.20.10/32 bertipe blackhole pada R1, pengiriman paket menuju host Kazdel (10.166.20.10) diprediksi mengalami packet loss (timeout), sedangkan pengujian menuju interface ether1 R3 (10.166.20.1) dan host Yan (10.166.20.70) kemungkinan besar tetap berhasil menerima balasan (reply). Hal ini terjadi karena berdasarkan prinsip longest prefix match, router R1 akan memprioritaskan entri rute dengan prefix terpanjang dan paling spesifik untuk setiap tujuan. Paket menuju 10.166.20.10 cocok dengan dua entri sekaligus (10.166.20.0/25 dan 10.166.20.10/32), sehingga R1 memilih rute /32 yang lebih spesifik dan membuang paket tersebut secara diam-diam (blackhole) tanpa mengirimkan pesan kesalahan ICMP. Sebaliknya, alamat 10.166.20.1 dan 10.166.20.70 berada di luar cakupan rute /32 tersebut sehingga R1 tetap meneruskannya melalui summary route 10.166.20.0/25 menuju R2 dan tujuan masing-masing secara normal. <br><br>![image](assets/soal-b/24.png) |
| 4 | Message yang diterima pengirim saat loop | `ping` | ![image](assets/soal-b/25.png) |
| 5 | Nilai TTL Echo Request yang sama pada capture R1–R2 | `ip.ttl` | ![image](assets/soal-b/26.png) |
| 6 | Konektivitas setelah konfigurasi dikembalikan | `ping` | ![image](assets/soal-b/27.png) |

## Bagian C - Redundansi dan Dynamic Routing OSPF pada Topologi Ring

**Topologi:**

![image](assets/soal-c/01.png)

**Langkah Kerja:**
> Silahkan mengikuti langkah kerja yang diberikan dalam soal pra-praktikum modul 4 di bagian Problem C.1 dam C.2
> 
> *Please follow the work steps given in the module 4 pre-practicum questions in the Problem C.1 and C.2 section*

### Problem C.1 - Redundant Link dengan Static Routing

> Pengelola jaringan menambahkan link langsung antara R3 dan R1 agar Ruang Dosen dan IF-106 memiliki path yang lebih pendek sekaligus backup path. Path baru ini terlebih dahulu dimanfaatkan dengan static routing, kemudian diuji ketika link tersebut terputus.
> 
> *The network administrator adds a direct link between R3 and R1 so that the Lecturer Room and IF-106 have a shorter path as well as a backup path. The new path is first used with static routing, then tested when the link fails.*


#### Langkah Kerja - (a)
 
**Answer:**
 
- IP address configuration on R1 ether3 and R3 ether3

  ![image](assets/soal-c/02.png)

  ![image](assets/soal-c/03.png)

- static route added on R1 (IF-106 langsung via R3) and on R3 (Ruang Dosen langsung via R1, distance=10)
  
  ![image](assets/soal-c/04.png)
  
  ![image](assets/soal-c/05.png)
 
#### Langkah Kerja - (b)
 
**Answer:**
 
- mtr path Ruang Dosen -> IF-106 (compare hop count with Problem B.2)
  
  ![image](assets/soal-c/06.png)
 
#### Langkah Kerja - (c)
 
**Answer:**
 
Prediksi:
Ketika direct route menuju Ruang Dosen pada R3 dinonaktifkan sementara, komunikasi antara Ruang Dosen dan IF-106 diprediksi tetap berhasil, namun paket dari kedua arah akan menempuh jalur yang berbeda (asymmetric path). Pada arah pengiriman dari Laterano (10.166.20.131) menuju Kazdel (10.166.20.10), paket kemungkinan besar melewati jalur langsung Laterano -> R1 (10.166.20.129) -> R3 (10.166.20.170) -> Kazdel tanpa melalui R2, karena rute langsung 10.166.20.0/26 pada R1 masih aktif dan dipilih di atas summary route 10.166.20.0/25 berdasarkan aturan longest prefix match. Sebaliknya, pada arah dari Kazdel menuju Laterano, paket diprediksi menempuh jalur memutar Kazdel -> R3 (10.166.20.1) -> R2 (10.166.20.165) -> R1 (10.166.20.161) -> Laterano, sebab rute utama 10.166.20.128/28 via ether3 pada R3 sedang nonaktif sehingga R3 mengalihkan trafik menggunakan backup route (distance=10) melalui R2 sebelum diteruskan ke R1 dan sampai ke tujuan.

- mtr from Laterano to Kazdel (route disabled on R3)
  
  ![image](assets/soal-c/07.png)

- mtr from Kazdel to Laterano (reverse direction)
  
  ![image](assets/soal-c/08.png)
 
#### Langkah Kerja - (d)
 
**Answer:**
 
Prediksi:

Ketika link R1–R3 di-suspend pada GNS3 tanpa mengaktifkan fitur gateway check, trafik kemungkinan besar tidak akan berpindah melalui R2 dan proses ping dari Laterano menuju Kazdel akan terputus (timeout). Fitur suspend pada GNS3 hanya menghentikan pengiriman paket pada kabel virtual tanpa memutus status fisik (link down) interface ether3 di sisi MikroTik CHR, sehingga interface ether3 pada R1 maupun R3 tetap terbaca aktif (running). Karena interface tidak terdeteksi mati dan static route belum dilengkapi mekanisme pemantauan next hop (check-gateway), router R1 tetap menganggap direct route 10.166.20.0/26 via 10.166.20.170 aktif dan memprioritaskannya di atas summary route 10.166.20.0/25 yang mengarah ke R2. Akibatnya, paket terus dikirimkan ke jalur R1–R3 yang sedang terblokir dan tidak pernah dialihkan ke jalur cadangan melalui R2.

- ping -O 10.166.20.10 output during suspend

  ![image](assets/soal-c/09.png)

- /interface print where name=ether3 (on R1)
- /ip route print where dst-address=10.166.20.0/26 (on R1)
  
  ![image](assets/soal-c/10.png)
 
#### Langkah Kerja - (e)
 
**Answer:**
 
put your answer here (and screenshot) for:
- check-gateway=ping configuration on R1 and R3
  
  ![image](assets/soal-c/11.png)

  ![image](assets/soal-c/12.png) 

- recorded downtime duration before traffic switches to R2

  ![image](assets/soal-c/13.png)

### Problem C.2 - OSPF pada Topologi Ring

> Seluruh static route digantikan oleh OSPF. Setiap router hanya meng-advertise interface miliknya sendiri, dan routing table dibentuk secara otomatis melalui pertukaran informasi inter-router. Amati neighbor, route yang terbentuk, serta perilaku OSPF ketika salah satu link terputus.
>
> *All static routes are replaced by OSPF. Each router only advertises its own interfaces, and the routing table is built automatically through the exchange of information between routers. Observe the neighbors, the routes formed, and OSPF behavior when one link fails.*

#### Langkah Kerja - (a)
 
**Answer:**
 
- /ip route remove [find where static]
- /ip route print (routing table containing only connected routes)
  
  ![image](assets/soal-c/14.png)

  ![image](assets/soal-c/15.png)

  ![image](assets/soal-c/16.png)
 
#### Langkah Kerja - (b)
 
**Answer:**
 
- /routing ospf instance, area, and interface-template configuration on R1, R2, R3

  ![image](assets/soal-c/17.png)

  ![image](assets/soal-c/18.png)

  ![image](assets/soal-c/19.png)

#### Langkah Kerja - (c)
 
**Answer:**
 
- /routing ospf neighbor print
- /routing ospf interface print
- /ip route print where ospf

  ![image](assets/soal-c/20.png)

  ![image](assets/soal-c/21.png)

  ![image](assets/soal-c/22.png)
 
#### Langkah Kerja - (d)
 
**Answer:**
 
Prediksi:

Ketika link R1–R3 di-suspend, komunikasi ping dari Laterano (10.166.20.131) menuju Kazdel (10.166.20.10) diperkirakan akan terputus sementara lalu pulih secara otomatis dengan mengalihkan rute melalui jalur cadangan R2 (Laterano → R1 → R2 → R3 → Kazdel), yang ditandai dengan berubahnya nilai TTL balasan dari ttl=62 menjadi ttl=61. Proses pemulihan (OSPF convergence) ini diperkirakan memakan waktu sekitar 30 hingga 40 detik karena fitur suspend pada GNS3 hanya memblokir aliran paket tanpa memutus status fisik interface (ether3 tetap Running). Akibatnya, router tidak langsung mendeteksi link down dan harus menunggu habisnya Dead Interval (standar 40 detik pada jaringan point-to-point, atau empat kali Hello Interval 10 detik) sebelum menyatakan neighbor R3 pada ether3 mati, memperbarui LSA, serta menghitung ulang jalur terpendek baru melewati R2.

- continuous ping result and recorded recovery duration
- R1 routing table and neighbor list while link is suspended
- observation after Resume (direct path returning)

  ![image](assets/soal-c/23.png)
  
  ![image](assets/soal-c/24.png)

  ![image](assets/soal-c/25.png)


## Bagian D - Backbone Ganda dan Skalabilitas Dynamic Routing

**Topologi:**

![image](assets/soal-d/01.png)

**Langkah Kerja:**
> Silahkan mengikuti langkah kerja yang diberikan dalam soal pra-praktikum modul 4 di bagian Problem D.1 dan D.2
> 
> *Please follow the work steps given in the module 4 pre-practicum questions in the Problem D.1 and D.2 section*

### Problem D.1 - Migrasi ke Backbone Ganda

> Link point-to-point dari Bagian C dinonaktifkan dan digantikan oleh Backbone A dan Backbone B, sehingga setiap router memiliki dua uplink. Amati pemilihan DR/BDR, ECMP, dan pemulihan saat salah satu backbone terganggu.
> 
> *Campus network designs commonly connect the router of each building to two shared backbones, so each router has two uplinks without needing a dedicated link between every pair of routers. The point-to-point links from Part C are disabled and replaced by Backbone A and Backbone B. Observe the DR/BDR election, ECMP, and recovery when one backbone fails.*

#### Langkah Kerja - (a)
 
**Answer:**
 
- topology after adding Backbone A and Backbone B switches and connections

  ![image](assets/soal-d/01.png)
 
#### Langkah Kerja - (b)

**Answer:**
 
- /interface disable ether2,ether3 on R1, R2, R3
- backbone IP address configuration (ether4, ether5)
- /routing ospf interface-template addition for ether4,ether5

  ![image](assets/soal-d/02.png)

  ![image](assets/soal-d/03.png)

  ![image](assets/soal-d/04.png)

#### Langkah Kerja - (c)
 
**Answer:**
 
- /routing ospf neighbor print
- /routing ospf interface print (DR/BDR roles on Backbone A and Backbone B)
  
  ![image](assets/soal-d/05.png)

  ![image](assets/soal-d/06.png)

  ![image](assets/soal-d/07.png)
 
#### Langkah Kerja - (d)
 
**Answer:**
 
Prediksi:

Untuk menuju jaringan IF-106 (10.166.20.0/26), router R1 diperkirakan hanya memiliki 1 gateway dalam routing table-nya, yaitu melalui jalur langsung ke R3 (10.166.20.170%ether3). Hal ini terjadi karena OSPF menentukan rute terbaik berdasarkan akumulasi nilai cost (metrik) terendah. Dengan nilai cost bawaan yang sama pada setiap interface (umumnya bernilai 10), jalur langsung R1 → R3 → IF-106 memiliki total cost sebesar 20, sedangkan jalur memutar melalui R2 (R1 → R2 → R3 → IF-106) memiliki total cost sebesar 30. Karena metrik kedua jalur tidak sama, OSPF tidak mengaktifkan Equal-Cost Multi-Path (ECMP) dan hanya memasang satu jalur dengan cost terkecil.

- /ip route print detail where dst-address=10.166.20.0/26 (on R1)
  
  ![image](assets/soal-d/08.png)
 
#### Langkah Kerja - (e)
 
**Answer:**
 
- continuous ping observation during Backbone A link suspend/resume
- gateway change on R1 and downtime duration

  ![image](assets/soal-d/09.png)

  ![image](assets/soal-d/10.png)
 
#### Langkah Kerja - (f)

**Answer:**
 
- priority=0 configuration on R1
- /interface disable/enable ether4,ether5
- /routing ospf interface print (R1 role before and after re-election)

  ![image](assets/soal-d/11.png)

### Problem D.2 - Penambahan Ruang Baca melalui R4

> Ruang Baca (±35 perangkat) ditambahkan melalui router baru R4 yang terhubung ke kedua backbone. Konfigurasi R1, R2, dan R3 tidak boleh diubah sama sekali. Buktikan bahwa Ruang Baca dapat dijangkau dari seluruh ruang hanya dengan mengonfigurasi R4.
> 
> *The Reading Room (±35 devices) is added through a new router, R4, connected to both backbones. The configuration of R1, R2, and R3 must not be changed at all. Prove that the Reading Room can be reached from every room by configuring R4 only.*

#### Langkah Kerja - (a)
 
**Answer:**
 
![image](assets/soal-d/12.jpeg)
 
#### Langkah Kerja - (b)
 
**Answer:**
 
- topology after adding R4, switch, and Higashi

  ![image](assets/soal-d/01.png)

- R4 IP address configuration (ether1, ether4, ether5)
- R4 OSPF instance/area/interface-template configuration

  ![image](assets/soal-d/13.png)

- Higashi address and default gateway configuration

  ![image](assets/soal-d/14.png)
 
#### Langkah Kerja - (c)
 
**Answer:**
 

- /ip route print where dst-address=10.166.20.192/26 (on R1, without touching R1 config)

  ![image](assets/soal-d/15.png)

- mtr from Ruang Dosen (Laterano) to Higashi

  ![image](assets/soal-d/16.png)
 
#### Langkah Kerja - (d)
 
**Answer:**
 
case4-R1: https://github.com/Praktikum-NETICS-2026/jarkom-pra-praktikum-modul4-jarkom-c12/blob/master/export/case4-R1.rsc

case4-R2: https://github.com/Praktikum-NETICS-2026/jarkom-pra-praktikum-modul4-jarkom-c12/blob/master/export/case4-R2.rsc

case4-R3: https://github.com/Praktikum-NETICS-2026/jarkom-pra-praktikum-modul4-jarkom-c12/blob/master/export/case4-R3.rsc

case4-R4: https://github.com/Praktikum-NETICS-2026/jarkom-pra-praktikum-modul4-jarkom-c12/blob/master/export/case4-R4.rsc

## Tugas Mandiri

> Sebuah gedung baru memperoleh alokasi `[IP Prefix].50.0/24` untuk tiga ruang, yaitu Lab Jaringan (±60 host), Lab Sistem Cerdas (±25 host), dan Ruang Server (±6 host). Router RA, RB, dan RC yang melayani ketiga ruang tersebut disusun dalam chain topology RA–RB–RC dengan dua link point-to-point. Seluruh tahapan dikerjakan di atas kertas, **tanpa GNS3**, dengan menerapkan konsep Bagian A dan B.
> 
> *A new building receives the allocation [IP Prefix].50.0/24 for three rooms: the Network Lab (±60 hosts), the Intelligent Systems Lab (±25 hosts), and the Server Room (±6 hosts). Routers RA, RB, and RC serving these rooms are arranged in a chain topology RA–RB–RC with two point-to-point links. All stages are done on paper, **without GNS3**, applying the concepts of Parts A and B.*

> Detail Tugas Mandiri bisa dilihat di dokumen pra praktikum modul 4 di bagian Tugas Mandiri
>
> *Details of Independent Assignments can be seen in the module 4 pre-practicum document in the Independent Assignments section*

**Gambar Perencanaan VLSM - VLSM Planning Diagram**

  ![image](assets/soal-e/01.jpeg)

  ![image](assets/soal-e/02.jpeg)

**Answer - Tabel Perhitungan VLSM:**

| No | Parameter | Lab Jaringan (±60) | Lab Sistem Cerdas (±25) | Ruang Server (±6) | Link RA–RB | Link RB–RC |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Prefix | /26 | /27 | /29 | /30 | /30 |
| 2 | Network Address | 10.166.50.0 | 10.166.50.64 | 10.166.50.96 | 10.166.50.104 | 10.166.50.108 |
| 3 | Broadcast Address | 10.166.50.63 | 10.166.50.95 | 10.166.50.103 | 10.166.50.107 | 10.166.50.111 |
| 4 | Rentang Host Valid | 10.166.50.1 - 10.166.50.62 | 10.166.50.65 - 10.166.50.94 | 10.166.50.97 - 10.166.50.102 | 10.166.50.105 - 10.166.50.106 | 10.166.50.109 - 10.166.50.110 |

**Answer - Soal 4 (backup route via RC–RA):**

![image](assets/soal-e/03.jpeg)

AJK
