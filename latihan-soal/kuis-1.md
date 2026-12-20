# Latihan Soal: Kuis 1

1. Apa arti beberapa nilai delay untuk satu hop pada traceroute? **Hasil pengukuran dari beberapa packet probe**
2. Apa arti HTTP status code 404? **Requested resource tidak ditemukan pada server.**
3. Apa fungsi DSLAM? **Mengagregasikan banyak DSL subscriber connections di central office**
4. Apa peran API Internet bagi sebuah aplikasi? **Menentukan bagaimana program meminta layanan komunikasi dari network infrastructure**
5. Apa peran ISP tingkat atas dalam struktur Internet yang dijelaskan pada bab ini? **Menghubungkan network tingkat bawah pada geographic region yang luas**
6. Apa perbedaan utama antara recursive dan iterative DNS query? **Recursive server memperoleh final answer untuk requester; iterative server mengembalikan referral terbaik yang dimilikinya.**
7. Apa yang didefinisikan oleh application-layer protocol? **message type, syntax, semantics, dan rule tentang kapan message dikirim**
8. Apa yang dimaksud dengan Web object? **Sebuah file yang dapat dialamatkan oleh satu URL**
9. Apa yang disediakan UDP kepada application selain IP? **process-to-process delivery dan error checking tanpa reliability guarantee**
10. Apa yang membedakan instantaneous throughput dari average throughput? **Instantaneous throughput diukur pada suatu saat tertentu, sedangkan average throughput diukur selama interval yang lebih panjang**
11. Apa yang secara umum terjadi ketika transport-layer segment diberikan ke network layer? **network layer menambahkan header miliknya untuk membentuk datagram**
12. Bagaimana cookie dapat membuat user session di atas stateless HTTP? **Browser mengembalikan server-issued identifier yang dikaitkan server dengan stored state.**
13. Bagaimana DNS membantu e-mail delivery? **DNS memetakan mail-server alias atau domain ke canonical mail server menggunakan MX information.**
14. Dua perangkat apa yang diidentifikasi sebagai jenis packet switch yang paling menonjol? **Router dan link-layer switch**
15. Dua program yang dibuat secara independen dapat beroperasi bersama karena keduanya mengikuti message format dan response rule yang sama. Apa penjelasan terbaik? **Keduanya mengimplementasikan application-layer protocol yang sama.**
16. Dua site menyajikan object identik melalui link dengan rate yang sama dan memiliki RTT yang sama. Trace menunjukkan Site A membuka TCP connection baru untuk setiap object, sedangkan Site B menggunakan kembali satu connection dan mengirim beberapa request tanpa menunggu response sebelumnya. Mechanism mana yang paling tepat menjelaskan completion time Site B yang lebih rendah? **Site B menghindari connection setup berulang dan dapat melakukan request pipelining.**
17. Hubungan apa yang ada antara layer yang berdekatan? **Sebuah layer menyediakan layanan kepada upper layer sambil menggunakan layanan dari lower layer**
18. Istilah apa yang digunakan untuk perangkat yang terhubung ke Internet dan menjalankan aplikasi network? **end system**
19. Jika La/R > 1 berlangsung secara terus-menerus, kesimpulan mana yang paling tepat? **Offered load melebihi service capacity, sehingga queue tidak dapat tetap stabil tanpa batas**
20. Keuntungan utama apa yang dapat diberikan circuit switching dibanding packet switching? **Resources yang reserved dan dapat diprediksi untuk suatu sesi komunikasi**
21. Mengapa circuit switching dapat membuang resources? **Reserved capacity dapat menganggur ketika pengguna tidak mengirimkan data**
22. Mengapa data center besar lazim digunakan oleh layanan client-server berskala besar? **Satu server host mungkin tidak mampu menangani service demand.**
23. Mengapa DNS diimplementasikan sebagai distributed hierarchy, bukan satu central server? **Untuk meningkatkan scalability, fault tolerance, traffic distribution, dan proximity.**
24. Mengapa dua network mungkin melakukan peering secara langsung? **Untuk bertukar traffic tanpa selalu melewati transit provider upstream**
25. Mengapa elastic application sering dapat mentoleransi throughput yang berubah-ubah? **Application tersebut dapat menggunakan throughput yang tersedia tanpa memerlukan fixed minimum rate.**
26. Mengapa entitas yang berkomunikasi harus menerapkan protocol yang kompatibel? **Jika tidak, mereka dapat menafsirkan format message atau tindakan yang diharapkan secara berbeda**
27. Mengapa FTP control disebut out-of-band? **Control information menggunakan connection yang terpisah dari file data connection.**
28. Mengapa full-mesh connection di antara semua access ISP tidak praktis? **Jumlah pairwise connections yang dibutuhkan tumbuh sangat cepat ketika jumlah ISP meningkat**
29. Mengapa HTTP tidak perlu mengimplementasikan recovery sendiri dari lost segment ketika menggunakan TCP? **TCP menyediakan reliable data transfer kepada HTTP.**
30. Mengapa ISP yang dikelola secara independen harus saling terhubung? **Agar host yang terhubung melalui ISP berbeda dapat berkomunikasi**
31. Mengapa layering berguna dalam sistem network yang kompleks? **Membagi fungsi menjadi modul dengan layanan dan interface yang terdefinisi**
32. Mengapa mail message header “From:” tidak boleh disamakan dengan SMTP “MAIL FROM”? **Yang satu merupakan bagian dari message content; yang lain merupakan SMTP envelope command.**
33. Mengapa network application lebih luas daripada application-layer protocol-nya? **Application juga mencakup user interface, data, dan implementation logic.**
34. Mengapa non-persistent HTTP biasanya memerlukan kira-kira dua RTT sebelum sebuah object selesai tiba, tidak termasuk transmission time? **Satu RTT digunakan untuk membentuk TCP connection dan satu RTT lain membawa HTTP request serta initial response.**
35. Mengapa optical fiber menarik untuk network berkecepatan tinggi? **Mendukung transmission rate tinggi dan tahan terhadap interferensi elektromagnetik**
36. Mengapa P2P distribution dapat memiliki scalability lebih baik daripada client-server distribution ketika jumlah peer bertambah? **Aggregate upload capacity bertambah ketika peer bergabung.**
37. Mengapa packet dapat mengalami queueing delay pada suatu output link? **Link mungkin sedang mentransmisikan packet lain**
38. Mengapa packet loss terjadi ketika buffer router penuh? **Packet baru tidak memiliki ruang storage yang tersedia dan dapat dibuang**
39. Mengapa packet switching menarik untuk komunikasi komputer dibanding circuit switching tradisional? **Traffic komputer sering berganti antara periode aktif dan tidak aktif, sehingga capacity yang reserved secara permanen menjadi tidak efisien**
40. Mengapa passive packet sniffing dapat sulit dideteksi? **Sniffer dapat mengamati packet tanpa mengirim packet sendiri**
41. Mengapa peer dan key diberi identifier dalam circular identifier space yang sama? **Agar deterministic rule dapat menetapkan setiap key kepada responsible peer.**
42. Mengapa SMTP menggunakan direct TCP transfer antara sending mail server dan receiving mail server? **Sending server membentuk TCP connection dan melakukan push message ke receiving server.**
43. Mengapa TCP client menggunakan send() tanpa menyertakan destination pada setiap call? **Socket sudah dikaitkan dengan remote endpoint oleh connect().**
44. Mengapa TCP server menggunakan welcoming socket dan connection socket? **Welcoming socket menerima client baru; setiap connection socket berkomunikasi dengan satu client.**
45. Mengapa UDP sendto() harus menyertakan destination address? **UDP tidak memiliki pre-established connection yang mengikat socket kepada satu peer.**
46. Mengapa upload capacity setiap peer penting dalam P2P file distribution? **Upload capacity tersebut menyumbangkan service capacity untuk mendistribusikan data kepada peer lain.**
47. Mengapa Web cache dapat mengurangi user-perceived response time? **Cached object yang dekat dapat dikirim tanpa melewati access path yang lebih lambat menuju origin server.**
48. Mengapa Web sangat penting bagi pertumbuhan Internet pada 1990-an? **Web menciptakan platform yang mudah diakses untuk banyak aplikasi dan layanan komersial baru**
49. Packet 6 Mbit dikirim melalui link 3 Mbps. Berapa lama sender membutuhkan waktu untuk menempatkan seluruh packet ke link? **2 s**
50. Pada sender, header transport ditambahkan ke application message, kemudian header network ditambahkan. Pernyataan mana yang benar? **Payload network layer yang dihasilkan berisi seluruh transport segment**
51. Pengamatan mana yang paling baik membedakan DSL access dan kabel sebagaimana dijelaskan dalam bab ini? **DSL biasanya menyediakan dedicated line dari setiap rumah ke central office, sedangkan capacity kabel digunakan bersama pada segmen lingkungan**
52. Perbedaan apa yang dibuat bab ini antara virus dan worm? **Virus umumnya memerlukan interaksi pengguna, sedangkan worm dapat menyebar tanpa interaksi pengguna secara eksplisit**
53. Relationship apa yang dinyatakan oleh CNAME record? **alias hostname ke canonical hostname**
54. Ribuan host yang telah dikompromikan secara bersamaan membanjiri sebuah Web server dengan traffic. Jenis serangan apa yang terjadi? **DDoS**
55. Satu packet melewati dua link store-and-forward, masing-masing berkecepatan R, dan propagation delay diabaikan. Berapa end-to-end transmission delay? **2L/R**
56. Sebuah aplikasi suara membutuhkan capacity yang dapat diprediksi sepanjang call meskipun sesekali hanya mengirim sedikit data. Konsep switching mana yang paling langsung menyediakan perilaku ini? **Circuit switching**
57. Sebuah browser mengirim connection request, menunggu respons, lalu mengirim permintaan Web. Sifat protocol apa yang paling langsung ditunjukkan? **Pertukaran message berurutan dan tindakan yang terkait**
58. Sebuah cache memiliki hit rate 40% untuk request yang tanpa cache akan melintasi access link. Berapa persentase request yang tetap melintasi link tersebut? **60%**
59. Sebuah content provider besar membangun backbone global privat dan terhubung langsung ke banyak access ISP. Apa dampak arsitektural dari langkah ini? **Dapat melewati sebagian hierarki ISP tradisional dan memberikan kendali lebih besar terhadap senderan konten**
60. Sebuah distribution service pada awalnya bergantung pada satu server. Ketika user baru bergabung, total demand meningkat, tetapi aggregate upload capacity juga meningkat karena para user saling bertukar chunk. Architectural property mana yang paling tepat menjelaskan perilaku ini? **P2P self-scalability**
61. Sebuah distributor memiliki upload capacity 100 Mbps. Setiap peer baru melakukan download hingga 20 Mbps dan menyumbangkan upload capacity 4 Mbps setelah menerima sebagian file. Hasil pengukuran menunjukkan distribution time pada awalnya meningkat cepat, tetapi pertumbuhannya melambat ketika additional peer bergabung. Penjelasan mana yang paling tepat untuk hasil tersebut? **Aggregate upload capacity meningkat karena additional peer menjadi content supplier**
62. Sebuah end-to-end path memiliki tiga link. Setiap link memberikan transmission delay 4 ms dan propagation delay 6 ms. Abaikan processing dan queueing. Berapa total delay? **30 ms**
63. Sebuah file-distribution application membagi file menjadi beberapa chunk. Host A melakukan download chunk 1–10 dari permanent server, menerima chunk 11–15 dari Host B, dan secara bersamaan melakukan upload completed chunk kepada Host C dan D. Architectural classification mana yang paling sesuai dengan behavior tersebut? **P2P karena participating host menerima sekaligus menyediakan content**
64. Sebuah lingkungan memiliki 200 rumah yang terhubung melalui segmen kabel yang sama. Banyak rumah mulai mengunduh secara bersamaan. Sifat apa yang paling relevan terhadap access performance mereka? **Shared access capacity**
65. Sebuah link 1 Mbps dibagi menjadi 10 circuit yang sama besar. Berapa capacity yang diperoleh setiap circuit? **100 kbps**
66. Sebuah packet melewati empat router. Pada setiap router, processing delay 1 ms dan queueing delay 2 ms. Dengan mengabaikan transmission dan propagation, berapa total delay dari router yang ditambahkan? **12 ms**
67. Sebuah packet melewati laptop, access network Wi-Fi, sebuah router, beberapa router ISP, dan akhirnya sebuah Web server. Istilah apa yang paling tepat untuk menggambarkan urutan communication link dan packet switch yang dilewati? **Route atau path**
68. Sebuah packet yang diterima mengklaim berasal dari host tepercaya, tetapi penyerang secara manual memasukkan alamat host tersebut ke field sumber. Masalah apa yang ditunjukkan? **IP spoofing**
69. Sebuah path memiliki link capacity 20 Mbps dan 5 Mbps. Dengan mengabaikan traffic lain, berapa throughput end-to-end maksimum? **5 Mbps**
70. Sebuah path memiliki link dengan capacity 100, 50, 10, dan 80 Mbps. Berapa bottleneck rate? **10 Mbps**
71. Sebuah perangkat memeriksa informasi layer IP dan meneruskan traffic menuju tujuan. Menurut model layer dalam bab ini, perangkat tersebut kemungkinan besar apa? **Router**
72. Sebuah perangkat meneruskan frame menggunakan informasi link layer tetapi tidak memproses informasi forwarding pada layer IP. Perangkat apakah itu? **link-layer switch**
73. Sebuah perusahaan menghubungkan komputer desktop ke switch Ethernet pusat. Kategori network apa dari bab ini yang paling tepat menggambarkannya? **access network perusahaan**
74. Sebuah router menerima packet untuk output link pada rate 8 Mbps, sementara link tersebut hanya dapat mentransmisikan 5 Mbps dalam interval yang cukup lama. Perilaku langsung apa yang diharapkan? **Packet menumpuk di queue**
75. Sebuah sensor mengirim fresh temperature reading setiap detik. Reading yang tiba terlambat lebih dari dua detik tidak lagi bernilai karena reading yang lebih baru sudah tersedia. Application dapat mentoleransi occasional missing reading dan harus menghindari connection-establishment delay. Transport choice mana yang paling sesuai dengan requirement tersebut? **UDP karena menghindari connection setup dan memungkinkan application mentoleransi loss**
76. Sebuah signal menempuh jarak 1.000 km melalui medium dengan kecepatan 2×10^8 m/s. Kira-kira berapa propagation delay-nya? **5 ms**
77. Seorang pemrogram ingin program pada Host A mengirim data ke program pada Host B. Menurut pandangan Internet sebagai penyedia layanan, apa yang secara konseptual harus digunakan pemrogram? **Interface yang disediakan end system untuk mengakses network communication services**
78. Sepuluh simultaneous connections berbagi secara adil sebuah link backbone 100 Mbps. Jika backbone tersebut adalah bottleneck, kira-kira berapa throughput yang tersedia untuk setiap koneksi? **10 Mbps**
79. Setelah menerima FTP LIST command pada control connection, bagaimana server harus mentransfer directory-listing data? **mengirim directory listing melalui separate data connection**
80. SMTP command mana yang menandai awal message content setelah sender dan recipient command? **DATA**
81. Terdapat beberapa packet-switched network independen yang tidak dapat berkomunikasi satu sama lain. Perkembangan historis mana yang mengatasi masalah ini? **Internetworking architecture**
82. Trace dari satu persistent TCP connection menunjukkan: request 1, response 1, idle gap; request 2, response 2, idle gap; request 3, response 3. Connection tidak pernah dibuka kembali. HTTP optimization mana yang belum digunakan dan dapat menghilangkan waktu tunggu sebelum request 2 dan 3? **pipelining**
83. Ukuran packet menjadi dua kali lipat sementara link rate tetap. Apa yang terjadi pada transmission delay? **Menjadi dua kali lipat**