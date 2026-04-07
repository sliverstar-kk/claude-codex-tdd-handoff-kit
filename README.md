# design-to-tdd-handoff-kit

Reusable collaboration kit for a two-agent workflow:

- Claude Code owns discovery, design, and implementation planning
- Codex owns implementation, strict TDD execution, and verification

This kit gives a repository a predictable design-to-implementation handoff with reusable prompts, folder conventions, and guardrail files.

## What It Installs

Into a target repository, this kit installs:

- `AGENTS.md` for Codex implementation rules
- `CLAUDE.md` for Claude design and planning rules
- `docs/ai-collaboration-playbook.md` for the shared workflow contract
- `docs/superpowers/` for specs and plans
- `docs/prompts/` for reusable Claude and Codex handoff prompts
- `scripts/start_claude_design.sh` to start a Claude design session
- `scripts/start_codex_impl.sh` to start a Codex implementation session
- `.gitignore` update for `.worktrees/`

## Workflow

1. Claude writes or updates a spec under `docs/superpowers/specs/`.
2. Claude writes or updates a plan under `docs/superpowers/plans/`.
3. Claude stops.
4. Codex reads the approved spec and plan.
5. Codex implements one slice at a time in strict RED-GREEN-REFACTOR order.

## Optional Superpowers Integration

This kit works on its own, but pairs well with [obra/superpowers](https://github.com/obra/superpowers):

- Claude can use Superpowers for brainstorming and planning.
- Codex can use Superpowers for TDD, worktrees, and plan execution.

## Install Into A Repository

From inside the kit repo:

```bash
./scripts/install.sh /path/to/your/repo
```

If you want the installer to also try wiring Codex and Claude to Superpowers:

```bash
./scripts/install.sh /path/to/your/repo --with-superpowers
```

## Recommended Branch Naming

- `claude/spec-*`
- `codex/impl-*`
- `integration/*`

## Repository Layout

```text
templates/
  AGENTS.md
  CLAUDE.md
  docs/
    ai-collaboration-playbook.md
    prompts/
    superpowers/
scripts/
  install.sh
```
