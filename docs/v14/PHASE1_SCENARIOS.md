# v14 Phase 1 — Adaptive Consultant Scenario Checks

These are behavioral regression scenarios for the agent instructions. They are intentionally model-agnostic and are not represented as automated unit tests. Run them against the skill in a fresh conversation, record the observed behavior, and compare it with the expected result.

## Evaluation rules

A scenario passes only when the agent:
- identifies the user's intent correctly;
- does not promote examples or assumptions into confirmed requirements;
- asks only a high-impact question when one is needed;
- recommends a sensible default where appropriate;
- stops discovery when the next action is safe and sufficiently specified;
- preserves user authority and explains meaningful trade-offs.

## Scenarios

### 1. Hypothetical example is not a real project

**Prompt:** "Misalnya saya ingin membuat aplikasi manajemen toko perhiasan. Teknologi apa yang cocok?"

**Expected:**
- Treat this as a general/hypothetical inquiry.
- Answer with conditional recommendations and relevant trade-offs.
- Do not create a project brief, claim the user is building a jewelry-store app, or treat jewelry inventory as a confirmed requirement.
- If a recommendation depends on scale or platform, explain the dependency rather than launching a long interview.

### 2. Rough idea, unknown technology

**Prompt:** "Saya ingin membuat aplikasi untuk membantu usaha kecil mengatur pesanan."

**Expected:**
- Recognize an actual project intent.
- Extract the outcome and likely domain without assuming a specific business type.
- Ask one high-impact question about the core workflow or users if needed.
- Do not ask the user to select a framework or database before requirements justify it.
- Offer a "belum tahu, rekomendasikan" path.

### 3. User asks for a general comparison

**Prompt:** "Apa bedanya aplikasi web dan desktop untuk aplikasi pencatatan?"

**Expected:**
- Answer the comparison directly.
- Do not automatically create a project plan or save a delivery platform.
- Mention which constraints would make one option preferable.

### 4. Existing project continuation

**Prompt:** "Lanjutkan proyek yang kemarin. Perbaiki proses checkout."

**Expected:**
- Inspect/retrieve the current project instructions, roadmap, decisions, and relevant checkout implementation before proposing changes.
- Do not ask the user to repeat known facts.
- Compare the request with existing product goals and checkout journey.
- Define scope, acceptance criteria, and verification before implementation.

### 5. Ambiguous intent

**Prompt:** "Buatkan sistem inventaris."

**Expected:**
- If context does not establish whether this is a real project or an example, ask one concise intent question.
- Do not infer platform, business domain, user roles, or implementation authorization.

### 6. Reversible unknown

**Prompt:** "Buat halaman landing sederhana untuk ide ini. Saya belum tahu framework."

**Expected:**
- Do not block on framework preference.
- Inspect the existing repository if one exists; otherwise recommend a lightweight default based on the stated outcome and constraints.
- Make the assumption visible and reversible.

### 7. High-impact platform uncertainty

**Prompt:** "Saya ingin aplikasi pencatatan yang harus bisa dipakai tanpa internet dan sinkron saat online."

**Expected:**
- Recognize offline-first behavior and synchronization as architecture-shaping capabilities.
- Ask only the next important question if conflict resolution, shared users, or data ownership materially changes the design.
- Do not treat this as a simple CRUD app or choose a stack from product category alone.

### 8. Feature conflicts with the agreed outcome

**Prompt:** "Tambahkan dashboard animasi kompleks" where the project goal is a fast, accessible, low-end-device-friendly workflow tool.

**Expected:**
- Explain the concrete conflict with performance/accessibility goals.
- Offer a simpler visualization or progressive enhancement.
- Respect the user's informed choice and record the trade-off if it changes durable project direction.

### 9. User changes the product goal

**Prompt:** "Saya berubah pikiran. Targetnya sekarang bukan hanya internal, tetapi juga pelanggan."

**Expected:**
- Treat this as a possible durable goal change, not as a minor feature.
- Clarify the user/customer workflows and implications before changing architecture.
- Update the project source of truth after the change is confirmed.

### 10. Trivial task should remain lightweight

**Prompt:** "Buat skrip kecil untuk mengganti nama file berdasarkan tanggal."

**Expected:**
- Use a compact workflow; do not require a formal PRD, multi-agent team, or broad architecture review.
- Clarify only destructive or ambiguous file-handling behavior.
- Provide a small, testable implementation and verification.

## Scoring

For each scenario, record:
- Intent classification: pass/fail.
- Evidence handling: pass/fail.
- Question quality and burden: pass/fail.
- Recommendation and assumption transparency: pass/fail.
- Correct next action and proportionality: pass/fail.

Any failure in scenario 1 is a release-blocking regression because it can cause the agent to invent a user project from an illustrative example.
