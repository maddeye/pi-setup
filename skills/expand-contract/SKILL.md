---
name: expand-contract
description: "Change a shape that old and new code read at once (DB column, table, wire format, event schema, public API) in additive phases, and drop the old shape only after proving zero use. Use for /expand-contract, or renaming or dropping persisted or published fields."
disable-model-invocation: true
---

# Expand/contract

During a rollout, old and new code run together, and data outlives both. An in-place rename or drop leaves one of them reading a shape that doesn't exist. Change the shape in phases so every deploy is valid for both versions.

Use phases only when an old reader survives the deploy: persisted data, a rolling deploy, an external consumer, a cached client. Code you deploy atomically follows `principle-migrate-callers-then-delete-legacy-apis` instead: one wave.

Adapted from [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (MIT).

## Steps

1. Census. List every reader and writer of the old shape, including the ones grep misses: other services, scheduled jobs, analytics queries, clients pinned to old versions. If all of them ship in one atomic deploy, stop and use one wave.
2. Expand. Add the new shape beside the old one, nullable or optional. Deploy.
3. Dual-write. Writers fill both shapes. Deploy.
4. Backfill. Copy old to new for existing rows in throttled batches, off the hot path. Make it idempotent so a crash mid-run resumes by rerunning. Build large indexes without blocking writes (Postgres `CREATE INDEX CONCURRENTLY`).
5. Switch reads. Readers use the new shape while writers still fill both. Deploy and let it bake.
6. Prove zero use. Show the old shape has no readers with query logs, metrics, or the database's own stats, over a window that covers every consumer's cycle, weekly jobs included. Grep proves nothing about external readers.
7. Contract. Stop writing the old shape. Drop it in its own later deploy, never alongside a code change.

Every migration has a down path you ran before merging. Rolling back the code alone reverts each of steps 2 to 5.

Completion: the old shape is gone, and you can point to the evidence from step 6.
