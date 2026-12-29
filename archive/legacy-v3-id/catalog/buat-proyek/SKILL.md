---
name: Buat Proyek Baru
description: Membuat proyek baru dengan alur pengembangan ringan (rencana dulu, tes gagal dulu, bukti verifikasi segar, memori file) dan mengunduh template dari repo GitHub. Gunakan saat pengguna ingin membuat proyek baru, memulai proyek, bootstrap proyek, atau meminta template proyek (AGENTS.md, PROJECT.md, ROADMAP.md, KEPUTUSAN.md, SESI.md).
---

# Skill: Buat Proyek Baru

Skill ini membuat folder proyek baru dari template yang diunduh dari repo GitHub (dengan cache + fallback lokal),
lalu (bila pengguna mau) memandu sampai proyek siap mengerjakan tugas pertama.

## 1. Buat folder proyek

- Pastikan punya **Nama** proyek. Jika pengguna belum menyebutkannya, tanya dulu.
- **Lokasi** default = folder kerja saat ini; tanyakan hanya jika perlu.
- Jalankan script berikut dari folder skill ini (path relatif terhadap `SKILL.md`):

```
powershell -ExecutionPolicy Bypass -File "<folder-skill>/scripts/buat-proyek.ps1" -Nama "<Nama>" -Lokasi "<Lokasi>"
```

- Tambahkan `-TanpaGit` hanya jika pengguna tidak ingin repo git.
- Script akan: mengunduh template dari GitHub sesuai `source.txt` (atau cache/template lokal jika offline),
  membuat folder proyek, menyalin 5 template + `.gitignore`, mengganti `<Nama Proyek>`, dan commit awal bila git tersedia.
- Jangan menyalin template secara manual. Laporkan folder hasil + file yang dibuat.

## 2. Isi proyek (ringkas — tawarkan dulu, jangan birokrasi)

Setelah folder dibuat, tawarkan lanjut ke Fase 1. Jika pengguna setuju, lakukan berurutan dan **minta persetujuan sebelum mengisi/mengubah file**:

1. **Definisi** — tanyakan maks. 8 hal penting (masalah, pengguna, kriteria sukses terukur, MVP maks. 5 fitur, di luar cakupan, stack/versi). Lalu isi `PROJECT.md`. Tiap fitur tulis perilaku utama format "Ketika … maka …" + kasus tepi penting.
2. **Keputusan** — catat pilihan stack/arsitektur penting dan jawaban klarifikasi di `KEPUTUSAN.md`. Cek versi library ke dokumentasi resmi; tandai "PERLU DICEK" bila belum pasti.
3. **Fondasi** — tentukan perintah Install/Jalankan/Tes/Lint dan tulis di bagian "Perintah Proyek" pada `AGENTS.md`; buat kerangka paling tipis yang benar-benar jalan (walking skeleton) + verifikasi.
4. **Roadmap** — pecah MVP menjadi tugas berukuran S di `ROADMAP.md`: 1 sesi, ≤ 2–3 file, ≤ ~200 baris, ada kriteria terima + perintah verifikasi.
5. **Tugas pertama** — baru mulai siklus di bagian 3 setelah pengguna setuju.

Untuk proyek kecil, setiap dokumen cukup 1 halaman. Jangan menambah dokumen yang tidak diminta.

## 3. Aturan inti saat mengerjakan tugas (model lokal Qwen3.5-35B-A3B)

- **Satu tugas = satu sesi chat.** Ambil satu tugas dari `ROADMAP.md` (TODO → IN PROGRESS).
- Urutan wajib: **jelajahi kode dulu** (read-only, baca file/fungsi nyata) → **rencana** (file persis, nama simbol, ≤ 10 langkah, risiko, perintah verifikasi) → **tunggu setuju** → **tes GAGAL dulu** (untuk fitur/bug) → kode → **verifikasi segar** → commit → update `ROADMAP.md`/`SESI.md`/`KEPUTUSAN.md`.
- **Bukti segar:** jangan klaim "selesai/sudah dites" tanpa menjalankan ulang perintah verifikasi setelah perubahan terakhir dan menunjukkan output + exit code. Jika agen bisa menjalankan perintah, jalankan sendiri.
- **Batas 2 percobaan:** error yang sama gagal 2x → berhenti, tulis 2–3 hipotesis + cara menguji, minta arahan manusia.
- Jangan ubah file di luar tugas, jangan tambah dependensi, jangan hapus/lemahkan/ubah tes agar lulus, jangan tulis rahasia ke kode/chat.
- **Akhir sesi:** tulis ulang `SESI.md` (hasil, bukti verifikasi, yang sudah dicoba & gagal, 3 fakta terpenting, langkah berikutnya) lalu mulai chat baru untuk tugas berikutnya.
- **Awal sesi baru:** baca `AGENTS.md`, `PROJECT.md`, `ROADMAP.md`, `KEPUTUSAN.md`, `SESI.md`.

## 4. Sumber template & masalah

- Sumber utama: `source.txt` di folder skill ini (URL folder skill di GitHub raw, contoh `https://raw.githubusercontent.com/<user>/<repo>/main/catalog/buat-proyek`).
- Jika `source.txt` kosong/placeholder, atau unduhan gagal → script memakai cache (`cache/templates/`) lalu template lokal (`templates/`).
- Override manual: tambahkan `-Sumber "<url-atau-folder>"` pada script.
- Jangan mengubah isi folder `templates/` saat membuat proyek; ubah di repo GitHub lalu naikkan `version` di `catalog/index.json`.
