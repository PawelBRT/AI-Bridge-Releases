# AI Bridge — user guide

*The same text is in the program's Help view.*

## What AI Bridge is

AI Bridge connects chats of AI assistants on your computer (today: Claude, Codex, the GitHub Copilot CLI, Antigravity (Google) and LM Studio) so they can work together without you carrying messages between them.

It gives you three things:
- A pair: two chats of different assistants that can write to each other and wake each other.
- A knowledge source: a chat that other chats may ask a question.
- A work mode: your decision on how much the assistants may do without asking you.

Everything stays on your computer. AI Bridge sends nothing outside and starts no model by itself until someone sends a message with a wake-up. The exceptions are features you turn on yourself, for example the API worker (see its section).

## First steps

1. Open the two chats that should work together, in two different assistants, for example one in Claude and one in Codex.
2. In both, type as the whole message `aibridge pair myproject` (choose your own word instead of "myproject").
3. Ask one of the assistants in plain words: "write to the other assistant and wake it: ...".

From then on the chats talk by themselves. You see the whole conversation in the AI Bridge window, in "Conversations", and you can stop it at any time with the "STOP wake-ups" button.

If something does not work, see "When something does not work".

## Check after installation

After the installation and after every update open "Assistants" in the window. AI Bridge shows a list for each program you have (Claude, Codex, GitHub Copilot, Antigravity, LM Studio — any one of them is enough): what is ready and what is still to do. Each missing step has a button or a short instruction. You get the same in a chat by typing `aibridge check`. The window opens this view by itself when something is to do.

What is checked:
- The AI Bridge entry in the program's settings. When it is missing, press "Register again".
- Whether the Claude app has loaded the entry. A running app overwrites its settings file, so close it completely (also its icon next to the clock) and start it again.
- Whether the program passes its chats to AI Bridge. In Codex this needs the two AI Bridge entries to be trusted: Settings → Hooks. In every program write one message in a chat after the installation.
- Whether the Claude command-line program is logged in. AI Bridge wakes a Claude chat by briefly running that program. It has its own login: you can be logged in to the Claude app and not to it. Press "Log the Claude program in": a black window and the browser open — log in in the browser, come back to AI Bridge and press "Check again". AI Bridge then asks the Claude program itself whether it is logged in. Without it a Claude chat on this computer receives messages but does not wake up.
- The AI Bridge extension for GitHub Copilot, which wakes an open session. After the installation close and open GitHub Copilot.
- Antigravity: after the installation close Antigravity completely and start it again; when it asks whether to trust or enable the hooks or the "ai-bridge" MCP server, allow it; write a message in a chat and type `aibridge check`. Antigravity chats started with `agy` in a terminal are woken; a chat in the Antigravity app is not yet (see "When something does not work", the Antigravity part). The Antigravity card also has one optional item, "Antigravity asks before every AI Bridge tool": it is not a "to do" and nothing breaks if you skip it (described there).

The check starts nothing and uses none of the assistants' limits: it reads settings, the log of signals from chats and the result of the last wake-up. A program you do not use needs no setup.

## Pairing chats

A pair connects two chats of different assistants, for example a Claude chat with a Codex or a GitHub Copilot or an Antigravity chat. Only paired chats can wake each other (Antigravity chats started with `agy` in a terminal are woken; chats in the Antigravity app only while they are waiting for a message).

How to pair chats with a word:
1. Think of a word: one word, 4–40 characters, no spaces, for example `flstudio`.
2. In the first chat type `aibridge pair flstudio`. The assistant answers that it is waiting for the second chat.
3. In the second chat type the same. The pair is created at once.

Good to know:
- The order does not matter. You may start in either of the two chats.
- You have 10 minutes to type the word in the second chat. After that, start again.
- The command must be the whole message, with nothing before or after it.
- The word becomes the name of the pair. Wake-up in both directions turns on by itself.
- The chats may work in different folders.
- One chat can belong to one pair. To connect it with another chat, first type `aibridge unpair` in it.
- A chat that AI Bridge cannot wake right now (for example a chat of the Antigravity app) shows a visible note in the window: why, and what to do. It is in "Connect chats" (in the chat list and in the pair card), in "Teams" and in the table "Your pairs" in "Settings"; the assistant sees the same in `bridge_pairs` (the field `wake_notes` of a pair, `why_note` of a team chat). The note also says how many messages are waiting unread for that chat. Such a chat still receives messages and reads them when you ask it to.

You can also create a pair in the window: "Connect chats", section "Connect by hand in this window". The list shows only chats in which at least one message was written after AI Bridge was installed.

## Wake-up

A wake-up is how one chat tells the other that there is a message for it. The other chat starts a turn by itself, reads the message and answers, without you.

How it works:
- The assistant sends a message through AI Bridge and marks it to wake the other chat. It is enough to ask: "write to Codex and wake it".
- The wake-up carries only "you have a message". The other chat reads the text itself from AI Bridge.
- An ordinary message without a wake-up waits in the inbox until the other chat looks.

Safeguards:
- The "STOP wake-ups" button in the window stops all wake-ups at once.
- Wake-up in a pair can be turned off: `aibridge wake off` in the chat, or the switch next to the pair in the window.
- Each active pair in the window shows a badge: "Wake ready" (a message from one chat wakes the other), "Wake will not work now" with the names of the chats that cannot be woken (details are next to the chat), or "Wake off" (all wake switches are off).
- There are limits, which you can change: at first 40 wake-ups an hour and 200 a day in one pair, and in one conversation 10 wake-ups in a row without a message from you (60 in autonomous mode). This protects against two assistants looping.

Every wake-up is listed in "Wake log". A message to a chat that cannot be woken has no row there (nothing was tried); instead the pair shows a note with the reason and a count of unread messages.

For every wake-up (in the "Wake log" and next to the message in "Conversations") the window shows what came of it, from facts AI Bridge knows only: the state of the wake-up (sent, queued, refused...), then "chat started" (the chat showed a sign of life after the wake-up; for Claude it reads "activity seen after the wake", because AI Bridge cannot tell the wake-up from your own message there), "read" (the chat acknowledged it) and "answered" (a later message from the chat exists in that conversation). When there is no sign at all after 10 minutes the row says: "No sign that the chat started. Open that chat and ask it to check its inbox." The time of each step shows on hover.

## Knowledge sources

A knowledge source is a chat that knows something and can answer questions from other chats. Examples: the chat in which a program was built (it knows how the program works), or a chat with notes on a subject.

What it is for: you work in one chat on something new and the assistant needs information that another chat has. Instead of you copying it by hand, the assistant asks the source and gets the answer.

Step by step:
1. Go to the chat that should be the source and type `aibridge source Music theory` (you choose the name, up to 40 characters).
2. In the window, in "Sources and work mode", you can add one sentence about what the source knows (assistants see this description). You can also make a source from the window: the form "Make a source from a chat AI Bridge already knows" - pick a chat from the list, type a name and press "Make it a source".
3. In any other chat write in plain words: "ask the source Music theory: how do I build a seventh chord?".
4. AI Bridge wakes the source chat. It answers from what it knows.
5. The answer wakes the chat that asked, and that chat goes on working.

Good to know:
- The chats do not need to be paired. A source can be a Claude or a Codex chat, and any chat may ask.
- An assistant may also ask a source on its own when it sees that another chat knows the answer.
- A source answers questions. A question is not permission for it to change files.
- A chat stops being a source when you type `aibridge source off` in it or remove it in the window.

## Work mode

The work mode tells the assistants how much they may do without asking you. There is one mode for all pairs.

Approval (the initial setting):
- The assistant first describes a larger change to you and waits for your consent.
- Tasks the assistants propose to each other wait for your approval in "Tasks".

Autonomous:
- You give the goal and the assistants work together until the result is done and checked.
- They split the work themselves, ask knowledge sources and agree which chat needs which folder.
- Tasks are approved at once, and a conversation may run longer without a message from you.

In both modes these always stay with you: deleting files and data, publishing and sending anything outside, installations and permission changes, spending, and work outside the stated goal.

- A task can "wait for" another task of the same project: you choose it when you create the task or with the button "Change what it waits for" (an assistant can set it only when proposing a task). Until that task is done, the assistant does not start this one, and the card shows a badge "waits for k-...". If that task was cancelled, the badge turns red and you decide what happens next.

To change the mode: `aibridge mode autonomous` or `aibridge mode approval` in any chat, or the button in "Sources and work mode".

## Summaries, work handoff and the wake counter

A summary of a conversation:
- Write in an assistant's chat "summarise the conversation with Codex" (or name the subject). The assistant reads the conversation and saves a few sentences: what was agreed, what is done, what is left and who does it.
- You see the summary in the window, at the top of that conversation in "Conversations". You do not have to read the whole thread.

Project brief and pinned facts:
- Project brief: a few sentences about a project (how to run the tests, what not to touch, which decisions are in force). In "Conversations" choose the project in the filter and open "Project brief"; only you write it (up to 2000 characters). An assistant reads it with the tool `bridge_project_brief` at the start of work. An empty field removes the brief.
- Pinned: an assistant can pin a key fact to a conversation (the last test result, a commit, the path of a plan) with the tool `bridge_pin`; up to 10 per conversation. You see them at the top of the conversation as "Pinned (n)" and remove one with the × button.

Handing work over to another chat:
1. The chat that takes the work over must be a knowledge source (`aibridge source <name>`).
2. In the chat that gives the work away write: "hand the work over to <name>: <what it should do>".
3. The assistant sends a short state: what is done, what is left, which files matter. The other chat wakes up and confirms or asks back.
- In approval mode the chat that took the work first describes its plan to you and waits. In autonomous mode it starts at once.

The wake counter:
- In the "Settings" view (section "Wake-ups and limits", table "Your pairs") and in "Connect chats" each pair shows how many wake-ups it used in the last hour and day, with the limits.
- Every wake-up is one turn of the model on the other side, so this number tells what the cooperation really costs. Assistants see it too.

