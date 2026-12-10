# Example: morning briefing

> Fictional example (Werkplan GmbH). Numbers are made up.

## Input

A cron job at 7:30 starts `claude -p "/morning-briefing"`. The master agent reads the board, the inboxes and `firma/kennzahlen.md` and recounts the numbers itself.

What it finds (not part of the briefing):
- Goal: 20 first calls in November. Status 14.11.: 6 booked.
- Arm A: 820 emails, 2 real positives (410 emails per positive). Arm B: 790 emails, 1 positive.
- Two mailboxes below 50 % inbox placement twice.
- An offer above the discount limit is waiting for approval.
- 14 tasks done, 3 in progress, 1 stuck for 50 hours (already restarted).

## Result

```
Progress: first calls November: 0 → 6 → 20, check date 30.11. Behind plan: 9 needed by now.
Bottleneck: too few positives per email (410 and 790 emails per positive), two mailboxes burned.
Decisions (max. 3):
1. Replace two burned mailboxes, 12 € per month in total? · Recommendation: yes · If no: daily volume drops by 20 %.
2. Stop arm B and replace it with a lookalike of the 3 positives? · Recommendation: yes · If no: arm B runs until it reaches `MAX_EMAILS_PER_POSITIVE`, decision in 5 days.
3. Approve the Muster Maschinenbau offer with 15 % discount (limit 10 %)? · Recommendation: no, 10 % plus an earlier start · If no: a draft with 10 % is ready.
```

## Why it looks like this
- The bad number comes first and is stated plainly ("behind plan").
- No "done" catalogue. The 14 finished tasks are on the board.
- The stuck task does not appear: it does not put a goal at risk and was already restarted.
- Every decision is a hard stop (money, scale/stop, discount) and can be answered with yes or no.
- The mailbox price is in `firma/kennzahlen.md` as an approved budget. Without that entry the briefing would say "price unknown" instead of a number.
