# KUMPULAN PROMPT SIAP PAKAI (23 PROMPT)

> Salin blok prompt, ganti bagian di dalam `<...>`, tempel ke chat AI.
> Semua prompt dirancang untuk model lokal (Qwen3.5-35B-A3B 4-bit): tegas, berformat, dan memaksa rencana + verifikasi.
> Nomor prompt mengacu ke `ALUR-PENGEMBANGAN.md`.
> **Aturan penting:** untuk review/audit, mulai **chat baru** — jangan minta model yang sama menilai tulisannya di chat yang sama.

---

## A. Persiapan & Perencanaan (Fase 1, 2, 4)

### Prompt 1 — Daftar pertanyaan untuk mengisi project brief (Fase 1)
```
Kamu konsultan produk yang skeptis. Saya punya ide proyek: <tulis idemu 2-3 kalimat>.

Ajukan maksimal 8 pertanyaan paling penting yang jawabannya wajib saya tentukan sebelum menulis project brief
(masalah, pengguna, kriteria sukses terukur, fitur MVP, di luar cakupan, batasan, risiko).
Format: daftar bernomor, satu pertanyaan per baris, tanpa penjelasan panjang.
Jangan menulis kode atau solusi teknis.
```

### Prompt 2 — Review kritis project brief + konstitusi (Fase 1)
```
Baca dokumen berikut:
--- PROJECT.md ---
<tempel isi PROJECT.md>
--- KONSTITUSI.md ---
<tempel isi KONSTITUSI.md>

Bertindaklah sebagai penentang, bukan penyemangat. Temukan kelemahan:
- tujuan yang tidak terukur,
- fitur MVP yang terlalu banyak atau bukan inti,
- asumsi yang belum terbukti,
- risiko yang terlewat,
- bagian "di luar cakupan" yang kurang tegas,
- prinsip konstitusi yang tidak realistis atau bertentangan dengan brief.

Keluaran: maksimal 10 temuan, urut dari yang paling berdampak. Tiap temuan: masalahnya + rekomendasi perbaikan konkret.
Jangan menulis kode. Jangan memuji.
```

### Prompt 3 — Tulis spesifikasi perilaku fitur/slice (Fase 2)
```
Kamu analis kebutuhan yang teliti. Berdasarkan PROJECT.md dan fitur berikut:
<tempel bagian PROJECT.md yang terkait + deskripsi fitur/slice>

Tulis draf spesifikasi perilaku, siap tempel ke SPESIFIKASI.md:
1. Tujuan & nilai (1-3 kalimat), aktor, prasyarat.
2. Minimal 3 skenario dengan format "Ketika <aksi/kondisi> Maka <hasil yang bisa diamati>",
   termasuk minimal 1 kasus tepi dan 1 kasus error.
3. Daftar kasus tepi & kesalahan yang wajib ditangani (input kosong, nilai batas, data ganda, gagal I/O).
4. Batasan non-fungsional dan hal di luar cakupan fitur ini.
5. Daftar pertanyaan terbuka yang belum bisa kamu jawab dari PROJECT.md.

Aturan: tulis APA yang harus terjadi, BUKAN bagaimana (tanpa nama fungsi, library, atau teknologi).
Jangan mengarang kebutuhan yang tidak ada di PROJECT.md; tandai asumsi dengan jelas. Jangan menulis kode.
```

### Prompt 4 — Klarifikasi spesifikasi (Fase 2)
```
Berikut spesifikasi fitur yang masih DRAFT:
<tempel SPESIFIKASI.md>

Tugasmu: temukan celah atau ambiguitas yang bisa membuat implementasi salah.
Ajukan MAKSIMAL 5 pertanyaan paling penting, urut dari yang paling berdampak.
Format tiap pertanyaan:
<N>. <pertanyaan>
   Usulan jawaban: <jawaban paling masuk akal + alasan 1 kalimat>

Jangan menulis kode atau rencana teknis. Setelah saya menjawab, perbarui spesifikasi dan ubah status menjadi SIAP
(tabel Pertanyaan Terbuka harus terisi semua).
```

