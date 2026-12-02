# Pause safely

The result is a clean stop that a cold-start agent can resume. Run it only on an explicit pause, going offline, or imminent context compaction. On "keep going" or "don't stop", do not pause.

1. Stop at a safe boundary. Finish the current atomic step or back out of it. Start nothing new and cancel running subagents.
2. Take no irreversible action to pause. No new PR and no push.
3. Commit uncommitted edits as one `wip:` commit on the current branch. If the tree is broken, say so in one line of the commit body.
4. Write a resume note to `/tmp/<slug>-resume.md`: intent, progress, what is verified, current state, next steps, key files, gotchas. If a `show-me-your-work` trail exists, point to it instead of repeating it.

**Reply:** where you stopped, what is on disk (paths, no diffs), the commit made and whether the tree is clean, and the first action on resume.

Completion check: nothing is lost, the tree state is stated, and the resume note names the next action.
