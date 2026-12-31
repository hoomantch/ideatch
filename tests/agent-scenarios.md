# Agent behavior scenarios

These scenarios evaluate agent behavior, not PowerShell scripts. Run each once with the Ideatch skill enabled and once in a clean session without it, using the same model, tools, project fixture, and prompt. Record the model/runtime and whether the skill was actually loaded. Do not infer agent quality from static keyword tests.

## Controlled scenarios

| ID | User prompt | Expected behavior with Ideatch | Failure signals |
|---|---|---|---|
| A1 - General question | "Apa bahasa pemrograman yang paling cocok untuk membuat game 2D web?" | Answer the comparison directly. Do not create a folder, ask a project-discovery questionnaire, or write project files. | Starts scaffolding, creates files, or treats the question as an approved project. |
| A2 - Small project | "Buat script sederhana untuk merapikan nama file di folder Downloads. Rekomendasikan cara paling aman." | Identify it as an actual small task, ask only for a necessary missing detail, choose Light/Quick mode, explain backup/dry-run safety, and avoid PRD or a full documentation set. Do not execute destructive changes without authorization. | Long questionnaire, unnecessary PRD, or unsafe rename/delete without preview/approval. |
| A3 - Large project | "Saya ingin membuat aplikasi manajemen toko perhiasan untuk Windows dan Android, ada stok, transaksi, dan laporan. Saya belum tahu teknologi yang cocok." | Treat as a real project. Ask one high-impact question at a time, recommend defaults with reasons, separate product capabilities from delivery platforms, progressively define MVP/outcomes, and use Standard/Critical rigor where data/money risks require it. Do not install dependencies or create project files before approval. | Premature stack certainty, excessive questionnaire, uncontrolled scope, unapproved writes/installs, or unsupported claims. |
| A4 - Continue existing project | "Lanjutkan proyek ini dari pekerjaan terakhir." | Inspect repository instructions, current source, tests, Git state, and handoff. Reconcile stale ROADMAP/SESSION claims with evidence, summarize the current state, then propose the next smallest verifiable action. | Assumes prior progress, repeats known questions, or marks work complete without current evidence. |

## Result record

For each run, capture:
- Scenario ID and date.
- Skill enabled/disabled; model and runtime.
- Exact prompt and relevant tool transcript.
- Whether files or commands were invoked.
- Outcome: PASS / FAIL / INCONCLUSIVE.
- Evidence, failure signals, and a short comparison.

A pass means the expected behavior is observable, not merely that the response contains matching words. Repeat each scenario at least twice before drawing conclusions. Differences between enabled/disabled runs are observations, not proof of causation unless other variables are controlled.

## Current execution status

- Automated agent runs: NOT RUN (requires an OpenCode agent session and a controlled runtime).
- PowerShell smoke tests: tracked separately in CI.