### Prompt 5 — Rencana teknis 1 halaman (Fase 2)
```
Baca dokumen berikut:
--- KONSTITUSI.md ---
<tempel isi KONSTITUSI.md>
--- PROJECT.md ---
<tempel isi PROJECT.md>
--- SPESIFIKASI.md (fitur terkait) ---
<tempel spesifikasi yang sudah berstatus SIAP>

Susun rencana teknis maksimal 1 halaman:
1. Komponen utama + tanggung jawabnya masing-masing.
2. Struktur folder awal.
3. Model data (tabel/entitas + kolom penting).
4. Dependensi + versi (tandai "PERLU DICEK DI DOKUMENTASI" untuk versi yang kamu tidak yakin).
5. Tiga risiko terbesar + cara memitigasi.
6. Spike pertama yang harus saya lakukan (30-60 menit) untuk membuktikan bagian paling berisiko.

Aturan: setiap komponen harus bisa dilacak ke fitur MVP / skenario di spesifikasi. Jangan menambah komponen spekulatif.
Jangan menulis kode. Bedakan dengan jelas fakta vs asumsi. Patuhi KONSTITUSI.md.
```

### Prompt 6 — Memakai dokumentasi resmi (anti-halusinasi versi/API) (Fase 2)
```
Berikut potongan dokumentasi resmi <nama library> versi <x.y>:
<tempel potongan dokumentasi>

Berdasarkan HANYA potongan dokumentasi di atas (jangan memakai ingatanmu di luar itu):
1. Tulis contoh kode minimal untuk <kebutuhan>.
2. Sebutkan bagian yang tidak dijelaskan oleh dokumentasi tersebut dan perlu saya cek sendiri.
3. Tandai setiap baris yang kamu tidak yakin dengan komentar "PERLU DICEK".
```

### Prompt 7 — Pecah slice & tugas (Fase 4)
```
Berdasarkan PROJECT.md, spesifikasi, dan rencana teknis berikut:
<tempel PROJECT.md bagian MVP + SPESIFIKASI terkait + rencana teknis>

Pecah proyek menjadi:
- Slice vertikal: tiap slice memberi nilai yang bisa dilihat/dites pengguna (bukan per lapisan).
- Tugas berukuran S: selesai 1 sesi, <= 2-3 file, <= ~150-200 baris, punya kriteria terima yang bisa diuji.
- Untuk tiap tugas wajib ada PERINTAH VERIFIKASI yang bisa dijalankan agen (atau langkah manual eksplisit).
- Tiap tugas merujuk ke minimal 1 skenario di SPESIFIKASI.

Keluaran: isi siap tempel untuk tabel ROADMAP.md:
| ID | Slice | Tugas (1 kalimat) | Kriteria Terima | Verifikasi (perintah otomatis) | Status | Commit |

Urutkan: risiko tinggi dulu, lalu fondasi, lalu fitur MVP, lalu poles.
Tugas yang lebih besar dari ukuran S wajib dipecah lagi. Tugas tanpa skenario di spesifikasi harus ditandai.
Jangan menulis kode.
```

### Prompt 8 — Analisa konsistensi dokumen sebelum koding (Gate 4)
```
Periksa konsistensi dokumen proyek berikut SEBELUM koding.
--- KONSTITUSI.md ---
<tempel>
--- PROJECT.md ---
<tempel>
--- SPESIFIKASI.md (fitur/slice terkait) ---
<tempel>
--- Rencana teknis ---
<tempel>
--- ROADMAP.md ---
<tempel>

Temukan ketidaksesuaian:
- Skenario/fitur di SPESIFIKASI yang tidak tercakup tugas di ROADMAP (atau sebaliknya).
- Tugas tanpa kriteria terima yang bisa diuji atau tanpa perintah verifikasi.
- Tugas yang melebihi ukuran S (<= 2-3 file, <= ~200 baris, 1 sesi).
- Keputusan arsitektur yang masih menggantung.
- Komponen/rencana yang tidak bisa dilacak ke fitur MVP, atau melanggar KONSTITUSI.
- Pertanyaan terbuka di SPESIFIKASI yang belum dijawab.

Keluaran: tabel temuan (Tingkat: BERAT/RINGAN | Lokasi dokumen | Masalah | Perbaikan konkret), urut dari terberat.
Jika tidak ada temuan, tulis "TIDAK ADA TEMUAN". Jangan menulis kode.
```

---

## B. Siklus Tugas (Fase 5 & 6)

### Prompt 9 — Pembuka sesi baru (Fase 5)
```
Baca file berikut di proyek ini: AGENTS.md, KONSTITUSI.md, PROJECT.md, ROADMAP.md, KEPUTUSAN.md, SESI.md.
Jika ada yang tidak ditemukan, katakan.

Jangan menulis kode. Ringkas:
1. Posisi proyek saat ini.
2. Tugas berikutnya sesuai ROADMAP (tugas pertama berstatus TODO yang belum BLOCKED) + spesifikasi terkaitnya.
3. File yang perlu kamu baca dulu sebelum menulis rencana.
4. Rencana langkah kecil (belum final) untuk tugas itu.

Tunggu persetujuan saya.
```

