# Kontrak API: Keputusan KRS oleh Dosen Wali

Kontrak endpoint ini dipakai dosen wali untuk menyetujui atau menolak pengajuan KRS mahasiswa bimbingannya (sesuai alur utama dan alur alternatif 4a pada skenario B2).

## Metode dan Path

- **Metode:** `POST`
- **Path:** `/api/krs/{krsId}/keputusan`

Dipilih `POST` karena endpoint ini menjalankan aksi proses bisnis pengambilan keputusan KRS (mengubah status, mengisi catatan audit keputusan, dan memicu notifikasi ke mahasiswa), bukan sekadar pembaruan kolom data biasa.

## Header Permintaan

- `Authorization: Bearer <token>` (wajib)
- `Content-Type: application/json` (wajib)

Identitas dosen (`nip`) diambil langsung dari token autentikasi di sisi server, bukan dari body permintaan, supaya tidak bisa dipalsukan oleh pengguna lain. Nilai NIP dari token inilah yang dicek terhadap relasi dosen wali resmi mahasiswa (selaras dengan kebutuhan keamanan A5) lalu disimpan ke kolom `decided_by`.

## Body Permintaan

| Field | Tipe | Wajib | Keterangan |
| --- | --- | --- | --- |
| `keputusan` | string | Ya | Nilai yang diterima: `"disetujui"` atau `"ditolak"`. |
| `alasan` | string | Ya jika ditolak | Alasan penolakan dari dosen wali; wajib diisi (tidak boleh kosong atau hanya spasi) saat `keputusan` adalah `"ditolak"`, dan diabaikan bila `"disetujui"`. |

### Contoh Body: Menyetujui KRS

```json
{
  "keputusan": "disetujui"
}
```

### Contoh Body: Menolak KRS

```json
{
  "keputusan": "ditolak",
  "alasan": "Total SKS 21 melebihi batas IPS 2,49 (maksimal 18 SKS) dan prasyarat Struktur Data belum lulus."
}
```

## Respons Sukses (`200 OK`)

### Contoh Respons Sukses: Disetujui

```json
{
  "id": 42,
  "student_nim": "24010015",
  "semester": "2026/2027-Ganjil",
  "status": "disetujui",
  "total_sks": 21,
  "batas_sks": 21,
  "peringatan": [],
  "decided_by": "198503122015042001",
  "decided_at": "2026-08-18T09:15:30+07:00",
  "rejection_reason": null
}
```

### Contoh Respons Sukses: Ditolak

```json
{
  "id": 43,
  "student_nim": "24010022",
  "semester": "2026/2027-Ganjil",
  "status": "ditolak",
  "total_sks": 21,
  "batas_sks": 18,
  "peringatan": [
    "Total SKS (21) melebihi batas SKS mahasiswa (18).",
    "Prasyarat mata kuliah Pemrograman Web (IF201 - Struktur Data) belum lulus."
  ],
  "decided_by": "198503122015042001",
  "decided_at": "2026-08-18T09:20:12+07:00",
  "rejection_reason": "Total SKS 21 melebihi batas IPS 2,49 (maksimal 18 SKS) dan prasyarat Struktur Data belum lulus."
}
```

Catatan: field `peringatan` hanya bersifat informatif dan tidak memblokir dosen wali untuk menyetujui KRS apabila dosen memutuskan tetap meloloskan pengajuan tersebut (sesuai asumsi Bagian A).

## Respons Gagal

Semua respons gagal memakai format:

```json
{
  "error": {
    "kode": "...",
    "pesan": "..."
  }
}
```

### 1. `400 Bad Request` — Body bukan JSON valid atau nilai keputusan tidak dikenal

Terjadi ketika body permintaan gagal di-parse sebagai JSON, field `keputusan` tidak dikirim, atau nilai `keputusan` bukan `"disetujui"` maupun `"ditolak"`.

```json
{
  "error": {
    "kode": "PERMINTAAN_TIDAK_VALID",
    "pesan": "Body permintaan harus berupa JSON valid dengan nilai keputusan 'disetujui' atau 'ditolak'."
  }
}
```

### 2. `401 Unauthorized` — Token tidak ada atau kedaluwarsa

Terjadi ketika header `Authorization` tidak disertakan, format token salah, atau token sesi sudah kedaluwarsa.

```json
{
  "error": {
    "kode": "TIDAK_TERAUTENTIKASI",
    "pesan": "Token autentikasi tidak ditemukan atau sudah kedaluwarsa. Silakan login ulang."
  }
}
```

### 3. `403 Forbidden` — Akun bukan dosen wali resmi mahasiswa tersebut

Terjadi ketika pengguna yang login bukan dosen wali resmi dari mahasiswa pemilik KRS yang dimaksud, termasuk bila endpoint diakses oleh akun mahasiswa atau dosen wali lain.

```json
{
  "error": {
    "kode": "AKSES_DITOLAK",
    "pesan": "Anda bukan dosen wali resmi dari mahasiswa pemilik KRS ini."
  }
}
```

### 4. `404 Not Found` — KRS tidak ditemukan

Terjadi ketika tidak ada data KRS dengan `krsId` yang diminta di basis data.

```json
{
  "error": {
    "kode": "KRS_TIDAK_DITEMUKAN",
    "pesan": "Data KRS dengan ID tersebut tidak ditemukan."
  }
}
```

### 5. `409 Conflict` — KRS sudah diputuskan sebelumnya

Terjadi ketika status KRS saat ini bukan `"menunggu"` (misalnya sudah `"disetujui"` atau sudah `"ditolak"` dan belum diajukan ulang oleh mahasiswa).

```json
{
  "error": {
    "kode": "KRS_SUDAH_DIPUTUSKAN",
    "pesan": "KRS ini tidak lagi berstatus menunggu persetujuan sehingga tidak dapat diputuskan ulang."
  }
}
```

### 6. `409 Conflict` — Masa KRS sudah ditutup

Terjadi ketika dosen wali mencoba memutuskan KRS di luar jadwal masa KRS semester berjalan yang sudah berakhir.

```json
{
  "error": {
    "kode": "MASA_KRS_DITUTUP",
    "pesan": "Masa persetujuan KRS untuk semester ini sudah ditutup."
  }
}
```

### 7. `422 Unprocessable Entity` — Keputusan ditolak tetapi alasan kosong

Terjadi ketika `keputusan` bernilai `"ditolak"` namun field `alasan` tidak diisi, bernilai `null`, atau hanya berisi spasi.

```json
{
  "error": {
    "kode": "ALASAN_PENOLAKAN_WAJIB",
    "pesan": "Alasan penolakan wajib diisi ketika keputusan bernilai ditolak."
  }
}
```

## Keterkaitan Hasil Keputusan dengan Tabel `krs`

Tabel berikut merangkum perubahan kolom pada tabel `krs` setelah respons `200 OK` (selaras dengan constraint `chk_krs_status_konsisten` di `db/skema.sql`):

| Keputusan | Nilai `status` | `decided_at` | `decided_by` | `rejection_reason` |
| --- | --- | --- | --- | --- |
| Disetujui | `'disetujui'` | Terisi (waktu server saat keputusan) | Terisi (NIP dosen dari token) | `NULL` |
| Ditolak | `'ditolak'` | Terisi (waktu server saat keputusan) | Terisi (NIP dosen dari token) | Terisi (teks alasan, tidak kosong setelah trim) |
