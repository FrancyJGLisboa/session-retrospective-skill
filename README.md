# Session Retrospective Skill

An AI coding agent skill that retrospects on your current session and produces a reusable **Standard Operating Procedure (SOP)** documenting the problem-solving journey — including what failed, why, and the clean path to the solution.

Works with **Claude Code** and **GitHub Copilot** (VS Code / CLI).

## Why

AI coding agents take winding paths to solve problems — dead ends, course corrections, breakthroughs. But there's no way to capture that journey as reusable knowledge. This skill lets you invoke a retrospective at any point in a session, and your agent will produce a structured SOP from the conversation.

## Install

### Quick Install (all platforms)

```bash
git clone https://github.com/FrancyJGLisboa/session-retrospective-skill.git
cd session-retrospective-skill
chmod +x install.sh
./install.sh          # installs for all detected tools
./install.sh claude   # Claude Code only
./install.sh copilot  # GitHub Copilot only
```

### Claude Code

```bash
claude skill install --from https://github.com/FrancyJGLisboa/session-retrospective-skill.git
```

Or clone directly:

```bash
git clone https://github.com/FrancyJGLisboa/session-retrospective-skill.git \
  ~/.claude/skills/session-retrospective-skill
```

### GitHub Copilot (VS Code)

Copy the prompt file and its references into your project:

```bash
mkdir -p .github/prompts/references
curl -o .github/prompts/what-did-you-do-to-solve-this.prompt.md \
  https://raw.githubusercontent.com/FrancyJGLisboa/session-retrospective-skill/main/copilot/what-did-you-do-to-solve-this.prompt.md
curl -o .github/prompts/references/sop-output-template.md \
  https://raw.githubusercontent.com/FrancyJGLisboa/session-retrospective-skill/main/copilot/references/sop-output-template.md
```

Then in VS Code Copilot Chat, reference it with `#what-did-you-do-to-solve-this`.

## Usage

Work through a non-trivial task (fix a bug, add a feature, debug an issue), then:

| Tool | How to invoke |
|---|---|
| **Claude Code** | Type `/what-did-you-do-to-solve-this` |
| **Copilot Chat (VS Code)** | Type `#what-did-you-do-to-solve-this` in chat, then ask "retrospect on this session" |

Other trigger phrases (Claude Code):
- "retrospect on this session"
- "document what we did"
- "create an SOP from this conversation"
- "what worked and what didn't"
- "capture this session as a runbook"

## What It Produces

A markdown SOP file (`sop-<slugified-problem>.md`) saved to your project's `docs/` directory (or project root), containing:

| Section | Purpose |
|---|---|
| **TL;DR** | One sentence: problem + what solved it |
| **Problem Statement** | What, where, symptoms (exact errors), environment |
| **Approaches Attempted** | Each attempt with outcome (FAILED/PARTIAL/SUCCEEDED) and evidence |
| **Decision Points & Rationale** | Key pivots: situation, options, decision, reasoning |
| **Anti-Patterns** | "Do NOT X — Because Y" warnings with context |
| **Step-by-Step Procedure** | The clean path from problem to solution, with verify checks |
| **Definition of Done** | Checklist of success criteria |
| **Lessons Learned** | Generalizable principles beyond the specific problem |

## Repo Structure

```
session-retrospective-skill/
├── SKILL.md                                        # Claude Code skill
├── references/
│   └── sop-output-template.md                      # SOP template (shared)
├── copilot/
│   ├── what-did-you-do-to-solve-this.prompt.md     # GitHub Copilot prompt file
│   └── references/
│       └── sop-output-template.md                  # SOP template (for Copilot)
├── install.sh                                      # Cross-platform installer
└── README.md
```

## How It Works

No scripts, no external tools. The skill is pure introspection — the agent scans its own context window to reconstruct the timeline of actions, errors, pivots, and breakthroughs, then distills them into a structured SOP.

## License

MIT
