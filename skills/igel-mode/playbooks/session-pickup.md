# Session pickup

The result resumes prior work from its trail. Read the trail, don't redo it.

1. Locate the prior trail: a pi session under `~/.pi/agent/sessions/<slug>/` for the active workspace (slug format in the [`recall`](../../recall/SKILL.md) skill), a pushed branch, or a `show-me-your-work` log. Never read other projects' sessions. Parse a long session in a subagent and keep only the reduced timeline, per [`principle-guard-the-context-window`](../../principle-guard-the-context-window/SKILL.md).
2. Reconstruct the state: branch and worktree, what landed (`git log`, `git diff` against the base), open todos, decisions made. The trail is authoritative. Don't re-derive it.
3. Compare done against planned and name the resume point. Don't rerun the prior repro or redo finished work.
4. Route the remaining work to the matching playbook. This playbook ends there.
5. Check the inherited claims against the original goal on the real artifact, per [`principle-prove-it-works`](../../principle-prove-it-works/SKILL.md). A prior self-report is not proof.

**Reply:** where the prior run stopped, what you inherited and what you redid (ideally nothing), the resume point, and the routed playbook.

Completion check: the resume point is named with evidence and no finished work was repeated.
