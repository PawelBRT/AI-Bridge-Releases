## AI Bridge 2.34.0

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
not offered as a product or a service. This is an **alpha release for testers**. The previous
release made available was 2.29.1; the versions 2.30 to 2.33 were not published, and their
changes are included here. Please install and test by **starting in a virtual machine** (for
example Hyper-V or VirtualBox with a fresh Windows 10/11) or on a spare computer, with test
data and backups made first; only later, if you decide to, on your own computer, and never
with important or customer data. New versions keep arriving with new functions that are not
tested continuously; something that worked in an earlier version may stop working, and this
note marks what is early. Testing is voluntary and unpaid. There is **no guaranteed answer,
response time or fix**, and no support contract. See
[Looking for alpha testers](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md#looking-for-alpha-testers) in the README.

### What is new

What the program does: see the [README](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md). The full list is in the
[changelog](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/CHANGELOG.md). In short, since 2.29.1:

- **Antigravity chats can be woken in the desktop app** (2.32.0, 2.34.0). A chat in the
  Antigravity desktop app is woken **only while it is listening**. Type `aibridge wait`
  (Polish: `aibridge czekaj`) as the whole message in that chat and it starts listening for
  messages from other assistants. For each such chat the window shows **"Listening: on"** or
  **"Listening: off"** and tells you what to type.
- **A team of chats** (2.30.0): two to six chats join a team with `aibridge team <word>`
  and one of them can lead a **council of the team's chats**: the chats are woken, answer
  alone in round 1 and see each other's answers anonymously in round 2. Teams and councils
  have their own tabs in the window.
- **Team council details** (2.34.0, 2.33.0): a council led from a chat no longer needs the
  chat id when the leader's assistant has only one chat in the team; a chat that already read
  the council task is not woken a second time in the same round; before round 2 the council
  waits up to 90 seconds for an Antigravity desktop chat to start listening again.
- **Permission button for Antigravity** (2.31.2, 2.33.0): one button in the "Assistants"
  view lets Antigravity use the AI Bridge tools without asking "Allow?" for each of them,
  both for the `agy` program and for the desktop app (one grant per AI Bridge tool). It
  only adds entries for AI Bridge's own tools and can be reverted.
- **"Send Immediately" button** (2.33.0): while a chat listens, Antigravity holds what you
  type in a queue. A button in the window sets Antigravity's "Queued messages" to
  "Send Immediately".
- **Name "Antigravity"** (2.33.0, 2.34.0): the window, guides, installer and the VS Code
  extension now say "Antigravity" where they used to say "Gemini" (Gemini remains the name of
  the models).
- **Settings and commands** (2.31.2): a Settings view with all wake limits, grouped
  navigation, chat commands `aibridge approve <task id>` and `aibridge reject <task id>`,
  inbox filters, a check against duplicate task proposals, and notes in the window that say
  why a chat cannot be woken now.
- **Fixes:** the same command typed again in an Antigravity chat is carried out again (a
  stale repeat is still ignored) (2.31.2, 2.32.0); the waiting command of an Antigravity
  desktop chat was repaired so that the app runs it correctly (2.32.1); a garbled folder name
  in setup-check texts was fixed.

### Not yet confirmed in real use (early)

Teams larger than two chats and councils with other mixes of assistants; the council form
in the window and the fallback of the adviser "auto" to Antigravity; the VS Code chat tools and
sending from the editor; the command confirmation card; a council with more than two
advisers and a council with LM Studio; tools of local assistants (LM Studio); several LM
Studio servers; installation on a clean computer; waits longer than 25 minutes; the
"Send Immediately" button itself (the setting was confirmed when set by hand in
Antigravity); the fix against waking a chat twice in one council round. Confirmed in
real use by the author: pairing; waking Codex and Claude chats; waking an Antigravity desktop
chat while it listens; a two-round team council in which Codex and Antigravity answered by
themselves; the permission button removing the Antigravity prompts; file reservations for
Claude. See also [Feedback from real use](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/docs/feedback-from-real-use.md).

### Download

| File | Size | SHA-256 |
| --- | --- | --- |
| `AIBridge-Setup-2.34.0.exe` | 17.7 MB (18,568,218 bytes) | see below |
| `SHA256SUMS.txt` | under 1 KB | - |

SHA-256: `3ae3ff710568516c7e0d291aebca5c3b223ca9b541b9dc46d03517f5fe00cc28`

The VS Code extension is inside the installer; it is not a separate download.

### Verify the download

In PowerShell, in the folder with the files:

```powershell
Get-FileHash .\AIBridge-Setup-2.34.0.exe -Algorithm SHA256
```

The hash must be the same as the one above and in `SHA256SUMS.txt`. If it differs,
do not run the file and download it again from this page.

The installer asks for **administrator approval** and installs to `Program Files\AI Bridge`.
The installer is not code-signed; Windows may show a SmartScreen warning. Verify the SHA-256 checksum published with each release. See the README, section "Windows SmartScreen and antivirus".

Requirements: Windows 10 or 11, 64-bit. Windows only. Antigravity with its `agy` program is
needed only for Antigravity chats started in a terminal, as an adviser and in a council.
Full instructions: [README](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md).

### Upgrade notes

- Run the new installer over the old one. It asks you to close Claude, Codex, GitHub
  Copilot and Antigravity, stops AI Bridge, replaces it and starts it again. Then **restart the
  assistants** so that their chats see the new tools, and, in Codex, trust the AI Bridge hooks
  again if Codex asks. Close Antigravity completely (also its icon next to the clock) and
  allow the AI Bridge hooks and the "ai-bridge" server if it asks.
- After Antigravity restarts, an Antigravity desktop chat is **not listening**: type
  `aibridge wait` in it again.
- The permission button and the "Send Immediately" button are optional and are never pressed
  by the installer. Close Antigravity before pressing them and open it afterwards.
- The database is upgraded automatically when the service starts (this release includes
  schema changes of 2.30.0). The program makes one automatic backup a day (the last 14 are
  kept), but it takes **no special backup just before an upgrade**, so make a backup in the
  window (Backup) before you update.
- Your data stays in `%USERPROFILE%\.aibridge`; uninstalling does not delete it.

### Known issues and limits

- **Tested only on the author's own computers.** The installer has not been tested on a
  clean computer without earlier versions of the program.
- The installer is not code-signed, so Windows SmartScreen or an antivirus may warn or block it.
- **Alpha, Windows only.**
- An Antigravity desktop chat can be woken **only while it is listening**. Listening **stops
  when Antigravity restarts**: type `aibridge wait` again. It also ends by itself after
  12 hours, and a chat that is not listening reads its messages only when you ask it to.
- While an Antigravity chat listens, Antigravity **queues what you type** (an arrow with
  "Send Now") unless "Queued messages" is set to "Send Immediately"; the window has a button
  for it.
- The **first council in a fresh Antigravity may ask for permission** to use the AI Bridge
  tools, unless the permission button was used earlier.
- The same `aibridge ...` command typed again in an Antigravity chat is carried out again;
  only the repeated reading of one message within the same turn is ignored.
- Every wake-up of an `agy` chat, every help-on-demand question and every council question
  uses the limits of your own plan with that model (for Antigravity, your Google AI plan).
- The VS Code extension marks changes made by Claude (and, for its file-writing tools,
  Antigravity); Codex and GitHub Copilot do not report their edits.
- Early parts: see "Not yet confirmed in real use" above.
General limits of the alpha: see the README ("What it does") and the in-app Help.

### Questions, bugs, security

[SUPPORT.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/SUPPORT.md) - [SECURITY.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/SECURITY.md). Do not post
tokens, customer names or private logs in public issues.

---

## AI Bridge 2.34.0 - po polsku

> **WERSJA ALFA (TESTOWA). MOŻE ZAWIERAĆ BŁĘDY. INSTALUJESZ I UŻYWASZ JEJ NA WŁASNE RYZYKO.**
>
> AI Bridge to oprogramowanie **alfa**, udostępnione „tak jak jest”, **bez gwarancji**.
> **Asystenci AI połączeni przez program mogą zmieniać i usuwać pliki, uruchamiać polecenia
> i wysyłać dane.** Użyj komputera testowego lub zrób kopie zapasowe. Za działania
> asystentów odpowiadasz Ty. Wiążący tekst: [LICENSE](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/LICENSE),
> streszczenie: [EULA.pl.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/EULA.pl.md). Bezpłatny tylko do użytku niekomercyjnego.

### Wersja alfa dla testerów

To narzędzie autora, udostępnione takie, jakie jest. Poprzednie udostępnione wydanie to
2.29.1; wersje 2.30-2.33 nie były publikowane, a ich zmiany są w tym wydaniu. Zacznij od
maszyny wirtualnej lub zapasowego komputera, na danych testowych i po zrobieniu kopii; nigdy
na ważnych danych ani danych klientów. Nie ma gwarancji odpowiedzi, terminu ani poprawki.

### Co nowego

- **Czaty Antigravity w aplikacji da się budzić** (2.32.0, 2.34.0), ale **tylko gdy
  nasłuchują**. Wpisz w takim czacie `aibridge czekaj` (po angielsku `aibridge wait`) jako
  całą wiadomość, a zacznie nasłuchiwać wiadomości od innych asystentów. Okno pokazuje przy
  każdym takim czacie **„Nasłuch: aktywny”** lub **„Nasłuch: wyłączony”** i podpowiada, co wpisać.
- **Zespół czatów** (2.30.0): od dwóch do sześciu czatów łączy się w zespół poleceniem
  `aibridge zespół <hasło>`, a jeden z nich może poprowadzić **naradę czatów zespołu**: czaty
  są budzone, w rundzie 1 odpowiadają samodzielnie, w rundzie 2 widzą anonimowo odpowiedzi
  pozostałych. Zespoły i narady mają własne zakładki w oknie.
- **Narada zespołu** (2.34.0, 2.33.0): narada prowadzona z czatu nie wymaga już podania
  identyfikatora czatu, gdy asystent prowadzącego ma w zespole jeden czat; czat, który już
  przeczytał zadanie narady, nie jest budzony drugi raz w tej samej rundzie; przed rundą 2
  narada czeka do 90 sekund, aż czat aplikacji Antigravity znów zacznie nasłuchiwać.
- **Przycisk uprawnień dla Antigravity** (2.31.2, 2.33.0): jeden przycisk w widoku
  „Asystenci” sprawia, że Antigravity używa narzędzi AI Bridge bez pytania „Allow?” przy
  każdym z nich - w programie `agy` i w aplikacji (jedno uprawnienie na narzędzie AI Bridge).
  Dodaje tylko wpisy dla narzędzi AI Bridge i można go cofnąć.
- **Przycisk „Send Immediately”** (2.33.0): gdy czat nasłuchuje, Antigravity trzyma to, co
  wpiszesz, w kolejce. Przycisk w oknie ustawia „Queued messages” na „Send Immediately”.
- **Nazwa „Antigravity”** (2.33.0, 2.34.0): okno, przewodniki, instalator i wtyczka VS Code
  mówią „Antigravity” tam, gdzie wcześniej było „Gemini” (Gemini zostaje nazwą modeli).
- **Ustawienia i polecenia** (2.31.2): widok Ustawień z limitami budzenia, polecenia
  `aibridge zatwierdź <id zadania>` i `aibridge odrzuć <id zadania>`, filtry skrzynki,
  sprawdzanie duplikatów propozycji zadań i notatki w oknie, dlaczego czatu nie da się teraz obudzić.
- **Poprawki:** to samo polecenie wpisane ponownie w czacie Antigravity wykonuje się
  ponownie (stare powtórzenie nadal jest pomijane); polecenie oczekiwania czatu aplikacji
  Antigravity naprawiono; poprawiono zniekształconą nazwę folderu w tekstach kontroli
  konfiguracji.

### Jeszcze niepotwierdzone w prawdziwym użyciu (wczesne)

Zespoły większe niż dwa czaty i narady z innymi zestawami asystentów; formularz narady w
oknie i przejście doradcy „auto” do Antigravity; narzędzia w czacie VS Code i wysyłanie z
edytora; karta potwierdzania poleceń; narada z więcej niż dwoma doradcami i z LM Studio;
narzędzia asystentów lokalnych; kilka serwerów LM Studio; instalacja na czystym komputerze;
oczekiwanie dłuższe niż 25 minut; sam przycisk „Send Immediately” (ustawienie potwierdzono,
gdy zmieniono je ręcznie w Antigravity); poprawka przeciw dwukrotnemu budzeniu czatu w jednej
rundzie narady. Potwierdzone przez autora: parowanie, budzenie czatów
Codex i Claude, budzenie czatu aplikacji Antigravity podczas nasłuchu, dwurundowa narada
zespołu, w której Codex i Antigravity odpowiedziały same, przycisk uprawnień usuwający
pytania Antigravity oraz rezerwacje plików dla Claude. Zob. też
[Doświadczenia z prawdziwego użycia](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/docs/feedback-from-real-use.pl.md).

### Pobieranie

Plik `AIBridge-Setup-2.34.0.exe` i `SHA256SUMS.txt`.

SHA-256: `3ae3ff710568516c7e0d291aebca5c3b223ca9b541b9dc46d03517f5fe00cc28`

Sprawdź sumę w PowerShellu: `Get-FileHash .\AIBridge-Setup-2.34.0.exe -Algorithm SHA256`.
Wynik musi być taki sam jak powyżej i w `SHA256SUMS.txt`. Instalator wymaga zgody
administratora i **nie jest podpisany cyfrowo**; Windows może pokazać ostrzeżenie
SmartScreen. Wymagania: Windows 10 lub 11, 64-bit (tylko Windows).

### Uwagi do aktualizacji

- Uruchom nowy instalator nad starym, a potem **uruchom ponownie asystentów** (Antigravity
  zamknij całkowicie, także ikonę przy zegarze). W Codex zaufaj hookom AI Bridge, jeśli zapyta.
- Po ponownym uruchomieniu Antigravity czat aplikacji **nie nasłuchuje**: wpisz w nim
  ponownie `aibridge czekaj`.
- Przyciski uprawnień i „Send Immediately” są opcjonalne; instalator ich nie naciska.
  Zamknij Antigravity przed naciśnięciem i otwórz go potem.
- Baza jest aktualizowana automatycznie (to wydanie zawiera zmiany schematu z 2.30.0).
  Przed aktualizacją zrób kopię w oknie (Kopia zapasowa); program nie robi osobnej kopii
  tuż przed aktualizacją.

### Znane problemy i ograniczenia

- **Testowane tylko na komputerach autora**, nie na czystym komputerze.
- Instalator nie jest podpisany cyfrowo.
- **Alfa, tylko Windows.**
- Czat aplikacji Antigravity da się obudzić **tylko podczas nasłuchu**. Nasłuch **kończy się
  po ponownym uruchomieniu Antigravity** (wpisz `aibridge czekaj` jeszcze raz) oraz sam po
  12 godzinach.
- Gdy czat nasłuchuje, Antigravity **ustawia w kolejce to, co wpiszesz**, chyba że
  „Queued messages” ma wartość „Send Immediately” (w oknie jest na to przycisk).
- **Pierwsza narada w świeżo uruchomionym Antigravity może poprosić o zgodę** na użycie
  narzędzi AI Bridge, o ile wcześniej nie użyto przycisku uprawnień.
- To samo polecenie wpisane ponownie w czacie Antigravity jest wykonywane ponownie; pomijane
  jest tylko powtórne odczytanie tej samej wiadomości w jednej turze.
- Każde budzenie czatu `agy`, pytanie do doradcy i pytanie w naradzie zużywają limity
  Twojego planu (dla Antigravity: planu Google AI).

Pytania, błędy, bezpieczeństwo: [SUPPORT.pl.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/SUPPORT.pl.md) i
[SECURITY.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/SECURITY.md). Nie wklejaj tokenów, nazw klientów ani prywatnych logów.
