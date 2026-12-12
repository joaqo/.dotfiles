---
name: launch-task
description: Start a new task (a fresh worktree with its own agent working on a prompt) on Joaquín's machine. Use when asked to launch, start, spin off, or hand off work as a new task.
---

# Launch a task

A task is a worktree in `~/worktrees` with an agent running in its own Rex session. Start one with:

```bash
task-manager launch [--project <name>] [--agent claude|codex] [--model <family>] [--no-worktree] "<prompt>"
```

- `--project`: run `task-manager launch` with no arguments to list them; `mellow` is the default.
- Omit `--agent` and `--model` to use Task Manager’s starred default. `--model sol` picks a family and infers the agent. Run `task-manager launch` to list families.
- `--agent claude` or `--agent codex` alone uses that agent’s own default model.
- `--no-worktree`: run in the project's main checkout. Refused if an agent is already live there.

It names the branch, creates the worktree, opens a Rex session in the background and prints the worktree path.

## The prompt

The new agent starts with no context, so the prompt must stand alone: the goal, what was already found (causes, file paths, IDs, log lines), what is decided and what is still open, and any constraints the user gave. For long prompts, write them to a file and pass `"$(cat <file>)"`.

## After launching

Tell the user the worktree path. Its Rex session `<s>` is named after the worktree folder (see `rex ls`; use the ID when two share a name):

- `rex capture -s <s> --trim`: what its terminal shows now.
- `rex send -s <s> "<message>" && rex send-key -s <s> enter`: send it a message.
- `agent transcript <id> --after <n> --wait`: wait until it has answered every message after `n`; exit 2 means it's asking something. Get `<id>` from `agent sessions --cwd-prefix <worktree>`, and `n` from the last line of `agent transcript <id> --limit 1` before you send.
- `rex kill <s>`: stop it. Only when the user asks.
