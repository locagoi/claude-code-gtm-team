# Learning: how work turns into rules

Single prompts do not get better. A team that records every piece of feedback and adopts only what is backed by evidence does.

## 1. Approvals and corrections are signals

Every reaction of the human to a result is recorded in `docs/lernen/signale.md`:

| Date | Agent | Result | Reaction | What was changed | Why (quote) |
|---|---|---|---|---|---|

- Approval without changes: positive example.
- Approval with changes: the changed version is the example, the difference is the lesson.
- Rejection: counterexample.
- The same correction twice: it becomes a rule in the agent's file. The master agent checks this every week.

## 2. Style from your own messages (few-shot)

Drafts should sound like the sender, not like a model.

- Sources per sender: messages they wrote themselves, drafts the human changed and then sent, drafts that were explicitly praised.
- Rejected drafts go along as counterexamples.
- Informal or formal address (German du or Sie) mirrors how the other side writes.
- The other side's question is answered first.
- Learn from reply rates only once each sender has a large enough sample.

Why: a draft used the formal Sie with someone who had long been on du terms, skipped their question and pitched right away.

## 3. A learning needs evidence

`brain/learnings/` contains only what is backed by evidence, split into `works.md`, `does-not-work.md` and `unclear.md` (row format: `brain/learnings/_template.md`; older entries in `docs/lernen/erkenntnisse.md`). The loop standard that produces these rows is `loops/README.md`.

- **Status:** hypothesis → confirmed → rule. Without evidence it stays a hypothesis.
- **Confidence** is calculated from the data or justified, never guessed and never left empty.
- Disproved entries are downgraded, not deleted.

Why: a learning page showed dozens of "confirmed" learnings with zero evidence. Copy and target groups were built on them.

## 4. Assess: works, does not work, unclear

- **works**: the metric moved in the direction set beforehand, with enough n.
- **does not work**: it did not move or got worse.
- **unclear**: n too small. Extend. Never claim success.

## 5. Scale or stop

- Winners become the new reference. The agent proposes more volume or more money, the human decides.
- Losers are stopped, not defended.
- Then start the next test right away. There is always a real alternative running.

Outbound example: a sequence is scaled only once it is below `MAX_EMAILS_PER_POSITIVE` emails per positive reply. Above that, you do not ramp up the same sourcing. Instead you analyze the positives, build lookalikes and test them with more volume.
