# Autonomy: how the team runs itself

The most important thing in this repository is not the 22 roles. It is that the agents manage each other and improve themselves through feedback loops. The human sets goals and makes the few decisions that are truly theirs.

## 1. Self-management

```
Goal from the human
   │
Master agent ── splits it up, writes orders to the board, assigns reviewers
   │
Board (ops/board.md) ◄──────────────────────────────┐
   │ agents pick up their own orders                │
Specialist agent ── works, checks itself ── reports the result back
   │                                                │
another agent reviews (never its own) ── back with finding ──┘
   │ passed
Go-live (only after approval, if a hard stop is touched)
   │
kontrolle-health checks every two hours: is everything running? is something stuck?
```

**The rules behind it:**

1. **Orders are picked up, not assigned and waited for.** Every agent reads the board at start and takes rows with its name and status `neu` (new). The next agent starts dependent tasks itself as soon as the previous one is `fertig` (done).
2. **Everyone reports back.** Result and evidence land in the task file, status `zur-pruefung` (in review). No "I'm on it" without a file.
3. **Nobody reviews themselves.** Every task has a reviewer who is not the owner. For everything that goes live, that is `kontrolle-review`.
4. **Others detect stalls.** Every agent that reads the board nudges the owner once about a task with no movement for 48 hours. `kontrolle-health` does this systematically every two hours. If it is still stuck after that, the master agent reassigns it.
5. **Agents ask agents.** Whoever needs something puts a file in `ops/inbox/<agent>/`. The master agent answers questions within the mandate. The human is not woken up for that.
6. **A goal is a mandate.** Whatever is needed to reach a set goal counts as approved. No asking in between.

## 2. What reaches the human

Only five things, bundled in the morning briefing (at most three decisions a day):

| Hard stop | Example |
|---|---|
| Money | subscription, mailbox, domain, buying data, raising a budget |
| Law | contract texts, terms and conditions, legally sensitive statements |
| First send | a new sequence goes out for the first time, an offer, a post |
| Deleting | anything that cannot be undone |
| Scaling | running a winner with more volume or more money |

The agents decide everything else and justify it in one sentence. Why: when the agents asked too much, the human became the bottleneck, and nothing ran without them.

## 3. Self-learning

Every agent has a **Feedback loop** section in its file:

- **Metric**: what it is measured by (e.g. emails per positive reply, calls per post).
- **Target**: where the metric should go.
- **Review rhythm**: when it measures and scores.
- **May adjust itself**: what it may change without approval (variants, order, wording).
- **Only with approval**: what touches a hard stop.

The cycle (skill `feedback-loop`):

```
measure → collect the human's signals → test a variant
   → score (works / does not work / unclear)
   → turn into a rule with evidence → scale (approval) or stop
   → next test
```

- **Every approval and every correction is a signal.** It is recorded in `docs/lernen/signale.md` and feeds into the next drafts as an example.
- **Style from your own messages.** Drafts learn from what the human wrote, edited or praised.
- **A rule only with evidence.** A finding without numbers is a hypothesis. Only with evidence and confidence does it move to `docs/lernen/erkenntnisse.md` and then into the agent's rules.
- **What works gets scaled. What does not work gets stopped.**

Details: `docs/lernen.md`. Collaboration in detail: `docs/zusammenarbeit.md`.
