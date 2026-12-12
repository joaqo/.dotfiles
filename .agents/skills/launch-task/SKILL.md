---
name: launch-task
description: Start a new task (a fresh worktree with its own agent working on a prompt) on Joaquín's machine. Use when asked to launch, start, spin off, or hand off work as a new task.
---

# Launch a task

A task is a worktree in `~/worktrees` with an agent running in its own tab of the project's Rex session. Start one with:

```bash
task-manager launch [--project <name>] [--agent claude|codex] [--model <family>] [--no-worktree] "<prompt>"
```

- `--project`: run `task-manager launch` with no arguments to list them; `mellow` is the default.
- Omit `--agent` and `--model` to use Task Manager’s starred default. `--model sol` picks a family and infers the agent. Run `task-manager launch` to list families.
- `--agent claude` or `--agent codex` alone uses that agent’s own default model.
- `--no-worktree`: run in the project's main checkout. Refused if an agent is already live there.

It names the branch, creates the worktree, opens a Rex tab in the background, then prints the worktree path and the ID of the agent's pane.

## The prompt

The new agent starts with no context, so the prompt must stand alone: the goal, what was already found (causes, file paths, IDs, log lines), what is decided and what is still open, and any constraints the user gave. For long prompts, write them to a file and pass `"$(cat <file>)"`.

## After launching

Tell the user the worktree path. With the pane ID as `$P`:

- `rex capture -s $P -b $P --trim`: what its terminal shows now.
- `rex send -s $P -b $P "<message>" && rex send-key -s $P -b $P enter`: send it a message.
- `agent transcript <id> --after <n> --wait`: wait until it has answered every message after `n`; exit 2 means it's asking something. Get `<id>` from `agent sessions --cwd-prefix <worktree>`, and `n` from the last line of `agent transcript <id> --limit 1` before you send.
- `rex block close -s $P $P`: stop it. Only when the user asks.
