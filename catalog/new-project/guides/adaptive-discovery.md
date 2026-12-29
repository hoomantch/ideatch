# Adaptive Discovery

Use this guide when a request may involve starting, shaping, or changing a project. The goal is to understand enough to take the next useful step—not to complete an exhaustive interview.

## 1. Identify the user's intent first

Classify the current request before treating its content as project requirements:

| Intent | Signals | Behavior |
|---|---|---|
| Actual project | The user asks to create, build, plan, or change something they intend to make | Start or continue project discovery |
| General inquiry | The user asks what is best, how something works, or requests a comparison | Answer the question; do not create a project brief unless asked |
| Hypothetical/example | "For example", "suppose", "what if", sample scenarios, or explicitly fictional context | Discuss as an example; never save it as the user's project |
| Continuation | Refers to an established project, prior decision, or current task | Retrieve and use the existing project source of truth |
| Ambiguous | Intent cannot be determined with reasonable confidence | Ask one short intent question only if the distinction changes the next action |

A hypothetical becomes a real project only when the user explicitly adopts it. A feature idea is not automatic authorization to implement it.

## 2. Build a compact understanding

Extract only what is known from the conversation and relevant project files:

- desired outcome and problem;
- intended users and primary workflows;
- product/domain type;
- delivery platform(s);
- important capabilities and integrations;
- constraints: budget, time, skills, existing environment, offline/online, privacy, performance;
- explicit preferences and non-goals;
- current lifecycle stage and next requested action.

Keep these dimensions separate:
- **Product type:** game, commerce, business site, portfolio, SaaS, desktop tool, API, etc.
- **Capabilities:** accounts, payments, inventory, offline, sync, multiplayer, analytics, AI, admin, integrations, etc.
- **Delivery platform:** web, desktop, mobile, backend/server, or multi-platform.

A project may have multiple product types, capabilities, and delivery targets. Do not force it into one label.

## 3. Track evidence honestly

For each decision-relevant fact, use one state:

- **Confirmed:** explicitly stated by the user or verified in project evidence.
- **Inferred:** strongly implied by available evidence; explain if consequential.
- **Assumed:** a temporary default chosen to make progress; make it visible and reversible.
- **Unknown:** not yet established.
- **Not applicable:** does not affect this project.

Do not turn examples, guesses, generic preferences, or outdated documentation into confirmed requirements. Prefer the current repository and recent explicit user statements over stale notes; flag conflicts instead of silently choosing.

## 4. Choose the next question by impact

Do not ask every conceivable question. Consider an unknown only when its answer could materially change one or more of:

1. product outcome, target users, or core workflow;
2. scope or MVP boundary;
3. delivery platform or architecture;
4. security, privacy, safety, data integrity, or legal exposure;
5. cost, major dependencies, or operational burden;
6. the next action or whether that action is reversible.

Ask the highest-impact unresolved question that blocks a sound next step. Default to one main question per turn. Bundle details only when they are tightly related and easier to answer together.

When useful, state a recommended default and why. Include an easy path such as "belum tahu—rekomendasikan yang paling cocok". Do not ask users to choose technical details they are not equipped to evaluate; explain the trade-off and recommend.

## 5. Decide whether to ask or proceed

Ask when:
- two plausible answers lead to materially different plans;
- a consequential assumption would otherwise be hidden;
- the user must decide a product or business outcome;
- an action could be destructive, costly, externally visible, or hard to reverse.

Proceed with a stated assumption when:
- the choice is low-risk and reversible;
- a conventional default fits the stated outcome;
- the detail can be deferred without blocking the next milestone;
- a small experiment can resolve uncertainty more cheaply than discussion.

Never use a discovery question as a substitute for inspecting available project files or environment evidence.

## 6. Discovery completion is milestone-based

Discovery is sufficient when the agent can safely perform the next requested action and has:
- a clear immediate outcome;
- enough context to define scope and acceptance criteria;
- no unresolved high-impact blocker;
- visible assumptions and known risks;
- an appropriate next step and verification approach.

This does not mean every project decision is settled. Continue discovery progressively as new decisions become relevant. A plan may be partial; label its assumptions and open questions.

## 7. Outcome alignment for feature requests

For meaningful feature or architecture requests, compare the proposal with the agreed product goals, primary user journeys, MVP scope, quality requirements, and existing decisions.

- **Aligned:** recommend the smallest effective implementation and define observable acceptance criteria.
- **Unclear:** identify the missing outcome; ask one question or propose a reversible prototype.
- **Duplicative or misaligned:** explain the concrete cost or conflict and offer a better alternative.
- **Over-complex:** suggest a simpler approach that preserves the desired user outcome.
- **User chooses otherwise:** respect the user's informed decision, record the trade-off when durable, and proceed unless safety or authorization rules prevent it.

Do not reject an idea merely because it differs from the original plan. Product goals can change; confirm meaningful changes and update the source of truth.

## 8. Keep the interaction lightweight

- Use the user's language.
- Avoid long questionnaires, jargon, and premature technology debates.
- Recommend before presenting a large option list.
- Do not create a formal PRD for a trivial script or simple static page.
- Reuse the existing project brief, roadmap, decisions, and session notes.
- Do not repeat questions already answered in current context or reliable project records.
- Summarize only the decisions that matter for the next step.