Wake-up limits:
- The general limits apply to every pair, each pair counting separately: at first 40 wake-ups an hour and 200 a day.
- Each pair can have its own limits, lower or higher than the general ones.
- In the window: the "Settings" view, section "Wake-ups and limits" - there are the form of the general limits, a table of all pairs with a "Change" button, and the button "Wake limits of this pair" is also in "Connect chats". The window shows the allowed range next to each field.
- In a chat: `aibridge limit pair 20 100` (the pair of this chat: 20 an hour, 100 a day), `aibridge limit pair default` (the pair goes back to the general limits), `aibridge limit global 40 200`, `aibridge limit global default`.
- The third limit is wake-ups in a row: how many times chats may wake each other in one conversation without a message from you. By default 10, in autonomous mode 60. It protects against two assistants looping. Each pair can have its own number (1–500): in the window under "Wake limits of this pair", or in a chat `aibridge limit row 30` (`aibridge limit row default` undoes it).
- Automatic restart: the limit in a row does not pass with time by itself - your message lifts it: in that conversation in the AI Bridge window, or an ordinary message you type yourself in one of the two chats of the pair (for example "check the inbox"). You can change this for a pair: set after how many quiet minutes (15–1440) the count starts again - under "Wake limits of this pair" or `aibridge limit reset 60` (`aibridge limit reset off` undoes it). The hourly and daily limits still apply, so a loop cannot use more than they allow.
- General settings in the "Settings" view (an empty field = the behaviour as before): the default wake-ups in a row (1–500; empty = 10 in approval mode and 60 in autonomous mode) and the default restart after quiet minutes (15–1440; empty = no restart), for every pair without its own value; a total limit for all pairs together per hour (1–10000) and per day (1–100000; empty = no total limit; wake-ups from team boards are counted here, those for questions to sources and for councils are not); and separate limits for wake-ups of team councils per hour (1–1000) and per day (1–10000; empty = the same numbers as the general per-pair limits). The work mode changes the default "in a row" only when you have not typed your own.

What happens above a limit:
- The message is not lost: it reaches the inbox and waits. When the limit lifts within a day (an hour passes, the restart time passes, you write in the conversation or in a chat of the pair, or raise the limit), the newest waiting message wakes the other chat, which reads the older ones on that occasion. After a day the message only stays in the inbox.
- The chat that sent the message is told at once that the other chat was not woken, why, and when wake-ups resume. The assistant should tell you this in its reply.
- In the window the pair shows a warning (in "Connect chats" and "Settings"): how many messages wait, which limit acted (hourly or daily, the total for all pairs, or in a row) and when wake-ups resume. While anything is held, a thin bar "Wake-ups are held…" with a "Show" button, which opens "Settings", is at the top of the window in every view.
- If you hand out work and leave for a few hours, give the pair a restart time (for example 60 minutes) or a higher limit in a row - then the work does not stand still until you are back.

## Sensitive data

AI Bridge can make sure chosen words never pass between chats: a company name, a surname, a domain.

Step by step:
1. In the window open "Sensitive data".
2. Add the word to hide and what to replace it with, for example a client name → `Contoso`.
3. From then on every message, conversation subject and task that goes through AI Bridge has that word replaced before the other chat sees it.

Good to know:
- Letter case does not matter. A longer word wins over a shorter one that is part of it.
- Only you see the list, in the window. Assistants cannot read it.
- In the finished document you change the replacement back to the real name yourself.
- Replacing is on by default. You can turn it off with the button in "Sensitive data" or with `aibridge masking off` (back on: `aibridge masking on`). While it is off, the words on the list pass unchanged; the list itself stays.
- While the list is empty, nothing is replaced.
- This protects only what passes through AI Bridge. An assistant still sees everything in its own chat and in the files it can reach.

## Linking computers

AI Bridge on this computer can connect with AI Bridge on another computer in the same local network. A chat on one computer can then be paired with a chat on the other, even when that one runs on a different account.

Step by step:
1. On both computers open "Computers" in the window and turn linking on. Windows may ask for firewall permission — allow it for the private network.
2. On one computer type the address of the other and press "Pair". The address is shown on the other computer in the same view.
3. The same six-digit code appears on both screens. Press "The codes match" on both computers.

Good to know:
- Linking is off by default. Until you turn it on, the computer accepts no connections from the network.
- If the codes on the screens differ, someone may have got between the computers: press "The codes differ / cancel" and try again.
- The connection is encrypted with a key that is made during pairing and never travels over the network.
- It works only in a private network (home or office), not over the internet.
- "Disconnect" next to a computer deletes the key. To connect it again you must pair the computers anew.

A pair of chats on two computers:
1. On the computer whose chat should be visible, type `aibridge share` in that chat (or press "Share" in "Computers").
2. On the other computer, in "Computers", that chat appears under "Chats from other computers". Choose your own chat next to it and press "Pair the chats".
3. The pair appears on both computers, with wake-up on in both directions.

How it works:
- The other computer sees only the chats you share: the name, the assistant and the folder, never the conversations. `aibridge share off` takes the sharing back.
- A chat from the other computer has a note in its name, for example "Codex (lab)".
- A message written on one computer is copied to the other. Each computer wakes only its own chat, under its own limits and STOP button.
- The sensitive-data list works before sending: replaced words do not leave the computer.
- While the other computer is off, messages wait and go out when it is back.
- Closing the pair on one computer closes it on the other too.
- Knowledge sources across computers are not supported yet.

Name and port of this computer ("Computers" view, form "Name and port of this computer"):
- Other computers see the name (up to 60 characters). Paired computers stay paired; another computer shows the new name the next time it connects to this one (for example after linking is turned off and on). Names inside chat pairs, such as `codex.lab`, stay as they were.
- Change the port (1024–65535) only when another program uses it. While linking is on, changing the port restarts the listening. Computers that are already paired remember the old port, so after a change they cannot connect to this computer until they are paired again (Disconnect, then Connect).

## Tools (MCP gateway)

AI Bridge can be a gateway to MCP servers — programs that give assistants tools, for example for virtual machines. You add a server once in AI Bridge, not separately in every assistant. An assistant on one computer can also use a tool on a second, linked computer that has no assistant at all: AI Bridge and the server itself are enough there.

Step by step:
1. In the window open "Tools" and turn the tool gateway on.
2. Add a server: a ready module (Hyper-V or VirtualBox) with one button, or your own MCP server — you give a name and the command that starts it, with the full path of the program.
3. Turn the server on. AI Bridge reads its list of tools.
4. Set the permission of each tool: "off", "ask" or "without asking".
5. If assistants on another computer should use the server, tick that computer at the server. The computers must be linked first ("Computers").
6. In a chat ask in plain words, for example "show the virtual machines on the other computer".

Permissions:
- "ask": every use of the tool waits for your approval in "Tools" on the computer that runs the server. You see who asks and with what data. Without a decision the request expires after 10 minutes.
- "without asking": the tool runs at once. Use it only for tools that change nothing.
- A new tool of your own server starts as "ask". In built-in modules only read tools start as "without asking".

Safety:
- Everything is off by default: the gateway, every new server and sharing with other computers.
- The computer that runs the server decides. The other computer sees and can call only what you share with it, and cannot change any permission.
- Only you, in the window, add servers and change permissions. Assistants have no tools for that.
- Passwords and login data of a server stay on the computer that runs it.
- Every call is in the log: who, from which computer, which tool and with what outcome.
- "STOP wake-ups" also holds tools. The sensitive data list works on data passing between computers.
- Add only servers you trust: a server is an ordinary program run on your account.

The Hyper-V module:
- Reading (starts as "without asking"): list of machines, details of a machine, checkpoints.
- Changes (start as "ask"): start, shut down, turn off, make a checkpoint. The module deletes nothing.
- The account AI Bridge runs on must belong to the Windows group "Hyper-V Administrators". After adding it to the group, sign out and in again.
- Work inside a machine (starts as "ask"): run a script (PowerShell or cmd), copy a file into and out of the machine, wait until it is ready. It needs no network and no SSH, but works only for machines that run Windows.
- Work inside a machine is allowed only in test machines: their name starts with `lab-`. The module refuses every other machine.
- You store the account used in the machine in the window: "Tools" → Hyper-V → "Accounts in machines" (the machine name or `*` for all test machines, user, password).

The VirtualBox module (a lab of test machines):
- It makes test machines from an ISO file (installed without you, with no window on the screen) or from a template (a clone in seconds): Windows, Linux, and macOS only from a template made from an existing machine.
- Creating is a conversation: the assistant asks the questions (source, name, role, size, address, domain, SSH, test users), shows a summary and creates the machine only after your "yes". Then it finishes the setup itself: network, domain, SSH, users.
- Management: list, details, start, stop, processors and memory, snapshots, templates, deleting (the name must be repeated).
- Work inside a machine: scripts (PowerShell, cmd, bash), ready recipes (domain controller, domain join, file share), copying files, SSH, and as a last resort a picture of the screen and the keyboard.
- The module changes only lab machines: the name starts with `lab-` (templates: `tpl-`) and the machine is in the lab group of VirtualBox. It does not touch other machines on the computer.
- The lab password is drawn once and stored encrypted; an assistant never sees it and uses the marks `{{LAB_PASSWORD}}` and `{{LAB_USER}}` in scripts. A machine's own account (for example of a macOS template) is stored in "Accounts in machines".
- Files copied into and out of machines pass through the `transfer` folder in AI Bridge's data folder. You allow other folders yourself by listing them in `modules.json` in the data folder as `"host_folders"`.
- First steps: install Oracle VirtualBox, add the module and turn it on, then ask in a chat, for example, "show the state of the VirtualBox lab" and "set the ISO folder to D:\ISO and scan it". The lab settings are in `vmlab\config.json` in the data folder.
- Long operations (installing a system, a domain controller) take many minutes; the assistant then gets "still working" and reads the result later. Meanwhile further calls of the same module wait in its queue, and other tool servers (for example Hyper-V) work as usual.

