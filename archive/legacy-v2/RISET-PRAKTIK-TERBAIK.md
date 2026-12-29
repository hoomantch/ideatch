# RISET & PRAKTIK TERBAIK OPEN SOURCE YANG DIADOPSI

> Dokumen ini menjelaskan **dasar riset** di balik Edisi 2 kit alur pengembangan.
> Tanggal riset: Desember 2026. Fokus: praktik yang terbukti/terkenal dari proyek open source & panduan resmi,
> lalu **diadaptasi** untuk keterbatasan model lokal Qwen3.5-35B-A3B 4-bit (~3B parameter aktif, satu GPU).

## Ringkasan Keputusan

Kit awal (Fase 0–8, memori file, tugas ukuran S, gate, eskalasi 2 percobaan) sudah benar arahnya.
Riset menemukan **7 celah** yang kemudian diperbaiki:

| Celah di kit awal | Praktik terbaik yang diadopsi | Wujud di kit sekarang |
|---|---|---|
| Tidak ada aturan tertinggi & batas wewenang AI | *Constitution* (Spec Kit) | `templates/KONSTITUSI.md` |
| Langsung rencana teknis tanpa spesifikasi perilaku & klarifikasi | *Specify → clarify* (Spec Kit); spec ringan per perubahan (OpenSpec) | `templates/SPESIFIKASI.md`, Prompt 3–4, Fase 2 |
| Berencana tanpa membaca kode dulu | *Explore → plan → code* (Anthropic) | Langkah 7.3, Prompt 10 |
| Rencana kurang spesifik (tanpa nama file/fungsi/tes) | *Writing plans* (Superpowers) | Standar rencana 7.4, Prompt 11 |
| Kode dulu, tes belakangan; bug ditambal coba-coba | *TDD* & *systematic debugging* (Superpowers) | 7.5, §11.6, §11.7, Prompt 12 & 14–16 |
| Klaim "selesai" tanpa bukti segar; verifier tidak objektif | *Verification before completion* (Superpowers); *no objective check, no loop* (loop engineering) | Hukum besi 7.7, Gate 5, §11.5 |
| Tidak cek kesesuaian hasil dengan kebutuhan; review di chat yang sama | *Converge / analyze* (Spec Kit); *evaluator–optimizer* (Anthropic) | Fase 6, Prompt 8 & 19, aturan chat baru |
| Konteks dikelola seadanya | *Context engineering*: context rot, kurasi, compaction, structured notes, just-in-time (Anthropic) | §11.1, `SESI.md` |
| `AGENTS.md` belum operasional (tanpa perintah persis) | Panduan `AGENTS.md`: singkat, perintah eksak, struktur, keamanan | `templates/AGENTS.md` |
| Aturan hanya ditulis di prompt | *Hooks / deterministic guardrails* (Anthropic) | Fase 3 item 3, §11.5 |

---

## Sumber yang Diadopsi

### 1. GitHub Spec Kit — Spec-Driven Development
- https://github.com/github/spec-kit
- https://github.com/github/spec-kit/blob/main/spec-driven.md
- https://github.github.com/spec-kit/

**Ide inti:** *constitution* (prinsip proyek sekali tulis) → *specify* (apa & mengapa, tanpa teknologi) → *clarify* (pertanyaan maksimal 5, berurutan, dengan usulan jawaban) → *plan* (bagaimana, riset, model data, kontrak) → *tasks* (daftar tugas terurut yang dapat dieksekusi) → *implement* → *converge* (audit hasil terhadap spesifikasi). Ada juga *analyze* (cek konsistensi lintas artefak) dan *checklist* (gerbang mutu).

**Diadopsi:** `KONSTITUSI.md`; `SPESIFIKASI.md` dengan skenario "Ketika … maka …" dan tabel Pertanyaan Terbuka; Prompt 4 (klarifikasi maks. 5 pertanyaan + usulan jawaban); Prompt 8 (analisa konsistensi); Prompt 19 (converge per slice); Gate 2/4/6.

**Disesuaikan / tidak diadopsi:** struktur folder berat per fitur (`specs/001-.../plan.md`, `data-model.md`, `contracts/`, `research.md`, `quickstart.md`) dan puluhan perintah slash. Untuk proyek kecil itu beban konteks yang tidak sepadan dengan model 3B-aktif; kita pakai **satu file spesifikasi ringan per fitur/slice** dan `KEPUTUSAN.md` sebagai penampung keputusan.

### 2. AGENTS.md — standar terbuka untuk instruksi agen
- https://agents.md/
- https://github.com/agentsmd/agents.md
- https://www.builder.io/blog/agents-md

**Ide inti:** "README untuk agen" — tempat tetap berisi perintah setup/build/test, gaya kode, struktur proyek, aturan keamanan. Ditulis untuk agen: imperatif, konkret, singkat; jangan menduplikasi README; *plausibility is not correctness* (kode yang tampak masuk akal belum tentu benar).

