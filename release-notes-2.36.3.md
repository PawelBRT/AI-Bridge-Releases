## AI Bridge 2.36.3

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
release made available was 2.34.0; the versions 2.35.0 to 2.36.2 were not published, and their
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
[changelog](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/CHANGELOG.md). In short, since 2.34.0:

- **Antigravity desktop chats keep listening** (2.36.2). A woken chat is told to start
  waiting again before it ends its turn, so after one `aibridge wait` it can be woken again
  and again (until Antigravity restarts or 12 hours pass).
- **You see whether a message woke its chat** (2.36.0). Each message to a paired chat has a
  wake state - waiting, sent or expired (not woken within 30 minutes) - with a note in plain
  words. An Antigravity chat that starts listening is woken within about 10 seconds.
- **A bar in the window** (2.36.0) names the Antigravity chats that are not listening while
  messages wait for them, with a **"Copy aibridge wait"** button.
- **Pair badge** (2.35.0): each active pair shows "Wake ready", "Wake will not work now" (with
  the chats that cannot be woken) or "Wake off".
- **Note after an update** (2.36.0): a chat that still runs the old AI Bridge tools says once
  that its app must be restarted.
- **English texts** (2.35.0): default cooperation rules, source modes and thread titles follow
  the language of the window.
- **Fixes from a code review by an AI chat** (2.36.3, each point checked in the code): a linked
  computer can create a pair only as the answer to an offer made here; task status notes are
  masked; question links cannot be forged and an answered question does not wake again; tasks
  in autonomous mode go to the assignee; a turned-off tool server does not run calls approved
  earlier; network-share paths are refused as chat folders; a busy database is no longer
  reported as a wrong key; a council never stays "running" after a write error; and smaller fixes.
- The waiting command of an Antigravity chat no longer prints a `#< CLIXML` block (2.36.1).

### Not yet confirmed in real use (early)

Everything listed as early in 2.34.0 that is not named below; the "Copy aibridge wait" button
and the note after an update; the protection of computer pairing (tested only in unit tests);
a follow-up wake of a busy Claude chat. Confirmed in real use by the author: waking an
Antigravity desktop chat within seconds of it starting to listen; the chat waiting again by
itself after answering (several times in a row); no CLIXML block; the wake state of a message;
pairing; waking Codex and Claude chats. See also [Feedback from real use](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/docs/feedback-from-real-use.md).

### Download

| File | Size | SHA-256 |
| --- | --- | --- |
| `AIBridge-Setup-2.36.3.exe` | 17.7 MB (18,582,200 bytes) | see below |
| `SHA256SUMS.txt` | under 1 KB | - |

SHA-256: `2940276733b638d8ef3ae10db60ca1b60042b5820fdb80063b636d1164a1d154`

The VS Code extension is inside the installer; it is not a separate download.

### Verify the download

In PowerShell, in the folder with the files:

