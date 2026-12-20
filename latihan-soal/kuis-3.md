# Latihan Soal: Kuis 3

1. Alamat dialokasikan sehemat mungkin dan berurutan, sekaligus menyisakan ruang bersambung sebesar-besarnya untuk subnet baru.

   ![image](assets/kuis3-01.png)

   Setelah ketiga subnet dialokasikan, blok kosong bersambung terbesar yang masih tersisa berukuran... **/27, yaitu 32 alamat**
2. Budi memiliki jaringan rumah dengan subnet mask 255.255.255.0. Routernya beralamat 192.168.1.1, dan ia hendak memberi alamat kepada laptop, ponsel, serta pencetak seperti gambar berikut. Berapa banyak alamat pada jaringan Budi yang dapat diberikan kepada perangkat? **253 alamat**
3. Ciri khas algoritma routing link state adalah... **Setiap router mengetahui peta topologi dan biaya seluruh jaringan, lalu menghitung sendiri jalur terpendeknya**
4. Dalam BGP, pemilihan rute antar-AS terutama ditentukan oleh... **Kebijakan penyedia jaringan, yang dipertimbangkan lebih dahulu daripada panjang jalur**
5. Delapan paket tiba di sebuah output link pada waktu yang ditunjukkan gambar. Waktu dibagi menjadi slot yang dimulai pada detik 0, 1, 2, dan seterusnya. Pada awal setiap slot penjadwal memilih satu paket dari antrean, dan setiap paket perlu tepat satu slot untuk dikirim. Dengan disiplin Priority (kelas 1 berprioritas lebih tinggi daripada kelas 2), paket manakah yang dikirim pada slot yang dimulai pada detik ke-5?

   ![image](assets/kuis3-02.png)

   Paket (#: waktu tiba): 1: 0,33; 2: 1,53; 3: 2,56; 4: 2,86; 5: 3,11; 6: 4,01; 7: 5,12; 8: 5,95. Kelas: paket 6 = kelas 1, lainnya kelas 2. **Paket 6**
6. Dengan tabel forwarding yang sama.
   *Tabel forwarding (longest prefix matching, alamat host 8 bit): 01 → antarmuka 1; 10 → 2; 011 → 3; 101 → 4; 111 → 5; otherwise → 6.*
   Sebuah datagram tiba dengan alamat tujuan 10111000. Ke antarmuka mana datagram itu diteruskan? **Antarmuka 4**
7. Dibandingkan paritas satu bit, keunggulan paritas dua dimensi adalah... **Dapat mendeteksi sekaligus mengoreksi kesalahan satu bit**
8. Empat node aktif berbagi satu kanal dan masing-masing selalu punya frame untuk dikirim. Semuanya memakai slotted ALOHA: setiap node mengirim pada tiap slot dengan peluang p yang sama. Berapa efisiensi maksimum yang dapat dicapai kanal tersebut? (dua angka di belakang koma) **0,42**
9. Gambar berikut menunjukkan kedatangan 10 pesan di beberapa node nirkabel pada waktu t = 0,7 · 0,9 · 1,7 · 1,8 · 1,9 · 2,5 · 2,8 · 2,9 · 3,9 · 4,4, dan setiap pengiriman memerlukan tepat satu satuan waktu.

   ![image](assets/kuis3-03.png)

   Protokol yang dipakai adalah slotted ALOHA: sebuah pesan baru dikirim pada awal slot berikutnya setelah ia tiba. Abaikan pengiriman ulang. Berapa banyak pesan yang berhasil terkirim tanpa tabrakan pada percobaan pertamanya? **2 pesan**
10. Header datagram IPv4 berukuran minimal 20 byte dan memuat sejumlah field. Satu di antaranya nilainya dikurangi satu oleh setiap router yang dilewati, dan paket dibuang ketika nilainya mencapai nol. Field tersebut adalah... **Time To Live**
11. Ketiganya berbagi ruang alamat 192.168.218.0/24, dan alamat akan dialokasikan sehemat mungkin.

    ![image](assets/kuis3-01.png)

    Prefiks paling hemat yang masih mencukupi kebutuhan subnet C (96 host) adalah... **/25**
12. Masa peralihan menuju IPv6 menyisakan jaringan yang sebagian routernya hanya mendukung IPv4. Agar sebuah datagram IPv6 tetap dapat melintasi bagian jaringan yang hanya mendukung IPv4, teknik yang dipakai adalah... **Tunneling, yaitu datagram IPv6 dibawa sebagai payload datagram IPv4**
13. Masalah count-to-infinity pada algoritma distance vector muncul karena... **Kabar naiknya biaya menyebar lambat, sehingga dua router saling mengutip rute lama satu sama lain**
14. Muatan paket dengan format yang sama seperti soal 6. Pada data berikut satu atau dua bit telah terbalik. Berdasarkan pemeriksaan paritas baris dan kolom, bagaimana kesimpulannya? (format dijelaskan di no. 15)

    ```
    11111000 11110100 | 0
    01100011 10000100 | 0
    11110111 00010000 | 0
    01010111 00100111 | 0
    11011110 01011000 | 1
    11100101 10011111 | 1
    ```

    **Satu bit terbalik pada baris ke-4 kolom ke-9, dan dapat dikoreksi**
15. Muatan sebuah paket terdiri atas sepuluh nilai 8 bit yang disusun sebagai lima baris 16 bit dan dilindungi paritas dua dimensi dengan paritas genap. Lima baris pertama adalah data, masing-masing dengan bit paritas barisnya di kolom paling kanan; baris terakhir adalah baris paritas kolom beserta bit paritasnya sendiri. Pada data berikut (6 baris, bit paritas baris setelah garis |) tepat satu bit telah terbalik. Di manakah letak bit yang terbalik itu?

    ```
    01000110 01110001 | 1
    01010010 10111011 | 1
    00001011 11001101 | 0
    11010011 00101100 | 0
    01001101 01011011 | 0
    10000001 01110000 | 1
    ```

    **Pada bit paritas baris ke-5**
16. OSPF termasuk protokol routing... **Intra-AS berbasis link state, dan Dijkstra dijalankan di setiap router**
17. Pada algoritma Cyclic Redundancy Check, generator yang dipakai adalah G = 1001 (4 bit), muatan datanya D = 10011111, dan r = 3. Berapakah bit CRC (R) untuk muatan data tersebut? **110**
18. Pada CSMA/CD, yang dilakukan sebuah adapter ketika mendeteksi tabrakan di tengah pengiriman adalah... **Menghentikan pengiriman, lalu menunggu selama waktu acak sebelum mencoba lagi**
19. Pada gambar yang sama.

    ![image](assets/kuis3-04.png)

    Alamat MAC tujuan pada titik (1) adalah... **8B-80-0E-0A-F4-27**
20. Pada gambar yang sama.

    ![image](assets/kuis3-04.png)

    Alamat IP sumber pada titik (1) adalah... **128.119.236.216**
21. Pada jaringan yang sama.

    ![image](assets/kuis3-05.png)

    Berapa jarak terpendek dari u ke node y, dan apa node pendahulunya? **6, dengan pendahulu w**
22. Pada jaringan yang sama, setelah seluruh tabel konvergen, biaya tautan v–x berubah dari 9 menjadi 20.

    ![image](assets/kuis3-06.png)

    Berapa jarak terpendek dari u ke x setelah algoritma konvergen kembali? **17**
23. Pada LAN yang sama, satu node mengirim ke node lain dan tujuannya langsung membalas, pada tiap t = 1 sampai t = 9. Tabel kedua switch pada akhir percobaan tampak pada tabel berikut; nilai pada kolom TTL menunjukkan waktu t saat entri itu terakhir dibuat. Pada t = 8, dua node manakah yang saling berkomunikasi?

    ![image](assets/kuis3-07.png)

    Tabel switch kiri (MAC, antarmuka, TTL): I,12,3 · H,11,9 · D,8,8 · J,13,4 · B,8,5 · G,10,6 · C,8,6 · E,8,9.
    Tabel switch kanan (MAC, antarmuka, TTL): I,7,3 · D,4,8 · A,1,2 · H,7,9 · B,2,4 · C,3,6 · F,6,6 · E,5,9 · J,7,8.

    **D dan J**
24. Pada lapisan jaringan, penyusunan isi tabel forwarding yang dipakai setiap router merupakan tugas... **Control plane, yang bekerja pada lingkup seluruh jaringan dalam orde detik**
25. Pada sebuah router, paket yang menunggu giliran dikirim ditampung di buffer output port. Penyebab utama hilangnya paket (packet loss) di router adalah... **Buffer pada output port sudah penuh**
26. Pada subnet HR yang sama (172.16.0.0, mask 255.255.255.240).

    ![image](assets/kuis3-08.png)

    Alamat broadcast subnet HR tersebut adalah... **172.16.0.15**
27. Perhatikan gambar berikut. Alamat IP dan alamat MAC ditunjukkan untuk node A, B, C, dan D, serta untuk ketiga antarmuka router. Sebuah datagram IP dikirim dari node B ke node A.

    ![image](assets/kuis3-04.png)

    Alamat MAC sumber pada titik (3) adalah... **D1-DC-0E-1B-97-3D**
28. Perhatikan jaringan berikut beserta biaya setiap tautannya. Seluruh router menjalankan algoritma distance vector (Bellman-Ford) dan saling bertukar vektor jarak sampai konvergen.

    ![image](assets/kuis3-06.png)

    Setelah algoritma konvergen, berapakah vektor jarak dari router u ke seluruh router, ditulis berurutan sebagai u, v, w, x, y? **0, 3, 9, 12, 15**
29. Perhatikan jaringan enam node berikut beserta biaya setiap tautannya. Algoritma Dijkstra dijalankan dengan node u sebagai sumber untuk mencari jalur berbiaya terkecil ke seluruh node lain.

    ![image](assets/kuis3-05.png)

    Berapa jarak terpendek dari u ke node v, dan apa node pendahulunya? **5, dengan pendahulu x**
30. Perhatikan jaringan enam node berikut. Biaya dua tautan belum diketahui dan diberi nama X (tautan u–x) serta Y (tautan u–v). Tabel hasil akhir perhitungan Dijkstra dari sumber u yang sudah lengkap ada di bawah gambar. Berapa biaya tautan X?

    ![image](assets/kuis3-09.png)

    Tabel hasil Dijkstra dari u (node: jarak, pendahulu): u: 0, n/a; w: 1, u; y: 2, w; v: 3, w; x: 4, w; z: 8, w.

    **Tidak dapat ditentukan, tetapi pasti tidak kurang dari 4**
31. Perhatikan router dan tiga subnet (A, B, dan C) pada gambar berikut. Jumlah host tiap subnet tertera pada gambar, dan ketiganya berbagi 24 bit tinggi dari ruang alamat 192.168.218.0/24.

    ![image](assets/kuis3-01.png)

    Ruang alamat yang dipakai jaringan tersebut tergolong... **Alamat privat menurut RFC 1918**
32. Protokol ARP pada sebuah host dipakai untuk... **Memetakan alamat IP ke alamat MAC perangkat pada subnet yang sama**
33. Sebuah adapter hendak mengirim frame agar diterima oleh seluruh perangkat pada LAN yang sama. Alamat MAC tujuan yang dipakai adalah... **FF-FF-FF-FF-FF-FF**
34. Sebuah jaringan datagram memakai alamat host 8 bit. Routernya menerapkan longest prefix matching dengan tabel forwarding berikut.
    *Tabel forwarding (longest prefix matching, alamat host 8 bit): 01 → antarmuka 1; 10 → 2; 011 → 3; 101 → 4; 111 → 5; otherwise → 6.*
    Sebuah datagram tiba di router dengan alamat tujuan 01010110. Ke antarmuka mana datagram itu diteruskan? **Antarmuka 1**
35. Sebuah LAN terdiri atas sepuluh komputer yang dihubungkan dua switch Ethernet swa-belajar (self-learning). Nomor merah pada gambar adalah nomor antarmuka switch. Pada t = 0 kedua tabel switch masih kosong. Pada t = 1 node K mengirim ke node L, dan L langsung membalas.

    ![image](assets/kuis3-07.png)

    Entri apa yang dipelajari switch sebelah kiri dari frame yang dikirim K? **K pada antarmuka 14**
36. Sebuah router tersusun atas empat bagian: input port, switching fabric, output port, dan routing processor. Bagian yang bertugas memindahkan paket dari port masuk ke port keluar yang tepat adalah... **Switching fabric**
37. Siti menata jaringan kantor kecil dengan jaringan 172.16.0.0/16 dan ingin memberi satu subnet terpisah bagi setiap departemen. Departemen HR memperoleh subnet pertama, dimulai dari 172.16.0.0, dengan subnet mask 255.255.255.240.

    ![image](assets/kuis3-08.png)

    Berapa banyak host yang dapat terhubung pada subnet HR tersebut? **14 host**
38. Switch Ethernet mengisi tabel penerusannya dengan cara... **Mencatat alamat MAC sumber beserta antarmuka kedatangan dari frame yang lewat**
39. Tabel forwarding sebuah router menyimpan prefiks alamat, bukan alamat tunggal, sehingga satu alamat tujuan dapat cocok dengan lebih dari satu entri sekaligus. Dalam keadaan demikian router memilih entri dengan... **Prefiks yang paling panjang**
40. Tiga host beralamat privat 10.0.1.11, 10.0.1.17, dan 10.0.1.23 berada di belakang sebuah router NAT. Antarmuka router di sisi LAN beralamat 10.0.1.28, sedangkan di sisi Internet beralamat 135.122.204.214. Host 10.0.1.11 mengirim datagram ke host 128.119.165.184 dengan port sumber 3413 dan port tujuan 80.

    ![image](assets/kuis3-10.png)

    Setelah datagram tersebut melewati router NAT dan berada di sisi Internet (langkah 2), alamat IP sumbernya adalah... **135.122.204.214**