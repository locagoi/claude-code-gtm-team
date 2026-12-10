# Reply templates per category

For `outbound-antworten` and the skill `/reply-triage` (with the `gtm` plugin from `locagoi/gtm-outbound-skills`: `gtm:reply-triage` on GTM GOAT MCP; otherwise the local skill `reply-triage`). Always read the prior conversation first, mirror the form of address (informal or formal), answer their question first. Everything stays a draft until the human approves.

Category determined? Then use the matching template, adapted to the conversation. Never send the exact same reply twice to the same company.

Write the final copy in the prospect's language and form of address (`firma/stil.md`).

---

## 1. Positive ("Yes, please send it", "Sounds interesting")

**Goal:** meeting plus qualification. No deal in the CRM before the meeting.

```
Thank you, <first name/last name>. I will send you <magnet> <today/by tomorrow>.

So I can tailor it to you, two short questions:
1. <qualifying question 1, e.g. "How do you plan this today?">
2. <qualifying question 2, e.g. "Who takes care of it?">

If you like, we can go through it together in 20 minutes.
Does <day, time> or <day, time> work for you?
```

Why: the magnet is the hook, the goal is the conversation. Two questions show whether it is a real positive.

## 2. Later ("Get back to me in spring", "No time right now")

**Goal:** pin down a date, keep the door open. Reminder in the CRM, the sequence stops.

```
Understood, thank you for the honest reply. I will get back to you in <specific month>.

May I send you <magnet> already? Then you have it when the time is right.
```

Why: "later" without a date means never. With a date it becomes a reminder.

## 3. No need ("Not interested", "We already have that")

**Goal:** close cleanly, one learning question. Do not try to convince.

```
Thank you for the clear answer, I will not contact you about this again.

One question, just so I learn: is the topic already solved on your side, or
simply not important right now?
```

Why: arguing costs reputation. The answer to the learning question sharpens the target audience (`outbound-zielgruppe`).

## 4. Wrong person ("Not my area", "Please contact ...")

**Goal:** find the right person, with reference to the referral.

Reply to the wrong person:
```
Thank you for the pointer. Who takes care of <topic> at your company? Then I will
write to them directly and happily mention you, or leave you out, as you prefer.
```

First message to the named person (only after checking the prior conversation):
```
Hello <name>, <first and last name of the referring person> referred me to you.
It is about <topic in one sentence>. Shall I send you <magnet>?
```

Why: a referral from inside works better than any cold email. The new person does not enter the cold sequence.

## 5. Unsubscribe ("Please no more emails", "Unsubscribe", "Delete my data")

**Goal:** suppression list right away, short confirmation, no sales sentence.

```
Done, you will not receive any further messages from us.
```

Right away, without approval: put the address and the domain contact on the suppression list, stop the sequence. For "delete my data" also report to the human (law, hard stop).

Why: another email after an unsubscribe is a legal risk and hurts deliverability.

## 6. Price question ("What does it cost?")

**Goal:** answer the question honestly, then move into a conversation.

If `firma/angebot.md` lists a price or a price range:
```
<price or range exactly as in firma/angebot.md>, depending on <what it depends on,
from firma/angebot.md>. So I can give you an exact number: <one question
about scope>?

The fastest way is 15 minutes, does <day, time> work for you?
```

If no price is listed there, or it says "on request":
```
That depends mainly on <factor from firma/angebot.md>. I am happy to give you
a specific number as soon as I know <what is missing>. Does a short meeting
on <day, time> work for you?
```

**Hard rule:** never guess, estimate or invent a price "from approx.". If none is listed in `firma/angebot.md`, report the gap to `ops/inbox/master/`. Why: in a test an agent guessed a price. A price once named is fixed in the prospect's mind and cannot be taken back.

---

## Automatic replies
Out-of-office notice: the sequence continues, wait for the return date if there is one. Never counts as a reply or a positive.