```powershell
Get-FileHash .\AIBridge-Setup-2.36.3.exe -Algorithm SHA256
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
- The database is upgraded automatically when the service starts . The program makes one automatic backup a day (the last 14 are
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

## AI Bridge 2.36.3 - po polsku

> **WERSJA ALFA (TESTOWA). MOŻE ZAWIERAĆ BŁĘDY. INSTALUJESZ I UŻYWASZ JEJ NA WŁASNE RYZYKO.**
>
> AI Bridge to oprogramowanie **alfa**, udostępnione „tak jak jest”, **bez gwarancji**.
> **Asystenci AI połączeni przez program mogą zmieniać i usuwać pliki, uruchamiać polecenia
> i wysyłać dane.** Użyj komputera testowego lub zrób kopie zapasowe. Za działania
> asystentów odpowiadasz Ty. Wiążący tekst: [LICENSE](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/LICENSE),
> streszczenie: [EULA.pl.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/EULA.pl.md). Bezpłatny tylko do użytku niekomercyjnego.

### Wersja alfa dla testerów

To narzędzie autora, udostępnione takie, jakie jest. Poprzednie udostępnione wydanie to
2.34.0; wersje 2.35.0-2.36.2 nie były publikowane, a ich zmiany są w tym wydaniu. Zacznij od
maszyny wirtualnej lub zapasowego komputera, na danych testowych i po zrobieniu kopii; nigdy
na ważnych danych ani danych klientów. Nie ma gwarancji odpowiedzi, terminu ani poprawki.

### Co nowego

- **Czaty aplikacji Antigravity dalej nasłuchują** (2.36.2). Obudzony czat dostaje
  przypomnienie, żeby przed końcem tury znów zacząć czekać, więc po jednym `aibridge czekaj`
  da się go budzić wielokrotnie (do ponownego uruchomienia Antigravity lub przez 12 godzin).
- **Widać, czy wiadomość obudziła czat** (2.36.0): stan budzenia - czeka, wysłane albo
  wygasło (nie obudzono w ciągu 30 minut) - z notatką. Czat Antigravity, który zacznie
  nasłuchiwać, jest budzony w ok. 10 sekund.
- **Pasek w oknie** (2.36.0) wymienia czaty Antigravity, które nie nasłuchują, gdy czekają na
  nie wiadomości, z przyciskiem **„Kopiuj aibridge czekaj”**.
- **Znaczek pary** (2.35.0): „Budzenie gotowe”, „Budzenie teraz nie zadziała” (z czatami,
  których nie da się obudzić) albo „Budzenie wyłączone”.
- **Uwaga po aktualizacji** (2.36.0): czat ze starymi narzędziami AI Bridge raz informuje, że
  trzeba ponownie uruchomić jego aplikację.
- **Teksty angielskie** (2.35.0): domyślne zasady współpracy, tryby źródeł i tytuły wątków
  zgodne z językiem okna.
- **Poprawki z przeglądu kodu przez czat AI** (2.36.3, każdy punkt sprawdzony w kodzie):
  drugi komputer utworzy parę tylko w odpowiedzi na ofertę wysłaną stąd; notatki stanu zadań
  są maskowane; nie da się podrobić odnośników pytań, a pytanie z odpowiedzią nie budzi
  ponownie; zadania w trybie samodzielnym trafiają do wykonawcy; wyłączony serwer narzędzi nie
  wykona wcześniej zatwierdzonych wywołań; ścieżki udziałów sieciowych są odrzucane; zajęta baza
  nie jest zgłaszana jako zły klucz; narada nie zostaje „w toku” po błędzie zapisu; drobniejsze poprawki.
- Polecenie czekania czatu Antigravity nie wypisuje już bloku `#< CLIXML` (2.36.1).

### Jeszcze niepotwierdzone w prawdziwym użyciu (wczesne)

Wszystko, co w 2.34.0 było oznaczone jako wczesne, a nie jest wymienione niżej; przycisk
„Kopiuj aibridge czekaj” i uwaga po aktualizacji; ochrona parowania komputerów (sprawdzona
tylko testami); ponowne budzenie zajętego czatu Claude. Potwierdzone przez autora: budzenie
czatu aplikacji Antigravity w kilka sekund od rozpoczęcia nasłuchu; samodzielny powrót czatu
do czekania po odpowiedzi (kilka razy z rzędu); brak bloku CLIXML; stan budzenia wiadomości;
parowanie; budzenie czatów Codex i Claude. Zob. też
[Doświadczenia z prawdziwego użycia](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/docs/feedback-from-real-use.pl.md).

### Pobieranie

Plik `AIBridge-Setup-2.36.3.exe` i `SHA256SUMS.txt`.

SHA-256: `2940276733b638d8ef3ae10db60ca1b60042b5820fdb80063b636d1164a1d154`

Sprawdź sumę w PowerShellu: `Get-FileHash .\AIBridge-Setup-2.36.3.exe -Algorithm SHA256`.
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
- Baza jest aktualizowana automatycznie.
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
