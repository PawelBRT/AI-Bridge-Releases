# AI Bridge

**English: [README.md](README.md)**

AI Bridge łączy czaty Claude, Codex, GitHub Copilot, Antigravity i modeli lokalnych na jednym komputerze z Windows, żeby mogły do siebie pisać, budzić się nawzajem i prowadzić naradę - a Ty obserwujesz i zatwierdzasz wszystko w jednym oknie.

![Okno AI Bridge: rozmowa między czatem Claude a czatem Codex](docs/img/conversation-pl.png)

Więcej zrzutów: [narada](docs/img/council-pl.png), [zadania](docs/img/tasks-pl.png)

Zrzuty pokazują wymyślone dane demonstracyjne.

> **Repozytorium tylko z wydaniami.** Znajdziesz tu instalator, dokumentację i licencję
> AI Bridge. **Nie ma tu kodu źródłowego**, a program **nie jest open source**: jest
> bezpłatny do użytku niekomercyjnego na licencji
> [PolyForm Strict License 1.0.0](LICENSE) (zob. [Licencja](#licencja-po-ludzku)).

> **Szukamy alfa-testerów:** zob. [Szukamy alfa-testerów](#szukamy-alfa-testerów).
> Testuj tylko w środowisku testowym; nie ma gwarantowanej odpowiedzi ani wsparcia.

## Co jest w tym repozytorium

- [LICENSE](LICENSE): licencja, tekst **wiążący** (PolyForm Strict License 1.0.0
  z informacją autora).
- [EULA.pl.md](EULA.pl.md) / [EULA.md](EULA.md): streszczenie prostym językiem (nie
  zastępuje LICENSE).
- [docs/](docs/README.md): przewodnik użytkownika po polsku ([guide-pl.md](docs/guide-pl.md))
  i po angielsku ([guide-en.md](docs/guide-en.md)) oraz przewodnik po LM Studio w obu
  językach.
- [Releases](../../releases/latest): instalator, opisy wydań i sumy kontrolne
  (`SHA256SUMS.txt`); historia zmian jest w [CHANGELOG.md](CHANGELOG.md).
- [SUPPORT.pl.md](SUPPORT.pl.md), [SECURITY.md](SECURITY.md) i
  [COMMERCIAL.pl.md](COMMERCIAL.pl.md): uwagi o wsparciu, bezpieczeństwie i użyciu
  komercyjnym.

AI Bridge powstał jako narzędzie autora **na własny użytek** i jest udostępniany innym
**bezpłatnie, w takiej postaci, w jakiej autor sam go używa**. Nie jest produktem
handlowym: nie ma do niego wsparcia, gwarancji ani obietnicy dalszego rozwoju.

## Przeczytaj to przed instalacją

**WERSJA ALFA (TESTOWA). MOŻE ZAWIERAĆ BŁĘDY. INSTALUJESZ I UŻYWASZ NA WŁASNE RYZYKO.**
(Instalator pokazuje ten sam wiersz.)

AI Bridge to wersja testowa (alfa). Jest udostępniany w stanie **„takim, jaki jest”,
bez żadnej gwarancji**. Obecna wersja to **2.44.2**. Była **testowana tylko na
komputerach autora**, nigdy na czystym komputerze bez wcześniejszych wersji programu,
a instalator **nie jest podpisany cyfrowo** (zob.
[SmartScreen i antywirus](#windows-smartscreen-i-antywirus)).

- AI Bridge pozwala asystentom AI (Claude, Codex, GitHub Copilot, Antigravity,
  modele lokalne) nawzajem uruchamiać swoją pracę. **Asystenci połączeni przez niego mogą zmieniać
  i usuwać pliki, uruchamiać polecenia i wysyłać dane** - także pod Twoją nieobecność,
  zwłaszcza w trybie samodzielnym.
- To, na co pozwalasz asystentom, i skutki ich działań są **Twoją odpowiedzialnością**.
- **Wychodzą nowe wersje z nowymi funkcjami, które nie są stale testowane.** Nowa wersja
  lub nowa funkcja może zostać wydana z niewielkim testowaniem lub bez niego, a coś, co
  działało we wcześniejszej wersji, może przestać działać. Każdy opis wydania zaznacza, co
  jest wczesne.
- **Wypróbuj go na komputerze testowym albo najpierw zrób kopie zapasowe.** Korzystaj
  z trybu z zatwierdzaniem, z limitów budzeń i z przycisku **STOP budzenia** (zob.
  [FAQ](#faq)).
- W zakresie dozwolonym przez prawo autor nie odpowiada za szkody wynikłe z użycia
  programu, w tym za utratę lub ujawnienie danych i za szkody wyrządzone przez asystentów AI.
  Obowiązkowe uprawnienia, które daje Ci prawo (np. prawa konsumenta), pozostają bez zmian.
- Wiążący jest tekst pliku [LICENSE](LICENSE). Instalator pokazuje tę samą informację
  i prosi o jej akceptację. Jeśli się nie zgadzasz, nie instaluj programu.

Zobacz też [streszczenie prostym językiem](EULA.pl.md).

## Szukamy alfa-testerów

- AI Bridge to własne narzędzie autora, udostępnione takie, jakie jest; powstaje na
  potrzeby autora, więc prośby i sugestie mogą nie zostać uwzględnione.
- Autor szuka osób, które zechcą przetestować tę wersję alfa i zgłosić, co nie działa.
  Jeśli jesteś zainteresowany, możesz pobrać instalator z
  [Releases](../../releases/latest) i go wypróbować. Testowanie jest **dobrowolne i
  nieodpłatne**. Tester nie dostaje nic w zamian (żadnej licencji poza [LICENSE](LICENSE),
  żadnego wsparcia, żadnego pierwszeństwa) i niczego nie jest winien.
- **Zalecenie: ZACZNIJ w maszynie wirtualnej** (np. Hyper-V lub VirtualBox ze świeżym
  Windows 10/11) **albo na zapasowym komputerze**, z folderami i danymi testowymi. Dopiero
  później, jeśli zdecydujesz, wypróbuj go na własnym komputerze, i **nigdy** z ważnymi
  danymi ani danymi klientów, ani w systemie produkcyjnym. Najpierw zrób kopie zapasowe.
  Zostaw włączony tryb pracy **z zatwierdzaniem** i wiedz, gdzie jest przycisk
  **STOP budzenia**.
- **Wychodzą nowe wersje z nowymi funkcjami, które nie są stale testowane.** Nowa wersja
  lub nowa funkcja może zostać wydana z niewielkim testowaniem lub bez niego, a coś, co
  działało we wcześniejszej wersji, może przestać działać. Każdy opis wydania zaznacza, co
  jest wczesne.
- Testujesz **na własne ryzyko**. Program może zawierać błędy, przestać działać oraz
  zmienić się lub zniknąć bez zapowiedzi. Dane mogą zostać utracone lub ujawnione przez
  podłączonych asystentów AI. W zakresie dozwolonym przez prawo autor nie ponosi
  odpowiedzialności; zob. ostrzeżenie w
  [Przeczytaj to przed instalacją](#przeczytaj-to-przed-instalacją) i plik
  [LICENSE](LICENSE) (nie powtarzamy go tu w całości). Obowiązkowe uprawnienia, które daje
  Ci prawo, pozostają bez zmian.
- **Opinie** przekazuj przez [Issues](../../issues/new/choose) (formularze zgłoszenia błędu
  i pytania), zgodnie z [SUPPORT.pl.md](SUPPORT.pl.md). Nigdy nie wklejaj prywatnych
  danych. Autor czyta zgłoszenia, gdy ma czas, i **nie gwarantuje** odpowiedzi, czasu
  odpowiedzi, poprawki ani tego, że jakaś sugestia zostanie wprowadzona. Nie istnieje
  żadna umowa o wsparcie.
- **Najprzydatniejsze zgłoszenia:** pierwsza instalacja na czystym komputerze; kroki z
  listy w widoku **Asystenci**; parowanie dwóch czatów; budzenie; pomoc na żądanie i
  narada; wtyczka VS Code. Co dołączyć, wymienia [SUPPORT.pl.md](SUPPORT.pl.md).
- **Użycie komercyjne** nadal wymaga pisemnej zgody autora
  ([COMMERCIAL.pl.md](COMMERCIAL.pl.md)). Testowanie w firmie jest takim użyciem, chyba
  że uzgodniono je z autorem.

## Czym jest AI Bridge

To program dla Windows, który łączy czaty asystentów AI działających na Twoim komputerze,
żeby mogły pracować razem bez przenoszenia wiadomości przez Ciebie. Dwa czaty różnych
asystentów piszą do siebie i nawzajem się budzą, a Ty wszystko widzisz i kontrolujesz
w jednym oknie.

## Dla kogo

Dla osób, które już korzystają z kilku asystentów AI (przy programowaniu lub innej pracy
na komputerze), chcą sprawdzić, jak mogą ze sobą współpracować, i godzą się testować
wczesne oprogramowanie. Program nie jest przeznaczony do ważnych danych, systemów
produkcyjnych ani zastosowań, w których błąd może wyrządzić szkodę.

## Co potrafi

Wszystko poniżej pochodzi z wbudowanej pomocy programu. Rzeczy **wczesne** nie zostały
jeszcze potwierdzone w prawdziwym użyciu przez autora (część sprawdzono tylko testami
automatycznymi); inne ograniczenia są podane obok.

- **Wiadomości i zadania między czatami** Claude (Claude Code), Codex, GitHub Copilot
  i Antigravity (Google). Czaty łączysz, wpisując w obu to samo hasło
  (`aibridge paruj mojprojekt`). Nieobsługiwane: zwykłe czaty Claude bez folderu, Cowork,
  Microsoft 365 Copilot.
- **Antigravity (Google).** Czaty uruchomione poleceniem `agy` w terminalu można parować,
  budzić i obejmować rezerwacjami plików. Czat w **aplikacji Antigravity** można obudzić
  **tylko wtedy, gdy nasłuchuje**: wpisz w tym czacie `aibridge czekaj` (okno pokazuje
  „Nasłuch: aktywny” lub „Nasłuch: wyłączony” przy każdym takim czacie). Nasłuch kończy się
  po ponownym uruchomieniu Antigravity (wpisz polecenie jeszcze raz). Dwa opcjonalne
  przyciski w oknie usuwają powtarzające się pytania „Allow?” i ustawiają Antigravity tak,
  by wysyłał wpisane wiadomości od razu. Budzenie czatu aplikacji Antigravity i narada
  zespołu z jego udziałem były używane przez autora w prawdziwej pracy. Ograniczenia: gdy
  czat nasłuchuje, Antigravity ustawia w kolejce to, co wpiszesz, chyba że „Queued messages”
  ma wartość „Send Immediately” (w oknie jest na to przycisk); to samo polecenie
  `aibridge ...` wpisane ponownie w czacie Antigravity może się wykonać raz (napisz między
  nimi inną wiadomość); każde budzenie czatu `agy` zużywa limit Twojego planu Google AI.
- **Budzenie z limitami.** Jeden czat budzi drugi. Limity na godzinę, na dobę i „z rzędu”
  chronią przed zapętleniem dwóch asystentów, a przycisk **STOP** wstrzymuje wszystkie
  budzenia naraz.
- **Okno** (menu Start, „AI Bridge”): rozmowy i zadania, zatwierdzanie lub odrzucanie
  zadań, pary, dziennik każdego budzenia. Po polsku i angielsku.
- **Potwierdzanie poleceń (wczesne).** Polecenie wpisane w czacie (np. `aibridge paruj ...`)
  wykonuje się samo tylko wtedy, gdy jest całą wiadomością. Jeśli aplikacja dołączyła do niej
  inny tekst (np. notatki innych czatów), AI Bridge nie wykona go po cichu: polecenie czeka
  w oknie, w karcie „Polecenia czekające na Twoje potwierdzenie”, aż naciśniesz „Wykonaj”
  albo „Odrzuć”.
- **Pomoc na żądanie.** Wbudowana pomoc w oknie i w czacie (`halo aibridge`,
  `aibridge pomoc <pytanie>`). Osobna funkcja o tej samej nazwie, domyślnie wyłączona,
  pozwala utkniętemu asystentowi zadać jedno pytanie drugiemu modelowi. Doradcą może być
  Claude, Codex, Antigravity (przez program `agy`, z własnym przełącznikiem, domyślnie
  wyłączonym) albo LM Studio. Każde pytanie zużywa **limity Twojego własnego planu** lub
  użycia tego modelu. Antigravity jako doradca był używany przez autora w prawdziwej pracy.
- **Narada.** Czat prowadzący zadaje to samo pytanie od dwóch do czterech doradców (Claude,
  Codex, Antigravity, LM Studio): w rundzie 1 każdy odpowiada sam, w rundzie 2 każdy widzi
  odpowiedzi pozostałych, anonimowo. Wnioski pisze asystent prowadzący; odpowiedzi
  doradców to rady, nie polecenia. Narada wlicza się do limitów pomocy na żądanie (liczba
  doradców razy liczba rund), a jej wyniki są na liście w widoku „Pomoc na żądanie”.
  Narada dwóch doradców była używana w prawdziwej pracy; **wczesne:** narada z więcej niż
  dwoma doradcami i narada z LM Studio.
- **Formularz narady w oknie (wczesny).** W widoku „Pomoc na żądanie” formularz uruchamia
  naradę prowadzoną przez Ciebie: temat, pytanie, opcjonalny kontekst, wybór doradców i rund
  oraz wiersz pokazujący, ile pytań zużyje. Jeszcze niepotwierdzony w prawdziwym użyciu.
- **Doradca „auto” (wczesny).** Gdy pierwszego wyboru w pomocy na żądanie nie można użyć,
  „auto” przechodzi do następnego użytecznego płatnego doradcy (Claude, Codex, Antigravity;
  Antigravity tylko wtedy, gdy go włączysz). Przejście do Antigravity nie zostało jeszcze potwierdzone
  w prawdziwym użyciu.
- **Modele lokalne przez LM Studio** (wymaga LM Studio): lokalny doradca, kilka serwerów
  LM Studio na kilku komputerach i asystenci lokalni, którzy sami odpowiadają na
  wiadomości. **Wczesne:** małe modele lokalne bywają wolne i zawodne, a asystenci lokalni
  z narzędziami i kilka serwerów LM Studio były sprawdzone tylko testami automatycznymi.
  Zob. [docs/lmstudio-pl.html](docs/lmstudio-pl.html).
- **Zespoły i narada zespołu.** Od dwóch do sześciu czatów łączy się w zespół, wpisując to
  samo hasło (`aibridge zespół mojzespol`). Czat zespołu może poprowadzić naradę pozostałych
  czatów zespołu: są budzone, w rundzie 1 odpowiadają samodzielnie, a w rundzie 2 widzą
  anonimowo odpowiedzi pozostałych. Narada czatów Codex i Antigravity, które odpowiedziały
  same, była używana przez autora w prawdziwej pracy; **wczesne:** większe zespoły i inne
  zestawy asystentów. Czat aplikacji Antigravity odpowiada tylko wtedy, gdy nasłuchuje;
  przed rundą 2 narada czeka do 90 sekund, aż znów zacznie nasłuchiwać.
- **Tablica zespołu, prowadzący i zlecenia.** Czaty zespołu dzielą się odkryciami i odpowiadają
  sobie na wspólnej tablicy; budzone są tylko czaty wskazane. Możesz wybrać czat prowadzący, który
  zleca pracę pozostałym i dostaje wyniki. Używane na komputerach autora z czatami Claude i Codex;
  **wczesne:** większe zespoły i zlecanie bez Twojej zgody.
- **Czaty w chmurze i dwa komputery w jednym zespole (wczesne).** Czat Claude Code w chmurze
  (claude.ai/code) dołącza przez swoje **prywatne** repozytorium GitHub, a czat na połączonym
  komputerze przez wpisanie tego samego słowa. Zespół z czatami na dwóch komputerach i jednym
  czatem w chmurze autor wypróbował jednego dnia; zleceń dla takich czatów jeszcze nie potwierdzono.
- **Wykonawca na API (wczesne, domyślnie wyłączony).** Czat może zlecić Claude większą pracę
  **płatną z Twojego klucza API Anthropic**, z limitami w USD, które ustawiasz. Pracuje na kopii
  folderu. Autor wypróbował go na jednym małym zleceniu. Kwoty są szacunkowe: ustaw limit także
  w konsoli dostawcy.
- **Brama narzędzi z zatwierdzaniem.** Serwer narzędzi (MCP) dodajesz raz i korzystają z
  niego wszyscy asystenci; każde narzędzie jest „wyłączone”, „pytaj” albo „bez pytania”,
  domyślnie wszystko wyłączone. Wbudowane moduły Hyper-V i VirtualBox.
- **Połączone komputery.** Dwie instalacje AI Bridge w tej samej sieci lokalnej łączą się
  sześciocyfrowym kodem i utrzymują szyfrowane połączenie (domyślnie wyłączone; tylko sieć
  prywatna).
- **Źródła wiedzy, zamiana danych wrażliwych, podsumowania, przekazywanie pracy, kopie
  zapasowe.** Baza jest szyfrowana; kopia codziennie; słowa z Twojej listy są zamieniane
  we wszystkim, co przechodzi między czatami.
- **Wtyczka VS Code** (etap 2 jest w użyciu; nowsze części są wczesne): znaczniki przy
  liniach, które asystent właśnie zmienił, i opcjonalne **rezerwacje plików**, żebyś Ty
  i asystenci nie nadpisywali się nawzajem. Claude jest zatrzymywany przed edycją
  zarezerwowanego pliku (potwierdzone w prawdziwym użyciu); Antigravity jest zatrzymywany tak samo
  przy narzędziach zapisu plików (wczesne); Codex i Copilot tylko współpracują dobrowolnie,
  a zmiany Codexa nie są jeszcze pokazywane.
- **Wtyczka VS Code: wysyłanie i narzędzia w czacie (wczesne).** Z edytora możesz wysłać
  wiadomość, odpowiedzieć w rozmowie, zaproponować zadanie i zapytać asystenta o zaznaczony
  fragment. Token wtyczki ma osobne uprawnienie „wysyłanie”, **domyślnie wyłączone**; zadanie
  jest tylko proponowane i zawsze czeka na Twoje zatwierdzenie w oknie. Możesz też dodać
  narzędzia AI Bridge do czatu VS Code (GitHub Copilot, tryb agenta) pod nazwą `vscode`;
  jest to wyłączone, dopóki sam nie dodasz tego w VS Code, a AI Bridge nie budzi tego czatu.
- **Zestaw dla twórców narzędzi** (wczesny): asystent może napisać serwer narzędzi dla
  bramy i go sprawdzić; dodajesz, włączasz i zatwierdzasz go tylko Ty.

## Wymagania

- **Windows 10 lub 11, 64-bitowy.** Instalator jest zbudowany tylko dla 64-bitowego
  Windows. Okno wymaga środowiska Microsoft Edge WebView2 Runtime, którego instalator nie
  instaluje. Jest ono obecne w Windows 11; w Windows 10 może wymagać instalacji od Microsoftu.
- **Zgoda administratora** na instalację (program trafia do `Program Files`).
- **Co najmniej jeden program asystenta**, każdy opcjonalny: Claude Code lub aplikacja
  Claude, aplikacja Codex, GitHub Copilot (aplikacja lub wiersz poleceń `copilot`),
  Google Antigravity z programem wiersza poleceń `agy`, LM Studio. Para wymaga
  dwóch czatów różnych asystentów. Antigravity jako doradca lub w naradzie wymaga, żeby `agy`
  było raz uruchomione i zalogowane. AI Bridge nie dostarcza tych programów, kont ani
  subskrypcji, a ich limity użycia są Twoje.

## Pobranie i instalacja

1. Otwórz **[najnowsze wydanie](../../releases/latest)** i pobierz
   `AIBridge-Setup-<wersja>.exe` oraz `SHA256SUMS.txt`.
2. **Sprawdź sumę kontrolną.** W PowerShellu, w folderze z plikami:
   ```powershell
   Get-FileHash .\AIBridge-Setup-<wersja>.exe -Algorithm SHA256
   ```
   Wynik musi być taki sam jak w `SHA256SUMS.txt` (i w opisie wydania). To wykrywa
   uszkodzone pobranie; nie ochroni Cię, gdyby sama strona wydania została zmieniona przez
   kogoś obcego.
3. Uruchom instalator. Windows poprosi o **zgodę administratora** (UAC): program
   instaluje się w `Program Files\AI Bridge`, gdzie zmieniać go może tylko administrator.
4. Wybierz język, przeczytaj informację i licencję oraz zaakceptuj je, żeby przejść dalej.
5. Jeśli Claude, Codex, GitHub Copilot lub Antigravity jest otwarty, instalator poprosi
   o jego zamknięcie.
6. Instalator rejestruje AI Bridge w znalezionych asystentach (jako serwer narzędzi
   i hooki czatów; w Antigravity w jego folderze ustawień, bez zmiany innych wpisów), dodaje zadanie uruchamiające usługę w tle po zalogowaniu do Windows
   oraz wpis w menu Start.

### Windows SmartScreen i antywirus

Instalator wersji 2.44.2 nie jest podpisany cyfrowo; Windows może pokazać ostrzeżenie SmartScreen.
Zweryfikuj sumę kontrolną SHA-256 opublikowaną przy każdym wydaniu.

Instalator **bez podpisu cyfrowego** może wywołać ostrzeżenie Windows SmartScreen
(„System Windows ochronił ten komputer”, nieznany wydawca), a niektóre programy
antywirusowe mogą ostrzec lub go zablokować. Samo to nie oznacza, że plik jest szkodliwy,
ale też nie oznacza, że jest bezpieczny. Co możesz zrobić:

- Pobieraj tylko ze strony Releases tego repozytorium i najpierw sprawdź sumę kontrolną.
- Jeśli SmartScreen się pojawi, a suma się zgadza, możesz wybrać **Więcej informacji**,
  a potem **Uruchom mimo to**, jeśli zdecydujesz się zaufać temu wydaniu.
- Jeśli antywirus blokuje plik, nie wyłączaj ochrony. Zrezygnuj albo zapytaj producenta
  antywirusa lub dział IT. Możesz zgłosić producentowi fałszywy alarm.
- Jeśli nie masz pewności, nie instaluj. Użyj komputera testowego lub maszyny wirtualnej.

## Pierwsze kroki po instalacji

1. **Uruchom ponownie** Claude, Codex, GitHub Copilot i Antigravity (Antigravity zamknij
   całkowicie, także ikonę przy zegarze). Jeśli Antigravity zapyta, czy zaufać hookom lub
   serwerowi „ai-bridge” albo je włączyć, zezwól.
2. W Codexie otwórz **Ustawienia -> Hooks** i zaufaj dwóm hookom AI Bridge (Codex
   pomija hooki, dopóki ich nie przejrzysz).
3. Otwórz **AI Bridge** z menu Start i zajrzyj do widoku **Asystenci**: lista dla każdego
   programu pokazuje, co jest gotowe, a co jeszcze do zrobienia (ta sama lista w czacie:
   `aibridge sprawdź`).
4. Otwórz dwa czaty w dwóch różnych asystentach i wpisz w obu, jako całą wiadomość:
   `aibridge paruj mojprojekt`. Potem poproś jednego, by napisał do drugiego i go obudził.
5. Wpisz w czacie `halo aibridge`, żeby zobaczyć listę poleceń, albo otwórz **Pomoc**
   w oknie.

Przewodniki w tym repozytorium:

| Przewodnik | Polski | English |
| --- | --- | --- |
| Przewodnik użytkownika (ten sam tekst co Pomoc w oknie) | [guide-pl.md](docs/guide-pl.md) | [guide-en.md](docs/guide-en.md) |
| Modele lokalne w LM Studio | [lmstudio-pl.html](docs/lmstudio-pl.html) | [lmstudio-en.html](docs/lmstudio-en.html) |

Najaktualniejsza jest Pomoc w programie; pliki przewodników zawierają ten sam tekst z chwili wydania i mogą być w tyle
(zob. [docs/README.md](docs/README.md)).

## Aktualizacja i odinstalowanie

- **Aktualizacja:** uruchom nowszy `AIBridge-Setup-<wersja>.exe`. Poprosi o zamknięcie
  asystentów, zatrzyma AI Bridge, podmieni program i uruchomi go ponownie. Potem uruchom
  ponownie asystentów. Baza jest aktualizowana automatycznie przy starcie. **Przed
  aktualizacją zrób kopię zapasową** w oknie (Kopia zapasowa); program domyślnie robi
  jedną kopię dziennie i trzyma ostatnie 14, ale nie robi osobnej kopii tuż przed
  aktualizacją.
- **Odinstalowanie:** Ustawienia Windows -> Aplikacje -> **AI Bridge**. Usuwa program,
  zadanie uruchamiane po zalogowaniu i rejestrację w asystentach. Deinstalator nie usuwa
  Twojego folderu z danymi ani kopii zapasowych.

## Prywatność i dane

- **Gdzie są dane.** Pliki programu: `Program Files\AI Bridge`. Twoje dane (zaszyfrowana
  baza, klucz, kopie, ustawienia, dzienniki): `%USERPROFILE%\.aibridge`, chyba że ustawienie
  `AIBRIDGE_HOME` wskazuje inne miejsce.
- **Brak telemetrii, brak kontaktu z serwerami autora.** Kod programu został przeszukany
  pod kątem połączeń sieciowych: nie ma w nim kodu wysyłającego dane do autora ani na żaden
  jego serwer. Adresy autora w programie (kontakt w licencji i, od 2.44.2, link do strony
  Ko-fi autora w Pomocy i Ustawieniach) są tylko wyświetlane, a nie wywoływane; strona Ko-fi
  otwiera się w przeglądarce, gdy klikniesz link.
- **Sprawdzanie nowej wersji (od 2.37.0, można wyłączyć).** Raz dziennie usługa pyta
  publiczne API GitHub o najnowsze wydanie tego repozytorium
  (`api.github.com/repos/PawelBRT/AI-Bridge-Releases/releases/latest`). Zapytanie niesie tylko
  numer zainstalowanej wersji w nagłówku User-Agent; nic o Tobie, czatach ani danych. Niczego
  nie pobiera ani nie instaluje. Wyłączysz je w Ustawieniach > Nowe wersje.
- **Limity użycia (od 2.39.0, można wyłączyć).** Gdy Codex jest zainstalowany, usługa co
  15 minut uruchamia na chwilę program Codex i pyta go o Twój limit 5-godzinny i tygodniowy.
  Codex pobiera je od swojego dostawcy na Twoim logowaniu; żaden model nie jest pytany i nie jest
  wysyłana treść czatów. Limity Claude pochodzą tylko z jego paska stanu, jeśli go ustawisz.
  Procenty i czas odnowienia zostają w lokalnej bazie; asystenci widzą limit wykorzystany w co
  najmniej 80%. Wyłączysz to w Ustawieniach > Limity użycia.
- **Wykonawca na API (od 2.41, domyślnie wyłączony).** Potrzebne w zleceniu pliki ze skopiowanego
  folderu są wysyłane do Anthropic z Twoim kluczem API. Klucz jest zaszyfrowany dla Twojego konta Windows.
- **Czaty w chmurze (od 2.43, tylko dodane przez Ciebie).** Wpisy i zlecenia dla czatu w chmurze wysyła
  program Claude na Twoim logowaniu, a odpowiedzi AI Bridge czyta programem `git` z osobnej gałęzi
  prywatnego repozytorium GitHub. Wysłanego tekstu nie da się cofnąć.
- **Co korzysta z sieci, tylko gdy to skonfigurujesz:** okno łączy się z lokalną usługą
  pod `127.0.0.1`; łączenie komputerów (domyślnie wyłączone) łączy się z drugim AI Bridge
  w Twojej sieci lokalnej szyfrowanym połączeniem; adresy LM Studio, które podasz
  (domyślnie ten komputer; adres zdalny wymaga tokenu); wtyczka VS Code łączy się
  wyłącznie z `127.0.0.1`; a serwery narzędzi, które sam dodasz, robią to, co robią
  te programy.
- **Asystenci to osobne programy.** Claude, Codex, GitHub Copilot, Antigravity (modele Gemini,
  `agy`) i LM Studio mają własne konta, warunki i zasady postępowania z danymi. Wiadomości
  przechodzące przez AI Bridge do nich trafiają. Budzenie czatu, pytanie do doradcy, pytanie
  w naradzie i odczyt limitów Codexa wykonują **te programy**, które same łączą się ze swoimi dostawcami; sam
  AI Bridge nie dodaje własnego połączenia tego rodzaju i nie kontroluje tego, co
  asystenci wysyłają. Słowa z Twojej listy danych wrażliwych są zamieniane w tym, co
  AI Bridge przekazuje dalej, ale asystent i tak widzi wszystko w swoim czacie i swoich
  plikach.
- Zapisy zmian zostają na Twoim komputerze; w dzienniku zdarzeń Windows zapisywana jest
  pieczęć dziennika zmian AI Bridge.

## Licencja po ludzku

Wiążący, pełny tekst to [LICENSE](LICENSE) (PolyForm Strict License 1.0.0 z informacją
autora, po angielsku). W skrócie:

- **Bezpłatnie do użytku niekomercyjnego**, w niezmienionej postaci: użytek osobisty,
  nauka, hobby, badania, testy oraz użycie przez organizacje charytatywne, szkoły,
  instytucje publiczne i podobne.
- **Bez zmian, bez utworów zależnych, bez rozpowszechniania i bez udzielania dalszych
  licencji** bez pisemnej zgody autora. Prosimy nie wgrywać instalatora w inne miejsca.
- **Użycie komercyjne wymaga wyraźnej, pisemnej zgody autora**, udzielanej indywidualnie.
  Zob. [COMMERCIAL.pl.md](COMMERCIAL.pl.md). Cennik nie istnieje.

To streszczenie nie zastępuje pliku LICENSE.

## Wesprzyj projekt

AI Bridge pozostaje bezpłatny do użytku niekomercyjnego. Jeśli jest dla Ciebie przydatny
i chcesz pomóc, możesz postawić autorowi, osobie prywatnej, kawę:
**[ko-fi.com/pawelbrt](https://ko-fi.com/pawelbrt)**.

Jeśli prześlesz dar, pamiętaj, że wpłata jest dobrowolnym darem i **nie jest zakupem**; nie wystawia się faktury. **Nic w zamian
nie daje**: ani licencji, ani funkcji, ani pomocy, ani pierwszeństwa, ani wpływu na rozwój
programu (ani prawa do użytku komercyjnego).

## Błędy, pytania i bezpieczeństwo

- Błąd lub pytanie: otwórz [zgłoszenie](../../issues/new/choose) i wypełnij formularz.
  Najpierw przeczytaj [SUPPORT.pl.md](SUPPORT.pl.md). Nigdy nie wklejaj tokenów,
  nazw klientów ani logów z prywatnymi danymi.
- Problem z bezpieczeństwem: **nie** otwieraj publicznego zgłoszenia. Zob.
  [SECURITY.md](SECURITY.md).
- Użycie w firmie lub do celów komercyjnych: [COMMERCIAL.pl.md](COMMERCIAL.pl.md).

Pomoc jest udzielana w miarę możliwości, a program jest w wersji alfa.

## Znane ograniczenia tej wersji

- Testowana tylko na komputerach autora; jeszcze nie na czystym komputerze bez
  wcześniejszych wersji.
- Instalator nie jest podpisany cyfrowo.
- Jeszcze niepotwierdzone w prawdziwym użyciu (wczesne): narzędzia w czacie VS Code
  i wysyłanie z edytora, potwierdzanie poleceń, formularz narady w oknie, przejście
  doradcy „auto” do Antigravity, narady z więcej niż dwoma doradcami
  i z LM Studio, większe zespoły, zlecenia dla czatów w chmurze i na drugim komputerze, większe zlecenia wykonawcy na API, instalacja na czystym komputerze,
  oczekiwanie dłuższe niż 25 minut, narzędzia asystentów lokalnych i kilka serwerów LM Studio.
- Czaty aplikacji Antigravity są budzone tylko podczas nasłuchu (`aibridge czekaj`); nasłuch
  kończy się po ponownym uruchomieniu Antigravity. To samo polecenie wpisane ponownie
  jest wykonywane ponownie.
- Zob. też [Doświadczenia z prawdziwego użycia](docs/feedback-from-real-use.pl.md).

## FAQ

**Czy kod źródłowy jest dostępny?** Nie. Publikowany jest tylko instalator. Licencja nie
pozwala zmieniać ani rozpowszechniać programu.

**Czy może go używać moja firma?** Użycie komercyjne wymaga pisemnej zgody autora. Zob.
[COMMERCIAL.pl.md](COMMERCIAL.pl.md). Jeśli nie wiesz, czy Twoje użycie jest komercyjne,
zapytaj, zanim zaczniesz.

**Dlaczego antywirus lub SmartScreen ostrzega?** Zob.
[SmartScreen i antywirus](#windows-smartscreen-i-antywirus). Sprawdź sumę kontrolną;
nie wyłączaj ochrony.

**Czy działa bez Claude lub Codexa?** Potrzebujesz co najmniej jednego obsługiwanego
programu asystenta albo LM Studio. Działa też z GitHub Copilot, z Antigravity
i z modelami lokalnymi w LM Studio; asystent lokalny odpowiada na wiadomości bez Claude
i Codexa. Para wymaga dwóch czatów różnych asystentów.

**Dlaczego mój czat Antigravity nie jest budzony?** Czat w aplikacji Antigravity jest
budzony tylko podczas nasłuchu: wpisz w nim `aibridge czekaj` i sprawdź, czy okno pokazuje
„Nasłuch: aktywny”. Nasłuch kończy się po ponownym uruchomieniu Antigravity, więc wpisz
polecenie jeszcze raz. Czaty uruchomione poleceniem `agy` w terminalu są budzone bez tego.
Każde budzenie `agy` zużywa limit Twojego planu Google AI.

**Dlaczego wpisane polecenie się nie wykonało?** Jeśli aplikacja dołączyła do Twojej
wiadomości inny tekst, polecenie czeka w oknie (karta „Polecenia czekające na Twoje
potwierdzenie”) zamiast wykonać się po cichu. Naciśnij tam „Wykonaj” albo „Odrzuć”.
W czacie Antigravity to samo polecenie wpisane ponownie jest wykonywane ponownie.

**Czy korzystanie z asystentów coś kosztuje?** AI Bridge jest bezpłatny, ale każde budzenie,
pytanie do doradcy i pytanie w naradzie to tura modelu na **Twoim** planie (Claude, Codex,
zapytania Copilota, Twój plan Google AI). Korzystaj z limitów w oknie.

**Gdzie są moje dane?** Na Twoim komputerze, w `%USERPROFILE%\.aibridge`. Zob.
[Prywatność i dane](#prywatność-i-dane).

**Jak to wszystko zatrzymać?** Naciśnij przycisk **STOP budzenia** w lewym dolnym rogu okna
AI Bridge: wstrzymuje wszystkie budzenia, pytania do doradcy i wywołania narzędzi.
W czacie możesz wyłączyć budzenie pary poleceniem `aibridge budzenie wyłącz`. STOP wstrzymuje
budzenia przez AI Bridge; nie cofnie tego, co asystent już zrobił, i nie zatrzyma
asystenta, który pracuje na własną rękę. Żeby usunąć program, odinstaluj go.

**Czy można dać programowi dostęp do moich ważnych plików?** Nie polegaj na tym. Używaj
danych testowych lub kopii zapasowych.
