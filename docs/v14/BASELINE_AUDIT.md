# New Project Kit v14 — v13 Baseline Audit

- **Audited ref:** `main`
- **Audit type:** Documentation and repository structure review
- **Scope:** Skill entry point, current guides, project templates, catalog metadata, and test/workflow layout
- **Status:** Initial static audit; runtime behavior has not been independently executed in this audit

## 1. Executive summary

New Project Kit v13 already has a strong foundation for safe, adaptive project work. It includes proportional Quick / Standard / Critical workflows, risk and complexity classification, technology trade-off guidance, reusable project memory, task-level verification, quality assurance, project intelligence, agent orchestration, and continuous-improvement safeguards.

v14 should therefore be an incremental behavioral upgrade, not a rewrite.

The largest gaps against the v14 PRD are:
1. No explicit guard that distinguishes an actual project request from a general question, hypothetical, quoted prompt, or illustrative example.
2. Discovery guidance is adaptive in principle but does not define a repeatable method for ranking unknowns and selecting the single most valuable next question.
3. Classification and project profiles lack some user-facing product domains from the v14 taxonomy, especially e-commerce/business operations and portfolio/content sites; delivery target and cross-cutting capabilities are not modeled as clearly separate dimensions.
4. Outcome-driven development is implied by user intent and acceptance criteria but is not an explicit review step for evaluating whether requested features improve the product.
5. Dependency planning does not yet define a consistent inspect-first inventory and required/optional/deferred/already-installed decision model.
6. Lifecycle coverage is strongest through a verified first milestone; release exists, but iteration, release, and maintenance are not yet expressed as one continuous project lifecycle.
7. Existing automated tests focus on PowerShell installer/generator behavior; there is no visible scenario suite for natural-language discovery behavior.

## 2. Existing capabilities to preserve

| Capability | Existing implementation | Audit result |
|---|---|---|
| Proportional workflow | `SKILL.md` Quick / Standard / Critical | Strong; retain and clarify distinction from lifecycle phase |
| Project classification | `SKILL.md` and `guides/project-profiles.md` | Useful baseline; extend dimensions and profile coverage |
| Technology selection | `guides/architecture-review.md` | Strong decision criteria; connect to discovery and dependency planning |
| Project memory | PROJECT, ROADMAP, DECISIONS, SESSION, AGENTS templates | Strong; retain as canonical state sources |
| Project intelligence | `guides/project-intelligence.md` | Strong evidence-based repository exploration; align evidence labels |
| QA | `guides/quality-assurance.md` | Strong risk-based testing and honest reporting |
| Agent orchestration | `guides/agent-orchestration.md` | Strong coordinator/delegation model; retain optional delegation |
| Continuous improvement | `guides/continuous-improvement.md` | Strong approval and evidence safeguards |
| Model adaptation | Main skill and local-model guide | Good baseline; improve linkage to modular context loading |
| Installer/generator safety | Existing scripts and `tests/smoke.ps1` | Preserve; no need to change for discovery-only work |

## 3. Gap analysis by v14 requirement

### 3.1 Intent and example safeguard — missing / high priority

Current activation phrases focus on creating, starting, scaffolding, or initializing a project. The skill does not explicitly classify a message as:
- an actual request to create or continue a project;
- a general question about how to build something;
- an illustrative or hypothetical example;
- a continuation of an already established project.

**Risk:** An assistant-generated example can be mistaken for a real project request, causing the workflow to begin discovery for something the user never intended to build.

**Recommendation:** Add a short intent gate to the main skill before project creation or discovery. When intent is not actual or continuation, answer the question without initializing project state. If ambiguous, ask one concise clarification.

### 3.2 Adaptive question engine — partial / high priority

The current skill already says to ask only questions that block a good decision, offer defaults, and defer non-critical choices. However, it does not define:
- how to compare the impact of multiple unknowns;
- when an unknown can be assumed or deferred;
- how to choose the next best question;
- when discovery is complete enough to proceed;
- how to label confirmed, inferred, assumed, and unknown information.

**Recommendation:** Add a compact decision policy rather than a large questionnaire or scoring framework. Rank unknowns by immediate impact on product scope, platform, architecture, cost, risk, and the next safe action. Ask one high-value question by default.

### 3.3 Classification and profiles — partial / high priority

Current project classification includes application, website, API, game, automation, library, research, writing, design, or other. Existing profiles cover web application, backend/API, desktop, mobile, game, CLI/developer tools, automation/data pipeline, library/SDK, and research/prototype/design.

Missing or under-specified domains include e-commerce/store operations, business/marketing sites, portfolio/content sites, and mixed product types. Current profile guide includes delivery target but does not establish a clear independent model for product category, cross-cutting capabilities, and platform.

**Recommendation:** Evolve the current profile guide and split it only where modular loading provides a clear context benefit. Do not create a large profile file for every possible subtype immediately. Begin with a concise shared taxonomy and a few high-value modules.

### 3.4 Outcome-driven development — partial / high priority

Current principles preserve user requirements, define success criteria, separate MVP from out-of-scope work, and review diffs. The workflow does not explicitly require evaluating a requested feature against the agreed product outcome, user journey, usability, architecture, and complexity before implementation.

**Recommendation:** Add an outcome-alignment checkpoint to meaningful feature work. If a request is duplicative, misaligned, or disproportionately complex, explain the impact and offer an alternative. The user retains final authority after being informed.

### 3.5 Platform and technology advisor — partial / medium priority

The architecture review guide already contains a good comparison framework, hard-constraint handling, simple-architecture principle, validation spikes, and ADR format. The main gap is sequencing and integration: the skill does not explicitly require deriving platform and stack recommendations from the discovered product requirements before proposing implementation choices.

