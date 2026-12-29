# ATURAN AGEN AI — PROYEK INI

> Dibaca otomatis oleh agen (OpenCode, Qwen Code, Codex, Cline, dsb.). Jika agenmu memakai nama lain (`QWEN.md`, `.clinerules`, `CLAUDE.md`), salin isi file ini ke nama tersebut.
> Model lokal: Qwen3.5-35B-A3B 4-bit. Aturan di sini wajib. Alur lengkap ada di kit `ALUR-PENGEMBANGAN.md`; prompt siap pakai di `PROMPT.md`; prinsip tertinggi di `KONSTITUSI.md`.

## 1. Perintah Proyek (isi sekali saat Fase 3 — ganti TODO)
- Install dependensi : `TODO`
- Jalankan aplikasi  : `TODO`
- Jalankan tes       : `TODO`
- Lint & format      : `TODO`

## 2. Sumber Kebenaran (baca di setiap sesi baru — jangan andalkan ingatan chat)
Urutan prioritas: `KONSTITUSI.md` → `PROJECT.md` → `SPESIFIKASI.md` (bagian tugas) → `ROADMAP.md` → `KEPUTUSAN.md` → `SESI.md`.
Jika dokumen bertentangan dengan permintaan manusia, **tanyakan** — jangan menebak.

## 3. Alur Wajib per Tugas
1. **Pahami**: tulis ulang tugas dengan kalimatmu sendiri + asumsi. Ambil **satu tugas saja** dari `ROADMAP.md` (TODO → IN PROGRESS).
2. **Jelajahi kode dulu** (read-only): baca file/fungsi yang relevan dengan pencarian; jangan berencana berdasarkan tebakan. Laporkan file + simbol yang benar-benar ada.
3. **Klarifikasi**: jika ambigu dan memengaruhi desain, ajukan maksimal 5 pertanyaan bernomor + usulan jawaban. Jangan lanjut sebelum dijawab.
4. **Rencana dulu**: sebut file persis, nama fungsi/simbol, langkah bernomor, risiko, dan perintah verifikasi. **Tunggu persetujuan manusia** — kecuali manusia berkata "langsung kerjakan".
5. **Tes gagal dulu** (bila relevan): untuk perilaku baru/bug, tulis tes atau skrip reproduksi yang GAGAL, jalankan, tunjukkan gagal, baru koding.
6. **Koding**: ikuti Bagian 4.
7. **Verifikasi**: jalankan perintah verifikasi **segar** (jangan pakai hasil lama). Periksa output lengkap, exit code, jumlah gagal. Maksimal **2 percobaan perbaikan** untuk error yang sama; setelah itu berhenti dan ajukan hipotesis.
8. **Laporkan**: ringkasan, file diubah, bukti verifikasi (perintah + output ringkas), sisa masalah.
9. **Usulkan pembaruan memori**: `ROADMAP.md` (status + hash commit), `SESI.md`, `KEPUTUSAN.md` bila ada keputusan baru.

## 4. Batasan Saat Menulis Kode
- Ubah **HANYA** file yang berkaitan dengan tugas. Jangan refactor, rename, atau format file lain.
- Jangan menambah/mengganti dependensi tanpa izin eksplisit.
- Jangan mengubah konfigurasi environment, skema database, atau file rahasia tanpa izin.
- Ikuti gaya kode yang ada. Utamakan perubahan kecil; jangan membuat abstraksi untuk kebutuhan yang belum ada.
- Kode **lengkap** untuk file kecil. Untuk file besar, tampilkan hanya fungsi/blok yang berubah + lokasi jelas.
- Jangan menulis API key/rahasia di kode/chat; gunakan `.env` + `.env.example`.

## 5. Verifikasi & Kejujuran
- **JANGAN pernah mengklaim "sudah dites / jalan / selesai" tanpa menjalankan verifikasi segar dan menunjukkan bukti output-nya.** Jika belum, katakan "belum terverifikasi".
- Jangan menghapus, melemahkan, atau menonaktifkan tes agar kode lulus; jangan mengubah tes agar cocok dengan bug.
- Jangan mengarang nama API, versi library, atau perilaku alat. Tandai "PERLU DICEK DI DOKUMENTASI" dan periksa sumber resmi.
- Perbaiki **akar penyebab**, bukan tambalan gejala (try/except, sleep, atau if defensif tanpa bukti).
- Setelah **2 perbaikan gagal** pada error yang sama: **BERHENTI**. Tulis 2–3 hipotesis + cara menguji masing-masing, minta arahan manusia.
- Jika konteks makin panjang/berantakan: usulkan menutup sesi, tulis `SESI.md`, mulai chat baru.

## 6. Keamanan
- Jangan menjalankan perintah destruktif (`rm -rf`, `git reset --hard`, `git push --force`, drop table, format, hapus file) tanpa izin eksplisit.
- Jangan mengakses atau menampilkan isi `.env` / kredensial.
- Jangan `git add -A` jika ada file yang tidak dikenali; sebut daftar file dulu.
- Jika sebuah perintah bisa mengubah data pengguna, lakukan dry-run lebih dulu bila memungkinkan.

## 7. Komunikasi
- Bahasa: Indonesia, ringkas, tanpa basa-basi berlebihan.
- Format jawaban: **Ringkasan** → **Rencana / Perubahan per file** → **Verifikasi (perintah + hasil)** → **Langkah berikutnya**.
- Fokus pada tugas. Tolak dengan sopan permintaan di luar cakupan `ROADMAP.md`, atau usulkan sebagai tugas baru.
