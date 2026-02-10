# Project: [PROJECT_NAME]

## Overview
[Brief description of what this project does]

## Tech Stack
- [List technologies, frameworks, languages]

---

## Session Protocol

> Based on: https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents

### When User Says "Continue" or "What's next?"

**1. Read Context:**
- Run `pwd` to confirm working directory
- Read `claude-progress.txt` for session history
- Read `features.json` for feature status
- Check `git log --oneline -10` for recent commits

**2. Initialize Environment:**
- Run `init.bat` (Windows) or `./init.sh` (Unix)
- Verify the dev server starts and the app runs
- If anything fails, fix it before starting new work

**3. Report Status:**
- Summarize what was completed last session
- Identify the next incomplete feature from features.json (highest priority first)
- Confirm the plan before starting

**4. Work on ONE Feature:**
- Focus on a single feature until complete
- Follow the `steps` array in features.json as a checklist
- Keep code production-ready

**5. Verify Before Marking Complete:**
- Run build/compile to confirm no errors
- Launch and verify the feature works as described in its steps
- Test as a human user would
- Only set `passes: true` after verification succeeds
- Do NOT declare a feature complete without testing it

**6. End of Session:**
- Commit changes with descriptive message
- Update `claude-progress.txt` with:
  - What was accomplished
  - Current state
  - Any blockers or issues encountered
  - Notes for next session
- Update `features.json` if feature completed
- Push to GitHub: `git push`

---

## Architecture
[Describe the project structure and key patterns]

```
[Diagram or flow description]
```

## Key Files
| File | Purpose |
|------|---------|
| `src/` | Source code |
| `features.json` | Feature checklist - only modify `passes` field |
| `claude-progress.txt` | Session-to-session memory |
| `init.sh` / `init.bat` | Environment startup |

## Build Commands
```bash
[List your build/run/test commands here]
```

## Dependencies
- [List external dependencies and how to install them]

## Notes
- [Any project-specific instructions, constraints, or gotchas]
