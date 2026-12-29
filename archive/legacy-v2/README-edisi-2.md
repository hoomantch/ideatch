# KIT ALUR PENGEMBANGAN PROYEK + AI LOKAL
### Edisi 2 — diperkuat dengan praktik terbaik open source · dioptimalkan untuk Qwen3.5-35B-A3B 4-bit · bisa dipakai untuk proyek apa pun

Folder ini berisi sistem kerja lengkap agar proyek yang dikembangkan dengan AI lokal tetap rapi, terverifikasi,
dan tidak melenceng — meskipun modelnya bukan model frontier.

## Isi Folder

| File | Fungsi | Kapan dipakai |
|------|--------|---------------|
| `ALUR-PENGEMBANGAN.md` | **Panduan utama**: Fase 0–8, Gate, siklus tugas (jelajahi → rencana → TDD → verifikasi → commit), TDD, debugging sistematis, guardrail, context engineering, checklist | Baca di awal, rujuk tiap fase |
| `REFERENSI-QWEN.md` | Setelan model, sampling, anggaran konteks, cara menjalankan llama.cpp, aturan memakai coding agent | Saat menyiapkan alat |
| `RISET-PRAKTIK-TERBAIK.md` | Sumber open source/riset yang diadopsi (Spec Kit, AGENTS.md, Anthropic, Superpowers, BMAD, OpenSpec, 12-Factor, loop engineering) + apa yang diadopsi/ditolak | Saat ingin tahu "kenapa begini" |
| `templates/KONSTITUSI.md` | Prinsip proyek yang tidak bisa ditawar + batas wewenang AI | Disetujui di Fase 1, dirujuk tiap sesi |
| `templates/PROJECT.md` | Brief proyek: masalah, MVP, stack, definisi selesai | Fase 1 |
| `templates/SPESIFIKASI.md` | Spesifikasi perilaku per fitur/slice (skenario "Ketika … maka …", kasus tepi, pertanyaan terbuka) | Fase 2 |
| `templates/ROADMAP.md` | Papan slice & tugas + DoR + status + kriteria & verifikasi | Fase 4, diperbarui tiap Fase 5 |
| `templates/KEPUTUSAN.md` | Catatan keputusan teknis (decision log) | Fase 2 dst. |
| `templates/SESI.md` | Catatan sesi & serah terima konteks (termasuk yang sudah dicoba & gagal) | Akhir tiap sesi |
| `templates/AGENTS.md` | Aturan agen AI — dibaca otomatis oleh OpenCode/Qwen Code/Codex/Cline (+ perintah proyek di bagian 1) | Otomatis tiap sesi agen |
| `templates/PROMPT.md` | 23 prompt siap pakai per fase + template paket konteks + aturan prompt cepat | Sepanjang proyek |
| `templates/gitignore.template` | `.gitignore` awal (rahasia, dependensi, build, OS) | Disalin otomatis jadi `.gitignore` |
| `tools/mulai-proyek.ps1` | Membuat folder proyek baru dari template + git | Saat memulai proyek |

## Prasyarat Penting: Git

