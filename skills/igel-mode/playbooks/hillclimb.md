# Hillclimb

The result is sustained, measured improvement of one metric against a target. A one-off fix is [Bug fix](bug-fix.md). This is the loop.

One change, one measurement, keep or revert. Never stack untested changes, and never claim a win from reading code, per [`principle-prove-it-works`](../../principle-prove-it-works/SKILL.md).

1. Ground the workload first. Trace the target, name the workload dimensions that move the result (data size, state, concurrency), and pick a case that reproduces the user's complaint. If none does, fix the repro first. Then fix one metric, its better direction, and a stop predicate that pairs a target with a minimum attempt count ("at least 50% better and at least 10 iterations"). Use the user's numbers when given.
2. Build the measurement harness, prove it separates easy and hard cases, then freeze it, per [`principle-build-the-lever`](../../principle-build-the-lever/SKILL.md). Vet it with the [`benchmark-checklist`](../../benchmark-checklist/SKILL.md) skill. One command emits the metric as a median of N runs, with an error count and a count of work done. Record the baseline and a green run of the regression gate before any change.
3. Open a `decision.tsv` via [`show-me-your-work`](../../show-me-your-work/SKILL.md): id, hypothesis, change, before, after, delta, tests, verdict, note. Keep it out of the tree. Read it before each attempt.
4. Ground each hypothesis in a named mechanism ("defer X off the boot path because it blocks first paint"). For a perf metric, try ideas cheapest first: don't do it, don't do it again, do it less, do it later, do it when nobody is looking, do it concurrently, do it cheaper.
5. Loop, one hypothesis per iteration:
   - Hand the change to a subagent per the Subagents section of the **igel-mode** skill, and review the diff. Fan independent hypotheses out in parallel, each in its own worktree, per [`principle-separate-before-serializing-shared-state`](../../principle-separate-before-serializing-shared-state/SKILL.md).
   - Measure before and after with the frozen harness and run the regression gate.
   - Keep the change only when the metric moves past noise and the gate stays green. Otherwise revert it in full.
   - One commit per kept change, staging only its files (`git add <files>`, never `-A`). Log the row either way.
6. Push past the first plateau. After several rejects in a row, switch category, combine near-misses, or try something more radical. Correctness and simplicity outrank the number. Revert a win that breaks behavior, and keep a simplification that holds the number.
7. Stop when the predicate is met, or when the remaining ideas cost more than they could gain. Don't relax the predicate. If stuck, say so instead of spinning.
8. Run [Opening a PR](opening-a-pr.md) with the kept commits in landing order.

**Reply:** the metric and target, baseline to final with percent delta, iterations run (kept and reverted), each kept change in one line, the `decision.tsv` path, and the next idea you would try.

Completion check: every kept commit has a logged before and after past noise, and the regression gate is green at the head.
