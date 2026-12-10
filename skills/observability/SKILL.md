---
name: observability
description: "Instrument production code so on-call can answer what happened from telemetry alone: structured logs, RED metrics, traces, symptom alerts. Use for /observability, or when adding an endpoint, job, queue, retry, or external call that runs in production."
disable-model-invocation: true
---

# Observability

Write telemetry with the feature, the way you write its tests. Start from questions, not signals.

Adapted from [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (MIT).

## Steps

1. Write the questions. Name 2 to 4 questions on-call will ask about this feature ("why did this payment fail for good?"). Every signal you add answers one of them.
2. Pick the signal per question. Metrics say that something is wrong, traces say where, logs say why. Use the logger, metrics, and tracing libraries the repo already has. With none, use OpenTelemetry.
3. Logs. Each line is one stable event name plus fields, never interpolated prose. Levels: `error` means an invariant broke and someone acts, `warn` means degraded but handled, `info` is a business event, `debug` is off in production. Every line carries a correlation ID set at the boundary and passed on every outbound call and queue message. When several entry points (scheduler, endpoint, CLI) write one sink, stamp `entryPoint` where the run starts and pass it beside the ID. Allowlist fields. Secrets, tokens, full bodies, and raw PII stay out.
4. Metrics. Add RED (rate, errors, duration) on each endpoint and external dependency, and USE (utilization, saturation, errors) on queues and pools. Duration is a histogram read at p50, p95, and p99. Labels come from small fixed sets: route template, status class (`5xx`), provider. User IDs, raw URLs, request IDs, and error text belong in logs.
5. Traces. Start with auto-instrumentation. Add manual spans only around units on-call will ask about. Propagate context across every async gap: headers, queue metadata.
6. Alerts. Page on symptoms users feel (error rate, p99, queue age). Put causes (CPU, restarts) on dashboards. Use two severities, page and ticket. Each alert is actionable, has a threshold backed by an SLO or history, and links a runbook that says what it means, the first query to run, and who to escalate to.
7. Prove the telemetry. Force an error and find it by correlation ID with structured fields intact. Send traffic and read the metric series and labels. Follow one request through the trace. Fire each new alert once at a lowered threshold.

Completion: you located an induced failure from telemetry alone, without reading the source.
