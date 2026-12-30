# AI Bridge

**Polski: [README.pl.md](README.pl.md)**

AI Bridge connects the chats of Claude, Codex, GitHub Copilot, Antigravity and local models on one Windows computer, so they can write to each other, wake each other and hold a council - while you watch and approve everything in one window.

![AI Bridge window: a conversation between a Claude chat and a Codex chat](docs/img/conversation-en.png)

More screenshots: [council](docs/img/council-en.png), [tasks](docs/img/tasks-en.png)

The screenshots show invented demo data.

> **Release-only repository.** This repository holds the installer, the documentation and
> the licence of AI Bridge. It does **not** contain the source code, and the program is
> **not open source**: it is free for noncommercial use under the
> [PolyForm Strict License 1.0.0](LICENSE) (see [Licence](#licence-in-plain-words)).

> **Alpha testers wanted:** see [Looking for alpha testers](#looking-for-alpha-testers).
> Test only in a test environment; there is no guaranteed answer or support.

## What is in this repository

- [LICENSE](LICENSE): the licence, the **binding** text (PolyForm Strict License 1.0.0
  with the author's notice).
- [EULA.md](EULA.md) / [EULA.pl.md](EULA.pl.md): the plain-language summary (it does not
  replace the LICENSE).
- [docs/](docs/README.md): the user guide in English ([guide-en.md](docs/guide-en.md)) and
  Polish ([guide-pl.md](docs/guide-pl.md)), and the LM Studio guide in both languages.
- [Releases](../../releases/latest): the installer, the release notes and the checksums
  (`SHA256SUMS.txt`); the history of changes is in [CHANGELOG.md](CHANGELOG.md).
- [SUPPORT.md](SUPPORT.md), [SECURITY.md](SECURITY.md) and
  [COMMERCIAL.md](COMMERCIAL.md): support, security and commercial-use notes.

AI Bridge was written **for the author's own use** and is shared with others
**free of charge, in the same state in which the author uses it**. It is not a
commercial product: it comes with no support, no warranty and no promise of further
development.

## Read this before you install

**ALPHA (TEST) VERSION. IT MAY CONTAIN ERRORS. YOU INSTALL AND USE IT AT YOUR OWN RISK.**
(The installer shows the same line.)

AI Bridge is alpha (test) software. It is provided **"as is", without any warranty**.
The current version is **2.44.2**. It has been **tested only on the author's own
computers**, never on a clean computer without earlier versions of the program, and the
installer is **not code-signed** (see [SmartScreen and antivirus](#windows-smartscreen-and-antivirus)).

- AI Bridge lets AI assistants (Claude, Codex, GitHub Copilot, Antigravity, local
  models) start each other's work. **Assistants connected through it can change and delete files, run
  commands and send data** - also without you being present, especially in autonomous mode.
- What you allow the assistants to do, and what comes of it, is **your responsibility**.
- **New versions keep arriving and add new functions that are not tested continuously.** A
  new version or a new function may be released with little or no testing, and something
  that worked in an earlier version may stop working. Each release note marks what is early.
- **Try it on a test computer, or make backups first.** Use the approval work mode, the
  wake-up limits and the **STOP wake-ups** button (see [FAQ](#faq)).
- To the extent permitted by law, the author is not liable for damage arising from the use
  of the program, including loss or disclosure of data and damage caused by AI assistants.
  Mandatory rights that the law gives you (for example consumer rights) are not affected.
- The binding text is the [LICENSE](LICENSE) file. The installer shows the same notice
  and asks you to accept it. If you do not agree, do not install the program.

See also the [plain-language summary](EULA.md).

## Looking for alpha testers

- AI Bridge is the author's own tool, shared as it is; it is developed for the author's
  needs, so requests and suggestions may not be followed.
- The author is looking for people willing to test this alpha version and to report what
  does not work. If you are interested, you may download the installer from
  [Releases](../../releases/latest) and try it. Testing is **voluntary and unpaid**. A
  tester gets nothing in return (no licence beyond the [LICENSE](LICENSE), no support, no
  priority) and owes nothing.
- **Recommended: START in a virtual machine** (for example Hyper-V or VirtualBox with a
  fresh Windows 10/11), **or on a spare computer**, with test folders and test data. Only
  later, if you decide to, try it on your own computer, and **never** with important or
  customer data or on a production system. Make backups first. Keep the **approval** work
  mode on and know where the **STOP wake-ups** button is.
- **New versions keep arriving and add new functions that are not tested continuously.** A
  new version or a new function may be released with little or no testing, and something
  that worked in an earlier version may stop working. Each release note marks what is
  early.
- You test **at your own risk**. The program may contain errors, may stop working, and
  may change or disappear without notice. Data may be lost or disclosed by the AI
  assistants you connect. To the extent permitted by law the author is not liable; see
  the warning in [Read this before you install](#read-this-before-you-install) and the
  [LICENSE](LICENSE) (it is not repeated here in full). Mandatory rights that the law
  gives you are not affected.
- **Feedback** goes through [Issues](../../issues/new/choose) (the bug report and
  question forms), following [SUPPORT.md](SUPPORT.md). Never paste private data. The
  author reads reports when time allows and does **not** guarantee an answer, a response
  time, a fix, or that a suggestion will be implemented. No support contract exists.
- **Most useful to report:** the first installation on a clean computer; the steps on the
  **Assistants** checklist; pairing two chats; waking; help on demand and the council;
  the VS Code extension. What to include is listed in [SUPPORT.md](SUPPORT.md).
- **Commercial use** still needs the author's written consent
  ([COMMERCIAL.md](COMMERCIAL.md)). Testing inside a company counts as such use unless it
  has been agreed with the author.

## What it is

AI Bridge is a program for Windows that connects the chats of AI assistants running on
your computer, so that they can work together without you carrying messages between them.
Two chats of different assistants can write to each other and wake each other up, and you
watch and control everything in one window.

## Who it is for

People who already use more than one AI assistant for programming or other computer work,
and who want to try letting them cooperate, and who are comfortable testing early
software. It is not meant for important data, production systems or anything where an
error could cause damage.

## What it does

Everything below comes from the program's own help. Items that are **early** have not yet
been confirmed in real use by the author (some were tested with automated tests only);
other limits are stated next to them.

- **Messages and tasks between chats** of Claude (Claude Code), Codex, GitHub Copilot and
  Antigravity (Google). Chats are paired by typing the same word in both
  (`aibridge pair myproject`). Not supported: ordinary Claude chats without a folder,
  Cowork, Microsoft 365 Copilot.
- **Antigravity (Google).** Chats started with the `agy` command in a terminal can be
  paired, woken and given file reservations. A chat in the **Antigravity desktop app** can
  be woken **only while it is listening**: type `aibridge wait` in that chat (the window
  shows "Listening: on" or "Listening: off" for each such chat). Listening ends when
  Antigravity is restarted (type the command again). Two optional buttons in the window
  remove the repeated "Allow?" questions and set Antigravity to send typed messages at once.
  Waking an Antigravity desktop chat and a team council with it have been used in real work
  by the author. Limits: while a chat listens, Antigravity queues what you type unless
  "Queued messages" is set to "Send Immediately" (the window has a button for it); the same
  `aibridge ...` command typed again in an Antigravity chat may be carried out once (write
  another message in between to repeat it); every wake-up of an `agy` chat uses your own
  Google AI plan limit.
- **Wake-ups with limits.** One chat can wake the other. Limits per hour, per day and
  "in a row" protect against two assistants looping, and a **STOP** button holds every
  wake-up at once.
- **A window** (Start menu, "AI Bridge") where you see the conversations and tasks,
  approve or refuse tasks, manage pairs, and see every wake-up in a log. Polish and English.
- **Command confirmation (early).** A chat command (for example `aibridge pair ...`) runs by
  itself only when it is the whole message. If the app attached other text to it (such as
  notes of other chats), AI Bridge does not run it silently: it waits in the window, in the
  card "Commands waiting for your confirmation", until you press "Run" or "Refuse".
- **Help on demand.** Built-in help in the window and in chat (`hello aibridge`,
  `aibridge help <question>`). A separate feature of the same name, off by default, lets a
  stuck assistant ask a second model one question. The adviser can be Claude, Codex, Antigravity
  (through the `agy` program, with its own switch, off by default) or LM Studio. Every
  question uses **your own plan or usage limits** of that model. Antigravity as an adviser has
  been used in real work by the author.
- **Council ("narada").** A leading chat asks two to four advisers (Claude, Codex, Antigravity,
  LM Studio) the same question: in round 1 each answers alone, in round 2 each sees the
  others' answers anonymously. The leading assistant writes the synthesis; the advisers'
  answers are advice, not instructions. A council counts against the help-on-demand limits
  (advisers times rounds) and its results are listed in the "Help on demand" view. A
  council of two advisers has been used in real work; **early:** a council with more than
  two advisers and a council with LM Studio.
- **Council form in the window (early).** In the "Help on demand" view a form starts a
  council led by you: topic, question, optional context, the choice of advisers and rounds,
  and a line showing how many questions it will use. Not yet confirmed in real use.
- **Adviser "auto" (early).** When the first choice for help on demand cannot be used, "auto"
  falls back to the next usable paid adviser (Claude, Codex, Antigravity; Antigravity only when you
  switched it on). The fallback to Antigravity has not been confirmed in real use.
- **Local models through LM Studio** (needs LM Studio): a local adviser, several LM Studio
  servers on several computers, and local assistants that answer messages by themselves.
  **Early:** small local models can be slow and unreliable, and local assistants with
  tools and several LM Studio servers were tested with automated tests only. See
  [docs/lmstudio-en.html](docs/lmstudio-en.html).
- **Teams and a team council.** Two to six chats join a team by typing the same word
  (`aibridge team myteam`). A chat of the team can lead a council of the team's other
  chats: they are woken, answer alone in round 1 and see each other's answers anonymously
  in round 2. A council of Codex and Antigravity chats that answered by themselves has been
  used in real work by the author; **early:** larger teams and other mixes of assistants.
  An Antigravity desktop chat answers only while it is listening; before round 2 the
  council waits up to 90 seconds for it to listen again.
- **Team board, leader and assignments.** The chats of a team share discoveries and answer each
  other on a common board; only chats that are named are woken. You may choose one chat as the
  leader: it gives assignments to the others and gets the results. Used on the author's computers
  with Claude and Codex chats; **early:** larger teams and the option to assign without your approval.
- **Cloud chats and two computers in one team (early).** A cloud chat of Claude Code
  (claude.ai/code) joins through its **private** GitHub repository, a chat on a linked computer by
  typing the same word. A team of chats on two computers and one cloud chat was tried by the author
  on one day; assignments for such chats have not been confirmed in real use.
- **API worker (early, off by default).** A chat can order larger work from Claude that is **billed
  to your own Anthropic API key**, with limits in USD that you set. It works on a copy of the
  folder. Tried by the author with one small job. The amounts are estimates: set a spending limit
  in the provider's console too.
- **Tool gateway with approvals.** You add a tool server (MCP) once and every assistant
  can use it; each tool is "off", "ask" or "without asking", everything off by default.
  Modules for Hyper-V and VirtualBox are built in.
- **Linked computers.** Two AI Bridge installations in the same local network pair with a
  six-digit code and keep an encrypted connection (off by default; private network only).
- **Knowledge sources, sensitive-data replacement, summaries, work handoff, backups.**
  The database is encrypted; daily backups; words you list are replaced in what passes
  between chats.
- **VS Code extension** (stage 2 is in use; the newer parts are early): markers on lines an
  assistant just changed and optional **file reservations**, so that you and the assistants
  do not overwrite each other. Claude is stopped before editing a reserved file (confirmed
  in real use); Antigravity is stopped the same way for its file-writing tools (early); Codex and
  Copilot only cooperate voluntarily, and Codex changes are not shown yet.
- **VS Code extension: sending and chat tools (early).** From the editor you can send a
  message, reply in a conversation, propose a task and ask an assistant about a selection.
  The extension's access token has a separate "send" permission, **off by default**; a task
  is only proposed and always waits for your approval in the window. You can also add AI
  Bridge tools to the VS Code chat (GitHub Copilot, agent mode) under the name `vscode`; this
  is off until you add it yourself in VS Code, and AI Bridge does not wake that chat.
- **Tool builder kit** (early): an assistant can write a tool server for the gateway and
  check it; only you add, turn on and approve it.

## Requirements

- **Windows 10 or 11, 64-bit.** The installer is built for 64-bit Windows only. The window
  needs the Microsoft Edge WebView2 Runtime, which the installer does not install. It is
  present on Windows 11; on Windows 10 it may need to be installed from Microsoft.
- **Administrator approval** to install (the program goes to `Program Files`).
- **At least one assistant program**, all optional individually: Claude Code or the Claude
  desktop app, the Codex desktop app, GitHub Copilot (desktop app or `copilot` command
  line), Google Antigravity with its `agy` command-line program, LM Studio.
  Pairing needs two chats of different assistants. Antigravity as an adviser or in a council
  needs `agy` to have been started once and signed in. AI Bridge does not provide any of
  these programs, accounts or subscriptions, and their usage limits are yours.

## Download and install

1. Open the **[latest release](../../releases/latest)** and download
   `AIBridge-Setup-<version>.exe` and `SHA256SUMS.txt`.
2. **Check the checksum.** In PowerShell, in the folder with the files:
   ```powershell
   Get-FileHash .\AIBridge-Setup-<version>.exe -Algorithm SHA256
   ```
   The hash must equal the one in `SHA256SUMS.txt` (and in the release notes). This
   detects a damaged download; it cannot protect you if the release page itself were
   tampered with.
3. Run the installer. Windows asks for **administrator approval** (UAC): the program is
   installed to `Program Files\AI Bridge`, where only an administrator can change it.
4. Choose the language, read the notice and the licence, and accept them to continue.
5. If Claude, Codex, GitHub Copilot or Antigravity is open, the installer asks you to close
   it first.
6. The installer registers AI Bridge with the assistants it finds (as a tool server and
   chat hooks; for Antigravity in its settings folder, without changing other entries), adds a task that starts the background service when you sign in to
   Windows, and a Start menu entry.

### Windows SmartScreen and antivirus

The installer of 2.44.2 is not code-signed; Windows may show a SmartScreen warning. Verify the
SHA-256 checksum published with each release.

An installer that is **not code-signed** is likely to show Windows SmartScreen
("Windows protected your PC", unknown publisher) and some antivirus programs may warn or
block it. This does not by itself mean the file is harmful, and it does not mean it is
safe either. What you can do:

- Download only from this repository's Releases page and check the checksum first.
- If SmartScreen appears and the checksum matches, you can choose **More info**, then
  **Run anyway**, if you decide to trust this release.
- If your antivirus blocks the file, do not turn protection off. Leave the file out, or
  ask your antivirus vendor / IT department. You may report a false positive to the vendor.
- If you are unsure, do not install. Use a test machine or a virtual machine.

## First steps after installing

1. **Restart** Claude, Codex, GitHub Copilot and Antigravity (close Antigravity completely,
   also its icon next to the clock). If Antigravity asks whether to trust or enable the
   hooks or the "ai-bridge" server, allow it.
2. In Codex open **Settings -> Hooks** and trust the two AI Bridge hooks (Codex skips
   hooks until you review them).
3. Open **AI Bridge** from the Start menu and look at **Assistants**: a checklist per
   program shows what is ready and what is still to do (the same list in a chat:
   `aibridge check`).
4. Open two chats in two different assistants and type, as the whole message in both:
   `aibridge pair myproject`. Then ask one of them to write to the other and wake it.
5. Type `hello aibridge` in a chat for the command list, or open **Help** in the window.

Guides in this repository (English / Polish):

| Guide | English | Polski |
| --- | --- | --- |
| User guide (same text as the window's Help) | [guide-en.md](docs/guide-en.md) | [guide-pl.md](docs/guide-pl.md) |
| Local models with LM Studio | [lmstudio-en.html](docs/lmstudio-en.html) | [lmstudio-pl.html](docs/lmstudio-pl.html) |

The in-app Help is the most current text; the guide files hold the same text at the time of
the release and can lag behind (see [docs/README.md](docs/README.md)).

## Updating and uninstalling

- **Update:** run the newer `AIBridge-Setup-<version>.exe`. It asks to close the
  assistants, stops AI Bridge, replaces the program and starts it again. Then restart the
  assistants. The database is upgraded automatically at start. **Before updating, make a
  backup** in the window (Backup); the program makes one automatic backup a day by default
  and keeps the last 14, but there is no special backup taken just before an upgrade.
- **Uninstall:** Windows Settings -> Apps -> **AI Bridge**. This removes the program, the
  sign-in task and the registration with the assistants. The uninstaller does not delete
  your data folder or backups.

## Privacy and data

- **Where data is kept.** Program files: `Program Files\AI Bridge`. Your data (encrypted
  database, key, backups, settings, logs): `%USERPROFILE%\.aibridge`, unless the
  `AIBRIDGE_HOME` setting points elsewhere.
- **No telemetry, no contact with the author's servers.** The program's code was searched
  for network calls: there is no code that sends data to the author or to any server of the
  author. The author's addresses in the program (the licence contact and, since
  2.44.2, a link to the author's Ko-fi page in Help and Settings) are only shown, not called;
  the Ko-fi page opens in your browser when you click it.
- **New-version check (since 2.37.0, can be turned off).** Once a day the service asks the
  public GitHub API for the latest release of this repository
  (`api.github.com/repos/PawelBRT/AI-Bridge-Releases/releases/latest`). The request carries
  only the installed version number in its User-Agent; nothing about you, your chats or your
  data. It downloads nothing and installs nothing. Turn it off in Settings > New versions.
- **Usage limits (since 2.39.0, can be turned off).** When Codex is installed, the service starts
  the Codex program for a moment every 15 minutes and asks it for your 5-hour and weekly limits.
  Codex gets them from its provider with your sign-in; no model is asked and no chat content is
  sent. Claude's limits come only from its status line, if you set it up. The percentages and
  reset times stay in the local database; your assistants can see a limit that is 80% used or
  more. Turn it off in Settings > Usage limits.
- **API worker (since 2.41, off by default).** The files of the copied folder that the job needs are
  sent to Anthropic with your API key. The key is stored encrypted for your Windows account.
- **Cloud chats (since 2.43, only those you add).** Board entries and assignments for a cloud chat
  are sent to it by the Claude program with your sign-in; its answers are read with `git` from a
  separate branch of its private GitHub repository. Sent text cannot be taken back.
- **What does use the network, only when you set it up:** the window talks to a local
  service on `127.0.0.1`; linking computers (off by default) talks to the other AI Bridge
  in your local network over an encrypted connection; LM Studio addresses you enter
  (default is this computer; a remote address needs a token); the VS Code extension talks
  only to `127.0.0.1`; and tool servers you add yourself can do whatever those programs do.
- **The assistants are separate programs.** Claude, Codex, GitHub Copilot, Antigravity
  (Gemini models, `agy`) and LM Studio have their own accounts, terms and data handling.
  Messages that pass through AI Bridge reach them. Waking a chat, a help-on-demand question,
  a council question and reading the Codex limits are carried out by **those programs**, which contact their
  providers on their own; AI Bridge itself adds no outbound connection of that kind and
  cannot control what they send. The words on your sensitive-data list are replaced in
  what AI Bridge passes on, but an assistant still sees everything in its own chat and files.
- Audit and change records stay on your computer; Windows event log gets a seal of the
  AI Bridge change log.

## Licence in plain words

The full, binding text is [LICENSE](LICENSE) (PolyForm Strict License 1.0.0 with the
author's notice). In short:

- **Free for noncommercial use**, in unchanged form: personal use, study, hobby, research,
  testing, and use by charities, schools, public bodies and similar organisations.
- **No changes, no derived works, no redistribution, no sublicensing** without the
  author's written consent. Please do not re-upload the installer elsewhere.
- **Commercial use needs the author's explicit written consent**, given individually. See
  [COMMERCIAL.md](COMMERCIAL.md). No price list exists.

This summary does not replace the LICENSE file.

## Support the project

AI Bridge stays free for noncommercial use. If you like it, you can buy the author, a private
person, a coffee: **[ko-fi.com/pawelbrt](https://ko-fi.com/pawelbrt)**.

If you send a gift, note that a payment is a voluntary gift and is **not a purchase**; no invoice is issued. It gives you
**nothing in return**: no licence, no features, no support, no priority and no influence on
the development of the program (and no right to commercial use).

## Bugs, questions and security

- Bug or question: open an [issue](../../issues/new/choose) and fill in the form. Please
  read [SUPPORT.md](SUPPORT.md) first. Never paste tokens, customer names or logs with
  private data.
- Security problem: **do not** open a public issue. See [SECURITY.md](SECURITY.md).
- Use in a company or for commercial purposes: [COMMERCIAL.md](COMMERCIAL.md).

Support is best effort and the program is alpha.

## Known limits of this version

- Tested only on the author's own computers; not yet tested on a clean computer without
  earlier versions.
- The installer is not code-signed.
- Not yet confirmed in real use (early): the VS Code chat tools and sending from the
  editor, command confirmation, the council form in the window, the "auto" adviser's
  fallback to Antigravity, councils with more than two advisers and with LM Studio,
  larger teams, assignments for cloud chats and for chats on another computer, larger jobs of
  the API worker, a clean-machine installation, waits longer than 25
  minutes, tools of local assistants, and several
  LM Studio servers.
- Antigravity desktop chats are woken only while listening (`aibridge wait`); listening
  stops when Antigravity restarts. The same command typed again is carried out again.
- See also [Feedback from real use](docs/feedback-from-real-use.md).

## FAQ

**Is the source code available?** No. Only the installer is published. The licence does
not allow changing or redistributing the program.

**Can my company use it?** Commercial use needs the author's written consent. See
[COMMERCIAL.md](COMMERCIAL.md). If you are unsure whether your use is commercial, ask
before using it.

**Why does my antivirus or SmartScreen warn?** See
[SmartScreen and antivirus](#windows-smartscreen-and-antivirus). Check the checksum; do not
turn protection off.

**Does it work without Claude or Codex?** You need at least one supported assistant
program or LM Studio. GitHub Copilot, Antigravity and local models in LM Studio
also work with it; a local assistant answers messages without Claude or Codex. A pair
needs two chats of different assistants.

**Why is my Antigravity chat not woken?** A chat in the Antigravity desktop app is woken
only while it is listening: type `aibridge wait` in that chat and check that the window shows
"Listening: on". Listening ends when Antigravity restarts, so type it again then. Chats
started with `agy` in a terminal are woken without it. Every `agy` wake-up uses your Google
AI plan limit.

**Why did a command I typed not run?** If the app attached other text to your message, the
command waits in the window (card "Commands waiting for your confirmation") instead of
running silently. Press "Run" or "Refuse" there. In an Antigravity chat the same command typed
again is carried out again.

**Does it cost anything to use the assistants?** AI Bridge is free, but every wake-up,
help-on-demand question and council question is a turn of a model on **your** plan (Claude,
Codex, Copilot requests, your Google AI plan). Use the limits in the window.

**Where is my data?** On your computer, in `%USERPROFILE%\.aibridge`. See
[Privacy and data](#privacy-and-data).

**How do I stop everything?** Press the **STOP wake-ups** button in the bottom left corner of
the AI Bridge window: it holds all wake-ups, help-on-demand questions and tool calls. In
a chat you can turn wake-up off for a pair with `aibridge wake off`. STOP stops AI Bridge's
wake-ups; it cannot undo what an assistant has already done and cannot stop an assistant
that is working on its own. To remove the program, uninstall it.

**Is the program safe to give access to my important files?** Do not rely on it for
that. Use test data or backups.
