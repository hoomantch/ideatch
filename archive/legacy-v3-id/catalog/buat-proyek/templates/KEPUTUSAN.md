# KEPUTUSAN — <Nama Proyek>

> Catat keputusan penting (stack, arsitektur, library, skema data, jawaban klarifikasi) agar tidak diulang di chat baru.
> Satu keputusan = satu blok `K-001`, `K-002`, dst.

## Format
### K-001 — <Judul keputusan>
- **Tanggal**: <YYYY-MM-DD>
- **Status**: DITERIMA / DITOLAK / DITUNDA / DIGANTI K-xxx
- **Keputusan**: <apa yang diputuskan, 1–3 kalimat>
- **Alasan**: <mengapa>
- **Alternatif ditolak**: <opsi lain + alasan>
- **Konsekuensi**: <yang jadi lebih mudah/sulit; hal yang harus diperhatikan>

---

## Contoh (hapus setelah punya keputusan sendiri)
### K-001 — Gunakan SQLite untuk MVP
- **Tanggal**: 2026-01-01
- **Status**: DITERIMA
- **Keputusan**: Data disimpan di satu file SQLite (`data/app.db`).
- **Alasan**: Tanpa server terpisah, cukup untuk satu pengguna, mudah dicadangkan.
- **Alternatif ditolak**: PostgreSQL (terlalu berat), file JSON (rawan korup).
- **Konsekuensi**: Perlu migrasi bila nanti multi-pengguna bersamaan.

---

## Indeks Cepat
| ID | Tanggal | Keputusan | Status |
|----|---------|-----------|--------|
| K-001 | 2026-01-01 | SQLite untuk MVP | DITERIMA |
