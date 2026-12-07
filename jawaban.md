# Bagian A

## A1

| Pemangku Kepentingan | Masalah atau Kepentingan | Sumber |
| --- | --- | --- |
| Dosen wali (Bu R) | Harus memeriksa KRS sekitar 20 mahasiswa bimbingan secara manual lewat transkrip tiap awal semester untuk mengecek kelebihan SKS dan prasyarat mata kuliah yang belum lulus. Menginginkan sistem langsung menandai dua masalah itu sebelum KRS disetujui. | Wawancara langsung dengan dosen wali (Bu R). |
| Mahasiswa (M) | KRS pernah ditolak tanpa alasan dan baru ketahuan setelah masa KRS tutup sehingga tidak sempat diperbaiki. Ingin tahu jatah SKS sebelum mengajukan KRS serta mendapat alasan penolakan saat masih bisa revisi. | Wawancara langsung dengan mahasiswa (M). |
| Kaprodi (Pak K) | Memastikan aturan batas SKS berdasarkan IPS (termasuk jatah 20 SKS untuk mahasiswa baru) berjalan sesuai ketentuan, serta memastikan persetujuan KRS mencatat nama dosen penyetuju dan waktunya untuk keperluan akreditasi. | Wawancara langsung dengan kaprodi (Pak K). |
| Tim penjaminan mutu / asesor akreditasi | Membutuhkan bukti catatan persetujuan KRS (siapa dosen yang menyetujui dan kapan disetujui) sebagai bahan pemeriksaan proses akademik saat akreditasi. | Tersirat dari kutipan kaprodi (Pak K) yang menyebut catatan dosen penyetuju dan waktu persetujuan sering ditanyakan saat akreditasi. |

## A2

1. **Ditujukan ke:** Kaprodi (Pak K)
   - **Pertanyaan:** "Bagaimana alur dan ketentuan waktu revisi KRS di prodi saat ini ketika pengajuan mahasiswa ditolak oleh dosen wali, khususnya jika penolakan terjadi mendekati jadwal tutup masa KRS?"
   - **Informasi yang ingin digali:** Kebijakan batas waktu pemeriksaan oleh dosen wali, aturan masa revisi bagi mahasiswa setelah KRS ditolak, serta prosedur penanganan jika penolakan baru diterima menjelang penutupan masa KRS.

2. **Ditujukan ke:** Dosen wali (Bu R)
   - **Pertanyaan:** "Saat memeriksa prasyarat mata kuliah dari transkrip, standar nilai seperti apa yang dianggap lulus dan pengecualian apa saja yang biasanya terjadi di lapangan?"
   - **Informasi yang ingin digali:** Batas nilai minimal agar suatu mata kuliah prasyarat dianggap lulus, serta kemungkinan adanya kasus khusus (misalnya mata kuliah diambil ulang atau prasyarat yang boleh diambil bersamaan) yang perlu diketahui sebelum dibuat aturannya di sistem.

## A3

- **US-01 (Dosen Wali)**
  - **User Story:** Sebagai dosen wali, saya ingin sistem menandai pengajuan KRS mahasiswa yang total SKS-nya melebihi batas ketentuan, agar saya bisa langsung melihat pelanggaran batas SKS tanpa harus menghitung manual dari transkrip sebelum menyetujui KRS.
  - **Prioritas MoSCoW:** Must Have — Menandai kelebihan SKS adalah kebutuhan utama untuk menjalankan aturan akademik prodi sekaligus mengurangi kesalahan yang paling sering ditemui saat perwalian.

- **US-02 (Mahasiswa)**
  - **User Story:** Sebagai mahasiswa, saya ingin melihat batas maksimal SKS yang boleh saya ambil sebelum mengajukan KRS, agar saya bisa menyusun rencana studi sesuai jatah SKS sejak awal tanpa berisiko ditolak karena kelebihan SKS.
  - **Prioritas MoSCoW:** Should Have — Informasi batas SKS sebelum pengajuan sangat membantu mencegah revisi berulang, meskipun aturan batas SKS tetap bisa dijaga melalui penandaan di sisi dosen wali.