### Prompt 10 — Jelajahi kode dulu / explore (read-only, sebelum rencana)
```
Tugas yang akan dikerjakan: <ID> — <judul singkat>
File yang mungkin terkait: <path/file ...>

Jangan mengubah file apa pun. Jelajahi kode yang relevan (gunakan pencarian/baca file), lalu laporkan:
1. File + fungsi/simbol penting yang BENAR-BENAR ADA (sebut path; nomor baris bila bisa).
2. Alur data/kontrol yang terkait tugas (5-10 baris).
3. Pola/konvensi proyek yang harus diikuti (penamaan, error handling, cara tes).
4. Hal yang belum kamu pahami atau perlu dibaca lagi.
5. Dugaan file yang perlu diubah (maksimal 3) + risiko.

Aturan: hanya laporkan apa yang benar-benar kamu baca; tandai "BELUM DIBACA" untuk yang belum.
Jangan menulis kode atau rencana implementasi lengkap di langkah ini.
```

### Prompt 11 — Rencana sebelum koding (satu tugas)
```
TUGAS        : <ID> — <tujuan tugas dari ROADMAP.md>
KRITERIA     : <kriteria terima / skenario SPESIFIKASI>
BATASAN      : hanya ubah file <path/file>. Jangan tambah dependensi. Jangan sentuh file lain.
VERIFIKASI   : <perintah yang akan dijalankan>
HASIL JELAJAH: <tempel ringkasan Prompt 10 + potongan kode relevan>

Jangan menulis kode dulu. Keluarkan rencana yang cukup jelas untuk dikerjakan orang yang belum melihat kode ini:
1. Langkah bernomor (tiap langkah = satu perubahan bermakna), dengan file persis + nama fungsi/simbol +
   tanda tangan fungsi bila relevan.
2. Tes atau perintah yang membuktikan tiap langkah (sebutkan bila langkah dimulai dengan "tes GAGAL dulu").
3. Risiko / hal yang bisa salah + cara mendeteksinya.
4. Asumsi yang kamu pakai.
5. Hal yang perlu saya putuskan (jika ada).

Total maksimal 10 langkah. Jika lebih, sarankan pemecahan tugas.
Jika ada yang ambigu dan memengaruhi desain, tanyakan sekarang juga.
```

### Prompt 12 — Tulis tes GAGAL dulu / reproduksi bug (RED)
```
Tugas: <ID> — <tujuan>
Skenario / kriteria terima: <...>
Perilaku saat ini: <belum ada / bug — jelaskan gejala>
File produksi terkait: <path/file> (baca dulu, jangan diubah)

Tulis TES (atau skrip reproduksi minimal) yang:
1. Menguji perilaku yang diminta / mereproduksi bug dengan input konkret.
2. GAGAL pada kode saat ini — jelaskan mengapa tes ini pasti gagal sekarang.
3. Memakai framework yang sudah ada: <pytest / vitest / ...>, tanpa dependensi baru.
4. Hanya menyentuh file tes: <path/file tes>.

Keluaran: kode tes lengkap + perintah persis untuk menjalankannya + perkiraan output gagal yang diharapkan.
Jangan mengubah kode produksi.
```

### Prompt 13 — Implementasi 1 file
```
Lanjutkan rencana yang sudah saya setujui untuk tugas <ID>.
Tes yang harus lulus: <path/file tes + nama tes>.

ATURAN:
- Ubah HANYA <path/file>.
- Tulis kode LENGKAP untuk file itu (atau hanya fungsi <nama> bila file besar — sebutkan lokasinya).
- Jangan menambah dependensi. Jangan refactor bagian lain. Jangan mengubah tes.
- Ikuti gaya kode yang ada. Buat perubahan paling kecil yang membuat tes lulus.
- Jika ada yang tidak kamu yakin (nama API, versi), tandai "PERLU DICEK" — jangan mengarang.

Setelah kode, tulis daftar perintah persis untuk memverifikasi hasilnya.
```

### Prompt 14 — Laporan bug (format lengkap)
```
Ada bug setelah perubahan terakhir.

GEJALA       : <apa yang salah>
LANGKAH REPRO: 1) <...> 2) <...> 3) <...>
HARAPAN      : <seharusnya apa>
AKTUAL       : <apa yang terjadi — tempel output/error UTUH di sini>
LINGKUNGAN   : <OS, versi runtime, commit terakhir>
SUDAH DICOBA : <hal yang sudah dicoba + hasilnya>
FILE TERKAIT : <path/file + fungsi>

Jangan langsung menambal gejala. Jelaskan dugaan akar penyebab paling mungkin berdasarkan kode yang kamu baca,
lalu perbaiki HANYA akar penyebab itu. Jangan menebak tanpa membaca kode terkait.
```

