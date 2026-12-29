# ALUR PENGEMBANGAN PROYEK UNIVERSAL
### Panduan langkah demi langkah untuk proyek apa pun — dioptimalkan untuk Qwen3.5-35B-A3B 4-bit (lokal)

Dokumen ini adalah **panduan utama**. Setelan teknis model ada di `REFERENSI-QWEN.md`.
Latar riset & praktik open source yang diadopsi ada di `RISET-PRAKTIK-TERBAIK.md`.
Template file proyek ada di folder `templates/`; prompt siap pakai ada di `templates/PROMPT.md` (23 prompt).

> **Cara membaca:** baca Bagian 0–1 dulu, lalu ikuti Fase 0–8 secara berurutan.
> Untuk proyek kecil (skrip ≤ 200 baris), Fase 2 dan 4 boleh diringkas jadi 1 halaman,
> tetapi **Fase 1, 3, 5, 7, dan 8 jangan dilewati**, begitu juga setiap Gate.
>
> **Edisi 2 (Des 2026):** mengadopsi pola spec-driven (konstitusi → spesifikasi → klarifikasi → rencana → tugas → audit),
> TDD/reproduksi bug dulu, verifikasi ketat ("bukti segar"), debugging sistematis, guardrail deterministik,
> dan context engineering untuk model lokal. Semua disesuaikan agar tetap ringan untuk model 3B-aktif.

---

## 0. Ringkasan Satu Halaman

### Diagram alur

```
[F0] Siapkan alat & model (sekali saja)
              │
              ▼
[F1] DEFINISI ──────────────► KONSTITUSI.md + PROJECT.md          ══ Gate 1
              │
              ▼
[F2] SPESIFIKASI, RISET & KEPUTUSAN ─► SPESIFIKASI.md + KEPUTUSAN.md + rencana  ══ Gate 2
              │
              ▼
[F3] FONDASI ───────────────► walking skeleton + guardrail        ══ Gate 3
              │
              ▼
[F4] RENCANA ITERASI ───────► ROADMAP.md + analisa konsistensi   ══ Gate 4
              │
              ▼
[F5] SIKLUS TUGAS ◄──────────── ulangi untuk tiap tugas            ══ Gate 5 (DoD)
     Pilih tugas → Muat konteks → JELAJAHI KODE → RENCANA → SETUJUI
     → TES GAGAL DULU (bila relevan) → KODING → VERIFIKASI (maks 2x gagal)
     → COMMIT → UPDATE MEMORI (ROADMAP, SESI, KEPUTUSAN)
              │
              ▼
[F6] REVIEW & AUDIT SLICE (tiap slice / 3–5 tugas)                ══ Gate 6
     reviewer independen (chat baru) + audit spesifikasi ↔ kode/tes
              │
              ▼
[F7] PENGUJIAN & PENGERASAN ─► tes, edge case, keamanan           ══ Gate 7
              │
              ▼
[F8] RILIS & DOKUMENTASI ───► README, deploy, serah terima        ══ Gate 8
              │
              ▼
[F9] PEMELIHARAAN / v2 ─────► kembali ke F4/F5
```

### Empat hukum yang tidak boleh dilanggar

1. **Satu tugas kecil = satu sesi chat.** Jangan pernah meminta "buatkan seluruh aplikasi" dalam sekali prompt.
2. **Memori ada di file, bukan di chat.** AI tidak mengingat sesi sebelumnya; `KONSTITUSI.md`, `PROJECT.md`, `SPESIFIKASI.md`, `ROADMAP.md`, `KEPUTUSAN.md`, dan `SESI.md` yang mengingatkannya.
3. **Bukti segar lebih berharga daripada klaim.** AI yang menulis kode bukan saksi yang sah; "selesai" hanya setelah perintah verifikasi dijalankan ulang dan output + exit code-nya diperiksa.
4. **Rencana dan tes mendahului kode.** Pahami → jelajahi kode → rencanakan → buktikan gagal (tes) → kode → buktikan lulus.

### Pembagian peran

| | Manusia (kamu) | AI (Qwen3.5-35B-A3B) |
|---|---|---|
| Tujuan & prioritas | Menentukan dan menyetujui | Mengajukan pertanyaan, mengkritik, mengusulkan |
| Spesifikasi | Menyetujui & menjawab klarifikasi | Menulis draf skenario, mencari celah/ambiguitas |
| Rencana | Menilai & memutuskan | Menjelajahi kode, menyusun draf rencana |
| Koding | Mengawasi, memverifikasi | Menulis tes & kode, dokumentasi |
| Verifikasi | Menjalankan / memeriksa bukti | Menjalankan verifikasi bila bisa, menganalisis error |
| Memori proyek | Memastikan file diperbarui | Mengusulkan isi pembaruan |

---

## 1. Profil Model & Konsekuensinya untuk Alur

Qwen3.5-35B-A3B adalah model **MoE 35B total dengan hanya ~3B parameter aktif per token** (4-bit, ~22 GB).
Detail lengkap dan setelan ada di `REFERENSI-QWEN.md`. Yang perlu diingat saat memakai alur ini:

| Sifat model | Konsekuensi | Aturan dalam alur |
|---|---|---|
| Cepat, tetapi penalaran efektif per langkah setara model kecil | Cepat kehilangan arah pada tugas panjang/abstrak; cenderung melewati verifikasi | Tugas dipecah kecil; rencana dulu; **verifier objektif wajib**; thinking ON untuk hal sulit |
| Konteks nominal 256K, tetapi kualitas turun jika penuh ("context rot") | Instruksi di tengah konteks panjang bisa terlewat | Kirim konteks minimum (5–20K token per tugas); kurasi; reset chat tiap ganti tugas |
| Tidak punya ingatan antar sesi | Keputusan hilang bersama chat | Semua keputusan & status di file; `SESI.md` sebagai catatan kerja terstruktur |
| Native tool calling & agentic coding (tetapi di bawah model frontier) | Bisa dipakai di agen, tetapi bisa loop atau mengedit di luar cakupan | Batasi izin file; minta rencana dulu; `AGENTS.md`; cek diff; batas 2 percobaan |
| Multimodal (bisa melihat gambar) | Bisa bantu debug UI dari screenshot | Sertakan screenshot error/tampilan saat melapor bug UI |
| Hybrid thinking (thinking / non-thinking) | Tiap mode punya setelan berbeda | Thinking ON untuk rencana, debug, review; non-thinking untuk tugas mekanis |
| Kuantisasi 4-bit | Sedikit penurunan akurasi dibanding versi penuh | Pakai quant dinamis terbaru; verifikasi lebih ketat; jangan percaya sekali jalan |

