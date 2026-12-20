| Name                    | NRP        | Kelas     |
| ---                     | ---        | ----------|
| Julianda Caesar Prakoso | 5025251028 | C         |

> [!IMPORTANT]
> Remember to use the IP prefix allocation provided earlier for this pre-lab assignment (pra-praktikan) and for future ones.
> Access it on [Linktree](https://linktr.ee/jarkom)

> [!TIP]
> **Due Date : 15th October 2026, 23.00 WIB**

## Put your GNS3 Project files here!

[pra-praktikum-modul-2.gns3project](https://drive.google.com/file/d/1_ooJltpW4BVvS7TaUpIPs7t_94K4QpDs/view?usp=drive_link)

# Tugas Mandiri (Bagian A, B dan C)

> [!IMPORTANT]
> Tugas mandiri ini adalah kelanjutan dari konfigurasi yang telah dikerjakan pada Bagian A hingga C. Pastikan konfigurasi sebelumnya tetap berjalan sebelum mengerjakan tugas mandiri.
>
> *This independent task is a continuation of the configurations performed in Parts A through C. Ensure that the previous configurations remain running before proceeding with the independent task.*

#### Soal 1

> Buatlah konfigurasi network seperti yang ada pada soal dengan penambahan node Web3 yang akan digunakan sebagai backend HTTP server baru. Gunakan IP address statis pada subnet yang sama dengan node Web1 dan Web2. Tentukan IP address, subnet mask, dan gateway yang digunakan oleh Web3.
>
> Configure the network for the Web3 node, which will be used as a new HTTP backend server. Use a static IP address within the same subnet as Web1 and Web2. Specify the IP address, subnet mask, and gateway used by Web3.

> [!IMPORTANT]
> Pastikan untuk menunjukkan konfigurasi tiap node, termasuk router, netics-pc-X, web1, web2 dan web3. Ikuti semua langkah yang diberikan pada dokumen soal.
>
> Yang ditunjukkan adalah network configuration, dan service configuration yand ada dalam node tersebut, misal Chernobog adalah DNS server, tunjukkan konfigurasi DNS nya, dan seterusnya.
>
> *Ensure you show the configuration for each node, including the router, netics-pc-X, web1, web2, and web3. Follow all the steps provided in the problem document.*
>
> *What is shown is the network configuration and service configuration present on that node, for example, if `Chernobog` is a DNS server, show its DNS configuration, and so on.*

**Answer:**

**Topologi Tugas Mandiri (Bagian A, B, dan C):**

![image](assets/soal-01/01.png)

**Topologi dengan Web3:**

![image](assets/soal-01/02.png)

**Konfigurasi tiap node:**

_Router:_

![image](assets/soal-01/03.png)

_Kazdel:_

- Configure

  ![image](assets/soal-01/04.png)

- Reverse Proxy

  ![image](assets/soal-01/05.png)

_Aegir:_

- Configure:

  ![image](assets/soal-01/06.png)

- DHCP Server:

  ![image](assets/soal-01/07.png)

_Chernobog:_

- Configure

  ![image](assets/soal-01/08.png)

- DNS Server

  ![image](assets/soal-01/09.png)

_Sargon:_

![image](assets/soal-01/10.png)

_Iberia:_

![image](assets/soal-01/11.png)

_Higashi:_

![image](assets/soal-01/12.png)

_Ognisko:_

![image](assets/soal-01/13.png)

_Web1:_

- Configure

  ![image](assets/soal-01/14.png)

- HTML

  ![image](assets/soal-01/15.png)

- Backend HTTP Server

  ![image](assets/soal-01/16.png)

_Web2:_

- Configure

  ![image](assets/soal-01/17.png)

- HTML

  ![image](assets/soal-01/18.png)

- Backend HTTP Server

  ![image](assets/soal-01/19.png)

- Flask

  ![image](assets/soal-01/20.png)

_Web3:_

- Configure

  ![image](assets/soal-01/21.png)

- HTML

  ![image](assets/soal-01/22.png)

- Backend HTTP Server

  ![image](assets/soal-01/23.png)

#### Soal 2

> Install dan konfigurasi nginx pada Web3 sebagai HTTP server backend, mengikuti langkah yang sama seperti pada Web1 (netics-pc-8) dan Web2 (netics-pc-9) di Bagian C: install nginx, lalu buat struktur direktori konfigurasi (`/root/myconfig`), web (`/root/myweb`), dan log (`/root/mylogs`) seperti yang digunakan pada Bagian A. Tunjukkan juga ulang konfigurasi nginx serta struktur direktori yang sudah ada pada Web1 dan Web2 sebagai pembanding/verifikasi bahwa keduanya tetap konsisten dengan Web3.
>
> *Install and configure nginx on Web3 as an HTTP backend server, following the same steps used for Web1 (netics-pc-8) and Web2 (netics-pc-9) in Part C: install nginx, then create the configuration (`/root/myconfig`), web (`/root/myweb`), and log (`/root/mylogs`) directory structure used in Part A. Also show the existing nginx configuration and directory structure on Web1 and Web2 as a comparison/verification that they remain consistent with Web3.*


**Answer:**

Pembuatan struktur direktori:
```bash
mkdir -p /root/myconfig
mkdir -p /root/myweb
mkdir -p /root/mylogs
```

**Konfigurasi:**

_Web1:_

- Konfigurasi nginx

  ![image](assets/soal-01/16.png)

- Struktur direktori

  ![image](assets/soal-02/01.png)

_Web2:_

- Konfigurasi nginx

  ![image](assets/soal-01/19.png)

- Struktur direktori

  ![image](assets/soal-02/02.png)

_Web3:_

- Konfigurasi nginx

  ![image](assets/soal-01/23.png)

- Struktur direktori

  ![image](assets/soal-02/03.png)

Berdasarkan hasil pengecekan struktur direktori menggunakan perintah `tree` melalui terminal PuTTY, terdapat perbedaan yang terletak pada node `web2` dibandingkan dengan kedua server lainnya. Pada server `web1` dan `web3`, struktur direktori kerja saat itu sama persis, yaitu hanya memiliki tiga direktori utama yang terdiri dari `myconfig` (yang berisi berkas konfigurasi `nginx.conf`), `mylogs` (direktori log yang masih kosong), serta `myweb` (yang berisi berkas web utama `index.html`), dengan total keseluruhan sebanyak 4 direktori dan 2 berkas. Sementara itu, server `web2` memiliki tambahan struktur direktori di dalamnya. Selain memiliki tiga direktori yang sama seperti `web1` dan `web3`, server `web2` dilengkapi dengan satu direktori tambahan bernama `aplikasi` yang di dalamnya berisi sebuah berkas program dengan nama `program.py`, sehingga total keseluruhan pada server `web2` menjadi 5 direktori dan 3 berkas. Perbedaan ini menunjukkan bahwa server `web2` dipersiapkan untuk menjalankan fungsi tambahan yang melibatkan skrip Python di samping konfigurasi layanan web dasar yang berjalan pada `web1` dan `web3`.

#### Soal 3

> Buatlah halaman `index.html` pada Web3 yang memiliki isi berbeda dari Web1 (berisi "Ini WEB-1") dan Web2 (berisi "Ini WEB-2") sehingga dapat digunakan untuk membuktikan bahwa request berhasil diteruskan ke Web3.
>
> *Create an `index.html` page on Web3 with content different from Web1 (which contains "Ini WEB-1") and Web2 (which contains "Ini WEB-2") so that it can be used to prove that requests are successfully forwarded to Web3.*
 
**Answer:**

**Halaman index.html**

![image](assets/soal-03/01.png)

File index.html yang terletak di dalam direktori /root/myweb/ telah dikonfigurasi menggunakan tag dasar HTML berupa elemen `head` yang memuat judul halaman (title) bertuliskan "This is My Web" serta elemen `body` yang berisi teks paragraf "Ini WEB-3". Ketika dilakukan pengujian atau pengaksesan web melalui peramban, isi yang akan muncul pada layar adalah teks "Ini WEB-3" di bagian badan halaman serta judul tab "This is My Web".

#### Soal 4

> Konfigurasikan nginx pada Web3 agar HTTP server berjalan pada port `8080` (sama seperti Web1 dan Web2). Jelaskan konfigurasi `listen`, `server_name`, `root`, `index`, dan `location` yang digunakan.
> Kemudian buktikan bahwa HTTP server pada Web3 dapat diakses secara langsung dari client menggunakan alamat IP dan port `8080`. Gunakan `curl` untuk melakukan pengujian.
>
> *Configure nginx on Web3 so that the HTTP server runs on port `8080` (the same as Web1 and Web2). Explain the purpose of the `listen`, `server_name`, `root`, `index`, and `location` directives used in the configuration.*
> *Then, prove that the HTTP server on Web3 can be accessed directly from a client using its IP address and port `8080`. Use `curl` to perform the test.*
 
**Answer:**

**Konfigurasi nginx:**

![image](assets/soal-01/23.png)

Penjelasan konfigurasi:
- `listen`: Mengatur server agar mendengarkan koneksi atau permintaan HTTP yang masuk pada port `8080`.
- `server_name`: Menentukan nama server dengan menggunakan wildcard `_` agar dapat merespons permintaan dari semua nama host atau alamat IP yang masuk.
- `root`: Menetapkan direktori utama `/root/myweb` sebagai lokasi penyimpanan berkas-berkas web yang akan diakses oleh pengguna.
- `index`: Menentukan berkas utama `index.html` yang akan dibuka secara otomatis saat direktori root diakses.
- `location`: Mengatur aturan penanganan URL untuk direktori tertentu, di mana blok `location /` menggunakan `try_files` untuk mencari berkas atau direktori yang diminta, atau mengembalikan status `404` jika tidak ditemukan.

**Pengujian pada node `Sargon`:**

![image](assets/soal-04/01.png)

#### Soal 5

> Konfigurasikan reverse proxy pada `Kazdel` (yang sudah memiliki blok `location` untuk `/web1` menuju Web1 dan `/web2` menuju Web2) agar request ke `http://www.netics.my.id/web3` diteruskan ke Web3 melalui port `8080`, dengan menambahkan blok `location` baru pada `nginx.conf` tanpa mengganggu konfigurasi `/web1`, `/web2`, dan `/app` yang sudah ada.
>
> *Configure the reverse proxy on `Kazdel` (which already has `location` blocks for `/web1` pointing to Web1 and `/web2` pointing to Web2) so that requests to `http://www.netics.my.id/web3` are forwarded to Web3 through port `8080`, by adding a new `location` block in `nginx.conf` without disrupting the existing `/web1`, `/web2`, and `/app` configuration.*
 
**Answer:**
 
**Konfigurasi `nginx.conf` pada `Kazdel`:**

![image](assets/soal-01/05.png)

Konfigurasi blok `location = /web3` pada _reverse proxy_ Kazdel menggunakan pencocokan akurat (=) untuk menangkap permintaan yang masuk ke alamat `http://www.netics.my.id/web3` secara tepat tanpa mengganggu rute lain seperti /web1, /web2, dan /app yang sudah ada. Di dalam blok tersebut, direktif proxy_pass `http://10.166.200.22:8080`; berfungsi untuk meneruskan setiap permintaan HTTP yang diterima ke Web3 pada IP `10.166.200.22` port `8080`, disertai dengan direktif `proxy_set_header` untuk meneruskan informasi header `Host` dan alamat IP asli klien (`X-Real-IP`) ke tujuan.

#### Soal 6

> Buktikan bahwa Web3 dapat diakses melalui reverse proxy menggunakan:
>
> `curl http://www.netics.my.id/web3`
>
> Pastikan response yang diterima menunjukkan isi halaman dari Web3, dan tunjukkan juga bahwa endpoint `/web1` dan `/web2` yang sudah ada sebelumnya tetap berfungsi normal setelah penambahan `/web3`.
>
> *Prove that Web3 can be accessed through the reverse proxy using:*
>
> `curl http://www.netics.my.id/web3`
>
> *Make sure that the received response contains the page content served by Web3, and also show that the pre-existing `/web1` and `/web2` endpoints still work normally after adding `/web3`.*
 
**Answer:**

**Pengujian menggunakan _command_ `curl`:**

![image](assets/soal-06/01.png)

**Pengujian _web_ lainnya:**

- Web1

  ![image](assets/soal-06/02.png)

- Web2

  ![image](assets/soal-06/03.png)

#### Soal 7

> Tambahkan record DNS baru untuk domain `app.netics.my.id` pada DNS server (Chernobog, zona `netics.my.id`). Domain tersebut harus mengarah ke IP address reverse proxy `Kazdel` ([IP Prefix].200.11), bukan langsung ke Web3.
> Buktikan bahwa `app.netics.my.id` berhasil di-resolve oleh client menggunakan DNS server internal. Gunakan `ping` atau command DNS yang tersedia untuk menunjukkan hasil resolusi.
>
> *Add a new DNS record for `app.netics.my.id` on the DNS server (Chernobog, zone `netics.my.id`). The domain must point to the IP address of the reverse proxy `Kazdel` ([IP Prefix].200.11), not directly to Web3.*
> *Prove that `app.netics.my.id` can be successfully resolved by the client using the internal DNS server. Use `ping` or an available DNS command to show the resolution result.*
 
**Answer:**

**Konfigurasi DNS Server (Chernobog)** 

Tambahkan record tipe A baru pada berkas zona `netics.my.id` di direktori `/root/dns/db.netics.my.id` dengan menuliskan `app IN A 10.166.200.11` agar domain `app.netics.my.id` mengarah langsung ke alamat IP server _reverse proxy_ Kazdel.

![image](assets/soal-07/01.png)

**Pengujian Klien (Sargon)**

Pengujian menggunakan perintah `ping app.netics.my.id` pada terminal klien untuk memastikan domain berhasil di-resolve ke IP `10.166.200.11` melalui DNS server internal dengan respons koneksi yang sukses.

![image](assets/soal-07/02.png)

#### Soal 8

> Konfigurasikan nginx pada `Kazdel` agar `app.netics.my.id` dapat digunakan sebagai name-based virtual host. Request ke domain tersebut harus diteruskan ke Web3.
> Buktikan bahwa `app.netics.my.id` dapat digunakan untuk mengakses Web3 melalui reverse proxy menggunakan `curl`.
>
> *Configure nginx on `Kazdel` so that `app.netics.my.id` can be used as a name-based virtual host. Requests to this domain must be forwarded to Web3.*
> *Prove that `app.netics.my.id` can be used to access Web3 through the reverse proxy using `curl`.*

**Answer:**

**Konfigurasi Nginx pada Server Kazdel**

Tambahkan blok `server` baru pada berkas `/root/myconfig/nginx.conf` dengan mendefinisikan `server_name app.netics.my.id;` dan mengatur blok `location /` menggunakan `proxy_pass http://10.166.200.22:8080;` agar setiap permintaan yang masuk ke domain tersebut diteruskan langsung ke Web3.

![image](assets/soal-08/01.png)

**Pembuktian Akses dengan `curl`**

Pengujian dilakukan pada terminal klien menggunakan perintah   `curl http://app.netics.my.id` yang berhasil menampilkan respons kode sumber HTML dengan teks `Ini WEB-3`, membuktikan bahwa domain virtual host berfungsi dengan baik dan reverse proxy sukses meneruskan permintaan ke server Web3.

![image](assets/soal-08/02.png)

#### Soal 9

> Buktikan bahwa endpoint berikut menghasilkan backend yang sesuai:
>
> - `http://www.netics.my.id/web1` -> Web1
> - `http://www.netics.my.id/web2` -> Web2
> - `http://www.netics.my.id/app` -> Flask pada Web2
> - `http://www.netics.my.id/web3` -> Web3
> - `http://app.netics.my.id/` -> Web3
>
> *Prove that each of the following endpoints reaches the correct backend:*
>
> - `http://www.netics.my.id/web1` -> Web1
> - `http://www.netics.my.id/web2` -> Web2
> - `http://www.netics.my.id/app` -> Flask on Web2
> - `http://www.netics.my.id/web3` -> Web3
> - `http://app.netics.my.id/` -> Web3

**Answer:**

Bukti bahwa endpoint diatas menghasilkan backend yang sesuai:

- _Web1_

  ![image](assets/soal-09/01.png)

- _Web2_

  ![image](assets/soal-09/02.png)

- _Flask_

  ![image](assets/soal-09/03.png)

- _Web3 dengan www_

  ![image](assets/soal-09/04.png)

- _Web3 dengan app_

  ![image](assets/soal-09/05.png)

#### Soal 10

> Konfigurasikan dan jalankan `termshark` dan nginx reverse-proxy secara bersamaan menggunakan `tmux` untuk menangkap traffic HTTP ketika client mengakses Web3 melalui reverse proxy (Kazdel).
> Gunakan `termshark` untuk mengamati request HTTP yang diterima oleh Web3. Identifikasi source IP, destination IP, source port, destination port, dan informasi HTTP yang terdapat pada packet.
>
> *Configure and run `termshark` and the nginx reverse proxy simultaneously using `tmux` to capture HTTP traffic when a client accesses Web3 via the reverse proxy (Kazdel).*
> *Use `termshark` to observe the HTTP request received by Web3. Identify the source IP, destination IP, source port, destination port, and HTTP information contained in the packet.*

**Answer:**

Command untuk menjalankan `tmux` dan `termshark`
```bash
tmux
termshark -i eth0
```

**Tampilan `termshark`**

- Source dan Destination IP

  ![image](assets/soal-10/01.png)

- Source dan Destination Port

  ![image](assets/soal-10/02.png)

- Informasi HTTP

  ![image](assets/soal-10/03.png)

Penjelasan data-data _traffic_ pada `termshark`:
- Source IP: `10.166.200.11` (alamat IP server reverse proxy Kazdel yang meneruskan permintaan ke jaringan tujuan).
- Destination IP: `10.166.200.137` (alamat IP klien atau Sargon yang mengirimkan permintaan awal).
- Source Port: `80` (port HTTP standar yang digunakan oleh server reverse proxy Kazdel untuk melayani komunikasi).
- Destination Port: `56686` (port asal yang digunakan pada sisi klien untuk menerima respons).
- Informasi HTTP: `HTTP/1.1 200 OK` (menunjukkan status respons HTTP berhasil dengan menyertakan detail header seperti `Server: nginx/1.28.3`, tipe konten text/html, serta panjang konten sebesar `146 byte`).

#### Soal 11

> Lakukan pengujian akses Web3 melalui reverse proxy dari minimal dua client yang berbeda, misalnya `Sargon` dan `Iberia`. Amati nilai `X-Real-IP` pada masing-masing request menggunakan `termshark`.
>
> Buktikan bahwa header `X-Real-IP` diteruskan oleh reverse proxy kepada Web3. Tunjukkan nilai `X-Real-IP` yang diterima oleh Web3.
> Bandingkan source IP pada packet yang diterima Web3 dengan nilai `X-Real-IP`. Apakah keduanya sama? Jelaskan mengapa nilai tersebut dapat berbeda.
>
> *Test access to Web3 through the reverse proxy from at least two different clients, such as `Sargon` and `Iberia`. Observe the `X-Real-IP` value for each request using `termshark`.*
>
> *Prove that the `X-Real-IP` header is forwarded by the reverse proxy to Web3. Show the value of `X-Real-IP` received by Web3.*
> *Compare the source IP address of the packet received by Web3 with the value of `X-Real-IP`. Are they the same? Explain why the two values may be different.*

**Answer:**

Pengujian akses Web3 melalui reverse proxy dari dua client yang berbeda, yaitu `Sargon` dan `Iberia`:

- `X-Real-IP Sargon`:

  ![image](assets/soal-11/01.png)

- `X-Real-IP Iberia`:

  ![image](assets/soal-11/02.png)

Berdasarkan pengujian akses Web3 yang dilakukan dari dua klien berbeda, yaitu `Sargon` (`10.166.200.137`) dan `Iberia` (`10.166.200.116`), pengamatan melalui termshark membuktikan bahwa header `X-Real-IP` berhasil diteruskan oleh reverse proxy Kazdel kepada server Web3. Ketika klien `Sargon` melakukan request, nilai `X-Real-IP` yang tercatat dan diterima oleh server Web3 adalah `10.166.200.137`, sedangkan ketika klien Iberia mengaksesnya, nilai `X-Real-IP` yang terekam adalah `10.166.200.116`. Jika dibandingkan dengan source IP pada paket jaringan yang diterima secara langsung oleh Web3, nilai keduanya jelas berbeda karena source IP pada lapisan paket TCP/IP menunjukkan alamat IP dari reverse proxy Kazdel (`10.166.200.11`), bukan alamat IP klien asli. Perbedaan ini terjadi karena komunikasi HTTP akhir dilakukan secara langsung antara reverse proxy dan server Web3, sehingga server Web3 memerlukan header tambahan seperti `X-Real-IP` yang dikonfigurasikan melalui direktif `proxy_set_header` di Nginx untuk melacak dan mengetahui alamat IP asli dari klien yang melakukan request.

#### Soal 12

> Buatlah kesimpulan mengenai arsitektur yang telah dibuat. Jelaskan hubungan antara DNS server, reverse proxy, Web1, Web2, aplikasi Flask, dan Web3. Jelaskan juga bagaimana request dari client dapat mencapai backend yang berbeda menggunakan satu reverse proxy.
>
> *Write a conclusion about the architecture you have implemented. Explain the relationship between the DNS server, reverse proxy, Web1, Web2, the Flask application, and Web3. Also explain how client requests can reach different backends through a single reverse proxy.*

**Answer:**

**Kesimpulan Arsitektur**

Kazdel dengan alamat IP 10.166.200.11 berfungsi sebagai reverse proxy yang bertindak sebagai gerbang utama untuk menangani seluruh permintaan dari klien, di mana layanan DNS mengonfigurasi domain agar langsung merujuk ke IP reverse proxy tersebut alih-alih langsung menuju ke belakang (backend). Berdasarkan jalur (path) atau domain yang diminta, reverse proxy secara dinamis mendistribusikan lalu lintas ke tujuan yang tepat, mencakup Web1, Web2, program Flask, ataupun Web3. Selain itu, penyertaan header `Host` serta `X-Real-IP` diterapkan agar identitas domain asal dan alamat IP asli klien tetap terpelihara dan dapat dibaca oleh sistem backend.

**Hubungan antara DNS Server, Reverse Proxy, Web1, Aplikasi Flask, dan Web3**

- Server DNS (Chernobog): Berfungsi memetakan nama domain `www.netics.my.id` serta `app.netics.my.id` menuju alamat IP reverse proxy Kazdel, sehingga klien terisolasi dari akses langsung ke backend.
- Reverse Proxy (Kazdel): Berperan sebagai pusat penerima permintaan klien yang mengevaluasi domain atau path URL guna meneruskan paket data disertai atribut header `Host` dan `X-Real-IP`.
- Web1 (`10.166.200.20:8080`): Merupakan server nginx yang bertugas menyajikan halaman web berisi teks identifikasi "Ini WEB-1".
- Web2 (`10.166.200.21:8080`): Merupakan server nginx terpisah yang menyajikan konten halaman dengan teks "Ini WEB-2".
- Aplikasi Flask (`10.166.200.21:5000`): Layanan aplikasi berbasis Python yang beroperasi pada mesin yang sama dengan Web2 namun menggunakan porta berbeda dari nginx.
- Web3 (`10.166.200.22:8080`): Server nginx tambahan yang dioperasikan untuk menyediakan halaman khusus yang membedakannya dari Web1 dan Web2 yang menyajikan konteks halaman teks "Ini WEB-3".

**Proses Request dari Client dapat mencapai Backend yang Berbeda menggunakan Satu Reverser Proxy**

Perutean Berbasis Jalur (_Path-based routing_): Menggunakan direktif `location` dan `proxy_pass` di bawah domain `www.netics.my.id`, _reverse proxy_ memilah permintaan menuju destinasi yang spesifik:
- /web1 diarahkan ke Web1 melalui port 8080.
- /web2 diarahkan ke Web2 melalui port 8080.
- /app diarahkan ke aplikasi Flask melalui port 5000.
- /web3 diarahkan ke Web3 melalui port 8080.

Virtual Host Berbasis Nama (_Name-based virtual host_): Nginx memanfaatkan nilai pada header `Host` guna mengaktifkan blok konfigurasi yang bersesuaian, sehingga domain `app.netics.my.id` mampu diteruskan langsung menuju Web3.

Mekanisme Alur Permintaan: Klien terlebih dahulu meminta resolusi alamat IP domain kepada server DNS. Sesudah memperoleh IP Kazdel, klien melayangkan permintaan ke reverse proxy, yang kemudian meneruskannya ke backend terkait sebelum akhirnya memantulkan kembali balasan data ke klien.

Validasi Melalui Termshark: Analisis paket data memperlihatkan bahwa alamat IP sumber yang terdeteksi di Web3 adalah `10.166.200.11` (IP _reverse proxy_ Kazdel), sementara identitas IP asli milik klien tetap berhasil dipertahankan dan disalurkan lewat header `X-Real-IP`.

AJK
