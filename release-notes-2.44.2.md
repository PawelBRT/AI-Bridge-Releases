## AI Bridge 2.44.2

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
release made available was 2.44.1. Please install and test by **starting in a virtual machine** (for
example Hyper-V or VirtualBox with a fresh Windows 10/11) or on a spare computer, with test
data and backups made first; only later, if you decide to, on your own computer, and never
with important or customer data. New versions keep arriving with new functions that are not
tested continuously; something that worked in an earlier version may stop working, and this
note marks what is early. Testing is voluntary and unpaid. There is **no guaranteed answer,
response time or fix**, and no support contract. See
[Looking for alpha testers](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md#looking-for-alpha-testers) in the README.

### What is new

What the program does: see the [README](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/README.md). The full list is in the
[changelog](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/CHANGELOG.md). New since 2.44.1: **a link to
buy the author a coffee** (Ko-fi) at the end of Help and in Settings. It is a voluntary gift, gives nothing in
return, and opens in your browser only when you click it. Nothing else has changed.

New in 2.44.1, compared with 2.39.0:

- **A team board.** The chats of a team share what they found out and answer each other. Only the
  chats that are named are woken.
- **A leader and assignments.** You choose one chat of the team as the leader; it gives work to the
  others and is told about the result. By default every assignment waits for your approval.
- **One team on two computers and in the cloud.** Type the same `aibridge team <word>` in a chat on a
  linked computer. A cloud chat of Claude Code (claude.ai/code) is added in the window; it answers
  through its **private** GitHub repository.
- **API worker, off by default.** A chat can order larger work from Claude that is **billed to your
  own API key**, on a copy of the folder, with limits in USD that you set.
- **Fixed:** the Assistants view now recognises a Claude login that ran out.

### Not yet confirmed in real use (early)

Everything listed as early in 2.39.0, except the size of a team. Tried by the author on 2026-12-30 with a
few messages each: a board entry and an assignment between Claude and Codex, one small API job, and a
team of chats on two computers and one cloud chat that wrote to each other and woke each other up.
**Not** confirmed in real use: assignments for a cloud chat or for a chat on the other computer, a leader on
the other computer, larger API jobs, longer work of such teams. The amounts of the API worker are
estimates; set a spending limit in the provider's console too.

### Download

| File | Size | SHA-256 |
| --- | --- | --- |
| `AIBridge-Setup-2.44.2.exe` | 17.9 MB (18,815,180 bytes) | see below |
| `SHA256SUMS.txt` | under 1 KB | - |

SHA-256: `e9cac592de153d454656f1822813649d10128311df4fa97480a8c8f3b298401b`

The VS Code extension is inside the installer; it is not a separate download.

### Verify the download

In PowerShell, in the folder with the files:

```powershell
Get-FileHash .\AIBridge-Setup-2.44.2.exe -Algorithm SHA256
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

## AI Bridge 2.44.2 - po polsku

> **WERSJA ALFA (TESTOWA). MOŻE ZAWIERAĆ BŁĘDY. INSTALUJESZ I UŻYWASZ JEJ NA WŁASNE RYZYKO.**
>
> AI Bridge to oprogramowanie **alfa**, udostępnione „tak jak jest”, **bez gwarancji**.
> **Asystenci AI połączeni przez program mogą zmieniać i usuwać pliki, uruchamiać polecenia
> i wysyłać dane.** Użyj komputera testowego lub zrób kopie zapasowe. Za działania
> asystentów odpowiadasz Ty. Wiążący tekst: [LICENSE](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/LICENSE),
> streszczenie: [EULA.pl.md](https://github.com/PawelBRT/AI-Bridge-Releases/blob/main/EULA.pl.md). Bezpłatny tylko do użytku niekomercyjnego.

### Wersja alfa dla testerów

To narzędzie autora, udostępnione takie, jakie jest. Poprzednie udostępnione wydanie to
2.44.1. Zacznij od
maszyny wirtualnej lub zapasowego komputera, na danych testowych i po zrobieniu kopii; nigdy
na ważnych danych ani danych klientów. Nie ma gwarancji odpowiedzi, terminu ani poprawki.

### Co nowego

Nowe od 2.44.1: **link „Postaw kawę autorowi”** (Ko-fi) na końcu Pomocy i w Ustawieniach. To dobrowolny dar,
nic nie daje w zamian, a strona otwiera się w przeglądarce dopiero po kliknięciu. Poza tym nic się nie zmieniło.

Nowe w 2.44.1 w porównaniu z 2.39.0:

- **Tablica zespołu.** Czaty zespołu dzielą się odkryciami i odpowiadają sobie. Budzone są tylko czaty
  wskazane.
- **Prowadzący i zlecenia.** Wybierasz jeden czat zespołu, który zleca pracę pozostałym i dostaje
  wyniki. Domyślnie każde zlecenie czeka na Twoją zgodę.
- **Jeden zespół na dwóch komputerach i w chmurze.** Wpisz to samo `aibridge zespół <słowo>` w czacie
  na połączonym komputerze. Czat Claude Code w chmurze (claude.ai/code) dodajesz w oknie; odpowiada
  przez swoje **prywatne** repozytorium GitHub.
- **Wykonawca na API, domyślnie wyłączony.** Czat może zlecić Claude większą pracę **płatną z Twojego
  klucza API**, na kopii folderu, z limitami w USD, które ustawiasz.
- **Naprawione:** widok „Asystenci” rozpoznaje teraz wygasłe logowanie Claude.

### Jeszcze niepotwierdzone w prawdziwym użyciu (wczesne)

Wszystko, co w 2.39.0 było oznaczone jako wczesne, poza wielkością zespołu. Autor wypróbował 2026-12-30,
po kilka wiadomości: wpis na tablicy i zlecenie między Claude i Codexem, jedno małe zlecenie na API oraz
zespół z czatami na dwóch komputerach i jednym w chmurze, które pisały do siebie i się budziły.
**Niepotwierdzone:** zlecenia dla czatu w chmurze i na drugim komputerze, prowadzący na drugim komputerze,
większe zlecenia na API, dłuższa praca takich zespołów. Kwoty wykonawcy na API są szacunkowe; ustaw limit
także w konsoli dostawcy.

### Pobieranie

Plik `AIBridge-Setup-2.44.2.exe` i `SHA256SUMS.txt`.

SHA-256: `e9cac592de153d454656f1822813649d10128311df4fa97480a8c8f3b298401b`

Sprawdź sumę w PowerShellu: `Get-FileHash .\AIBridge-Setup-2.44.2.exe -Algorithm SHA256`.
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
