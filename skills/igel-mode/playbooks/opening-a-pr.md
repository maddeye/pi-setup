# Opening a PR

Invoked at the end of every other playbook.

1. Run the [`deslop`](../../deslop/SKILL.md) skill over the diff.
2. Commit in small, ordered commits. Each commit lands on its own and tells one step of the story. Use Conventional Commits: `type(scope): subject`, imperative, no trailing period.
3. Write the PR title and body per [`technical-writing`](../../technical-writing/SKILL.md), then apply [`unslop`](../../unslop/SKILL.md).
4. Use these body sections in order, and drop any with nothing to say: `## Why` (intent and approach), `## Scope` (real symbols and paths), `## Tradeoffs` (only alternatives a reviewer would ask about), `## Blast radius` (who it touches and why it is safe), `## Verification` (each real run and its result).
5. Open it ready, not draft: `gh pr create --base <base>`. For a stack, use the [`gh-stack`](../../gh-stack/SKILL.md) skill.
6. Post the URL and stop. Don't babysit unless asked.

Completion check: the PR is open, its body states why and how it was verified, and every commit builds.