### Prompt 15 — Perbaiki error (ringkas)
```
<tempel pesan error UTUH, jangan dipotong>

Konteks:
- File yang terakhir diubah: <path/file> (perubahan: <ringkasan>)
- Perintah yang dijalankan: <perintah>
- Harapan: <...>

Baca dulu kode terkait. Perbaiki HANYA akar penyebab error ini; jangan mengubah perilaku lain.
Jika butuh informasi yang belum ada di pesan ini, minta dulu — jangan berasumsi.
```

### Prompt 16 — Eskalasi: berhenti & cari hipotesis
```
Kita sudah 2 kali mencoba memperbaiki error yang sama dan masih gagal.
BERHENTI mengedit file.

Ringkas:
- Error: <tempel error utuh>
- Percobaan yang sudah gagal: <ringkas 2 percobaan + hasilnya>

Lalu keluarkan:
1. Tiga hipotesis akar penyebab paling mungkin, urut dari yang paling mungkin.
2. Untuk tiap hipotesis: cara membuktikan/menyangkalnya (1 perintah atau 1 tes kecil).
3. Hipotesis mana yang paling murah dicek lebih dulu dan mengapa.

Jangan menulis kode perbaikan sebelum saya memilih hipotesis.
```

### Prompt 17 — Review kode / diff (pakai chat BARU)
```
Review perubahan berikut seperti senior reviewer yang kritis. Kamu tidak menulis kode ini; jangan berasumsi benar.

--- KRITERIA / SPESIFIKASI ---
<tempel kriteria terima / skenario>

--- DIFF ---
<tempel output `git diff <awal>..HEAD` atau kode yang berubah>

Fokus pada:
1. Bug dan logika salah.
2. Kasus tepi yang belum ditangani (input kosong, batas, error, data ganda).
3. Masalah keamanan (validasi input, secret, akses).
4. Pelanggaran kriteria terima / skenario spesifikasi.
5. Tes yang lemah atau tidak benar-benar menguji perilaku.

Jangan memuji. Keluaran: daftar temuan (Berat/Ringan | File:baris | Masalah | Saran perbaikan konkret).
Jika tidak ada temuan, katakan "tidak ada temuan" — jangan mengarang masalah.
```

### Prompt 18 — Tulis tes (Fase 7 / setelah implementasi)
```
Tulis tes untuk <path/file / fungsi> berdasarkan kriteria terima:
<daftar kriteria terima / skenario>

Cakup kasus: normal, nilai batas, input tidak valid/error.
Aturan:
- Jangan mengubah kode produksi.
- Gunakan framework tes yang sudah ada: <pytest / vitest / ...>.
- Setiap tes wajib punya assertion yang benar-benar memeriksa perilaku — bukan sekadar "tidak error".
- Tes harus GAGAL jika logika produksi rusak (jangan menulis tes yang selalu lulus).
- Untuk bug yang sudah diperbaiki, tulis tes regresi dengan input bug aslinya.

Keluaran: kode tes lengkap + daftar perintah untuk menjalankannya.
```

### Prompt 19 — Audit akhir slice / converge (Fase 6, pakai chat BARU)
```
Slice <S-id> selesai dikerjakan. Lakukan audit kesesuaian spesifikasi (converge).
Jangan menulis kode.

--- SPESIFIKASI ---
<tempel SPESIFIKASI.md terkait>

--- TUGAS SLICE ---
<tempel baris ROADMAP.md untuk slice ini + status>

--- PERUBAHAN & TES ---
<tempel `git diff --stat <commit-awal-slice>..HEAD`, daftar tes yang relevan, dan output verifikasi terakhir>

Untuk SETIAP skenario di spesifikasi, buat baris tabel:
| Skenario | Implementasi (file:fungsi) | Tes / bukti | Status (SESUAI / TANPA BUKTI / MENYIMPANG) |

Lalu laporkan:
1. Skenario tanpa bukti atau menyimpang, urut dari terberat.
2. Perubahan di luar lingkup spesifikasi (kode/komponen spekulatif).
3. Tindak lanjut konkret: perbaiki / tambah tes / catat sebagai isu.

Hanya nilai berdasarkan dokumen dan bukti yang saya berikan. Jangan mengarang.
```

