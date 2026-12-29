# New Project Kit v14 — Product Requirements Document

- **Status:** Draft for review
- **Version:** 14 (planned)
- **Product:** OpenCode skill and reusable project-development workflow
- **Primary interaction model:** Adaptive Consultant
- **Scope:** Full project lifecycle, from idea through release and maintenance

## 1. Product vision

New Project Kit helps users turn an idea into a successful, maintainable product. It acts as an AI project consultant and development partner: it understands the intended outcome, helps shape requirements and technical decisions, prepares the project, guides implementation, verifies quality, and supports release and maintenance.

> The user explains what they want to achieve. New Project Kit helps determine the best way to achieve it and supports the work through completion.

The product is not merely a folder generator, prompt collection, or command executor. It is a model-agnostic workflow and project-intelligence layer for coding agents.

## 2. Problem statement

AI-assisted project work commonly suffers from:
- Requiring users to provide detailed specifications before receiving useful guidance.
- Asking generic or irrelevant questions instead of inferring what is already clear.
- Treating examples, hypotheticals, and demonstrations as real user projects.
- Selecting languages, frameworks, and infrastructure before understanding requirements.
- Installing unnecessary tools and dependencies.
- Losing alignment between the original product goal, the plan, and implementation.
- Completing requested tasks without evaluating whether they improve the product.
- Neglecting verification, UX, security, release readiness, and maintenance.
- Duplicating project context across long prompts and documentation.

## 3. Target users

- Non-technical users who want to build products with coding agents.
- Beginners who need understandable technical guidance.
- Developers who want a repeatable, efficient project workflow.
- Users of local, hosted, small, or large AI models.
- Individuals and teams building prototypes, internal tools, applications, games, websites, APIs, and other software.

## 4. Product goals

1. Let users begin with a short, informal description.
2. Infer project type, intent, constraints, and likely needs without over-questioning.
3. Ask only high-value, project-specific questions.
4. Recommend product, platform, technology, and architecture choices with reasons and trade-offs.
5. Minimize unnecessary software, downloads, dependencies, infrastructure, and process overhead.
6. Maintain a reliable source of truth for goals, decisions, tasks, and project state.
7. Guide implementation and evaluate work against the intended product outcome.
8. Apply relevant testing and quality checks throughout development.
9. Support iteration, release, and ongoing maintenance.
10. Adapt to available agent tools and model capability without assuming a specific provider.

## 5. Non-goals

- Guaranteeing that every project can be completed autonomously or without user input.
- Forcing every project into a predefined category or technology stack.
- Requiring multiple agents for every task.
- Requiring cloud services, containers, databases, or paid tools by default.
- Replacing the user's authority over product direction or consequential decisions.
- Treating a generated plan or passing automated tests as proof of overall product success.
- Making irreversible or externally visible changes without appropriate authorization.

## 6. Core product principles

### 6.1 Adaptive Consultant

Understand and analyze first. Ask only when an unknown could materially change the product, scope, platform, architecture, cost, risk, or next action. Give a recommendation with understandable reasoning rather than presenting unexplained technical choices.

### 6.2 Progressive discovery

Collect information incrementally. Do not use a fixed questionnaire. Use reasonable, clearly labeled assumptions for low-impact unknowns; ask about high-impact uncertainty.

### 6.3 Outcome-driven development

Optimize for the agreed product outcome, not literal task completion alone. Evaluate user requests against product goals, core user journeys, usability, architecture, reliability, and scope. If a request appears harmful, unnecessary, duplicative, or misaligned, explain why and offer a better alternative. The user retains final authority, subject to safety and authorization boundaries.

### 6.4 Requirement-driven technology

Choose the simplest sufficient platform, language, framework, data store, and architecture based on confirmed requirements and constraints. Do not select technology merely because it is popular or familiar.

### 6.5 Minimum necessary dependencies

Inspect the existing environment before recommending installations. Prefer built-in capabilities and lightweight options when sufficient. Explain why each dependency is needed and distinguish required, optional, deferred, and already-installed tools.

### 6.6 Continuous project intelligence

Maintain concise, current knowledge of goals, scope, decisions, architecture, progress, verification, risks, and next actions. Treat repository evidence as authoritative for implementation facts.