- **US-03 (Kaprodi)**
  - **User Story:** Sebagai kaprodi, saya ingin setiap persetujuan KRS otomatis mencatat siapa dosen wali yang menyetujui beserta tanggal dan waktunya, agar bukti persetujuan KRS mudah ditunjukkan saat ditanyakan dalam proses akreditasi.
  - **Prioritas MoSCoW:** Must Have — Catatan dosen penyetuju dan waktu persetujuan merupakan data wajib yang rutin diminta untuk keperluan akreditasi prodi.

## A4

Kriteria penerimaan untuk **US-01** (sistem menandai KRS yang melebihi batas SKS):

1. **Kasus batas IPS tepat 3,00 (batas 24 SKS)**
   - **Diberikan** seorang mahasiswa aktif memiliki IPS semester lalu tepat 3,00 dan mengajukan KRS dengan total 24 SKS,
   - **Ketika** dosen wali membuka halaman pemeriksaan KRS mahasiswa tersebut,
   - **Maka** sistem menetapkan batas SKS mahasiswa sebesar 24 SKS dan tidak menampilkan tanda peringatan kelebihan SKS pada pengajuan itu.

2. **Kasus batas IPS tepat 2,50 (batas 21 SKS)**
   - **Diberikan** seorang mahasiswa aktif memiliki IPS semester lalu tepat 2,50 dan mengajukan KRS dengan total 21 SKS,
   - **Ketika** dosen wali membuka halaman pemeriksaan KRS mahasiswa tersebut,
   - **Maka** sistem menetapkan batas SKS mahasiswa sebesar 21 SKS dan tidak menampilkan tanda peringatan kelebihan SKS pada pengajuan itu.

3. **Kasus mahasiswa baru tanpa IPS (batas 20 SKS)**
   - **Diberikan** seorang mahasiswa baru yang belum memiliki IPS mengajukan KRS dengan total 21 SKS,
   - **Ketika** dosen wali membuka halaman pemeriksaan KRS mahasiswa tersebut,
   - **Maka** sistem menetapkan batas SKS mahasiswa sebesar 20 SKS dan menampilkan tanda peringatan bahwa total SKS melebihi batas sebesar 1 SKS sebelum dosen wali menyetujui KRS.

4. **Kasus IPS di bawah 2,50 (batas 18 SKS)**
   - **Diberikan** seorang mahasiswa aktif memiliki IPS semester lalu 2,49 (di bawah 2,50) dan mengajukan KRS dengan total 20 SKS,
   - **Ketika** dosen wali membuka halaman pemeriksaan KRS mahasiswa tersebut,
   - **Maka** sistem menetapkan batas SKS mahasiswa sebesar 18 SKS dan menampilkan tanda peringatan bahwa total SKS melebihi batas sebesar 2 SKS sebelum dosen wali menyetujui KRS.

*Asumsi:* IPS yang dipakai sebagai acuan adalah IPS semester reguler terakhir yang nilainya sudah final, dan penandaan dari sistem berupa peringatan visual bagi dosen wali sebelum tombol persetujuan diklik (bukan menolak KRS secara otomatis tanpa keputusan dosen).

## A5

1. **Kinerja (Performance)**
   - Saat dosen wali membuka halaman daftar pemeriksaan KRS yang memuat hingga 20 mahasiswa bimbingan lengkap dengan penandaan batas SKS dan prasyaratnya, halaman harus selesai dimuat dalam waktu maksimal **3 detik** pada persentil ke-95 (p95). Pengukuran dilakukan dengan uji beban (*load test*) yang mensimulasikan **200 pengguna aktif secara bersamaan** pada kondisi puncak awal masa KRS.

2. **Keamanan (Security)**
   - Sistem harus menolak **100%** percobaan memutuskan KRS (menyetujui atau menolak) dari akun yang bukan dosen wali resmi mahasiswa yang bersangkutan. Pengukuran dilakukan melalui pengujian otorisasi minimal **20 skenario akses tidak sah** (mencakup akun mahasiswa lain maupun dosen wali lain) sebelum sistem dipakai.

*Asumsi:* Beban 200 pengguna bersamaan mengacu pada perkiraan trafik puncak masa KRS di tingkat fakultas atau prodi skala menengah.

# Bagian B

## B1

