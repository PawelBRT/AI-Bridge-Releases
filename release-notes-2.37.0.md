## AI Bridge 2.37.0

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
release made available was 2.36.3; the version 2.36.4 was not published, and its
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
[changelog](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/CHANGELOG.md). In short, since 2.36.3:

- **Notice of a new version** (2.37.0). Once a day AI Bridge asks GitHub for the latest
  release of this repository (no data about you or your chats is sent). When a newer version
  exists, the window shows a bar with a link to the releases page and a "Hide" button. You can
  turn the check off in Settings > New versions. Installs of 2.36.3 or older do not have it:
  install 2.37.0 once by hand.
- **Codex follow-up wakes** (2.37.0): when a Codex chat is woken a second time in the
  background, the text says it is the same wake, so the chat handles it once (2.36.4: a chat
  that was already opened in its app after the wake gets no background turn).
- **Tool servers** (2.36.4): a tool server that sends a reply line that is too long ends that
  call at once instead of waiting for the time limit.
- The note "restart your app" disappears when the versions match again (2.36.4).

For everything since 2.34.0 see the [2.36.3 release notes](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/release-notes-2.36.3.md).

### Not yet confirmed in real use (early)

Everything listed as early in 2.36.3 that is not named below; the Codex follow-up wake text.
Confirmed in real use by the author: the new-version check (the service reads the latest
release; the bar appears for a newer version and "Hide" hides it). The click on "Releases page"
was not tested. See also [Feedback from real use](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/docs/feedback-from-real-use.md).

### Download

| File | Size | SHA-256 |
| --- | --- | --- |
| `AIBridge-Setup-2.37.0.exe` | 17.7 MB (18,590,311 bytes) | see below |
| `SHA256SUMS.txt` | under 1 KB | - |

SHA-256: `171f59f5e18c290a29328b48813d2fa4bf2cc590ac2efaad970d4d3d66129643`

The VS Code extension is inside the installer; it is not a separate download.

### Verify the download

In PowerShell, in the folder with the files:

```powershell
Get-FileHash .\AIBridge-Setup-2.37.0.exe -Algorithm SHA256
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

## AI Bridge 2.37.0 - po polsku

> **WERSJA ALFA (TESTOWA). MOŻE ZAWIERAĆ BŁĘDY. INSTALUJESZ I UŻYWASZ JEJ NA WŁASNE RYZYKO.**
>
> AI Bridge to oprogramowanie **alfa**, udostępnione „tak jak jest”, **bez gwarancji**.
> **Asystenci AI połączeni przez program mogą zmieniać i usuwać pliki, uruchamiać polecenia
> i wysyłać dane.** Użyj komputera testowego lub zrób kopie zapasowe. Za działania
> asystentów odpowiadasz Ty. Wiążący tekst: [LICENSE](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/LICENSE),
> streszczenie: [EULA.pl.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/EULA.pl.md). Bezpłatny tylko do użytku niekomercyjnego.

### Wersja alfa dla testerów

To narzędzie autora, udostępnione takie, jakie jest. Poprzednie udostępnione wydanie to
2.36.3; wersja 2.36.4 nie była publikowana, a jej zmiany są w tym wydaniu. Zacznij od
maszyny wirtualnej lub zapasowego komputera, na danych testowych i po zrobieniu kopii; nigdy
na ważnych danych ani danych klientów. Nie ma gwarancji odpowiedzi, terminu ani poprawki.

### Co nowego

- **Powiadomienie o nowej wersji** (2.37.0). Raz dziennie AI Bridge pyta GitHub o najnowsze
  wydanie tego repozytorium (nie wysyła żadnych danych o Tobie ani o czatach). Gdy jest nowsza
  wersja, okno pokazuje pasek z odnośnikiem do strony wydań i przyciskiem „Ukryj”. Sprawdzanie
  można wyłączyć w Ustawieniach > Nowe wersje. Instalacje 2.36.3 i starsze tego nie mają:
  zainstaluj 2.37.0 raz ręcznie.
- **Ponowne budzenie Codex** (2.37.0): gdy czat Codex jest budzony drugi raz w tle, tekst mówi,
  że to to samo budzenie, więc czat obsłuży je raz (2.36.4: czat otwarty w swojej aplikacji po
  budzeniu nie dostaje tury w tle).
- **Serwery narzędzi** (2.36.4): serwer, który wyśle za długi wiersz odpowiedzi, od razu kończy
  to wywołanie zamiast czekać do limitu czasu.
- Uwaga „uruchom ponownie aplikację” znika, gdy wersje znów są zgodne (2.36.4).

Wszystko od 2.34.0: [opis wydania 2.36.3](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/release-notes-2.36.3.md).

### Jeszcze niepotwierdzone w prawdziwym użyciu (wczesne)

Wszystko, co w 2.36.3 było oznaczone jako wczesne, a nie jest wymienione niżej; tekst
ponownego budzenia Codex. Potwierdzone przez autora: sprawdzanie nowej wersji (usługa odczytuje
najnowsze wydanie; pasek pojawia się dla nowszej wersji, a „Ukryj” go chowa). Kliknięcie
„Strona wydań” nie było sprawdzone. Zob. też
[Doświadczenia z prawdziwego użycia](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/docs/feedback-from-real-use.pl.md).

### Pobieranie

Plik `AIBridge-Setup-2.37.0.exe` i `SHA256SUMS.txt`.

SHA-256: `171f59f5e18c290a29328b48813d2fa4bf2cc590ac2efaad970d4d3d66129643`

Sprawdź sumę w PowerShellu: `Get-FileHash .\AIBridge-Setup-2.37.0.exe -Algorithm SHA256`.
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
