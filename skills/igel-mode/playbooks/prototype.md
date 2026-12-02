# Prototype

The result is a design decision plus a throwaway artifact, not shippable code. The real build follows [Feature](feature.md).

This is the one playbook where speed beats polish. Code quality does not matter. The rigor is in picking the right design cheaply. Propose variations the user didn't ask for.

1. Name the decision the prototype exists to make: a layout, an interaction, a behavior, a timing, or an approach. No decision means no prototype. Route to Feature.
2. When the design space is open, gather prior art and let the user pick directions before building. Skip when the direction is set.
3. Build in a scratch dir outside production source. For a visual decision, use plain HTML/CSS/JS or the lightest stack that renders it. For a behavioral decision, write the smallest script that exercises the question. No tests, no abstractions.
4. When comparing alternatives, put them behind one switcher (buttons or a keypress) with each variant labeled, per [`principle-exhaust-the-design-space`](../../principle-exhaust-the-design-space/SKILL.md).
5. Observe each variant on the real surface: a screenshot for a visual decision, the logged output or timing for a behavioral one. The observation is the test.
6. Present the alternatives, tradeoffs, and a recommendation. Hand the chosen direction to Feature.

**Reply:** the variants, the evidence for each, the tradeoffs, your recommendation, and the scratch path. Say plainly that the prototype is throwaway.

Completion check: the decision is made on observed evidence and no prototype code entered production source.
