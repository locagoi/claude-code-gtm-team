# Automation: agents run without you

Claude Code also runs without a UI: `claude -p "<order>"` works through one order and exits. With cron, that becomes a rhythm. Which agent runs when is in `docs/rhythmus.md`.

## Prerequisites
1. Claude Code is installed and signed in. Start `claude` interactively in the repo once and trust the folder. Why: otherwise `claude -p` ignores the permissions from `.claude/settings.json`, and every script call fails.
2. `/setup` has run, `firma/` is filled.
3. A machine that stays on (server, mini PC, VM). A laptop in sleep mode misses runs.
4. Logs go to `ops/logs/`. The health check reads them.

## Permissions without prompts

Without a UI, nobody can click "Allow". So give each run exactly the tools it needs, no more:

```bash
claude -p "/health-check" --agent kontrolle-health \
  --allowedTools "Read,Grep,Glob,Write,Edit,Bash(ops/scripts/board-status.sh)" \
  --max-turns 20
```

- `--allowedTools` limits what the run may do. No unrestricted `Bash` for scheduled runs. Why: a scheduled run with a free shell can do everything you can, and nobody is watching.
- `--max-turns` limits the steps. Why: otherwise a run that gets stuck burns through to the limit.
- Sending, buying and deleting do not exist in scheduled runs. The tools for them are in no `--allowedTools` list. Drafts yes, sending no.

## Cron examples

`crontab -e`, adjust the path. In cron, `%` must be written as `\%`.

```cron
# Path to the repo and to claude
REPO=/path/to/gtm-agent-team
PATH=/usr/local/bin:/usr/bin:/bin:/path/to/claude-directory

# Health check every 2 hours, weekdays 7:00 to 19:00
0 7-19/2 * * 1-5  cd $REPO && flock -n /tmp/agenten-health.lock claude -p "/health-check" --agent kontrolle-health --model haiku --max-turns 20 --allowedTools "Read,Grep,Glob,Write,Edit,Bash(ops/scripts/board-status.sh)" >> ops/logs/health-cron.log 2>&1

# Morning briefing 7:30, weekdays
30 7 * * 1-5  cd $REPO && claude -p "/morning-briefing" --max-turns 30 --allowedTools "Read,Grep,Glob,Bash(ops/scripts/board-status.sh)" > ops/logs/briefing-$(date +\%F).md 2>> ops/logs/briefing-fehler.log

# Deal alert 7:00, weekdays (needs a CRM connection, otherwise only board and notes)
0 7 * * 1-5  cd $REPO && claude -p "/deal-alert" --agent sales-deal-alarm --max-turns 30 >> ops/logs/deal-alarm.log 2>&1

# Friday 16:00: weekly review, repeated corrections become rules
0 16 * * 5  cd $REPO && claude -p "/score-result week" --max-turns 40 >> ops/logs/rueckblick.log 2>&1
```

- `flock -n` prevents a run from starting while the previous one is still working.
- `--model haiku` for check runs, the default model for briefing and drafts. Why: check runs need no writing quality, and they run most often.
- The briefing lands as a file. If you want it on your phone, add a delivery step (email to yourself, chat webhook). That is the only sending that may be automatic, because it only goes to you.

## Board without an agent

Two scripts for quick actions, without starting Claude:

```bash
# Create a new task: file from the template plus a row on the board
ops/scripts/neue-aufgabe.sh placement-b outbound-zustellung kontrolle-review 2026-11-15 2026-11-22 "Placement test variant B"

# Board status: per status, waiting for human, overdue, stalled over 48 h
ops/scripts/board-status.sh
```

The script rejects a task if owner and reviewer are the same or the agent does not exist.

## Costs and limits

Every run uses tokens. This is not a detail, it is the most common surprise.

- **With a subscription:** runs count against your usage limit, exactly like work in the UI. Twelve health checks a day plus briefing plus deal alert can use a noticeable share of it. Once the limit is reached, all runs stop, including your own session.
- **With an API key:** billing per token. Set `--max-budget-usd` per run and a monthly limit in your provider's console.
- **Estimate, then measure.** Let each run go for a week and look at the usage before you schedule more. If the usage is not in the log, the first task is: set up measurement.
- **Saving:** a cheaper model for checks, tight `--max-turns`, health check silent when healthy, weekdays only, at most three to four runs in parallel. Why: too many parallel runs hit usage limits and stopped everything at once.
- A run that finds nothing is cheap. A run that reads every file each time is expensive. That is why the skills read selectively (board, logs, inbox), not the whole repo.

## When something does not run
1. Read `ops/logs/*-cron.log` and `ops/logs/*fehler.log`.
2. Run the command from the crontab by hand in the repo.
3. Common causes: `claude` not in cron's `PATH`, sign-in expired, tool missing in `--allowedTools`, limit reached.