**Diadopsi:** `templates/AGENTS.md` disusun ulang: bagian 1 berisi perintah persis (Install/Jalankan/Tes/Lint — diisi di Fase 3), sumber kebenaran berurutan, alur wajib per tugas (termasuk jelajahi kode & tes gagal dulu), aturan bukti segar, keamanan. Detail panjang tinggal di dokumen rujukan (`ALUR-PENGEMBANGAN.md`, `KONSTITUSI.md`) agar file ini tetap pendek.

### 3. Anthropic — Best practices for Claude Code
- https://code.claude.com/docs/en/best-practices

**Ide inti:** alur **explore → plan → code → commit**; beri agen cara memverifikasi sendiri (tes/build/screenshot); jadikan verifikasi bagian dari permintaan; konfigurasi singkat dan konkret; aturan yang wajib selalu berlaku ditegakkan dengan *hooks* (deterministik), bukan hanya diingat model; kelola izin & rahasia; konteks dikelola dengan sadar.

**Diadopsi:** langkah "jelajahi kode dulu" (7.3), hukum bukti segar (7.7), guardrail deterministik + pembatasan izin (§11.5), perintah verifikasi dicatat di `AGENTS.md`, saran review di chat baru.

**Tidak diadopsi:** fitur spesifik Claude Code (auto mode, subagent paralel, skill) — kita buat netral alat.

### 4. Anthropic — Effective context engineering for AI agents
- https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents

**Ide inti:** *context rot* (kualitas turun saat konteks bertambah panjang); konteks adalah sumber daya terbatas → cari token bertanda tinggi secara minimal; *compaction* (ringkas & reset), *structured note-taking* (catatan di luar konteks), *sub-agent architectures* (konteks terisolasi untuk tugas berbeda), *just-in-time retrieval* (baca file saat dibutuhkan, bukan di awal semua).

**Diadopsi:** §11.1 (kurasi, just-in-time, catatan terstruktur `SESI.md`, kompaksi, isolasi sub-tugas), anggaran 5–20K token, `SESI.md` dengan 3 fakta terpenting. REFERENSI-QWEN §5 diperbarui.

**Disesuaikan:** sub-agen paralel tidak dianjurkan pada satu GPU lokal (berebut VRAM); dipakai berurutan dan hanya untuk riset/baca.

### 5. Anthropic — Building effective agents
- https://www.anthropic.com/engineering/building-effective-agents

**Ide inti:** mulai dari pola sederhana (prompt chaining, routing, parallelization, orchestrator-workers, **evaluator–optimizer**) sebelum framework berat; kesederhanaan & transparansi diutamakan; *agents* cocok untuk tugas terbuka, bukan langkah tetap.

**Diadopsi:** pola **evaluator–optimizer** diwujudkan sebagai aturan "reviewer di chat baru dengan diff + kriteria" (Prompt 17/19); Fase 6 terpisah dari Fase 5; tidak menambah kerangka multi-agen.

### 6. Superpowers (obra) — skill metodologi pengembangan untuk coding agent
- https://github.com/obra/superpowers
- `skills/writing-plans/SKILL.md`: rencana harus menyebut file persis, nama, signature, nilai dari spesifikasi, dan tes yang membuktikan tiap tugas; tugas berukuran kecil; DRY, YAGNI, TDD, commit sering.
- `skills/verification-before-completion/SKILL.md`: hukum besi "tidak ada klaim selesai tanpa bukti verifikasi segar"; identifikasi perintah → jalankan penuh → baca output → cocokkan → baru klaim.
- `skills/systematic-debugging/SKILL.md`: 4 fase investigasi akar penyebab sebelum perbaikan; anti-pola menambal gejala.
- `skills/test-driven-development/SKILL.md`: tulis tes gagal dulu, lihat gagal, kode minimal, lihat lulus, refactor; jangan menyesuaikan tes dengan kode.

**Diadopsi:** standar rencana 7.4 & Prompt 11; hukum bukti segar 7.7; §11.6 debugging sistematis; §11.7 TDD & tes regresi; Prompt 12 & 16; Gate 5.

**Disesuaikan:** TDD berlaku untuk perilaku baru & bug, dengan pengecualian wajar (prototipe/spike, teks/konfigurasi, UI statis) atas izin manusia — tidak dogmatis untuk semua file.

### 7. BMAD-METHOD (open source, MIT)
- https://github.com/bmad-code-org/BMAD-METHOD

**Ide inti:** "Agile AI-Driven Development" — keputusan eksplisit, konteks dibawa maju, proses menyesuaikan ukuran pekerjaan; *stories* hiper-detail berisi konteks lengkap, kriteria terima, dan panduan arsitektur; peran agen (analis, PM, arsitek, SM, dev, QA).

**Diadopsi:** tiap tugas harus mandiri (kriteria terima + konteks + verifikasi + rujukan keputusan); `KEPUTUSAN.md` sebagai ADR-lite; proses menyesuaikan skala proyek.

