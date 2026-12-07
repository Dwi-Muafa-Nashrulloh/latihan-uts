// Konstanta batas IPS dan jatah SKS sesuai aturan kaprodi
const IPS_MIN = 0;
const IPS_MAX = 4;
const BATAS_IPS_TINGGI = 3;
const BATAS_IPS_SEDANG = 2.5;

const SKS_TINGGI = 24;
const SKS_SEDANG = 21;
const SKS_RENDAH = 18;
const SKS_MABA = 20;

// Menghitung batas maksimal SKS mahasiswa berdasarkan IPS terakhir (null untuk mahasiswa baru)
export function batasSks(ips) {
  if (ips === null) {
    return SKS_MABA;
  }

  if (typeof ips !== "number" || Number.isNaN(ips)) {
    throw new TypeError("IPS harus berupa angka atau null.");
  }

  if (ips < IPS_MIN || ips > IPS_MAX) {
    throw new RangeError("IPS harus di antara 0 dan 4.");
  }

  if (ips >= BATAS_IPS_TINGGI) {
    return SKS_TINGGI;
  }

  if (ips >= BATAS_IPS_SEDANG) {
    return SKS_SEDANG;
  }

  return SKS_RENDAH;
}
