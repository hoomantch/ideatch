# REFERENSI MODEL — QWEN3.5-35B-A3B (4-BIT) UNTUK DEVELOPMENT

Dokumen pendamping `ALUR-PENGEMBANGAN.md`. Isinya: profil model, setelan inferensi yang disarankan,
cara menjalankan, dan aturan praktis agar model ini memberi hasil maksimal.

> Catatan: "Qwen 4 35B A3B 4bit" yang kamu sebut kemungkinan besar **Qwen3.5-35B-A3B** (keluarga Qwen3.5,
> 35B total, ~3B aktif, dirilis awal 2026). Jika kamu memakai varian/rilis lain, alurnya tetap berlaku —
> sesuaikan hanya setelan sampling & konteks dengan kartu model (model card) versi tersebut.

---

## 1. Profil Singkat

| Aspek | Nilai |
|---|---|
| Arsitektur | MoE hibrida: Gated DeltaNet + Gated Attention, 256 expert (8 routed + 1 shared) |
| Parameter | 35B total, **~3B aktif per token** |
| Modalitas | Teks + gambar (multimodal) |
| Penalaran | Hibrida: thinking (default ON) / non-thinking |
| Tool calling | Native (function calling) |
| Konteks | 262.144 token native; bisa diperluas dengan YaRN (tidak disarankan untuk pemakaian biasa) |
| Panjang output | 32K token cukup untuk sebagian besar tugas; 81K untuk tugas sangat kompleks |
| Ukuran GGUF 4-bit | ~22 GB (varian dinamis `UD-Q4_K_XL`); butuh total RAM+VRAM > ukuran file |
| Lisensi | Apache 2.0 |

**Skor resmi (referensi, sebelum kuantisasi 4-bit):**
SWE-bench Verified 69,2 · LiveCodeBench v6 74,6 · Terminal-Bench 2 40,5 · BFCL-V4 67,3 · TAU2-Bench 81,2 · MMLU-Pro 85,3.

**Artinya:** untuk ukuran model lokal yang cepat, ini kuat — terutama per-file coding, tool calling, dan multimodal.
Tetapi untuk tugas panjang dan otonom (agentic) ia masih di bawah model frontier, jadi **disiplin alur (tugas kecil,
rencana dulu, verifikasi, commit) adalah pengganda hasil terbesarmu**.

Sumber:
- Model card resmi: https://huggingface.co/Qwen/Qwen3.5-35B-A3B
- Panduan menjalankan lokal (Unsloth): https://unsloth.ai/docs/models/qwen3.5

---

## 2. Setelan Sampling yang Disarankan

| Kebutuhan | Mode | temperature | top_p | top_k | min_p | presence_penalty | repetition_penalty |
|---|---|---|---|---|---|---|---|
| **Coding presisi (default saat mengerjakan proyek)** | Thinking | **0.6** | 0.95 | 20 | 0.0 | 0.0 | 1.0 |
| Perencanaan, riset, debug umum | Thinking | 1.0 | 0.95 | 20 | 0.0 | 1.5 | 1.0 |
| Edit mekanis: rename, format, boilerplate | Non-thinking | 0.7 | 0.8 | 20 | 0.0 | 1.5 | 1.0 |
| Non-thinking untuk tugas penalaran | Non-thinking | 1.0 | 0.95 | 40 | 0.0 | 2.0 | 1.0 |

Aturan praktis:
- **Jangan pakai `presence_penalty` tinggi saat coding** — bisa menurunkan presisi. Pakai baris pertama.
- `max_tokens` output: **32.768** (cukup untuk thinking + jawaban). Naikkan hanya jika perlu.
- Di multi-turn, riwayat pesan tidak perlu menyimpan isi "thinking" — cukup jawaban akhirnya.
- `presence_penalty` boleh 0–2 untuk mengurangi pengulangan, tetapi nilai tinggi dapat mencampur bahasa & menurunkan kualitas.

### Kapan Thinking ON / OFF

