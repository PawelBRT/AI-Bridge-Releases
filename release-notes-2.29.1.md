## AI Bridge 2.29.1

> **ALPHA (TEST) VERSION. IT MAY CONTAIN ERRORS. YOU INSTALL AND USE IT AT YOUR OWN RISK.**
>
> **Read this before you install.** AI Bridge is **alpha** software, provided **"as is",
> without warranty**, used **at your own risk**. To the extent permitted by law the author is
> not liable for damage arising from its use. **AI assistants connected through it can
> change and delete files, run commands and send data.** Use a test computer or make
> backups. You stay responsible for what the assistants do. Mandatory rights that the law
> gives you are not affected. Binding text: [LICENSE](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/LICENSE). Summary:
> [EULA.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/EULA.md). Free for noncommercial use only; commercial use needs the
> author's written consent ([COMMERCIAL.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/COMMERCIAL.md)).

### Alpha release for testers

AI Bridge is the author's own tool, shared as it is; it is developed for the author's needs,
not offered as a product or a service. This is an **alpha release for testers**, the second one made available: 2.28.1 was the
first, and the versions before it were never published. Please install and test
by **starting in a virtual machine** (for example Hyper-V or VirtualBox with a fresh
Windows 10/11) or on a spare computer, with test data and backups made first; only later, if
you decide to, on your own computer, and never with important or customer data. New versions
keep arriving with new functions that are not tested continuously; something that worked in
an earlier version may stop working, and this note marks what is early. Testing is voluntary
and unpaid. There is **no guaranteed answer, response time or fix**, and no support contract.
See [Looking for alpha testers](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md#looking-for-alpha-testers) in the README.

### What is new

What the program does: see the [README](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md). The full list of changes since 2.23.0 (a version that was not published) is in the
[changelog](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/CHANGELOG.md). In short, since 2.23.0:

- **Gemini (Google Antigravity) as an assistant** (2.25.x): registration in Antigravity's
  settings, chat commands, messages and tasks, file reservations and markers of changes.
- **Gemini as an adviser** in help on demand (2.26.0), through the `agy` command-line program;
  it uses your Google AI plan.
- **Waking of Gemini chats started with `agy` in a terminal** (2.27.x). Chats started in the
  Antigravity app are **not woken yet**. Programs signed by "GitHub, Inc." are recognised as
  signed.
- **Council ("narada")** (2.28.0): a leading chat asks two to four advisers (Claude, Codex,
  Gemini, LM Studio) the same question; in round 1 each answers alone, in round 2 each sees the
  others' answers anonymously. It counts against the help-on-demand limits; results are
  listed in the "Help on demand" view.
- **Council form in the window** (2.29.0): in the "Help on demand" view a form starts a
  council led by you: topic, question, optional context, the choice of advisers and rounds,
  and a line showing how many questions it will use.
- **Adviser "auto"** (2.29.0): when its first choice cannot be used, it falls back to the
  next usable paid adviser (Claude, Codex, Gemini; Gemini only when you switched it on).
- **Settings forms** (2.29.0) show an "unsaved changes" bar until you save. Error messages of
  the window are shown in Polish when the window is Polish. Small layout fixes (label widths,
  wrapping of long model names and addresses).
- **Task titles** (2.29.1): the conversation title of a new task starts with "[task]" in an
  English window ("[zadanie]" in a Polish one). The Gemini hook writes two numbers per call
  to the hook log for diagnostics (no text).
- **Commands waiting for your confirmation** (2.23.1, 2.24.1): a chat command typed together
  with other text is no longer run silently; it waits in the window until you press "Run" or
  "Refuse".
- **VS Code extension** (2.24.0): AI Bridge tools in the VS Code chat (under the name
  `vscode`, off until you add them) and sending from the editor (message, reply, task
  proposal, question about a selection) with a "send" permission on the access token that is
  off by default.
- **Alpha marking** (2.28.1): a badge in the window and an alpha warning in the installer's
  title, above the terms and as the first line of the terms.

### Not yet confirmed in real use (early)

The council form in the window and the fallback of the adviser "auto" to Gemini (new in
2.29.0); the VS Code chat tools and sending from the editor; the command confirmation card;
a council with more than two advisers and a council with LM Studio; Gemini in the
Antigravity desktop app (it only reads and posts messages when you ask it to; no waking);
tools of local assistants (LM Studio); several LM Studio servers. Some of these were tested
with automated tests only. Confirmed in real use by the author: Gemini as an adviser, waking
of Gemini chats started with `agy`, a council of two advisers (also on a second computer), file reservations for Claude.

### Download

| File | Size | SHA-256 |
| --- | --- | --- |
| `AIBridge-Setup-2.29.1.exe` | 17.6 MB | `e557f546d06165d69492162b03aa9513fb0ff4eb43c4036ca68038acfd499a56` |
| `SHA256SUMS.txt` | under 1 KB | - |

The VS Code extension is inside the installer; it is not a separate download.

### Verify the download

In PowerShell, in the folder with the files:

```powershell
Get-FileHash .\AIBridge-Setup-2.29.1.exe -Algorithm SHA256
```

The hash must be the same as in the table above and in `SHA256SUMS.txt`. If it differs,
do not run the file and download it again from this page.

The installer asks for **administrator approval** and installs to `Program Files\AI Bridge`.
The installer is not code-signed; Windows may show a SmartScreen warning. Verify the SHA-256 checksum published with each release. See the README, section "Windows SmartScreen and antivirus".

Requirements: Windows 10 or 11, 64-bit. Antigravity with its `agy` program is needed only
for Gemini. Full instructions: [README](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md).

### Upgrade notes

- Run the new installer over the old one. It asks you to close Claude, Codex, GitHub
  Copilot and Antigravity, stops AI Bridge, replaces it and starts it again. Then **restart the
  assistants** so that their chats see the new tools, and, in Codex, trust the AI Bridge hooks
  again if Codex asks. Close Antigravity completely (also its icon next to the clock) and
  allow the AI Bridge hooks and the "ai-bridge" server if it asks.
- The database is upgraded automatically when the service starts. The program makes one
  automatic backup a day (the last 14 are kept), but it takes **no special backup just
  before an upgrade**, so make a backup in the window (Backup) before you update.
- Your data stays in `%USERPROFILE%\.aibridge`; uninstalling does not delete it.

### Known issues and limits

- **Tested only on the author's own computers.** The installer has not been tested on a
  clean computer without earlier versions of the program.
- The installer is not code-signed, so Windows SmartScreen or an antivirus may warn or block it.
- In a Gemini chat the same `aibridge ...` command typed twice in a row runs once; write
  another message in between to repeat it.
- Every wake-up of a Gemini chat, every help-on-demand question and every council question
  uses the limits of your own plan with that model (for Gemini, your Google AI plan).
- Gemini chats started in the Antigravity app are not woken.
- The VS Code extension marks changes made by Claude (and, for its file-writing tools, Gemini);
  Codex and GitHub Copilot do not report their edits.
- Early parts: see "Not yet confirmed in real use" above.
General limits of the alpha: see the README ("What it does") and the in-app Help.

### Questions, bugs, security

[SUPPORT.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/SUPPORT.md) - [SECURITY.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/SECURITY.md). Do not post
tokens, customer names or private logs in public issues.
