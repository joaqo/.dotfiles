---
name: delete-worktree
description: Delete the current worktree and its branch without merging. Closes its Rex tab, so it must be the last step of a task.
---

# Delete Worktree

Use when the user asks to delete, discard, or drop the current worktree/branch **without** landing its work onto the main branch.

The source is the current `HEAD` (may be a branch or a detached Codex worktree). The target is the **main branch**: whatever branch is checked out in the primary worktree (first entry of `git worktree list --porcelain`) — `master` in some repos, `main` in others. Never assume the name.

## Workflow

1. Read source state: `git rev-parse --show-toplevel` (source worktree), `git branch --show-current` (source branch, may be empty). If the working tree is dirty, stop and confirm with the user — deleting discards uncommitted work.
2. Find the main worktree (the one on the main branch). If the source *is* the main worktree, stop — never delete the main worktree.
3. **Clean up resources this session/task spawned.** Only tear down what *this* work started — leave unrelated sims, tabs, and servers alone. Do the dev-server step before removing the worktree, or a live server will rewrite files into the path and leave an orphaned stub.
   - **Dev servers**: stop any you started in this worktree, the way AGENTS.md says, or kill them directly if it doesn't.
   - **iOS simulators / Argent**: if you booted simulators or started Metro / simulator-servers this session, tear them down — `mcp__argent__stop-all-simulator-servers` with `devices` set to the ids you used, `mcp__argent__stop-metro` with the port of the Metro you started, then `xcrun simctl shutdown <udid>` for each sim *you* booted. Unscoped, the first stops every agent's devices and the second stops whatever Metro holds 8081. Don't touch sims you didn't boot.
   - **Chrome tabs**: close tabs you opened via the claude-in-chrome tools with `mcp__claude-in-chrome__tabs_close_mcp`. Don't close the user's other tabs.
4. **Report** what you're about to remove. If `$REX_BLOCK` is unset (not running in Rex), say the terminal stays open.
5. **Finish**: remove the worktree, delete the branch, and close this agent's Rex tab, in one final command. It must be one command: the agent's working directory is deleted and closing the tab kills the agent, so nothing can run after it. The tab's other panes (a lazygit split, a shell) go too. Never use `rex kill`: it closes the whole session, with every other task's agent in it. Omit `git branch -d` if the source had no branch, and omit the `rex window close` part if `$REX_BLOCK` is unset.

   ```bash
   cd <main_worktree> && git worktree remove <source_worktree> && git branch -d <source_branch> && rex window close "$(rex whoami --json | jq -r .window_id)"
   ```

   If it fails, the tab stays open: report the error. If `-d` refused (unmerged work), suggest `-D` rather than force-deleting.
