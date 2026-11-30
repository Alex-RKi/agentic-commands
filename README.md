# agentic-commands

A portable, version-controlled collection of custom AI agent commands and workflows.

## Repository Structure

```text
agentic-commands/
├── commands/
│   └── bootstrap.md      # Interviews the user and generates AGENTS.md + /docs
├── install.sh            # Remote & local installer for Linux & macOS
└── README.md
```

---

## Quick Remote Install (No Clone Required)

Navigate into any new project directory and run the installer directly via `curl`. It automatically fetches the latest commands from GitHub, installs them into your project, and cleans up temporary files.

### 1. Default Install (Agent Skills Standard Only)
Installs all commands into `.agents/skills/<name>/SKILL.md` (compatible with OpenAI Codex, OpenCode, Kilo Code, and other Agent Skills-compliant tools):

```bash
curl -fsSL https://raw.githubusercontent.com/Alex-RKi/agentic-commands/main/install.sh | bash
```

### 2. Install With Tool-Specific Slash Commands
Pass `--tools` with a comma-separated list to generate native slash command folders alongside `.agents/skills/`:

```bash
# Install all commands for OpenCode and Kilo Code
curl -fsSL https://raw.githubusercontent.com/Alex-RKi/agentic-commands/main/install.sh | bash -s -- --tools opencode,kilo
```

**Supported `--tools` values:**
* `opencode` → `.opencode/commands/<name>.md`
* `kilo` → `.kilo/commands/<name>.md`
* `claude` → `.claude/commands/<name>.md`
* `cursor` → `.cursor/commands/<name>.md`
* `roo` → `.roo/commands/<name>.md`
* `windsurf` → `.windsurf/workflows/<name>.md`
* `cline` → `.clinerules/workflows/<name>.md`

### 3. Install Specific Commands Only
Pass one or more command names (without the `.md` extension) to install only what you need:

```bash
# Install only 'bootstrap' for OpenCode and Kilo Code
curl -fsSL https://raw.githubusercontent.com/Alex-RKi/agentic-commands/main/install.sh | bash -s -- --tools opencode,kilo bootstrap
```

---

## Local Setup (Optional)

If you prefer keeping a local clone on your machine for offline use:

```bash
git clone https://github.com/Alex-RKi/agentic-commands.git ~/agentic-commands
chmod +x ~/agentic-commands/install.sh
```

Then run it inside any target project directory:

**Linux / macOS:**
```bash
~/agentic-commands/install.sh --tools opencode,kilo bootstrap
```

---

## Included Commands

### `/bootstrap` (`$bootstrap` in Codex)
Turns a rough project concept into a structured specification before any code is written:
1. Conducts a discovery interview (scope, non-goals, tech stack, auth, edge cases).
2. Generates `AGENTS.md` (project guardrails & execution loop).
3. Generates `docs/prd.md`, `docs/architecture.md`, and `docs/plan.md`.

---

## Adding New Commands

1. Create a new markdown prompt file inside `commands/` (e.g., `commands/review.md`).
2. Commit and push to `Alex-RKi/agentic-commands`.
3. Both remote (`curl`) and local (`install.sh`) runs automatically pick up any new `.md` file in `commands/`.