Alur ini bertumpu pada commit kecil dan rollback. **Pasang Git for Windows** (https://git-scm.com/download/win),
lalu atur identitas sekali saja:

```powershell
git config --global user.name "Nama Kamu"
git config --global user.email "email@kamu"
```

Tanpa git, script tetap bisa membuat proyek (pakai `-TanpaGit`), tetapi langkah commit/rollback/hook di Fase 5 tidak bisa dijalankan.

## Mulai Cepat

1. **Siapkan alat & model** sesuai `REFERENSI-QWEN.md` (llama.cpp/LM Studio + GGUF 4-bit dinamis, sampling coding, git).
2. **Buat proyek baru:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File ".\tools\mulai-proyek.ps1" -Nama "NamaProyek" -Lokasi "D:\Projects"
   ```
   Hasil: folder `D:\Projects\NamaProyek` berisi 8 file template + `.gitignore` + repo git + commit awal.
   - `-Lokasi` boleh dihilangkan (default: folder aktif saat ini).
   - `-TanpaGit` melewati inisialisasi git; `-Force` menimpa file template di folder yang sudah ada (`.gitignore` yang sudah ada tidak ditimpa).
3. **Fase 1:** isi `PROJECT.md` dan setujui/tinjau `KONSTITUSI.md` (Fase 1 di `ALUR-PENGEMBANGAN.md`).
4. **Fase 2:** tulis `SPESIFIKASI.md` untuk fitur pertama, klarifikasi, lalu rencana teknis.
5. **Ikuti Fase 3 → 8**; salin prompt dari `PROMPT.md` di folder proyek.
6. Setiap sesi AI dimulai dengan:
   ```
   Baca AGENTS.md, KONSTITUSI.md, PROJECT.md, ROADMAP.md, KEPUTUSAN.md, dan SESI.md.
   Jangan menulis kode dulu. Ringkas posisi proyek, tugas berikutnya, dan file yang perlu dibaca dulu.
   ```

## Alur dalam 30 Detik

`DEFINISI → SPESIFIKASI, RISET & KEPUTUSAN → FONDASI → ROADMAP → SIKLUS TUGAS → REVIEW & AUDIT SLICE → UJI → RILIS → PEMELIHARAAN`

Di dalam siklus tugas: **pilih → muat konteks → jelajahi kode → rencana → setujui → tes gagal dulu → koding → verifikasi (bukti segar) → commit → update memori**.

**Empat hukum:**
1. Satu tugas kecil = satu sesi chat.
2. Memori di file (bukan di chat).
3. Bukti segar lebih berharga daripada klaim: perintah verifikasi dijalankan ulang, output + exit code diperiksa.
4. Rencana dan tes mendahului kode: pahami → rencanakan → buktikan gagal → kode → buktikan lulus.

## Yang Baru di Edisi 2 (hasil riset & adaptasi)

- **Spec-driven ringan:** `KONSTITUSI.md` (prinsip tertinggi) + `SPESIFIKASI.md` (skenario "Ketika … maka …", kasus tepi, klarifikasi maks. 5 pertanyaan) + analisa konsistensi sebelum koding + audit "converge" tiap slice.
- **Jelajahi kode dulu** sebelum menyusun rencana — rencana wajib menyebut file persis, fungsi/simbol, dan tes per langkah (≤ 10 langkah).
- **TDD & tes regresi:** tulis tes/skrip reproduksi yang GAGAL dulu; bug tanpa reproduksi tidak diperbaiki; larangan mengubah tes agar lulus.
- **Hukum bukti segar:** tidak ada klaim "selesai/dites" tanpa menjalankan ulang verifikasi dan menunjukkan output + exit code.
- **Debugging sistematis:** 4 fase investigasi akar penyebab; anti-pola menambal gejala.
- **Guardrail deterministik:** hook/script verifikasi, pembatasan izin agen, `.gitignore` sejak awal; aturan penting ditegakkan mesin, bukan hanya prompt.
- **Context engineering:** kurasi konteks, baca just-in-time, catatan terstruktur (`SESI.md` + 3 fakta terpenting), kompaksi, reset chat, sub-agen hanya bila aman.
- **Review independen:** reviewer & audit di chat baru (pola evaluator–optimizer), bukan di chat yang menulis kode.
- **`AGENTS.md` dirapikan:** perintah persis di bagian atas (Install/Jalankan/Tes/Lint), alur wajib, batas, bukti segar.
- **23 prompt** (dari 17) termasuk prompt spesifikasi, klarifikasi, explore, analisa konsistensi, TDD, audit slice.
- Semua keputusan & sumber riset tercatat di `RISET-PRAKTIK-TERBAIK.md`.

## Skala Proyek

- **Skrip kecil:** Fase 2 dan 4 boleh diringkas 1 halaman; `SPESIFIKASI.md` boleh satu file untuk beberapa fitur; Fase 1, 3, 5, 7, 8 dan semua Gate tetap dijalankan.
- **Aplikasi menengah/besar:** ikuti semua fase. Jangan menambah ukuran tugas — tambah jumlah slice/tugas. Spesifikasi boleh dipecah per fitur di folder `spesifikasi/`.

## Tips Pertama Kali

- Coba dulu satu proyek percobaan kecil (mis. CLI sederhana) untuk membiasakan siklus di Fase 5.
- Di awal, pakai mode chat salin-tempel sebelum agent mode — membangun kebiasaan "rencana dulu, baru koding".
- Ragu antara lanjut atau reset chat? **Reset chat, tulis `SESI.md`, mulai lagi.**
- Model lokal lupa aturan? Itulah gunanya `AGENTS.md` + dokumen memori + guardrail otomatis; jangan andalkan ingatan chat.
- Kalau agen bisa menjalankan perintah, suruh ia menjalankan verifikasi sendiri dan melaporkan output + exit code.
- Minta review kode di **chat baru** dengan diff + kriteria — jangan di chat yang menulis kodenya.
- Detail setelan model ada di `REFERENSI-QWEN.md`; latar riset ada di `RISET-PRAKTIK-TERBAIK.md`.
