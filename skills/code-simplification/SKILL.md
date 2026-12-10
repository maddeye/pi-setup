---
name: code-simplification
description: "Simplify working code so it reads faster, with behavior unchanged. Manual only, run with /code-simplification."
disable-model-invocation: true
---

# Code simplification

Make working code faster to understand without changing what it does. Test each edit with one question: would a new teammate understand the result faster than the original? Line count is not the goal.

Scope defaults to the code this branch changed. Broaden it only when asked. `deslop` strips AI tells from a diff. This skill restructures code.

Adapted from [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (MIT).

## Steps

1. Pin the behavior. Find the tests that cover the target and run them green. With none, write one that calls the code the way its users do (`principle-test-behavior-not-implementation`). Outputs, errors, side effects, and their order stay identical.
2. Learn why it exists. For each piece you plan to remove or reshape, name its job, its callers, and the reason `git blame` gives. A reason that still applies keeps the code.
3. Find the signals. Neighboring code's conventions win over every item below.
   - Nesting of three or more levels becomes guard clauses.
   - A nested ternary becomes an if chain, a switch, or a lookup table.
   - Boolean flag parameters become separate functions or an options object.
   - The same check in several places becomes one named predicate.
   - A one-caller wrapper, a factory with one product, or a strategy with one strategy gets inlined.
   - Dead branches, unused variables, and commented-out code get deleted.
   - A generic or misleading name (`data`, a `get` that mutates) gets a name that says what it is.
   - A comment that restates the code gets deleted. A comment that gives a reason stays.
4. Apply one at a time. Make one change and run the tests. Revert it if they fail or if passing needed a test edit. Keep helpers that name a concept, and keep unrelated logic in separate functions. Past about 500 touched lines, write a codemod instead of editing by hand (`principle-build-the-lever`).
5. Compare. Read before and after side by side. Revert any change that reads worse. Ship the simplification as its own commit, never mixed with a feature or fix.

Completion: the original tests pass unmodified, and each remaining change reads faster than what it replaced.
