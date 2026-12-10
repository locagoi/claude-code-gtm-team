# Example: cold outreach sequence with variant A and B

> Fictional example (Werkplan GmbH). Company, people and numbers are invented. The original copy is German and uses the formal "Sie"; it is shown here in English.

## Input

Order on the board, to `outbound-kaltakquise`:

```
Sequence for managing directors in mechanical engineering, 50 to 250 employees, signal: job ad
"maintenance technician (m/f/d)" in the last 4 weeks. Magnet: maintenance checklist.
Goal: under `MAX_EMAILS_PER_POSITIVE` emails per positive reply.
```

Read: `firma/angebot.md`, `firma/zielgruppe.md`, `firma/belege.md`, `firma/stil.md` (formal address in cold emails), `docs/lernen/erkenntnisse.md`.

Recommended for sending and measuring the arms: GTM GOAT MCP (endpoint `https://app.cegtec.net/api/mcp`, workspace key). Without it, the sequence stays a draft you send by hand.

## Result

### Hypotheses

| Arm | Hook | Hypothesis | What is really different |
|---|---|---|---|
| A | Job ad maintenance technician | Whoever is hiring a maintenance technician feels right now that knowledge depends on single people. The checklist hits exactly this pain. | Topic: staff shortage |
| B | Unplanned downtime | Managing directors react more strongly to the cost of downtime than to staffing topics. | Different hook, shorter emails, same magnet |

Measurement: emails per real positive reply per arm. Decide only from `MAX_EMAILS_PER_POSITIVE` emails per arm. Before that, the verdict is "unclear".

### Day 0: LinkedIn connection (A and B the same)

```
Hello Ms Muster, I spend a lot of time on maintenance planning
in mechanical engineering and would be glad to connect.
```

### Variant A

**Day 2, email 1** · Subject: `Maintenance at Muster Maschinenbau`

```
Hello Ms Muster,

you are currently hiring a maintenance technician. In many companies of your
size, half of the maintenance knowledge then sits in one or two heads.

We have a checklist of the 12 maintenance mistakes that most often lead
to downtime. I would adapt it to your machinery.

Shall I send it to you?

Best regards
Tom Beispiel
Werkplan GmbH
```

**Day 3, email 2** · reply in the same thread

```
Ms Muster, one more thought: once the new position is filled, a fixed
maintenance plan also helps with onboarding. The new person sees from
day one what is due when.

If the checklist is interesting, just reply with "yes".
```

**Day 7, email 3**

```
Ms Muster, this is my last message on this. If maintenance planning
is not a topic right now, that is completely fine. If it is, I am
happy to send you the checklist.
```

### Variant B

**Day 2, email 1** · Subject: `Downtime`

```
Hello Ms Muster,

a question about unplanned downtime: do you know today which three
machines in your plant carry the highest risk of failure?

We have a checklist with 12 typical maintenance mistakes on this. Shall I
send it to you?

Best regards
Tom Beispiel
```

**Day 3, email 2**

```
Ms Muster, a short addition: the checklist is one page and takes ten
minutes to go through. Shall I send it?
```

**Day 7, email 3**

```
Ms Muster, my last message on this topic. If the timing suits you
later, feel free to get in touch.
```

### Self-check (from `/cold-outreach-draft`)

- [x] Plain text, no links, no tracking
- [x] Magnet as a question, delivered only after the reply
- [x] No prices, no sample calculations
- [x] Signal only via the topic (the position), not "I saw that you ..." with click data
- [x] Every email under 100 words
- [x] No claim without an entry in `firma/belege.md` (here: no result number used, because `belege.md` is still empty for this audience)

Handover: `outbound-zustellung` (placement test with exactly this copy), then `kontrolle-review`, then first send only after the human's approval.

## Why it looks like this
- Day 0, 2, 3, 7: a fixed cadence makes the arms comparable.
- B is a different hook, not just different words. Word changes have never produced a measurable difference.
- No result number, although it would be more convincing: there is no evidence. An agent does not guess a number.
