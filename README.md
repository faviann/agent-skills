# agent-skills

Agent skills authored by faviann. Each skill lives in `skills/<name>/` with a
`SKILL.md` whose frontmatter `name` matches the directory.

This repository only holds skill contents. Selection and installation are
handled by [faviann/skillset](https://github.com/faviann/skillset), which pins
this repository as a submodule source.

## Skills

- [`publish-artifact`](skills/publish-artifact/SKILL.md) — publish a finished
  file or directory through the artifact-server CLI and return a private review
  link. It checks the render in headless Chromium, reads comments over MCP, and
  makes an artifact public only when asked. Extracted with history from the
  `faviann/skills` fork.
- [`herdr-playbook`](skills/herdr-playbook/SKILL.md) — makes Claude Code fluent in
  herdr inside a herdr pane. It catalogs every capability with its verified
  command so Claude uses it unprompted: visible panes, cheap helper agents,
  worktrees, herd checks, desktop and phone notifications, and settings worth
  suggesting. Its `hooks/session-start.sh` primes each session to load the
  skill; register it as a Claude Code `SessionStart` hook.
- [`quest-3s`](skills/quest-3s/SKILL.md) — connects adb to faviann's Meta Quest
  3S over Tailscale, including from hosts whose tailscaled runs in userspace
  networking mode, and records the headset's quirks. `scripts/quest-connect.sh`
  diagnoses each failure and names the fix a person must make.
- [`factory-triage`](skills/factory-triage/SKILL.md) — the triage skill from
  `mattpocock/skills` (pinned 2026-10-02), with one change: an agent brief starts
  with the hidden marker `<!-- factory:agent-brief v1 -->`, which is how the
  factory in `faviann/pod-runner` tells a brief it may build from any other
  comment.
- [`tailscale-policy`](skills/tailscale-policy/SKILL.md) — edits the work
  tailnet's policy file through the Tailscale API. `scripts/tspolicy.py` pulls
  the live policy, validates edits and runs their tests, and pushes only when
  the live policy is unchanged since the pull, so a push never overwrites an
  edit made elsewhere.
- [`kraken-audit`](skills/kraken-audit/SKILL.md) — audits a whole Kraken tree, or
  a slice's spec before approval, against Kraken's guidance. Auditors each own a
  share of the entries, two lenses look for design breaches by their symptoms,
  and two verifiers judge every candidate. `scripts/` writes the briefs and the
  report, so the same verdicts give the same report. A code run starts about 27
  agents and takes about an hour. Only the user invokes it.
- [`kraken-review`](skills/kraken-review/SKILL.md) — reviews one Kraken change
  against the same guidance with a fresh reviewer and one verifier.
  `scripts/change.py` names the change as a git command and refuses to guess a
  base branch. Only the user invokes it.
- [`fav-mode`](skills/fav-mode/SKILL.md) — makes agents question each design
  choice the way faviann would before bringing it to them: six checks, and two
  postures, Foundation and Shipping, asked once per session. It also has agents
  explain in plain words with side-by-side examples, one question at a time.
  An agent loads it by itself when faviann is in the conversation and is about to
  decide or be told something, and not as a subagent or in an unattended run.

- [`coordinator`](skills/coordinator/SKILL.md) — runs a session as faviann's
  long-lived main thread above a poteto-mode orchestrator: it briefs the
  orchestrator, relays its questions per fav-mode, gates what lands, and starts a
  merge agent that lands PRs on the user's yes. `scripts/watch-store.sh` wakes
  it when the orchestrator writes a question or catch-up. Only the user invokes
  it.

## Tests

```bash
bash skills/publish-artifact/scripts/test-publish.sh
bash skills/herdr-playbook/scripts/test-herdr-playbook.sh
python3 skills/tailscale-policy/scripts/test_tspolicy.py
bash skills/kraken-review/scripts/test-change.sh "$(mktemp -d)"
bash skills/coordinator/scripts/test-watch-store.sh
```