```plantuml
@startuml
left to right direction

actor "Mahasiswa" as Mhs
actor "Dosen wali" as DW
actor "Kaprodi" as Kap

rectangle "Siakad - Persetujuan KRS" {
  usecase "Melihat batas SKS" as UC1
  usecase "Mengajukan KRS" as UC2
  usecase "Merevisi KRS" as UC3
  usecase "Memutuskan KRS" as UC4
  usecase "Memeriksa batas SKS\ndan prasyarat" as UC5
  usecase "Mencatat keputusan" as UC6
  usecase "Menulis alasan penolakan" as UC7
  usecase "Melihat riwayat persetujuan" as UC8

  UC4 ..> UC5 : <<include>>
  UC4 ..> UC6 : <<include>>
  UC7 ..> UC4 : <<extend>>\n[dosen wali menolak]
}

Mhs -- UC1
Mhs -- UC2
Mhs -- UC3
UC4 -- DW
UC8 -- Kap
@enduml
```

Penjelasan relasi `<<include>>` dan `<<extend>>`:

- **Memutuskan KRS `<<include>>` Memeriksa batas SKS dan prasyarat:** Menggunakan `<<include>>` karena setiap kali dosen wali membuka pengajuan untuk memutuskan KRS, sistem selalu menjalankan pemeriksaan batas SKS dan kelulusan prasyarat terlebih dahulu agar pelanggaran tertandai sebelum keputusan diambil.
- **Memutuskan KRS `<<include>>` Mencatat keputusan:** Menggunakan `<<include>>` karena setiap keputusan yang diambil dosen wali (baik disetujui maupun ditolak) selalu wajib dicatat oleh sistem beserta identitas dosen dan waktunya.
- **Menulis alasan penolakan `<<extend>>` Memutuskan KRS:** Menggunakan `<<extend>>` karena penulisan alasan bersifat bersyarat dan hanya dijalankan ketika dosen wali memilih menolak pengajuan KRS, bukan saat KRS disetujui.

## B2

**Nama Use Case:** Memutuskan KRS

- **Aktor utama:** Dosen wali
- **Prasyarat:**
  - Dosen wali sudah masuk (*login*) ke siakad menggunakan akun dosen wali yang sah.
  - Masa pengajuan dan persetujuan KRS semester berjalan sedang dibuka.
  - Terdapat pengajuan KRS dari mahasiswa bimbingan resmi dosen wali tersebut yang berstatus menunggu persetujuan.
  - Data IPS semester reguler terakhir (atau status mahasiswa baru tanpa IPS) serta riwayat kelulusan mata kuliah prasyarat mahasiswa tersedia di sistem.
- **Pemicu:** Dosen wali membuka menu pemeriksaan KRS untuk meninjau dan memutuskan pengajuan KRS mahasiswa bimbingannya.

**Alur utama:**
1. Dosen wali membuka halaman daftar pengajuan KRS mahasiswa bimbingannya.
2. Dosen wali memilih salah satu pengajuan KRS mahasiswa yang berstatus menunggu persetujuan.
3. Sistem menjalankan pemeriksaan batas SKS dan kelulusan prasyarat secara otomatis, lalu menampilkan rincian mata kuliah yang diajukan beserta hasil pemeriksaan tersebut (pada alur normal tidak ditemukan pelanggaran).
4. Dosen wali memeriksa rincian KRS tersebut, lalu menekan tombol **Setujui** dan mengonfirmasi keputusannya.
5. Sistem mengubah status KRS menjadi **Disetujui**, mencatat identitas dosen wali yang menyetujui beserta tanggal dan waktu persetujuan, lalu menampilkan konfirmasi berhasil ke dosen wali.
6. Sistem mengirimkan pemberitahuan status persetujuan KRS kepada mahasiswa yang bersangkutan.

**Alur alternatif:**
- **3a. Sistem menandai kelebihan SKS dan/atau prasyarat belum lulus** *(mengacu ke langkah 3)*
  - 3a.1. Sistem tetap menampilkan rincian KRS disertai tanda peringatan visual yang jelas pada total SKS yang melebihi batas (termasuk selisih kelebihannya) dan/atau pada mata kuliah yang prasyaratnya belum lulus.
  - 3a.2. Sistem tidak menolak KRS secara otomatis; alur kembali ke langkah 4 agar dosen wali tetap bisa mempertimbangkan tanda peringatan tersebut sebelum memutuskan untuk menyetujui atau menolak KRS.