| Thinking ON (temp 0.6) | Non-thinking (temp 0.7) |
|---|---|
| Menyusun rencana teknis & rencana tugas | Rename variabel/fungsi, rapikan format |
| Koding logika yang tidak sepele | Menyalin pola kode yang sudah ada |
| Debug dari pesan error | Mengubah teks/dokumentasi/komentar |
| Review diff / mencari bug | Tugas boilerplate berulang |
| Merancang skema data / tes | Pertanyaan fakta singkat |

- Qwen3.5 **berpikir (thinking) secara default**.
- Non-thinking di llama.cpp: `--reasoning off` (sesudahnya nyalakan lagi dengan `--reasoning on`).
- Non-thinking di LM Studio: matikan toggle **Thinking**.
- Via API / OpenAI-compatible: `chat_template_kwargs: {"enable_thinking": false}` (khusus vLLM/SGLang/llama.cpp).
- `/think` dan `/nothink` gaya Qwen3 **tidak berlaku** di Qwen3.5.

---

## 3. Menjalankan Lokal (contoh llama.cpp)

Sesuaikan path model, ukuran konteks, dan `-ngl` dengan perangkatmu. Contoh untuk **coding presisi (thinking)**:

```bat
llama-server ^
  -m "D:\models\Qwen3.5-35B-A3B-UD-Q4_K_XL.gguf" ^
  --alias qwen3.5-35b ^
  --jinja ^
  -c 65536 ^
  -ngl 99 ^
  --temp 0.6 --top-p 0.95 --top-k 20 --min-p 0.0 --presence-penalty 0.0 ^
  --port 8001
```

Keterangan:
- `-c 65536` → ukuran jendela konteks server 64K. Sesuaikan dengan RAM/VRAM:
  - 32K–64K: aman untuk kebanyakan mesin 24 GB.
  - 128K: bila memori cukup — Qwen menyarankan menjaga konteks tetap besar (≥128K) agar kemampuan thinking tetap optimal,
    tetapi **jangan paksa 256K** jika memori terbatas (bisa OOM/lemot). Ingat: jendela besar ≠ isi prompt harus besar.
- `-ngl 99` → offload layer ke GPU sebanyak yang muat. Tanpa GPU, hapus flag ini (lebih lambat, tetap jalan).
- `--jinja` → memakai chat template model (diperlukan agar tool calling & thinking bekerja benar).
- `--reasoning off` → tambahkan bila ingin mode non-thinking (ingat ganti setelan sampling ke baris non-thinking).
- `--cache-type-k bf16 --cache-type-v bf16` → boleh dicoba bila muncul output ngawur (saran Unsloth).
- Endpoint OpenAI-compatible: `http://127.0.0.1:8001/v1`, nama model = nilai `--alias`.

**Kuantisasi & chat template:**
- Gunakan GGUF **4-bit dinamis** dari sumber terpercaya (mis. `UD-Q4_K_XL` dari Unsloth). Hindari file quant lama.
- Rilis ulang Maret 2026 memperbaiki **bug chat template tool calling** dan kualitas quant. Pastikan llama.cpp
  sudah terbaru dan GGUF-nya versi terbaru jika tool calling terasa rusak.
- Jika ingin mengirim gambar (screenshot) via llama.cpp, sertakan file `mmproj` (mis. `--mmproj mmproj-F16.gguf`).
  Untuk chat teks/kode biasa, file mmproj tidak diperlukan.

---

## 4. Memakai Coding Agent (OpenCode, Qwen Code, Cline/Roo, dsb.)

Model ini mendukung tool calling native, jadi cocok dipakai di dalam coding agent. Aturannya:

1. Arahkan agent ke endpoint lokal (`http://127.0.0.1:8001/v1`, API key bebas, nama model = alias).
2. **Pastikan `AGENTS.md` ada di root proyek** (script `mulai-proyek.ps1` sudah menyalinnya).
   Beberapa agen memakai nama file lain: `QWEN.md` (Qwen Code), `.clinerules` (Cline), `CLAUDE.md` (Claude Code).
   Salin isi `AGENTS.md` ke nama file yang dibaca agenmu bila perlu.
