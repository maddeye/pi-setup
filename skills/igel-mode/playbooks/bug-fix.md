# Bug fix

The result corrects behavior that is already expected. Every shipped line traces to runtime evidence. A change that "might help" is a hypothesis, not a fix. When evidence refutes a hypothesis, revert what it motivated.

1. Read and apply [`principle-fix-root-causes`](../../principle-fix-root-causes/SKILL.md).
2. Reproduce the failure before editing. Trace every caller of the shared code you may change. If two fixes that share one premise fail, read and apply [`principle-attack-the-premise`](../../principle-attack-the-premise/SKILL.md).
3. If a cheap local regression test exists, read and apply [`tdd`](../../tdd/SKILL.md). If a test changes, also read and apply [`principle-test-behavior-not-implementation`](../../principle-test-behavior-not-implementation/SKILL.md).
4. Fix the root cause with the smallest justified change.
5. Run the original reproduction and the nearest relevant checks.
6. Commit the failing reproduction before the fix, per [`principle-sequence-verifiable-units`](../../principle-sequence-verifiable-units/SKILL.md).
7. Run [Opening a PR](opening-a-pr.md).

**Reply:** what was broken, the root cause, the fix, and the failing-then-passing reproduction output pasted verbatim.

Completion check: the original reproduction fails before the change, passes after it, and the evidence confirms the root cause rather than a masked symptom.