- **4a. Dosen wali menolak pengajuan KRS dan mengisi alasan penolakan** *(mengacu ke langkah 4)*
  - 4a.1. Dosen wali menekan tombol **Tolak** pada halaman rincian KRS mahasiswa tersebut.
  - 4a.2. Sistem menampilkan kolom wajib untuk menuliskan alasan penolakan.
  - 4a.3. Dosen wali mengisi alasan penolakan (misalnya total SKS melebihi batas atau ada mata kuliah prasyarat yang belum lulus), lalu menekan tombol konfirmasi penolakan.
  - 4a.4. Sistem mengubah status KRS menjadi **Ditolak**, menyimpan alasan penolakan beserta identitas dosen dan waktu keputusan, lalu mengirimkan pemberitahuan berisi alasan penolakan kepada mahasiswa agar mahasiswa masih dapat merevisi KRS selama masa KRS dibuka. Use case selesai.
- **4a.3a. Dosen wali mencoba mengonfirmasi penolakan tanpa mengisi alasan** *(mengacu ke langkah 4a.3)*
  - 4a.3a.1. Sistem menolak menyimpan keputusan penolakan dan menampilkan pesan bahwa alasan penolakan wajib diisi.
  - 4a.3a.2. Alur kembali ke langkah 4a.3 hingga dosen wali mengisi alasan penolakan atau membatalkan penolakan.

**Pascakondisi:**
- **Pascakondisi sukses (disetujui):** Status KRS mahasiswa berubah menjadi **Disetujui**, identitas dosen penyetuju serta tanggal dan waktu persetujuan tersimpan permanen di sistem, dan mahasiswa menerima pemberitahuan persetujuan.
- **Pascakondisi ditolak:** Status KRS mahasiswa berubah menjadi **Ditolak**, alasan penolakan beserta identitas dosen dan waktu keputusan tersimpan di sistem, mahasiswa menerima pemberitahuan berisi alasan penolakan, dan mahasiswa masih dapat merevisi serta mengajukan ulang KRS selama masa KRS masih dibuka.

## B3

1. **Kalimat asli:** "Sistem harus cepat menampilkan KRS dan mudah dipakai dosen wali."
   - **Kenapa buruk:** Kalimat ini menggabungkan dua kebutuhan yang berbeda dalam satu pernyataan (tidak atomik) serta memakai istilah yang subjektif dan tidak terukur seperti "cepat" dan "mudah dipakai". Selain itu, tidak ada batas angka maupun kondisi pengujian sehingga tidak bisa diverifikasi secara objektif.
   - **Perbaikan:**
     - **F-01.1:** **Ketika** dosen wali membuka halaman daftar pengajuan KRS yang memuat hingga 20 mahasiswa bimbingan, **sistem harus** menampilkan seluruh daftar pengajuan beserta penandaan kelebihan SKS dan prasyarat belum lulus dalam waktu maksimal **3 detik** (p95) pada kondisi beban puncak **200 pengguna bersamaan** *(asumsi, selaras dengan A5)*.
     - **F-01.2:** **Ketika** dosen wali membuka halaman rincian KRS mahasiswa, **sistem harus** menampilkan batas SKS mahasiswa, total SKS yang diajukan, tanda prasyarat belum lulus, serta tombol Setujui dan Tolak dalam satu halaman yang sama.
     - **F-01.3:** **Sistem harus** memungkinkan dosen wali menyetujui satu pengajuan KRS dari halaman daftar pengajuan dalam maksimal **3 kali klik** *(asumsi)*.