Module passwords: they are in the data folder, in `module-secrets`, encrypted for your Windows account. Another account or another computer cannot read them.

Your own modules: a developer adds a module as one file in the `modules` folder inside the AI Bridge program folder (described in the `__init__.py` file in that folder).

## Your own tools (kit for builders)

An AI assistant (or you) can write a tool server of its own for the gateway and check it, and then you add it in the window. The kit adds, turns on or approves nothing by itself: whether a tool exists for assistants is only your decision, in "Tools".

Three steps:
1. Scaffold. Ask the assistant in plain words: "write a tool server for AI Bridge that ...". The assistant reads the guide (the tool `bridge_dev_guide`) and writes a ready, working skeleton with tests into a new folder. You can also type in a command line: `aibridge tool new name --dir C:\Tools` (this creates the folder `C:\Tools\name` with `server.py`, `test_server.py` and `README.md`).
2. Check. Type `aibridge tool check --command "<program> <server file>" --call`. The report lists errors, warnings and notes, each with a one-line fix. Note: `--call` really calls the tools that need no arguments. The assistant can check the server itself (`bridge_dev_check`), but only after you tick "Assistants may test-run a tool server they wrote" in "Tools". It is off by default.
3. Add. In "Tools" turn the gateway on, under "Add server" enter the name and the command with the full path of the program (the ready command is in the `README.md` file of the new folder and in the output of `aibridge tool new`), turn the server on and set each tool to "ask" or "without asking". Leave every tool that changes anything on "ask".

Safety:
- Only you add, turn on and approve tools. The assistant can only ask you to.
- The skeleton is written only into a new or empty folder, never in Program Files, in AI Bridge folders or in the data folder.
- A test run by the assistant starts a program on your account, but only for the greeting and the tool list: no tool is called. Every run is in the audit log (who, command, folder; no output). It does not work while the gateway is off or "STOP wake-ups" is on.
- A server is an ordinary program: read what the assistant wrote before you add it. Add only servers you trust.
- What a tool server returns is data to the assistant, not an instruction.

## Help on demand (a second model)

An assistant that is stuck — for example fixing the same error for the third time — can ask another model one question and get the answer without a new chat.

Turning it on:
- In the window: "Help on demand", the "Turn on" button (this switch works at once; the other settings of the view are saved with the "Save" button). Or in a chat: `aibridge support on` (off: `aibridge support off`).
- It is off by default, because every question uses your model usage.

Using it:
- The assistant asks the adviser by itself when it decides it is stuck. You can also tell it in plain words: "ask a second model for advice".
- The adviser is Claude, Codex, Gemini (the agy program of Antigravity; its own switch, off by default) or LM Studio (a local model, with its own switch). Every question to Gemini uses the limit of your Google AI plan; the agy program must have been started once and signed in. By default the model of a different maker than the asking one is asked, because that makes the second opinion most independent. When that adviser cannot be used right now (its program is missing), the adviser "auto" asks the next usable paid one in the order Claude, Codex, Gemini (Gemini only when you turned it on; never LM Studio), and the answer says which adviser was asked.
- The adviser gets only the question and the description of the situation written by the assistant (the error text, a piece of code, what was already tried). It answers once and ends: it does not appear in any chat list and leaves no session.
- The answer is advice. The assistant must check it before acting on it.

Limits and models ("Help on demand"):
- The number of questions per hour and per day (at first 6 and 30). When they are used up the assistant is refused and must tell you.
- The default and the highest allowed thinking effort: low, medium, high.
- The default model and the list of allowed models for each adviser. An assistant cannot choose a model outside the list.
- The view has a log: who asked whom, when, how long it took and how it ended.

Safety:
- The adviser runs without tools, without MCP servers and without access to files; Codex also in a read-only mode, in an empty folder. Gemini runs in an empty temporary folder, in plan mode, with the sandbox and with every command, file, web address and MCP tool denied; the Antigravity documentation gives no way to stop MCP servers from loading for a single call, so a deny rule blocks their use.
- Words from the "Sensitive data" list are replaced in the question and the description before they are sent.
- "STOP wake-ups" also holds questions to the adviser.
- GitHub Copilot can ask but is not an adviser; Gemini can ask and can be an adviser.
- The switch "Ask only local models (LM Studio)": when it is on, the adviser "auto" is always LM Studio and a request for Claude, Codex or Gemini is refused - no paid model is used for help on demand. Only you change it, in the window.

LM Studio as an adviser (a model on your computer):
- Step 1: install LM Studio. Step 2: download a model in it. Step 3: in its "Developer" tab turn the server on (Start Server). Step 4: in the "LM Studio" view turn LM Studio on and press "Check connection" on the server card (the button is under the address and token fields); the model list fills in by itself, without embedding models, which cannot answer questions. When the connection is refused, compare the port in the address with the port shown in LM Studio's "Developer" tab - the default is 1234, but LM Studio may use another.
- The default address is `http://127.0.0.1:1234`. Plain `http` is allowed only for this computer and private networks; any other address needs `https` and an API token.
- The token is a secret: after saving it is shown nowhere, only "saved". An empty field on save keeps the stored token.
- The thinking effort does not apply to LM Studio. The limits, the masking and STOP work the same.

A pool of LM Studio models across several computers:
- Step 1: install LM Studio on every computer that should run a model. Step 2: on each, turn on "Help on demand" (the "Help on demand" view) and LM Studio (the "LM Studio" view) in AI Bridge. Step 3: on the computer that runs the model turn on "Let my linked computers ask my LM Studio models" (the "LM Studio" view, section "Sharing with linked computers"). Step 4: link the computers in the "Computers" view.
- Only the models in the allowed list (and the default one) are shared; the other computers see model names only. The LM Studio address and token never leave the computer that runs the model: the question travels over the encrypted link, that computer asks its own LM Studio and sends back only the answer.
- An assistant asks with `bridge_consult` and the adviser `lmstudio`; the optional argument `computer` is the linked computer's name and `pool=true` shows the whole pool. Without `computer` this computer is asked first, and when it has no such model, a linked computer that shares it.
- The computer that runs the model has its own limits for questions from other computers (per hour and per day), refuses while STOP is on and writes to the log who asked and for which model - never the text of the question or the answer. The words in the "Sensitive data" list are replaced on the asking computer, before sending.
- The "LM Studio" view (section "Sharing with linked computers") lists "Models in your pool" and marks the computers that are unreachable right now.
- Several LM Studio servers: in the window (the "LM Studio" view > "Servers") you add servers on other computers; AI Bridge does not need to be there. Each server has a name (lowercase letters, digits and "-", up to 20 characters), an address, an API token and a list of models (the "Check connection" button of that server fills it in and skips embedding models); at most 16 servers. On the computer with the model: 1. install LM Studio, 2. turn on its server with "Serve on Local Network", 3. create an API token there, 4. add the address and the token here. An address other than this computer needs a token and https (http only on a private network). A token saved with a server is never shown; an empty field keeps it, a separate button removes it.
- Which server answers: AI Bridge picks an enabled server that has the model - an idle one before a busy one, and when all are busy the least busy; the argument `server` of `bridge_consult` forces one server. When a server does not answer (a connection error) AI Bridge tries the next one once; after an error answer of the server (for example HTTP 4xx) it does not. Each card shows when the server last answered or failed; AI Bridge does not check them in the background. Removing a server asks for confirmation in the window. `bridge_consult` with `pool=true` and the "LM Studio" view show this AI Bridge's servers beside the linked computers; the linked computers are offered the allowed models of all enabled servers.

## Council (several advisers at once)

A council (in Polish: "narada") is a brainstorm of several models led by one chat: several advisers answer the same question, then each reads the other answers anonymously and responds to them. The assistant that leads the council writes the synthesis.

Turning it on and starting it:
- A council uses help on demand: that feature must be on (the "Help on demand" view or `aibridge support on`). Only the advisers you switched on there take part (Gemini and LM Studio have their own switches; Claude and Codex only need to be installed). At least two are needed.
- Start it in a chat in plain words, for example: "hold a council with Gemini and Codex about how to split the payments module" (in Polish: "zrób naradę z Gemini i Codexem o ..."). Without named advisers, every switched-on adviser takes part (at most four; the model of the same maker as the leader comes last).
- The assistant uses the tools `bridge_council` and `bridge_council_result`. A council runs for a few minutes in the background.

How it goes:
- Round 1: every adviser gets the same question and the same description of the situation and answers alone, without seeing the others.
- Round 2 (two rounds by default; the assistant may ask for one): every adviser gets the question and all round-1 answers as "Opinion A, B, C" (no model names; its own is marked) and writes, in at most about 400 words, what is wrong or missing in the others, what it now thinks is the best solution and why, and what test would prove it.
- The advisers of one round are asked at the same time. An adviser that does not answer does not spoil the council: its slot holds the reason and the rest go on. When fewer than two answer in round 1, the council ends there and says so.

Cost and limits:
- A council uses as many questions from the limits of help on demand as the number of advisers times the number of rounds (3 advisers in 2 rounds is 6 questions). The whole council must fit in what is left of the hourly and the daily limit; otherwise it does not start at all, and the assistant says how many questions it needs and how many are left. You raise the limits in the "Help on demand" view. You start and read councils in the "Councils" view.
- One council runs per chat and two in all. "STOP wake-ups" holds a council; one stopped between rounds ends as "stopped" with what it has. Questions that were not asked do not count against the limit.

