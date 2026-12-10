# The guard: a check before publishing

After `/setup`, your real offer, your target group and your contact details are in the clone. That is intended. But they must not become public by accident: through a fork, a push to a public repo or a copy of the working tree.

`scripts/check-generic.mjs` checks for this before it happens.

```bash
node scripts/check-generic.mjs            # working tree (including unsaved and new files)
node scripts/check-generic.mjs --history  # additionally every commit in the history
node scripts/check-generic.test.mjs       # test of the guard itself
```

Exit 0 means clean, exit 1 means findings, exit 2 means some files could not be read and the result is **not** clean (the guard names them). On findings: replace the value with a placeholder or move it to a configuration outside the repo.

## What it looks for

Only patterns, no names:

| Pattern | Why |
|---|---|
| real email address | an address that actually reaches someone does not belong in the repo |
| key-shaped string | credentials live in `.env` or `.mcp.json`, never in the tree |
| absolute home path | reveals a user name and does not work for others |
| bare UUID | database, workspace and document IDs name a live system |
| hardcoded live domain (only `http(s)://` links) | use placeholders like `example.com` or `YOUR_*` |

It deliberately carries **no list of company or customer names**. A list of the names you want to protect would publish them in the act of protecting them. Check names with a private list outside this repo.

## The one documented exception

The link to the maintainers' product documentation (`https://www.cegtec.net/gtm-goat/docs/`) appears in the optional "Connect to GTM GOAT" section of the READMEs, in `docs/werkzeuge.md`, `docs/waechter.md` and `vorlagen/README.md`. It is allowed **only as a URL with exactly this prefix and only in these five files**. Any other live domain, and this domain anywhere else, still triggers. The test covers this.

With `--history` the guard reports exactly one accepted hit from the very first commit (a link to the maintainers in the old README). The history is not rewritten. Only this one tuple of commit, rule, file and match (`ACCEPTED_HISTORY`) is accepted; everything else in that commit is reported like any finding. The accepted hit is shown during the run, not hidden.

## Limits

- The guard finds patterns, not meaning. A customer name in running text goes unnoticed.
- Each hit on a line is judged separately. Allowed hosts apply only if the host is exactly that name or a subdomain of it (`docs.github.com` yes, `notgithub.com` and `github.com.firma.de` no).
- The domain rule only knows `http(s)://` links. It does not detect bare domains (`www.firma.de`) or `git@host:` addresses.
- It runs by hand. It does not run in a CI pipeline yet.
- It does not replace a look at `firma/`, `ergebnisse/`, `ops/` and `docs/lernen/` before publishing. The safest option remains: keep your working tree in a **private** repo.
