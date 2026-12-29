# SESSION — <Project Name>

> Handoff between sessions. Rewrite this file at the end of every session; a new session must read it first.
> Do not pile up old notes — keep the current state plus a short history at the bottom.

## Last Session
- **Session**: #<...> · **Date**: <YYYY-MM-DD>
- **Task**: <ID> — <title from ROADMAP.md> · **Status**: DONE / IN PROGRESS / BLOCKED
- **Last commit**: `<hash>` — <message>
- **Model mode**: thinking / non-thinking · temperature <...>

## Session Results
- **Worked**: <...>
- **Not done / dropped**: <...>
- **Files changed**:
  | File | Short change |
  |------|--------------|
  | `<path/file>` | <...> |

## Last Verification (run after the last change)
| Command / method | Result (exit code + summary) |
|------------------|------------------------------|
| `<command>` | <PASS / FAIL — exit code ... — summary> |

## New Decisions
- <also write to DECISIONS.md if important, with ID K-xxx>

## Tried & Failed (do not repeat)
- <approach/fix> → <error/result>

## Remaining Issues
- <...>

## 3 Key Facts for the Next Session
1. <...>
2. <...>
3. <...>

## Next Steps
1. Read: `AGENTS.md`, `PROJECT.md`, `ROADMAP.md`, `DECISIONS.md`, `SESSION.md`.
2. Take the task: **<next ID> — <title>**.
3. Start from: <file/function/entry point>.
4. Do not repeat: <what already failed + its error>.

## Next Session Opener Prompt (copy-paste)
```
Read AGENTS.md, PROJECT.md, ROADMAP.md, DECISIONS.md, and SESSION.md.
Do not write code yet. Summarize the project state, the next task, and the files to read first.
Wait for my approval before changing any file.
```

## Short History (last 5 lines max)
- #<...> — <task> — <DONE/BLOCKED> — commit `<hash>`