**Prinsip riset untuk model lokal:** *tidak ada pengecekan objektif, tidak ada loop perbaikan.* Yang menutup tugas bukan "keyakinan" model,
melainkan tes/build/type-check/linter/screenshot yang memberi vonis lulus atau gagal. Tugasmu adalah menyediakan verifier itu dan membatasi loopnya.

---

## 2. Fase 0 — Menyiapkan Alat (sekali saja per komputer)

- [ ] Inference engine terbaru (llama.cpp / LM Studio / Ollama) + GGUF 4-bit dinamis dari sumber terpercaya (mis. `UD-Q4_K_XL`). Pastikan versi chat template sudah yang terbaru — versi lama punya bug tool calling.
- [ ] Server OpenAI-compatible berjalan; cek `GET /v1/models`.
- [ ] Sampling disetel sesuai mode (lihat tabel di `REFERENSI-QWEN.md`). Untuk coding presisi: `temp 0.6, top_p 0.95, top_k 20, min_p 0.0, presence_penalty 0.0`.
- [ ] Ukuran konteks server (ctx-size) sesuai RAM/VRAM: 32K–128K (Qwen menyarankan ≥128K bila mampu; jangan paksa 256K). Max output 32K.
- [ ] Git terpasang dan `user.name`/`user.email` sudah diatur.
- [ ] Coding agent (OpenCode, Qwen Code, Cline/Roo, dsb.) diarahkan ke endpoint lokal, **atau** siapkan mode chat manual (salin-tempel dari/ke editor).
- [ ] Salin kit proyek ke folder proyek baru:
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\tools\mulai-proyek.ps1 -Nama NamaProyek -Lokasi "C:\path\ke\folder\proyek"
  ```

**Gate 0:** server model merespons, git siap, folder proyek baru berisi 8 file template + `.gitignore` + repo git.

---

## 3. Fase 1 — Definisi (What & Why) → `KONSTITUSI.md` + `PROJECT.md`

**Tujuan:** mengubah ide menjadi brief yang bisa diuji dan tidak melebar, di bawah aturan main yang disepakati.

**Aktivitas:**
1. Isi `PROJECT.md` sendiri dulu (manusia yang memutuskan; jangan lempar ide mentah ke AI).
2. **Tinjau & setujui `KONSTITUSI.md`** (template sudah berisi prinsip default). Sesuaikan bagian 5: bahasa kode/komentar, gaya, larangan khusus. Konstitusi adalah aturan tertinggi — semua rencana dan kode harus patuh padanya.
3. Minta AI menjadi **penentang**, bukan penyemangat: cari tujuan yang tidak terukur, fitur MVP yang kebanyakan, asumsi yang belum terbukti, risiko yang terlewat (Prompt 2). Minta daftar pertanyaan penting bila masih buntu (Prompt 1).
4. Perbaiki brief sampai lolos Gate 1. Batasi MVP maksimal 5 fitur.

**Prinsip khusus model lokal:** jangan minta AI mengarang ide produk dari nol — hasilnya generik. Manusia menulis visi, AI mengkritik dan merapikan.

**Gate 1 — Brief & konstitusi disetujui:**
- [ ] Masalah, pengguna, dan tujuan tertulis jelas dalam 1 kalimat.
- [ ] Ada kriteria sukses yang **terukur** dan cara membuktikannya.
- [ ] Fitur MVP ≤ 5, ada kolom prioritas.
- [ ] "Di luar cakupan" terisi minimal 2 poin.
- [ ] Tech stack sudah menyebut versi (boleh "PERLU DICEK" dulu).
- [ ] `KONSTITUSI.md` berstatus DISETUJUI (bagian 5 sudah disesuaikan).

---

## 4. Fase 2 — Spesifikasi Perilaku, Riset & Keputusan Teknis → `SPESIFIKASI.md` + `KEPUTUSAN.md` + rencana teknis

**Tujuan:** mendefinisikan *apa* yang harus dilakukan fitur (tanpa ambiguitas), lalu memilih pendekatan teknis termurah yang memenuhinya, dan mencatat alasannya.

**Aktivitas (urut, jangan dibalik):**
1. **Tulis spesifikasi perilaku dulu** untuk setiap fitur/slice yang perilakunya tidak sepele → `SPESIFIKASI.md` (Prompt 3).
   - Isi: tujuan & nilai, aktor, prasyarat, skenario **"Ketika … maka …"** (minimal 1 jalur normal, 1 kasus tepi, 1 error), kasus tepi, batasan non-fungsional, di luar cakupan.
   - Tulis **APA** yang harus terjadi, bukan **BAGAIMANA** (tanpa nama fungsi/library).
2. **Klarifikasi** (Prompt 4): minta AI menemukan celah/ambiguitas dan mengajukan **maksimal 5 pertanyaan** beserta usulan jawaban. Kamu jawab; AI memperbarui tabel Pertanyaan Terbuka. Status baru boleh **SIAP** jika tidak ada pertanyaan terbuka.
3. **Rencana teknis maksimal 1 halaman** (Prompt 5): komponen + tanggung jawab, struktur folder, model data, dependensi + versi, 3 risiko terbesar + mitigasi, dan *spike* pertama.
4. **Verifikasi fakta ke dokumentasi resmi.** Model lokal sering salah mengingat versi/API baru. Tempel potongan dokumentasi resmi ke prompt (Prompt 6) atau cek sendiri di browser.
5. Lakukan *spike* untuk risiko terbesar lebih dulu: uji kelayakan kecil (30–60 menit) sebelum membangun apa pun di atasnya. Contoh: apakah library X bisa membaca file Y di mesin ini?
6. Catat setiap keputusan penting di `KEPUTUSAN.md` (format K-001, dst.). Tentukan struktur folder awal dan buat `README.md` kosong kerangka.

**Gate 2 — Spesifikasi & rencana disetujui:**
- [ ] Setiap fitur/slice yang perilakunya tidak sepele punya `SPESIFIKASI.md` berstatus **SIAP** (skenario + kasus tepi, tanpa pertanyaan terbuka).
- [ ] Setiap komponen di rencana bisa dilacak ke fitur MVP / skenario spesifikasi (tidak ada komponen spekulatif).
- [ ] Versi dependensi utama sudah dicek ke sumber resmi.
- [ ] Risiko terbesar punya rencana spike/mitigasi.
- [ ] Keputusan penting tercatat di `KEPUTUSAN.md`; rencana patuh `KONSTITUSI.md`.

---

## 5. Fase 3 — Fondasi (Walking Skeleton + Guardrail)

**Tujuan:** memiliki kerangka proyek yang **benar-benar jalan** dari ujung ke ujung, sesederhana mungkin, dengan penjaga mutu otomatis.

**Aktivitas:**
1. Setup repo: `.gitignore` (template sudah menyalinnya — sesuaikan), `README.md` (cara install & jalan), `.env.example`, struktur folder.
2. Pasang alat mutu: formatter, linter, test runner, dan **satu perintah** untuk menjalankan proyek (mis. `make dev`, `npm run dev`, `python app.py`), serta satu perintah verifikasi (mis. `make verify` / `npm test`).
3. **Guardrail deterministik** (aturan yang wajib berlaku setiap saat ditegakkan mesin, bukan hanya ditulis di prompt):
   - pre-commit hook opsional: format + lint + tes cepat; atau script `verify` yang selalu dipanggil sebelum commit;
   - batasi izin agen: jangan auto-approve semua perintah shell; `.env` tidak boleh dibaca/ditampilkan.
4. Buat *walking skeleton*: satu alur paling tipis end-to-end yang bisa dijalankan dan diuji.
   - Web: satu halaman/endpoint yang merespons data asli dari lapisan paling sederhana.
   - CLI: `--help` + satu perintah nyata yang menghasilkan output.
   - Data/ML: skrip membaca data contoh → output tersimpan → satu metrik awal.
   - Otomasi: dry-run menampilkan aksi → satu eksekusi nyata ke target uji.
5. **Catat perintah kunci di `AGENTS.md` bagian 1** (Install / Jalankan / Tes / Lint) — agen membacanya tiap sesi.
6. Commit awal.

**Contoh bukti "jalan" per jenis proyek:**

| Jenis proyek | Bukti minimal bahwa fondasi jalan |
|---|---|
| Web / fullstack | Dev server jalan; halaman/endpoint merespons; tes pertama lulus |
| CLI / skrip | `--help` jalan; satu perintah nyata menghasilkan output benar |
| Mobile / desktop | Aplikasi terbuka di emulator/desktop dan menampilkan 1 layar |
| Data / ML | Dataset contoh terbaca; skrip selesai; output & metrik tersimpan |
| Otomasi / IoT | Dry-run menampilkan rencana aksi; satu target uji merespons |
| Game | Build bisa dimainkan: 1 layar, 1 aksi, 1 kondisi menang/kalah |

**Gate 3 — Fondasi siap:**
- [ ] Proyek bisa dijalankan dari nol dengan mengikuti README.
- [ ] Formatter, linter, test runner, dan perintah jalan sudah berfungsi.
- [ ] Perintah verifikasi utama tercatat di `AGENTS.md` bagian 1 dan berhasil dijalankan.
- [ ] Guardrail aktif (hook/script/izin agen) atau alasannya dicatat bila belum memungkinkan (mis. git belum terpasang).
- [ ] Walking skeleton berhasil dijalankan dan di-commit.

---

## 6. Fase 4 — Rencana Iterasi (Roadmap → Tugas Kecil)

**Tujuan:** memecah proyek menjadi tugas berukuran S yang masing-masing bisa diselesaikan dalam satu sesi dan dibuktikan selesai.

**Aturan penting:**
- **Vertical slice, bukan per lapisan.** Satu slice harus memberi nilai yang bisa dilihat/dites pengguna (mis. "pengguna bisa menambah transaksi dan melihatnya"), bukan "slice database", "slice API", "slice UI" terpisah.
- **Risiko dulu.** Tugas yang paling belum pasti (integrasi eksternal, library asing, performa) dikerjakan lebih awal sebagai spike.
- **Ukuran S** untuk satu tugas:
  - [ ] Selesai dalam 1 sesi chat
  - [ ] Menyentuh ≤ 2–3 file (idealnya 1 file utama)
  - [ ] Perubahan ≤ ~150–200 baris
  - [ ] Punya kriteria terima yang bisa diuji + cara verifikasi yang bisa dijalankan agen
  - [ ] Merujuk ke skenario spesifikasi; tidak ada keputusan arsitektur yang masih menggantung
  - Jika lebih besar → pecah lagi.

**Aktivitas:**
1. Minta AI memecah fitur MVP + spesifikasi menjadi slice dan tugas berukuran S (Prompt 7), hasilnya ditulis ke `ROADMAP.md`.
2. **Kamu tinjau dan rapikan** daftar tugas — AI cenderung membuat tugas terlalu besar.
3. Pastikan setiap tugas memenuhi **DoR (Definition of Ready)** di bawah.
4. **Analisa konsistensi** (Prompt 8): periksa silang konstitusi ↔ project ↔ spesifikasi ↔ rencana teknis ↔ roadmap sebelum mulai koding. Perbaiki temuan berat dulu.

**DoR — Siap Dikerjakan:**
- [ ] Tujuan tugas 1 kalimat, jelas.
- [ ] File yang kemungkinan disentuh sudah diketahui.
- [ ] Kriteria terima spesifik dan bisa diuji (merujuk skenario `SPESIFIKASI.md` bila ada).
- [ ] Perintah verifikasi tercantum dan bisa dijalankan agen/manusia.
- [ ] Spesifikasi terkait berstatus SIAP.
- [ ] Dependensi/keputusan yang dibutuhkan sudah ada atau tercatat.
- [ ] Ukuran S terpenuhi.

**Gate 4:** semua fitur MVP & skenario spesifikasi tercakup minimal 1 slice; semua tugas berukuran S; urutan mempertimbangkan risiko; analisa konsistensi tidak menyisakan temuan BERAT.

---

## 7. Fase 5 — Siklus Eksekusi per Tugas (Jantung Alur)

Ulangi siklus ini untuk setiap tugas di `ROADMAP.md`.

```
   ┌─────────────────────────────────────────────────────────────────────────┐
   │ 1. PILIH tugas (TODO → IN PROGRESS)                                     │
   │ 2. MUAT paket konteks (5–20K token)                                     │
   │ 3. JELAJAHI kode dulu (read-only, Prompt 10)                            │
   │ 4. RENCANA (AI, thinking ON, Prompt 11) ─► 5. SETUJUI (manusia)         │
   │ 6. TES GAGAL DULU (Prompt 12) ──► 7. KODING (minimal, 1 file/langkah)   │
   │ 8. VERIFIKASI (segar!) ──gagal──► 9. PERBAIKI (maks 2x, lalu eskalasi)  │
   │        │ lulus                                                          │
   │        ▼                                                                │
   │ 10. COMMIT ──► 11. UPDATE MEMORI (ROADMAP, SESI, KEPUTUSAN)             │
   └─────────────────────────────────────────────────────────────────────────┘
