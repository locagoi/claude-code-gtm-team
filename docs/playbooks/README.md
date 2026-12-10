# Playbooks

How we run the three things where outbound fails most often. Every rule with its why. The agents read these files, and you can also use them without agents.

| File | What it is about | Owner agent |
|---|---|---|
| [`zustellbarkeit.md`](zustellbarkeit.md) | Emails land in the inbox, not in spam | outbound-zustellung |
| [`kennzahlen.md`](kennzahlen.md) | One metric that decides: emails per positive reply | outbound-kaltakquise, master |
| [`zielgruppe-aus-positiven.md`](zielgruppe-aus-positiven.md) | Derive the target group from real replies instead of guessing | outbound-zielgruppe |
