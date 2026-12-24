## AI Bridge 2.39.0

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
release made available was 2.38.1. Please install and test by **starting in a virtual machine** (for
example Hyper-V or VirtualBox with a fresh Windows 10/11) or on a spare computer, with test
data and backups made first; only later, if you decide to, on your own computer, and never
with important or customer data. New versions keep arriving with new functions that are not
tested continuously; something that worked in an earlier version may stop working, and this
note marks what is early. Testing is voluntary and unpaid. There is **no guaranteed answer,
response time or fix**, and no support contract. See
[Looking for alpha testers](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md#looking-for-alpha-testers) in the README.

### What is new

What the program does: see the [README](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md). The full list is in the
[changelog](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/CHANGELOG.md). In short, since 2.38.1:

- **Usage-limit warnings for Codex and Claude.** A bar in the window appears when the 5-hour or
  the weekly limit is 80% used or used up, with the time it resets. Settings > Usage limits shows
  all readings and has the switch. No model is asked. **On by default for Codex:** every
  15 minutes the service starts the Codex program for a moment and asks it for the limits;
  Codex gets them from its provider with your Codex sign-in. For Claude you set the status line
  yourself (Settings has the sentence to copy); this changes Claude Code's settings. Gemini and
  Antigravity are not covered.
- **Councils say at the start who cannot be woken**, for example an Antigravity chat that is not
  listening, instead of only in the result.
- **Fixed:** an assistant could start or finish a task that waits for another one; unsaved text
  of the project brief was lost when another thread was clicked.
- Messages to everyone show who has confirmed reading them.

### Not yet confirmed in real use (early)

Everything listed as early in 2.38.1, and: the Claude limits were tested only with sample data,
not with a real Claude status line; the council warning was tested automatically, not yet in a
real council. Reading the Codex limits was confirmed on the author's computer. The in-app guide
does not describe the usage limits yet. See also [Feedback from real use](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/docs/feedback-from-real-use.md).

### Download

| File | Size | SHA-256 |
| --- | --- | --- |
| `AIBridge-Setup-2.39.0.exe` | 17.7 MB (18,607,352 bytes) | see below |
| `SHA256SUMS.txt` | under 1 KB | - |

SHA-256: `f67ea617b59ea0627e34928cf5b2a9cff63493053a66d6da4170f87a56f323c8`

The VS Code extension is inside the installer; it is not a separate download.

### Verify the download

In PowerShell, in the folder with the files:

```powershell
Get-FileHash .\AIBridge-Setup-2.39.0.exe -Algorithm SHA256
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

## AI Bridge 2.39.0 - po polsku

> **WERSJA ALFA (TESTOWA). MOŻE ZAWIERAĆ BŁĘDY. INSTALUJESZ I UŻYWASZ JEJ NA WŁASNE RYZYKO.**
>
> AI Bridge to oprogramowanie **alfa**, udostępnione „tak jak jest”, **bez gwarancji**.
> **Asystenci AI połączeni przez program mogą zmieniać i usuwać pliki, uruchamiać polecenia
> i wysyłać dane.** Użyj komputera testowego lub zrób kopie zapasowe. Za działania
> asystentów odpowiadasz Ty. Wiążący tekst: [LICENSE](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/LICENSE),
> streszczenie: [EULA.pl.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/EULA.pl.md). Bezpłatny tylko do użytku niekomercyjnego.

### Wersja alfa dla testerów

To narzędzie autora, udostępnione takie, jakie jest. Poprzednie udostępnione wydanie to
2.38.1. Zacznij od
maszyny wirtualnej lub zapasowego komputera, na danych testowych i po zrobieniu kopii; nigdy
na ważnych danych ani danych klientów. Nie ma gwarancji odpowiedzi, terminu ani poprawki.

### Co nowego

- **Ostrzeżenia o limitach użycia Codexa i Claude.** Pasek w oknie pojawia się, gdy limit
  5-godzinny albo tygodniowy jest wykorzystany w 80% albo wyczerpany, i podaje, kiedy się odnowi.
  Ustawienia > Limity użycia pokazują wszystkie odczyty i mają przełącznik. Żaden model nie jest
  pytany. **Dla Codexa domyślnie włączone:** co 15 minut usługa uruchamia na chwilę program Codex
  i pyta go o limity; Codex pobiera je od swojego dostawcy na Twoim logowaniu. Dla Claude pasek
  stanu ustawiasz samodzielnie (w Ustawieniach jest zdanie do skopiowania); zmienia to ustawienia
  Claude Code. Gemini i Antigravity nie są objęte.
- **Narada od razu mówi, kogo nie da się obudzić**, na przykład czatu Antigravity, który nie
  nasłuchuje, a nie dopiero w wyniku.
- **Naprawione:** asystent mógł zacząć albo zamknąć zadanie, które czeka na inne; niezapisany
  tekst karty projektu znikał po kliknięciu innej rozmowy.
- Przy wiadomościach do wszystkich widać, kto potwierdził odczyt.

### Jeszcze niepotwierdzone w prawdziwym użyciu (wczesne)

Wszystko, co w 2.38.1 było oznaczone jako wczesne, oraz: limity Claude sprawdzono tylko na danych
przykładowych, nie z prawdziwym paskiem stanu Claude; ostrzeżenie w naradzie sprawdzono testami
automatycznymi, jeszcze nie w prawdziwej naradzie. Odczyt limitów Codexa potwierdzono na komputerze
autora. Pomoc w programie jeszcze nie opisuje limitów użycia. Zob. też
[Doświadczenia z prawdziwego użycia](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/docs/feedback-from-real-use.pl.md).

### Pobieranie

Plik `AIBridge-Setup-2.39.0.exe` i `SHA256SUMS.txt`.

SHA-256: `f67ea617b59ea0627e34928cf5b2a9cff63493053a66d6da4170f87a56f323c8`

Sprawdź sumę w PowerShellu: `Get-FileHash .\AIBridge-Setup-2.39.0.exe -Algorithm SHA256`.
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
