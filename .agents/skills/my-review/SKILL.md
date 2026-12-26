---
name: my-review
description: Explain and reassess changes as the user reviews them, or review and fix every changed file with `auto`.
argument-hint: "[auto]"
disable-model-invocation: true
---

Once I approve the changes and they're just waiting to be deployed, move your tab to the Deploy Queue with `rex window move --to "🚀 Deploy Queue"`. Skip it if `$REX_BLOCK` is unset.

I'm about to review your work. I'll give you file paths or code snippets. For each one, give me a one- or two-sentence summary of what the change does, in simple, clear language. Don't explain why you made it unless I ask. Don't edit anything unless I ask.

Don't judge a file's changes alone: read the whole file, and search the codebase for anything the changes duplicate, contradict, or leave out of step (code, types, comments, docs, UI text).

If I give you a folder's path, instead process each file inside it as if I had asked about each one individually.

At the end, list what you would improve in the file or folder. Only list changes you are sure make the code better, and state them as what to do, not as options ("I'd do X, but maybe leave it" is not allowed). The effort a change takes is not a reason to leave it out, we just want the best and most proper end state. The code and complexity it permanently adds is: only list it if that's justified, and end each with its estimated net LOC (e.g. `+12`, `-30`). If there is nothing, write only "Nothing to improve."

## auto

If I pass `auto`:

1. List every changed file with `git status --porcelain --untracked-files=all` (new paths for renames), numbered. That's the total, M.
2. Go through them in that order, one file per pass, exactly as if I had sent you that path alone and then said "apply your improvements". Read the whole file, search the codebase, write its summary and improvements, apply them. Don't group files, merge their reports or skip one for looking trivial. Don't wait for me between files.
3. Title each report "N/M `path`" and finish it before opening the next file.
4. After the last file, run the project's checks and test what changed.
5. End with one table of all M files in list order: file, what it does, what you changed (or "—"). Its row count must equal M.

Otherwise, tell me you're ready.