### 6.7 Quality over apparent completion

A task is complete only when its acceptance criteria and relevant verification are satisfied, or remaining gaps are explicitly reported and accepted. Never hide failed or unrun checks.

### 6.8 Model and tool agnostic

Do not assume model size, context window, reasoning mode, provider, sub-agent support, or shell capabilities. Inspect available tools and adapt task size, instructions, and verification.

### 6.9 User control and safe autonomy

Proceed autonomously for routine, reversible work within agreed scope. Ask before consequential, destructive, costly, privacy-sensitive, or externally visible actions. Never claim an action or verification that did not occur.

### 6.10 Examples are not authorization

Examples, sample prompts, hypothetical scenarios, quoted text, and demonstrations are not project requests by themselves. Do not start discovery or create project artifacts for an example unless the user explicitly says it is their actual project.

## 7. Project classification

The system must support multiple compatible profiles rather than forcing one exclusive type. Initial profiles:
- Game development.
- Store and e-commerce.
- Business and marketing website.
- Portfolio and content website.
- Web application and SaaS.
- Desktop application.
- Mobile application.
- Automation and developer tools.
- Backend, API, and integrations.
- Library, SDK, research, prototype, design, and other emerging types.

Classification is extensible. Each profile may define relevant product concerns, common capabilities, high-impact unknowns, risks, technology candidates, and quality checks.

Project type and delivery platform are separate dimensions. A game, store, or management system may target web, desktop, mobile, or multiple platforms.

Cross-cutting capabilities may include authentication, roles, payments, inventory, offline use, synchronization, multiplayer, analytics, AI, notifications, and integrations. Only relevant capabilities should be loaded or planned.

## 8. Adaptive Discovery requirements

The discovery process must:
1. Accept natural-language ideas and incomplete descriptions.
2. Detect whether the user is describing a real project, asking a general question, or giving an example.
3. Extract known goals, users, workflows, features, constraints, preferences, and delivery targets.
4. Classify primary and secondary project profiles with confidence.
5. Separate confirmed facts, inferred facts, assumptions, and unknowns.
6. Assess the impact of each material unknown.
7. Ask at most one primary question at a time by default.
8. Explain why a question matters when that is not self-evident.
9. Offer a recommended default and an easy "recommend for me / not sure" path.
10. Avoid asking for details that can be safely deferred.
11. Re-evaluate the project model after each answer.
12. Allow users to correct or override inferred information.
13. Stop discovery when there is enough information for the next safe and useful decision; do not require every field to be filled.

Discovery is iterative and can resume later. A partial plan is allowed when unknowns are explicitly recorded.

## 9. Planning and specification requirements

For projects that warrant formal planning, generate or maintain:
- Product brief / PRD: problem, users, outcomes, scope, requirements, non-goals, constraints, acceptance criteria, and risks.
- Project blueprint: platform, stack, architecture, data, integrations, UX direction, dependencies, roadmap, quality strategy, assumptions, and open decisions.
- Decision records for consequential technical and product choices.
- Roadmap with milestones, independently verifiable tasks, blockers, and progress.

Do not generate heavyweight documents for trivial tasks. Use concise plans for small projects and expand only when complexity or risk justifies it.

## 10. Technology and environment planning

Evaluate candidate technologies using requirement fit, complexity, performance, reliability, security, ecosystem, maintainability, portability, cost, and existing project constraints. Use current official documentation when version-sensitive facts materially affect the decision; otherwise label unverified versions.

Before installing:
- Inspect what is already available.
- Identify the minimum required setup.
- Explain the purpose and approximate impact of additions.
- Separate required, optional, and later-stage tools.
- Ask before large downloads, paid services, privileged changes, or system-wide modifications.

## 11. Full project lifecycle

### Phase 1 — Discovery and consultation
Understand intent, classify the project, identify constraints, evaluate product direction, and ask adaptive questions.

### Phase 2 — Planning and architecture
Define outcomes and scope, create requirements and acceptance criteria, select platform and stack, design architecture, identify risks, and plan milestones.

