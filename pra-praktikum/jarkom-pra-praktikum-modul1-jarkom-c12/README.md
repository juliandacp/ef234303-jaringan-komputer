| Name           | NRP        | Kelas     |
| ---            | ---        | ----------|
| Julianda Caesar Prakoso | 5025251028 | C |

> [!IMPORTANT]
> Remember to use the IP prefix allocation provided earlier for this pre-lab assignment (pra-praktikan) and for future ones.
> Access it on [Linktree](https://linktr.ee/jarkom) 

> [!TIP]
> **Due Date : 24th September 2026, 23.00 WIB**


## Put your GNS3 Project files here!

Project A: [pra-praktikum-modul-1-a.gns3project](https://drive.google.com/file/d/15WtqLea2zOr5UvzPLv7dbkItn2Xxy20e/view?usp=drive_link)

Project B: [pra-praktikum-modul-1-a.gns3projec](https://drive.google.com/file/d/14HPMI8DPU2hqMdqkTeIW6uGO4aNG-IT9/view?usp=drive_link)

## Bagian A.6

#### Soal 1

> Buatlah konfigurasi network seperti yang ada pada soal.
> Berikan jawaban konfigurasi network untuk masing-masing netics-pc-1, netics-pc-2 dan netics-pc-4.

> Configure the setup as specified in the instructions: 5 netics-pcs and 1 capture point PC connected via a switch.
> Also, provide the network configuration details for each netics-pc.

**Answer:**

![image](assets/soal-a/a01.png)

Gambar tersebut merupakan konfigurasi topologi jaringan point-to-point antara tiga end-device (`netics-pc-1`, `netics-pc-2`, dan `netics-pc-4`) yang dihubungkan melalui satu perangkat penghubung `netics-pc-3` sebagai _Ethernet Bridge_. Pada konfigurasi ini, masing-masing PC diberikan IP Address unik menggunakan IP Prefix `10.166` yang telah disediakan khusus untuk setiap praktikan di mata kuliah Jaringan Komputer. Dengan menggabungkan prefix tersebut ke dalam subnet /24 (netmask 255.255.255.0), seluruh end-device berada dalam satu segmen jaringan dan broadcast domain yang sama sehingga dapat saling berkomunikasi. Perangkat `netics-pc-3` dikonfigurasikan dengan menggabungkan tiga interface fisiknya (eth0, eth1, dan eth2) ke dalam satu virtual bridge interface (br0) tanpa perlu mengalokasikan IP Address.

Berikut adalah perintah konfigurasi jaringan pada masing-masing perangkat:

`netics-pc-1`:
```
ip addr add 10.166.100.101/24 dev eth0
ip link set eth0 up
```
`netics-pc-2`:
```
ip addr add 10.166.100.102/24 dev eth0
ip link set eth0 up
```
`netics-pc-4`:
```
ip addr add 10.166.100.104/24 dev eth0
ip link set eth0 up
```

Hasil konfigurasi dapat dikonfirmasi dengan cara berikut:

`netics-pc-1`:
![image](assets/soal-a/a02.png)

`netics-pc-2`:
![image](assets/soal-a/a03.png)

`netics-pc-4`:
![image](assets/soal-a/a04.png)

#### Soal 2

> Buktikan koneksi antar netics-pc berhasil menggunakan ping dan mtr menunjukkan reply dari seluruh PC tanpa packet loss pada kondisi normal.

> Verify successful connectivity between the netics-pc's using `ping` and `mtr`, ensuring replies are received from all PCs without packet loss under normal conditions.

**Answer:**

Sebelum perangkat `netics-pc-3` dikonfigurasi, pengujian konektivitas antar-PC akan mengalami kegagalan karena fungsi _bridging_ untuk meneruskan paket data belum aktif. Oleh sebab itu, perlu dilakukan pembentukan _interface virtual bridge_ pada `netics-pc-3`. Perintah yang digunakan untuk mengonfigurasi `netics-pc-3` adalah sebagai berikut:
```
brctl addbr br0
brctl addif br0 eth0
brctl addif br0 eth1
brctl addif br0 eth2
brctl show
ip link set br0 up
```
Implementasi:
![image](assets/soal-a/a05.png)

Setelah konfigurasi bridge pada `netics-pc-3` selesai diaplikasikan, verifikasi konektivitas antar-node dapat dilakukan. Pengujian ini memanfaatkan utilitas `ping` dan `mtr` untuk memastikan paket data terkirim dengan baik. Berikut adalah hasil pengujian hubungan antar netics-pc:

***ping:***

Pengujian ping dari `netics-pc-1`:
![image](assets/soal-a/a06.png)

Pengujian ping dari `netics-pc-2`:
![image](assets/soal-a/a09.png)

Pengujian ping dari `netics-pc-4`:
![image](assets/soal-a/a12.png)

***mtr:***

Pengujian mtr dari `netics-pc-1` ke `netics-pc-2`:
![image](assets/soal-a/a07.png)

Pengujian mtr dari `netics-pc-1` ke `netics-pc-4`:
![image](assets/soal-a/a08.png)

Pengujian mtr dari `netics-pc-2` ke `netics-pc-1`:
![image](assets/soal-a/a10.png)

Pengujian mtr dari `netics-pc-2` ke `netics-pc-4`:
![image](assets/soal-a/a11.png)

Pengujian mtr dari `netics-pc-4` ke `netics-pc-1`:
![image](assets/soal-a/a13.png)

Pengujian mtr dari `netics-pc-4` ke `netics-pc-2`:
![image](assets/soal-a/a14.png)

Berdasarkan hasil pemantauan lalu lintas data menggunakan `mtr`, seluruh balasan (_reply_) paket berhasil diterima oleh node tujuan tanpa adanya kehilangan paket (0.0% _packet loss_) dalam kondisi jaringan normal.

#### Soal 3

> Implementasikan tc netem (packet loss) berhasil dan dibuktikan dengan mtr (loss meningkat mendekati 20%).

> The implementation of tc netem (packet loss) was successful and verified using mtr (loss increased to nearly 20%).

**Answer:**

Simulasi gangguan jaringan berupa _packet loss_ sebesar 20% dikonfigurasikan pada node `netics-pc-3` (perangkat yang bertindak sebagai _bridge_) menggunakan perintah berikut:
```
tc qdisc replace dev eth0 root netem loss 20%
tc qdisc replace dev eth1 root netem loss 20%
tc qdisc replace dev eth2 root netem loss 20%
```
Implementasi:
![image](assets/soal-a/a15.png)

Keberhasilan konfigurasi ini dapat diverifikasi dengan mengukur tingkat kelapangan paket melalui utilitas `mtr` yang dijalankan dari masing-masing node.

Hasil pengujian _packet loss_ dari `netics-pc-1` menuju `netics-pc-2`:
![image](assets/soal-a/a16.png)

Hasil pengujian _packet loss_ dari `netics-pc-2` menuju `netics-pc-4`:
![image](assets/soal-a/a17.png)

Hasil pengujian _packet loss_ dari `netics-pc-4` menuju `netics-pc-1`:
![image](assets/soal-a/a18.png)

Berdasarkan hasil pengujian di atas, persentase packet loss yang tercatat berada di kisaran mendekati 20%, tidak selalu tepat di angka 20.0%. Hal ini terjadi karena modul `tc netem` menerapkan emulasi pembuangan paket berbasis distribusi probabilitas acak pada setiap paket yang melintas, bukan dengan cara membuang paket pada urutan kelipatan tertentu secara pasti. Oleh karena itu, persentase kehilangan paket yang terukur akan berfluktuasi di sekitar nilai parameter yang ditentukan.

Untuk mengembalikan kondisi jaringan ke keadaan normal (menghapus aturan _packet loss_), jalankan perintah penghapusan _qdisc_ berikut pada `netics-pc-3`:
```
tc qdisc del dev eth0 root
tc qdisc del dev eth1 root
tc qdisc del dev eth2 root
```

#### Soal 4

> Implementasikan tc tbf (throughput limit) berhasil dan dibuktikan dengan iperf3 (bitrate turun mendekati target 50 Mbps).

> The implementation of tc tbf (throughput limit) was successful, as verified by iperf3 (the bitrate dropped to near the 50 Mbps target).

**Answer:**

Penerapan pembatasan _throughput_ hingga batas maksimum 50 Mbps dikonfigurasikan pada node `netics-pc-3` (sebagai _bridge_) menggunakan mekanisme _Token Bucket Filter_ (TBF) melalui perintah berikut:
```
tc qdisc replace dev eth0 root tbf rate 50mbit burst 64k limit 64k
tc qdisc replace dev eth1 root tbf rate 50mbit burst 64k limit 64k
tc qdisc replace dev eth2 root tbf rate 50mbit burst 64k limit 64k
```
Implementasi:
![image](assets/soal-a/a19.png)

Untuk menguji efektivitas pembatasan kapasitas _link_ tersebut, peranti iperf3 dijalankan dengan menetapkan salah satu netics-pc sebagai server, serta netics-pc lainnya bertindak sebagai client.

Pengujian dari `netics-pc-2` (_client_), menjalankan server pada `netics-pc-1`:
![image](assets/soal-a/a20.png)

Pengujian dari `netics-pc-4` (_client_), menjalankan server pada `netics-pc-2`:
![image](assets/soal-a/a21.png)

Pengujian dari `netics-pc-1` (_client_), menjalankan server pada `netics-pc-4`:
![image](assets/soal-a/a22.png)

Berdasarkan hasil pengujian di atas, client menyalurkan lalu lintas data UDP sebesar 100 Mbps secara berturut-turut tanpa batas durasi (-t0). Meskipun client memancarkan traffic melampaui batas, bitrate aktual yang berhasil diterima di sisi server terdorong turun dan tertahan stabil di kisaran nilai 40.0 Mbps hingga 50.0 Mbps. Hasil ini membuktikan bahwa konfigurasi pembatasan throughput berhasil memangkas dan membuang kelebihan paket data pada bridge.

Untuk mengembalikan kapasitas bandwidth jaringan ke kondisi awal/normal, perintah penghapusan antrean berikut dapat dieksekusi di `netics-pc-3`:
```
tc qdisc del dev eth0 root
tc qdisc del dev eth1 root
tc qdisc del dev eth2 root
```

## Bagian B.6

#### Soal 1

> Buatlah konfigurasi seperti pada perintah soal, yaitu 5 netics-pc dan 1 PC capture point terhubung melalui switch.
> Berikan juga jawaban konfigurasi network untuk masing-masing netics-pc.

> Configure the setup as specified in the instructions: 5 netics-pcs and 1 capture point PC connected via a switch.
> Also, provide the network configuration details for each netics-pc.

**Answer:**

![image](assets/soal-b/b01.png)

Gambar tersebut merupakan konfigurasi topologi jaringan star yang menghubungkan enam end-device (`netics-pc-1` hingga `netics-pc-5`, serta `netics-pc-6` sebagai _capture point_) melalui satu perangkat penghubung utama yaitu `Switch1`. Pada konfigurasi ini, masing-masing PC diberikan IP Address unik menggunakan IP Prefix `10.166` yang telah disediakan khusus untuk setiap praktikan di mata kuliah Jaringan Komputer. Dengan menggabungkan prefix tersebut ke dalam subnet /24 (netmask 255.255.255.0), seluruh end-device berada dalam satu segmen jaringan dan broadcast domain yang sama sehingga dapat saling berkomunikasi secara langsung. Perangkat `Switch1` bertindak di Layer 2 untuk memetakan alamat fisik (_MAC Address Table_) masing-masing node, sehingga traffic unicast dapat diteruskan secara spesifik ke port tujuan tanpa perlu disebarkan ke seluruh jaringan

Berikut adalah perintah konfigurasi jaringan pada masing-masing perangkat:

`netics-pc-1`:
```
ip addr add 10.166.100.101/24 dev eth0
ip link set eth0 up
```
`netics-pc-2`:
```
ip addr add 10.166.100.102/24 dev eth0
ip link set eth0 up
```
`netics-pc-3`:
```
ip addr add 10.166.100.103/24 dev eth0
ip link set eth0 up
```
`netics-pc-4`:
```
ip addr add 10.166.100.104/24 dev eth0
ip link set eth0 up
```
`netics-pc-5`:
```
ip addr add 10.166.100.105/24 dev eth0
ip link set eth0 up
```
`netics-pc-6`:
```
ip addr add 10.166.100.106/24 dev eth0
ip link set eth0 up
```

Hasil konfigurasi dapat dikonfirmasi dengan cara berikut:

`netics-pc-1`:
![image](assets/soal-b/b02.png)

`netics-pc-2`:
![image](assets/soal-b/b03.png)

`netics-pc-3`:
![image](assets/soal-b/b04.png)

`netics-pc-4`:
![image](assets/soal-b/b05.png)

`netics-pc-5`:
![image](assets/soal-b/b06.png)

`netics-pc-6`:
![image](assets/soal-b/b07.png)

#### Soal 2

> Buktikan koneksi antar netics-pc berhasil menggunakan ping dan mtr menunjukkan reply dari seluruh PC tanpa packet loss pada kondisi normal.

> Verify the connectivity between the netics-pc's using `ping` and `mtr`, ensuring replies are received from all PCs without packet loss under normal conditions.

**Answer:**

Guna memverifikasi bahwa konfigurasi IP pada seluruh node telah berjalan dengan baik dan saling terhubung, dilakukan pengujian konektivitas menggunakan utilitas `ping` dan `mtr`. Berikut merupakan hasil pengujian lalu lintas data antar node pada kondisi jaringan normal:

***ping:***

Pengujian ping dari `netics-pc-1`:
![image](assets/soal-b/b08.png)

Pengujian ping dari `netics-pc-2`:
![image](assets/soal-b/b09.png)

Pengujian ping dari `netics-pc-3`:
![image](assets/soal-b/b10.png)

Pengujian ping dari `netics-pc-4`:
![image](assets/soal-b/b11.png)

Pengujian ping dari `netics-pc-5`:
![image](assets/soal-b/b12.png)

Pengujian ping dari `netics-pc-6`:
![image](assets/soal-b/b13.png)

***mtr:***

Pengujian mtr dari `netics-pc-1` ke `netics-pc-2`:
![image](assets/soal-b/b14.png)

Pengujian mtr dari `netics-pc-2` ke `netics-pc-3`:
![image](assets/soal-b/b15.png)

Pengujian mtr dari `netics-pc-3` ke `netics-pc-4`:
![image](assets/soal-b/b16.png)

Pengujian mtr dari `netics-pc-4` ke `netics-pc-5`:
![image](assets/soal-b/b17.png)

Pengujian mtr dari `netics-pc-5` ke `netics-pc-6`:
![image](assets/soal-b/b18.png)

Pengujian mtr dari `netics-pc-6` ke `netics-pc-1`:
![image](assets/soal-b/b19.png)

Berdasarkan hasil pengujian di atas, perintah `ping` dan `mtr` dari `netics-pc-1` menuju _node_ lainnya (seperti `netics-pc-2` di IP 10.166.100.102) berhasil menerima respons balasan (_reply_) secara konsisten. Hal ini membuktikan bahwa seluruh end-device telah berada dalam segmen jaringan yang sama dan dapat berkomunikasi secara normal tanpa adanya hambatan

#### Soal 3

> Jalankan termshark di netics-pc-6, lalu buat traffic ping antara netics-pc-1 dan netics-pc-2. Catat apakah traffic tersebut ikut tercapture di netics-pc-6

> Run termshark on netics-pc-6, then generate ping traffic between netics-pc-1 and netics-pc-2. Note whether that traffic is also captured on netics-pc-6.

**Answer:**

Untuk memantau dan menganalisis lalu lintas data (_traffic capture_) pada `netics-pc-6`, antarmuka jaringan `eth0` dipastikan berada dalam kondisi aktif terlebih dahulu sebelum menjalankan utilitas `termshark`. Proses inisialisasi tersebut dieksekusi menggunakan baris perintah berikut:
```
termshark -i eth0
```

Implementasi:
![image](assets/soal-b/b20.png)

Setelah perintah di atas berhasil dijalankan, tampilan antarmuka pengguna (_User Interface_) dari `termshark` akan terbuka dan siap untuk mendengarkan paket data pada `netics-pc-6`
![image](assets/soal-b/b21.png)

Setelah antarmuka `termshark` siap mendengarkan lalu lintas data pada `netics-pc-6`, pengujian traffic ping dieksekusi dari `netics-pc-1` menuju `netics-pc-2` (10.166.100.102)
![image](assets/soal-b/b22.png)

Berdasarkan hasil pengamatan pada `netics-pc-6` saat pengujian `ping` dilakukan antara `netics-pc-1` (10.166.100.101) dan `netics-pc-2` (10.166.100.102), paket traffic _unicast_ berupa ICMP _Echo Request_ maupun _Echo Reply_ tidak ikut ter-capture. Tampilan termshark pada `netics-pc-6` hanya berhasil menangkap paket berjenis _broadcast_, yaitu ARP Request (Who has 10.166.100.102? Tell 10.166.100.101) serta lalu lintas _multicast_ IPv6. Hal ini terjadi karena `Switch1` bekerja di Layer 2 dengan memanfaatkan _MAC Address Table_ untuk meneruskan paket _unicast_ secara spesifik hanya ke port tujuan (`netics-pc-2`). Dengan memisolasi setiap port ke dalam collision domain tersendiri, Switch mencegah kebocoran paket data _unicast_ ke port tempat `netics-pc-6` terhubung, sedangkan paket ARP Request tetap ter-capture karena dikirimkan ke alamat MAC _broadcast_ (ff:ff:ff:ff:ff:ff) yang wajib diteruskan ke seluruh port dalam satu broadcast domain.

#### Soal 4

> Ganti node switch dengan hub, ulangi capture dari netics-pc-6 dengan skenario ping yang sama. Catat apakah traffic tersebut ikut tercapture di netics-pc-6

> Replace the switch node with a hub, and repeat the capture from netics-pc-6 using the same ping scenario. Note whether that traffic is also captured on netics-pc-6.

**Answer:**

Topologi terbaru jika _node_ `switch` diganti dengan `hub`:
![image](assets/soal-b/b23.png)

Ulangi langkah-langkahnya seperti soal sebelumnya (soal no 3):
![image](assets/soal-b/b24.png)

Ketika node `Switch1` diganti menggunakan `Ethernet Hub` dan pengujian ping dari `netics-pc-1` ke `netics-pc-2` (10.166.100.102) diulang, seluruh paket _traffic unicast_ ICMP _Echo Request_ dan _Echo Reply_ turut ter-capture secara lengkap pada `netics-pc-6`. Hal ini terjadi karena Hub bekerja di Layer 1 (Physical Layer) yang tidak memiliki kecerdasan untuk membaca _MAC Address Table_, sehingga setiap sinyal data yang diterima pada satu port akan diteruskan secara _flooding_ ke seluruh port lainnya yang terhubung. Akibatnya, paket komunikasi _unicast_ antara `netics-pc-1` dan `netics-pc-2` tetap mengalir dan dapat ditangkap oleh interface `eth0` di `netics-pc-6`.

#### Soal 5

> Bandingkan kedua hasil capture (switch vs hub), dan tuliskan kesimpulan mengenai broadcast domain dan collision domain berdasarkan hasil observasi sendiri

> Compare the two captures (switch vs. hub) and write a conclusion regarding broadcast domains and collision domains based on your own observations.

**Answer:**

Berdasarkan hasil pengamatan _traffic capture_ menggunakan `termshark` pada `netics-pc-6`, terdapat perbedaan karakteristik yang signifikan antara penggunaan perangkat Switch (Layer 2) dan Hub (Layer 1). Pada skenario Switch, paket komunikasi _unicast_ ICMP _Echo Request_ dan _Echo Reply_ antara `netics-pc-1` dan `netics-pc-2` sama sekali tidak ter-capture oleh `netics-pc-6`. Hal ini terjadi karena Switch bekerja di Layer 2 berbasis _MAC Address Table_ yang secara spesifik meneruskan paket ke port tujuan saja. Sebaliknya, pada skenario Hub, seluruh lalu lintas unicast tersebut ter-capture secara lengkap di `netics-pc-6` karena Hub bekerja di Layer 1 dengan menyebarkan (_flooding_) seluruh sinyal fisik ke semua port tanpa memfilter alamat asal maupun tujuan. Meski begitu, paket yang bersifat _broadcast_ seperti `ARP Request` tetap ter-capture oleh `netics-pc-6` di kedua skenario tersebut. 

Dari hasil eksperimen ini, dapat disimpulkan bahwa Hub menempatkan seluruh port terhubung ke dalam satu _Collision Domain_ dan satu _Broadcast Domain_ yang sama, sehingga rentan terhadap benturan data (_collision_) serta penyadapan paket. Di sisi lain, Switch mampu memisahkan setiap port menjadi _Collision Domain_ yang terisolasi sehingga komunikasi _unicast_ berlangsung lebih efisien dan aman. Namun, secara default tanpa konfigurasi VLAN, seluruh port pada Switch tetap berada dalam satu _Broadcast Domain_ yang sama, sehingga pesan _broadcast_ seperti `ARP Request` akan selalu diteruskan ke seluruh node di dalam jaringan.

#### Soal 6

> Tambahkan satu netics-pc ketujuh yang terhubung ke port terpisah pada switch/hub yang sama. Analisis apa kah traffic broadcast seperti ARP request tetap diterima oleh netisc-pc ketujuh tersebut pada kedua skenario (switch dan hub)
> Jelaskan secara singkat mengapa demikian

> Add a seventh netics-pc connected to a separate port on the same switch or hub. Analyze whether broadcast traffic, such as ARP requests, is still received by this seventh netics-pc in both scenarios (switch and hub).
> Briefly explain why this is the case.

**Answer:**

Topologi pada skenario _switch_ dan pengujian _traffic broadcast_:
![image](assets/soal-b/b25.png)
![image](assets/soal-b/b26.png)

Topologi pada skenario _hub_ dan pengujian _traffic broadcast_:
![image](assets/soal-b/b27.png)
![image](assets/soal-b/b28.png)

Berdasarkan hasil pengamatan _traffic capture_ menggunakan `termshark` pada _netics-pc-7_, paket _traffic broadcast_ seperti `ARP Request` (Who has 10.166.100.102? Tell 10.166.100.101) tetap diterima oleh `netics-pc-7` pada kedua skenario perangkat (Switch maupun Hub). Pada skenario Hub, `netics-pc-7` menangkap paket `ARP Request` sekaligus seluruh paket ICMP _Echo Request_ dan _Echo Reply_. Sementara pada skenario Switch, `netics-pc-7` hanya menangkap paket `ARP Request` dan lalu lintas _multicast_ tanpa adanya kebocoran paket _unicast_ ICMP.

Hal ini terjadi karena Hub bekerja di Layer 1 dengan meneruskan seluruh sinyal fisik ke semua port tanpa memfilter alamat asal maupun tujuan. Di sisi lain, meskipun Switch bekerja di Layer 2 dan mampu mengisolasi paket _unicast_ ke port tujuan secara spesifik, secara default seluruh port pada Switch berada dalam satu _Broadcast Domain_ yang sama. Ketika Switch menerima paket dengan alamat MAC tujuan _broadcast_ (ff:ff:ff:ff:ff:ff), Switch diwajibkan untuk meneruskan paket tersebut ke seluruh port yang aktif, sehingga paket `ARP Request` selalu sampai dan ter-capture di `netics-pc-7` pada kedua skenario.