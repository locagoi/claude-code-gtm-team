# Example: deal alert

> Fictional example (Werkplan GmbH). Company, people and numbers are invented.

## Input

Daily run of `sales-deal-alarm` over all open deals in the CRM. Eleven open deals. Nine without risk: classification updated in the CRM, no report. Two at risk.

## Result (report to `ops/inbox/master/`)

```
Deal alert 14.11. · 2 of 11 deals at risk

1. Muster Maschinenbau · offer without reply for 6 days · decision date 15.11. (tomorrow)
   Evidence: offer sent 08.11., last email from Ms Muster 07.11.
   Rescue (draft): "Ms Muster, tomorrow is the date we agreed for your decision.
   Does that still work, or has something shifted on your side?"

2. Beispiel Anlagenbau · decision maker missing · stage concept for 21 days
   Evidence: all three calls only with the head of maintenance, management never present.
   Rescue (draft): "Mr Beispiel, who besides you has a say in the maintenance planning?
   I am happy to prepare a one-pager for your management."
```

Updated in the CRM per deal (also for the nine without risk):

```
Status: offer sent 08.11.
Temperature: warm · Evidence: mentioned budget for Q1 in the call
Blocker: approval by the shareholders
Decision maker: Ms Muster (MD), shareholders unknown
Next step: follow up 15.11.
```

## Why it looks like this
- Only deals at risk are reported. Daily reports on every deal were ignored.
- Every risk has evidence from the CRM or the mailbox, not a gut feeling.
- The rescue message is a draft. It is sent after approval.
- The rescue is a question, not a new offer and not a discount. Discounts are a hard stop.
