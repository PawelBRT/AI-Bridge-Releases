# Support

**Polski: [SUPPORT.pl.md](SUPPORT.pl.md)**

AI Bridge is the author's own tool, shared as it is; it is developed for the author's
needs, not offered as a product or a service.

**There is NO guaranteed answer, NO guaranteed response time, NO guaranteed fix and NO
support contract.** Questions and bug reports are read when the author has time.

AI Bridge is **alpha software** and support is **best effort**. Voluntary gifts to the
author do not buy support, priority or anything else. No price list or support offer exists.

## For alpha testers

The author is looking for people who test this alpha version (see
[Looking for alpha testers](README.md#looking-for-alpha-testers)). Testing is voluntary and
unpaid, and being a tester gives no support, priority or licence beyond the
[LICENSE](LICENSE). Please start in a virtual machine (for example Hyper-V or VirtualBox
with a fresh Windows 10/11) or on a spare computer, with test folders and test data and
backups made first; only later, if you decide to, on your own computer, and never with
important or customer data. New versions keep arriving with new functions that are not
tested continuously, so something that worked earlier may stop working. Reports are welcome and useful, but the author does not
guarantee an answer, a response time, a fix, or that a suggestion will be implemented.

## Where to ask

1. **Read the help first.** The AI Bridge window has **Help**, and in a chat you can type
   `aibridge help <question>`. The guides are in [docs/](docs/README.md). The section
   "When something does not work" lists the usual causes (Codex hooks not trusted, Claude
   command-line program not logged in, STOP turned on, wake-up limits).
2. **A question:** open an [issue](../../issues/new/choose) and choose "Question".
3. **A bug:** open an [issue](../../issues/new/choose) and choose "Bug report".
4. **A security problem:** do not use issues. See [SECURITY.md](SECURITY.md).
5. **Use in a company or for commercial purposes:** see [COMMERCIAL.md](COMMERCIAL.md).

## What to include in a bug report

- AI Bridge version (shown in the window; the installer name `AIBridge-Setup-<version>.exe`).
- Windows version (for example from `winver`).
- Which assistant programs you use and their versions, if known (Claude, Codex, GitHub
  Copilot, Gemini (Antigravity / `agy`), LM Studio, VS Code).
- What you did, step by step, what you expected and what happened.
- The result of `aibridge check` (typed in a chat) or a screenshot of the "Assistants"
  view, if the problem is about setup.

## Do NOT paste private data

Issues on this site are **public**. Before you paste anything, read it and remove:

- tokens, API keys, passwords, access keys of the VS Code extension, the content of
  `bridge.sqlite3.key`;
- names of customers, companies, people, computers, domains, addresses;
- conversations between assistants and anything from your files;
- logs or screenshots you have not checked line by line.

If you cannot describe the problem without private data, describe it in general terms and
we will tell you what else is needed.
