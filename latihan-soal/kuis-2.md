# Latihan Soal: Kuis 2

1. Alasan aplikasi streaming multimedia sering memilih UDP dibanding TCP adalah? **Aplikasi tersebut toleran terhadap loss tetapi sensitif terhadap laju pengiriman**
2. Bit flag pada header TCP yang dipakai untuk memulai pembentukan koneksi adalah? **SYN**
3. Bob membaca e-mail dari laptop dan ponsel secara bergantian dan ingin struktur folder serta status pesannya sama di kedua perangkat. Protokol akses yang paling sesuai adalah? **IMAP**
4. Cacat fatal pada rdt2.0 muncul ketika? **Pesan ACK atau NAK yang diterima sender rusak**
5. Cache web dikatakan berperan sebagai klien sekaligus server. Pernyataan yang tepat adalah? **Server bagi browser yang meminta objek dan klien bagi origin server**
6. Dalam BitTorrent, mekanisme tit-for-tat berarti Alice? **Mengirim chunk kepada empat peer yang saat ini mengirim chunk kepadanya dengan laju tertinggi**
7. Dalam BitTorrent, sebuah file dibagi menjadi potongan (chunk) berukuran? **256 Kb**
8. Dengan asumsi yang sama (F/u = 1 jam, us = 10u, dmin lebih besar atau sama dengan us), waktu minimum distribusi file ke N = 30 klien dengan pendekatan client-server adalah? **3 jam**
9. Di sisi pengirim, lapisan transport memperlakukan pesan dari aplikasi dengan cara? **Memecahnya menjadi segmen-segmen lalu meneruskannya ke lapisan jaringan**
10. Dua kata 16 bit 1000000000000001 dan 1000000000000010 dijumlahkan dengan aturan one's complement (carry out ditambahkan kembali ke hasil). Nilai checksum yang dikirim adalah? **1111111111111011**
11. EstimatedRTT saat ini 100 ms dan alpha = 0,125. Diperoleh SampleRTT baru 180 ms. Nilai EstimatedRTT yang baru adalah? **110 ms**
12. Host A mengirim dua segmen berturut-turut: Seq=92 dengan 8 byte data, lalu Seq=100 dengan 20 byte data. Segmen pertama hilang dan hanya segmen kedua yang tiba di Host B. Nilai ACK yang dikirim Host B adalah? **ACK=92**
13. Informasi "state" yang dipertahankan server FTP selama satu sesi adalah? **Direktori kerja saat ini dan status autentikasi klien**
14. Internet yang padat dengan cache memberi manfaat berupa? **Penyedia konten dengan sumber daya terbatas tetap dapat menyampaikan konten secara efektif**
15. Jika nilai timeout TCP ditetapkan terlalu pendek dibanding RTT, akibatnya adalah? **Terjadi premature timeout dan retransmisi yang tidak perlu**
16. Kode respons FTP 331 memiliki arti? **Username diterima, password diperlukan**
17. Kode status yang dikirim server sebagai jawaban Conditional GET jika objek di cache masih mutakhir adalah? **304 Not Modified**
18. Komponen cookie yang disimpan di sisi pengguna dan dikelola oleh browser adalah? **Berkas cookie di host pengguna**
19. Koneksi TCP dimulai dengan cwnd = 1 MSS dan ssthresh = 8 MSS, tanpa loss sama sekali. Berapa nilai cwnd pada round transmisi ke-7 (round pertama cwnd = 1 MSS)? **11 MSS**
20. Laju upload tiap klien adalah u, F/u = 1 jam, laju upload server us = 10u, dan dmin lebih besar atau sama dengan us. Untuk N = 30 peer, waktu minimum distribusi file dengan pendekatan P2P adalah? **0,75 jam**
21. Link 1 Gbps, delay propagasi 15 ms, paket 8.000 bit. Dengan stop-and-wait, utilisasi sender kira-kira? **0,00027**
22. Melanjutkan soal sebelumnya, DevRTT lama = 5 ms, beta = 0,25, dan selisih SampleRTT terhadap EstimatedRTT lama adalah 80 ms. Nilai TimeoutInterval yang baru adalah? **205 ms**
23. Mengabaikan slow start, loss terjadi saat ukuran window W = 1.000.000 bit dan RTT = 200 ms. Throughput rata-rata koneksi TCP tersebut kira-kira? **3,75 Mbps**
24. Mengapa root name server relatif jarang dihubungi dalam praktik? **Karena local name server biasanya sudah menyimpan cache alamat TLD server**
25. Mengapa two-way handshake tidak selalu cukup untuk membentuk koneksi di jaringan nyata? **Karena pesan dapat tertunda, diretransmisi, atau salah urut sehingga koneksi setengah terbuka dan data lama dapat diterima**
26. Nilai alpha yang umum dipakai pada rumus EstimatedRTT TCP adalah? **0,125**
27. Nilai rwnd pada header TCP dipakai penerima untuk memberi tahu pengirim mengenai? **Ruang buffer penerima yang masih kosong**
28. Nomor urut (sequence number) pada segmen TCP menyatakan? **Nomor byte pertama dari data segmen tersebut dalam aliran byte**
29. Pada ATM ABR, bit CI pada RM cell menandakan? **Indikasi kemacetan pada jalur**
30. Pada DHT dengan ruang ID 0 sampai 63 dan peer dengan ID 1, 12, 13, 25, 32, 40, 48, 60, pasangan key-value dengan key = 45 disimpan pada peer? **48**
31. Pada fase slow start TCP, nilai awal cwnd adalah? **1 MSS**
32. Pada Go-Back-N, receiver menerima paket dengan nomor urut lebih tinggi dari yang diharapkan (ada gap). Tindakan receiver adalah? **Membuang paket tersebut dan mengirim ulang ACK untuk nomor urut berurutan tertinggi**
33. Pada iterated query DNS, server yang dihubungi dan tidak mengetahui jawaban akan? **Membalas dengan nama server lain yang sebaiknya dihubungi**
34. Pada pemrograman socket Python, tipe socket yang dipakai untuk layanan UDP adalah? **SOCK_DGRAM**
35. Pada rdt2.2 yang bebas NAK, bagaimana receiver menyatakan bahwa paket yang diterimanya rusak? **Mengirim ACK untuk paket terakhir yang diterima dengan benar beserta nomor urutnya**
36. Pada rdt3.0, apa yang terjadi jika timeout terlalu cepat (premature timeout) padahal ACK hanya terlambat? **Sender mengirim ulang paket yang sama sehingga receiver menerima duplikat dan membuangnya berdasarkan nomor urut**
37. Pada server TCP Python, fungsi accept() mengembalikan? **Socket baru yang khusus dipakai berkomunikasi dengan satu klien tertentu**
38. Pada skenario kemacetan dengan router berbuffer tak hingga (skenario 1), ketika laju kedatangan mendekati kapasitas R? **Delay antrian membesar tanpa batas meskipun throughput mendekati R/2**
39. Pada TCP Reno, cwnd = 16 MSS ketika terjadi loss yang dideteksi lewat timeout. Setelah kejadian ini, nilai ssthresh dan cwnd berturut-turut adalah? **ssthresh = 8 MSS, cwnd = 1 MSS**
40. Pendekatan congestion control yang dipakai TCP termasuk kategori? **End-to-end, kemacetan disimpulkan dari loss dan delay yang diamati end system**
41. Perbedaan Selective Repeat dibanding Go-Back-N pada sisi sender adalah? **SR memakai timer per paket dan hanya mengirim ulang paket yang timeout**
42. Perintah SMTP yang digunakan klien untuk menyatakan alamat penerima surat adalah? **RCPT TO**
43. Protokol rdt1.0 mengasumsikan kanal yang mendasarinya? **Tidak pernah membalik bit maupun menghilangkan paket**
44. Resource record DNS dengan type=A memiliki value berupa? **Alamat IP dari hostname pada field name**
45. Respons yang diberikan server POP3 ketika sebuah perintah berhasil dijalankan adalah? **+OK**
46. Sebuah institusi memiliki access link 1,54 Mbps dan laju data rata-rata dari origin server ke browser 1,50 Mbps. Jika dipasang cache dengan hit rate 0,4, berapa utilisasi access link setelah cache dipasang? **Sekitar 0,58**
47. Sebuah link berkapasitas R sudah dipakai oleh 9 koneksi TCP. Aplikasi baru membuka 11 koneksi TCP paralel. Laju agregat yang diperoleh aplikasi baru tersebut kira-kira? **R/2**
48. Sebuah protokol pipelined memakai nomor urut sepanjang 3 bit. Ukuran window maksimum untuk Go-Back-N dan Selective Repeat berturut-turut adalah? **7 dan 4**
49. Selective Repeat memakai nomor urut 0, 1, 2, 3 dengan ukuran window 3. Masalah yang dapat terjadi adalah? **Receiver tidak dapat membedakan retransmisi paket lama dengan paket baru yang bernomor urut sama**
50. Sender rdt2.1 memiliki dua kali lebih banyak state dibanding rdt2.0 karena? **Harus mengingat apakah paket yang sedang menunggu ACK bernomor urut 0 atau 1**
51. Serangan yang mengirimkan balasan DNS palsu agar disimpan di cache server DNS disebut? **DNS poisoning**
52. Server DNS yang pertama kali dihubungi oleh sebuah host saat melakukan query nama adalah? **Local DNS name server**
53. SMTP mensyaratkan header dan body pesan surat berada dalam format? **7-bit ASCII**
54. Socket TCP diidentifikasi oleh? **Empat nilai yaitu IP sumber, port sumber, IP tujuan, dan port tujuan**
55. Susan mengakses sebuah situs e-commerce untuk pertama kali. Apa yang dilakukan situs tersebut agar dapat mengenali Susan pada kunjungan berikutnya? **Membuat ID unik dan entri basis data, lalu mengirimkannya lewat header Set-cookie**
56. TCP melakukan fast retransmit ketika sender? **Menerima tiga ACK duplikat untuk data yang sama**
57. Ukuran RcvBuffer bawaan (typical default) pada TCP yang disebutkan dalam materi adalah? **4.096 byte**
58. Untuk menangani peer churn pada circular DHT, setiap peer menyimpan alamat dari? **Dua successor berikutnya**
59. Untuk mencapai throughput 10 Gbps dengan segmen 1.500 byte dan RTT 100 ms, sebuah koneksi TCP memerlukan window in-flight sekitar? **83.333 segmen**
60. Untuk menutup sisi koneksinya, sebuah host TCP mengirim segmen dengan? **Bit FIN bernilai 1**