2. **Kalimat asli:** "Sebaiknya sistem memberi tahu mahasiswa kalau KRS ditolak, dll."
   - **Kenapa buruk:** Kata "sebaiknya" membuat kebutuhan ini terdengar opsional dan tidak mengikat, sedangkan kata "dll." bersifat terbuka dan ambigu sehingga kejadian apa saja yang harus memicu notifikasi menjadi tidak jelas. Kalimat ini juga belum menjelaskan isi pemberitahuan, kanal pengiriman, dan batas waktu pengirimannya.
   - **Perbaikan:**
     - **F-02.1:** **Ketika** dosen wali menolak pengajuan KRS mahasiswa, **sistem harus** mengirimkan pemberitahuan melalui **notifikasi dalam aplikasi siakad dan email kampus** *(asumsi)* dalam waktu maksimal **5 menit** *(asumsi)* setelah keputusan dicatat, dengan memuat status penolakan, alasan penolakan dari dosen wali, dan waktu penutupan masa KRS.
     - **F-02.2:** **Ketika** dosen wali menyetujui pengajuan KRS mahasiswa, **sistem harus** mengirimkan pemberitahuan melalui **notifikasi dalam aplikasi siakad dan email kampus** *(asumsi)* dalam waktu maksimal **5 menit** *(asumsi)* setelah keputusan dicatat, dengan memuat status disetujui, nama dosen penyetuju, dan waktu persetujuan.
     - **F-02.3:** **Selama** masa KRS masih dibuka, **jika** status KRS mahasiswa adalah Ditolak, **sistem harus** tetap menyediakan akses bagi mahasiswa untuk merevisi daftar mata kuliah dan mengajukan ulang KRS.

*Asumsi yang digunakan pada B3:* batas waktu muat 3 detik (p95) pada 200 pengguna bersamaan mengikuti asumsi di A5; target kemudahan pakai ditetapkan maksimal 3 kali klik dari daftar pengajuan untuk menyetujui satu KRS; kanal pemberitahuan menggunakan notifikasi dalam aplikasi siakad dan email kampus dengan batas waktu pengiriman maksimal 5 menit.

## B4

```plantuml
@startuml
|Mahasiswa|
start
:Melihat batas SKS;
:Menyusun daftar mata kuliah;

repeat
  :Mengajukan KRS;

  |Sistem|
  :Menyimpan pengajuan KRS\n(status: Menunggu persetujuan);

  |Dosen wali|
  :Membuka pengajuan KRS mahasiswa;

  |Sistem|
  :Memeriksa batas SKS dan prasyarat;
  if (Ada kelebihan SKS atau\nprasyarat belum lulus?) then ([ya])
    :Menampilkan rincian KRS beserta\ntanda peringatan visual;
  else ([tidak])
    :Menampilkan rincian KRS\ntanpa tanda pelanggaran;
  endif

  |Dosen wali|
  :Memeriksa rincian KRS;
  if (Keputusan dosen wali?) then ([disetujui])
    |Sistem|
    :Mengubah status KRS menjadi Disetujui,\nmencatat dosen penyetuju dan waktu;
    :Mengirim notifikasi persetujuan\nke mahasiswa;

    |Mahasiswa|
    :Menerima notifikasi KRS disetujui;
    stop
  else ([ditolak])
    :Mengisi alasan penolakan (wajib);

    |Sistem|
    :Mengubah status KRS menjadi Ditolak,\nmenyimpan alasan, dosen, dan waktu;
    :Mengirim notifikasi penolakan\nberisi alasan ke mahasiswa;

    |Mahasiswa|
    :Membaca alasan penolakan;
    :Merevisi KRS;
  endif
repeat while (Masa KRS masih dibuka?) is ([ya]) not ([tidak])

:KRS tidak dapat direvisi\n(status akhir: Ditolak);
stop
@enduml
```

Loop revisi setelah KRS ditolak hanya berlaku selama masa KRS masih dibuka (sesuai skenario B2), sehingga apabila masa KRS sudah ditutup mahasiswa tidak bisa lagi mengajukan ulang. Tanda peringatan kelebihan SKS maupun prasyarat belum lulus yang ditampilkan sistem hanya bersifat informatif dan tidak otomatis menolak pengajuan KRS, karena keputusan akhir tetap di tangan dosen wali (sesuai asumsi Bagian A).

## B5

