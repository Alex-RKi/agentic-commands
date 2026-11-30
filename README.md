# agentic-commands

A portable, version-controlled collection of custom AI agent commands and workflows. Install them into any project once; they work as Agent Skills, and optionally as native slash commands for your tool.

## Quick setup

From the root of any project, run:

```bash
curl -fsSL https://raw.githubusercontent.com/Alex-RKi/agentic-commands/main/install.sh | bash
```

That installs every command into `.agents/skills/<name>/SKILL.md` — the open Agent Skills standard used by Codex, OpenCode, Kilo Code, and others.

To *also* generate native slash commands for a specific tool, pass `--tools`:

```bash
curl -fsSL https://raw.githubusercontent.com/Alex-RKi/agentic-commands/main/install.sh | bash -s -- --tools opencode,kilo bootstrap
```

Using a local clone instead? The same flags apply:

```bash
~/agentic-commands/install.sh --tools opencode,kilo bootstrap
```

## Flags

| Argument | Required | Description |
| --- | --- | --- |
| `--tools <list>` | No | Comma-separated tool names to generate native slash commands/workflows for — see [Tool values](#tool-values). Without it, only Agent Skills are installed. Spaces around commas are fine (`opencode, kilo`). |
| `<command> ...` | No | One or more command names to install — see [Command names](#command-names). With none, every command in `commands/` is installed. |
| `-h`, `--help` | No | Print usage, flags, supported tools, and examples, then exit without installing. |

Notes:
- Agent Skills are **always** installed, regardless of flags.
- `--tools` only *adds* tool-specific files on top of the skills install.
- Unknown tool values are skipped with a warning; an unknown command name is an error.
- In a `curl ... | bash` command, everything after `-s --` is passed to the installer.

## Reference

### Command names (partial installation)

Pass these as positional arguments to install only what you need.

| Value | What it does |
| --- | --- |
| `bootstrap` | Interviews you about a new project idea, then generates `AGENTS.md`, `docs/prd.md`, `docs/architecture.md`, and `docs/plan.md` before any code is written. |
| *(no argument)* | Installs all commands found in `commands/`. |

```bash
# Only 'bootstrap' — no other commands
curl -fsSL https://raw.githubusercontent.com/Alex-RKi/agentic-commands/main/install.sh | bash -s -- bootstrap
```

### Tool values (`--tools`)

Pass these to generate native command/workflow files alongside `.agents/skills/`.

| Value | Files created | Invoked as |
| --- | --- | --- |
| `opencode` | `.opencode/commands/<name>.md` | `/<name>` |
| `kilo` | `.kilo/commands/<name>.md` | `/<name>` |
| `claude` | `.claude/commands/<name>.md` | `/<name>` |
| `cursor` | `.cursor/commands/<name>.md` | `/<name>` |
| `roo` | `.roo/commands/<name>.md` | `/<name>` |
| `windsurf` | `.windsurf/workflows/<name>.md` | `/<name>` |
| `cline` | `.clinerules/workflows/<name>.md` | `/<name>` |
| Codex | *(no flag needed)* — uses `.agents/skills/<name>/SKILL.md` | `$<name>` |

Codex does **not** need a `--tools` value: it reads the default Agent Skills install directly.

## Local setup (optional)

If you prefer a local clone for offline use:

```bash
git clone https://github.com/Alex-RKi/agentic-commands.git ~/agentic-commands
chmod +x ~/agentic-commands/install.sh
```

Then run it inside any target project directory:

```bash
~/agentic-commands/install.sh --tools opencode,kilo bootstrap
```

## Adding new commands

1. Create a new markdown prompt file inside `commands/` (e.g. `commands/review.md`).
2. Commit and push to `Alex-RKi/agentic-commands`.
3. Both remote (`curl`) and local (`install.sh`) runs automatically pick up any new `.md` file in `commands/`.