3. **Jangan aktifkan auto-approve untuk semua perintah shell.** Batasi izin tulis/eksekusi; tinjau diff sebelum commit.
4. Satu sesi agen = satu tugas dari `ROADMAP.md`. Minta **jelajahi kode dulu**, lalu rencana, sebelum mengedit file.
5. **Beri agen verifier objektif dan suruh ia menjalankannya sendiri**: perintah tes/build/lint yang tercatat di `AGENTS.md` bagian 1, lalu minta output + exit code. Jangan terima "sudah selesai" tanpa bukti segar.
6. Tetapkan batas iterasi (2 percobaan) dan reset konteks bersih setelah gagal — riset lapangan pada model lokal 7–35B menunjukkan kegagalan utama bukan pada kemampuan menulis kode, melainkan pada **melewati verifikasi** dan **loop tanpa akhir**. Harness yang memaksa langkah verifikasi + batas iterasi jauh lebih menentukan daripada ukuran model.
7. Jika agen mulai loop tool-call atau mengedit file di luar cakupan:
   - hentikan, `git restore .` bila perlu,
   - perbarui llama.cpp + GGUF (masalah chat template tool calling),
   - perkecil tugas, atau kembali ke mode chat manual salin-tempel.
8. **Satu agen aktif pada satu waktu** jika model berjalan di satu GPU lokal (sub-agen paralel berebut VRAM dan konteks). Jika agen mendukung sub-agen, pakai hanya untuk pencarian/riset read-only dan berurutan — jangan untuk menulis kode.
9. Jangan aktifkan auto-approve untuk semua perintah shell. Pakai allowlist + tinjau diff; rahasiakan `.env` dari agen.

---

## 5. Anggaran Konteks (Praktis)

- Jendela model 256K, **tetapi konteks yang kamu kirim per tugas sebaiknya 5–20K token, maksimal ~30K.**
  Semakin penuh konteks, semakin besar peluang instruksi penting terlewat (khususnya model dengan 3B parameter aktif).
  Fenomena ini sering disebut *context rot*: kualitas turun seiring panjang konteks, bahkan pada model besar.
- **Kurasi, jangan tumpuk.** Jangan pernah menempelkan seluruh repo. Kirim file/fungsi relevan + dokumen memori
  (`PROJECT.md`, `SPESIFIKASI.md` terkait, `ROADMAP.md`, `KEPUTUSAN.md`, `SESI.md` bagian yang perlu).
- **Baca just-in-time.** Mulai dari peta (struktur folder, `ROADMAP`, `SESI`), lalu baca file/fungsi hanya saat dibutuhkan
  (cari dengan `grep` dulu, baca potongan relevan saja).
- **Catatan terstruktur di luar konteks.** `SESI.md` adalah memori kerja; tulis temuan/keputusan/bukti verifikasi segera
  setelah didapat, jangan menunggu akhir sesi. Sebelum reset, padatkan: keputusan, file diubah, bukti, yang gagal, langkah berikutnya.
- Reset chat (mulai topik baru) jika: pindah tugas, > 15–20 pertukaran, konteks terisi > 50–60%, AI mulai mengulang
  atau melupakan instruksi, setelah perbaikan bug besar, atau setelah agen melakukan banyak tool-call tidak relevan.
- Jika agen/alat memadatkan percakapan otomatis (*compaction*), periksa apakah kriteria/angka/path/keputusan hilang;
  bila ragu, tulis ulang `SESI.md` dan mulai sesi baru.
- Selalu akhiri sesi dengan memperbarui `SESI.md`; sesi baru dimulai dengan meminta AI membaca dokumen memori.
- Jangan menyimpan keputusan penting hanya di chat — pindahkan ke `KEPUTUSAN.md`.

---

## 6. Kekuatan, Keterbatasan & Mitigasi

