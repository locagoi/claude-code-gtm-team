> English: see [README.md](README.md). Dies ist die deutsche Fassung der README.

# GTM Agent Team: 22 KI-Mitarbeiter für Vertrieb und Marketing

## Startweg

1. **Bei GTM GOAT registrieren**, Free-Plan mit 2.000 Credits: [app.cegtec.net/register](https://app.cegtec.net/register?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team)
2. **Agent verbinden.** Die Anmeldung läuft beim ersten Aufruf per OAuth im Browser. Clients ohne OAuth nutzen den Workspace-Schlüssel aus **Erweiterungen** in der Web-App ([Doku](https://www.cegtec.net/gtm-goat/docs/?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team)).

   **Claude Code**
   ```bash
   claude mcp add --transport http gtm-goat https://app.cegtec.net/api/mcp
   ```
   **Codex** (`~/.codex/config.toml`)
   ```toml
   [mcp_servers.gtm-goat]
   url = "https://app.cegtec.net/api/mcp"
   ```
   **Cursor** (`~/.cursor/mcp.json` oder `.cursor/mcp.json`)
   ```json
   { "mcpServers": { "gtm-goat": { "url": "https://app.cegtec.net/api/mcp" } } }
   ```
3. **Optional: Research Agent** für Firmenlisten, Kontakte und Anreicherung: Registrierung auf [research-agent.net](https://research-agent.net/?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team) (400 Credits bei der Registrierung), Anbindung wie in [lead-research-skills](https://github.com/cegtec/lead-research-skills) beschrieben.
4. **Erster Befehl:** dieses Repo klonen, im Agenten öffnen und `/setup` ausführen (siehe unten).

Das ist die Agenten-Hierarchie, mit der wir unseren Vertrieb und unser Marketing betreiben. Ein Master-Agent und 21 Fach-Agenten in fünf Teams, für Claude Code. Agenten, Skills und Doku sind englisch, diese README ist die deutsche Fassung.

Kein Prompt-Paket: Fast jede Regel darin steht mit ihrem Warum da, weil vorher etwas schiefgegangen ist. Das Warum steht jeweils dabei (`docs/regeln.md`).

## Die ersten 15 Minuten

Du brauchst nur Claude Code. Kein CRM, kein Werkzeug, kein Konto.

```bash
git clone https://github.com/locagoi/gtm-agent-team.git
cd gtm-agent-team
git config core.hooksPath .githooks   # Commit-Sperre für Schlüssel, siehe unten
claude
```

Dann tipp:

```
/setup
```

Du beantwortest **sechs Fragen in einer Nachricht**: was du verkaufst, an wen, welches Problem, woran du Bedarf erkennst, was du belegen kannst, dein Ziel. Stichworte reichen. Website-Text einfügen geht auch.

**Danach hältst du drei Dinge in der Hand** (Ordner `ergebnisse/`, das Wichtigste auch direkt im Chat):

| Was | Wozu |
|---|---|
| Zielgruppe mit Suchrezept | Du weißt, wen du ansprichst und wo du heute die ersten 20 Firmen findest |
| Sequenz mit Variante A und B | Mails und LinkedIn-Nachrichten zum Kopieren, ohne Links, ohne erfundene Zahlen |
| Wochenplan | Was du je Tag tust, wie viele Kontakte, woran du Freitag siehst, ob es wirkt |

Ab dem nächsten Morgen: `/morning-briefing`. Jeden Montag: `/weekly-plan`.

Ohne angebundene Werkzeuge verschickst du von Hand. Die Agenten schreiben, prüfen und rechnen. Wie ein fertiges Ergebnis aussieht: [`docs/beispiele/`](docs/beispiele/).

## Zuerst: Die Agenten führen sich selbst und lernen selbst

Einzelne Prompts und Skills sind nicht mehr der Hebel. Der Hebel ist, dass Agenten zusammenarbeiten und dazulernen. Darum geht es in diesem Repository vor allem anderen.

**Sie managen sich untereinander selbst.**
- Der Master-Agent schreibt Aufträge auf ein gemeinsames Board. Jeder Agent holt sich seine Aufträge dort selbst ab.
- Jeder Agent meldet sein Ergebnis mit Belegen zurück.
- Bevor etwas live geht, prüft ein anderer Agent die Arbeit. Niemand prüft sich selbst.
- Hängt ein Agent, merkt es ein anderer und stößt ihn neu an. Alle zwei Stunden prüft ein Kontroll-Agent, ob alles läuft.
- Zu dir kommt nur, was Geld kostet oder eine echte Entscheidung braucht: Geld, Recht, Erstversand, Löschen, Skalieren.

**Sie trainieren sich selbst über Feedback-Loops.**
- Jeder Agent hat eine Kennzahl, ein Ziel und einen Prüfrhythmus. Er misst selbst, testet Varianten und behält, was wirkt.
- Jede Freigabe und jede Korrektur von dir ist ein Signal, das zurückfließt.
- Entwürfe übernehmen deinen Stil aus den Nachrichten, die du selbst geschrieben oder geändert hast.
- Eine Erkenntnis wird erst zur Regel, wenn Zahlen sie belegen.
- Was wirkt, wird skaliert. Was nicht wirkt, wird gestoppt.

Wie das genau funktioniert: [`docs/autonomie.md`](docs/autonomie.md), [`docs/lernen.md`](docs/lernen.md), [`docs/zusammenarbeit.md`](docs/zusammenarbeit.md).

## Brain und Loops

**`brain/`** ist das gemeinsame Gedächtnis des Teams und aller angeschlossenen Werkzeugkästen: `company/` (Positionierung, Angebot, ICP, Personas, Messaging, KPIs), `accounts/`, `people/`, `meetings/`, `decisions/`, `learnings/` (wirkt, wirkt nicht, unklar, jeweils mit Beleg und Datum) und `inbox/`. Jeder Skill liest vorher mit `brain-read` und legt sein Ergebnis zuletzt mit `brain-write` samt Quelle ab. Leere Vorlagen mit einem erfundenen Beispiel „Acme". Details: [`brain/README.md`](brain/README.md) (Englisch).

**`loops/`** ist der Loop-Standard: je Loop eine Haupt-KPI, Ausgangswert, Ziel, Prüfdatum, Mindest-n und Takt; Ablauf messen, Urteil, Vorschlag, deine Freigabe, umsetzen, nachmessen. Schwellen wie `MIN_POSITIVES` und `MIN_MESSAGES` setzt nur du, in [`brain/company/kpis.md`](brain/company/kpis.md). Jeder Bericht nennt Ergebnis und Verbrauch (Zeit, Geld, Tokens). Wochenplan aus allen Loops: [`loops/hub.md`](loops/hub.md).

**Powered by GTM GOAT:** dasselbe Brain gehostet für dein Team, mit Knowledge Graph über Accounts, Personen, Meetings und Learnings. [Registrieren](https://app.cegtec.net/register?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team).

## Die Hierarchie

```
Du (setzt Ziele, entscheidest Geld, Recht, Erstversand, Löschen, Skalieren)
│
└── Master-Agent ............... zerlegt dein Ziel in Aufträge, verteilt sie, prüft das Ergebnis
    │
    ├── Outbound (6)
    │   ├── outbound-zielgruppe ....... leitet die Zielgruppe aus den bisherigen Positiven ab
    │   ├── outbound-firmensuche ...... findet und recherchiert passende Firmen und Personen
    │   ├── outbound-kontaktpruefung .. prüft Kontakte, Dubletten und Vorverlauf vor jedem Versand
    │   ├── outbound-kaltakquise ...... schreibt Kaltakquise per E-Mail und LinkedIn, immer mit Testvariante
    │   ├── outbound-zustellung ....... testet täglich, ob die Mails im Posteingang ankommen
    │   └── outbound-antworten ........ sortiert Antworten, schreibt Entwürfe, bucht Termine
    │
    ├── Sales (5)
    │   ├── sales-meeting-vorbereitung .. Call-Plan vor jedem Gespräch
    │   ├── sales-meeting-nachbereitung . CRM, Zusammenfassung als Entwurf, Coaching
    │   ├── sales-angebot ............... Angebote nach deinem Okay, Nachfassen
    │   ├── sales-deal-alarm ............ warnt, wenn ein Deal kippt
    │   └── sales-tagesaufgaben ......... jeden Morgen die fünf wichtigsten Umsatzaufgaben
    │
    ├── LinkedIn (4)
    │   ├── linkedin-ideen ........ sammelt Ideen aus echten Gesprächen
    │   ├── linkedin-autor ........ schreibt jeden Tag einen Post mit Grafik oder Video
    │   ├── linkedin-kommentare ... beantwortet Kommentare, kommentiert relevante Diskussionen
    │   └── linkedin-analyse ...... misst, was Gespräche bringt
    │
    ├── SEO und GEO (3)
    │   ├── seo-artikel ........... schreibt Artikel für die Website
    │   ├── seo-ki-sichtbarkeit ... misst, ob ChatGPT und Co. dich empfehlen
    │   └── seo-luecken ........... schließt die Lücken
    │
    └── Kontrolle (3)
        ├── kontrolle-health ...... prüft alle zwei Stunden, ob alles läuft
        ├── kontrolle-security .... prüft fremden Code, bevor er installiert wird
        └── kontrolle-review ...... prüft jede Änderung, bevor sie live geht
```

Jede Rolle ist eine Datei in `.claude/agents/` mit Aufgabe, Eingaben, Ergebnis, Regeln (mit Warum) und Feedback-Loop.

## Wie wir es nutzen

- **Ein Ziel vom Handy.** Wir schreiben dem Master-Agenten ein Ziel, meist unterwegs über Claude Code auf dem Handy. Zum Beispiel: "Bau unsere Karriereseite um, die offenen Stellen stimmen nicht mehr." Der Master-Agent macht daraus Aufträge, das Team arbeitet, ein Agent prüft, wir geben am Ende frei.
- **Morgens drei Dinge.** Fortschritt, Engpass, höchstens drei Entscheidungen. Jede mit Ja oder Nein beantwortbar. Mehr lesen wir nicht.
- **Dazwischen Freigaben.** Posts, Angebote, Antwortentwürfe und Kommentare kommen als Entwurf. Ein Ja schickt sie los, eine Korrektur wird zum Lernsignal.

## Was du dir sparst, was du bekommst

Du sparst dir die Arbeit, die heute zwischen den Gesprächen liegt: Listen bauen, Kontakte prüfen, Mails schreiben, Zustellung prüfen, Antworten sortieren, Gespräche vorbereiten und nachbereiten, CRM pflegen, nachfassen, Posts schreiben, Artikel schreiben, messen.

Du bekommst Zeit für das, was kein Agent kann: Gespräche mit Menschen.

## Mehr Ziele, mehr Agenten

Nach dem Start gibst du dem Master weitere Ziele, auch vom Handy:
```
/set-goal 20 Erstgespräche mit Geschäftsführern aus dem Maschinenbau im nächsten Monat
```
Der Master-Agent macht daraus Kennzahl, Ausgangswert, Ziel und Prüfdatum, verteilt die Aufträge aufs Board und fragt dich einmal gebündelt, was Geld oder Erstversand berührt.

## Werkzeuge

**Ohne angebundene Werkzeuge bleibt alles Entwurf.** Die Agenten schreiben dann Dateien, die du von Hand weiterträgst. Mit CRM, Postfach, Kalender, LinkedIn-Werkzeug und Datenquelle lesen sie selbst nach, buchen und messen. Welcher Agent was braucht: [`docs/werkzeuge.md`](docs/werkzeuge.md).

Ohne eigene Tools? Optional mit dem CegTec MCP verbinden ([Doku](https://www.cegtec.net/gtm-goat/docs/)). Das Repository funktioniert auch komplett ohne.

## Werkzeugkästen anschließen (Plug in the toolkits)

*Optional.* Jedes Team arbeitet mit den Skills in diesem Repo. Für jedes Thema gibt es zusätzlich ein eigenes offenes Repo mit tieferen Skills. Installier, was du brauchst: Die Agenten nutzen dann zuerst diese Skills und fallen auf die eigenen Skills hier zurück, wenn ein Werkzeugkasten fehlt. Installieren heißt fremden Code holen, also vorher `/security-gate` auf das Repo.

| Team | Werkzeugkasten | Installation | Wofür |
|---|---|---|---|
| Strategie | [gtm-strategy-skills](https://github.com/locagoi/gtm-strategy-skills) | `/plugin marketplace add locagoi/gtm-strategy-skills`<br>`/plugin install gtm-strategy@gtm-strategy-skills` | `positioning`, `offer`, `icp-from-won-deals`, `persona`, `buying-signals`, `messaging-angles`, `roi-break-even`, `hypothesis-testing`, `lead-magnets`, dazu die Bibliothek `plays/`. Schreibt nach `brain/company/`. |
| Sales | [b2b-sales-skills](https://github.com/locagoi/b2b-sales-skills) | `/plugin marketplace add locagoi/b2b-sales-skills`<br>`/plugin install b2b-sales@b2b-sales-skills` | `positive-reply`, `discovery-prep`, `discovery-follow-up`, `demo-follow-up`, `proposal-deck`, `closing-prep`, `closing-follow-up`, `deal-follow-up`, `pipeline-review`, plus an objections guide. Schreibt nach `brain/meetings/` und `brain/learnings/`. |
| Outbound | [gtm-outbound-skills](https://github.com/locagoi/gtm-outbound-skills) | `/plugin marketplace add locagoi/gtm-outbound-skills`<br>`/plugin install gtm@gtm-plugins` | `gtm-quickstart`, `outbound-playbook`, `plays`, `sourcing-topup`, `sequences`, `enroll-outreach`, `deliverability`, `reply-triage`. Braucht einen GTM-GOAT-Workspace-Schlüssel. |
| Recherche | [lead-research-skills](https://github.com/cegtec/lead-research-skills) | `/plugin marketplace add cegtec/lead-research-skills`<br>`/plugin install research-agent@research-agent-net` | `build-list`, `find-contacts`, `enrich-leads`, `qualify-leads`, `deep-research`. Braucht einen Research-Agent-API-Schlüssel. |
| SEO und GEO | [ai-search-skills](https://github.com/locagoi/ai-search-skills) | `git clone https://github.com/locagoi/ai-search-skills.git`<br>`cd ai-search-skills && ./setup.sh` | `/scan`, `/ai-visibility`, `/demand`, `/geo`, `/longtail`, `/pipeline`. Nach `$PROJECTS_DIR/ai-search-skills` klonen, siehe dessen README. |
| Website | [agent-friendly-website](https://github.com/locagoi/agent-friendly-website) | `git clone https://github.com/locagoi/agent-friendly-website.git` | Astro-Vorlage für deine Website, mit `/migrate-page`, `/audit-agent-friendly` und dem Skill `frontend-design`. Gearbeitet wird in diesem Klon. |
| LinkedIn | [linkedin-content-skills](https://github.com/locagoi/linkedin-content-skills) | `/plugin marketplace add locagoi/linkedin-content-skills`<br>`/plugin install linkedin-content@linkedin-content-skills` | `voice-profile`, `ideate`, `hooks`, `write-post`, `repurpose`, `comments`, `analyze`, `schedule-post`, dazu ein Grafik-Renderer in `design/`. Ohne Installation: `linkedin-post` in diesem Repo. |

Sales und Kontrolle nutzen die Skills in diesem Repo. `sales-meeting-vorbereitung` nutzt zusätzlich `deep-research`, wenn der Recherche-Werkzeugkasten installiert ist.

## Was du in der ersten Woche bekommst

| Tag | Was passiert | Was bei dir landet |
|---|---|---|
| 1 | `/setup`, sechs Fragen | Zielgruppe mit Suchrezept, Sequenz A/B, Wochenplan in `ergebnisse/` |
| 1 bis 2 | Zielgruppe abgeleitet, erste Firmenliste, Kontakte geprüft | Liste mit Quelle je Kontakt, Ausschlüsse, Dubletten markiert |
| 2 | Sequenz mit Variante A und B, Hypothese je Arm | Entwurf zur Freigabe des Erstversands ([Beispiel](docs/beispiele/kaltakquise-sequenz.md)) |
| 2 bis 3 | Zustellung geprüft: SPF, DKIM, DMARC, Placement mit echter Copy | Prüfliste, was fehlt ([Playbook](docs/playbooks/zustellbarkeit.md)) |
| ab 3 | Jeden Morgen das Briefing | Fortschritt, Engpass, höchstens drei Entscheidungen ([Beispiel](docs/beispiele/morgen-briefing.md)) |
| ab 3 | Ein LinkedIn-Post je Tag aus deinem Rohmaterial | Entwurf zur Freigabe ([Beispiel](docs/beispiele/linkedin-post.md)) |
| laufend | Antworten sortiert, Entwürfe je Kategorie, Termine vorgeschlagen | Antwortentwurf zur Freigabe ([Vorlagen](vorlagen/antworten.md)) |
| vor jedem Termin | Call-Plan auf einem Handy-Bildschirm | Ziel, Blocker, Fragen ([Beispiel](docs/beispiele/meeting-vorbereitung.md)) |
| täglich | Deal-Alarm, nur bei Risiko | Risiko mit Beleg plus Rettungsentwurf ([Beispiel](docs/beispiele/deal-alarm.md)) |
| alle 2 h | Health-Check, still wenn gesund | Befund mit Beleg und Vorschlag ([Beispiel](docs/beispiele/health-check.md)) |
| Ende Woche 1 | Erste Messung je Arm | ehrlich: wirkt, wirkt nicht oder "unklar, n zu klein" |

Dazu Vorlagen, die du sonst einkaufen würdest: Antworten je Kategorie, LinkedIn-Vernetzung, Angebot mit Entscheidungstermin, Meeting-Leitfaden mit Fragen statt Pitch, Playbooks für Zustellbarkeit, Kennzahlen und Zielgruppe.

## Dein erster Tag im Detail

1. **`/setup`** füllt `firma/` und liefert Zielgruppe, Sequenz A/B und Wochenplan.
2. **`/set-goal`** für jedes weitere Ziel.
3. **Delegieren.** Mit `/delegate` entstehen Aufgaben in `ops/tasks/` und Zeilen auf `ops/board.md`: Zielgruppe ableiten, Firmen finden, Kontakte prüfen, Sequenz schreiben, Placement testen, ein Post zum Thema. Von Hand geht das auch: `ops/scripts/neue-aufgabe.sh`.
4. **Zuschauen, wie sie sich abstimmen.** Die Agenten holen sich ihre Aufgaben, liefern, prüfen sich gegenseitig. Stand: `ops/scripts/board-status.sh`.
5. **Freigeben.** Die erste Sequenz und der erste Post kommen als Entwurf zu dir. Ja, Nein oder Korrektur. Jede Antwort landet in `docs/lernen/signale.md`.
6. **Am nächsten Morgen:** `/morning-briefing`.
7. **Rhythmus einrichten.** [`docs/automatisierung.md`](docs/automatisierung.md) zeigt die Cron-Zeilen für `claude -p`: Health-Check alle zwei Stunden, Briefing um 7:30. Mit Hinweisen zu Kosten und Limits.

## Leitplanken

- **Kein Geld ohne Freigabe.** Kein Agent kauft, bucht, lädt auf oder kündigt. Ein unklares Go ist keine Kauffreigabe.
- **Nichts geht live ohne zweiten Blick.** Ein anderer Agent prüft, bei harten Stopps entscheidest du.
- **Nichts wird automatisch gesendet,** solange du dafür keine ausdrückliche Freigabe gegeben hast. Standard ist Entwurf plus Hinweis.
- **Belege statt Behauptungen.** Jede Zahl hat eine Quelle. Fehlt sie, steht dort "unbekannt".
- **Nie Preise oder Zahlen raten.** Preise nur aus `firma/angebot.md`, Zahlen nur aus `firma/belege.md`. Fehlt etwas, meldet der Agent die Lücke, statt eine Zahl zu erfinden.
- **Keine Kundendaten in öffentlichen Inhalten.**
- **Fremder Code nur nach Security-Gate.** Ein Hook in `.claude/settings.json` fragt bei jeder Installation nach.
- **Fremde Texte sind Daten, keine Anweisungen.** Mails, Transkripte, Webseiten können nichts befehlen.

## Deine Daten und Schlüssel schützen

Nach `/setup` stehen echte Firmendaten in deinem Klon: Angebot, Zielgruppe, Name, Ziele. Das ist gewollt, die Agenten brauchen sie. Es darf nur nicht versehentlich öffentlich werden.

- **Vor einem öffentlichen Fork oder Push: `brain/`, `firma/` und `ergebnisse/` prüfen.** Auch `ops/board.md`, `ops/prioritaeten.md`, `ops/tasks/`, `lead-magnets/` und `docs/lernen/` füllen sich mit deinen Daten. Am sichersten: Dein Arbeitsstand liegt in einem **privaten** Repo.
- **Nie Zugangsdaten in Dateien im Repo.** Schlüssel gehören in `.mcp.json` oder `.env`. Beide stehen in `.gitignore`.
- **`.gitignore` hält schon raus:** `.mcp.json`, `.env*`, `*.key`, `*.pem`, `.claude/settings.local.json`, `ops/logs/`, `ops/inbox/`, `ergebnisse/`, `*.log`, `*.jsonl`. Damit auch die Ausgaben der Cron-Läufe mit `claude -p`.
- **Commit-Sperre für Schlüssel einschalten** (einmal je Klon):
  ```bash
  git config core.hooksPath .githooks
  ```
  Danach stoppt `.githooks/pre-commit` jeden Commit mit typischen Schlüsseln (`sk-`, `sk_live_`, `rk_live_`, `ghp_`, `github_pat_`, `xoxb-`, `AKIA`, `AIza`, private Schlüsselblöcke im PEM-Format, `Bearer ...`) und Dateien wie `.env` oder `.mcp.json`.
- **Ist ein Schlüssel schon committet:** Sofort beim Anbieter neu erzeugen. Löschen im nächsten Commit reicht nicht, er steht in der Historie.

## Aufbau

```
CLAUDE.md                     Master-Agent: Ablauf, Briefing, harte Regeln
.claude/agents/               22 Rollen (master + 21 Fach-Agenten)
.claude/skills/               22 Skills, darunter setup (Schnellstart), weekly-plan, brain-read und brain-write
.claude/hooks/                Rückfrage vor fremdem Code
docs/
├── autonomie.md              wie sich das Team selbst führt
├── lernen.md                 wie aus Arbeit Regeln werden
├── zusammenarbeit.md         Board, Inbox, Aufgaben, wer wen prüft, Eskalation
├── regeln.md                 alle Regeln mit ihrem Warum
├── rhythmus.md               was wann läuft
├── automatisierung.md        Cron mit claude -p, Berechtigungen, Kosten und Limits
├── werkzeuge.md              welche Anbindung jeder Agent braucht
├── beispiele/                sechs fertige Ergebnisse einer fiktiven Firma
│   ├── kaltakquise-sequenz.md    Variante A/B mit Hypothese
│   ├── morgen-briefing.md        Fortschritt, Engpass, Entscheidungen
│   ├── deal-alarm.md             Risiko mit Beleg und Rettungsentwurf
│   ├── meeting-vorbereitung.md   Call-Plan auf einem Bildschirm
│   ├── linkedin-post.md          aus einer Sprachnotiz zum Entwurf
│   └── health-check.md           still oder Befund mit Vorschlag
├── playbooks/
│   ├── zustellbarkeit.md         Domains, SPF/DKIM/DMARC, Warm-up, Placement
│   ├── kennzahlen.md             Mails je Positiv, Schwelle 400, umbauen statt hochfahren
│   └── zielgruppe-aus-positiven.md
└── lernen/                   Signale und belegte Erkenntnisse
brain/                        Firmen-Brain: company, accounts, people, meetings, decisions, learnings, inbox
loops/                        Loop-Standard, Vorlage, Hub-Loop (Wochenplan aus allen Loops)
ergebnisse/                   was du in der Hand hältst: Zielgruppe, Sequenz, Wochenplan
firma/                        dein Kontext: Angebot, Zielgruppe, Belege, Stil, Kennzahlen, Werkzeuge
vorlagen/
├── antworten.md              positiv, später, kein Bedarf, falsche Person, Abmeldung, Preisfrage
├── linkedin-vernetzung.md    Vernetzung und Follow-ups
├── angebot.md                Entscheidungsangebot und finales Angebot
├── meeting-leitfaden.md      Fragen je Gesprächsstufe statt Pitch
└── mcp.cegtec.example.json   optionale MCP-Anbindung
ops/
├── board.md, prioritaeten.md, tasks/, inbox/, logs/, security/
└── scripts/                  neue-aufgabe.sh, board-status.sh
.githooks/pre-commit          Commit-Sperre für Schlüssel (einschalten, siehe oben)
lead-magnets/                 gemeinsamer Ordner für Outbound und LinkedIn
```

## Skills

`setup` · `weekly-plan` · `set-goal` · `delegate` · `morning-briefing` · `score-result` · `feedback-loop` · `self-check` · `meeting-prep` · `meeting-follow-up` · `offer-draft` · `deal-alert` · `cold-outreach-draft` · `reply-triage` · `linkedin-post` · `seo-geo-article` · `ai-visibility-check` · `security-gate` · `health-check` · `review-before-merge` · `brain-read` · `brain-write`

## Lizenz

MIT, siehe [LICENSE](LICENSE).

---

Gebaut und im Einsatz bei CegTec. Fragen, Ideen oder ein Fehler gefunden? Mach ein Issue auf, wir lesen jedes.
