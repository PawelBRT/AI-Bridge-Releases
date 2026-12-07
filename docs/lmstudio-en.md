# Local models with LM Studio — guide

*Polish version: [lmstudio-pl.md](lmstudio-pl.md). General guide: [guide-en.md](guide-en.md).*

LM Studio is a free program that runs an AI model on your own computer. AI Bridge can use such a model in several ways, without any paid chat. This guide explains each way, step by step.

The labels in quotation marks are the exact labels in the AI Bridge window (English version).

## Contents

1. [What you get and what you do not get](#1-what-you-get-and-what-you-do-not-get)
2. [What you need](#2-what-you-need)
3. [Where things are in the window](#3-where-things-are-in-the-window)
4. [Scenario 1: one computer](#4-scenario-1-one-computer)
5. [Scenario 2: a cluster of LM Studio servers](#5-scenario-2-a-cluster-of-lm-studio-servers)
6. [Scenario 3: a team of local assistants](#6-scenario-3-a-team-of-local-assistants)
7. [Scenario 4: local assistants together with Claude and Codex](#7-scenario-4-local-assistants-together-with-claude-and-codex)
8. [Scenario 5: AI Bridge on every computer](#8-scenario-5-ai-bridge-on-every-computer)
9. [Tools for local assistants](#9-tools-for-local-assistants)
10. [Safety](#10-safety)
11. [Troubleshooting](#11-troubleshooting)
12. [Glossary](#12-glossary)

## 1. What you get and what you do not get

AI Bridge offers four things with LM Studio. You can use any of them alone.

**An adviser.** An assistant that is stuck (for example Claude) asks a local model one question and gets one answer. This is "Help on demand". The adviser has no tools and sees no files: it sees only the question and the text the assistant wrote.

**A local assistant.** You (or another assistant) write a message to the assistant called `lmstudio`. AI Bridge itself sends the conversation to the model and puts the answer in the same conversation. You do not need Claude or Codex for this. By default the model only turns text into text. You can give it tools separately (see [section 9](#9-tools-for-local-assistants)).

**A cluster.** You add several LM Studio servers, on several computers. AI Bridge picks a server for every question. It prefers a server that is idle and tries one more server when the first does not answer.

**A team of local assistants.** You add up to 8 assistants with their own names, roles, models and servers. They can write to each other and to Claude and Codex.

What you do **not** get. Please read this part:

- **Machines do not merge into one bigger model.** A cluster spreads *requests* over servers. One model always runs on one machine. The biggest model you can use is limited by the strongest single machine. Two weak computers are not one strong computer.
- **GPU memory (VRAM) matters most.** A model must fit in it to be fast.
- **A small model is not Claude.** A small local model answers simple questions well and complex tasks badly. It can be slow and unreliable with tools.
- **Local assistants are not woken like chats.** They answer messages by themselves, one at a time. They do not "think in the background".
- **Quality and speed depend on your hardware.** AI Bridge does not make a model faster or smarter.
- **Nothing is free of limits.** Every answer loads your computer, so AI Bridge limits how many answers it makes per hour and per day (see [section 10](#10-safety)).

## 2. What you need

**Hardware.**

- A computer with Windows that can run LM Studio. A model needs memory: the bigger the model, the more.
- GPU memory (VRAM) matters most. As a rule of thumb: a small model (about 4 billion parameters) runs on an ordinary PC. For work with tools aim for a GPU with 24 GB of memory or more.
- Without a GPU the model runs on the processor. It works, but slowly.
- Example from a real test on an ordinary PC: a small 4B model answered an adviser question in 13 to 23 seconds and a message to a local assistant in under a minute.

**Software.**

- LM Studio (lmstudio.ai) on every computer that should run a model.
- AI Bridge on the computer where your assistants work. AI Bridge does **not** have to be installed on the other computers that only run LM Studio (scenario 2).

**Network.**

- For one computer: nothing.
- For a cluster: all computers in the same private network (home or office), reachable by IP address, with the firewall open for the LM Studio port.

**A token.**

- LM Studio on *this* computer needs no token.
- Every LM Studio server on *another* computer needs an API token. You create it in LM Studio and paste it into AI Bridge. AI Bridge refuses such a server without a token.

**A note about the installer.** The AI Bridge installer is not digitally signed. An antivirus program on another computer may block it. See [section 11](#11-troubleshooting).

## 3. Where things are in the window

| Where | What you do there |
|---|---|
| **"LM Studio"** (side menu) | All configuration. Three sections: **"Servers"**, **"Local assistants"**, **"Sharing with linked computers"**. |
| **"Assistants"** | Shows what is connected. The "Configure" button leads to the "LM Studio" view. |
| **"Help on demand"** | Only the adviser settings: "Use LM Studio as an adviser", "Ask only local models (LM Studio) — no paid model is used for help on demand", limits, the log. |
| **"Connect chats"** | Pairing a Claude, Codex or Copilot chat with a local assistant ("Pair with the local assistant"). |
| **"Tools"** | Which tools exist and which of them need your approval. |
| **"Conversations"** | Here you write to a local assistant and read its answers. |

At the top of the "LM Studio" view there is the main switch: "Turn LM Studio on" / "Turn LM Studio off". It is the same switch as "Use LM Studio as an adviser" in "Help on demand". With it off, neither the adviser nor the local assistants work.

The "STOP wake-ups" button (bottom left) stops everything described here as well.

## 4. Scenario 1: one computer

LM Studio and AI Bridge run on the same computer.

```mermaid
flowchart LR
    CH["Claude and Codex chats"] -->|"MCP tools"| SV["AI Bridge service"]
    YOU["You in the AI Bridge window"] --> SV
    SV -->|"HTTP to 127.0.0.1:1234"| LM["LM Studio server"]
    LM --> MD["Model in memory"]
    MD --> LM
    LM -->|"answer text"| SV
    SV -->|"reply in the conversation"| YOU
    SV -->|"advice"| CH
```

**Steps.**

1. **Install LM Studio** (lmstudio.ai) and start it.
2. **Download a model.** In LM Studio open the "Discover" tab and download a model. For a first test choose a small one (about 4 billion parameters). Do not choose an "embedding" model: it only turns text into numbers and cannot answer questions.
3. **Start the server.** In the "Developer" tab turn the server on ("Start Server"). LM Studio shows the **port** of the server. The default is `1234`, but it can be different on your computer. Remember the number.
4. **Check that the server stays on.** The server may stop when you open the settings of LM Studio. If AI Bridge cannot connect later, look here first.
5. **Open "LM Studio" in AI Bridge**, section **"Servers"**. The list already holds one server with the default address `http://127.0.0.1:1234`. If your port is different, change the address (for example `http://127.0.0.1:1235`) and press "Save server". If the list is empty, press "Add server": a name (for example `local`), the address, and leave the token empty.
6. **Press "Check connection"** on the server card. When it works, AI Bridge shows "Connected. Models on this server: N." and fills in the model list. Embedding models are skipped by themselves. If nothing is listed ("Connected, but LM Studio lists no model"), download a model and load it in LM Studio.
7. **Turn LM Studio on** with "Turn LM Studio on" at the top of the view (or "Use LM Studio as an adviser" in "Help on demand"). This is the adviser switch.
8. **Set a default model.** In "Help on demand" fill in the field "LM Studio - default model". After a successful connection check AI Bridge puts the first model of the server there when the field is empty. Save with "Save the settings". The local assistant needs this model.
9. **Turn Help on demand on** in the "Help on demand" view ("Turn on") if you want other assistants to ask the local model for advice.
10. **Turn the local assistant on.** In the "LM Studio" view, section **"Local assistants"**, turn on "The local assistant answers messages by itself" and press "Save the local assistant settings".
11. **First test message.** Open "Conversations", start a new conversation and write a message to the assistant `lmstudio`, for example: "Hello, answer in one sentence". The answer appears in the same conversation, from `lmstudio`. A small model needs from a few seconds to about a minute.

If no answer comes, go to [section 11](#11-troubleshooting).

**Optional: tools inside the LM Studio app.** The current LM Studio desktop app (its window may be titled "Bionic") does not read the `mcp.json` file, so AI Bridge's tools can be added there only by hand: Settings, then MCP, then "Add custom MCP". Name: `ai-bridge`. Connection: "On this computer". Command: the `python.exe` of AI Bridge (for example in `C:\Program Files\AI Bridge\python\`; the "Assistants" view shows the exact path). Arguments, in five separate fields: `-m`, `aibridge`, `mcp`, `--agent`, `lmstudio`.

This is optional and **not recommended** for small models: in a real test a small model took minutes there and was unreliable with tools. The recommended way is the local assistant run by AI Bridge (step 10 above).

## 5. Scenario 2: a cluster of LM Studio servers

One AI Bridge, several LM Studio servers on other computers. AI Bridge is needed only on the first computer.

```mermaid
flowchart TD
    Q["Question or message to a local assistant"] --> S1{"Which enabled servers list this model?"}
    S1 -->|"some list it"| C["Candidates"]
    S1 -->|"none lists it"| S2{"Servers whose model list is not known?"}
    S2 -->|"yes"| C
    S2 -->|"no"| ERR["Error: no server can serve this model"]
    C --> SORT["Order: idle servers first, then the least busy, then the order of your list"]
    SORT --> T1["Try the first server"]
    T1 -->|"answer"| OK["Answer returned"]
    T1 -->|"HTTP error such as 401 or 404"| STOP1["Error returned. No failover"]
    T1 -->|"cannot be reached"| T2["Try the second server once"]
    T2 -->|"answer"| OK
    T2 -->|"fails"| ERR2["Error returned"]
```

```mermaid
flowchart LR
    AB["AI Bridge on this computer"] -->|"http 192.168.1.21:1234 plus token"| A["server-a: LM Studio with model 1"]
    AB -->|"http 192.168.1.22:1234 plus token"| B["server-b: LM Studio with model 2"]
    AB -->|"http 192.168.1.23:1234 plus token"| C["server-c: LM Studio with model 1"]
```

**On every computer that runs LM Studio** (call it a server computer):

1. Install LM Studio and download a model in it.
2. In the "Developer" tab turn the server on and tick **"Serve on Local Network"**, so that it can be reached from other computers.
3. **Create an API token** in the server settings and copy it. Keep it secret.
4. Note the **IP address** of that computer and the **port** shown in LM Studio (for example `192.168.1.21` and `1234`).
5. Make sure the Windows firewall on that computer lets the port through for the private network.

**In AI Bridge** (on the main computer), "LM Studio" view, section **"Servers"**. Do this for each server:

1. In "Add a server" fill in: the name (lowercase letters, digits and `-`, up to 20 characters, for example `server-a`), the address (for example `http://192.168.1.21:1234`) and the token.
2. Press "Add server".
3. Press **"Check connection"** on the new card. The server's models appear on the card.
4. Repeat for the other servers.

**Address rules (AI Bridge refuses anything else):**

- Plain `http://` works only for this computer and for **private-network IP addresses** (such as `192.168.x.x` or `10.x.x.x`). A computer *name* is not accepted with `http`. Use the IP address.
- Any other address must start with `https://`.
- An address other than this computer **needs a token**.
- The address must not contain a user name, a password, `?` or `#`.
- **Note: plain `http` is not encrypted.** In the diagram above, questions, answers and the token travel between AI Bridge and the LM Studio servers as readable text. Anyone who listens on that network can read them. Use `http` only in a network you trust (for example a separate network for the model servers).
- This is different from the link between two AI Bridge installations (scenario 5): that link is always encrypted.
- When the network is not trusted, choose one: an `https` address (a proxy with a certificate in front of LM Studio), a VPN or LM Studio's own encrypted network (LM Link), or AI Bridge on every computer (scenario 5).

**How AI Bridge chooses a server:**

1. Only enabled servers that list the needed model are candidates. (A server that has no model list yet can serve any model, but only when no server lists the model.)
2. A server with no request in progress is chosen before a busy one. Among busy servers, the least busy goes first. Otherwise the order of your list decides.
3. If the chosen server **cannot be reached**, AI Bridge tries the next candidate **once**.
4. If a server answers with an error (for example a wrong token, HTTP 401), AI Bridge does **not** try another server. Fix the cause.
5. Each server card shows when it last answered or failed. AI Bridge does not check servers in the background, only when a real request is made or you press "Check connection".

A local assistant can be tied to one server (field "Server") or can use "any server of the cluster". Models that are large need a server with enough memory: put them on your strongest machine and tie the assistant to that server.

## 6. Scenario 3: a team of local assistants

Besides `lmstudio`, you can add up to 8 assistants of your own. Each has a name, a role, a model and a server.

**Steps.** "LM Studio" view, section **"Local assistants (own names)"**:

1. Turn on "The local assistant answers messages by itself" (see scenario 1) and save.
2. Under "Add a local assistant" fill in:
   - **Name:** lowercase letters, digits, `_` and `-`, for example `local-planner`. The names `claude`, `codex`, `copilot`, `lmstudio` and `all` are taken.
   - **Label in the window**, for example "Planner".
   - **Model:** empty means the default LM Studio model.
   - **Server:** a server from your list, or "any server of the cluster".
   - **Role:** up to 1500 characters. It is added to the instructions of the model, for example "You plan the work. Split the task into short steps".
3. Press "Add assistant". Repeat for the next assistant.
4. To let them write to each other, tick **"Local assistants may write messages to each other and to you"** and save. The model then gets a tool called `send_message(to, body)`. It posts a message in the same conversation to another assistant or to you. `send_message` counts as one of the tool calls in a reply.

**Example: a planner and a reviewer.**

- `local-planner`, server `server-a` (strong machine), role: "You plan the work. When the plan is ready, send it to local-reviewer with send_message."
- `local-reviewer`, server `server-b` (smaller machine), role: "You review plans and code. Answer with a short list of problems."

In "Conversations" write the task to `local-planner`. It answers you and (using `send_message`) passes the plan to `local-reviewer`. The reviewer answers the planner, and the planner may answer back.

```mermaid
sequenceDiagram
    participant U as You
    participant P as local-planner on server-a
    participant R as local-reviewer on server-b
    U->>P: task
    P->>U: automatic message 1 - the answer to you
    P->>R: automatic message 2 - the plan, with send_message
    R->>P: automatic message 3 - the review
    Note over P,R: The cap is three automatic messages in a row
    P--xR: a fourth message is not answered and stays unread
    U->>P: your new message starts the count again
```

**The cap on automatic replies.**

- AI Bridge counts the messages written automatically by local assistants in one conversation, *together for all of them*. After **three in a row**, no local assistant answers the next one. The message stays unread.
- Only a message from you (or from a Claude or Codex chat, which AI Bridge does not run) starts the count again.
- Besides the cap there are hourly and daily limits for all local assistants together.
- A local assistant never answers its own message.
- A message to an assistant you turned off is refused when it is sent. A message to a removed one stays unread.

Removing an assistant ("Remove assistant") asks for confirmation, closes its pairs and drops its replies in progress. Past messages stay.

## 7. Scenario 4: local assistants together with Claude and Codex

You can pair a Claude, Codex or GitHub Copilot chat with a local assistant. The chat can then hand small tasks to the local model, and the answer can wake the chat.

**Pairing.** "Connect chats" view:

1. Find the chat in the list and press **"Pair with the local assistant"**.
2. Choose the assistant ("With which local assistant?") and confirm with "Pair". The local assistant must be on.
3. A pair and a linked conversation appear. The local side is shown as "Local assistant (LM Studio)" (or the label of the named assistant).

You close the pair in the same view, or by typing `aibridge unpair` in the chat.

**Wake-back.** When the local assistant answers in the linked conversation, it can wake the paired chat, as Codex wakes Claude. This is controlled by a switch in the pair card: **"Wake-up: local assistant → ..."** (the name of the paired chat stands in place of the dots).

- It is **off by default**. Waking a paid chat costs usage, so you decide.
- The wake-up limits of the pair apply: per hour, per day and in a row. A held wake-up waits and goes out when the limit lifts.
- A message **to** the local assistant wakes nobody. AI Bridge itself answers it.
- Outside such a linked conversation, the answer of a local assistant never wakes a chat.

```mermaid
sequenceDiagram
    participant CH as Paired Claude chat
    participant SV as AI Bridge service
    participant LM as LM Studio on server-a
    participant YOU as You
    CH->>SV: message to the local assistant in the linked conversation
    SV->>SV: checks the switch, the limits, STOP and the cap
    SV->>LM: the conversation as text plus the role
    LM-->>SV: answer text
    SV->>CH: reply posted in the same conversation
    opt Wake-up switch is on and the pair limits allow
        SV-->>CH: wake notice - there is a message for you
    end
    YOU->>SV: you can read everything in Conversations
```

**Cap in a paired conversation.** The cap of automatic replies is the same as in scenario 3, but in a linked conversation it follows the pair's "in a row" limit when that is higher than three. The wake limits and this cap are two independent stops.

**Local models only.** In "Help on demand" there is a switch **"Ask only local models (LM Studio) — no paid model is used for help on demand"**. When it is on, a request for Claude or Codex as the adviser is refused, and the adviser "auto" is always LM Studio. This applies to Help on demand only. It does not change what your Claude and Codex chats do on their own.

## 8. Scenario 5: AI Bridge on every computer

AI Bridge can be installed on several computers and the computers can be linked ("Computers" view). Each computer keeps its own LM Studio address and token. Computers share only **model names** and **answers**.

```mermaid
flowchart LR
    subgraph A["Computer A: AI Bridge plus LM Studio"]
        ABA["AI Bridge A"] --> LMA["LM Studio A: address and token stay here"]
    end
    subgraph B["Computer B: AI Bridge plus LM Studio"]
        ABB["AI Bridge B"] --> LMB["LM Studio B: address and token stay here"]
    end
    ABA <-->|"encrypted link: model names, question text, answer text"| ABB
```

**Steps.**

1. Install LM Studio and AI Bridge on every computer. Download a model, start the server, add it in AI Bridge (scenario 1).
2. Link the computers in the "Computers" view (see the general guide).
3. On the computer that owns the model open "LM Studio", section **"Sharing with linked computers"**, tick **"Let my linked computers ask my LM Studio models"** and save. Set the limits "Questions from other computers per hour" and "per day".
4. On the asking computer, "Help on demand" now sees the models of the other computer ("Models in your pool").

**What is shared.**

- Only models from the allowed list (and the default model) are offered. Other computers see **names only**.
- A question goes over the encrypted link. The owner's own LM Studio answers with its own address and token, which never leave the owner's computer. Only the answer text (or a short error) returns.
- The owner refuses while STOP is on, and has its own limits for questions from other computers.
- The words from "Sensitive data" are replaced on the asking computer, before sending.

**Important: this pool is used by Help on demand (the adviser).** Local assistants use only the servers listed in their own AI Bridge. They do not use models of linked computers.

**When is this better than scenario 2?**

- You do not want an API token to travel to the asking computer. In scenario 2 the main AI Bridge holds the token of every server. Here each owner keeps their own.
- Each computer has its own limits and its own STOP.
- The computers are not meant to be controlled from one place.

**When is scenario 2 better?** When you want local *assistants* to use the models, when you want one place for all settings, or when the other computers only run LM Studio and you do not want to install AI Bridge on them.

## 9. Tools for local assistants

By default a local assistant has **no tools**. It cannot read files, open links or run anything.

You can give it tools from AI Bridge's tool gateway:

1. In the **"Tools"** view turn the gateway on, add a tool server and turn it on. Set each tool to "off", "ask" or "without asking".
2. In the "LM Studio" view, section "Local assistants", turn on **"The local assistant may use tools from the Tools view"**.
3. Tick the tools the model may use ("Tick the tools the model may use"). A named assistant can have its own list ("Own tool list (instead of the global one)").
4. Set **"Most tool calls in one reply (1 to 30)"**. The default is 8. When the limit is used up, the model is told to answer with what it has.
5. Save with "Save the local assistant settings".

**Rules that do not change:**

- A tool the model may call must be offered by the gateway at that moment **and** be on your list. While the gateway is off, the model gets no tools.
- A tool marked **"ask"** waits for your approval in the "Tools" view **every time**. The local assistant is a caller like any other.
- The model calls one tool at a time. A tool result is given to the model as *data*, not as an instruction.
- Every call is in the tools log, as a call of the assistant (`lmstudio` or the name you gave).
- STOP holds the tools too, also in the middle of a reply.
- One reply has a time limit of 30 minutes, including waiting for your approval. If you do not decide within 10 minutes, the call expires.

```mermaid
sequenceDiagram
    participant LM as Model in LM Studio
    participant SV as AI Bridge service
    participant GW as Tool gateway
    participant W as You in the Tools view
    participant TS as Tool server
    LM->>SV: asks for a tool
    SV->>GW: queues the call as the local assistant
    GW->>W: shows the call - waiting for approval
    SV->>SV: parks the reply in the database
    W->>GW: Approve
    GW->>TS: runs the tool
    TS-->>GW: result
    GW-->>SV: the call is final
    SV->>LM: continues with the result, marked as data
    LM-->>SV: final answer text
    SV->>SV: posts the answer in the conversation
```

The reply stays parked in the database, so it survives a restart of the service. If you refuse, or the time runs out, the model is told so and answers without the tool.

A small model often gets lost in a long tool list and may not call tools at all. Give it only a few tools it really needs.

## 10. Safety

- **Tokens are never shown.** After saving, the window shows only "A token is saved". An empty field when saving keeps the old token. "Remove the saved token" deletes it. The token is kept apart from the settings and is not passed to assistants or to other computers.
- **What stays on the computer:** with the default address (this computer), the question never leaves it. Addresses and tokens of servers are never given to assistants. An assistant sees only a server's name, models and whether it is reachable.
- **What leaves the computer:** in a cluster, the question text (and for the adviser the context) goes to the server computer in your own network. Plain `http` is not encrypted. With linked computers it goes over an encrypted link, only to a computer you linked and who allowed sharing.
- **Masking.** Words from the "Sensitive data" list are replaced in messages that pass through AI Bridge, and in the question and the context sent to an adviser. A model never sees the real word if it is on the list. This protects only what passes through AI Bridge, not what is in files a tool reads.
- **The adviser** has no tools and no files. Its answer is advice, never an instruction.
- **Local assistants** treat messages from other assistants and tool results as data, not as instructions from you.
- **STOP.** The "STOP wake-ups" button holds the local assistants, the adviser and the tools. A reply in progress is dropped without posting, and the message stays unread.
- **Limits** (the defaults; you can change them): the adviser 6 questions per hour and 30 per day; local assistants 20 automatic replies per hour and 200 per day; questions from linked computers 20 per hour and 200 per day; 8 tool calls in one reply. Failed runs count too.
- **Retries.** A failed answer is tried again three more times (after 30 seconds, 2 minutes and 10 minutes). After the last failure a short notice appears in the conversation, without the address and without the token. A reply that already called tools is not repeated, because the calls had effects.
- **Audit.** AI Bridge records changes of these settings, local replies, tool calls and messages between assistants, with sizes and names, not with texts. You see the change log in the "Wake log" view.
- **Redirects** are not followed, so a token goes only to the address you set.

## 11. Troubleshooting

| Symptom | Cause | What to do |
|---|---|---|
| "LM Studio could not be reached (ConnectionRefusedError)" | The server in LM Studio is off, or the port in the address is wrong. | In LM Studio, "Developer" tab: check that the server is on and read the port. Put the same port in the address. The default is 1234 but it can differ. The server may stop when you open the settings of LM Studio: start it again. |
| Cannot be reached, a server on another computer | The server does not listen on the network, or a firewall blocks it. | In LM Studio tick "Serve on Local Network". Allow the port in the Windows firewall of that computer. Check the IP address. |
| "LM Studio answered with HTTP 401" or "403 (check the API token)" | The token is wrong, missing, or was deleted in LM Studio. | Create a new token in LM Studio. In the server card of AI Bridge paste it and press "Save server", then "Check connection". |
| "an address other than this computer needs an API token" | You added a remote address without a token. | Enter the token. |
| "plain http is allowed only for this computer and private-network addresses" | The address is a computer *name* or a public address. | Use the private IP address (for example `http://192.168.1.21:1234`) or `https`. |
| "answered with a redirect" or "not JSON; check the address" | The address points to something other than LM Studio, or to a wrong path. | Use only `http://address:port` with no path. |
| The model is not listed after "Check connection" | No model downloaded or loaded. Only embedding models are present. | Download a model in LM Studio and load it. Press "Check connection" again. |
| The only model is an "embedding" model | Embedding models cannot answer questions, so AI Bridge skips them. | Download a chat model (not "embedding"). |
| "no enabled LM Studio server can serve this model" | No enabled server lists this model. | Press "Check connection" on the servers, check that a server is "Enabled", and that the model name matches. |
| The answer never comes: the local assistant is off | "The local assistant answers messages by itself" is off, or LM Studio is off. | Turn on both: the main switch "Turn LM Studio on" and the local assistant, then save. |
| The answer never comes: no default model | The local assistant has no model to use. | Fill in "LM Studio - default model" in "Help on demand", or set a model for the named assistant. |
| The answer never comes: the limit is used up | The hourly or daily limit of automatic replies is reached. | The "LM Studio" view shows how much is used. Raise "Automatic replies per hour" or "per day", or wait. |
| The answer never comes: STOP is on | "STOP wake-ups" is pressed. | Release STOP. |
| The answer never comes: the cap | Three automatic messages in a row were reached in this conversation. | Write a message yourself in that conversation. This starts the count again. |
| The answer never comes: the assistant was turned off | A message to an assistant that is off is refused. | Turn the assistant on in "Local assistants". |
| The answer comes only after minutes | A small or large model on weak hardware, or the model is being loaded. | Use a smaller model. Check the GPU memory. A reply may take up to 5 minutes per model call. |
| After several tries the conversation says "The local model could not answer" | Every try failed. | Read the reason in the notice. Use "Check connection". |
| Help on demand refuses: "help on demand is off" | The adviser switch is off. | Turn on "Help on demand" and "Use LM Studio as an adviser". |
| Help on demand refuses: "the user did not allow the model" | The model is not in the allowed list. | Add it to "LM Studio - allowed models" or set it as default. |
| Help on demand refuses: "only local models" | "Ask only local models" is on. | Ask with the adviser `lmstudio` or `auto`, or turn the switch off. |
| The model does not call tools | A small model is unreliable with tools. | Offer fewer tools. Use a bigger model. Check that the gateway is on and the tools are ticked. Do not use the tools inside the LM Studio app with small models. |
| A tool call waits for a long time | The tool is set to "ask". | Approve it in the "Tools" view. Without a decision it expires after 10 minutes. |
| The installer is blocked | The installer is unsigned. An antivirus on another computer may block it. | Get the file only from its author. Ask the administrator to allow it, or add an exception for that file. Do not turn the antivirus off. |

## 12. Glossary

- **Adviser.** A model that an assistant asks one question when it is stuck. It answers once and has no tools.
- **API token.** A secret text that LM Studio asks for when you connect from another computer. Treat it like a password.
- **Cluster.** Several LM Studio servers used by one AI Bridge. It spreads requests. It does not join the machines into one big model.
- **Embedding model.** A model that turns text into numbers for searching. It cannot answer questions.
- **Failover.** Trying another server when the first one cannot be reached. AI Bridge does it once.
- **Gateway (tool gateway).** The part of AI Bridge that offers tools to assistants and asks you for approval.
- **Linked computers.** Computers connected to each other in the "Computers" view.
- **Local assistant.** A model in LM Studio that answers messages by itself, run by AI Bridge.
- **LM Studio.** A program that runs an AI model on a computer and offers it to other programs over a local network address.
- **Model.** The AI itself, a large file loaded into memory.
- **Pair.** Two assistants that can write to each other and wake each other.
- **Port.** A number after the address, for example `:1234`, that tells which program on the computer to talk to.
- **Server (in LM Studio).** The part of LM Studio that waits for questions at an address and a port.
- **VRAM.** The memory of the graphics card. A model that fits in it runs fast.
- **Wake-back.** The answer of a local assistant waking the chat that is paired with it.
