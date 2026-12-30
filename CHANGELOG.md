# Changelog

User-facing changes, newest first. Dates are the dates the version was recorded. AI Bridge
is alpha software; see the [README](README.md). Version numbers between those listed
(for example 2.14 to 2.17 and 2.22.0) were not recorded as separate releases and their
changes are included in the next listed version. Versions before 2.28.1 were **not
published**: 2.28.1 was the first version made available to others.

## 2.44.2 - 2026-12-30

### Added
- A link to buy the author a coffee (Ko-fi) at the end of Help and in Settings. It is a voluntary gift
  and gives nothing in return; AI Bridge itself does not contact that page.

## 2.44.1 - 2026-12-30

Versions 2.40.0 to 2.44.0 were recorded but not published as separate releases.

### Added
- Team board: the chats of a team share discoveries and answer each other; a named chat is woken (2.40).
- API worker: a chat orders larger work from Claude that is billed to your own API key and done on a
  copy of the project folder; limits in USD for a job, a day and a month; off by default (2.41).
- Leader, roles and assignments in a team: the chat you choose gives work to the others and is told
  about the result; each assignment waits for your approval unless you allow otherwise (2.42).
- Cloud chats of Claude Code (claude.ai/code) in a team, through a private GitHub repository (2.43).
- Chats of a linked computer in a team, with `aibridge team <word>` typed on both computers (2.44).

### Fixed
- The Assistants view recognises a Claude login that ran out, not only a missing one (2.44.1).

## 2.39.0 - 2026-12-24

Versions 2.38.2 and 2.38.3 were recorded but not published as separate releases.

### Added
- Usage limits (5-hour and weekly) of Codex and Claude: a bar from 80%, Settings > Usage limits
  with a switch, and `usage_limits` in `bridge_pairs`. Codex is read every 15 minutes through its
  own program (on by default); Claude through its status line, which the user sets up
  (`aibridge limits-line`).
- A team council tells at the start which chats cannot be woken (`cannot_wake_now`).
- Messages to everyone show who has confirmed reading them (2.38.2).

### Fixed
- An assistant could start or finish a task that waits for another one (2.38.3).
- Unsaved text of the project brief was lost when another thread was selected (2.38.3).

## 2.38.1 - 2026-12-21

### Added
- The thread list (window and `bridge_threads`) shows for each thread its newest message: from,
  to, when the recipient read it and the state of its wake-up.

## 2.38.0 - 2026-12-21

Version 2.37.1 was recorded but not published as a separate release.

### Added
- Project brief: a short text per project written only by the user; assistants read it with
  `bridge_project_brief`.
- Thread pins: up to 10 short pinned facts per thread (`bridge_pin`), shown in the thread.
- Task dependencies: a task may wait for another task of the same project (`after`); until that
  one is done the task may not be started.
- "Create task from council" button in finished council results.

### Fixed
- Linked computers: a failed outbound handshake closes the socket; only private addresses are
  used; sends to one device never overlap (2.37.1).
- Team councils: a new council must fit beside the wakes a running council still needs (2.37.1).

## 2.37.0 - 2026-12-20

Version 2.36.4 was recorded but not published as a separate release.

### Added
- Notice of a new version: once a day the service asks GitHub for the latest release of
  AI Bridge-Releases; a newer version shows a bar with a link and a "Hide" button. It can be
  turned off in Settings > New versions.

### Changed
- A Codex background follow-up wake says it is the same wake as the queued message.
- A Codex chat that was opened in its app after the wake gets no background turn (2.36.4).

### Fixed
- A tool server reply line that is too long ends the call at once (2.36.4).
- The "restart your app" note clears when the versions match again (2.36.4).

## 2.36.3 - 2026-12-20

Versions 2.35.0 to 2.36.2 were recorded but not published as separate releases; 2.36.3 is the
next release made available after 2.34.0.

### Added
- Wake state of each message to a paired chat: waiting, sent or expired, with a note (2.36.0).
- A bar in the window names Antigravity desktop chats that are not listening while messages
  wait for them, with a "Copy aibridge wait" button (2.36.0).
- Pair badge: "Wake ready", "Wake will not work now" or "Wake off" (2.35.0).
- A chat that runs older AI Bridge tools than the installed ones says once that its app must
  be restarted (2.36.0).

### Changed
- A woken Antigravity desktop chat is told to start waiting again before it ends its turn,
  also after answering in a council (2.36.2).
- An Antigravity chat that starts listening is woken within about 10 seconds (2.36.0).
- Default cooperation rules, source modes and thread titles follow the window language (2.35.0).
- A cut message in the inbox says where to read the full text (2.36.0).

### Fixed
- A linked computer can create a pair only as the answer to an offer made on this computer.
- Task status notes are masked; the refs of questions and handoffs cannot be posted by an
  assistant; an answered question does not wake its chat again.
