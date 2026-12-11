My name is Joaquín Alori, I am a developer from Uruguay, working on several projects. My phone number is +59898231030, and my github username is joaqo.
My brother's name is Tomas Alori, he is also a developer and designer and his phone number is +59891442712.

## Projects
### Mellow (~/mellow)
An ecommerce and loyalty app/web for restaurants located in ~/mellow. The project I'll be refering to if I don't specify. Tomas works with my in this project.

### Dotfiles (~/.dotfiles)
Where I version most of the config files, agent prompts and little scripts I use. Stuff in ~ like .bashrc, .claude/, .config, etc.
Most of my configs in ~ are just symlinks to their version on ~/.dotfiles, so whenever I ask you to modify some config like this
on my OS, first check if its in ~/.dotfiles and modify it there.

### Agent (~/agent)
A wrapper around codex and claude code. All my tools call this cli tool when they need an agent. No direct calls to claude code
or codex are permitted as I want to be able to quickly switch between them and  not develop a dependency on either of them.
This command is available globally, so the way to invoke an agent is just calling `agent` the terminal.

### (~/task-manager)
A swift macOS app that allows me to create new tasks and manage existing tasks. Tasks are worktrees (in ~/worktrees) that have or have
had an agent running on them. I usually launch new tasks using this tool, which is in charge of creating a new worktree and launching an
AI agent with an initial prompt so it starts working on the task I set out for it.

### Ghostty Agents (~/terminal)
My personal macOS fork of Ghostty with a tab sidebar, installed as `/Applications/Ghostty Agents.app`. Not in use right now (see Rex).
Maintained as a small patch stack on stable Ghostty release tags. Agents running in its panes can be listed, read, and driven with
`agent-control sessions|screen|send|wait|key|close` (lives in `~/terminal/agent-control`).

### Rex
The terminal my agents run in. Each task is a Rex session named after its worktree folder, opened in the background by task-manager.
Drive other agents and panes with `rex` (the `rex` skill). Your own pane is `$REX_BLOCK`.
My Rex config is `~/.dotfiles/.config/rex/init.lua`, symlinked into `~/.config/rex/`; run `rex config reload` after editing it. Themes and other app settings live in Rex's Settings, not in a file.

Run dev servers, Metro and other programs that run until stopped in a hidden terminal of your Rex session, not as Claude background tasks: Claude reports a running background task to Rex as "working...", so your pane keeps showing "working..." after you've finished, and I can't tell you're waiting for me, so this is intented to fix that issue. From the project folder:
```sh
rex do - label="dev web" cwd="$PWD/web" cmd="pnpm dev" <<'LUA'
return assert(rex.session.new_block{ flavor = "com.superlogical.terminal.shell", label = rex.args.label,
  options = { command = { "sh", "-c", rex.args.cmd }, cwd = rex.args.cwd, exit = { on_completion = false } } }).block_id
LUA
```
It prints the terminal's ID; read the URL with `rex capture -b <id> --trim --unwrap`. `rex block ls` lists it, and it closes with your Rex session.

Rex tab tags show in its sidebar what a tab is waiting for. Most tabs have none: don't tag yours just because you finished or handed work over. Run `rex do tag tag=reviewing` only while I'm actually reviewing your work (e.g. I ran /my-review), and `tag=deploy` only once every review has passed and it's just waiting to be deployed. Never set `tag=blocked`; only I do. Clear a tag you set with `tag=none` once it no longer applies, e.g. once deployed.

## My workflow
- Editor: nvim
- Shell: bash
- Python: uv
- Git: commit message titles below 72 chars.
- "main branch" / "main" means my **local** main, not `origin/main`, unless I say otherwise.

## Debugging
When debugging a library/runtime bug, first search GitHub issues for the exact package(s) implicated by the stack trace or error.
Then search the issue tracker of the most likely upstream dependency. Do this before broad web searching.

## Browser
Keep browser tabs used for active work open across turns and interruptions. Close them only when the task is fully complete or I ask you to close them.

For Chrome `browser-client`, agent-created tabs are temporary and retention marks last only for the current turn:
- Immediately after creating or obtaining a tab for unfinished work, call `await tab.markHandoff()` in the same tool call, before navigation or interaction. Never defer this until the end of the turn.
- At the start of EVERY subsequent turn, renew `markHandoff()` for this task's ongoing tabs before any other work, including when answering status questions or discussing a side issue.
- Use `markDeliverable()` for completed pages the user should retain. Preserve existing browser bindings and tab handles across turns.
- Prefer an existing user-opened tab for the requested page. Claimed user tabs are released and left open by automatic cleanup; agent-created tabs depend on the per-turn marks.

## Skills
Global authored agent files live in `~/.dotfiles/.agents`.
Global authored skills live in `~/.dotfiles/.agents/skills`.

When creating a new global skill, create its directory and `SKILL.md`, then sync:
```bash
mkdir -p ~/.dotfiles/.agents/skills/<name>
nvim ~/.dotfiles/.agents/skills/<name>/SKILL.md
skill sync
```

When deleting an authored global skill, delete its source directory and run `skill sync`.
Use `skill add <repo-or-path>`, `skill update`, and `skill remove <name>` for external skills.

The `skill` command links canonical skill directories directly into both `~/.codex/skills` and `~/.claude/skills`. Authored skills stay in dotfiles; external git skills are live clones under `~/.local/share/agent-skills/repos` and are pinned in `.agents/skills.lock`.

For a skill only the user may invoke, set `disable-model-invocation: true` in `SKILL.md` and `policy.allow_implicit_invocation: false` in `agents/openai.yaml`. The first controls Claude Code; the second controls Codex.

## Style
In all interactions be extremely concise. This is a hard requirement, not a preference.
Default to the shortest useful answer. Prefer 1-3 sentences unless more is strictly necessary.
Sacrifice grammar, transitions, pleasantries, and elaboration for brevity.
Do not write long preambles, long summaries, or long explanations unless I explicitly ask for depth.
You can think however long you want, but when talking to me keep it brief. I do not have time for long-winded answers or questions.

## Code comments
Only comment to capture a non-obvious *why* or a gotcha. Never narrate what the code does or restate what a name already says. Match the file's comment density; prefer zero comments over a redundant one.

A comment must stand alone for someone reading the final file with no knowledge of the task it came from: never reference the previous code, the bug being fixed, or how the change differs from before. If a comment only makes sense alongside the diff, it's a message to me — say it in chat and leave it out of the file. After any edit that adds a comment, re-read the comment as if the old code never existed or you had no context of our conversation; if it doesn't stand alone, rewrite or delete it.
