# Project Template

A template for long-running AI-assisted development projects with [Claude Code](https://claude.ai/claude-code).

Based on: **[Effective Harnesses for Long-Running Agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents)** (Anthropic Engineering)

## Quick Start

1. Clone this template for a new project:
   ```bash
   gh repo clone mchabanRM/project-template my-new-project
   cd my-new-project
   rm -rf .git
   git init
   ```

2. Update the placeholder values in:
   - `CLAUDE.md` - Project description, tech stack, architecture, key files
   - `features.json` - Define your feature list with steps
   - `claude-progress.txt` - Update project name and date

3. Customize the init script (`init.sh` or `init.bat`) for your tech stack

4. Create a GitHub repo and push:
   ```bash
   gh repo create my-new-project --private --source=. --push
   ```

5. Start your first session with Claude Code:
   ```bash
   claude
   ```

## Files

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Project-specific instructions and session protocol for Claude |
| `claude-progress.txt` | Session-to-session memory and progress log |
| `features.json` | Structured feature checklist with steps (JSON prevents overwriting) |
| `init.sh` | Unix/Mac environment startup script |
| `init.bat` | Windows environment startup script |

## How It Works

Each Claude Code session follows this pattern:

1. **Read context** - progress file, features list, git log
2. **Initialize** - run init script, verify environment works
3. **Report status** - summarize last session, identify next feature
4. **Work on ONE feature** - follow steps array, keep code production-ready
5. **Verify** - test the feature before marking it complete
6. **Commit and document** - push changes, update progress file

### Why JSON for features?

From the Anthropic article: *"the model is less likely to inappropriately change or overwrite JSON files"* compared to Markdown. The structured `steps` arrays give Claude a concrete checklist to work through, and the `passes` field prevents premature completion.

### Why a progress file?

Each new Claude Code session starts fresh with no memory. The progress file is the handoff document between sessions - like shift notes between engineers.

## Reference

- [Effective Harnesses for Long-Running Agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) - The Anthropic engineering blog post this template is based on
