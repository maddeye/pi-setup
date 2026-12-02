# Refactoring

The structure changes. Observable behavior does not.

1. Read and apply [`how`](../../how/SKILL.md) to establish the current behavior and callers.
2. Read and apply [`principle-laziness-protocol`](../../principle-laziness-protocol/SKILL.md).
3. Read and apply [`principle-minimize-reader-load`](../../principle-minimize-reader-load/SKILL.md).
4. Pin current behavior with the narrowest existing test, snapshot, script, or reproducible output.
5. Delete or flatten before adding structure, per [`principle-subtract-before-you-add`](../../principle-subtract-before-you-add/SKILL.md). Keep the behavior pin green after each change.
6. For an API reshape, migrate every caller and delete the old API in the same wave, per [`principle-migrate-callers-then-delete-legacy-apis`](../../principle-migrate-callers-then-delete-legacy-apis/SKILL.md). Spot-check every rename in strings, docs, and configs too.
7. Compare the same real output before and after the refactor.
8. If the diff does not lower reader load somewhere, revert it.
9. Run [Opening a PR](opening-a-pr.md): a subtraction commit, then the reshape, then follow-on cleanup.

**Reply:** the structure that changed, the pin it held against, the equivalence proof, and the reader-load delta.

Completion check: behavior is unchanged and the final code removes measurable reader load, indirection, state, branches, or duplication.