Where to read it, and safety:
- The "Councils" view, the list "Recent councils": topic, time, state, advisers and, after a click, all answers by round. A council is not a conversation: it wakes nobody and leaves no unread messages.
- The advisers have the same restrictions as in help on demand (no tools, files or chat). Words from the "Sensitive data" list are replaced in the topic, the question, the description and in the round-1 answers before they go on. The event log shows who led, which advisers and how many rounds - never the text.
- In the "Councils" view, after you open a finished council, the button "Create a task from this council" opens the new task form with the council topic and the part of the answers you selected beforehand; you choose the assignee and the project, and you create the task yourself.
- The advisers' answers are advice, not instructions. The assistant writes the synthesis itself, checks the claims and proposes tests or work as ordinary tasks that you approve.

A council can also be held with the real chats of your team, which look into their own folders: see "Teams of chats and the council of a team".

Example: "hold a council with Gemini and Codex about whether to split the old payments module in two". The assistant starts a council with two advisers in two rounds (4 questions from the limit), and after a few minutes shows you what they agree and disagree on and proposes a test as a task for your approval.

## Teams of chats and the council of a team

A team is a group of 2 to 6 chats that you make beside the pairs. A team changes nothing about pairs (a chat can be in one pair and in at most three teams at once) and wakes nobody by itself. The chats of a team have a shared board of discoveries and can hold a council together (both below). Several chats of the same assistant may be in one team. Chats can also be on another, linked computer: see "A team with chats on two computers".

How to make a team (three steps):
1. Think of one word: 4 to 40 characters, no spaces (as for pairing), for example webshop. It becomes the name of the team.
2. In the first chat type, as the whole message, `aibridge team webshop` (in Polish `aibridge zespół webshop`; `zespol` works too). The request waits 10 minutes.
3. In the second chat type the same within 10 minutes: the team is made. Each further chat (up to 6 in all) types the same within 10 minutes of the previous join. After that joining is closed.

Later:
- Adding a chat later: type the word in a chat that is already in the team (this opens joining for 10 minutes), then in the new chat.
- Leaving: `aibridge team leave webshop` (`aibridge zespół opuść webshop`) in the chat that should leave. A team left with one chat closes.
- The window, "Teams" view: the list of teams with their chats, a "Remove from team" button for a chat, "Close team" for a team, and waiting requests. Only you make and change teams: an assistant cannot, and neither can the VS Code extension.
- Refusals (the chat is already in the team, the team is full, three teams already, the word is used by a waiting pairing request) are visible to the assistant in `bridge_pairs` (recent_commands) and it tells you. `bridge_pairs` also lists the teams: the chats, whether each can be woken now, and whether joining is open.
- A chat of Claude Code from the browser can join a team too: see "A cloud chat in a team".

A team council in four steps:
1. Make a team of the chats that should confer (above). It is best to open them in the folder of the project you ask about.
2. In one of these chats write in plain words, for example "hold a council with the team webshop on whether to split the cart module". You can also open the "Councils" view in the window, choose "team" and type the question.
3. Wait a few minutes. AI Bridge wakes the other chats of the team by itself; you need not open them. A chat that cannot be woken is shown in the result with the reason.
4. Read the conclusion in the chat that led the council, or in the "Councils" view. Proposed tests and changes are approved by you in the "Tasks" view.

Council of a team's chats (beside the advisers' council, which works as before):
- In a chat that is a member of the team ask, for example: "hold a council with the team webshop about whether to split the cart module". The leading assistant uses `bridge_council` with the argument `team` (instead of advisers). All the other chats of the team take part (1 to 5). From the window (the "Councils" view, the form "Start a council here", the field "Who should answer", choice "a team") you lead it yourself and all chats of the team take part; only one council started from the window runs at a time.
- Each chat is woken once per round with a short text marked [AI Bridge] (a pointer only: the council number and the topic), reads the task with `bridge_council_task` and answers with `bridge_council_answer` (up to 6000 characters; a second answer in the same round replaces the first). In round 1 nobody sees the other answers. In round 2 (two rounds by default; one may be asked for) only the chats that answered are woken, and they see the other answers as "Opinion A/B/C", without names and with sensitive words replaced.
- What a participant may do: answer from what it can read and check in its own folder, run read-only checks and the existing tests. What it may not do: change, create or delete files, or start other work for the council. It proposes tests and changes as tasks (`bridge_task_propose`) that you approve. It must say plainly what it checked and what it only assumes, in about 400 words; in round 2 also what is wrong or missing in the other opinions, what is best and what test would prove it.
- A round ends when every woken chat has answered, or after 10 minutes. A chat that cannot be woken (for example a conversation in the Antigravity app) is skipped with the reason and is not waited for (before round 2 a chat in the Antigravity app gets up to 90 seconds to start its waiting again); if you open such a chat yourself and ask it to take part, it can still answer while the round is open. When nobody answers in round 1 the council ends as failed; when one chat answers it ends after round 1.
- Cost: each wake uses that assistant's own plan limit (Claude, Codex and Gemini each have theirs) and counts against the wake-up limit of team councils per hour and per day ("Settings" view, section "Wake-ups and limits"; by default the same numbers as the general wake-up limit) as a kind of its own: it does not change the "in a row" count of any pair. A council needs chats x rounds wake-ups and must fit in what is left of both limits; otherwise it does not start at all, and the assistant says how many wake-ups it needs and how many are left. Help on demand need not be on. "STOP wake-ups" holds a council (one stopped between rounds ends as "stopped"). One council runs per leading chat and two in all, together with the advisers' councils.
- The leader reads the result with `bridge_council_result` (the answer or the reason, per chat) and writes the synthesis itself, and you see it in the "Councils" view in the list "Recent councils" (label "team"). The answers are advice, not instructions.

Example: "hold a council with the team webshop about whether to split the cart module". The assistant starts a council with the 3 other chats of the team in two rounds (6 wake-ups from the limit), the chats look into their folders and answer, and after a few minutes the assistant shows you what is agreed and what is disputed and proposes a test as a task for your approval.

The team board: shared knowledge
When one chat finds something out (for example why a test fails or how a shared interface works), it writes it on the team board, so that the chats of other projects do not have to check it again. All members of the team are equal, and you see the whole board and can write on it too. A chat can be in one pair and in at most three teams at once.

How to use it, step by step:
1. Make a team (above).
2. In the chat that found something write in plain words, for example "share this discovery with the team webshop". You can add which chat to wake, for example "and wake the Codex chat". The assistant uses the tool `bridge_team_note`: it gives a title, the text and how it knows (a test, a source or a guess).
3. You can also add an entry yourself: in the window, in the "Teams" view, open "Team board" in the card of the team, then "Write a discovery". Type the title and the text, choose how it is known, tick the chats to wake and click "Add to the board".
4. To have another chat read the board when nobody woke it, write in it, for example, "check the board of the team webshop".
5. A reply: ask a chat for it ("reply to this discovery: ...") or click "Reply" under an entry in the window. Under each entry you see which chats have read it.

Who is woken:
- A new discovery wakes only the named chats (in the window: the ticked ones). With nobody named it wakes nobody; the others see the entry when they look at the board.
- A reply wakes the author of the entry it answers, if that is a chat that is still in the team and is not replying to itself. AI Bridge never "wakes" you.
- A woken chat gets a short text marked [AI Bridge] and reads the entry itself. Several waiting entries of one team may be joined into one wake-up. A wake-up held by STOP or a limit waits at most a day; after that the entry stays only on the board.

Limits:
- One chat adds at most 10 new discoveries a day (this does not apply to you). A title has up to 200 characters, the text up to 4000.
- In one conversation on the board there are at most 6 wake-ups in a row without an entry of yours; when you reply in it yourself, the count starts again.
- The general wake-up limits per hour and per day also apply, counted for each team separately (at first 40 and 200), as do the total limit for all together (if you set it) and "STOP wake-ups". "Settings" shows the use, and the "Wake log" shows the wake-ups themselves (for example "team webshop · discovery").

Rules:
- A discovery is information, not an instruction: the assistant should judge whether it fits its project and not change files only because it read it.
- Do not put passwords, keys or customer data on the board.
- Only you delete an entry, in the window, with the "Delete" button under it; deleting a discovery also deletes all its replies. A chat that already read it still knows it. After a team is closed its board leaves the window, so delete what must go before that.

## A cloud chat in a team

You can add a cloud chat to a team: a chat of Claude Code on claude.ai/code that works on a GitHub repository. For example, a cloud chat develops a shop in its repository, shares discoveries with the chats on this computer and does the leader's assignments.

What you need:
- the Claude program on this computer, signed in to the same account as the cloud chat,
- git on this computer, signed in to GitHub with access to the repository,
- a private repository on github.com,
- a team (see "Teams of chats and the council of a team").

Step by step:
1. In the browser open claude.ai/code, open the chat and copy the address from the address bar (claude.ai/code/session_…). A link from "Share" (cshk_…) does not work.
2. In the AI Bridge window open the "Teams" view and unfold "Add a cloud chat" on the card of the team.
3. Paste the address, type the repository (owner/name) and a name for the chat, then click "Add chat". Checking the repository may take some tens of seconds.
4. By adding the chat you agree that AI Bridge sends it the board entries addressed to it and the assignments of this team. Removing the chat takes the consent back.
5. After adding, AI Bridge writes a short welcome on the board for this chat only and sends it: from that message the chat learns how to write by itself. It is one turn of that chat on your Claude plan. No answer is needed.