### Phase 3 — Initialization
Inspect the environment, create or adapt project structure, configure the minimum required tools, establish documentation, and verify a working foundation.

### Phase 4 — Development
Break work into coherent tasks, implement user-value slices, coordinate agents when useful, review changes, and keep project state current.

### Phase 5 — Testing and quality assurance
Apply risk- and project-specific unit, integration, contract, end-to-end, usability, accessibility, performance, security, and regression checks as relevant.

### Phase 6 — Iteration and improvement
Compare the product with intended outcomes, identify gaps, prioritize improvements, avoid feature bloat, and verify fixes.

### Phase 7 — Release and maintenance
Prepare packaging or deployment, documentation, backup and rollback where relevant, release checks, known issues, and maintenance guidance. External publication, deployment, tagging, or other consequential actions require appropriate authorization.

Phases are a lifecycle model, not a rigid waterfall. The workflow may revisit earlier phases when evidence or requirements change.

## 12. Project intelligence and documentation

Preserve the existing project-memory model where practical:
- `AGENTS.md`: stable project-specific agent rules and verified commands.
- `PROJECT.md`: goals, users, outcomes, scope, and constraints.
- `ROADMAP.md`: milestones, tasks, status, acceptance criteria, and blockers.
- `DECISIONS.md`: consequential decisions and rationale.
- `SESSION.md`: current state, recent checks, blockers, and next action.

Add more files only when complexity justifies the maintenance cost. Avoid duplicating detailed specifications or storing secrets and unnecessary personal data.

## 13. Agent orchestration

Use one accountable coordinator by default. Delegate only when tasks have clear boundaries, the environment supports delegation, and expected quality or throughput benefits exceed coordination overhead. The coordinator remains responsible for scope, integration, review, final verification, and reporting.

## 14. Quality requirements

Quality checks must be selected according to project type, changed behavior, risk, and release target. Evaluate product outcomes as well as implementation correctness. A checklist is not evidence; report exact commands, scenarios, and results.

## 15. Non-functional requirements

- Keep core instructions concise and load specialist profiles only when relevant.
- Minimize repeated repository scans and duplicated context.
- Support local and hosted models with varying capabilities.
- Preserve safe generator and installer behavior.
- Keep existing v13 capabilities unless a deliberate, documented change is approved.
- Make workflows understandable to non-technical users.
- Make assumptions and uncertainty visible.
- Keep routine tasks lightweight and high-risk work appropriately rigorous.
- Provide actionable, honest status and handoffs.

## 16. Acceptance criteria

v14 is acceptable when representative tests demonstrate that:
1. A short idea can start a useful consultation without a long intake form.
2. General discussion, examples, and hypotheticals are not mistaken for an actual project.
3. The classifier supports single and mixed project profiles.
4. Discovery asks relevant, high-impact questions and avoids redundant ones.
5. The system separates confirmed facts from inference and assumptions.
6. Platform and product category are treated as separate dimensions.
7. Technology recommendations include reasons, trade-offs, and viable alternatives where useful.
8. Dependency planning checks existing tools and avoids unnecessary installs.
9. Planning artifacts are proportional to project complexity.
10. The plan and implementation remain connected through project memory and acceptance criteria.
11. User requests are evaluated against product outcomes, with constructive alternatives when appropriate.
12. Implementation tasks include relevant verification and honest reporting.
13. The workflow supports iteration, release preparation, and maintenance.
14. Simple tasks do not trigger unnecessary planning, agent orchestration, or documentation.
15. The workflow adapts to actual model and tool capabilities.
16. Existing installer, generator, and v13 safety tests remain passing.

## 17. Delivery strategy

Develop v14 incrementally:
1. Baseline audit and behavior map of v13.
2. System design and test scenarios.
3. Adaptive discovery and example-intent safeguards.
4. Classification and modular project profiles.
5. Outcome-driven planning and specification artifacts.
6. Platform, technology, and dependency planning.
7. Lifecycle workflow and project intelligence integration.
8. Quality, agent orchestration, release, and maintenance improvements.
9. Cross-profile, model-efficiency, regression, and installer validation.

Each increment must have explicit acceptance criteria and verification. Do not bump the installable package version until installable files are changed and the relevant tests pass.
