# CATATAN KEPUTUSAN TEKNIS (DECISION LOG)

> Tulis **keputusan penting saja**: stack, arsitektur, library, skema data, perubahan lingkup.
> Tujuan: sesi chat baru tidak mengulang perdebatan yang sama, dan keputusan tidak hilang bersama chat.
> Satu keputusan = satu blok bernomor `K-001`, `K-002`, dst.

## Format

### K-001 — <Judul keputusan>
- **Tanggal**: <YYYY-MM-DD>
- **Status**: DITERIMA / DITOLAK / DITUNDA / DIGANTI OLEH K-xxx
- **Keputusan**: <apa yang diputuskan, 1–3 kalimat>
- **Alasan**: <mengapa>
- **Alternatif yang ditolak**: <opsi lain + alasan ditolak>
- **Konsekuensi**: <apa yang jadi lebih mudah / lebih sulit; apa yang harus diperhatikan nanti>

---

## Contoh (hapus setelah kamu punya keputusan sendiri)

### K-001 — Gunakan SQLite untuk MVP
- **Tanggal**: 2026-01-01
- **Status**: DITERIMA
- **Keputusan**: Data disimpan di satu file SQLite (`data/app.db`).
- **Alasan**: Tanpa server terpisah, cukup untuk satu pengguna, mudah dicadangkan (cukup salin file).
- **Alternatif yang ditolak**: PostgreSQL (terlalu berat untuk MVP), file JSON (rawan korup saat penulisan bersamaan).
- **Konsekuensi**: Jika nanti multi-pengguna bersamaan, perlu migrasi ke database server.

---

## Indeks Cepat
| ID | Tanggal | Keputusan | Status |
|----|---------|-----------|--------|
| K-001 | 2026-01-01 | SQLite untuk MVP | DITERIMA |
