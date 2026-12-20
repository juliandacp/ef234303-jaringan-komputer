| Name                    | NRP        | Kelas     |
| ---                     | ---        | ----------|
| Julianda Caesar Prakoso | 5025251028 | C         |

> [!IMPORTANT]
> Remember to use the IP prefix allocation provided earlier for this pre-lab assignment (pra-praktikan) and for future ones.
> Access it on [Linktree](https://linktr.ee/jarkom)

> [!TIP]
> **Due Date : `5th November 2026, 23.00 WIB`**

#### Put your GNS3 Project files here (gdrive or github upload)!

[pra-praktikum-modul-3.gns3project](https://drive.google.com/file/d/1KgdmrjY4MJAQ5p5hVJy5_j7jL1dYV26B/view?usp=drive_link)

---

# Bagian A - Reliable Data Transfer pada Kondisi Normal

## A.3 - Persiapan Topologi
 
> Langkah kerja, topologi, dan persiapan konfigurasi network (Pre-Praktikum). Seluruh pengujian pada Bagian A - D menggunakan topologi yang sama.
>
> *Work steps, topology, and network configuration preparation (Pre-Practicum). All tests in Parts A - D use the same topology.*
 
#### Soal A.3.1 - Topologi GNS3
 
> Buat topologi sesuai gambar dan tabel pemetaan node.
>
> *Build the topology according to the figure and the node mapping table.*
 
**Answer:**
 
![image](assets/soal-a/01.png)
 
#### Soal A.3.2 - Konfigurasi IP / Network & Static Routing
 
> Tunjukkan konfigurasi `/etc/network/interfaces` tiap router (RhodesIsland, Lungmen, Ursus), command `ip route add` (dapat dikonfigurasikan otomatis melalui `init.sh`), hasil `ip route show` pada ketiga router, serta bukti ping antara Victoria dan Yan.
>
> *Show the `/etc/network/interfaces` config of each router (RhodesIsland, Lungmen, Ursus), the `ip route add` commands (can be automated through `init.sh`), the `ip route show` output on all three routers, and proof of ping between Victoria and Yan.*
 
**Answer:**
 
**Konfigurasi `/etc/network/interfaces`**
- _RhodeIsland_

  ![image](assets/soal-a/02.png)

- _Lungmen_

  ![image](assets/soal-a/03.png)

- _Ursus_

  ![image](assets/soal-a/04.png)

**Commad `ip route add`**
- _RhodeIsland_

  ![image](assets/soal-a/05.png)

- _Lungmen_

  ![image](assets/soal-a/06.png)

- _Ursus_

  ![image](assets/soal-a/07.png)

**Hasil `ip route show`**
- _RhodeIsland_

  ![image](assets/soal-a/08.png)

- _Lungmen_

  ![image](assets/soal-a/09.png)

- _Ursus_

  ![image](assets/soal-a/10.png)

**Bukti _ping_ `Vicotria` dan `Yan`**
- _Victoria_

  ![image](assets/soal-a/11.png)

- _Yan_

  ![image](assets/soal-a/12.png)


#### Soal A.3.3 - NAT dan DNS
 
> Tunjukkan aturan `iptables` MASQUERADE pada RhodesIsland (`-s [IP Prefix].0.0/16 -o eth0`), `nameserver 8.8.8.8` pada `/etc/resolv.conf` di semua node, dan bukti semua node (RhodesIsland, Lungmen, Ursus, Victoria, Yan) dapat `ping google.com`.
>
> *Show the `iptables` MASQUERADE rule on RhodesIsland (`-s [IP Prefix].0.0/16 -o eth0`), `nameserver 8.8.8.8` in `/etc/resolv.conf` on all nodes, and proof that all nodes (RhodesIsland, Lungmen, Ursus, Victoria, Yan) can `ping google.com`.*
 
**Answer:**
 
**Aturan `iptables` MASQUERADE pada RhodeIsland**

![image](assets/soal-a/13.png)

**Bukti `nameserver 8.8.8.8` pada `/etc/resolv.conf` dan dapat `ping google.com`**
- RhodesIsland

  ![image](assets/soal-a/14.png)

- Lungmen

  ![image](assets/soal-a/15.png)

- Ursus

  ![image](assets/soal-a/16.png)

- Victoria 

  ![image](assets/soal-a/17.png)

- Yan

  ![image](assets/soal-a/18.png)
 
#### Soal A.3.4 - DHCP Server (kea-dhcp4) pada Yan dan Victoria
 
> Tunjukkan `/etc/kea/kea-dhcp4.conf` pada Yan (termasuk reservasi Laterano `[IP Prefix].4.15`) dan Victoria menggunakan kea-dhcp4 (bukan udhcpd), bukti `kea-dhcp4` berjalan, serta bukti lease client (`udhcpc -i eth0` dan `ip -br addr`) pada Laterano dan Columbia.
>
> *Show `/etc/kea/kea-dhcp4.conf` on Yan (including the Laterano reservation `[IP Prefix].4.15`) and Victoria using kea-dhcp4 (not udhcpd), proof that `kea-dhcp4` is running, plus client lease evidence (`udhcpc -i eth0` and `ip -br addr`) on Laterano and Columbia.*
 
**Answer:**
 
**Isi `/etc/kea/kea-dhcp4.conf`**
- Yan

  ![image](assets/soal-a/19.png)

- Victoria

  ![image](assets/soal-a/20.png)

**Bukti `kea-dhcp4` berjalan**
- Yan

  ![image](assets/soal-a/21.png)

- Victoria

  ![image](assets/soal-a/22.png)

**Bukti lease client (`udhcpc -i eth0` dan `ip -br addr`)**

- Laterano

  ![image](assets/soal-a/23.png)

- Columbia

  ![image](assets/soal-a/24.png)

#### Soal A.3.5 - HTTP Server pada Laterano
 
> Pastikan Yan dan Laterano terhubung ke internet dan python3 sudah terpasang di Laterano (seperti modul 2). Tunjukkan `/root/myscripts/start_http.sh` yang dijalankan di tmux (split window) serta pembuatan berkas uji dengan `dd` (`tes1000.bin`, `tes10000.bin`, `tes50000.bin`, `tes5M.bin`).
>
> *Make sure Yan and Laterano can access the internet and python3 is installed on Laterano (as in module 2). Show `/root/myscripts/start_http.sh` running in tmux (split window) and the creation of the test files with `dd` (`tes1000.bin`, `tes10000.bin`, `tes50000.bin`, `tes5M.bin`).*
 
**Answer:**
 
![image](assets/soal-a/25.png)
 
#### Soal A.3.6 - Verifikasi Awal dari Columbia
 
> Dari Columbia (VNC/xterm), tunjukkan lease DHCP dari Victoria, `ping` ke `[IP Prefix].4.15`, dan Firefox ke `http://[IP Prefix].4.15:9999` yang menampilkan seluruh berkas uji pada listing.
>
> *From Columbia (VNC/xterm), show the DHCP lease from Victoria, `ping` to `[IP Prefix].4.15`, and Firefox at `http://[IP Prefix].4.15:9999` listing all the test files.*
 
**Answer:**
 
**Leases DHCP dari Victoria**

![image](assets/soal-a/26.png)

**_Ping_ ke `10.166.4.15`**

![image](assets/soal-a/27.png)

**Firefox**

![image](assets/soal-a/28.png)

## Problem A.4 - Three-Way Handshake

> [!NOTE]
> Skenario 1: tanpa gangguan `tc/netem` pada eth1 dan eth2 RhodesIsland. Download `tes10000.bin` dari Columbia ke Laterano (port 9999). Capture Wireshark di **Columbia** dan **Laterano** dengan filter `tcp.port == 9999`.
>
> *Scenario 1: no `tc/netem` disruption on eth1 and eth2 of RhodesIsland. Download `tes10000.bin` from Columbia to Laterano (port 9999). Capture with Wireshark on **Columbia** and **Laterano** using the filter `tcp.port == 9999`.*

 
#### Soal A.4.1 - Persiapan & Prediksi
 
> Pastikan tidak ada qdisc gangguan (`tc qdisc show`/`tc qdisc del`). Tuliskan **prediksi** ISN client pada paket SYN sebelum melihat capture.
>
> *Make sure no disruptive qdisc is active. Write your **prediction** of the client's ISN in the SYN packet before looking at the capture.*
 
**Answer:**

Prediksi saya:

Nilai Sequence Number awal (Initial Sequence Number / ISN) raw atau aktual yang dikirim klien pada paket SYN tidak akan dimulai dari 0, melainkan berupa angka acak yang sangat besar. Sistem operasi selalu menggunakan nilai awal yang diacak secara mandiri (randomized ISN) untuk mencegah serangan pembajakan sesi TCP.

**Screenshot dari `tc qdisc show eth1 / eth2`**

![image](assets/soal-a/29.png)

**Filter dari `tc qdisc show eth1 / eth2`**
- Laterno

  ![image](assets/soal-a/31.png)

- Columbia

  ![image](assets/soal-a/32.png)

Pada kedua tangkapan layar, koneksi TCP sukses dibangun (dilihat dari 3 baris pertama setiap sesi). Klien di Columbia (10.166.3.100) menggunakan port 33948 untuk menghubungi server Laterano (10.166.4.15) di port 9999.
1. SYN: Klien mengirimkan paket SYN (Sequence = 0 relatif).
2. SYN, ACK: Server membalas dengan SYN-ACK (Sequence = 0 relatif, Ack = 1).
3. ACK: Klien menyelesaikan _handshake_ dengan mengirimkan ACK.

Jika dilihat pada baris heksadesimal 0020 dari paket SYN yang disorot, urutan byte-nya dapat dibedah sebagai berikut:
- `04 0f` = 2 byte terakhir dari IP Tujuan (10.166.4.15).
- `84 9c` = 2 byte Source Port (Port 33948).
- `27 0f` = 2 byte Destination Port (Port 9999).
- `dc 9e be f1` = 4 byte Sequence Number (Raw ISN).
- `00 00 00 00` = 4 byte Acknowledgment Number (Nilainya 0 karena ini adalah paket SYN pertama).

Jika dikonversi dari bilangan heksadesimal (DC9EBEF1) ke dalam bilangan desimal, nilai Initial Sequence Number (ISN) sesungguhnya yang dikirimkan oleh klien Columbia pada awal koneksi tersebut adalah 3.701.391.089. Angka ini memvalidasi prediksi bahwa sistem operasi menggunakan angka acak yang sangat besar, bukan 0.

Setelah _handshake_ selesai, klien mengirimkan permintaan `HTTP GET /tes10000.bin`. Server (Laterano) kemudian mengirimkan paket data TCP beruntun yang membawa isi file tersebut, diikuti oleh pesan `HTTP/1.0 200 OK` yang menandakan pengiriman selesai tanpa kendala pada jaringan.

#### Soal A.4.2 - Tabel Observasi Three-Way Handshake

> [!NOTE]
> Untuk parameter 6-8 gunakan capture **Laterano**; untuk 9-10 gunakan capture **Columbia**.
>
> *For items 6-8, use the **Laterano** capture; for 9-10, use the **Columbia** capture.*
 
> Isi tabel berikut berdasarkan capture Wireshark.
>
> *Fill in the following table based on the Wireshark capture.*
 
| No | Parameter/Aspek | Field Wireshark | Instruksi / *Instruction* | Jawaban & Screenshot |
| --- | --- | --- | --- | --- |
| 1 | IP sumber dan tujuan<br>*Source and destination IP* | `ip.src`, `ip.dst` | Pastikan koneksi terjadi antara client (pengirim request) dan server (penerima request).<br>*Make sure the connection is between the client (request sender) and the server (request receiver).* | ![image](assets/soal-a/33.png) <br><br>Pada gambar tersebut, terlihat dengan jelas pada daftar paket di bagian atas bahwa IP `10.166.3.100` (Columbia) bertindak sebagai pengirim (_Source_) untuk paket bernomor 1 yang merupakan paket TCP SYN ke tujuan (_Destination_) `10.166.4.15` (Laterano). Hal ini mengonfirmasi bahwa koneksi diinisiasi dari _client_ (Columbia) ke _server_ (Laterano).|
| 2 | Proses handshake (3 paket awal)<br>*Handshake process (first 3 packets)* | `tcp.flags.syn`, `tcp.flags.ack` | Amati tiga paket pertama: SYN → SYN-ACK → ACK.<br>*Observe the first three packets: SYN → SYN-ACK → ACK.* | ![image](assets/soal-a/34.png) <br><br>Dari hasil tangkapan (capture) paket, terlihat jelas tiga langkah awal pembuatan koneksi TCP yang sering disebut 3-way handshake: <br>Paket 1 (SYN): Client (Columbia, IP `10.166.3.100`) menginisiasi koneksi dengan mengirimkan paket berflag [SYN] ke Server (Laterano, IP `10.166.4.15`) pada port tujuan `9999`. <br>Paket 2 (SYN, ACK): Server (Laterano) merespons permintaan tersebut dengan mengirimkan paket balasan berflag [SYN, ACK] kembali ke Client. <br>Paket 3 (ACK): Client (Columbia) mengonfirmasi bahwa respons dari server telah diterima dengan mengirimkan paket berflag [ACK], sehingga koneksi TCP resmi terbentuk dan siap digunakan untuk transfer data (HTTP). |
| 3 | Prediksi vs aktual: sequence number awal client<br>*Predicted vs actual: client's initial sequence number* | `tcp.seq` (SYN) | Bandingkan prediksi sebelum capture dengan nilai aktual, jelaskan mengapa ISN acak, bukan nol.<br>*Compare your prediction before the capture with the actual value, and explain why the ISN is random, not zero.* | ![image](assets/soal-a/35.png) <br><br>Prediksi saya sebelum melakukan tangkapan (capture) terbukti benar, nilai aktual ISN klien tidak bernilai nol. Pada detail paket TCP (berflag SYN) dari klien, terlihat dengan jelas bahwa nilai sebenarnya adalah `Sequence Number (raw): 1129359678`. Angka 0 yang biasanya terlihat di panel utama hanyalah (`relative sequence number`) buatan Wireshark agar alur paket lebih mudah dibaca oleh manusia. ISN (Initial Sequence Number) selalu diacak (randomized) oleh sistem operasi pada setiap koneksi baru sebagai mekanisme keamanan dasar untuk mencegah serangan pembajakan sesi TCP (TCP Sequence Prediction / Session Hijacking). |
| 4 | Sequence number awal server<br>*Server's initial sequence number* | `tcp.seq` (SYN-ACK) | Tunjukkan byte awal dari sisi server.<br>*Show the initial byte on the server side.* | ![image](assets/soal-a/36.png) <br><br>Nilai Initial Sequence Number (ISN) dari sisi server (Laterano) dapat diamati pada paket balasan kedua dalam proses handshake, yaitu paket yang memiliki flag SYN, ACK. Berdasarkan analisis hex dump di Wireshark pada paket tersebut (baris `0020`), empat byte awal yang merepresentasikan Sequence Number dari server adalah `4b b7 86 99`. Dalam format desimal (raw sequence number), nilai ini setara dengan `1270318745`. Hal ini menunjukkan bahwa, sama halnya dengan client, server juga membangkitkan nomor urut awalnya sendiri secara acak. |
| 5 | ACK setelah handshake<br>*ACK after the handshake* | `tcp.ack` | Tunjukkan bahwa client mengonfirmasi SYN-ACK dari server.<br>*Show that the client acknowledges the server's SYN-ACK.* | ![image](assets/soal-a/37.png) <br><br>Pada tahap akhir dari 3-way handshake, client (Columbia) mengirimkan paket ketiga dengan flag ACK kepada server (Laterano). Paket ini berfungsi sebagai konfirmasi bahwa client telah menerima paket SYN-ACK dari server sebelumnya. Bukti dari konfirmasi ini dapat dilihat pada nilai Acknowledgment Number (raw) yang dikirimkan oleh client, yaitu `1270318746`. Nilai ini merupakan hasil penambahan satu (+1) dari nilai Sequence Number awal (raw) milik server pada paket SYN-ACK sebelumnya (`1270318745`), yang menandakan bahwa client mengharapkan byte selanjutnya dari urutan tersebut. |
| 6 | Verifikasi SEQ segmen berikutnya = SEQ + panjang payload<br>*Verify next segment's SEQ = SEQ + payload length* | `tcp.seq`, `tcp.len` | Pilih satu segmen data di tengah stream (bukan segmen pertama atau terakhir), lalu buktikan secara manual bahwa segmen berikutnya memiliki `tcp.seq` = `tcp.seq` + `tcp.len` segmen ini.<br>*Choose a data segment in the middle of the stream (not the first or last), then manually prove that the next segment has `tcp.seq` = this segment's `tcp.seq` + `tcp.len`.* | `tcp.seq` segmen (Frame 10): 1653<br>`tcp.len` segmen ini (Frame 10): 1448<br>`tcp.seq` berikutnya (Frame 11): 3101<br>Perhitungan: 1653 + 1448 = 3101 <br><br>![image](assets/soal-a/38.png) |
| 7 | Pola ACK penerima<br>*Receiver's ACK pattern* | `tcp.ack` | Tunjukkan bahwa ACK bertambah kumulatif, menandakan data diterima secara berurutan.<br>*Show that ACKs increase cumulatively, indicating that data is received in order.* | ![image](assets/soal-a/39.png) <br><br>Dari daftar paket (Frame 16 hingga Frame 22), terlihat jelas bahwa client (`10.166.3.100`) mengirimkan serangkaian paket Acknowledgment (ACK) kembali kepada server sebagai konfirmasi atas segmen data yang telah diterimanya. Nilai Ack (Acknowledgment Number relatif) pada paket-paket dari client ini bertambah secara berurutan dan kumulatif, yaitu: `Ack=205, Ack=1653, Ack=3101, Ack=4549, Ack=5997, Ack=7445, hingga Ack=8893`. Pola pertambahan ini menunjukkan bahwa client secara aktif memberitahu server tentang jumlah total data (byte) yang telah berhasil diterimanya dengan baik sejauh ini. Karena tidak ada nilai ACK yang berulang atau mengecil dalam rangkaian tersebut, hal ini membuktikan bahwa data diterima secara normal dan berurutan (in order) tanpa adanya kehilangan paket (packet loss) yang memerlukan pengiriman ulang. |
| 8 | RTT rata-rata dan implikasinya terhadap timer<br>*Average RTT and its effect on the timer* | `tcp.analysis.ack_rtt` | Catat RTT pada salah satu ACK (di Laterano), lalu diskusikan mengapa timer yang terlalu pendek maupun terlalu panjang sama-sama bermasalah bagi kinerja transfer.<br>*Record the RTT from one ACK (on Laterano), then discuss why a timer that is too short and one that is too long both cause transfer performance problems.* | ![image](assets/soal-a/40.png) <br><br>Dari hasil tangkapan di Laterano (pada Frame 16), nilai Round Trip Time (RTT) untuk ACK ke segmen di Frame 8 tercatat sebesar `2.507000 ms` dengan rata-rata `504.000 ms`. RTT ini mewakili waktu yang dibutuhkan oleh sebuah paket data untuk pergi dari pengirim ke penerima, ditambah waktu balasan (acknowledgment) untuk kembali ke pengirim. Nilai RTT digunakan oleh TCP untuk menghitung secara dinamis seberapa lama ia harus menunggu sebelum memutuskan bahwa sebuah paket hilang dan perlu dikirim ulang (Retransmission Timeout / RTO). Pengaturan timer RTO ini sangat krusial, baik timer yang terlalu pendek maupun terlalu panjang akan menyebabkan masalah kinerja transfer data: <br><br>Jika Timer Terlalu Pendek (Premature Timeout): Jika RTO disetel lebih cepat dari nilai RTT sebenarnya, pengirim akan berasumsi bahwa paket telah hilang di jaringan, padahal paket tersebut (atau balasannya) masih dalam perjalanan. Hal ini memicu pengiriman ulang (retransmission) paket yang sebenarnya tidak perlu, yang pada akhirnya membuang-buang bandwidth jaringan, membebani CPU, dan memperparah kemacetan (congestion). <br><br>Jika Timer Terlalu Panjang (Delayed Recovery): Sebaliknya, jika RTO diatur jauh lebih lama dari RTT, pengirim akan menunggu terlalu lama ketika sebuah paket benar-benar hilang (drop). Jaringan akan berada dalam keadaan diam (idle) tanpa mentransfer data baru, sehingga secara drastis menurunkan throughput keseluruhan dan memperlambat proses transfer berkas.|
| 9 | Status retransmisi<br>*Retransmission status* | `tcp.analysis.retransmission` | Semestinya tidak ada retransmisi, menandakan link sehat.<br>*There should be no retransmissions, indicating a healthy link.* | ![image](assets/soal-a/41.png) <br><br>Hasil pencarian pada Wireshark dengan menggunakan filter `tcp.analysis.retransmission` menunjukkan daftar paket yang sepenuhnya kosong. Hal ini dikonfirmasi lebih lanjut oleh informasi pada bilah status di pojok kanan bawah yang menunjukkan angka "Ditampilkan: 0 (0.0%)" dari total 28 paket yang terekam. Ketiadaan paket retransmisi ini membuktikan bahwa seluruh segmen data berhasil dikirimkan dan diterima dengan baik pada percobaan pertama. Tidak ada paket yang hilang (packet loss) atau mengalami keterlambatan parah yang memicu timeout pengiriman ulang, sehingga mengonfirmasi bahwa link jaringan dalam kondisi yang sangat sehat dan stabil selama pengujian Skenario 1 ini. |
| 10 | Pola penutupan koneksi<br>*Connection closing pattern* | `tcp.flags.fin`, `tcp.flags.ack` | Tunjukkan bahwa TCP menutup koneksi melalui four-way handshake (FIN/ACK).<br>*Show that TCP closes the connection through a four-way handshake (FIN/ACK).* | ![image](assets/soal-a/42.png) <br><br>Penutupan koneksi TCP dilakukan secara terstruktur melalui mekanisme Four-Way Handshake (pelepasan koneksi dua arah): <br>1. Frame 20 (FIN-ACK Pertama dari Server): Server Laterano (`10.166.4.15`) yang telah selesai mengirimkan seluruh data file menginisiasi penutupan koneksi dengan mengirimkan paket ber-flag [FIN, ACK] (`Seq=10205, Ack=93`). <br>2. Frame 22 (ACK Pertama dari Client): Klien Columbia (`10.166.3.100`) mengonfirmasi bahwa permintaan penutupan dari server telah diterima dengan mengirimkan paket [ACK] (`Ack=10205`). <br>3. Frame 23 (FIN-ACK Kedua dari Client): Klien kemudian mengirimkan paket ber-flag [FIN, ACK] miliknya sendiri (`Seq=93, Ack=10206`) untuk menandakan bahwa sisi klien juga siap menutup saluran transmisinya. <br>4. Frame 24 (ACK Final dari Server): Server merespons paket FIN klien dengan mengirimkan paket [ACK] terakhir (`Ack=94`), sehingga koneksi TCP resmi ditutup secara penuh dari kedua belah pihak. <br><br>Proses ini membuktikan bahwa TCP menerapkan penutupan koneksi half-close secara independen di setiap arah sebelum melepaskan sumber daya socket secara keseluruhan.|

#### A.4.2 - Pertanyaan Analisis / Refleksi

> 1. Apa fungsi utama sequence number dan acknowledgment number dalam TCP?
>    *What are the main functions of sequence numbers and acknowledgment numbers in TCP?*
>
> 2. Mengapa ACK pada TCP bersifat kumulatif, bukan per-paket?
>    *Why are TCP ACKs cumulative rather than per-packet?*
>
> 3. Apa yang akan terjadi jika salah satu segmen data hilang di tengah pengiriman?
>    *What will happen if a data segment is lost in the middle of a transfer?*
>
> 4. Apa bukti dari hasil Wireshark bahwa TCP berhasil melakukan transfer data secara reliable?
>    *What evidence in the Wireshark results shows that TCP successfully transfers data reliably?*

**Answer:**

1. Fungsi utama sequence number (SEQ) dalam TCP adalah untuk melacak urutan byte data yang dikirimkan, sehingga komputer penerima dapat menyusun ulang potongan-potongan segmen data yang mungkin datang secara tidak berurutan kembali menjadi berkas yang utuh. Sementara itu, acknowledgment number (ACK) berfungsi sebagai mekanisme konfirmasi (feedback) dari penerima kepada pengirim untuk memberitahukan bahwa rentang data hingga urutan tersebut telah berhasil diterima dengan baik, sekaligus mengindikasikan nomor urut byte selanjutnya yang sedang ditunggu oleh penerima.

2. Acknowledgment pada TCP didesain bersifat kumulatif untuk mengoptimalkan efisiensi dan ketahanan transmisi jaringan. Alih-alih membebani bandwidth dengan mengirimkan balasan untuk setiap paket data secara individu, penerima cukup mengirimkan satu nilai ACK yang memvalidasi penerimaan seluruh byte data sebelumnya secara berurutan hingga titik tersebut. Sifat kumulatif ini juga memberikan toleransi kesalahan yang tinggi, jika sebuah paket ACK hilang di tengah jalan, pengirim tidak perlu panik selama paket ACK berikutnya berhasil tiba, karena nilai ACK terbaru tersebut secara otomatis sudah merangkum dan mengonfirmasi keberhasilan paket-paket yang mendahuluinya.

3. Jika sebuah segmen data hilang atau drop di tengah perjalanan, penerima akan langsung mendeteksi adanya celah urutan (gap) pada sequence number ketika paket berikutnya tiba. Sebagai respons, penerima tidak akan memajukan nilai ACK-nya, melainkan akan terus mengirimkan balasan Duplicate ACK (ACK ganda) yang menunjuk pada nomor urut paket yang hilang tersebut. Jika pihak pengirim menerima tiga Duplicate ACK secara beruntun (Fast Retransmit) atau jika batas waktu tunggu Retransmission Timeout (RTO) habis sebelum mendapat konfirmasi, pengirim akan segera mengidentifikasi hilangnya paket dan secara otomatis mengirimkan ulang (retransmit) segmen yang hilang tersebut untuk menjamin keutuhan data.

4. Bukti utama keandalan (reliability) TCP dari hasil analisis Wireshark Anda terlihat pada kelengkapan dan keteraturan siklus aliran paket dari awal hingga akhir. Koneksi berhasil diinisiasi secara terstruktur melalui proses 3-way handshake (SYN, SYN-ACK, ACK), dilanjutkan dengan pengiriman data di mana nilai tcp.ack dari client (Columbia) terus bertambah secara kumulatif seiring dengan bertambahnya jumlah payload data dari server. Keandalan ini divalidasi lebih lanjut oleh filter tcp.analysis.retransmission yang kosong, membuktikan tidak ada pembuangan paket di jaringan, serta diakhiri dengan penutupan koneksi secara damai dan tuntas melalui 4-way handshake (FIN-ACK) dari kedua belah pihak.

---

# Bagian B - Retransmission & Duplicate ACK

> [!NOTE]
> Skenario 2: packet loss 1% pada eth1 dan eth2 RhodesIsland. Download `tes5M.bin`. Untuk parameter 2 dan 5 gunakan capture **Columbia**; selain itu gunakan capture **Laterano**.
>
> *Scenario 2: 1% packet loss on eth1 and eth2 of RhodesIsland. Download `tes5M.bin`. For items 2 and 5, use the **Columbia** capture; for the others, use the **Laterano** capture.*

## Problem B.1 - B.3
 
#### Soal B.1 - Persiapan Gangguan & Prediksi
 
> Terapkan `tc qdisc add dev eth1/eth2 root netem loss 1%`. Tuliskan prediksi reaksi penerima terhadap loss sebelum melihat capture.
>
> *Apply `tc qdisc add dev eth1/eth2 root netem loss 1%`. Write your prediction of the receiver's reaction to loss before looking at the capture.*
 
**Answer:**
 
Prediksi saya:

Dengan diterapkannya packet loss sebesar 1%, beberapa segmen data TCP dari Laterano (server) menuju Columbia (klien) kemungkinan besar akan hilang (drop) di RhodesIsland. Ketika klien mendeteksi adanya celah urutan data (gap pada sequence number) akibat paket yang hilang, klien tidak akan memajukan nilai ACK-nya. Sebagai gantinya, klien akan merespons dengan mengirimkan Duplicate ACK (ACK ganda) secara berulang untuk paket terakhir yang berhasil diterimanya secara berurutan. Saat server menerima 3 Duplicate ACK berturut-turut (Fast Retransmit) atau ketika waktu Retransmission Timeout (RTO) habis, server akan melakukan TCP Fast Retransmission / TCP Retransmission dengan mengirimkan ulang segmen yang hilang tersebut demi menjaga keutuhan file.
 
Screenshot `tc qdisc show eth1 / eth2`

![image](assets/soal-b/01.png)
 
#### Soal B.3 - Tabel Observasi Retransmisi & Duplicate ACK
 
> Isi tabel berikut berdasarkan capture Wireshark dan output `curl`.
>
> *Fill in the following table based on the Wireshark capture and the `curl` output.*
 
| No | Parameter/Aspek | Field Wireshark | Instruksi / *Instruction* | Jawaban & Screenshot |
| --- | --- | --- | --- | --- |
| 1 | Persentase loss yang disimulasikan<br>*Simulated loss percentage* | `tc qdisc show` | Tunjukkan nilai setup packet loss (1%) pada `tc netem`.<br>*Show the packet loss setting (1%) in `tc netem`.* | ![image](assets/soal-b/01.png) <br><br>Perintah `tc qdisc show dev eth1` dan `tc qdisc show dev eth2` digunakan untuk memverifikasi konfigurasi antrean (queueing discipline) pada interface jaringan di router (RhodesIsland). Hasil eksekusi perintah tersebut akan menampilkan parameter qdisc netem disertai keterangan `loss 1%`. Hal ini menjadi bukti bahwa simulasi gangguan berupa pembuangan/kehilangan paket data sebesar 1% telah berhasil diaktifkan. |
| 2 | Prediksi vs aktual: reaksi penerima terhadap loss (Columbia)<br>*Predicted vs actual: receiver's response to loss (Columbia)* | `tcp.analysis.duplicate_ack` | Bandingkan prediksi dengan pola dupACK aktual (ACK bernomor sama berulang), bukan NAK.<br>*Compare your prediction with the actual dupACK pattern (repeated ACKs with the same number), not NAK.* | ![image](assets/soal-b/02.png) <br><br>Prediksi saya sebelumnya terbukti akurat. Pada jaringan TCP, ketika penerima mendeteksi adanya paket yang hilang akibat packet loss 1%, ia tidak merespons dengan mengirimkan pesan NAK (Negative Acknowledgment). Sesuai dengan tangkapan layar Wireshark, sisi penerima (Columbia) justru merespons dengan mengirimkan Duplicate ACK secara berulang. Pada daftar paket tersebut, terlihat dengan jelas bahwa klien Columbia (`10.166.3.100`) mengirimkan rentetan paket konfirmasi dengan nilai Acknowledgment Number yang tertahan dan sama secara berulang-ulang, misalnya Ack=521487 (yang dilabeli Wireshark sebagai `[TCP Dup ACK 569#1], [TCP Dup ACK 569#2], [TCP Dup ACK 569#3]`, dan seterusnya). |
| 3 | Jumlah retransmisi<br>*Number of retransmissions* | `tcp.analysis.retransmission` | Tunjukkan paket yang dikirim ulang akibat tidak menerima ACK yang diharapkan.<br>*Show the packets sent again because the expected ACK was not received.* | ![image](assets/soal-b/03.png) <br><br>Penerapan simulasi packet loss sebesar 1% terbukti memicu hilangnya beberapa segmen data di jaringan. Sesuai dengan tangkapan layar yang menggunakan filter `tcp.analysis.retransmission`, server Laterano (`10.166.4.15`) terdeteksi melakukan pengiriman ulang terhadap paket-paket yang hilang tersebut. Sebagian besar paket dikirim ulang menggunakan mekanisme `[TCP Fast Retransmission]` (misalnya pada Frame 671, 672, 673, dll), yang mana server segera mengirim ulang data sesaat setelah menerima serangkaian Duplicate ACK dari klien tanpa harus menunggu timer RTO habis. Selain itu, terdapat pula paket yang menggunakan mekanisme `[TCP Retransmission]` standar (seperti pada Frame 775), yang terjadi ketika timer RTO telah habis (timeout) akibat hilangnya paket data atau konfirmasi. Status di pojok kanan bawah Wireshark mencatat terdapat 37 paket (0.8% dari total 4857 paket) yang dikirim ulang. |
| 4 | Verifikasi SEQ segmen retransmisi = SEQ segmen asli yang hilang<br>*Verify retransmitted segment's SEQ = original lost segment's SEQ* | `tcp.seq`, `tcp.len` | Bandingkan paket `tcp.analysis.retransmission` dengan segmen aslinya, buktikan bahwa retransmisi mengirim ulang byte yang identik, bukan data baru.<br>*Compare a `tcp.analysis.retransmission` packet with its original segment, and prove that the retransmission sends the same bytes again, not new data.* | Segmen asli: seq = 521487, len = 1448 <br>Retransmisi: seq = 521487, len = 1448 <br><br>![image](assets/soal-b/04.png) <br><br>Perbandingan di atas membuktikan secara matematis bahwa paket retransmisi (Frame 671) membawa nilai Sequence Number (`521487`) dan panjang payload data (`1448` byte) yang sama persis dengan segmen asli yang hilang. Hal ini memvalidasi bahwa mekanisme retransmisi TCP berfungsi untuk mengirimkan ulang salinan identik dari byte data yang gagal sampai, bukan mengirimkan potongan data baru dari stream.|
| 5 | Jumlah duplicate ACK (Columbia)<br>*Number of duplicate ACKs (Columbia)* | `tcp.analysis.duplicate_ack` | Tunjukkan bahwa sedikitnya 3 dupACK berturut-turut memicu fast retransmit.<br>*Show that at least 3 consecutive dupACKs trigger fast retransmit.* | ![image](assets/soal-b/05.png) <br><br>Dari daftar paket yang difilter, terlihat jelas bahwa klien mengirimkan rentetan Duplicate ACK secara berturut-turut untuk meminta nomor urut yang sama, yaitu `Ack=521487`. Wireshark secara spesifik melabeli paket-paket peringatan ini mulai dari `[TCP Dup ACK 569#1]` pada Frame 617, `[TCP Dup ACK 569#2]` pada Frame 618, hingga `[TCP Dup ACK 569#3]` pada Frame 619, dan terus berlanjut ke bawah. Kemunculan setidaknya 3 Duplicate ACK secara berurutan ini (Dup ACK #1, #2, dan #3) merupakan ambang batas standar dalam protokol TCP yang berfungsi sebagai pemicu algoritma Fast Retransmit. Ketika server pengirim (Laterano) menerima 3 buah balasan ACK ganda berturut-turut ini, ia akan langsung mengasumsikan bahwa segmen data dengan Sequence Number 521487 benar-benar telah hilang atau terbuang (drop) di jaringan. Sebagai tindakan pemulihan yang efisien, server akan langsung memprioritaskan pengiriman ulang (retransmission) segmen yang hilang tersebut tanpa harus menunggu batas waktu Retransmission Timeout (RTO) yang lama habis. |
| 6 | RTT sebelum dan sesudah loss<br>*RTT before and after loss* | `tcp.analysis.ack_rtt` | Tunjukkan bahwa RTT cenderung meningkat karena waktu recovery.<br>*Show that RTT tends to increase because of recovery time.* | ![image](assets/soal-b/06.png) <br><br>Sebelum loss (ACK Normal), pada rentang Frame 562 hingga 576, nilai `Time` antar paket berdekatan (misalnya Frame 562 ke 563, Frame 563 ke 564) terlihat sangat rapat (contoh: `16.366510` ke `16.366625`, yang berselisih sekitar `0.0001` detik atau `0.1` milidetik). Ini merepresentasikan RTT normal saat link berjalan lancar. <br><br>Sesudah loss (Fase Recovery), setelah terjadi packet loss, terlihat adanya lonjakan waktu yang signifikan. Jika kita membandingkan waktu pada ACK normal terakhir (Frame 576 pada detik `16.367170`) dengan waktu saat klien mulai mengirimkan Duplicate ACK secara berurutan karena ada segmen yang hilang (dimulai pada Frame 693 pada detik `16.379771`). Selisih waktu ini membesar menjadi sekitar `0.012` detik (12 milidetik).<br><br>Pola pelebaran jarak waktu ini (increase) menunjukkan secara empiris bahwa proses recovery TCP (seperti mendeteksi kehilangan paket, menunggu kedatangan segmen-segmen out of order tambahan, hingga akhirnya memicu Fast Retransmit) menambah jeda nyata yang memperbesar angka Round Trip Time keseluruhan selama insiden tersebut.|
| 7 | Fast retransmit terdeteksi beserta selisih waktunya<br>*Detected fast retransmit and its time difference* | `tcp.analysis.fast_retransmission`, `frame.time_relative` | Ukur selisih waktu antara dupACK ke-3 dan retransmisi yang menyusul, bandingkan dengan potensi timeout.<br>*Measure the time between the third dupACK and the retransmission that follows, and compare it with a possible timeout.* | ![image](assets/soal-b/07.png) <br><br>Berdasarkan data tangkapan sebelumnya, klien Columbia mengirimkan Duplicate ACK ke-3 (Frame 619) pada waktu relatif `16.371024` detik. Pada pengecekan ini, server Laterano merespons dengan mengeksekusi Fast Retransmission pertama kalinya (Frame 671) pada waktu relatif `16.376221 detik`. Selisih waktu antara terkirimnya dupACK ke-3 hingga terjadinya retransmisi adalah sekitar `0.005197` detik (sekitar 5.2 milidetik). Waktu reaksi yang sangat singkat ini menunjukkan betapa krusialnya mekanisme Fast Retransmit. Tanpa adanya 3 Duplicate ACK, server harus menunggu hingga Retransmission Timeout (RTO) habis, yang biasanya bernilai ratusan milidetik (misal 200ms atau 500ms) atau lebih lama tergantung perhitungan RTT jaringan. Dengan demikian, Fast Retransmit memangkas waktu tunggu secara drastis, memungkinkan pemulihan paket yang hilang (packet loss) dieksekusi seketika, dan mencegah kemacetan transfer data. |
| 8 | Timeout retransmission<br>*Timeout retransmission* | `frame.time_relative` | Terjadi bila tidak ada dupACK yang memicu fast retransmit. Jika tidak muncul, jelaskan apa yang diamati beserta alasannya.<br>*Occurs when there are no dupACKs to trigger fast retransmit. If it does not appear, describe what was observed and why.* | ![image](assets/soal-b/08.png) <br><br>Mekanisme Timeout Retransmission (RTO) merupakan proses pemulihan TCP yang terjadi ketika pengirim tidak menerima minimal 3 Duplicate ACK berturut-turut untuk memicu Fast Retransmit sebelum timer retransmisi habis. Berdasarkan analisis Wireshark pada Skenario 2, meskipun sebagian besar pemulihan packet loss ditangani secara cepat melalui Fast Retransmit, paket Timeout Retransmission tetap diamati muncul pada kondisi tertentu (seperti pada Frame 775 yang dilabeli `[TCP Retransmission]`). Kemunculan Timeout Retransmission tersebut disebabkan oleh dua kondisi utama, yaitu hilangnya paket konfirmasi (ACK Loss) akibat Duplicate ACK yang terbuang di router, atau kondisi Tail Drop di mana segmen yang hilang berada di ujung jendela pengiriman sehingga tidak ada segmen data baru untuk memicu Duplicate ACK. Ketika kondisi ini terjadi, pengirim tidak menerima sinyal pemulihan cepat dan terpaksa diam menunggu hingga batas waktu timer RTO habis sebelum melakukan retransmisi segmen data. Jeda waktu tunggu RTO ini jauh lebih lama dibandingkan Fast Retransmit, sehingga secara signifikan meningkatkan nilai Round Trip Time (RTT) total dan menahan laju throughput pengiriman berkas. |
| 9 | Throughput rata-rata<br>*Average throughput* | `curl -w` (`speed_download`) | Bandingkan dengan throughput pada Skenario 1 (tanpa loss).<br>*Compare with the throughput in Scenario 1 (without loss).* | ![image](assets/soal-b/09.png) <br><br>Hasil eksekusi `curl` pada Skenario 1 (tanpa loss) mencatat kecepatan unduh sebesar `933271 B/s` (sekitar 933 KB/s) untuk mengunduh berkas `tes10000.bin` (berukuran 10 KB) dengan waktu tempuh `0.010715` detik. Sementara itu, Skenario 2 (dengan packet loss 1%) mencatat kecepatan rata-rata `8821095` B/s (sekitar 8.8 MB/s) untuk berkas tes5M.bin (berukuran 5 MB). Packet loss sangat merugikan throughput jaringan. Jika Skenario 1 menggunakan file 5 MB yang sama persis, kecepatan unduhnya pasti akan jauh melampaui angka 8.8 MB/s milik Skenario 2, karena TCP tidak perlu membuang waktu (RTT yang membesar) untuk mekanisme pemulihan data. |
| 10 | Lama transfer total<br>*Total transfer duration* | `curl -w` (`time_total`) | Tunjukkan bahwa waktu transfer meningkat dibanding Skenario 1.<br>*Show that the transfer time increases compared with Scenario 1.* | ![image](assets/soal-b/09.png) <br><br>Berdasarkan hasil eksekusi perintah `curl`, waktu transfer total (time_total) pada Skenario 1 untuk mengunduh berkas `tes10000.bin` (10 KB) tercatat sebesar `0.010715` detik. Sementara itu, pada Skenario 2 yang menyimulasikan packet loss 1%, waktu transfer total untuk mengunduh berkas `tes5M.bin` (5 MB) meningkat secara signifikan menjadi `0.566823` detik. Peningkatan durasi transfer ini dipengaruhi oleh kombinasi antara peningkatan ukuran berkas yang diunduh dan kehadiran simulasi gangguan jaringan. Adanya pembuangan paket (packet loss) sebesar 1% pada Skenario 2 memaksa protokol TCP untuk melakukan pemulihan melalui mekanisme Fast Retransmit maupun Timeout Retransmission (RTO). Proses pemulihan segmen data ini menambah waktu tunggu (latency/RTT) serta menahan laju ekspansi Congestion Window (CWND), sehingga secara konseptual, apabila kedua skenario menggunakan ukuran berkas yang identik, Skenario 2 dijamin membutuhkan waktu transfer total yang jauh lebih lama dibandingkan Skenario 1 akibat akumulasi jeda pemulihan paket tersebut. |
| 11 | Pola congestion window (perkiraan)<br>*Congestion window pattern (estimate)* | `tcp.analysis.bytes_in_flight` | Tunjukkan bahwa cwnd menurun setelah loss, indikasi congestion control aktif.<br>*Show that cwnd decreases after loss, indicating that congestion control is active.* | ![image](assets/soal-b/10.png) <br><br>Dalam protokol TCP, ukuran Congestion Window (CWND) sesungguhnya diatur secara internal oleh sistem operasi pengirim dan tidak dikirimkan di dalam header paket. Oleh karena itu, metrik `tcp.analysis.bytes_in_flight` pada Wireshark digunakan sebagai perkiraan (estimasi) terbaik untuk melihat ukuran CWND tersebut. Metrik ini melacak jumlah byte data yang telah meluncur ke jaringan tetapi belum mendapatkan konfirmasi (ACK) dari penerima. Pada awal pengiriman (seperti yang ditunjukkan pada Frame 6 hingga 30), terlihat bahwa server Laterano terus mengirimkan segmen data baru secara progresif tanpa menunggu ACK untuk setiap paket (ditandai dengan nilai `Seq` yang membesar dengan cepat). Fase ini menunjukkan CWND sedang membesar secara eksponensial (TCP Slow Start). Namun, ketika packet loss 1% terjadi dan memicu masuknya rentetan Duplicate ACK atau terjadinya Timeout (seperti yang telah diamati pada fase Fast Retransmit sebelumnya), algoritma Congestion Control pada TCP akan langsung mengambil alih. Sebagai tindakan mitigasi kemacetan, pengirim akan merespons gangguan tersebut dengan memangkas nilai CWND secara drastis (misalnya membagi dua ukurannya pada fase Fast Recovery). |

#### B.3 - Pertanyaan Analisis / Refleksi

> 1. Bagaimana TCP mengetahui bahwa sebuah segmen hilang?
>    *How does TCP know that a segment is lost?*
>
> 2. Jelaskan perbedaan antara timeout retransmission dan fast retransmit.
>    *Explain the difference between timeout retransmission and fast retransmit.*
>
> 3. Mengapa throughput menurun saat terjadi packet loss?
>    *Why does throughput decrease when packet loss occurs?*
>
> 4. Bagaimana Wireshark menunjukkan bahwa TCP tetap reliable meskipun terjadi packet loss?
>    *How does Wireshark show that TCP remains reliable even when packet loss occurs?*

**Answer:**

1. TCP mengidentifikasi hilangnya suatu segmen data melalui dua mekanisme utama, yaitu penerimaan Duplicate ACK secara berulang dan selesainya hitungan waktu Retransmission Timeout (RTO). Ketika sebuah segmen hilang di tengah perjalanan, segmen berikutnya yang tiba di penerima akan dianggap sebagai paket out of order (di luar urutan). Hal ini memicu penerima untuk terus mengirimkan balasan Acknowledgment Number (ACK) terakhir yang berhasil diterima secara berurutan. Jika pengirim menerima minimal 3 Duplicate ACK berturut-turut untuk nomor ACK yang sama, TCP menyimpulkan bahwa segmen setelah nomor tersebut telah drop. Selain itu, pihak pengirim juga mengaktifkan timer RTO untuk setiap segmen yang dikirim, jika timer tersebut habis sebelum konfirmasi ACK yang memajukan urutan diterima, TCP akan secara otomatis mendeteksi bahwa segmen tersebut telah hilang di jaringan.

2. Perbedaan utama antara Timeout Retransmission dan Fast Retransmit terletak pada pemicu (trigger) serta efisiensi waktu pemulihannya. Fast Retransmit dipicu secara cepat ketika pengirim menerima 3 Duplicate ACK berurutan dari penerima, sehingga segmen yang hilang langsung dikirim ulang seketika tanpa perlu menunggu timer habis. Sebaliknya, Timeout Retransmission terjadi saat pengirim tidak menerima balasan ACK balasan sama sekali (misalnya akibat hilangnya paket di akhir jendela transmisi atau hilangnya paket ACK itu sendiri) hingga batas waktu Retransmission Timeout (RTO) habis. Fast Retransmit jauh lebih efisien karena meminimalkan penundaan RTT, sedangkan Timeout Retransmission menimbulkan jeda tunggu yang lama serta memicu pemangkasan Congestion Window (CWND) yang jauh lebih drastis.

3. Throughput mengalami penurunan saat terjadi packet loss karena kombinasi dari terbuangnya waktu pemulihan (recovery time) dan aksi penurunan laju transmisi oleh algoritma Congestion Control. Saat paket hilang, jaringan membuang waktu untuk menunggu sinyal pemulihan (Duplicate ACK atau RTO) serta mentransmisikan ulang byte data yang sama alih-alih data baru, yang secara akumulatif memperbesar nilai Round Trip Time (RTT). Di saat yang sama, protokol TCP menginterpretasikan hilangnya paket sebagai indikasi kemacetan jaringan, sehingga secara otomatis memangkas ukuran Congestion Window (CWND) seperti memotong ukuran jendela menjadi setengahnya pada Fast Recovery atau mengembalikannya ke batas minimum saat RTO sehingga jumlah data yang dapat dikirimkan dalam satu satuan waktu menjadi berkurang secara signifikan.

4. Wireshark membuktikan keandalan (reliability) TCP meskipun terjadi packet loss melalui visualisasi aliran paket yang terstruktur dan mekanisme pemulihan mandiri. Pada capture jaringan, Wireshark secara jelas menandai segmen pengiriman ulang dengan label [TCP Fast Retransmission] atau [TCP Retransmission], di mana nilai Sequence Number (SEQ) dan panjang data (Length) paket tersebut terbukti sama persis dengan segmen asli yang hilang. Setelah segmen retransmisi ini tiba di penerima, Wireshark mencatat bahwa nilai Acknowledgment Number (ACK) dari penerima mendadak melompat maju memvalidasi seluruh byte data yang kini telah lengkap secara kumulatif. Proses ini diakhiri dengan penutupan koneksi secara damai dan sempurna melalui 4-way handshake (FIN-ACK), mengonfirmasi bahwa seluruh isi berkas berhasil diterima tanpa ada satu byte pun yang korup atau hilang.

---

# Bagian C - TCP Congestion Control (CUBIC vs Reno)

> [!NOTE]
> Skenario 3: loss 1%, delay 100 ms, rate limit 2 Mbps (tbf + netem) pada eth1 dan eth2 RhodesIsland. Algoritma diatur di **Laterano** (sender). Download `tes5M.bin`. Untuk parameter 4, 5, dan 9 gunakan capture **Columbia**; selain itu gunakan capture **Laterano**. Jangan klaim mengukur cwnd secara langsung dari grafik Time-Sequence / `bytes_in_flight`.
>
> *Scenario 3: 1% loss, 100 ms delay, 2 Mbps rate limit (tbf + netem) on eth1 and eth2 of RhodesIsland. The algorithm is set on **Laterano** (sender). Download `tes5M.bin`. For items 4, 5, and 9 use the **Columbia** capture; for the others use the **Laterano** capture. Do not claim to measure cwnd directly from the Time-Sequence graph / `bytes_in_flight`.*

## Problem C.1 - C.3

#### Soal C.1 - Setup Gangguan & Prediksi Kurva cwnd

> Tunjukkan konfigurasi `tc` (tbf + netem). Tuliskan prediksi bentuk kurva cwnd untuk Reno dan CUBIC sebelum melihat grafik.
>
> *Show the `tc` configuration (tbf + netem). Write your predicted cwnd curve shape for Reno and CUBIC before looking at the actual graphs.*

**Answer:**

Prediksi Reno  :

Kurva CWND pada TCP Reno akan menampilkan pola gerigi gergaji (sawtooth) yang tajam dan linear. 

Prediksi CUBIC :

Kurva CWND pada TCP CUBIC akan menampilkan bentuk kurva sigmoid atau huruf "S" (fungsi kubik) yang jauh lebih halus.

**Screenshot `tc qdisc show eth1 / eth2`**

![image](assets/soal-c/01.png) 

#### Soal C.2 - Konfigurasi Algoritma Congestion Control
 
> Atur algoritma di Laterano (sender) lalu jalankan download `tes5M.bin` dari Columbia untuk masing-masing algoritma.
>
> *Set the algorithm on Laterano (sender), then download `tes5M.bin` from Columbia for each algorithm.*
 
| Langkah / *Step* | CUBIC | Reno |
| --- | --- | --- |
| Command di Laterano<br>*Command on Laterano* | `ip tcp_metrics flush`<br>`sysctl -w net.ipv4.tcp_no_metrics_save=1`<br>`sysctl -w net.ipv4.tcp_congestion_control=cubic`<br>`sysctl net.ipv4.tcp_congestion_control` | `sysctl -w net.ipv4.tcp_congestion_control=reno`<br>`ip tcp_metrics flush`<br>`sysctl net.ipv4.tcp_congestion_control` |
| Command di Columbia<br>*Command on Columbia* | `curl ... tes5M.bin` (sama seperti Skenario 1 dan 2 / *same as Scenarios 1 and 2*) | `curl ... tes5M.bin` (sama seperti CUBIC / *same as CUBIC*) |
| Screenshot | ![image](assets/soal-c/02.png) <br>![image](assets/soal-c/03.png) | ![image](assets/soal-c/12.png) <br>![image](assets/soal-c/13.png) |
 
#### Soal C.3 - Tabel Perbandingan CUBIC vs Reno
 
> Isi tabel berikut dengan hasil aktual untuk CUBIC dan Reno (nilai + screenshot), lalu tulis analisis singkat pada kolom catatan.
> Setiap sel kosong untuk CUBIC dan RENO pada tabel di bawah **wajib** berisi **nilai aktual** dan **screenshot** sebagai bukti, kecuali parameter nomor 1.
>
> *Fill in the following table with actual results for CUBIC and Reno (value + screenshot), then write a short analysis in the notes column.*
> *Every cell for CUBIC and RENO column in the table below **must** contain the **actual value** and a **screenshot** as evidence, except for parameter 1.*
 
| No | Parameter/Aspek | Field Wireshark / Command | CUBIC | Reno | Catatan analisis / *Analysis notes* |
| --- | --- | --- | --- | --- | --- |
| 1 | Prediksi vs aktual: bentuk kurva cwnd<br>*Predicted vs actual: cwnd curve shape* | Time - Sequence Graph | Kurva sigmoid atau huruf "S" <br>![image](assets/soal-c/04.png) | Kurva gerigi gergaji (sawtooth) <br>![image](assets/soal-c/14.png) | Dugaan awal terbukti akurat dan sangat sesuai dengan hasil grafik aktual Wireshark. Kurva TCP CUBIC secara jelas menampilkan kurva pemulihan berbentuk sigmoid (huruf "S") yang mulus tanpa bergantung pada RTT. Sebaliknya, kurva TCP Reno menampilkan pola gerigi gergaji (sawtooth) yang kaku, ditandai dengan penurunan tajam (multiplicative decrease) dan pertumbuhan linier lambat (additive increase) setiap kali terjadi insiden packet loss. Tidak ada perbedaan antara prediksi dengan data aktual. |
| 2 | RTT rata-rata (ms)<br>*Average RTT (ms)* | `tcp.analysis.ack_rtt` | 201.923 ms <br>![image](assets/soal-c/05.png) | 201.419 ms ms <br>![image](assets/soal-c/15.png) | Nilai RTT rata-rata dasar untuk CUBIC (201.923 ms) dan Reno (201.419 ms) terbukti relatif identik di kisaran ~201 ms. Hal ini mengonfirmasi bahwa baseline propagation delay pada jalur fisik jaringan yang dikondisikan berada pada level yang konsisten. Nilai RTT yang sangat stabil pada kedua varian ini menunjukkan bahwa algoritma congestion control bekerja secara efisien dalam mengelola transmisi data tanpa memicu penumpukan antrean (bufferbloat) yang berlebihan pada kondisi steady state. |
| 3 | RTT maksimum (ms)<br>*Maximum RTT (ms)* | `tcp.analysis.ack_rtt` | 625.754 ms <br>![image](assets/soal-c/06.png) | 22425.555 ms <br>![image](assets/soal-c/16.png) | RTT maksimum pada TCP Reno (22425.555 ms) melonjak jauh lebih tinggi dibandingkan TCP CUBIC (625.754 ms). Lonjakan RTT yang sangat ekstrem pada Reno mengindikasikan terjadinya penumpukan antrean paket (queue buildup / bufferbloat) yang parah di router serta tingginya jeda pemulihan saat terjadi packet loss. Sebaliknya, CUBIC terbukti jauh lebih efisien dalam mengendalikan pertumbuhan antrean di buffer, sehingga mampu menekan lonjakan latensi puncak pada tingkat yang jauh lebih aman dan stabil. |
| 4 | Throughput (B/s) (Columbia)<br>*Throughput (B/s) (Columbia)* | `curl -w` (`speed_download`) | 112800 B/s<br>![image](assets/soal-c/03.png) | 96801 B/s<br>![image](assets/soal-c/13.png) | TCP CUBIC mencatatkan throughput penerimaan data rata-rata yang lebih tinggi (112.800 B/s) dibandingkan TCP Reno (96.801 B/s). Hasil ini membuktikan bahwa algoritma CUBIC lebih agresif dan efisien dalam memaksimalkan penggunaan bandwidth pada saluran yang mengalami packet loss 1%. Berkat fungsi pertumbuhan kurva pangkat tiga (cubic), CUBIC mampu mengembalikan ukuran window ke kapasitas optimal jaringan dengan sangat cepat setelah terjadi pemotongan akibat loss. Sebaliknya, TCP Reno yang bergantung pada penambahan linier (additive increase) membutuhkan waktu pemulihan yang jauh lebih lama untuk menaikkan kecepatan, sehingga secara kumulatif menghasilkan throughput total yang lebih rendah. |
| 5 | Waktu transfer total (s) (Columbia)<br>*Total transfer time (s) (Columbia)* | `curl -w` (`time_total`) | 44.325883 s<br>![image](assets/soal-c/03.png) | 51.65229 s <br>![image](assets/soal-c/13.png) | Waktu penyelesaian transfer memiliki korelasi langsung dengan efisiensi throughput yang dihasilkan. TCP CUBIC berhasil merampungkan pengiriman berkas secara keseluruhan dalam waktu yang lebih singkat (44,32 detik) dibandingkan TCP Reno (51,65 detik). Hasil ini merupakan konsekuensi logis dari mekanisme pemulihan CUBIC yang lebih agresif. Karena TCP Reno memulihkan ukuran window-nya secara linier dan lambat setelah setiap insiden packet loss 1%, transmisi data tidak selalu berjalan pada kecepatan optimal jaringan, yang pada akhirnya memperpanjang total durasi waktu pengiriman. |
| 6 | Jumlah retransmisi<br>*Number of retransmissions* | `tcp.analysis.retransmission` | 34 paket (0.6%) <br>![image](assets/soal-c/07.png) | 35 paket (0.6%) <br>![image](assets/soal-c/17.png) | Kedua varian TCP mencatatkan jumlah insiden retransmisi yang hampir identik, yakni 34 paket untuk CUBIC dan 35 paket untuk Reno, di mana keduanya merepresentasikan sekitar 0.6% dari total paket yang dikirimkan. Temuan ini berbanding lurus dengan parameter simulasi packet loss 1% yang diterapkan pada jalur jaringan. Kemunculan retransmisi yang konsisten pada kedua pengujian ini secara langsung menegaskan bahwa baik CUBIC maupun Reno merupakan algoritma congestion control yang secara fundamental bersifat loss-based (berbasis kehilangan paket). |
| 7 | Jumlah duplicate ACK<br>*Number of duplicate ACKs* | `tcp.analysis.duplicate_ack` | 513 paket (8.6%) <br>![image](assets/soal-c/08.png) | 698 paket (12.0%) <br>![image](assets/soal-c/18.png) | Jumlah Duplicate ACK pada TCP Reno tercatat jauh lebih tinggi (698 paket atau 12.0%) dibandingkan TCP CUBIC (513 paket atau 8.6%). Tingginya angka Duplicate ACK pada kedua pengujian ini merupakan indikator langsung terjadinya packet loss di jaringan, di mana penerima secara berulang mengirimkan sinyal ACK untuk meminta segmen yang hilang setiap kali menerima paket di luar urutan (out of order). Persentase Duplicate ACK yang lebih tinggi pada TCP Reno disebabkan oleh proses pemulihan (recovery) yang berlangsung lebih lama dan penumpukan antrean (queue buildup) yang lebih besar. |
| 8 | Pola congestion window (awal - akhir)<br>*Congestion window pattern (start - end)* | `tcp.analysis.bytes_in_flight` | ![image](assets/soal-c/09.png) | ![image](assets/soal-c/19.png) | Pola pertumbuhan Congestion Window (CWND) pada grafik Time-Sequence menunjukkan perbedaan karakter yang signifikan, di mana TCP CUBIC membentuk kurva sigmoid (huruf "S") yang mulus dan adaptif berkat pemulihan cepat mendekati kapasitas optimal tanpa bergantung pada RTT, sedangkan TCP Reno memperlihatkan pola gerigi gergaji (sawtooth) yang kaku akibat kenaikan linier (Additive Increase) bertahap dan pemotongan 50% (Multiplicative Decrease) setiap kali terjadi packet loss. Implikasinya, laju pemulihan dan stabilitas CWND pada TCP CUBIC terbukti jauh lebih efisien serta responsif dalam mempertahankan laju transmisi tinggi dibandingkan TCP Reno pada kondisi simulasi packet loss 1%. |
| 9 | Nilai receive window rata-rata (Columbia)<br>*Average receive window value (Columbia)* | `tcp.window_size_value` | 80512 bytes <br>![image](assets/soal-c/10.png) | 527744 bytes <br>![image](assets/soal-c/20.png) | Nilai receive window rata-rata pada TCP CUBIC (80.512 bytes) dan TCP Reno (527.744 bytes) tercatat tetap konstan di sepanjang proses pengiriman data. Kondisi ini membuktikan bahwa kapasitas buffer di sisi penerima (Columbia) berada dalam kondisi yang sangat memadai dan tidak pernah mengalami kepenuhan, sehingga mekanisme kendali aliran (flow control) tidak menjadi penghambat (bottleneck) performa. |
| 10 | Stabilitas throughput (grafik)<br>*Throughput stability (graph)* | Throughput Graph | ![image](assets/soal-c/11.png) | ![image](assets/soal-c/21.png) | Grafik throughput pada kedua protokol cenderung berfluktuasi akibat dampak simulasi packet loss 1%, namun terdapat perbedaan signifikan pada tingkat stabilitas dan pola pemulihannya. TCP CUBIC menunjukkan stabilitas yang lebih tinggi dengan menjaga fluktuasi throughput berada pada elevasi kecepatan rata-rata yang lebih tinggi serta mampu pulih secara mulus berkat fungsi pertumbuhan cubic. Sebaliknya, TCP Reno mengalami fluktuasi drastis dengan penurunan tajam yang tertahan lama pada level rendah (lembah throughput), sebagai akibat dari pemotongan window sebesar 50% (multiplicative decrease) dan pemulihan linier (additive increase) yang lambat setiap kali terjadi insiden packet loss. |


#### C.3 - Pertanyaan Analisis / Refleksi

> 1. Algoritma mana yang memberikan throughput lebih tinggi pada kondisi jaringan ini? Mengapa demikian?
>    *Which algorithm provides higher throughput under these network conditions? Why?*
>
> 2. Apakah ada hubungan antara jumlah retransmisi dan jenis algoritma congestion control yang digunakan?
>    *Is there a relationship between the number of retransmissions and the congestion control algorithm used?*
>
> 3. Apa perbedaan bentuk kurva congestion window antara Reno dan Cubic pada grafik Time-Sequence (Stevens)?
>    *How do the congestion window curves of Reno and Cubic differ in the Time-Sequence (Stevens) graph?*
>
> 4. Algoritma mana yang paling sensitif terhadap RTT tinggi?
>    *Which algorithm is most sensitive to high RTT?*
>
> 5. Algoritma mana yang lebih efisien pada jaringan dengan latency tinggi seperti pada skenario ini? Jelaskan.
>    *Which algorithm is more efficient on a network with high latency, as in this scenario? Explain.*

**Answer:**

1. TCP CUBIC memberikan throughput yang lebih tinggi (112.800 B/s) dibandingkan TCP Reno (96.801 B/s). Hal ini disebabkan oleh fungsi pertumbuhan jendela kongesti (CWND) CUBIC yang menggunakan fungsi matematis pangkat tiga (kubik) berbasis waktu riil (t), bukan berdasarkan frekuensi penerimaan RTT. Setelah terjadi insiden packet loss 1%, CUBIC mampu secara cepat mengembalikan nilai CWND mendekati titik kapasitas optimal jaringan sebelum loss. Sebaliknya, TCP Reno mengandalkan penambahan linier bertahap (Additive Increase) sebesar 1 MSS per RTT yang membutuhkan waktu pemulihan sangat lambat setelah dipotong 50% (Multiplicative Decrease). 

2. Jumlah paket retransmisi tidak memiliki hubungan langsung yang signifikan dengan jenis algoritma congestion control yang digunakan, melainkan lebih dipengaruhi oleh tingkat packet loss fisik pada saluran jaringan. Data pengujian mencatat jumlah retransmisi CUBIC (34 paket) dan Reno (35 paket) berada pada tingkat yang hampir identik (~0.6%), sesuai dengan kondisi simulasi loss 1%. Keterhubungan utamanya berakar pada fakta bahwa kedua algoritma beroperasi secara loss-based, di mana insiden paket hilang yang memicu retransmisi dijadikan sinyal utama untuk memotong jendela transmisi. Perbedaan antar-algoritma baru terlihat pada cara masing-masing protokol memulihkan kecepatan setelah retransmisi terjadi.

3. Pada grafik Time-Sequence (Stevens), kurva CWND TCP CUBIC membentuk pola sigmoid atau huruf "S" yang mulus dan adaptif. Sebaliknya, TCP Reno menampilkan kurva gerigi gergaji (sawtooth) yang kaku, yang ditandai dengan penurunan tajam 50% secara mendadak (Multiplicative Decrease) tiap kali terjadi packet loss, disusul oleh garis naik linier bergradien konstan (Additive Increase) seiring berjalannya waktu.

4. TCP Reno merupakan algoritma yang paling sensitif terhadap RTT tinggi. Sensitivitas ini terjadi karena laju pertumbuhan CWND pada Reno terikat langsung pada durasi RTT, di mana pembesaran jendela hanya terjadi per siklus penerimaan ACK. Ketika latensi jaringan membengkak, interval waktu ACK menjadi panjang sehingga proses pemulihan kecepatan Reno terhambat secara ekstrem dan memicu penumpukan antrean (queue buildup) hingga RTT maksimumnya melonjak ke 22.425,55 ms. Sementara itu, CUBIC terbebas dari masalah ini karena perhitungan jendelanya tidak bergantung pada RTT, melainkan pada kurva independen berbasis durasi waktu riil.

5. TCP CUBIC jauh lebih efisien diterapkan pada jaringan berlatensi tinggi (seperti pada skenario RTT dasar ~201 ms ini). Efisiensi CUBIC diperoleh dari independensinya terhadap RTT, yang memungkinkan pemulihan CWND tetap berlangsung cepat dan stabil tanpa peduli seberapa besar delay transmisi jaringan. Keunggulan ini terbukti dari durasi pengiriman CUBIC yang lebih singkat (44,32 detik vs 51,65 detik pada Reno) serta lonjakan RTT maksimum CUBIC yang jauh lebih terkendali (625,75 ms vs 22.425,55 ms pada Reno), membuktikan bahwa CUBIC mampu mengoptimalkan penggunaan saluran data tanpa memicu bufferbloat parah di jaringan berlatensi tinggi.
---

# Bagian D - Verifikasi Perilaku TCP vs UDP

> [!NOTE]
> Packet loss 5% pada eth1 dan eth2 RhodesIsland. `iperf3 -s` di Laterano; client di Columbia.

## Problem D.1 - D.3

#### Soal D.1 - Setup Gangguan (`tc qdisc show`)

> Loss 5% diterapkan pada kedua interface RhodesIsland.

**Answer:**

**Setup Gangguan `tc qdisc show`**

![image](assets/soal-d/01.png)

#### Soal D.3 - Tabel Hasil Pengujian TCP vs UDP

> Jalankan pengujian TCP lalu UDP, catat hasil sender/receiver (nilai + screenshot), lalu bandingkan. Kesimpulan harus didasarkan pada hasil pengukuran yang setara.
> Setiap sel kosong pada tabel di bawah **wajib** berisi **nilai aktual** dan **screenshot** sebagai bukti.
>
> *Run the TCP test and then the UDP test, record the sender/receiver results (value + screenshot), then compare them. The conclusion must be based on comparable measurements.*
> *Every cell in the table below **must** contain the **actual value** and a **screenshot** as evidence.*
 
| Parameter | TCP | UDP |
| --- | --- | --- |
| Command di Columbia<br>*Command on Columbia* | `iperf3 -c [IP Prefix].4.15 -t 10` | `iperf3 -c [IP Prefix].4.15 -u -b 5M -t 10` |
| Bitrate/throughput sender | 7.55 Mbits/se | 5.00 Mbits/sec |
| Bitrate/throughput receiver | 7.29 Mbits/sec | 4.80 Mbits/sec |
| Retransmission yang dilaporkan<br>*Reported retransmissions* | 356 | Tidak ada retransmission bawaan UDP<br>*UDP has no built-in retransmission* |
| Lost / Total Datagrams | Tidak tersedia dalam format TCP<br>*Not available in TCP format* | 175/4317 (4.1%) |
| Jitter (jika tercantum)<br>*Jitter (if shown)* | — | 0.212 ms |
| Ringkasan respons terhadap loss<br>*Summary of the response to loss* | Terjadi pemotongan ukuran Cwnd (turun hingga 1,41 KB) dan fluktuasi bitrate secara berkala akibat retransmisi untuk memulihkan segmen data yang hilang. | UDP tidak memiliki mekanisme kendali kongesti maupun retransmisi, sehingga laju pengiriman tetap dipertahankan secara konstan (~5 Mbps) meskipun terjadi packet loss sebesar 4.1%. |
| Screenshot output iperf3 | ![image](assets/soal-d/02.png) <br>![image](assets/soal-d/03.png) | ![image](assets/soal-d/04.png) <br>![image](assets/soal-d/05.png) |


#### D.3 - Pertanyaan Analisis / Refleksi

> 1. Mengapa hasil iperf3 mode UDP menampilkan persentase datagram loss, sedangkan hasil mode TCP tidak?
>    *Why do the iperf3 UDP results show the percentage of datagram loss, while the TCP results do not?*
>
> 2. Mengapa throughput UDP tetap mendekati nilai yang diminta (`-b`) meskipun terjadi packet loss, sedangkan throughput TCP menurun?
>    *Why does UDP throughput stay close to the requested value (-b) despite packet loss, while TCP throughput decreases?*
>
> 3. Mengapa throughput TCP bisa turun pada kondisi loss, sedangkan UDP tetap mencoba mengirim sesuai target bitrate?
>    *Why can TCP throughput decrease under loss, while UDP keeps trying to send at the target bitrate?*
>
> 4. Untuk jenis aplikasi seperti apa pilihan UDP lebih tepat dibanding TCP, berdasarkan hasil pengamatan ini?
>    *Based on these observations, for what types of applications is UDP a better choice than TCP?*

**Answer:**

1. Mode UDP pada iperf3 menampilkan persentase datagram loss karena UDP beroperasi secara connectionless tanpa mekanisme konfirmasi penerimaan (Acknowledgment), sehingga penerima melacak nomor urut datagram secara mandiri untuk menghitung segmen yang hilang di jalan (tercatat 4,1% pada pengujian). Sebaliknya, TCP merupakan protokol berorientasi aliran (stream-based) yang menjamin keandalan pengiriman melalui retransmisi segmen yang hilang secara otomatis (tercatat 356 retransmisi). Karena semua segmen TCP pada akhirnya dipastikan tiba di penerima melalui pengiriman ulang, iperf3 tidak melaporkan datagram loss permanen pada TCP, melainkan mencatatnya sebagai jumlah paket retransmission.

2. Throughput UDP tetap mendekati nilai yang diminta (-b 5M menghasilkan 5,00 Mbits/sec sender dan 4,80 Mbits/sec receiver) karena UDP tidak memiliki mekanisme kendali kongesti (congestion control) maupun kendali aliran (flow control). Pengirim UDP terus menyuntikkan paket ke jaringan pada laju konstan tanpa memedulikan apakah paket tersebut sampai atau hilang di perjalanan. Sementara itu, throughput TCP mengalami penurunan (turun ke 7,29 Mbits/sec) karena algoritma kendali kongesti TCP secara otomatis memotong ukuran Congestion Window (CWND) hingga 1,41 KB setiap kali mendeteksi loss, guna meredakan kemacetan di dalam jaringan.

3. Throughput TCP mengalami penurunan saat terjadi loss karena TCP menerapkan strategi respons kongesti yang kooperatif, yaitu memotong laju transmisi (multiplicative decrease) dan memprioritaskan alokasi bandwidth untuk pengiriman ulang segmen yang hilang (retransmisi). Sebaliknya, UDP tidak memiliki logika penyesuaian laju pengiriman berbasis kehilangan paket maupun siklus penundaan akibat retransmisi. UDP tetap memaksakan pengiriman paket data sesuai target bitrate secara agresif karena mengabaikan kondisi kemacetan jaringan demi mempertahankan kontinuitas aliran data.

4. Berdasarkan pengamatan laju transmisi konstan dan latensi rendah meskipun terjadi loss, UDP lebih tepat digunakan untuk aplikasi real time dan interaktif yang memprioritaskan latensi minimal serta kecepatan pengiriman dibandingkan keandalan mutlak. Contoh penerapannya meliputi layanan panggilan suara/video (VoIP dan video conference), penyiaran live streaming, online multiplayer gaming, dan layanan DNS. Pada skenario tersebut, kehilangan beberapa datagram (seperti loss 4,1% pada pengujian) hanya berdampak pada penurunan kualitas sesaat yang dapat ditoleransi, yang jauh lebih disukai daripada mengalami interupsi transmisi (lag/buffering) akibat penundaan retransmisi TCP.

---

# Bagian E - Tugas Mandiri

> [!IMPORTANT]
> Gunakan topologi dari pengerjaan Bagian A - D sebelumnya. Isi tabel dengan **hasil aktual**, bukan angka perkiraan.
>
> *Use the topology from your earlier work in Parts A - D. Fill in the table with **actual results**, not estimated numbers.*

#### Soal E.1 - Ulangi Skenario 1 untuk Tiga Ukuran Berkas

> Ulangi Skenario 1 (tanpa gangguan) untuk `tes1000.bin`, `tes10000.bin`, dan `tes5M.bin`, lalu lengkapi tabel berikut berdasarkan capture Wireshark di Laterano dan Columbia serta output `curl`.
> Setiap sel kosong pada tabel di bawah **wajib** berisi **nilai aktual** dan **screenshot** sebagai bukti.
>
> *Repeat Scenario 1 for the three file sizes and complete the table using the Wireshark captures from Laterano and Columbia and the `curl` output.*
> *Every cell in the table below **must** contain the **actual value** and a **screenshot** as evidence.*
 
**Tabel Observasi Kondisi Normal**
 
| No | Parameter/Aspek | Field Wireshark | tes1000.bin | tes10000.bin | tes5M.bin |
| --- | --- | --- | --- | --- | --- |
| 1 | Ukuran berkas (B)<br>*File size (B)* | - | 1000B <br>![image](assets/soal-e/01.png) | 10000B <br>![image](assets/soal-e/12.png) | 5000000B <br>![image](assets/soal-e/21.png) |
| 2 | Jumlah total segmen TCP<br>*Total number of TCP segments* | Statistics Conversations TCP | 13 segmen <br>![image](assets/soal-e/06.png) | 25 segmen <br>![image](assets/soal-e/15.png) | 4320 segmen <br>![image](assets/soal-e/24.png) |
| 3 | RTT rata-rata (Laterano)<br>*Average RTT (Laterano)* | `tcp.analysis.ack_rtt` | 1.262000 ms <br>![image](assets/soal-e/07.png) | 568 ms <br>![image](assets/soal-e/16.png) | 648 ms <br>![image](assets/soal-e/25.png) |
| 4 | Throughput (curl) | `speed_download` | 64470 B/s <br>![image](assets/soal-e/01.png) | 1539408 B/s <br>![image](assets/soal-e/12.png) | 6195356 B/s <br>![image](assets/soal-e/21.png) |
| 5 | Waktu total transfer (curl)<br>*Total transfer time (curl)* | `time_total` | 0.015511 s <br>![image](assets/soal-e/01.png) | 0.006496 s <br>![image](assets/soal-e/12.png) | 0.807056 s <br>![image](assets/soal-e/21.png) |
| 6 | Sequence number awal client<br>*Client's initial sequence number* | `tcp.seq` (SYN) | Relative Sequence Number: 0 <br>Raw Sequence Number: 1592632879 <br>![image](assets/soal-e/08.png) | Relative Sequence Number: 0 <br>Raw Sequence Number: 3597214883 <br>![image](assets/soal-e/17.png) | Relative Sequence Number: 0 <br>Raw Sequence Number: 1134768408 <br>![image](assets/soal-e/26.png) |
| 7 | Sequence number awal server<br>*Server's initial sequence number* | `tcp.seq` (SYN-ACK) | Relative Sequence Number: 0 <br>Raw Sequence Number: 322802427 <br>![image](assets/soal-e/09.png) | Relative Sequence Number: 0 <br>Raw Sequence Number: 3475460778 <br>![image](assets/soal-e/18.png) | Relative Sequence Number: 0 <br>Raw Sequence Number: 2288880369 <br>![image](assets/soal-e/27.png) |
| 8 | Jumlah ACK yang dikirim client<br>*Number of ACKs sent by the client* | Statistics Endpoints TCP | 7 paket <br>![image](assets/soal-e/10.png) | 13 paket <br>![image](assets/soal-e/19.png) | 845 paket <br>![image](assets/soal-e/28.png) |
| 9 | Status retransmisi (Laterano)<br>*Retransmission status (Laterano)* | `tcp.analysis.retransmission` | Tidak ada retransmisi / 0 paket (0.0%) <br>![image](assets/soal-e/11.png) | Tidak ada retransmisi / 0 paket (0.0 %) <br>![image](assets/soal-e/20.png) | Terdapat 21 paket (0.5%) yang terdeteksi sebagai retransmisi <br>![image](assets/soal-e/29.png) |
| 10 | Screenshot | Wireshark / curl | ![image](assets/soal-e/01.png) <br>![image](assets/soal-e/02.png) <br>![image](assets/soal-e/03.png) | ![image](assets/soal-e/12.png) <br>![image](assets/soal-e/13.png) <br>![image](assets/soal-e/14.png) | ![image](assets/soal-e/21.png) <br>![image](assets/soal-e/22.png) <br>![image](assets/soal-e/23.png) |


#### E.2 - Pertanyaan Kesimpulan

> 1. Apakah jumlah segmen TCP, RTT, dan throughput berubah secara proporsional terhadap ukuran berkas?
>    *Do the number of TCP segments, RTT, and throughput change in proportion to file size?*
>
> 2. Parameter mana yang relatif tetap tidak bergantung pada ukuran berkas, dan mengapa demikian?
>    *Which parameters stay relatively constant regardless of file size, and why?*
>
> 3. Apa perbedaan antara total waktu download yang diukur curl dengan RTT paket TCP?
>    *What is the difference between the total download time measured by curl and TCP packet RTT?*
>

**Answer:**

1. Jumlah segmen TCP berubah berbanding lurus (proporsional) terhadap ukuran berkas karena pembagian data selalu dibatasi oleh ukuran segmen maksimum (MSS). Semakin besar ukuran berkas yang dikirim, semakin banyak pula segmen yang harus dibuat (dari 13 naik hingga 4.320 segmen). Namun, RTT dan throughput tidak berubah secara proporsional. RTT merupakan metrik latensi jaringan yang fluktuatif dan lebih dipengaruhi oleh kondisi antrean router (delay queue) dibandingkan ukuran berkas itu sendiri. Sementara itu, throughput terpantau meningkat drastis seiring membesarnya ukuran berkas (dari 64 KB/s menjadi 6,19 MB/s) karena pada transfer berkas kecil, algoritma Slow Start TCP belum sempat memaksimalkan ukuran Congestion Window (CWND) sebelum transfer selesai, sedangkan pada berkas besar, TCP memiliki cukup waktu untuk melakukan akselerasi dan mencapai kecepatan optimum saluran transmisi.

2. Parameter yang bernilai tetap dan mutlak tidak terpengaruh oleh ukuran berkas adalah Relative Sequence Number awal, baik dari sisi klien (segmen SYN) maupun dari sisi server (segmen SYN-ACK), yang pada ketiga pengujian selalu diawali dengan nilai 0. Kondisi konstan ini terjadi karena perangkat lunak analisis seperti Wireshark secara default akan memetakan dan menormalkan Raw Sequence Number asli (yang dibangkitkan secara acak miliaran angka oleh sistem operasi saat 3-Way Handshake demi keamanan sesi) menjadi angka 0 relatif. Standarisasi ini diterapkan murni sebagai fitur analitik agar pengamat lebih mudah melacak jumlah byte yang dikirim dari titik nol, terlepas dari apakah yang diunduh berukuran 1 KB ataupun 5 MB.

3. Waktu total download yang diukur oleh utilitas _curl_ (time_total) adalah durasi keseluruhan sesi secara makroskopis, yang dihitung dari titik mula inisiasi koneksi (termasuk resolusi DNS dan 3-Way Handshake TCP), proses pengunduhan keseluruhan byte dari berkas, hingga koneksi akhirnya ditutup dengan segmen FIN. Waktu ini merupakan akumulasi yang sangat dipengaruhi oleh throughput dan besaran ukuran berkas. Sebaliknya, TCP Packet RTT (Round Trip Time) adalah metrik mikroskopis per paket yang hanya mengukur durasi tempuh bolak-balik untuk satu buah segmen spesifik, mulai dari titik saat pengirim melepaskan paket tersebut ke jaringan hingga pengirim menerima sinyal Acknowledgment (ACK) dari penerima bahwa paket terkait telah sampai.