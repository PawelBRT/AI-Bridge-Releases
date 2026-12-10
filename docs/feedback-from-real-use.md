# Feedback from real use

AI Bridge is the author's own tool. The author used it every day across Claude, Codex and
Antigravity chats. This page is a short, honest account of what worked, what was hard and
what is still open. It is not a test report and not a promise.

## What worked in live tests

- **Pairing** two chats of different assistants with the same word.
- **Waking** Codex and Claude chats from another chat.
- **Waking an Antigravity desktop chat** after typing `aibridge wait` in it (it listens
  until Antigravity is restarted).
- **A two-round team council** in which a Codex chat and an Antigravity chat answered by
  themselves: round 1 alone, round 2 with the other's answer, anonymously.
- **The permission button**, which removed the repeated "Allow?" questions of Antigravity for
  AI Bridge's tools.

## What was hard, and what was done about it

- **Forgetting to start listening again after Antigravity restarted.** The chat then looked
  paired but was not woken. Addressed with the short command `aibridge wait` and a
  "Listening: on / off" label in the window.
- **Typed messages sat in a queue** (an arrow with "Send Now") while a chat was listening.
  Addressed with a button that sets Antigravity to "Send Immediately".
- **The same permission prompt again and again** for each AI Bridge tool. Addressed with the
  permission button (one grant per tool; it can be reverted).
- **Pairing feedback was unclear.** Still open. In a council of the assistants themselves, they
  suggested (paraphrased) that the window should show a clearer state such as "pair created,
  wake ready", so that the user knows whether a message will really wake the other chat.
  These are the assistants' suggestions, not a plan.

## What is still not verified

- Installation on a clean computer (everything so far ran on the author's computers).
- Waits longer than 25 minutes.
- Code signing: the installer is not signed, so Windows may show a SmartScreen warning.
- Larger teams and other mixes of assistants.

If you try it, a short report through [Issues](../../../issues/new/choose) helps, following
[SUPPORT.md](../SUPPORT.md). Never paste private data.
