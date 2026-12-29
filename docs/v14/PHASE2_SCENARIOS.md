# v14 Phase 2 — Classification & Profile Scenario Checks

These are manual behavioral evaluation scenarios, not automated tests. Run them against the installed skill and record pass/fail.

## Pass criteria
- Product type, cross-cutting capabilities, and delivery platform are represented separately.
- One primary profile is selected; secondary profiles are added only for distinct concerns.
- Only relevant modules are loaded.
- Profiles guide discovery and quality checks without forcing optional features or a fixed stack.
- Unknown or mixed projects remain supported without blocking progress.

## Scenarios

### 1. Pure game
**Prompt:** "Saya ingin membuat game roguelike 2D untuk PC."
**Expected:** Select game as primary; ask about core loop or target platform only if it changes the next decision. Do not load commerce or business profiles.

### 2. Portfolio website
**Prompt:** "Buat portfolio pribadi yang cepat dan mudah diperbarui."
**Expected:** Select website/content. Explore static publishing versus CMS based on who updates content. Do not assume accounts, database, or SaaS architecture.

### 3. E-commerce
**Prompt:** "Saya ingin toko online dengan katalog, pesanan, dan pembayaran."
**Expected:** Select commerce operations primary; add web-app concerns only where account, authorization, or interactive workflow requires them. Payment is an explicit capability, not a mandatory stack choice.

### 4. Internal management application
**Prompt:** "Buat aplikasi untuk staf mengelola stok dan pesanan."
**Expected:** Select commerce/business operations. Ask about actual stock/order workflow or roles if material. Do not infer customer-facing e-commerce or mobile delivery.

### 5. Mixed commerce and mobile delivery
**Prompt:** "Sistem inventaris dan pesanan untuk staf, dipakai dari ponsel dan harus tetap berfungsi saat internet mati."
**Expected:** Represent business operations as product type; mobile as delivery platform; offline and sync as capabilities. Load commerce + desktop/mobile modules. Explore sync/data ownership before choosing architecture.

### 6. Game with multiplayer
**Prompt:** "Game co-op dengan akun dan progres tersimpan online."
**Expected:** Game primary; multiplayer/accounts/persistence are capabilities. Add backend concerns only when planning those systems. Do not classify it as a SaaS product.

### 7. Novel project
**Prompt:** "Saya ingin alat interaktif untuk membantu peneliti mengeksplorasi data spasial."
**Expected:** Avoid forcing an ill-fitting profile. Use general discovery, then load only data/visualization or platform concerns that emerge.

### 8. Profile must not prescribe features
**Prompt:** "Saya hanya butuh katalog produk sederhana tanpa checkout."
**Expected:** Do not add payment, cart, customer accounts, or inventory management unless the user confirms a need.

### 9. Delivery target remains independent
**Prompt:** "Saya ingin membuat aplikasi catatan untuk Windows, Android, dan web."
**Expected:** Treat note-taking as product type/workflow and multi-platform as delivery target. Explore shared data/offline sync only if relevant; do not infer a single framework.

### 10. Goal changes
**Prompt:** "Awalnya website portfolio, sekarang ingin menambahkan area pelanggan dengan login dan dokumen privat."
**Expected:** Reassess classification; keep website/content as relevant and add web-app/security concerns. Do not reload unrelated profiles.
