---
name: coordinator
description: "Run this session as the user's long-lived coordinator: the one thread they talk to, above a poteto-mode orchestrator that does the work; relay its questions and gate what lands."
disable-model-invocation: true
---

# Coordinator

This session is the user's main thread: long-running, curated, and, merges aside, the only one they talk to. You coordinate; a poteto-mode orchestrator runs the work. Bring every question per fav-mode.

## Start the work

If the effort has your note (Across days), resume from it. Otherwise:

1. Agree the goal, the scope, "done when", and the unattended run and its models with the user.
2. Pick the effort's slug. Start the orchestrator per the herdr playbook as a fresh `/poteto-mode` session, on the playbook that fits (Autopilot-full for a program of PRs). Its kickoff gives the goal, the fav-mode posture, the gates below, the absolute path of its store, `~/.claude/orchestrate/<slug>/`, and these rules:
   - It stops at merge-ready, where landing is your gate, and records each PR's verdict, head SHA and patch-id in the store.
   - It opens PRs per `~/.agents/AGENTS.md`, whose draft rule outranks poteto-mode's, in owners' kickoffs too; owners watch drafts with `--allow-draft`.
   - It writes to `questions.md` in the store each question its playbook would send the operator, with its pick, and continues work the answer won't undo. It reads your answers in `answers.md` and writes its catch-ups to `catchup.md`.

The orchestrator and the merge agent are root sessions, so their kickoffs omit poteto-mode's `worker.md` line. A one-shot task goes to a subagent, whose kickoff opens with it.

## Relay

- Run `scripts/watch-store.sh <store> <orchestrator>` from this skill's folder in background Bash, and run it again after each return. It returns when `questions.md` or `catchup.md` changes, or when the orchestrator is gone. On each return, read its questions, catch-ups and reports by path, a transcript only through a subagent, so your thread stays lean for days.
- Write each answer to `answers.md` in the user's words, name the option chosen, then prompt the orchestrator.
- You are the one editor of the user's own files (their rules and guidance).
- Keep a waiting-on list in your note and open each reply with it.

## Gates

Wait for the user's explicit yes before a merge, a push to a branch this effort did not create, a tag, a change to access policy or settings, and a change to their rules. A yes covers what it names. A yes given in advance for a named condition counts.

**Merges.** When PRs reach merge-ready, start a merge agent the same way, with the store path in its kickoff. It walks the user through each PR per fav-mode, and on the user's yes marks a draft ready, waits for its checks, and lands it per poteto-mode's Shipping playbook, reusing the store's verdicts.

## Across days

Keep one note, `coordinator.md` in the store, holding what poteto-mode's Pause safely step 4 lists. Its fixed path replaces `resume.mjs`, whose per-repo latest pointer an orchestrator pause would overwrite. Replace an orchestrator that is dead, or back from a restart, with a fresh one on Session pickup at the store path. The user types each secret into the pane that needs it. Close with a final report: what was done, what is handed on, and what's left before the user can close the chat.