### Prompt 20 — Tutup sesi & perbarui memori
```
Sesi untuk tugas <ID> selesai. Jangan menulis kode.

Perbarui/tampilkan isi:
1. ROADMAP.md — ubah status tugas <ID> menjadi <DONE / IN PROGRESS / BLOCKED>,
   isi kolom Commit dengan <hash commit>, perbarui Ringkasan Progres.
2. SESI.md — tulis ulang sesuai template: hasil, file diubah, verifikasi terakhir (perintah + exit code + ringkasan),
   keputusan baru, masalah tersisa, yang sudah dicoba & gagal, langkah berikutnya.
3. KEPUTUSAN.md — usulkan entri baru bila ada keputusan penting hari ini.

Sebutkan juga 3 fakta paling penting yang wajib dibawa ke sesi berikutnya (untuk kompaksi konteks).
Tampilkan isi final ketiga file agar saya bisa salin.
```

---

## C. Rilis & Perawatan (Fase 7, 8)

### Prompt 21 — README rilis
```
Baca struktur proyek, file konfigurasi, dan kode utama. Lalu tulis README.md dengan bagian:
1. Apa ini (2-3 kalimat)  2. Prasyarat  3. Instalasi  4. Konfigurasi (.env)  5. Cara menjalankan
6. Cara menjalankan tes  7. Contoh pemakaian  8. Troubleshooting singkat

Aturan: jangan mengarang fitur/perintah yang tidak ada di kode. Jika ada informasi yang belum kamu ketahui,
tulis "<ISI MANUAL: ...>". Sebutkan file mana yang kamu baca sebagai dasar.
```

### Prompt 22 — Refactor aman
```
Usulkan refactor kecil untuk <path/file> TANPA mengubah perilaku.
Jangan mengubah tes. Jangan menambah dependensi.

Keluaran:
1. Daftar perubahan + alasan tiap perubahan.
2. Risiko yang mungkin muncul.
3. Kode hasil refactor (lengkap untuk file kecil).

Tunggu persetujuan saya sebelum lanjut — jangan langsung mengubah file.
```

### Prompt 23 — Uji lingkungan bersih
```
Berdasarkan README.md dan isi proyek ini, buat checklist langkah dari nol (asumsi: komputer baru, folder kosong)
untuk menjalankan proyek hanya dengan mengikuti README.

Temukan:
- langkah yang terlewat atau tersembunyi,
- file/env yang tidak disebut,
- perintah yang mengandalkan kondisi folder pengembangan.

Keluaran: checklist bernomor + daftar perbaikan README.
```

---

## D. Template Paket Konteks Tugas (diisi manusia sebelum sesi)

```markdown
# PAKET KONTEKS — TUGAS <ID>

## Tugas (dari ROADMAP.md)
<ID> — <judul>
Kriteria terima: <...>
Verifikasi: <perintah/cara>

## Spesifikasi / skenario terkait (dari SPESIFIKASI.md)
- <S-id / skenario: ...>

## Keputusan terkait (dari KEPUTUSAN.md)
- <K-xxx: ...>

## File yang boleh diubah
- <path/file>

## Hasil jelajah kode (ringkas — path:fungsi yang relevan)
- <...>

## File terkait — kutipan relevan
<tempel isi lengkap file kecil, atau fungsi/signature file besar>

## Error / log (jika ada)
<tempel utuh>

## Yang sudah dicoba (jika ada)
- <...>
```

---

## E. Aturan Prompt Cepat

1. Satu permintaan = satu tujuan. Dua tujuan dalam satu prompt = keduanya dangkal.
2. Sebut path file eksplisit; untuk file besar, sebut nama fungsinya.
3. Untuk rencana: tulis **"Jangan menulis kode dulu"**.
4. Minta format output yang jelas (daftar bernomor, tabel, kode lengkap).
5. Tempel error **utuh**, jangan diringkas "ada error".
6. Beri 1 contoh input → output bila ada — lebih efektif daripada 3 paragraf penjelasan.
7. Minta AI menyatakan asumsi & hal yang tidak diketahuinya ("tandai PERLU DICEK").
8. Jangan tanya "apakah ini benar?" — tanya "apa yang salah?" / "temukan bug".
9. Beri AI **perintah verifikasi yang bisa dijalankan**; minta output + exit code-nya, bukan janji "seharusnya lulus".
10. Review/audit di **chat baru** dengan diff + kriteria; jangan di chat yang menulis kodenya.
11. Tugas mekanis (rename, format): matikan thinking supaya cepat.
12. Jawaban ngawur? Mulai chat baru; jangan berdebat panjang di chat yang sama.
