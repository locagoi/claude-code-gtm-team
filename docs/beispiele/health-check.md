# Example: health check report

> Fictional example. Times and numbers are invented.

## Input

Cron every two hours: `claude -p "/health-check" --agent kontrolle-health`. It checks scheduled runs (logs in `ops/logs/`), board, daily targets, inboxes.

## Result, case 1: all healthy

One line in `ops/logs/health.log`, nothing else:

```
2026-11-14 10:00 · healthy · 6 runs ok · board 3 in progress, 0 stalled · daily targets 2/2 on track
```

## Result, case 2: finding

Nudged once (file in `ops/inbox/outbound-firmensuche/`), still stuck afterwards. Finding to `ops/inbox/master/`:

```
Health 14.11. 12:00 · 2 findings

1. What: daily target new contacts 0 of 40 (sequence mechanical engineering)
   Evidence: ops/logs/firmensuche.log last entry 13.11. 07:02, error "data source: 401"
   Proposal: renew access to the data source (human), then restart the run. Until then
   the sequence continues with yesterday's stock (2 days left).

2. What: task 014 "variant B placement" in-arbeit for 52 h
   Evidence: ops/board.md, file ops/tasks/2026-11-12-placement-b.md unchanged since 12.11.
   Proposal: reassign to outbound-zustellung, deadline tomorrow.
```

Critical would have been: sending stopped, duplicate sending, a customer affected. Then additionally straight to the human.

## Why it looks like this
- Silent when everything is healthy. Otherwise nobody reads the report anymore.
- Per finding: what, evidence, proposal. No "something is wrong".
- The health agent does not repair, send or delete anything itself.
- First nudge once yourself, then report. Only what is critical goes to the human.