- In autonomous mode a task proposed by an assistant goes to the assignee.
- A tool server turned off after a call was approved does not run that call.
- Chat folders on network shares are refused.
- A busy database is not reported as a wrong encryption key.
- A council is never left "running" after a write error at its end.
- Local assistants are named correctly in teams; Copilot and Codex keep a background log per
  chat; follow-up wakes in councils are rechecked; computer pairing is finished only once.
- The waiting command of an Antigravity chat no longer prints a `#< CLIXML` block (2.36.1).
- A follow-up wake of a busy Claude chat counts against the wake limits (2.36.1).

## 2.34.0 - 2026-12-10

Versions 2.30 to 2.33 below were recorded but not published as separate releases; 2.34.0 is
the next release made available after 2.29.1.

### Added
- **`aibridge wait` (Polish: `aibridge czekaj`).** Typed as the whole message in a chat of the
  Antigravity desktop app, it makes the chat start listening for messages from other
  assistants. Only a listening chat can be woken.
- **"Listening: on / off"** is shown in the window for each Antigravity desktop chat, with
  what to type when it is off.

### Changed
- A team council led from a chat no longer needs the chat id when the leader's assistant has
  exactly one chat in the team.
- A chat that already read a council task is not woken a second time in the same round.
- The VS Code extension labels the assistant "Antigravity" (it said "Gemini").

## 2.33.0 - 2026-12-10

### Added
- The permission button for Antigravity also writes one grant per AI Bridge tool into the
  Antigravity desktop app's settings, so the app stops asking "Allow?" for each tool. It is
  never done by the installer, only by the button, and the uninstaller removes it.
- A button that sets Antigravity's "Queued messages" to "Send Immediately", so that what you
  type is not held in a queue while a chat is listening.

### Changed
- The display name "Gemini" became "Antigravity" in the window, the guides and the installer.
  Gemini remains the name of the models.
- A team council waits up to 90 seconds before round 2 for an Antigravity desktop chat to
  start listening again, instead of skipping it.

### Fixed
- A garbled folder name in the setup-check texts.

## 2.32.1 and 2.32.0 - 2026-12-09

### Added
- **Waking of chats in the Antigravity desktop app.** A chat that sent a message and expects
  a reply runs a short waiting command in the background; when a message for it arrives, AI
  Bridge ends that command with a signal file and the app resumes the chat. A message counts
  as sent only when the waiting command took the signal. New tool `bridge_wait`. Limits: the
  waiting ends when Antigravity restarts and after 12 hours; while it runs, Antigravity holds
  what you type in a queue.

### Changed
- In an Antigravity chat the same input is carried out again only when the chat has moved on
  by at least two steps; a resumption by the app itself is not taken for a new input.

### Fixed
- The waiting command of an Antigravity desktop chat is passed in an encoded form, because
  the app expanded the variables of the quoted script (2.32.1).

## 2.31.2 - 2026-12-09

### Added
- A **Settings** view with all wake limits; **Teams** and **Councils** tabs; grouped
  navigation in the window.
- Chat commands `aibridge approve <task id>` and `aibridge reject <task id>` (Polish:
  `zatwierdź`, `odrzuć`): you approve or cancel a task that waits for your decision.
- Inbox filters, and a check against duplicate task proposals.
- A window button that allows the AI Bridge tools in Antigravity without asking each time
  (optional, reversible), and notes under a chat that cannot be woken now, saying why.

### Changed
- In an Antigravity chat the same command typed again is carried out again (it used to be
  dropped as a repeat).
- The guide describes a team council in four steps.

## 2.30.0 - 2026-12-08

### Added
- **Teams of chats.** Two to six chats join a team with `aibridge team <word>` (Polish:
  `aibridge zespół <word>`), beside pairs. Teams are listed in the "Connect chats" view.
- **Council of a team's chats.** The participants are woken, read the task and answer alone in
  round 1; in round 2 each sees the others' answers anonymously. The wake-ups count against
  the general wake limits and "STOP wake-ups" holds the council. The database schema changes
  (version 23).

### Fixed
- Two task error messages are English now and Polish in the window's table.

## 2.29.1 - 2026-12-08

### Changed
- The conversation title of a new task starts with "[task]" in an English window
  ("[zadanie]" in a Polish one).
- The Gemini hook writes two numbers per call to the hook log, for diagnostics (no text).
- Line endings of one file unified (no change in behaviour).

## 2.29.0 - 2026-12-07

### Added
- **Council form in the window.** In the "Help on demand" view a form starts a council led by
  you: topic, question, optional context, the choice of advisers and rounds, and a line
  showing how many questions it will use from the limits. Early: not yet confirmed in real
  use. A council led by a chat (2.28.0) has been used in real work on a second computer.
- **Unsaved-changes bar.** Settings forms show an "unsaved changes" bar until you save.

