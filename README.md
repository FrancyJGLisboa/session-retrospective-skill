# Session Retrospective Skill

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill that retrospects on your current session and produces a reusable **Standard Operating Procedure (SOP)** documenting the problem-solving journey — including what failed, why, and the clean path to the solution.

## Why

AI CLI agents take winding paths to solve problems — dead ends, course corrections, breakthroughs. But there's no way to capture that journey as reusable knowledge. This skill lets you invoke `/what-did-you-do-to-solve-this` at any point in a session, and Claude will produce a structured SOP from the conversation.

## Install

```bash
claude skill install --from https://github.com/FrancyJGLisboa/session-retrospective-skill.git
```

Or clone directly into your skills directory:

```bash
git clone https://github.com/FrancyJGLisboa/session-retrospective-skill.git \
  ~/.claude/skills/session-retrospective-skill
```

## Usage

Work through a non-trivial task in Claude Code (fix a bug, add a feature, debug an issue), then invoke:

```
/what-did-you-do-to-solve-this
```

Other trigger phrases:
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

## How It Works

No scripts, no external tools. The skill is pure introspection — Claude scans its own context window to reconstruct the timeline of actions, errors, pivots, and breakthroughs, then distills them into a structured SOP.

## License

MIT
