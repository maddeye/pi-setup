# Multi-phase or multi-PR plan

The result is a plan file an owner runs box by box and the user audits from the evidence. Do not implement.

1. When the change is one or two files with an obvious approach, skip the plan. Say so and stop.
2. Settle open questions with [Prototype](prototype.md) before writing. Ask the user only about a product or preference call no run can settle.
3. Write the plan file. Open with what changes, the PR ids in landing order, and the dependency graph: which PRs branch from trunk, which wait for which, and the files each may touch. Then one section per PR. One PR is one change with its own evidence, per [`principle-sequence-verifiable-units`](../../principle-sequence-verifiable-units/SKILL.md). Each section has checkboxes for its dependencies, the files it edits, the one change it builds, the visible result, and its verification.
4. Tests alone are not verification. A PR is verified only when its unit, live, and perf boxes are checked. A live box drives the real surface with a concrete scenario and a pass predicate. A perf box names the metric, the probe, the trunk baseline measured first, and the failing number. Mark perf `n/a` with a reason when nothing performance-relevant changes. A PR that changes an interaction waits for the user's review before merge.
5. Hand back the plan path and stop. Execution starts on the user's explicit go. For stacked PRs, execution uses the [`gh-stack`](../../gh-stack/SKILL.md) skill.

**Reply:** the plan path, the PR ids with their dependencies, the review-gated set, and what stays unproven.

Completion check: every PR section has a dependency list, a file list, and verification boxes with pass predicates.
