# Changelog

User-facing changes, newest first. Dates are the dates the version was recorded. AI Bridge
is alpha software; see the [README](README.md). Version numbers between those listed
(for example 2.14 to 2.17 and 2.22.0) were not recorded as separate releases and their
changes are included in the next listed version. Versions before 2.28.1 were **not
published**: 2.28.1 was the first version made available to others.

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