```plantuml
@startuml
hide methods
hide circle
skinparam classAttributeIconSize 0

class StatusKRS <<enumeration>> {
  Menunggu persetujuan
  Disetujui
  Ditolak
}

class Mahasiswa {
  nim : String
  nama : String
  ipsTerakhir : Decimal [0..1]
}

class Dosen {
  nip : String
  nama : String
}

class KRS {
  semester : String
  status : StatusKRS
  /totalSks : Integer
  waktuPengajuan : DateTime
  waktuKeputusan : DateTime [0..1]
  alasanPenolakan : String [0..1]
}

class ItemKRS

class MataKuliah {
  kode : String
  nama : String
  sks : Integer
}

Dosen "1\n(dosen wali)" -- "0..*" Mahasiswa : membimbing >
Mahasiswa "1" -- "0..*" KRS : mengajukan >
KRS "1" *-- "1..*" ItemKRS : memuat >
ItemKRS "0..*" --> "1" MataKuliah : mengambil >
Dosen "0..1\n(dosen pemutus)" -- "0..*" KRS : memutuskan >
MataKuliah "0..*\n(lanjutan)" --> "0..*\n(prasyarat)" MataKuliah : mensyaratkan
@enduml
```

| Kelas A | Kelas B | Multiplisitas | Alasan Singkat |
| --- | --- | --- | --- |
| Dosen (dosen wali) | Mahasiswa | `1` ke `0..*` | Setiap mahasiswa wajib punya tepat satu dosen wali, sedangkan satu dosen wali bisa membimbing nol atau banyak mahasiswa (misalnya sekitar 20 mahasiswa). |
| Mahasiswa | KRS | `1` ke `0..*` | Setiap KRS dimiliki oleh tepat satu mahasiswa, dan satu mahasiswa bisa memiliki nol atau banyak KRS sepanjang masa studi (dengan aturan satu KRS per semester). |
| KRS | ItemKRS | `1` ke `1..*` | Pengajuan KRS minimal memuat satu mata kuliah yang diambil, dan `ItemKRS` hanya ada sebagai bagian dari satu `KRS` induknya. |
| ItemKRS | MataKuliah | `0..*` ke `1` | Setiap `ItemKRS` menunjuk ke tepat satu `MataKuliah` yang diambil (tidak boleh duplikat dalam satu KRS yang sama), sementara satu mata kuliah bisa diambil di nol atau banyak `ItemKRS`. |
| Dosen (dosen pemutus) | KRS | `0..1` ke `0..*` | Sebelum diputuskan, KRS belum memiliki dosen pemutus (`0`), dan setelah disetujui maupun ditolak tercatat tepat satu dosen pemutus (`1`); satu dosen dapat memutuskan banyak KRS. |
| MataKuliah (lanjutan) | MataKuliah (prasyarat) | `0..*` ke `0..*` | Satu mata kuliah bisa tidak punya prasyarat (`0`) atau mensyaratkan banyak mata kuliah lain, dan satu mata kuliah juga bisa menjadi prasyarat bagi nol atau banyak mata kuliah lanjutan. |

Catatan model dan dasar skema C1:
- Atribut `ipsTerakhir` pada `Mahasiswa` boleh kosong (`null`) bagi mahasiswa baru yang belum punya IPS.
- Atribut turunan `/totalSks` pada `KRS` dihitung sebagai jumlah `MataKuliah.sks` dari semua `ItemKRS` yang terhubung ke KRS tersebut.
- **Aturan konsistensi status:**
  - `Menunggu persetujuan`: `waktuKeputusan`, dosen pemutus, dan `alasanPenolakan` kosong.
  - `Disetujui`: `waktuKeputusan` dan dosen pemutus wajib terisi, `alasanPenolakan` kosong.
  - `Ditolak`: `waktuKeputusan`, dosen pemutus, dan `alasanPenolakan` wajib terisi.

*Asumsi:*
- Pengecekan apakah mahasiswa sudah lulus suatu mata kuliah prasyarat dilakukan dari data nilai atau transkrip akademik yang sudah ada di siakad, di luar model domain ini.
- Setiap mahasiswa hanya memiliki satu KRS per semester. Pengajuan ulang setelah ditolak memakai objek KRS yang sama, status kembali ke `Menunggu persetujuan`, dan kolom keputusan (`waktuKeputusan`, dosen pemutus, dan `alasanPenolakan`) dikosongkan. Riwayat penolakan lama tidak disimpan karena di luar cakupan latihan.
