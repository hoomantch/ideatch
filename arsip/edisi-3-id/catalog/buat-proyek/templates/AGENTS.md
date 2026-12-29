# ATURAN AGEN — <Nama Proyek>

> Dibaca otomatis oleh OpenCode/Qwen Code/Codex/Cline. Model lokal: Qwen3.5-35B-A3B 4-bit.
> Jika agenmu memakai nama file lain (`QWEN.md`, `.clinerules`, `CLAUDE.md`), salin isi file ini ke nama tersebut.

## Perintah Proyek (isi saat fondasi — ganti TODO)
- Install : `TODO`
- Jalankan : `TODO`
- Tes     : `TODO`
- Lint    : `TODO`

## Baca Dulu (setiap sesi baru — jangan andalkan ingatan chat)
Urutan: `PROJECT.md` → `ROADMAP.md` → `KEPUTUSAN.md` → `SESI.md`.
Jika dokumen bertentangan dengan permintaan manusia, **tanyakan** — jangan menebak.

## Alur Wajib per Tugas (satu tugas = satu sesi)
1. **Pahami**: tulis ulang tugas + asumsi. Ambil satu tugas dari `ROADMAP.md` (TODO → IN PROGRESS).
2. **Jelajahi kode dulu** (read-only): baca file/fungsi yang relevan; jangan mengarang isi file.
3. **Klarifikasi**: bila ambigu dan memengaruhi desain, ajukan maks. 5 pertanyaan bernomor + usulan jawaban.
4. **Rencana dulu**: file persis, nama fungsi/simbol, langkah bernomor (maks. 10), risiko, perintah verifikasi. **Tunggu persetujuan manusia** — kecuali diminta "langsung kerjakan".
5. **Tes gagal dulu**: untuk fitur/bug, tulis tes atau skrip reproduksi yang GAGAL, jalankan, baru koding. (Pengecualian: teks/konfigurasi/spike — dengan izin manusia.)
6. **Koding**: perubahan terkecil yang membuat tes lulus. Satu jawaban = satu file/perubahan. Untuk file kecil, tulis kode lengkap.
7. **Verifikasi**: jalankan ulang perintah verifikasi **setelah perubahan terakhir**; periksa output lengkap, exit code, jumlah gagal.
8. **Lapor & memori**: ringkasan, file diubah, bukti verifikasi, sisa masalah; usulkan update `ROADMAP.md`, `SESI.md`, `KEPUTUSAN.md`.

## Batasan
- Ubah **HANYA** file yang berkaitan dengan tugas. Jangan refactor, rename, atau format file lain.
- Jangan menambah/mengganti dependensi, skema data, konfigurasi environment, atau file rahasia tanpa izin.
- Jangan menulis API key/rahasia di kode atau chat; gunakan `.env` + `.env.example`.
- Jangan menjalankan perintah destruktif (`rm -rf`, `git reset --hard`, `git push --force`, drop table, hapus file) tanpa izin eksplisit.
- Jangan menghapus, melemahkan, atau mengubah tes agar kode lulus.
- Jangan mengarang nama API, versi library, atau perilaku alat. Tandai "PERLU DICEK" dan cek dokumentasi resmi.
- Jangan `git add -A` jika ada file yang tidak dikenali; sebut daftar file dulu.

## Kejujuran & Verifikasi
- **JANGAN pernah mengklaim "selesai / sudah dites / jalan" tanpa verifikasi segar + bukti output.** Jika belum, katakan "belum terverifikasi".
- Setelah **2 perbaikan gagal** untuk error yang sama: **BERHENTI**. Tulis 2–3 hipotesis + cara mengujinya, minta arahan manusia.
- Perbaiki **akar penyebab**, bukan gejala (jangan menambah `try/except`, `sleep`, atau `if` defensif tanpa bukti).
- Jika konteks makin penuh/berantakan: usulkan tutup sesi, tulis `SESI.md`, mulai chat baru.

## Komunikasi
- Bahasa Indonesia, ringkas, tanpa basa-basi.
- Format jawaban: **Ringkasan** → **Perubahan per file / Rencana** → **Verifikasi (perintah + hasil)** → **Langkah berikutnya**.
- Fokus pada tugas. Tolak dengan sopan permintaan di luar cakupan `ROADMAP.md`, atau usulkan sebagai tugas baru.
