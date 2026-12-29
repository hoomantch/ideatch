# SESI — <Nama Proyek>

> Handoff antar sesi. Tulis ulang file ini di akhir setiap sesi; sesi baru wajib membacanya.
> Jangan menumpuk catatan lama — simpan kondisi terkini + riwayat singkat di bawah.

## Terakhir
- **Sesi**: #<...> · **Tanggal**: <YYYY-MM-DD>
- **Tugas**: <ID> — <judul dari ROADMAP.md> · **Status**: DONE / IN PROGRESS / BLOCKED
- **Commit terakhir**: `<hash>` — <pesan>
- **Mode model**: thinking / non-thinking · temperature <...>

## Hasil Sesi
- **Berhasil**: <...>
- **Belum / tidak jadi**: <...>
- **File diubah**:
  | File | Perubahan singkat |
  |------|-------------------|
  | `<path/file>` | <...> |

## Verifikasi Terakhir (dijalankan setelah perubahan terakhir)
| Perintah / cara | Hasil (exit code + ringkasan) |
|-----------------|-------------------------------|
| `<perintah>` | <LULUS / GAGAL — exit code ... — ringkasan> |

## Keputusan Baru
- <tulis juga ke KEPUTUSAN.md bila penting, dengan ID K-xxx>

## Sudah Dicoba & Gagal (jangan diulang)
- <pendekatan/perbaikan> → <error/hasil>

## Masalah Tersisa
- <...>

## 3 Fakta Terpenting untuk Sesi Berikutnya
1. <...>
2. <...>
3. <...>

## Langkah Berikutnya
1. Baca: `AGENTS.md`, `PROJECT.md`, `ROADMAP.md`, `KEPUTUSAN.md`, `SESI.md`.
2. Ambil tugas: **<ID berikutnya> — <judul>**.
3. Mulai dari: <file/fungsi/titik awal>.
4. Jangan ulangi: <hal yang sudah gagal + errornya>.

## Prompt Pembuka Sesi Berikutnya (salin-tempel)
```
Baca AGENTS.md, PROJECT.md, ROADMAP.md, KEPUTUSAN.md, dan SESI.md.
Jangan menulis kode dulu. Ringkas posisi proyek, tugas berikutnya, dan file yang perlu dibaca dulu.
Tunggu persetujuan saya sebelum mengubah file apa pun.
```

## Riwayat Singkat (maks. 5 baris terakhir)
- #<...> — <tugas> — <DONE/BLOCKED> — commit `<hash>`
