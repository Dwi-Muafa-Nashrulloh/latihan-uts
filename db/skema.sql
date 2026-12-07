-- Skema tabel krs dan krs_items (C1), diturunkan dari model domain B5 (SQL standar PostgreSQL).
-- Asumsi: tabel students(nim, ips_terakhir), lecturers(nip), dan courses(kode, nama, sks)
-- sudah ada di siakad dengan PK masing-masing nim, nip, dan kode bertipe VARCHAR.
-- Tabel prasyarat dan tabel nilai/transkrip juga dianggap sudah ada di siakad (di luar cakupan C1).

CREATE TABLE krs (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  student_nim VARCHAR(20) NOT NULL REFERENCES students(nim),
  semester VARCHAR(20) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'menunggu'
    CHECK (status IN ('menunggu', 'disetujui', 'ditolak')),
  submitted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  decided_at TIMESTAMPTZ NULL,
  decided_by VARCHAR(30) NULL REFERENCES lecturers(nip),
  rejection_reason TEXT NULL,

  -- Satu mahasiswa hanya punya satu KRS per semester (revisi pakai baris yang sama)
  CONSTRAINT uq_krs_student_semester UNIQUE (student_nim, semester),

  -- Konsistensi kolom keputusan sesuai aturan status di B5
  CONSTRAINT chk_krs_status_konsisten CHECK (
    (
      status = 'menunggu'
      AND decided_at IS NULL
      AND decided_by IS NULL
      AND rejection_reason IS NULL
    )
    OR (
      status = 'disetujui'
      AND decided_at IS NOT NULL
      AND decided_by IS NOT NULL
      AND rejection_reason IS NULL
    )
    OR (
      status = 'ditolak'
      AND decided_at IS NOT NULL
      AND decided_by IS NOT NULL
      AND rejection_reason IS NOT NULL
      AND LENGTH(TRIM(rejection_reason)) > 0
    )
  )
);

CREATE TABLE krs_items (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  krs_id INTEGER NOT NULL REFERENCES krs(id) ON DELETE CASCADE,
  course_code VARCHAR(20) NOT NULL REFERENCES courses(kode),

  -- Satu mata kuliah tidak boleh dobel dalam satu KRS yang sama
  CONSTRAINT uq_krs_items_krs_course UNIQUE (krs_id, course_code)
);

-- total_sks tidak disimpan di tabel krs karena atribut turunan dari jumlah SKS mata kuliah di krs_items.
-- Contoh query hitung total SKS untuk satu KRS:
-- SELECT k.id, COALESCE(SUM(c.sks), 0) AS total_sks
-- FROM krs k
-- LEFT JOIN krs_items ki ON ki.krs_id = k.id
-- LEFT JOIN courses c ON c.kode = ki.course_code
-- WHERE k.id = 1
-- GROUP BY k.id;

-- Dua aturan bisnis yang sengaja tidak dijaga di SQL (tanpa trigger):
-- 1. Setiap KRS yang diajukan minimal punya satu item di krs_items -> dijaga di lapisan aplikasi saat pengajuan.
-- 2. Pengecekan batas SKS bergantung pada IPS mahasiswa (students.ips_terakhir) -> dihitung di aplikasi lewat fungsi batasSks(),
--    dan sistem hanya menandai pelanggaran tanpa menolak KRS secara otomatis.
