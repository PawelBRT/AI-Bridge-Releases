# Security policy

AI Bridge is alpha software maintained by one author, a private person. Security reports are welcome and are
handled on a best-effort basis.

## Supported versions

Only the **latest release** is supported. Please check that the problem exists in the
latest release before reporting it.

## How to report a vulnerability (privately)

**Do not open a public issue** for a security problem.

Use GitHub's **private vulnerability reporting**:
   [Report a vulnerability](../../security/advisories/new)
   (repository page, tab "Security", "Report a vulnerability").
No other contact channel is offered.

## What to include

- The AI Bridge version (the window shows it; the installer file name contains it) and your
  Windows version.
- What you found and why you think it is a security problem.
- Steps to reproduce, or a proof of concept that does not harm anyone.
- What an attacker could achieve, and what they need first (for example "a program
  already running as the same Windows user").
- Do **not** send tokens, passwords, customer names or databases. If a log is needed, we
  will ask and you can remove private parts first.

## In scope

- The installer and uninstaller (for example privilege problems in how files are placed
  in `Program Files`, or how the installer starts programs).
- The installed program: the local service and window, the access tokens, the encrypted
  database and backups, the link between computers, the tool gateway and its permissions,
  the chat hooks, the VS Code extension and its file reservations.
- Ways for a web page, another local user or another computer to read data or trigger
  actions without the permission the program says it requires.

## Out of scope

- Weaknesses in Claude, Codex, GitHub Copilot, LM Studio, VS Code, Windows or any tool
  server you add yourself. Report these to their makers.
- Behaviour that the documentation already states as a limit, for example: a program
  running under your own Windows account can read and change your AI Bridge data, and
  assistants can change files and run commands (see the README and the guides).
- Problems that need administrator rights, physical access or an already compromised
  computer.
- That the installer may be unsigned, or that antivirus tools warn about it (a known
  point; see the README).
- Denial of service by a user who already has full control of the computer, spam, or
  reports from automated scanners without a demonstrated impact.

## What to expect

- This is a best-effort project. There is **no guaranteed response time** and no
  guaranteed acknowledgement.
- If the report is valid, we may try to fix it in a new release and tell you, but a fix is
  not guaranteed. Please give us a reasonable time before you make details public.
- **There is no bug bounty.** We cannot pay for reports. We are glad to credit you in the
  release notes if you wish.
- Please test only on your own computer and with your own data.
