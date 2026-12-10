# Tools

Which connections are available in Claude Code. Filled in by `/setup`, maintained by the master agent. Every agent checks here before it acts: if its tool is missing, it delivers a draft and reports the gap. Overview per agent: `docs/werkzeuge.md`.

Recommended connections: GTM GOAT MCP (`https://app.cegtec.net/api/mcp`, workspace key, or the `gtm` plugin from `locagoi/gtm-outbound-skills`) for sequences, sending, reply triage and campaign analytics; Research Agent MCP (`https://research-agent.net/mcp/`, plugin `cegtec/lead-research-skills`) for company lists, contacts, enrichment and ICP checks.

| Tool | Connected? | How (MCP server, script, manual) | May write? | As of |
|---|---|---|---|---|
| CRM | no | | | |
| Mailbox (email) | no | | drafts only | |
| Calendar | no | | | |
| LinkedIn tool | no | | | |
| Sequence tool (sending) | no | | | |
| Data source (companies, contacts) | no | | | |
| Contact check (email validation) | no | | | |
| Placement test | no | | | |
| Website repository | no | | | |
| Search Console / Analytics | no | | | |
| Call recording (transcripts) | no | | | |