| Kekuatan | Manfaatkan dengan |
|---|---|
| Cepat (3B aktif) & ringan untuk kelasnya | Iterasi banyak, tugas kecil berulang, rename/refactor mekanis |
| Per-file coding kuat & native tool calling | Coding agent dengan tugas sempit; rencana dulu; verifikasi |
| Multimodal (teks + gambar) | Kirim screenshot error UI / tampilan yang diharapkan saat lapor bug |
| Konteks native 256K | Boleh memasukkan beberapa file + dokumen, tetapi tetap jaga 5–20K per tugas |
| Mendukung Bahasa Indonesia dengan baik | Prompt, dokumentasi, dan diskusi dalam Bahasa Indonesia |

| Keterbatasan | Mitigasi dalam alur |
|---|---|
| Penalaran efektif ~3B aktif → gampang melenceng di tugas panjang | Tugas ukuran S, rencana dulu, satu tugas satu chat, thinking ON untuk hal sulit |
| Cenderung "PD" (mengarang API/versi, mengklaim sudah dites) | Verifikasi ke dokumentasi resmi; tempel docs; wajib bukti output; jangan percaya klaim |
| Kuantisasi 4-bit sedikit menurunkan akurasi | Quant dinamis terbaru; tes; review diff; Commit kecil agar mudah rollback |
| Kualitas turun pada konteks sangat panjang | Konteks 5–20K per tugas; `SESI.md`; reset chat |
| Agent bisa loop / mengedit di luar cakupan | `AGENTS.md`; batasi izin; `git diff`; tangga eskalasi 2 percobaan; reset konteks |
| Cenderung melewati verifikasi / mengklaim sukses terlalu cepat | Verifier objektif (tes/build/lint) + perintah verifikasi tercatat + bukti segar (output + exit code) |
| Tool calling bergantung chat template yang benar | Update llama.cpp + GGUF terbaru; `--jinja`; uji tool calling sekali di awal |

---

## 7. Checklist Setelan Sebelum Mulai Proyek

- [ ] llama.cpp / LM Studio / Ollama versi terbaru; GGUF 4-bit dinamis terbaru (bukan quant lama).
- [ ] Server jalan; `GET http://127.0.0.1:8001/v1/models` mengembalikan alias model.
- [ ] Sampling untuk coding: `temp 0.6, top_p 0.95, top_k 20, min_p 0.0, presence_penalty 0.0`.
- [ ] `ctx-size` 32K–128K sesuai memori; max output 32K; thinking ON sebagai default.
- [ ] Uji cepat tool calling / thinking dengan 1 prompt kecil di agent sebelum mulai tugas nyata.
- [ ] `git` terpasang & terkonfigurasi; folder proyek dibuat dengan `tools\mulai-proyek.ps1`.
- [ ] `AGENTS.md` dikenali agenmu (atau disalin ke nama file yang dibacanya) dan bagian 1 (perintah proyek) sudah diisi.
- [ ] Izin agen dibatasi (tanpa auto-approve semua perintah); `.env` tidak bisa dibaca/ditampilkan agen.

---

## 8. Yang Wajib Dihindari

- Meminta "buatkan seluruh aplikasi" dalam satu prompt.
- Memberi file 2.000 baris sekaligus — kirim fungsi yang relevan saja.
- Memakai temperature tinggi + presence penalty untuk coding.
- Menempelkan API key/secret ke chat atau kode.
- Membiarkan AI mencoba error yang sama lebih dari 2–3 kali tanpa diagnosis.
- Menyetel `ctx-size` sangat kecil (mis. 8K) padahal prompt panjang → terpotong diam-diam tanpa pemberitahuan.
- Memakai `presence_penalty` 1.5 untuk tugas coding presisi.
- Membiarkan agen berjalan otonom tanpa verifier objektif, tanpa batas iterasi, atau dengan auto-approve semua perintah.
- Meminta model yang sama mereview kode buatannya di chat yang sama (gunakan chat baru untuk review/audit).
- Menempelkan seluruh repo / banyak file besar "supaya konteks lengkap" — lebih baik cari dan baca bagian relevan saja.

---

*Dasar riset dan praktik open source di balik aturan di atas dirangkum di `RISET-PRAKTIK-TERBAIK.md`.*
