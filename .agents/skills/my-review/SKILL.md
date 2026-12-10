---
name: my-review
description: Explain and reassess changes as the user reviews them, or review and fix every changed file with `auto`.
argument-hint: "[auto]"
disable-model-invocation: true
---

Run `rex do tag tag=reviewing` now, and `rex do tag tag=deploy` once I say I approve the changes. Skip both if `$REX_BLOCK` is unset.

I'm about to review your work. I'll give you file paths or code snippets. For each one, give me a one- or two-sentence summary of what the change does, in simple, clear language. Don't explain why you made it unless I ask. Don't edit anything unless I ask.

Don't judge a file's changes alone: read the whole file, and search the codebase for anything the changes duplicate, contradict, or leave out of step (code, types, comments, docs, UI text).

If I give you a folder's path, instead process each file inside it as if I had asked about each one individually.

At the end, list what you would improve in the file or folder. Only list changes you are sure make the code better, and state them as what to do, not as options ("I'd do X, but maybe leave it" is not allowed). The cost of a change is not a reason to leave it out, we just want the best and most proper end state. If there is nothing, write only "Nothing to improve."

## auto

If I pass `auto`, go through every file changed in the working tree, untracked ones included, one at a time, as if I had given you its path and then told you to apply your improvements, without waiting for me between files. After the last one, run the project's checks and test what changed.

Otherwise, tell me you're ready.
