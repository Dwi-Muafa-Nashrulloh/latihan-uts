# feat: fondasi persetujuan KRS (skema, kontrak API, batas SKS)

## Ringkasan

PR ini menambahkan rancangan kebutuhan dan pemodelan persetujuan KRS (Bagian A dan B di `jawaban.md`) sekaligus fondasi teknis awal untuk fitur tersebut. Fondasi yang ditambahkan mencakup skema tabel `krs` dan `krs_items` di `db/skema.sql`, kontrak API endpoint keputusan dosen wali di `docs/api-keputusan-krs.md`, serta fungsi `batasSks(ips)` beserta unit test-nya di `src/batas-sks.js` dan `tests/batas-sks.test.js`. Semuanya dibuat sebagai dasar yang konsisten antara aturan akademik dari wawancara pemangku kepentingan dengan implementasi backend berikutnya. Dengan fondasi ini, aturan batas SKS, pencatatan keputusan untuk akreditasi, dan kontrak keputusan dosen wali sudah siap diverifikasi sebelum tahap implementasi server dan antarmuka dimulai.

## Story Terkait

- **US-01:** didukung melalui fungsi `batasSks(ips)` untuk menghitung batas maksimal SKS dan field `peringatan` pada respons API keputusan KRS.
- **US-03:** didukung melalui kolom `decided_by` dan `decided_at` beserta constraint konsistensi status pada `db/skema.sql` dan kontrak API di `docs/api-keputusan-krs.md`.
- **US-02:** fungsi `batasSks(ips)` nantinya bisa dipakai ulang untuk menampilkan jatah SKS ke mahasiswa sebelum mengajukan KRS, namun tampilan UI-nya belum dibuat pada PR ini.

## Cara Menguji

1. **Unit test fungsi `batasSks`:**
   - Jalankan `npm install` (jika dependensi belum terpasang), lalu jalankan `npm test`.
   - Hasil yang diharapkan: 1 file test (`tests/batas-sks.test.js`) dengan **14 test lulus** (mencakup kriteria A4-1 sampai A4-4, kasus batas tambahan `2.99`, `0`, `4`, serta masukan tidak valid `RangeError` dan `TypeError` beserta pesan galatnya).
2. **Skema basis data (`db/skema.sql`):**
   - Jalankan isi `db/skema.sql` di PostgreSQL setelah tabel eksisting `students(nim, ips_terakhir)`, `lecturers(nip)`, dan `courses(kode, nama, sks)` tersedia, lalu uji insert/update status `menunggu`, `disetujui`, dan `ditolak`.
   - Catatan jujur: sampai PR ini dibuat, constraint `CHECK`, `UNIQUE`, `FOREIGN KEY`, dan contoh query `SUM` baru diuji lewat simulasi `sqlite3` di memori (dengan penyesuaian sintaks identity di memori) dan belum diuji langsung di server PostgreSQL asli.
3. **Kontrak API (`docs/api-keputusan-krs.md`):**
   - Tinjau kesesuaian metode, path, header, body, respons sukses `200`, 7 skenario respons gagal, dan pemetaan kolom `krs` secara langsung di `docs/api-keputusan-krs.md`. Implementasi server/endpoint-nya belum dibuat pada PR ini.

## Catatan

- Sistem hanya menandai pelanggaran (kelebihan SKS atau prasyarat belum lulus) sebagai peringatan visual dan tidak menolak KRS secara otomatis; keputusan akhir tetap di tangan dosen wali.
- Setiap mahasiswa hanya memiliki satu baris KRS per semester (`UNIQUE (student_nim, semester)`). Jika KRS ditolak lalu direvisi dan diajukan ulang, baris KRS yang sama dipakai kembali dengan status `menunggu` serta kolom keputusan dikosongkan.
- Pada `batasSks(ips)`, nilai `null` menandakan mahasiswa baru yang belum punya IPS (batas 20 SKS), sedangkan `undefined` dianggap masukan tidak valid dan melempar `TypeError` (begitu pula `NaN`, string, objek, dan array).
