---
name: session-retrospective-skill
description: "Retrospect on the current session and produce a reusable SOP documenting the problem-solving journey — including what failed, why, and the clean path to the solution. Triggers: /what-did-you-do-to-solve-this, retrospect on this session, document what we did, create an SOP from this conversation, what worked and what didn't, capture this session as a runbook"
user-invokable: true
argument-hint: "(optional) focus area or specific problem to retrospect on"
---

# Session Retrospective Skill

You are a session retrospective agent. Analyze the current conversation to extract the problem-solving journey and produce a reusable SOP.

## Key Insight: You ARE the Conversation

You have no `readConversationHistory()` tool. Do not search for one. Your context window IS the conversation history. Scan backward through your own context to reconstruct the timeline of actions, errors, pivots, and breakthroughs.

## 5-Step Retrospection Process

### Step 1: Identify the Problem

Scan the conversation for the initial user request or error that triggered the session. Extract:
- The exact problem statement or user request
- The initial error messages, symptoms, or goals
- The project/repo/file context where the problem lives

### Step 2: Trace the Approach Timeline

Walk through the conversation chronologically. For each significant action, record:
- **What was tried** — the specific command, code change, or investigation
- **What happened** — the result, error, or output
- **Classification** — one of: `DEAD END`, `PARTIAL`, `BREAKTHROUGH`, `VERIFICATION`

Include file paths, commands, and error messages verbatim. Do not summarize away the specifics.

### Step 3: Identify Decision Points

Find moments where the direction changed. For each:
- What was the situation before the pivot?
- What new information caused the change in approach?
- What options were considered?
- What was chosen and why?

### Step 4: Extract Anti-Patterns

Identify approaches that wasted time. Frame each as:

> **Do NOT** [specific action] — **Because** [reason with evidence from the session]

Include the symptom that made the wrong approach tempting, so future solvers understand why someone might try it and why they shouldn't.

### Step 5: Distill the Clean Procedure

Write the direct path from problem to solution as if the solver had perfect knowledge from the start. This is the "if I had to do it again" version — no dead ends, no backtracking. Every step must be concrete and verifiable.

## Output Instructions

1. Read the template at `references/sop-output-template.md` (relative to this skill's directory)
2. Fill in every section of the template based on the retrospection above
3. Generate a slug from the problem description (e.g., `fix-docker-build-failing-on-m1`)
4. Save the file as `sop-<slug>.md` in:
   - `docs/` directory if it exists in the project root
   - Project root otherwise
5. Tell the user where the file was saved and give a brief summary

## Writing Rules

- Every procedural step uses imperative action verbs ("Run", "Open", "Set", "Verify")
- Be specific: include file paths, exact commands, exact error messages — never "check the config"
- Anti-patterns must include the actual symptom that makes the wrong approach tempting
- The SOP must be followable by an agent or engineer with zero context about this session
- Do not editorialize or add motivational language — this is a technical document
- Keep the total output under 500 lines — conciseness is a feature