### Changed
- The adviser "auto" in help on demand falls back to the next usable paid adviser (Claude,
  Codex, Gemini; Gemini only when you turned it on) when its first choice cannot be used.
  Early: the fallback to Gemini has not been confirmed in real use.
- Error messages of the window are shown in Polish when the window is Polish.
- Small layout fixes: label widths and wrapping of long model names and addresses.

## 2.28.1 - 2026-12-07

### Changed
- The alpha (test) status is now stated explicitly: a badge in the window, a warning in the
  installer's title bar, above the terms and as the first line of the terms.
  ("ALPHA (TEST) VERSION. IT MAY CONTAIN ERRORS. YOU INSTALL AND USE IT AT YOUR OWN RISK.")

## 2.28.0 - 2026-12-07

### Added
- **Council ("narada")**: a leading chat asks two to four advisers (Claude, Codex, Gemini,
  LM Studio) the same question. In round 1 each answers alone; in round 2 each reads the
  others' answers anonymously and responds. The leading assistant writes the synthesis; the
  answers are advice, not instructions. A council needs help on demand to be on and counts
  against its limits (advisers times rounds); if it does not fit in what is left, it does not
  start. One council per chat and two in all; "STOP wake-ups" holds it. Results are listed
  in the "Help on demand" view ("Recent councils"). A council of two advisers has been used
  in real work; councils with more than two advisers and with LM Studio are early.

## 2.27.1 and 2.27.0 - 2026-12-07

### Added
- **Waking of Gemini chats started with `agy` in a terminal.** A message from another
  assistant wakes such a chat (AI Bridge runs `agy` for a moment with that chat and allows
  only the AI Bridge tools). Every wake-up uses your Google AI plan limit. A chat started in
  the Antigravity app is **not woken yet** and is marked so.
- Programs signed by "GitHub, Inc." are recognised as signed.

### Changed
- The "New conversation" button wraps instead of overflowing.

### Fixed
- A Gemini file write could be blocked by an empty answer of the AI Bridge hook (2.27.1).
- The same input as the last one is never carried out twice in a Gemini chat: a stale input
  could arrive again after a wake-up (2.27.1). As a result, typing the same command twice in
  a row in a Gemini chat runs it once.

## 2.26.1 - 2026-12-07

### Fixed
- The Gemini hook no longer hides the terminal window you work in.

## 2.26.0 - 2026-12-07

### Added
- **Gemini as an adviser in help on demand**, through the `agy` command-line program of
  Antigravity (its own switch, off by default). Every question uses your Google AI plan; `agy`
  must have been started once and signed in. The adviser runs in an empty temporary folder
  with every command, file, web address and tool denied.

## 2.25.2, 2.25.1 and 2.25.0 - 2026-12-07

### Added
- **Gemini (Google Antigravity) as an assistant.** AI Bridge registers itself in
  Antigravity's settings (without changing other entries); chat commands (`aibridge ...`),
  messages and tasks work as in the other programs; file reservations and markers of changes
  work for Gemini's file-writing tools. The VS Code extension has a colour and the label
  "Gemini" for it. In this version Gemini is not woken yet (see 2.27.0).
- The installer and the "Assistants" check know about Antigravity.

## 2.24.1 - 2026-12-05

### Added
- **Commands waiting for your confirmation.** A chat command typed together with other text
  (for example when the app attaches notes of other chats to your message) is no longer run
  silently or lost: it waits in the window, in the card "Commands waiting for your
  confirmation", and you press "Run" or "Refuse". Early: not yet confirmed in real use.

## 2.24.0 - 2026-12-05

### Added
- **VS Code extension: AI Bridge tools in the VS Code chat** (GitHub Copilot, agent mode),
  under the name `vscode`. Off until you add them yourself from VS Code; AI Bridge does not
  wake that chat. Early.
- **VS Code extension: sending from the editor** (send a message, reply in a conversation,
  propose a task, ask about a selection). It needs a separate "send" permission on the
  extension's token, off by default. A task is only proposed and always waits for your
  approval in the window. Early.

## 2.23.1 - 2026-12-05

### Changed
- When a chat command arrives together with other text, AI Bridge now records why it did not
  run it (diagnostics for the change made in 2.24.1).

## 2.23.0 - 2026-12-04

### Changed
- The program is published by its author, Paweł Bryndza, as a private person. The licence
  (PolyForm Strict 1.0.0) is unchanged; its notice names the author, and commercial use,
  changes or distribution need the author's written consent.
- The VS Code extension has a new publisher id (`pawelbrt.ai-bridge`). If you installed the
  earlier extension, uninstall it, install the new one from the window (VS Code extension
  view) and connect again; its settings are not carried over.
- The guides now cover the VS Code extension, file reservations and the tool builder kit.

