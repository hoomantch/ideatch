# SPESIFIKASI PERILAKU — <Nama Fitur / Slice>

> Diisi di **Fase 2** untuk setiap fitur/slice yang perilakunya tidak sepele.
> Proyek kecil: satu file ini boleh memuat beberapa fitur (satu bagian per fitur).
> Proyek besar: salin file ini per fitur ke folder `spesifikasi/`.
> Aturan: tulis **APA yang harus terjadi**, BUKAN **BAGAIMANA** (tanpa nama fungsi, library, atau teknologi).
> Status baru boleh **SIAP** jika tabel "Pertanyaan Terbuka" sudah kosong / terjawab semua.

## Identitas
- **Fitur / Slice**: <F-id / S-id>
- **Rujukan**: `PROJECT.md` → <F-id>; `ROADMAP.md` → <S-id>
- **Status**: DRAFT / SIAP
- **Terakhir diperbarui**: <YYYY-MM-DD>

## Tujuan & Nilai
<Untuk siapa, masalah apa, hasil yang diharapkan — 1–3 kalimat.>

## Aktor & Kondisi Awal
- **Aktor**: <pengguna / admin / sistem lain>
- **Prasyarat**: <data/keadaan yang harus sudah ada sebelum fitur dipakai>

## Skenario Perilaku (format: Ketika … maka …)

### Skenario 1 — <jalur utama / jalur bahagia>
- **Ketika** <aksi atau kondisi>
- **Maka** <hasil yang bisa diamati pengguna/penguji>
- **Contoh**: input `<...>` → output `<...>`

### Skenario 2 — <jalur alternatif / kasus tepi>
- **Ketika** <kondisi>
- **Maka** <hasil yang diharapkan>
- **Contoh**: input `<...>` → output `<...>`

### Skenario 3 — <kesalahan / input tidak valid>
- **Ketika** <kondisi tidak normal>
- **Maka** <pesan/keadaan yang diharapkan; data tetap aman, tidak ada efek samping>

## Kasus Tepi & Kesalahan yang Wajib Ditangani
- [ ] Input kosong / tidak valid: <...>
- [ ] Nilai batas (minimal, maksimal, nol, sangat besar): <...>
- [ ] Data ganda / tidak ditemukan: <...>
- [ ] Gagal jaringan / file / izin: <...>
- [ ] <lainnya>

## Batasan Non-Fungsional
- **Performa**: <...>
- **Keamanan / privasi**: <...>
- **Kompatibilitas**: <...>

## Di Luar Cakupan Fitur Ini
- <...>

## Pertanyaan Terbuka (harus kosong sebelum status SIAP)
| # | Pertanyaan | Jawaban / keputusan |
|---|-----------|---------------------|
| 1 | <...> | <...> |

## Kriteria Terima Ringkas (salin ke `ROADMAP.md`)
- [ ] <Skenario 1 terbukti>
- [ ] <Skenario 2 terbukti>
- [ ] <Skenario 3 terbukti>