```

### 7.1 Pilih tugas
Ambil **satu** tugas dari `ROADMAP.md`. Tandai `IN PROGRESS`. Jangan mengerjakan dua tugas sekaligus meskipun terlihat cepat.

### 7.2 Muat "Paket Konteks"
Model lokal tidak punya ingatan. Setiap tugas dimulai dengan paket konteks yang **minimum tetapi cukup**:

| Masuk paket | Tidak masuk paket |
|---|---|
| Ringkasan tugas dari `ROADMAP.md` | Seluruh isi repo |
| Skenario spesifikasi terkait (`SPESIFIKASI.md`) | Spesifikasi fitur lain yang tidak dikerjakan |
| Keputusan terkait dari `KEPUTUSAN.md` | Riwayat chat sesi sebelumnya (cukup `SESI.md`) |
| Isi lengkap file kecil yang akan diubah | File besar utuh (kirim fungsi relevan saja) |
| Fungsi/signature terkait dari file lain | Spekulasi tentang kode yang belum dibaca |
| Error/log lengkap bila ada | Error yang terpotong ("ada error") |
| `SESI.md` sesi terakhir | Dokumen/berkas yang tidak berhubungan |

**Anggaran:** target 5–20K token per tugas, maksimal ~30K. Jika paket konteks tidak muat, tugasnya terlalu besar → pecah.

### 7.3 Jelajahi kode dulu (read-only — belum boleh menulis)
- Prompt 10, thinking ON. AI **membaca** file yang relevan (pakai pencarian/`grep` dulu, lalu baca bagian yang perlu saja — jangan seluruh repo).
- Keluaran: file + fungsi/simbol yang **benar-benar ada** (path, nomor baris bila bisa), alur data/kontrol, pola/konvensi proyek, hal yang belum dipahami, dugaan file yang perlu diubah (maks. 3) + risiko.
- Kamu cek: apakah temuan itu nyata (bukan karangan)? Apakah dugaan file masih ≤ 3? Jika melebar → kembalikan ke cakupan tugas atau pecah tugas.
- Hasil ringkas jelajah dimasukkan ke paket konteks untuk langkah rencana.

### 7.4 Rencana dulu (belum boleh koding)
- Thinking **ON**, Prompt 11.
- **Standar rencana yang layak disetujui:**
  - [ ] Tiap langkah menyebut **file persis** dan **nama fungsi/simbol** (tanda tangan fungsi bila relevan).
  - [ ] Tiap langkah punya tes atau perintah yang membuktikannya (sebut "tes GAGAL dulu" bila berlaku).
  - [ ] Total ≤ 10 langkah; menyentuh ≤ 2–3 file; tidak ada keputusan arsitektur yang menggantung.
  - [ ] Risiko + cara mendeteksi, asumsi, dan hal yang perlu diputuskan manusia disebutkan.
- **Kamu baca dan setujui/koreksi.** Jika rencananya melebar ke file lain, menambah fitur, atau > 10 langkah → tolak dan kembalikan ke tugas / pecah tugas.
- Rencana disimpan (tempel ke `SESI.md` atau file catatan tugas) agar bisa dirujuk bila sesi terputus.

### 7.5 Tes gagal dulu (TDD) / reproduksi bug
- Untuk **fitur/perilaku baru** dan **perbaikan bug**: tulis tes (atau skrip reproduksi minimal) lebih dulu — Prompt 12.
- Jalankan tes itu dan **pastikan GAGAL karena alasan yang benar** (bukan karena salah import/salah ketik). Jika tidak bisa dijalankan sendiri, minta manusia menjalankannya dan tempel output gagal.
- Bug: reproduksi dulu dengan langkah minimal; **tidak ada perbaikan tanpa akar penyebab** (lihat §11.6).
- Pengecualian (minta izin manusia): prototipe sekali pakai/spike, perubahan teks/konfigurasi, styling statis. Jika proyek belum punya test runner, pakai skrip reproduksi kecil.
- Jangan pernah menulis kode produksi lalu menyesuaikan tes agar cocok.

### 7.6 Koding
- Satu jawaban = satu file / satu perubahan berfokus; ikuti langkah rencana yang sudah disetujui.
- Untuk file kecil, minta **kode lengkap file** (menghindari tambalan yang tidak nyambung).
- Untuk file besar, minta hanya fungsi/blok yang berubah beserta penanda lokasinya.
- Larangan eksplisit di setiap prompt: jangan sentuh file lain, jangan menambah dependensi tanpa izin, jangan refactor yang tidak diminta, jangan ubah tes agar lulus.
- Buat perubahan **paling kecil** yang membuat tes lulus.
- Mode **non-thinking** boleh dipakai untuk tugas mekanis (rename, format, boilerplate, mengubah teks) dan akan jauh lebih cepat.

### 7.7 Verifikasi (wajib — bukti segar)
**Hukum besi: Tidak ada klaim "selesai / sudah dites / jalan" tanpa bukti verifikasi segar.**

Langkah verifikasi (lakukan berulang setelah perubahan terakhir):
1. **Identifikasi** perintah yang membuktikan klaim (tes, build, type-check, linter, jalankan aplikasi).
2. **Jalankan ulang** perintah itu secara lengkap — bukan mengandalkan output lama atau ingatan.
3. **Baca** seluruh output: exit code, jumlah lulus/gagal, pesan error. Jangan hanya melihat baris terakhir.
4. **Cocokkan** dengan kriteria terima / skenario. Jika tidak cocok → status belum selesai; jangan klaim lulus.
5. **Baru** menyatakan hasil + tempel bukti ringkas (perintah + exit code + ringkasan output) ke laporan & `SESI.md`.

Catatan:
- Jika agen punya akses terminal, **suruh agen menjalankan sendiri** perintah verifikasi dan melaporkan exit code + output. Jika tidak, kamu jalankan dan tempel outputnya.
- "Seharusnya lulus", "kemungkinan jalan", atau "tes sebelumnya lulus" **bukan bukti**.
- Untuk UI: buka aplikasinya; kirim screenshot ke model bila perlu (model bisa melihat gambar).
- Untuk data: cek jumlah baris, tipe, nilai beberapa kasus yang kamu tahu jawabannya.
- Untuk otomasi: dry-run dulu, baru eksekusi nyata ke target aman.
- **AI tidak boleh menjadi satu-satunya verifikator kode buatannya sendiri.** Verifier objektif (tes/build/linter/tipe) dan manusia yang memutuskan.

### 7.8 Jika gagal: tangga perbaikan (jangan berputar!)
1. **Percobaan 1–2:** kirim laporan bug lengkap (Prompt 14/15): gejala, langkah reproduksi, harapan, output/error **utuh**, lingkungan, yang sudah dicoba. Minta perbaiki hanya akar penyebabnya — bukan menambah `try/except`, `sleep`, atau `if` defensif untuk menutupi gejala.
2. Setelah **2 kegagalan pada error yang sama → BERHENTI mengedit.** Minta AI menulis 2–3 hipotesis + cara membuktikan masing-masing (Prompt 16), atau diagnosa sendiri.
3. **Percobaan ke-3** hanya setelah kamu memilih hipotesis/arah. Jika tetap gagal: mulai chat baru dengan ringkasan padat (`SESI.md`), buat reproduksi minimal (kecilkan kasus), atau redupkan fitur dan tandai `BLOCKED` di `ROADMAP.md`.
4. Jangan pernah membiarkan agen mencoba 10–20 kali berturut-turut; itu tanda konteks kotor atau tugas terlalu besar. Reset konteks lebih murah daripada terus menambal.

### 7.9 Commit
Setiap tugas yang lulus Gate 5 langsung di-commit **setelah** verifikasi segar lulus:
```
feat: tambah filter tanggal pada daftar transaksi (T4)
fix: perbaiki parsing CSV dengan baris kosong (T5)
refactor: pisahkan fungsi hitung total (T6)
docs: lengkapi cara instalasi di README (T7)
```
Manfaat: kapan pun AI merusak sesuatu, kamu bisa kembali ke commit terakhir yang baik. Jangan commit rahasia (`.env`), file debug, atau perubahan di luar rencana.

### 7.10 Update memori (jangan dilewatkan!)
- `ROADMAP.md`: status → `DONE`, isi hash commit.
- `SESI.md`: tulis ulang (atau minta AI mengusulkannya, Prompt 20) — termasuk bukti verifikasi terakhir, yang sudah dicoba & gagal, 3 fakta terpenting.
- `KEPUTUSAN.md`: catat keputusan baru bila ada.
- **Tutup chat, mulai chat baru untuk tugas berikutnya.**

**Gate 5 — Definition of Done (DoD):**
- [ ] Semua kriteria terima / skenario tugas terbukti dengan bukti yang ada.
- [ ] Perintah verifikasi **dijalankan ulang setelah perubahan terakhir**; output + exit code + jumlah gagal sudah diperiksa.
- [ ] Tes baru terbukti GAGAL sebelum kode dan LULUS sesudahnya (untuk perubahan perilaku/bug).
- [ ] Tes relevan lulus; tidak ada error/warning baru.
- [ ] Perubahan hanya pada file yang direncanakan (cek `git diff --stat`).
- [ ] Kode terbaca: nama jelas, fungsi pendek, konsisten dengan gaya proyek.
- [ ] `ROADMAP.md`, `SESI.md` diperbarui, commit dibuat.
- [ ] Dokumentasi diperbarui bila perilaku/fitur berubah.

---

## 8. Fase 6 — Review Berkala & Audit Spesifikasi (Converge)

Dilakukan setiap selesai satu slice atau setiap 3–5 tugas. **Gunakan chat baru** untuk review — pola evaluator–optimizer: penulis dan penilai sebaiknya sesi berbeda agar tidak saling membenarkan.

1. **Audit kesesuaian spesifikasi** (Prompt 19): untuk tiap skenario di `SPESIFIKASI.md`, petakan implementasi (file:fungsi) + tes/bukti + status (`SESUAI` / `TANPA BUKTI` / `MENYIMPANG`). Skenario tanpa bukti = belum selesai.
2. **Reviewer kritis** untuk diff slice sejak commit stabil terakhir (Prompt 17): fokus pada bug, kasus tepi, keamanan, pelanggaran kriteria, tes lemah — bukan pujian. Tempel diff + kriteria; jangan minta AI membaca seluruh repo.
3. Jalankan **seluruh** tes + uji manual alur utama slice tersebut.
4. Perbaiki temuan lewat siklus Fase 5 biasa (satu temuan = satu tugas kecil).
5. Refactor hanya saat semua tes lulus dan **jangan** mencampur refactor dengan fitur baru.
6. Catat isu yang ditunda di bagian "Isu Diketahui" pada `ROADMAP.md`.

**Gate 6:**
- [ ] Audit spesifikasi selesai: setiap skenario berstatus SESUAI dengan bukti, atau tercatat sebagai isu/tugas perbaikan.
- [ ] Review diff selesai; temuan berat sudah diperbaiki atau tercatat.
- [ ] Seluruh tes lulus.
- [ ] Alur utama slice bisa didemokan manual.

---

## 9. Fase 7 — Pengujian & Pengerasan

**Tujuan:** membuat proyek tahan terhadap input aneh dan kesalahan manusia.

1. **Piramida tes:** banyak unit test untuk logika inti → beberapa integration test untuk batas modul/API/DB → sedikit E2E untuk alur kritis pengguna.
2. Minimal, tes wajib untuk: logika bisnis inti, validasi input, jalur error yang penting, dan alur utama pengguna. **Setiap skenario di `SPESIFIKASI.md`** harus punya tes otomatis atau bukti manual yang tercatat.
3. **Tes regresi wajib untuk setiap bug yang diperbaiki** (kecuali tidak memungkinkan — catat alasannya di `SESI.md`/`KEPUTUSAN.md`).
4. **Awas tes palsu:** AI kadang menulis tes tanpa assertion berarti (`assert True`) atau tes yang mencerminkan bug. Periksa assertion-nya; untuk tes kritis, coba rusak logikanya sebentar dan pastikan tes GAGAL (uji mutasi sederhana), lalu kembalikan.
5. Daftar edge case: input kosong, nilai batas, data ganda, karakter aneh, jaringan putus, akses tanpa izin, ukuran besar.
6. Keamanan dasar: validasi input di sisi server, secret hanya di `.env` (tidak ikut ter-commit), autentikasi/otorisasi pada setiap akses data, backup data.
7. Uji di **lingkungan bersih** (folder/venv baru) mengikuti README (Prompt 23).

**Gate 7:**
- [ ] Tes kritis lulus; assertion bermakna (uji mutasi sederhana lolos untuk tes kritis).
- [ ] Setiap skenario `SPESIFIKASI.md` punya bukti (tes otomatis atau langkah manual tercatat).
- [ ] Checklist manual MVP (alur utama + edge case penting) lulus.
- [ ] Secret tidak ada di kode/riwayat git.
- [ ] Backup/restore data sudah dicoba minimal sekali (bila proyek menyimpan data).

---

## 10. Fase 8 — Rilis & Dokumentasi

1. **README final:** apa ini, syarat/prasyarat, instalasi, konfigurasi `.env`, cara menjalankan, cara tes, contoh pemakaian, troubleshooting. (Prompt 21)
2. **CHANGELOG.md** singkat (versi, tanggal, isi perubahan) dan **tag versi** di git. Rilis hanya dari commit yang lulus Gate 7.
3. **Deploy/kemas** sesuai jenis proyek; siapkan cara rollback/backup.
4. **Smoke test setelah rilis:** jalankan alur utama di lingkungan target (bukan di folder pengembangan).
5. Serahkan → kumpulkan umpan balik → catat di `ROADMAP.md` bagian "Ide untuk versi berikutnya" → kembali ke **Fase 4/5**.

**Gate 8:**
- [ ] Seseorang (atau kamu di folder bersih) bisa menjalankan proyek hanya dari README.
- [ ] Versi terkunci di git (tag) dan cara rollback diketahui.
- [ ] Smoke test pasca-rilis lulus.

---

## 11. Aturan Lintas Fase

### 11.1 Manajemen konteks & sesi (context engineering)
- **1 tugas = 1 chat.** Ganti tugas → chat baru.
- **Reset chat** juga ketika: AI mulai mengulang/melupakan instruksi; pertukaran > 15–20; konteks terpakai > 50–60%; setelah perbaikan bug besar; setelah agen melakukan banyak tool-call yang tidak relevan.
- **Kurasi, jangan tumpuk.** Konteks adalah sumber daya terbatas: kirim token bertanda tinggi (tugas, skenario, potongan kode relevan, error utuh), buang sisanya. Jangan menempelkan seluruh repo atau riwayat chat lama.
- **Baca just-in-time.** Mulai dari peta (struktur folder, `ROADMAP`, `SESI`), lalu baca file/fungsi hanya saat dibutuhkan: cari dulu (`grep`/search), baca bagian relevan saja. Jika agen punya tool baca/cari, suruh ia mencari — jangan kamu kirim semuanya.
- **Catatan terstruktur di luar konteks.** `SESI.md` adalah memori kerja: tulis temuan, keputusan, dan bukti verifikasi segera setelah didapat (jangan menunggu akhir sesi). Saat konteks mau penuh, minta ringkasan padat (Prompt 20): keputusan, file diubah, bukti verifikasi, yang sudah dicoba & gagal, langkah berikutnya — lalu reset.
- **Kompaksi.** Jika agen/alat memadatkan percakapan otomatis, periksa apakah kriteria, angka, path, atau keputusan hilang; jika ragu, tulis ulang `SESI.md` dan mulai sesi baru.
- **Isolasi sub-tugas.** Untuk eksplorasi besar/riset, minta ringkasan terpisah agar tidak mengotori konteks tugas. Di agen yang mendukung sub-agen: pakai untuk pencarian/riset, **bukan** untuk menulis kode; pada model lokal satu GPU jalankan berurutan (paralel berebut VRAM) dan beri tugas sempit.
- Jika AI harus membaca banyak file, minta ia **meringkas dulu** apa yang dibacanya sebelum mengusulkan perubahan.
- Jangan menyimpan keputusan penting hanya di chat — pindahkan ke `KEPUTUSAN.md`.

### 11.2 Prompt untuk model lokal (Qwen3.5)
Struktur 6 blok yang terbukti efektif:
```
KONTEKS  : dokumen/file/error yang relevan (tempel, jangan dikira-kira)
TUGAS    : satu tujuan spesifik
BATASAN  : apa yang tidak boleh diubah / dependensi / gaya
FORMAT   : bentuk output yang diminta (kode lengkap / diff / daftar bernomor)
KRITERIA : bagaimana kamu akan menilai hasilnya
CONTOH   : 1 contoh input→output bila ada (lebih kuat dari 3 paragraf penjelasan)
```
Aturan cepat:
- **Tunjukkan, jangan jelaskan.** Contoh konkret lebih efektif daripada deskripsi panjang.
- Minta AI **menulis ulang tugas + asumsi** sebelum mengerjakan; koreksi di awal lebih murah daripada di akhir.
- Jangan bertanya "apakah ini benar?" (model cenderung setuju). Tanya **"apa yang salah?"**, "temukan bug", "apa risikonya?".
- Satu permintaan = satu tujuan. Dua tujuan dalam satu prompt = keduanya dangkal.
- Sebut path file secara eksplisit. Untuk file besar, sebut nama fungsi.
- Beri **perintah verifikasi yang bisa dijalankan** dan minta output + exit code — bukan janji "seharusnya lulus".
- **Review di chat baru** dengan diff + kriteria; jangan minta penulis mereview tulisannya di chat yang sama.
- Thinking ON: rencana, arsitektur, debug, review, kode rumit. Non-thinking: rename, format, boilerplate, tugas mekanis.
- Bahasa: Indonesia untuk diskusi; identifier & komentar kode konsisten (pilih satu).
- Jika jawaban ngawur: **mulai chat baru**, jangan berdebat panjang di chat yang sama.

### 11.3 Git & rollback
- Commit setiap tugas yang lulus DoD. Pesan commit jelas.
- Sebelum eksperimen berisiko: commit dulu, atau buat branch (`git switch -c coba-xxx`).
- Menyelamatkan diri dari perubahan AI yang merusak:
  ```powershell
  git diff --stat          # lihat file apa saja yang berubah
  git restore <file>       # batalkan perubahan satu file
  git restore .            # batalkan semua perubahan yang belum di-commit
  git reset --hard <hash>  # kembali penuh ke commit terakhir yang baik
  ```
- Jangan pernah `git push --force` ke branch bersama tanpa izin.

### 11.4 Keselamatan & keamanan
- API key/token/password **tidak boleh** masuk chat, kode, atau commit. Gunakan `.env` + `.env.example`.
- Jangan biarkan agen berjalan dengan "auto-approve semua perintah". Tinjau perintah shell & diff sebelum commit.
- Backup data sebelum operasi yang mengubah skema/menghapus data.
- Untuk kode yang menyentuh autentikasi, pembayaran, atau data pribadi, review manual tambahan wajib.

### 11.5 Guardrail deterministik (hook, izin, verifier objektif)
- **Aturan yang wajib berlaku setiap saat ditegakkan mesin, bukan hanya ditulis di prompt.** Contoh: pre-commit hook menjalankan formatter + linter + tes cepat; script `verify`/`make verify`; CI lokal; pre-push hook.
- Hook/script memberi umpan balik instan dan mencegah aturan terlupa saat model lelah/konteks penuh — tetapi bukan pengganti review manusia.
- Batasi izin agen: mode rencana/baca dulu; allowlist perintah aman; tolak perintah destruktif; jangan biarkan agen membaca `.env` (daftarkan di pengaturan ignore agen bila ada).
- **Plausibility is not correctness:** kode yang "terlihat benar" belum tentu benar. Hanya verifier objektif (tes, build, type-check, linter, screenshot) yang menentukan lulus.
- Untuk model lokal: tetapkan **batas iterasi** (2 percobaan) dan **reset konteks bersih** setelah gagal — loop tanpa batas adalah tanda verifier tidak objektif atau tugas terlalu besar.

### 11.6 Debugging sistematis (akar penyebab dulu)
**Hukum besi: Tidak ada perbaikan tanpa investigasi akar penyebab.**

1. **Baca & reproduksi.** Baca pesan error **utuh** (baris pertama sampai stack trace terakhir), catat commit/versi, lalu reproduksi dengan langkah minimal yang konsisten.
2. **Telusuri.** Baca kode terkait (bukan menebak), periksa log/data/nilai antara, bandingkan dengan yang diharapkan. Jangan mengubah kode dulu.
3. **Hipotesis & uji satu variabel.** Tulis 1–3 hipotesis penyebab, uji satu per satu dengan perubahan/perintah terkecil yang menyangkal/membuktikannya.
4. **Perbaiki akar penyebab**, tambahkan tes regresi yang GAGAL sebelum perbaikan dan LULUS sesudahnya, hapus kode debug.
- Anti-pola: menambah `try/except`, `sleep`, `if` defensif, atau mengubah tes agar error hilang — itu menutupi gejala, bukan menyelesaikan masalah.
- Batas 2 percobaan tetap berlaku; setelah itu eskalasi (Prompt 16).

### 11.7 TDD & tes regresi
- **Perilaku baru / perbaikan bug:** tulis tes (atau skrip reproduksi) → **lihat GAGAL** → tulis kode minimal → **lihat LULUS** → refactor bila perlu. (Prompt 12)
- *Jika kamu tidak pernah melihat tes gagal, kamu tidak tahu tes itu menguji hal yang benar.*
- Bug fix tanpa tes regresi = bug yang akan kembali.
- Jangan pernah melemahkan/menghapus tes agar kode lulus; jangan mengubah tes agar cocok dengan bug.
- Pengecualian dengan izin manusia: prototipe sekali pakai/spike, perubahan teks/konfigurasi, UI statis tanpa logika.
- Jangan kejar angka coverage; fokus pada skenario spesifikasi, kasus tepi, dan jalur error penting.

### 11.8 Kapan berhenti dan mengubah strategi
- Error yang sama gagal 2x → berhenti, minta hipotesis, diagnosa.
- Tugas melebar > 3 file, > 10 langkah rencana, atau > 1 sesi → pecah tugasnya.
- Konteks penuh / AI mengulang / setelah error berulang → ringkas ke `SESI.md`, chat baru (konteks bersih).
- Fitur terlalu sulit untuk model saat ini → redupkan ke versi paling sederhana, catat di `KEPUTUSAN.md` dan `ROADMAP.md` (BLOCKED), lanjut tugas lain.

---

## 12. Kesalahan Umum & Cara Menghindarinya

| Gejala | Penyebab | Tindakan |
|---|---|---|
| Hasil dangkal, fitur setengah jadi | Prompt "buatkan semuanya" sekali jalan | Pecah ke Fase 4; satu tugas satu sesi |
| Kode melenceng dari kebutuhan / fitur hilang | Tidak ada spesifikasi & klarifikasi; tidak ada audit | `SPESIFIKASI.md` (Prompt 3–4); audit slice (Prompt 19) |
| AI "lupa" instruksi | Chat terlalu panjang / konteks penuh | `SESI.md`, chat baru, konteks lebih ramping |
| Ngoding muter-muter tanpa selesai | Error tidak lengkap, tugas terlalu besar, loop tanpa batas | Tangga eskalasi 7.8; reproduksi minimal; pecah tugas |
| Klaim "sudah dites" padahal tidak | Verifikasi dari ingatan / output lama | Jalankan ulang perintah verifikasi; tempel output + exit code (bukti segar) |
| Kode jalan tapi perilaku salah | Tidak ada kriteria terima/tes | DoR + DoD; tes gagal dulu (Prompt 12) |
| Kode ditulis dulu, tes menyusul agar cocok | TDD dilewati | Prompt 12; lihat tes GAGAL dulu; jangan ubah tes agar lulus |
| Rencana tanpa nama file/fungsi | Prompt rencana terlalu longgar | Prompt 11: path persis, simbol, tes per langkah, ≤ 10 langkah |
| Menambal gejala (try/except, sleep, if defensif) | Tidak mencari akar penyebab | §11.6; reproduksi + hipotesis (Prompt 16) |
| Spesifikasi ambigu langsung dikoding | Tidak ada klarifikasi | Prompt 4; status SIAP dulu |
| Rencana "terlihat benar" ternyata meleset | Berencana dari ingatan, bukan membaca kode | Prompt 10 (jelajahi kode dulu) sebelum rencana |
| File lain ikut berubah | Tidak ada batasan cakupan | `AGENTS.md`; prompt "ubah hanya file X"; cek `git diff` |
| Error versi library | Model mengarang API/versi | Cek dokumentasi resmi; tempel potongan docs; pin versi |
| Secret bocor | `.env` tidak di-ignore | `.gitignore` sejak Fase 3; checklist keamanan |
| Perubahan AI merusak proyek | Tidak ada commit/backup | Commit tiap tugas lulus; `git restore` |
| Agent menghapus/mengubah file di luar izin | Izin agen terlalu longgar | Batasi izin tulis; tinjau diff; git; allowlist perintah |
| Tes lulus padahal kode salah | Tes palsu / assertion kosong | Periksa assertion; uji dengan sengaja merusak logika |
| Model menilai kode buatannya sendiri | Satu chat untuk tulis + review | Reviewer di chat baru (Prompt 17/19) dengan diff + kriteria |
| Aturan terlewat saat konteks penuh | Aturan hanya ditulis di prompt | Guardrail deterministik: hook/script verify/izin agen (§11.5) |
| Rilis tidak bisa dijalankan orang lain | README minim, asumsi environment | Gate 8: uji di folder bersih (Prompt 23) |

---

## 13. Lampiran A — Checklist Cetak Cepat

**Sebelum mulai tugas (DoR)**
- [ ] Satu tujuan, ≤ 2–3 file, ≤ ~200 baris, selesai 1 sesi
- [ ] Kriteria terima + perintah verifikasi otomatis jelas; spesifikasi terkait SIAP
- [ ] Konteks terkumpul (tugas, skenario, keputusan terkait, `SESI.md`)

**Rencana berkualitas (sebelum koding)**
- [ ] Hasil jelajah kode nyata (file + simbol yang ada), bukan tebakan
- [ ] File persis + nama fungsi/simbol/signature per langkah
- [ ] Tes/perintah verifikasi tiap langkah; "tes GAGAL dulu" bila berlaku
- [ ] ≤ 10 langkah; tidak ada keputusan arsitektur menggantung

**Sesudah koding (DoD)**
- [ ] Tes gagal dulu sudah dibuktikan (bila relevan); verifikasi dijalankan ulang setelah perubahan terakhir — output + exit code ada
- [ ] Hanya file yang direncanakan berubah (`git diff --stat`)
- [ ] Commit + update `ROADMAP.md`, `SESI.md`, `KEPUTUSAN.md`

**Sebelum rilis**
- [ ] Tes kritis lulus; tiap skenario `SPESIFIKASI.md` punya bukti; edge case dicek
- [ ] Tidak ada secret di repo
- [ ] README cukup untuk menjalankan dari nol (diuji di folder bersih)
- [ ] Tag versi + cara rollback; smoke test pasca-rilis

---

## 14. Lampiran B — Contoh Ringkas Penerapan

**Proyek contoh:** "CLI pencatat pengeluaran pribadi (Python)" — fiktif, untuk ilustrasi.

- **F1 — `KONSTITUSI.md` + `PROJECT.md`:** Pakai konstitusi default + bahasa kode/komentar Indonesia. Pengguna: saya sendiri. Masalah: catatan pengeluaran tercecer di chat. Sukses: bisa mencatat pengeluaran ≤ 5 detik dan melihat total per kategori per bulan. MVP: (F1) tambah pengeluaran, (F2) daftar pengeluaran, (F3) rekap bulanan. Di luar cakupan: sinkronisasi cloud, multi-pengguna, UI grafis.
- **F2 — Spesifikasi, klarifikasi, keputusan:** `SPESIFIKASI.md` F1–F3 berisi skenario "Ketika mencatat `25000` kategori `makan` maka total kategori `makan` bulan ini bertambah `25000`" dan kasus error "nominal negatif → ditolak dengan pesan, data tidak berubah". Klarifikasi: format tanggal → diputuskan `YYYY-MM-DD`. `KEPUTUSAN.md`: K-001 Python 3.12 + SQLite (tanpa server, mudah backup); K-002 penyimpanan di `data/keuangan.db`. Risiko: parsing argumen tanggal → spike 15 menit dengan `argparse`. Status spesifikasi: SIAP.
- **F3 — Fondasi:** `keuangan.py --help` jalan; `keuangan.py tambah 25000 "makan siang"` menulis 1 baris ke SQLite; perintah `pytest` tercatat di `AGENTS.md`; commit `chore: fondasi CLI`.
- **F4 — `ROADMAP.md`:** S1 (catat & lihat): T1 skema DB, T2 perintah `tambah`, T3 perintah `daftar` (spesifikasi S1). S2 (rekap): T4 total per kategori, T5 filter bulan (spesifikasi S2). T6 tes inti. Semua berukuran S dengan perintah verifikasi.
- **F5 — Sesi T2:**
  1. Chat baru; Prompt 9 → AI membaca dokumen memori; Prompt 10 → AI **menjelajahi** `keuangan.py` dan melaporkan fungsi yang benar-benar ada + pola.
  2. Prompt 11 → rencana: tambah fungsi `tambah_pengeluaran(nominal, kategori, tanggal)` di `keuangan.py`, tidak menyentuh file lain, verifikasi: `pytest tests/test_keuangan.py -k tambah` lalu jalankan CLI `python keuangan.py tambah 25000 "makan siang"`.
  3. Disetujui → Prompt 12 → tes `test_tambah_pengeluaran` ditulis; dijalankan dan **GAGAL** (fungsi belum ada); baru minta kode lengkap `keuangan.py` (Prompt 13).
  4. Verifikasi dijalankan ulang setelah perubahan terakhir → tes lulus, CLI menampilkan output benar (exit code 0).
  5. Commit `feat: perintah tambah pengeluaran (T2)`.
  6. `ROADMAP.md`: T2 → DONE + hash; `SESI.md` ditulis (Prompt 20); chat ditutup.
- **F6 — Review & audit S1:** Di chat baru, Prompt 19 memetakan skenario S1 ↔ fungsi ↔ tes; Prompt 17 mereview `git diff`. Satu kasus tepi (nominal 0) ditambahkan sebagai T7.
- **F7:** pytest untuk `tambah`, `daftar`, rekap, filter bulan, input buruk (nominal negatif, bulan tidak valid); tes regresi untuk tiap bug.
- **F8:** README (install, contoh perintah), tag `v1.0.0`, smoke test dari folder bersih.

---

*Alur ini adalah alat bantu berpikir, bukan birokrasi. Untuk tugas sepele (ganti teks, perbaiki typo), langsung kerjakan dan tetap commit. Untuk apa pun yang menyentuh logika, data, atau uang: ikuti fasenya.*
