# KONSTITUSI PROYEK — <Nama Proyek>

> Aturan tertinggi yang berlaku untuk SEMUA pekerjaan di proyek ini (manusia maupun AI).
> Disetujui di **Fase 1**. Diubah hanya dengan keputusan sadar yang dicatat di `KEPUTUSAN.md`.
> Jika dokumen lain bertentangan dengan file ini, file ini yang menang — atau perbaiki dokumennya.
> Berlaku sejak: <YYYY-MM-DD> · Status: DRAFT / DISETUJUI

## 1. Prinsip Kerja (tidak bisa ditawar)

1. **Rencana dulu, kode kemudian.** Tidak ada perubahan kode tanpa rencana yang disetujui manusia — kecuali perintah eksplisit "langsung kerjakan".
2. **Satu tugas kecil, satu tujuan, satu sesi.** Jika tugas melebar > 2–3 file / > ~200 baris / > 1 sesi → pecah.
3. **Bukti segar sebelum klaim.** "Selesai / sudah dites / jalan" hanya boleh diucapkan setelah perintah verifikasi dijalankan ulang dan outputnya diperiksa (exit code + jumlah gagal). Ingatan dan output lama bukan bukti.
4. **Akar penyebab dulu, bukan tambalan gejala.** Bug diperbaiki setelah penyebabnya terbukti, bukan setelah mencoba-coba.
5. **Tes dulu untuk perilaku baru dan perbaikan bug.** Tulis tes (atau skrip reproduksi) yang GAGAL dulu, baru koding/perbaiki. Tes tidak boleh dilemahkan atau dihapus agar kode "lulus".
6. **Perubahan sekecil mungkin.** Jangan refactor, rename, atau format file lain; jangan menambah/mengganti dependensi tanpa izin.
7. **Jangan mengarang.** Nama API, versi library, atau perilaku alat yang belum yakin → tandai "PERLU DICEK" dan cek dokumentasi resmi.
8. **Rahasia tidak pernah bocor.** API key/password tidak masuk kode, chat, atau commit. Gunakan `.env` + `.env.example`; `.env` ada di `.gitignore`.
9. **Keputusan penting pindah ke file.** Keputusan → `KEPUTUSAN.md`; status tugas → `ROADMAP.md`; serah terima → `SESI.md`.
10. **Jangan bekerja di luar lingkup** `PROJECT.md` / `ROADMAP.md`; usulkan sebagai tugas baru.

## 2. Standar Mutu Minimum (Definition of Done)

- Semua kriteria terima / skenario tugas terbukti dengan bukti yang ada.
- Perintah verifikasi dijalankan ulang setelah perubahan terakhir; output + exit code-nya diperiksa.
- Tes relevan lulus; tidak ada error/warning baru.
- Hanya file yang direncanakan berubah (cek `git diff --stat`).
- `ROADMAP.md` dan `SESI.md` diperbarui; `KEPUTUSAN.md` diisi bila ada keputusan baru; perubahan di-commit.

## 3. Batas Wewenang AI (wajib bertanya dulu ke manusia)

- mengubah dependensi/versi, skema data, konfigurasi environment, atau file rahasia;
- menghapus data/file, menjalankan perintah destruktif (`git reset --hard`, `git push --force`, drop table, format);
- menambah fitur di luar kriteria tugas atau mengubah lingkup MVP;
- memilih di antara dua opsi arsitektur yang sama-sama masuk akal;
- melewati tes atau menonaktifkan pengecekan.

## 4. Urutan Prioritas Dokumen (bila ada konflik)

`KONSTITUSI.md` → permintaan manusia terbaru (yang masih dalam lingkup) → `PROJECT.md` → `SPESIFIKASI.md` → `KEPUTUSAN.md` → `ROADMAP.md` → `SESI.md` → dokumen/kode lain.

Jika dua sumber bertentangan dan tidak jelas mana yang benar: **BERHENTI dan tanyakan** — jangan menebak.

## 5. Ketentuan Khusus Proyek Ini (diisi manusia)

- Bahasa kode/komentar/UI: <...>
- Gaya/format wajib: <...>
- Larangan khusus: <...>
- Perintah verifikasi utama: lihat `AGENTS.md` bagian 1 (Install / Jalankan / Tes / Lint)
