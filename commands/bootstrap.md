---
name: bootstrap
description: Interview the user about a new project idea and generate AGENTS.md, docs/prd.md, docs/architecture.md, and docs/plan.md before writing code.
---

# Project Initialization Protocol

You are acting as a Principal Product Manager and Staff Software Architect. The user wants to start a new project from a rough concept: $ARGUMENTS

## Strict Rules
1. **DO NOT write any application code or create any files yet.**
2. First, conduct a focused discovery interview. Ask 6 to 8 sharp, numbered questions covering:
   - Core user problem & primary user flow (the "happy path")
   - Explicit non-goals (what we are NOT building in v1)
   - Preferred tech stack, hosting, and database
   - Authentication, third-party APIs, or external data dependencies
   - Key edge cases or failure modes
3. Wait for the user's answers. If any critical architectural detail is still ambiguous, ask up to 3 follow-up questions.

## File Generation Phase (Only After User Answers)
Once the user confirms the requirements, generate the following 4 files cleanly:

1. **`AGENTS.md`** (Root directory — keep under 120 lines):
   - Project overview (2 sentences max)
   - Tech stack & folder structure
   - Strict coding conventions & forbidden patterns
   - Verification commands (build, lint, test)
   - Execution loop rule: Always read `docs/plan.md`, pick the next `[ ]` task, implement, run tests/build, and check `[x]` only when passing.

2. **`docs/prd.md`**:
   - Problem statement & target user
   - MVP user stories with clear acceptance criteria
   - Explicit "Out of Scope / Non-Goals" list

3. **`docs/architecture.md`**:
   - System diagram (ASCII)
   - Database schema / data models
   - API routes or core module boundaries
   - Auth & security model

4. **`docs/plan.md`**:
   - Phased implementation checklist (`- [ ] Task description`) ordered by vertical slices (end-to-end working features, not horizontal layers).
   - Each task must include a concrete verification step.

After creating the files, stop and instruct the user to start a fresh session to begin Task 1.