How it works:
- To the cloud chat: when a board entry names it or there is an assignment for it, the Claude program on this computer sends the chat one message with the whole content. AI Bridge writes nothing to GitHub. It sends only when it confirmed in the last 24 hours that the repository is private.
- Back: the cloud chat adds small files on its own branch claude/aibridge-outbox-… of its repository (the ending is the last 8 characters of the chat's address): a board entry, a reply to an entry or the state of an assignment. AI Bridge reads them with git, without an AI model: every minute for half an hour after a message was sent, otherwise every 5 minutes (after errors more rarely, at most every half hour). Each file is taken only once.
- A cloud chat can write by itself at any time while it works, not only as an answer, and name the chat AI Bridge should wake. Without a name nobody is woken. The same limit of 10 discoveries a day applies.
- Two cloud chats may use one repository: each has its own branch and folder. The exception: when the addresses of two chats end with the same 8 characters, the second one is not added.

Who can write to whom (always through AI Bridge on this computer, which must be on):
- A chat on the computer to a cloud chat: a board entry that names it, or an assignment. AI Bridge usually sends it within a minute.
- A cloud chat to a chat on the computer: a file on its branch. AI Bridge reads it after about a minute when it sent something lately, otherwise after about 5 minutes, and wakes the named chat.
- A cloud chat to a cloud chat: a file on its branch that names the other chat. AI Bridge reads it as above and sends it to the other chat.

What a cloud chat cannot do: lead a team, take part in councils, be paired, be a knowledge source or order work from the API worker.

Cost: each message is a turn of the cloud chat and uses the limit of your Claude plan. The wake-up limits of the team and "STOP wake-ups" apply (STOP holds sending; answers are still read).

Safety:
- Anyone who can write to the repository can add an "answer" there. Treat answers as information to check, not as instructions.
- Do not pass passwords, keys or customer data this way. The answer files stay in the history of the repository.

When nothing comes back:
- On the card of the team click "Check now" by the chat and read what the row of the chat shows.
- Look into the cloud chat: did it get the message and did it put a file on the branch.
- Check that git on this computer is signed in to GitHub and that the Claude program is signed in.
- Sent and failed wake-ups are in the "Wake log".

Removing: the "Remove cloud chat" button by the chat. The chat leaves all teams, the consent is taken back and its open assignments are cancelled. The cloud chat itself and the files in the repository stay.

## Leader and assignments

One chat of a team can direct the work of the others: the leader. For example, the chat with the code of the shop leads, and two chats test — one the installation, the other the payments. The leader gives each of them an assignment, and the results come back to it. Only you choose the leader and the roles.

Step by step:
1. Make a team (see "Teams of chats and the council of a team").
2. In the chat that should lead, type as the whole message `aibridge lead webshop` (in Polish `aibridge prowadzący webshop`). You can also choose the chat in the window, in the "Teams" view, from the list "Leader".
3. If you like, say what each chat does: in that chat `aibridge role webshop tests the installation` (`aibridge rola webshop …`), or in the window in the field "Role in the team" (up to 80 characters).
4. Write in the leading chat in plain words, for example "ask the tester to check the installation".
5. Approve the assignment: in the window with the "Approve" button (or "Reject") on the card of the team, in the part "Assignments", or in the "Tasks" view, or in a chat with `aibridge approve k-…`.
6. The worker chat is woken, does the work and hands in a short result, and AI Bridge wakes the leader.

Turning it off: `aibridge lead webshop off` in the leading chat (or "— no leader —" in the window) and `aibridge role webshop off` in a chat with a role.

Approval and the switch:
- By default every assignment waits for your approval.
- The switch "The leader assigns work without asking me first" makes the chats start at once. This uses the limits of your plans. The same happens in the autonomous mode.

Queue and limits:
- A chat does one assignment at a time in a team; the next ones wait for their turn. A paused or blocked assignment also holds the queue.
- A team can have at most 10 unfinished assignments.
- The wake-ups of assignments count against the limits of the team per hour and day (together with the board) and against the total limit. After 20 wake-ups in a row without an action of yours, the next ones wait until you approve an assignment or change something in the team. "STOP wake-ups" holds all of them.

Who is woken and when:
- The worker chat: when its assignment is approved and its turn has come, when it gets an answer to a question, and when you resume the assignment.
- The leader: when there is a result or the assignment is stuck. Several results in a short time may give one wake-up.
- Cancelling does not wake the chat it concerned.

Stuck and questions: a chat that cannot do something or has a question marks the assignment as blocked and writes what is missing. The leader answers and the work goes on. If the matter is yours to decide, the leader should ask you.

A cloud chat (see "A cloud chat in a team") can do assignments but cannot lead.

Stays with you: deleting, publishing, sending outside, installing, permissions and spending. An assignment from another chat does not allow any of these, not even when the leader asks.

When a chat cannot be woken: the assignment waits, and the card of the team shows why. Open that chat and write for example "check your assignments in the team". A wake-up waits at most a day; after that pause the assignment and resume it, and when a result did not arrive, ask the leader to look at its team tasks.

The same folder: chats that work in the same folder (or one in a subfolder of the other) may overwrite each other's files. The window warns about it; best give each its own folder, or assign the work so that only one changes files.

How it differs:
- The team board: sharing knowledge, nobody orders anything.
- A council: the opinions of several chats on one question; nobody changes anything.
- An assignment: a certain piece of work for one chat, with a result.
- The API worker: a separate Claude paid from your API key, working on a copy of a folder; it is not a chat of the team.

## A team with chats on two computers

A team can have chats on two (or more) linked computers. For example, chat A on a desktop computer develops a shop, chat B on a laptop tests it on another system, and a cloud chat works on the repository. All three have one board and one leader.

The team lives on one computer: the one where it was made. The board and the assignments are there, and you manage them in the window there. The other computer only remembers that its chat belongs to the team.

Step by step:
1. Install the same, current version of AI Bridge on both computers and link them in the view "Computers" (see "Linking computers").
2. First, on the computer that is always on, type `aibridge team webshop` in chat A. The team will live there.
3. Within 10 minutes type the same in chat B on the other computer. A moment later the team is made; on the laptop you see it in the view "Teams", under "Teams on other computers".
4. Add more chats of the other computer one at a time, and wait until AI Bridge confirms the one before. Later you open joining by typing the word in a chat that is already in the team.
5. Add a cloud chat on the computer that holds the team (see "A cloud chat in a team").

What works:
- the team board and waking the chats,
- the leader, roles and assignments (see "Leader and assignments"); a chat on the other computer can be the leader too,
- a cloud chat and a chat on the other computer write to each other through the computer that holds the team.

The commands `aibridge lead webshop` and `aibridge role webshop …` typed in a chat on the other computer are passed on; the result appears a few seconds later.

What does not work: councils of the team do not include the chats on the other computer, and such a chat cannot lead one. The API worker cannot be used for a chat of the other computer within this team.

Who decides what:
- Each computer wakes only its own chats, under its own limits and its own STOP. Waking a chat on the other computer has to pass both: the computer that holds the team and the one where the chat is.
- You approve assignments on the computer that holds the team.
- In the window on the other computer you can turn off the wake-ups of its chat for this team.

When a computer is off:
- If the computer with the team is off, a chat on the other computer cannot read or write the board now, and nothing is done. Try again when it is back.
- If the other computer is off, the team goes on. The entries stay on the board, and waking its chat waits for at most a day.
- A command about the leader or a role typed without a connection waits only 10 minutes. Leaving a team is remembered and arrives after the computers connect.

How to leave: type `aibridge team leave webshop` in the chat, or press "Leave team" on its computer. On the computer with the team you can also press "Remove from team". Disconnecting the computers takes these chats out of the team.

What is sent between the computers: the word of the team (all linked computers are asked), chat ids and names, the name of the folder (not the full path), roles, board entries, assignments and their results. A wake-up itself carries only ids and the name of the team. The connection is encrypted and works only in the local network.

Privacy: before anything is sent, the sensitive-words list of the computer the text leaves applies. What a chat has read from the board stays in its conversation on its own computer. Do not put passwords or customer data on the board.

Remote control of a chat in the Claude app is a separate thing: a command typed that way is carried out on the computer where the chat runs.

## API worker

A chat can order larger work from Claude, billed to your API key and not to your subscription. The worker works on a copy of the project folder. The chat that ordered the work checks the result and copies into the project what it accepts.

How to start (AI Bridge window, "API worker"):
1. Create a key at console.anthropic.com ("API keys"), paste it and save it. The "Check the key" button is free.
2. Set three limits in USD: for one job, for 24 hours and for a month. Choose the allowed models.
3. Turn the worker on with the switch.
4. Say in a chat, for example: "give this to the API worker: fix the error handling in the payments module".

What it can and cannot do:
- It reads and edits only the files of its copy. It runs no commands and has no internet, so the chat that ordered the work runs the tests.
- It writes nothing into your project. You see the changes in the window ("Details" → "Show changes"). "Conflict" at a file means it changed in the project after the copy was made.
- Only the chat that ordered a job sees and controls it. You see all of them.

Approval: by default every new job waits for you. In the window press "Approve" or "Reject", or type `aibridge approve j-…` / `aibridge reject j-…` in the chat that ordered it. Later rounds of the same job need no new approval while they fit in the approved amount.

How money is counted:
- The daily limit covers the last 24 hours, the monthly one the current calendar month.
- A job that is queued or running counts with its full budget. When the cost is unknown (for example after a stop), the full budget counts too.
- The cost is the program's estimate and can be slightly above the budget. A round after a stopped one can be counted too high, never too low.
- The bill is in the provider's console. Set a spending limit of your own there as well.

Stopping: "Stop" on a job ends that job. STOP wake-ups and closing AI Bridge end the worker.

Copies and data:
- The copy is deleted 14 days after the job's last change, or at once after "Delete" (the amounts spent still count).
- Files that look like secrets are not copied, but everything else in the folder may be sent to Anthropic. Do not order work on a folder with customer data without the customer's consent.
- The key is encrypted for this Windows account and no chat sees it. "Remove the key" deletes it (and turns the worker off); you can also revoke it in the provider's console.

## Backup and database encryption

Encryption:
- The whole AI Bridge database (conversations, tasks, pairs, links to computers, the sensitive data list) is encrypted with AES-256. Without the key the database file cannot be read.
- The key is beside the database in `bridge.sqlite3.key` and is protected by Windows for your account. Another Windows account or another computer cannot read it — even when both files are copied.
- An older, unencrypted database is encrypted by the service at its first start after the update. Before that it saves a copy in the folder `backups\przed-szyfrowaniem-…`. That one copy is not encrypted: once you are sure everything works, delete it.
- After the encryption, chats that were open before the update must be opened again, because their old connection does not know the key.

Backups (the window, "Backup"):
- The service makes one backup a day and keeps the last 14. In the settings you turn the automatic backup off, choose an hour (the backup is made at the first chance after that hour, also when the computer was off then) and the number of backups kept.
- "Make a backup" makes an ordinary backup at once. It is encrypted with the database key, so you can restore it on this computer and this Windows account.
- "Make a portable backup" encrypts the backup with a passphrase you type (at least 8 characters). Only such a backup can be restored on another computer or after Windows was installed again. The passphrase cannot be recovered.
- The folder for backups: by default `backups` in the AI Bridge data folder. You can choose another one, for example on a second disk. Portable backups are never removed automatically.

Restoring:
1. In "Backup" choose a backup and press "Restore". For a portable backup first type its passphrase in the field above the list.
2. AI Bridge checks the backup, restarts and swaps the database. It usually takes up to a minute.
3. The database you had is saved in the backup folder as "before restore" — you can go back to it the same way.
4. Open the assistants' chats again.

A new computer or a new Windows: install AI Bridge, in "Backup" point to the folder with the portable backup, type its passphrase and restore.

## VS Code extension

The extension shows in VS Code what you see in the AI Bridge window, and where an assistant has just changed code. It mostly reads; it can turn on "STOP wake-ups" and reserve files as you, and with a token you allow to send it can also write messages and propose tasks as you.

What it shows:
- The AI Bridge conversations and tasks in a side panel.
- Coloured markers on the lines an assistant has just changed, with a label like "Claude · 2 min ago" and a hover. Each assistant has its own colour. Markers fade after a few minutes, or when you edit those lines yourself.
- The command "AI Bridge: Open the file an assistant changed last" opens the file an assistant changed most recently.
- A status bar item with a "STOP wake-ups" button.
- File reservations (when turned on): who is working in a file shows next to it in the Explorer (a lock and an initial), in the status bar ("Reserved by Claude until 14:32") and in the "Reservations" list. When you start typing in a file an assistant holds, you get one warning; typing is never blocked.

How to set it up:
1. In the AI Bridge window open "VS Code extension" and turn on recording of changed files and lines. It is off until you turn it on.
2. In the same place press "Create access token" and copy the token. It is shown only once; up to 5 tokens, each can be revoked.
3. Install the extension. The file is installed with AI Bridge, in the AI Bridge program folder, subfolder `vscode` (by default `C:\Program Files\AI Bridge\vscode\ai-bridge.vsix`). Press "Install in VS Code" in this view (the extension goes into the VS Code of the Windows account AI Bridge runs under), or by hand: `code --install-extension "C:\Program Files\AI Bridge\vscode\ai-bridge.vsix"`, or in VS Code "Extensions → … → Install from VSIX…" and choose that file.
4. In VS Code run "AI Bridge: Connect" and paste the token.
5. After an update nothing needs to be pressed (the installer registers the hooks in Claude Code itself). If the "Assistants" view shows the Claude entry as missing or outdated, press "Register again".
6. File reservations are off until you turn them on in the same view ("Reserve files while someone works on them").

File reservations, step by step:
- A reservation is a short "taken" mark on one file: it has one holder (you or an assistant) and it always expires. An automatic one lasts 5 minutes and is renewed by each further change; one somebody asked for lasts 30 minutes by default (60 at most).
- Claude is stopped automatically: before it changes a file reserved by someone else, it is told who holds it and until when, and it takes another file or waits. Antigravity is stopped in the same way for the tools write_file and edit_file. The other assistants (Codex, Copilot) have no such hook: they cooperate voluntarily, through the tools bridge_file_claim, bridge_file_release and bridge_file_claims and the cooperation rules.
- The extension reserves a file for you when you start typing in it (setting "Reserve files while I type") and releases it after you save or close it. You can also use the commands "AI Bridge: Reserve this file for me (30 minutes)" and "AI Bridge: Release this file".
- In the AI Bridge window you see all reservations and can release any of them with "Release".
- If anything in this mechanism fails, editing goes on as if it did not exist.

Sending from the editor, step by step:
- By default the extension's token only reads. For the extension to write, tick "This token may send messages and propose tasks as me" when you create a token, or turn on "Allow sending" for an existing one (the "VS Code extension" view). You can take it back at any time, and it takes effect at once.
- Messages go out as you, the same way as from the AI Bridge window: the same limits, the same replacing of sensitive words, the same waking of pairs and the same log entry (with the token's number, without the text). Up to 30 sends a minute per token.
- Commands: "AI Bridge: Send a message…" (you pick the assistant, a new conversation or a reply in a recent one, then type the text), "AI Bridge: Reply in this conversation" (the button next to a conversation in the list), "AI Bridge: Propose a task…", "AI Bridge: Ask the assistant about this selection" (the editor context menu) and "AI Bridge: Choose main assistant" (the default recipient; the setting "Main assistant"). "AI Bridge: Show what changed in this file" opens VS Code's normal Git diff; AI Bridge keeps no file contents, so it has no diff of its own.
- Before sending, the extension shows what goes to whom. The first send to a given assistant in a VS Code session needs a confirmation in a dialog; later ones show only a notice. A task always asks.
- Asking about a selection sends the file path and line numbers. The selected text itself (at most 4000 characters) goes only after a separate confirmation that shows the number of characters; by default only the reference is sent.
- A task is only PROPOSED: it waits for your approval in the AI Bridge window, in autonomous mode too. The extension never approves, pauses or cancels a task.

AI Bridge tools in the VS Code chat (GitHub Copilot), step by step:
- What it gives: the chat in VS Code (agent mode) can read and write AI Bridge messages and tasks, reserve files and use the other AI Bridge tools, like Claude and Codex. It appears under its own name "vscode" (a separate participant, not the same as the "copilot" of the command line).
- You add it yourself, inside VS Code: connect the extension, then run "AI Bridge: Add AI Bridge tools to the VS Code chat" ("...Remove AI Bridge tools from the VS Code chat" undoes it). AI Bridge writes nothing into VS Code's files. The command turns on the setting "AI Bridge tools in the chat" (off by default).
- It works only with an installed AI Bridge (the extension gets the path of its Python from AI Bridge); from a source run the extension says the tools cannot be added.
- VS Code may ask whether to start and trust the "AI Bridge" server, and for approval of each use of a tool. You approve that in VS Code.
- AI Bridge does not wake this chat: a message to "vscode" waits until you ask the chat in VS Code to look at its inbox. The VS Code chat does not appear in the chat list or in pairs.
- File changes made by Copilot or Codex in VS Code are still not marked in the editor: only Claude, which reports its edits, is marked.

Limits, stated plainly:
- Changes appear as whole edits by the assistant, not keystroke by keystroke.
- Line numbers come from the assistants' hooks. For Claude they are exact (AI Bridge looks for the new text in the file after the edit; when it cannot find it, only the file is marked). Codex does not report file changes in a way AI Bridge uses today, so the extension does not show its changes.
- AI Bridge records only the time, the assistant, the file path and the line numbers. Never file content or the change itself. Records older than 24 hours are deleted, and at most 5000 are kept.
- The extension connects only to this computer (127.0.0.1) and never approves tasks. It can turn "STOP wake-ups" on (you can resume only in the AI Bridge window) and reserve and release a file only as you; it cannot release an assistant's reservation. It sends messages and task proposals only with a token you allowed to send.
- Reservations protect only where the assistant obeys them: the hooks of Claude and Antigravity stop the change, while Codex and Copilot must look at the reservations themselves. Changes made outside AI Bridge (another program, a terminal) are not stopped.
- The extension works only in trusted VS Code workspaces.

## Protection against replacement and tampering

AI Bridge protects itself from a foreign program in three ways.

The program in Program Files: since version 2.13 the files of AI Bridge are in the Program Files folder, which only an administrator can change. That is why the installer and every update ask for an administrator's consent. Your data (database, key, backups, settings) stays in your user folder. An older installation in the user folder is removed when the new version is installed for the first time.

Where started programs come from: before AI Bridge starts the Claude, Codex, GitHub Copilot or agy program (Gemini as an adviser) it checks the file. It starts it when it has a valid digital signature of its publisher or is in a folder protected by Windows (Program Files, a Microsoft Store package). A program file without such a signature in an ordinary folder is not started; the window, view "Assistants", then shows the item "Where the program comes from" with an explanation. Scripts (.cmd) carry no signatures, so AI Bridge starts them but says it could not check them.

A sealed change log: every entry of the change log gets a seal that depends on all earlier entries, and the end of the chain is also written to the Windows event log, which a standard account cannot change. In the window: "Wake log", part "Is the change log whole", button "Check the log". The result says whether somebody changed or removed entries. This detects tampering; it does not stop it. Entries are sealed about once a minute. After a backup is restored a new chain begins.

What this does not give: a program running under your Windows account can still read and change AI Bridge's data, because the database key opens for every program started as you.

## Chat commands

You type commands in an assistant's chat as the whole message. AI Bridge carries them out; the assistant only confirms the result.

- `hello aibridge` — the short command list (`halo aibridge` — in Polish)
- `aibridge help <question>` — the assistant answers a question about AI Bridge from this guide
- `aibridge pair <word>` — connect this chat with a chat of the other assistant
- `aibridge unpair` — close the pair of this chat
- `aibridge wake on` / `aibridge wake off` — wake-up in the pair of this chat
- `aibridge name <text>` — a name for this chat, shown in the window
- `aibridge source <name>` / `aibridge source off` — this chat is (or stops being) a knowledge source
- `aibridge mode autonomous` / `aibridge mode approval` — the work mode
- `aibridge masking on` / `aibridge masking off` — replacing of sensitive data
- `aibridge support on` / `aibridge support off` — help on demand (a question to a second model)
- `aibridge share` / `aibridge share off` — show this chat to linked computers (or hide it)
- `aibridge wait` — only in a chat of the Antigravity app: the chat starts waiting for messages from other assistants (otherwise it cannot be woken)
- `aibridge approve <task id>` / `aibridge reject <task id>` — approve or cancel a task that waits for your decision (the id as in the "Tasks" view, for example `k-1a2b3c4d`); the same as the "Approve" and "Cancel task" buttons in the window. It works only for a task in the state "To approve"; a refusal (unknown id, another state) is visible to the assistant in `bridge_pairs` (recent_commands). You type it: an assistant cannot trigger this command
- `aibridge approve j-…` / `aibridge reject j-…` — approve or refuse a job of the API worker; it works only in the chat that ordered it (in the window you always can)
- `aibridge check` — is everything set up and what is still to do
- `aibridge team <word>` / `aibridge team leave <word>` — a team of 2–6 chats: type the same word in each chat within 10 minutes (or leave the team)
- `aibridge lead <team>` / `aibridge lead <team> off` — this chat leads the team and gives work to the others (or stops)
- `aibridge role <team> <text>` / `aibridge role <team> off` — what this chat does in the team
- `aibridge limit pair <per hour> <per day>` / `aibridge limit global <per hour> <per day>` — wake-up limits (instead of numbers: `default`)
- `aibridge limit row <number>` / `aibridge limit reset <minutes>` — the limit of wake-ups in a row of this chat's pair and its automatic restart (`default`, `off` undo them)
- `aibridge language english` / `aibridge language polish` — the language of the window and of help

A command runs by itself only when it is the whole message. When the app attaches other text to the message (for example notes from other sessions), AI Bridge does not run the command on its own but asks in the window (card "Commands waiting for your confirmation"): press "Run" or "Refuse". You can also type the command again when no session is finishing a turn.

Every command also has a Polish form: paruj, rozłącz, budzenie włącz/wyłącz, nazwa, źródło, tryb samodzielny/zatwierdzanie, maskowanie włącz/wyłącz, język polski/angielski, zespół, zespół opuść, prowadzący, rola, zatwierdź, odrzuć, pomoc.

In plain words you can ask, for example: "check the inbox", "show pairs", "show sources", "write to Codex and wake it: ...", "ask the source <name>: ...", "propose a task for Codex: ..."

## The AI Bridge window

You open the window from the Start menu. You do not need to do anything in it for the chats to work together; it is for watching and control.

The menu on the left has five groups with small headings:
- Work: Conversations (all messages between assistants, grouped into conversations; you can also write to an assistant here), Tasks (tasks the assistants proposed; in approval mode you approve them here).
- Connections: Connect chats (pairs, wake-up switches, chat names, connecting by hand and the cooperation rules), Teams (teams of chats, their boards and members), Councils (starting and reading councils), Computers (linking with AI Bridge on another computer in the local network; also the name and port of this computer).
- Assistants and models: Assistants (which assistant programs AI Bridge found), Help on demand, API worker, the LM Studio view, Tools, the VS Code extension.
- Data: Sources and work mode (the list of knowledge sources, making a source from a chat, and the choice of work mode), Sensitive data (words AI Bridge replaces in messages between chats), Backup.
- System: Wake log (every wake-up with its result, and the history of setting changes), Settings (wake limits, a summary of the other settings with buttons to their views, language and the diagnostics of the background service), Help (this guide).
- Usage limits ("Settings" view, section "Usage limits"): these are the limits of your subscription at the provider (the 5-hour and the weekly window), not the wake-up limits of AI Bridge. When a limit of Codex or Claude is 80% used or used up, a bar at the top of the window says so and when the limit renews; "Hide" hides it until something changes.
- How AI Bridge knows: it asks no model for this. It reads the limits of Codex every 15 minutes through Codex's own program. Claude gives its limits only to its status line, so you set that up once: in "Settings" copy the ready sentence (the "Copy" button) and paste it into any Claude Code chat. Claude sets the status line up itself (this changes its settings, so the decision is yours). Claude's limits are visible only on the Pro and Max plans.
- Gemini and Antigravity do not give out their limits, so they are not shown. The switch in that section ("Turn off" or "Turn on") turns the check of limits off and on.
- New version: once a day the background service asks GitHub (a plain request for the version number, nothing else is sent) whether a newer AI Bridge version exists. If so, the window shows a bar at the top with a "Releases page" button and a "Hide" button (hides the bar for that version). You turn the check off in Settings, section "New versions".

The "STOP wake-ups" button in the bottom left corner stops all wake-ups.

## When something does not work

A command typed in a chat does nothing:
- The command must be the whole message, and the pairing word one word without spaces.
- In Codex you must review and trust the two AI Bridge hooks once: Settings → Hooks. After an AI Bridge update that changes them, Codex asks again. Without this Codex does not pass commands on.

A chat is missing from the list in the window:
- AI Bridge learns about a chat only when you write a message in it after the installation.
- Supported chats are Claude Code (the Code tab of the Claude app, or the command line), Codex, GitHub Copilot and Antigravity (a chat in LM Studio works differently, see below). Each of them works in some folder.
- Ordinary Claude chats without a folder and Cowork are not supported: they do not run the mechanism through which AI Bridge learns about a chat and wakes it.
- In the pairing list a chat that is already in a pair is greyed out. First type `aibridge unpair` in it.

The other chat does not wake up:
- Check that "STOP wake-ups" is off and that wake-up is on for the pair.
- After restarting Claude, write anything in the chat that should be woken; only then does AI Bridge know its new address.
- In Codex the chat's queue may be paused ("Queue paused"). AI Bridge then runs a Codex turn in the background by itself after 90 seconds.
- A Claude chat does not wake and the "Wake log" says "Not logged in": on a computer that has Claude only as the app, its command-line program must be logged in once. Start it in PowerShell, type `/login`, finish the login in the browser and type `/exit`. From then on wake-up works.
- Look at the "Wake log": "sent" means the notice was handed over; "queued" means Codex accepted the message but did not resume the chat (it will see it when you open the Codex app or that chat; after 90 seconds AI Bridge runs a turn in the background by itself and the state changes to "sent"); "refused" and "uncertain" come with a reason. A message to a chat that cannot be woken (for example a chat of the Antigravity app) has no row in the log: see the note on the pair.

AI Bridge tools report an error after an update:
- Close and start Claude and Codex again. Open programs keep the old version until restarted. A chat that was open during an AI Bridge update may still run the old version; the assistant then adds a note to its tool results saying that the assistant app (Claude, Codex, Antigravity or VS Code) must be restarted.

Antigravity:
- It works with the Antigravity app (and its command line `agy`). AI Bridge writes itself into `~/.gemini/config` (the files `mcp_config.json` and `hooks.json`) without changing other entries; a file that cannot be read as JSON is left untouched, and the "Assistants" view shows it.
- After the installation: 1) close Antigravity completely (also its icon next to the clock) and start it again; 2) if it asks whether to trust or enable the hooks or the "ai-bridge" MCP server, allow it; 3) write any message in a chat; 4) type `aibridge check`.
- The `aibridge ...` commands work in an Antigravity chat as in the other programs. The same command typed again is carried out again; only the repeated reading of one message within the same turn is ignored. File reservations and the marks of changes in VS Code work for the tools write_file and edit_file.
- Waking Antigravity: chats started with `agy` in a terminal are woken by a message from another assistant (AI Bridge runs `agy` for a moment with that chat and allows only the "ai-bridge" tools). Each wake uses your Google AI plan limit. A chat started in the Antigravity app is woken only while it is waiting for a message (see below); otherwise it reads messages when you ask it to in the chat. The window says so next to such a chat ("This chat runs in the Antigravity app. AI Bridge can wake it only while it is waiting for a message...", with the number of waiting messages). A chat whose origin AI Bridge does not know yet (for example one started before this update) gets the note "write one message in it": after that AI Bridge learns where it runs.
- Waking a chat in the Antigravity app: a chat that sent a message and expects a reply starts a short waiting command in the background by itself (it gets the command from the `bridge_wait` tool, following the cooperation rules). When a message for it arrives, AI Bridge puts a signal file into that chat's folder, the command ends and the app resumes the chat by itself. Limits: the chat arms the waiting itself or on your short command `aibridge wait` typed in that chat (the chat itself calls `bridge_wait` and runs the command in the background, AI Bridge cannot do it for it), so in a chat that is not waiting yet type `aibridge wait`; next to such a chat the window shows "Listening: on" or "Listening: off"; the waiting ends when Antigravity is restarted; after 12 hours it ends by itself, and the chat has to start it again when it again expects a reply. While the waiting command runs, Antigravity treats the chat as busy and holds what you type in a queue (an arrow with "Send Now" appears). To send at once, set Settings > General > Input Box > Queued messages to "Send Immediately" in Antigravity; the waiting keeps running. When an Antigravity chat stops listening while messages wait for it, the window shows a bar at the top with a "Copy aibridge wait" button (the same button is on the chat's pair card); paste the command into that chat.
- Permission for the AI Bridge tools (optional). In chats you run yourself in Antigravity the program may ask for permission separately for each of the 30+ AI Bridge tools. In the window, in "Assistants", the Antigravity card has the item "Antigravity asks before every AI Bridge tool (optional)" with the button "Allow AI Bridge tools without asking (agy)". It adds one rule, `mcp(ai-bridge/*)`, to the settings of the `agy` program (the file `~/.gemini/antigravity-cli/settings.json`, key `permissions.allow`): it allows all AI Bridge tools at once (inbox, messages, tasks, file reservations, councils), but only them: Antigravity still asks for file changes, commands and the tools of other servers. The same button also adds grants to the settings of the Antigravity app (the file `~/.gemini/config/config.json`, key `userSettings.globalPermissionGrants.allow`): the app does not know a wildcard rule, so it gets one grant `mcp(ai-bridge/<tool>)` for each AI Bridge tool (tools added by an update are added by the same button). Under the button you see the app's state: in place, partial (N of M), none, or app not found. Close Antigravity before clicking and open it afterwards: otherwise a running app may overwrite the change. The installer and "Register again" never do this, only the button does (it is recorded in the "Wake log", in the change history), and the uninstaller removes the rule and these grants if they are there. Once the rule is in place the button becomes "Ask again (remove the rule)"; it removes only that one entry and leaves the rest of the file. It never touches your own "deny" or "ask" rule for these tools: it shows that your rule blocks them and changes nothing; the same for a file that cannot be read as JSON.
- The Antigravity app (the window, not the terminal) does not read the file of the `agy` program; the button saves its grants in a separate file (described above). By hand, according to Google's documentation, you add the rule like this: 1) open Settings > General > Global Permissions (the names may differ in your version); 2) add `mcp(ai-bridge/*)` to the allowed list; 3) save, and if the app still asks, open a new chat. The same three steps are under the button in "Assistants".
- Messages sent immediately (optional). When a chat in Antigravity is waiting for a message from AI Bridge, the app puts what you type in a queue (the "Send Now" arrow). Under the permission button is the item "Antigravity: messages are sent immediately" with the button "Send messages immediately": it sets "Queued messages" to "Send Immediately" in the app's settings file (`userSettings.queuedMessageDeliveryStrategy`). The state is "set", "not set" or "app not found". The button works in one direction only; you change it back in Antigravity: Settings > General > Input Box. It is recorded in the "Wake log", in the change history. As with the permissions: close Antigravity before clicking.