**Recommendation:** Reuse the current guide. Add a clear sequence: requirements and constraints → delivery target → technology shortlist → architecture → environment/dependencies.

### 3.6 Dependency and environment planner — partial / medium priority

The main skill discourages unnecessary dependencies, and the architecture guide prefers simple sufficient architectures. There is no consistent dependency inventory that distinguishes already installed, required, optional, and deferred tools, or an explicit inspect-before-install rule across the lifecycle.

**Recommendation:** Add a small dependency decision protocol. Do not build an installation manager or introduce dependencies to the skill itself. Ask before large downloads, paid services, elevated permissions, or system-wide changes.

### 3.7 Lifecycle and project intelligence — partial / medium priority

The current workflow guides users from project definition through a smallest end-to-end foundation and verified first milestone. Task cycle, project memory, completion, and release are already present. The memory templates capture goals, tasks, decisions, session handoff, and agent rules.

**Gap:** The lifecycle is not yet presented as a connected, iterative flow through development, continuous QA, improvement, release, and maintenance. The roadmap stage field already includes MAINTENANCE, which can be reused.

**Recommendation:** Connect existing task cycle, roadmap, QA, release, and continuous-improvement guides. Do not add a separate status database or duplicate the existing project documents.

### 3.8 Agent orchestration and model adaptation — strong / low priority

Existing guidance correctly defaults to one accountable coordinator, delegates only bounded work, requires integration review, and checks actual tool/model capability. Preserve this. v14 should improve when specialist guides are loaded, not make multiple agents mandatory.

### 3.9 Quality and release — strong / medium priority

QA guide already defines verification planning, test levels, risk-based expansion, independent review, and honest completion reporting. The main opportunity is stronger traceability from product outcomes and acceptance criteria to verification evidence, plus clearer maintenance guidance.

### 3.10 Natural-language behavior tests — missing / high priority

The visible test suite contains `tests/smoke.ps1` and a PowerShell GitHub Actions workflow. These protect installer/generator and script behavior, but the repository currently has no dedicated, machine-readable scenario suite for the skill's conversational decision rules.

**Recommendation:** Add a compact scenario matrix and expected behavior documentation first. Do not pretend prose-only skill behavior is covered by PowerShell smoke tests. Where feasible, add deterministic static checks for required instruction markers and link validation; keep model-judged behavior evaluations clearly distinguished from deterministic CI.

## 4. File-level reuse and change map

| Existing file | Recommended v14 treatment |
|---|---|
| `catalog/new-project/SKILL.md` | Extend carefully: intent gate, discovery decision rules, outcome-alignment checkpoint, lifecycle handoff; keep concise |
| `guides/project-profiles.md` | Evolve into shared taxonomy/profile index; add only high-value modular profiles |
| `guides/architecture-review.md` | Reuse; clarify platform-to-stack decision sequence |
| `guides/project-intelligence.md` | Reuse; align evidence labels and project-state freshness |
| `guides/quality-assurance.md` | Reuse; connect outcome/acceptance traceability and maintenance checks |
| `guides/agent-orchestration.md` | Preserve; load only when delegation is useful |
| `guides/continuous-improvement.md` | Reuse for iteration and evidence-led product improvement |
| `templates/PROJECT.md` | Minor additions only if needed for confirmed vs assumed facts or product outcomes |
| `templates/ROADMAP.md` | Reuse existing lifecycle stages, task acceptance criteria, verification log, and blockers |
| `templates/DECISIONS.md` | Reuse for consequential product and technical choices |
| `templates/SESSION.md` | Reuse for current state, verification, blockers, and next action |
| `catalog/index.json` | Update only when installable package files change |
| `scripts/new-project.ps1`, `install.ps1`, `tests/smoke.ps1` | No changes planned for discovery-only behavior; preserve existing safety coverage |

## 5. Recommended minimal v14 implementation scope

The first implementation increment should change only the main skill and the smallest necessary discovery guidance, plus focused tests or scenario documentation.

### First increment must deliver
1. Explicit real-project / general-inquiry / hypothetical-example / continuation intent distinction.
2. Example and quoted-text safeguard.
3. Compact project understanding and evidence labels.
4. Next-best-question selection and discovery exit conditions.
5. Clear separation between project category, capabilities, and delivery target.
6. Outcome-alignment checkpoint for meaningful feature requests.
7. Preserve Quick / Standard / Critical behavior.

### Defer from the first increment
- Splitting every profile into its own file.
- Rewriting all project templates.
- Adding new runtime tools or dependencies.
- Changing installer or generator behavior.
- Building a complex scoring engine.
- Requiring PRD generation for every project.
- Requiring multi-agent orchestration.
- Large catalog or technology encyclopedias.

## 6. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Main skill becomes too long | Keep only operating rules in SKILL.md; load specialist guidance on demand |
| Discovery becomes rigid or questionnaire-like | Use impact-based next-question selection, not fixed required fields |
| Over-classification causes wrong assumptions | Allow multiple profiles, low-confidence fallback, and user correction |
| Context cost increases | Split only where selective loading reduces irrelevant context; keep profiles concise |
| Existing v13 behavior regresses | Preserve current tests and review every installable file change |
| Behavior tests overstate model reliability | Separate deterministic checks from model-judged scenario evaluation |
| AI overrules user under "outcome-driven" policy | Require explanation and alternatives; preserve user authority |

## 7. Audit conclusion

v13 already contains most of the foundational engineering practices required by v14. The core work is to make the front-door consultation more intelligent and explicit, connect product outcomes to implementation decisions, and make the full lifecycle coherent without adding unnecessary machinery.

**Recommended next step:** implement Phase 1 as a focused change to the main skill and a compact discovery guide, after reviewing this audit and the v14 design PR. Keep profile expansion and broader lifecycle refinements as later, independently testable increments.
