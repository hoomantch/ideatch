# Skill `buat-proyek` — Alur Pengembangan Proyek Ringkas

Skill OpenCode untuk membuat proyek baru dari template yang disimpan di GitHub.
Dioptimalkan untuk model lokal **Qwen3.5-35B-A3B 4-bit**: rencana dulu, tes gagal dulu,
bukti verifikasi segar, memori di file. Bisa dipakai untuk proyek apa pun.

## Isi Repo

| Path | Fungsi |
|------|--------|
| `catalog/buat-proyek/SKILL.md` | Definisi skill `buat-proyek` (dibaca OpenCode) |
| `catalog/buat-proyek/scripts/buat-proyek.ps1` | Pembuat folder proyek: unduh template GitHub → salin → ganti nama → git |
| `catalog/buat-proyek/templates/` | 5 template proyek + `gitignore.template` |
| `catalog/buat-proyek/source.txt` | URL GitHub sumber template (diisi setelah repo dibuat) |
| `catalog/index.json` | Katalog HTTP OpenCode (opsional, agar skill diunduh dari GitHub) |
| `install.ps1` | Memasang skill ke `~/.config/opencode/skills/buat-proyek` |
| `arsip/edisi-2/` | Edisi lengkap sebelumnya (ALUR, REFERENSI-QWEN, RISET, template lama) — referensi saja |

## File yang Dibuat di Proyek Baru (5 file + `.gitignore`)

| File | Isi |
|------|-----|
| `AGENTS.md` | Aturan agen: perintah proyek, alur wajib per tugas, batasan, kejujuran/verifikasi, komunikasi |
| `PROJECT.md` | Brief 1 halaman: masalah, pengguna, kriteria sukses, MVP (maks. 5 fitur + perilaku "Ketika … maka …"), di luar cakupan, stack, definisi selesai |
| `ROADMAP.md` | Papan tugas (kriteria terima + perintah verifikasi + status + commit) dan aturan ukuran tugas S |
| `KEPUTUSAN.md` | Catatan keputusan teknis & jawaban klarifikasi (K-001, dst.) |
| `SESI.md` | Handoff antar sesi: hasil, bukti verifikasi, yang sudah gagal, 3 fakta terpenting, langkah berikutnya |
| `.gitignore` | `.env`, dependensi, build, data lokal, OS/editor |

## Pasang Skill

1. (Disarankan) Pasang Git for Windows: https://git-scm.com/download/win lalu atur:
   ```powershell
   git config --global user.name "Nama Kamu"
   git config --global user.email "email@kamu"
   ```
2. Dari folder repo ini, jalankan:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install.ps1
   ```
   Skill terpasang di `~/.config/opencode/skills/buat-proyek` dan langsung terbaca OpenCode.
3. Pakai di OpenCode:
   - ketik permintaan biasa, mis. **"buat proyek baru bernama TokoOnline di D:\Projects"**, atau
   - panggil skill eksplisit: **`@buat-proyek`**.

Atau jalankan script langsung tanpa OpenCode:
```powershell
powershell -ExecutionPolicy Bypass -File "$HOME\.config\opencode\skills\buat-proyek\scripts\buat-proyek.ps1" -Nama "TokoOnline" -Lokasi "D:\Projects"
```
Opsi script: `-TanpaGit`, `-Force` (timpa template di folder yang sudah ada; `.gitignore` yang ada tidak ditimpa), `-Sumber "<url-atau-folder>"`.

## Taruh di GitHub & Unduh Template dari GitHub

Repo ini belum berisi URL GitHub (belum di-push). Setelah Anda membuat repo (mis. `alur-proyek`):

```powershell
# sekali saja: pasang Git + GitHub CLI, lalu login
winget install --id Git.Git -e
winget install --id GitHub.cli -e
gh auth login

# dari folder repo ini: buat repo publik + push
gh repo create alur-proyek --public --source . --push
```

Lalu atur URL sumber template (ganti `<USER>` dan `<REPO>`):

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -RepoUrl "https://raw.githubusercontent.com/<USER>/<REPO>/main/catalog/buat-proyek"
git add -A ; git commit -m "chore: atur sumber template GitHub" ; git push
```

Cara kerja pengunduhan saat skill dipanggil:
1. Script membaca `source.txt` → `GET <url>/templates/<file>` untuk 6 template.
2. Jika berhasil → template disimpan di `cache/templates/` lalu dipakai membuat proyek.
3. Jika gagal/offline → pakai cache terakhir; jika belum ada → pakai `templates/` lokal di folder skill.
4. `-Sumber` bisa menimpa URL kapan saja.

**Opsional — biar OpenCode sendiri yang mengunduh skill dari GitHub:** tambahkan ke `~/.config/opencode/opencode.json`:
```json
{
  "$schema": "https://opencode.ai/config.json",
  "skills": ["https://raw.githubusercontent.com/<USER>/<REPO>/main/catalog/"]
}
```
OpenCode mengambil `catalog/index.json` lalu file di `catalog/buat-proyek/...`. Setiap mengubah isi skill/template, **naikkan `version`** di `catalog/index.json` agar cache OpenCode diperbarui.

## Alur Kerja Singkat

`DEFINISI (PROJECT.md) → KEPUTUSAN → FONDASI (walking skeleton + perintah di AGENTS.md) → ROADMAP (tugas S) → SIKLUS TUGAS → REVIEW/RILIS`

Siklus satu tugas: **pilih → baca kode → rencana → setujui → tes GAGAL dulu → kode → verifikasi segar → commit → update ROADMAP/SESI/KEPUTUSAN**.

**Enam aturan inti:**
1. Satu tugas kecil = satu sesi chat; memori di file, bukan di chat.
2. Jelajahi kode dulu → rencana wajib file/fungsi persis → tunggu persetujuan manusia.
3. Tes/reproduksi GAGAL dulu sebelum kode; jangan ubah tes agar lulus.
4. "Selesai" hanya setelah verifikasi dijalankan ulang dan output + exit code diperiksa.
5. Error sama gagal 2x → berhenti, tulis hipotesis, minta arahan.
6. Akhiri sesi dengan `SESI.md`; mulai sesi baru dengan membacanya.

## Setelan Qwen Singkat

| Kebutuhan | Mode | Setelan |
|---|---|---|
| Coding presisi (default) | Thinking | temp 0.6 · top_p 0.95 · top_k 20 · min_p 0.0 · presence_penalty 0.0 |
| Edit mekanis (rename/format) | Non-thinking | temp 0.7 · top_p 0.8 |
| Konteks server | — | 32K–128K sesuai VRAM/RAM; max output 32K |
| Per tugas | — | target konteks 5–20K token; reset chat tiap ganti tugas |

Detail lengkap: `arsip/edisi-2/REFERENSI-QWEN.md`.

## Update & Troubleshooting

- Ubah template/skill di repo → naikkan `version` di `catalog/index.json` → push → jalankan `install.ps1 -RepoUrl "<url>"` di komputer ini (atau biarkan OpenCode menarik katalog HTTP).
- Skill tidak muncul di OpenCode: cek file ada di `~/.config/opencode/skills/buat-proyek/SKILL.md`; cek ID `buat-proyek`; jalankan `/reload` di OpenCode.
- Unduhan gagal: script otomatis memakai cache/lokal; cek URL di `source.txt` atau jalankan dengan `-Sumber`.
- Git belum ada: script tetap membuat proyek dan memberi peringatan; commit awal dilewati.