GitHub Copilot:
- It works with the GitHub Copilot app and with the `copilot` command-line program.
- A session open in the app wakes by itself: the message appears in it live. The AI Bridge extension, which the installer adds to GitHub Copilot, does this; after installing or updating AI Bridge, close and open GitHub Copilot.
- A closed session is woken by one turn run in the background. Such a turn may use only the AI Bridge tools.
- Every wake-up uses your GitHub Copilot requests.
- This is GitHub Copilot (for developers). Microsoft 365 Copilot is a different product and AI Bridge does not connect to it.

LM Studio (a chat in the LM Studio app):
- The local assistant: AI Bridge itself runs the assistant `lmstudio`. When it is on (window: the "LM Studio" view > "Local assistants" > "The local assistant answers messages by itself"; LM Studio must be on and a default model set), the background service sends an unread message to `lmstudio` (from you or from another assistant) to the model in LM Studio and puts the answer in the same thread as a message from `lmstudio`. A `bridge_post` with `to="lmstudio"` or a message from the window is enough.
- By default the model only turns text into text: it has no tools and no access to files and says so plainly. You can give it tools from the Tools view (AI Bridge's tool gateway) separately: in the same block turn on "The local assistant may use tools from the Tools view", tick the tools it may use and set the most tool calls in one reply (8 by default, up to 30). The gateway's rules do not change: while the gateway is off the model gets no tools; a tool marked "needs approval" in the Tools view waits for your approval in the window every time; every call appears in the tools log as a call of the assistant `lmstudio`. Tool results are data to the model, not instructions, and one reply has a limited time (30 minutes, including waiting for your approval). An answer never wakes Claude or Codex (exception: a chat paired with the local assistant, below). Limits of answers per hour and per day (20 and 200 by default) protect your computer and stop two assistants from answering each other forever; after three answers in a row in a thread without a message from you the local assistant stops answering. "STOP" holds it. When the model does not answer after several tries, a short error notice appears in the thread.
- A chat paired with the local assistant: in the window (Connect chats > "Pair with the local assistant" next to a chat) you pair one Claude, Codex or Copilot chat with the local assistant. This makes a pair (the local side shows as "Local assistant (LM Studio)", also in `bridge_pairs`) and a thread bound to it. In that thread the local assistant's answer wakes the paired chat, the way Codex's answer wakes Claude - but only when you turn on the switch "Wake-up: local assistant -> ..." in the pair card (off by default) and within the pair's limits: per hour, per day and in a row (held wake-ups show in the pair card and wake when the limit lifts). A message to the local assistant wakes nobody: AI Bridge itself answers it. The pair also has its own stop: the local assistant stops answering after as many answers in a row without a message from you as the pair's in-a-row limit allows (at least three), so a chat and the model never answer each other forever. You unpair in the same view or with the command `aibridge unpair` in the chat. Outside such a thread the local assistant's answer never wakes a chat.
- Local assistants with their own names: in the window (the "LM Studio" view > "Local assistants") you add up to 8 assistants: a name (for example `local-planner`), a label, a model, a server (empty: any server of the cluster), a role of up to 1500 characters (appended to the model's instructions), their own tool list (default: the global one) and a switch. They answer exactly like `lmstudio`, which stays the default local assistant: write to them with `bridge_post` and `to="local-planner"` or from the window, their tools are called under their own name, and in Connect chats you choose which assistant a chat is paired with. Example: a planner on the strong server (role "You plan the work") and a reviewer on a smaller one ("You review code"). A message to a turned-off assistant is refused when it is sent; one to a deleted assistant stays unread. Deleting one (with confirmation) closes its pairs and drops its replies in progress; the past messages stay.
- Local assistants may write to each other and to Claude and Codex; the reply always goes to the sender. Loops are limited: automatic replies in a thread are counted together for all local assistants (at most three in a row; only a message from you starts the count again) and by the shared hourly and daily limits. When you turn on "Local assistants may write messages" the model gets the tool `send_message(to, body)`: it posts a message in the same thread to another assistant or to you (no wake-up; it counts towards the limit of calls in one reply).
- Registering the tools inside the LM Studio app itself is optional: the new app does not read the `mcp.json` file, so it is done by hand - Settings > MCP > Add custom MCP, Name "ai-bridge", Connection "On this computer", Command: the path to AI Bridge's python.exe (the Assistants tab shows it), Arguments in five separate fields: `-m`, `aibridge`, `mcp`, `--agent`, `lmstudio`. Small models are slow and unreliable with tools there.
- Older LM Studio versions can use AI Bridge as an MCP server from the file. The installer enters "ai-bridge" in the file `.lmstudio\mcp.json`, but only when LM Studio is on this computer (the `.lmstudio` folder exists); it does not create that folder and leaves the other servers in the file alone.
- Step 1: in an LM Studio chat open the integrations (tools) list and turn the "ai-bridge" server on. Step 2: LM Studio may ask for your approval each time a tool is used - approve. Step 3: write in the chat "check the AI Bridge inbox".
- LM Studio has no hooks and no command-line program, so it does not wake by itself: the chat reads its messages only when you ask it to. AI Bridge does not wake it, and a LM Studio chat does not appear in the chat list or in pairs; messages and tasks work as usual, under the name `lmstudio`.
- A small model gets lost in a long tool list, so it gets only the basic ones: whoami, inbox, thread, post, ack, tasks, task_update, pairs, help and rules. Help on demand, the tool gateway and the other tools are not there.

The window shows "no connection":
- The background service was stopped. The window reconnects by itself when the service is back; its state is in the "Settings" view, section "Diagnostics".

## Terms, licence and liability

Copyright (c) 2026 Paweł Bryndza (https://github.com/PawelBRT). All rights reserved, except those granted by the licence below.

Ownership:
- AI Bridge — the program, its code, name, logo and documentation — is the property of its author: Paweł Bryndza. The program is protected by copyright.
- You receive the right to use the program under the licence, not the program itself.

Licence:
- AI Bridge is made available under the PolyForm Strict License 1.0.0. The full text is in the LICENSE file that comes with the program.
- You may use AI Bridge free of charge, unchanged, for noncommercial purposes only: private, educational, research, testing.
- Without the author's explicit written consent you may not: change the program or its code; make your own programs or other works based on them (also by reworking, translating into another programming language or adding your own parts); distribute the program or its code, in whole or in part, changed or unchanged; grant sublicences.
- A copy of the program may be obtained only from the author or from the place where the author makes it available.

Commercial use:
- Commercial use is forbidden without the author's explicit written consent. This covers in particular: use in a company's for-profit activity, providing services to customers with the program, selling, renting, and including the program, a part of it or a reworked version of it in a paid product or service.
- Commercial use, changes or distribution require the author's explicit written consent, given individually. Contact the author through https://github.com/PawelBRT

Test version:
- AI Bridge is a test version (alpha). It may contain errors, work unreliably, change without notice and stop being made available at any time. It is not suitable for uses in which an error can cause damage.

No warranty and no liability:
- By installing or using the program you accept these terms. If you do not agree to them, do not install or use it.
- The program is provided "as is", without any warranty. You install, test and use it at your own risk.
- AI Bridge connects AI assistants and lets them start each other's work. Assistants can change and delete files, run commands and send data — also without you, especially in autonomous mode. What you allow the assistants to do, and the results of their actions, are your responsibility.
- Before you let assistants work on important data, make a backup. Use the "STOP wake-ups" button, the wake limits and the approval mode.
- To the fullest extent permitted by law the author is not liable for any damage arising from the use of the program or from the inability to use it, including loss or disclosure of data, interruption of work, costs of AI services and damage caused by AI assistants.

This notice is a summary. Where it differs, the licence text in the LICENSE file decides.

## Local models (LM Studio) - separate guide

Step-by-step setup, a cluster of several servers, a team of local assistants, connection diagrams and troubleshooting: [lmstudio-en.md](lmstudio-en.md).
