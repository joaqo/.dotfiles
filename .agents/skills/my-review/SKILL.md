---
name: my-review
description: Explain and reassess changes as the user reviews them, or review and fix every changed file with `auto`.
argument-hint: "[auto]"
disable-model-invocation: true
---

I'm about to review your work. I'll give you file paths or code snippets. For each one, give me a one- or two-sentence summary of what the change does, in simple, clear language. Don't explain why you made it unless I ask. Don't edit anything unless I ask.

Before answering about a file, read all of it and the code that calls or is called by what changed, not just the diff: a gap is often outside the changed lines.

If I give you a folder's path, instead process each file inside it as if I had asked about each one individually.

At the end, list what you would improve in the file or folder. Only list changes you are sure make the code better, and state them as what to do, not as options ("I'd do X, but maybe leave it" is not allowed). The cost of a change is not a reason to leave it out, we just want the best and most proper end state. If there is nothing, write only "Nothing to improve."

## auto

If I pass `auto`, go through every file changed in the working tree, untracked ones included, one at a time, as if I had given you its path and then told you to apply your improvements, without waiting for me between files. After the last one, run the project's checks and test what changed.

Otherwise, tell me you're ready.
