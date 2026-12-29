# CATATAN SESI & SERAH TERIMA KONTEKS

> Tulis ulang file ini di **akhir setiap sesi** (atau minta AI mengusulkannya — Prompt 20).
> Sesi berikutnya **wajib** dimulai dengan membaca file ini. Jangan menumpuk catatan sesi lama di sini;
> cukup simpan kondisi terkini + riwayat singkat di bagian bawah.
> File ini adalah **catatan terstruktur di luar konteks chat** — tulis temuan penting SEBELUM konteks penuh.

## Sesi Terakhir
- **Nomor sesi**: #<...>
- **Tanggal**: <YYYY-MM-DD>
- **Tugas**: <ID> — <judul dari ROADMAP.md>
- **Status tugas**: DONE / IN PROGRESS / BLOCKED
- **Mode model**: thinking / non-thinking — temperature <...> (Qwen3.5-35B-A3B 4-bit)
- **Commit terakhir**: `<hash>` — <pesan>

## Tujuan Sesi
- <...>

## Ringkasan Hasil
- **Berhasil**: <...>
- **Belum / tidak jadi**: <...>

## File yang Diubah
| File | Perubahan singkat |
|------|-------------------|
| `<path/file>` | <...> |

## Verifikasi Terakhir (dijalankan setelah perubahan terakhir)
| Perintah / cara | Hasil (exit code + ringkasan) |
|-----------------|-------------------------------|
| `<perintah>` | <LULUS / GAGAL — exit code ... — ringkasan output> |

## Keputusan Baru
- <tulis juga ke KEPUTUSAN.md bila penting, dengan ID K-xxx>

## Sudah Dicoba & Gagal (jangan diulang di sesi berikutnya)
- <pendekatan/perbaikan> → <error/hasil yang terjadi>

## Masalah Tersisa / Catatan Penting
- <...>

## 3 Fakta Terpenting untuk Sesi Berikutnya (ringkasan kompaksi)
1. <...>
2. <...>
3. <...>

## Langkah Berikutnya (untuk sesi baru)
1. Baca: `AGENTS.md`, `KONSTITUSI.md`, `PROJECT.md`, `ROADMAP.md`, `KEPUTUSAN.md`, `SESI.md`
   (+ `SPESIFIKASI.md` bagian tugas yang diambil).
2. Ambil tugas: **<ID berikutnya> — <judul>** (dari `ROADMAP.md`).
3. Mulai dari: <file/fungsi/titik awal>.
4. Jangan ulangi: <hal yang sudah dicoba dan gagal, beserta errornya>.

## Prompt Pembuka untuk Sesi Berikutnya (salin-tempel)
```
Baca AGENTS.md, KONSTITUSI.md, PROJECT.md, ROADMAP.md, KEPUTUSAN.md, dan SESI.md.
Jangan menulis kode dulu. Ringkas:
(1) posisi proyek saat ini,
(2) tugas berikutnya yang diambil dari ROADMAP + spesifikasi terkaitnya,
(3) file yang perlu kamu baca dulu sebelum menulis rencana,
(4) rencana langkah kecil untuk tugas itu.
Tunggu persetujuan saya sebelum mengubah file apa pun.
```

## Riwayat Singkat Sesi Sebelumnya (maks. 5 baris terakhir)
- #<...> — <tugas> — <DONE/BLOCKED> — commit `<hash>`