**Tidak diadopsi:** hierarki peran multi-agen penuh — terlalu berat untuk satu GPU lokal dan model 3B-aktif; limiter konteks lebih berharga daripada seremoni peran.

### 8. OpenSpec (Fission-AI)
- https://github.com/Fission-AI/openspec

**Ide inti:** lapisan spesifikasi ringan sebelum kode; setiap perubahan punya usulan, spesifikasi (delta), desain, dan tugas.

**Diadopsi:** ide "setujui dulu apa yang dibangun sebelum menulis kode" dalam bentuk paling ringan: satu file `SPESIFIKASI.md` (skenario + kasus tepi + pertanyaan terbuka) yang menjadi rujukan tugas & audit. Tidak menambah struktur folder per perubahan.

### 9. HumanLayer — 12-Factor Agents
- https://github.com/humanlayer/12-factor-agents

**Ide inti (yang relevan):** *own your context window* (kurasi apa yang masuk, jangan sekadar append); *small, focused agents* (tugas 3–10 langkah, jika lebih → pecah); human-in-the-loop sebagai operasi kelas satu; kontrol alur di kode/harness, bukan diserahkan penuh ke LLM.

**Diadopsi:** kurasi konteks; batas ≤ 10 langkah rencana; persetujuan manusia sebelum menulis file; gate & tangga eskalasi sebagai kontrol di luar model.

### 10. Loop engineering untuk LLM lokal & pengalaman harness lokal
- https://llmconfigurator.com/en/guides/coding-agents/loop-engineering-local-llm
- https://appbuilder.sh/blog/small-local-models-coding-agent
- https://blog.aibriefing.dev/en/small-coding
- https://sebastianraschka.com/blog/2026/using-local-coding-agents.html

**Ide inti:** pada model lokal (termasuk Qwen3.5 9B–35B), yang menentukan keberhasilan bukan sekadar ukuran model, melainkan **loop di sekitarnya**: verifier deterministik (tes/build/type-check), batas iterasi, reset konteks bersih, konteks yang dipangkas, izin yang dibatasi, dan eskalasi ke manusia/model lebih besar saat mentok. "Tidak ada pengecekan objektif, tidak ada loop." Model kecil cenderung berhenti terlalu cepat atau mengklaim sukses tanpa bukti.

**Diadopsi:** hukum bukti segar; verifier objektif wajib; batas 2 percobaan; reset konteks; pembatasan izin & konteks; Fase 0/3 menekankan satu perintah verifikasi.

### 11. Model & mesin inferensi
- https://huggingface.co/Qwen/Qwen3.5-35B-A3B
- https://unsloth.ai/docs/models/qwen3.5

**Diadopsi:** seluruh isi `REFERENSI-QWEN.md` (profil MoE 35B/3B aktif, sampling per mode, thinking on/off, llama.cpp, catatan chat template & kuantisasi).

---

## Yang Sengaja Tidak Diadopsi (dan Alasannya)

| Praktik | Mengapa tidak dipakai (apa adanya) |
|---|---|
| Multi-agen penuh dengan banyak peran (PM, arsitek, SM, QA, dev) | Beban konteks & koordinasi besar; pada satu GPU lokal sub-agen bersaing sumber daya; model 3B-aktif lebih terbantu oleh tugas kecil + verifier |
| Struktur dokumen berat per fitur (Spec Kit lengkap) | Menambah puluhan file & token yang harus dibaca tiap sesi; versi ringan (`SPESIFIKASI.md` + `KEPUTUSAN.md`) sudah menutup kebutuhan |
| TDD tanpa pengecualian untuk semua perubahan | Tidak praktis untuk prototipe/spike, teks, konfigurasi, UI statis; kit memakai TDD untuk perilaku & bug dengan pengecualian tercatat |
| "Isi 256K context supaya lengkap" | Bertentangan dengan bukti *context rot* dan pengalaman model 3B-aktif; anggaran tetap 5–20K per tugas |
| Auto-approve semua perintah / hook yang menulis otomatis tanpa tinjauan | Risiko keamanan & perubahan di luar cakupan; hook dipakai untuk memeriksa (format/lint/tes), bukan mengubah kode sembarangan |
| Framework agent berat (LangGraph dsb.) | Tidak perlu untuk alur berbasis file & chat/agent yang sudah ada |

---

## Cara Memeriksa Ulang Kit Ini Nanti

1. Setelah 2–3 proyek nyata, lihat `SESI.md`/`ROADMAP.md`: di mana alur paling sering macet? (spesifikasi terlalu berat? terlalu ringan? gate terlalu banyak?)
2. Perbarui `templates/` dan `ALUR-PENGEMBANGAN.md` bila ada praktik baru yang terbukti; catat di dokumen ini.
3. Jangan menambah aturan yang tidak bisa ditegakkan/diperiksa — aturan yang tidak punya gate/verifier cenderung diabaikan model lokal.
