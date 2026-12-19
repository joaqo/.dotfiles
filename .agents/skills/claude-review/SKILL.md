---
name: claude-review
description: Get a verified Claude Opus review of uncommitted changes and report only what you'd change and why. Use only when the user or another skill asks for it.
---

## Steps

1. **Run Claude with verified Opus** from the current working directory.

   ```bash
   bash ~/.dotfiles/.agents/skills/claude-review/scripts/run-review-with-opus.sh
   ```

   The script runs through `agent`, sets `ANTHROPIC_MODEL=opus`, and checks Claude's debug trace. It fails unless the final API dispatch used a `claude-opus-*` model. Claude may still use Haiku for internal auxiliary requests.

   Successful output starts with `Verified model: <model>`. Claude's review follows the blank line.

   If you are running from Codex, this only works when approvals go to the user, or in Full Access. If the thread is using Guardian/Auto Review approvals, the command can be rejected before the user sees an approval prompt because it sends private workspace data to Claude. Do not delegate this through a subagent. If escalation is rejected, tell the user to switch the thread permissions from Guardian/Auto Review to user approval or Full Access, then rerun the command.

2. **Assess every finding independently.** Check it against the code, the user's goal and the tradeoffs you made. Skip false positives, unnecessary complexity and changes outside the task. Keep a fix only if its benefit justifies the code and complexity it permanently adds.

3. **Report only what you'd change and why.** Use one short, plain-language bullet per change, most important first, ending with its estimated net LOC (e.g. `+12`, `-30`) so I can decide. Include every change you'd actually make, even small cleanups. If asked to summarize, shorten each bullet without dropping recommendations.

   Omit Claude's full review and rejected suggestions unless the user asks for them. If you'd change nothing, just say so. Only implement changes when asked.