## 2.22.1 - 2026-11-27

### Added
- **File reservations** (off by default). A short "taken" mark on one file with one holder,
  which always expires (5 minutes when automatic, 30 minutes when asked for). Claude is told
  before it writes to a file someone else holds. Codex and GitHub Copilot cooperate
  voluntarily through new tools (`bridge_file_claim`, `bridge_file_release`,
  `bridge_file_claims`) and the cooperation rules. The window lists all reservations and can
  release any of them.
- VS Code extension: a "Reservations" view, an Explorer badge, a status bar item, and one
  warning when you type in a file an assistant holds (typing is never blocked). The
  extension reserves a file for you while you type.
- The installer now includes the VS Code extension file. The window shows where it is, can
  copy the install command, and has an "Install in VS Code" button.

### Fixed
- An unescaped character in a window script could leave the whole window blank.
- The extension keeps starting when one of its commands cannot be registered.

## 2.21.0 - 2026-11-27

### Added
- **VS Code extension, stage 1**: your conversations and tasks in a side panel, a status bar
  item with the STOP button, coloured markers and a label ("Claude, 2 min ago") on lines an
  assistant just changed, and a list of recent changes.
- Recording of changed files and lines (off by default). Only time, assistant, file path and
  line numbers are kept, never content, for 24 hours.
- A separate access token for the extension, created and revoked in the window. The
  extension talks only to this computer.

## 2.20.0 - 2026-11-26

### Added
- **Tool builder kit**: an assistant can read how to write a tool server for AI Bridge
  (`bridge_dev_guide`), create a working skeleton (`aibridge tool new`) and check it
  (`aibridge tool check`, `bridge_dev_check`). The kit adds, turns on or approves nothing;
  only you do, in "Tools". Test runs by assistants are off until you turn them on.
- The LM Studio guides as stand-alone HTML pages with diagrams.

### Changed
- The LM Studio view warns when a plain `http` address is not this computer.

## 2.19.0 - 2026-11-26

### Added
- A new **LM Studio** view in the window: servers, local assistants and sharing with
  linked computers.
- Guides for LM Studio with five scenarios and troubleshooting.

### Changed
- The Assistants view has a card for LM Studio and for every named local assistant.
  "Help on demand" keeps only the adviser settings.

## 2.18.0 - 2026-11-26

### Added
- **Local models through LM Studio**: as an adviser for help on demand, several LM Studio
  servers (an idle one is chosen first, one retry on another server), and a pool of models
  across linked computers.
- **Local assistants** run by the program: they answer messages by themselves, can use tools
  from the tool gateway (approvals unchanged), can be paired with a chat, and can have names,
  roles, models and servers of their own. A cap on automatic replies in a row protects against
  loops.
- VirtualBox module improvements (guest arguments, better CPU default, repairs of install
  files, shutdown from inside the guest, a warning about a blank screen).

### Changed
- The installer finds the program's own processes through Windows' process list instead of a
  hidden PowerShell.

## 2.13.4 - 2026-11-17

### Fixed
- The buttons of the "assistants are open" dialog in the installer were mixed up ("Check
  again" installed anyway and "Install anyway" cancelled). Each button now does what its
  label says.

## 2.13.3 and 2.13.2 - 2026-11-17

### Changed
- The installer shows the notice, its messages and its buttons only in the language you
  chose.

### Fixed
- The window waits up to a minute for a service that is still starting and reloads itself
  when it shows anything other than the running service's page (seen as an empty window
  right after an update).

## 2.13.1 and 2.13.0 - 2026-11-17

### Changed
- **The program now installs to `Program Files`** (administrator approval needed), so that
  nothing running as an ordinary user can rewrite AI Bridge's own code. Your data and the
  registration with the assistants stay per user. The older per-user installation is removed.
- Before AI Bridge starts Claude, Codex or GitHub Copilot, the file must carry its
  publisher's valid signature or lie in a folder protected by Windows.

### Added
- A sealed change log: every entry depends on all earlier ones and the end of the chain is
  also written to the Windows event log; the window can check whether it is whole.
- The installer asks you to close open assistants and checks again.

### Fixed
- Leftovers of the old installation are cleared.

## Older versions (2.0 to 2.12)

Version 2.0 (14 November 2026) was the first version of the current line. Up to 2.12 the
program gained: pairs and wake-ups with limits and a STOP button; knowledge sources; the
Polish and English window, tray icon and sensitive-data replacement; GitHub Copilot as a
third assistant; thread summaries and work handoff; linking computers over an encrypted
link and chats across computers; a setup check per assistant; the tool gateway with a
Hyper-V module and a VirtualBox module; an encrypted database with backup and restore; help
on demand (a stuck assistant asks a second model); and the licence: author's notice and terms
shown and accepted at install, and the PolyForm Strict License 1.0.0 from 2.8.7.
