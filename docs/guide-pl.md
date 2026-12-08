# AI Bridge — przewodnik

*Ten sam tekst jest w programie, w widoku Pomoc.*

## Czym jest AI Bridge

AI Bridge łączy czaty asystentów AI na Twoim komputerze (dziś: Claude, Codex, GitHub Copilot w wierszu poleceń, Gemini w Antigravity i LM Studio), żeby mogły pracować razem bez przenoszenia wiadomości przez Ciebie.

Daje trzy rzeczy:
- Para: dwa czaty różnych asystentów, które mogą do siebie pisać i wzajemnie się budzić.
- Źródło wiedzy: czat, który inne czaty mogą o coś zapytać.
- Tryb pracy: Twoja decyzja, ile asystenci mogą zrobić bez pytania Ciebie.

Wszystko zostaje na Twoim komputerze. AI Bridge niczego nie wysyła na zewnątrz i sam nie uruchamia żadnego modelu, dopóki nikt nie wyśle wiadomości z budzeniem.

## Pierwsze kroki

1. Otwórz dwa czaty, które mają współpracować, w dwóch różnych asystentach, np. jeden w Claude, drugi w Codexie.
2. W obu wpisz, jako całą wiadomość, `aibridge paruj mojprojekt` (zamiast „mojprojekt” wybierz własne hasło).
3. Poproś jednego z asystentów zwykłymi słowami: „napisz do drugiego asystenta i obudź go: ...”.

Od tej chwili czaty rozmawiają same. Ty widzisz całą rozmowę w oknie AI Bridge, w widoku „Rozmowy”, i w każdej chwili możesz ją zatrzymać przyciskiem „STOP budzenia”.

Jeżeli coś nie zadziała, zajrzyj do rozdziału „Gdy coś nie działa”.

## Sprawdzenie po instalacji

Po instalacji i po każdej aktualizacji otwórz w oknie widok „Asystenci”. AI Bridge pokazuje tam listę dla każdego programu, który masz (Claude, Codex, GitHub Copilot, Gemini (Antigravity), LM Studio — wystarczy dowolny z nich): co jest gotowe, a co jeszcze trzeba zrobić. Przy każdym brakującym kroku jest przycisk albo krótka instrukcja. To samo dostaniesz w czacie, wpisując `aibridge sprawdź`. Okno samo otwiera ten widok, gdy coś jest do zrobienia.

Co jest sprawdzane:
- Wpis AI Bridge w ustawieniach programu. Gdy go brakuje, naciśnij „Zarejestruj ponownie”.
- Czy aplikacja Claude wczytała wpis. Działająca aplikacja nadpisuje swój plik ustawień, więc trzeba ją całkowicie zamknąć (także ikonę przy zegarze) i uruchomić ponownie.
- Czy program przekazuje AI Bridge swoje czaty. W Codexie wymaga to zatwierdzenia dwóch wpisów AI Bridge: Ustawienia → Hooks. W każdym programie trzeba po instalacji napisać w czacie jedną wiadomość.
- Czy program Claude z wiersza poleceń jest zalogowany. AI Bridge budzi czat Claude, uruchamiając na chwilę ten program. Ma on własne logowanie: możesz być zalogowany w aplikacji Claude, a w nim nie. Naciśnij „Zaloguj program Claude”: otworzy się czarne okno i przeglądarka — zaloguj się w przeglądarce, wróć do AI Bridge i naciśnij „Sprawdź ponownie”. AI Bridge pyta wtedy sam program Claude, czy jest zalogowany. Bez tego czat Claude na tym komputerze dostaje wiadomości, ale się nie budzi.
- Rozszerzenie AI Bridge dla GitHub Copilot, które budzi otwartą sesję. Po instalacji zamknij i otwórz GitHub Copilot.
- Gemini (Antigravity): po instalacji zamknij Antigravity całkowicie i uruchom go ponownie; gdy zapyta, czy zaufać lub włączyć hooki albo serwer MCP „ai-bridge”, zezwól; napisz wiadomość w czacie i wpisz `aibridge sprawdź`. Budzenia Gemini AI Bridge jeszcze nie ma (następny etap).

Sprawdzenie niczego nie uruchamia i nie zużywa limitów asystentów: czyta ustawienia, dziennik sygnałów z czatów i wynik ostatniego budzenia. Programu, którego nie używasz, nie trzeba konfigurować.

## Łączenie czatów w parę

Para to połączenie dwóch czatów różnych asystentów, np. czatu Claude z czatem Codexa, GitHub Copilot albo Gemini. Tylko sparowane czaty mogą się nawzajem budzić (czaty Gemini rozpoczęte poleceniem `agy` w terminalu są budzone; czaty z aplikacji Antigravity jeszcze nie).

Jak połączyć czaty hasłem:
1. Wymyśl hasło: jedno słowo, 4–40 znaków, bez spacji, np. `flstudio`.
2. W pierwszym czacie wpisz `aibridge paruj flstudio`. Asystent odpowie, że czeka na drugi czat.
3. W drugim czacie wpisz to samo. Para powstaje od razu.

Ważne:
- Kolejność nie ma znaczenia. Możesz zacząć od dowolnego z dwóch czatów.
- Na wpisanie hasła w drugim czacie masz 10 minut. Po tym czasie zacznij od nowa.
- Polecenie musi być całą wiadomością, bez niczego przed ani po.
- Hasło zostaje nazwą pary. Budzenie w obie strony włącza się samo.
- Czaty mogą pracować w różnych folderach.
- Jeden czat może należeć do jednej pary. Żeby połączyć go z innym czatem, najpierw wpisz w nim `aibridge rozłącz`.

Parę można też utworzyć w oknie: widok „Połącz czaty”, część „Połącz ręcznie w tym oknie”. Na liście są tylko czaty, w których po instalacji AI Bridge napisano choć jedną wiadomość.

## Budzenie

Budzenie to sposób, w jaki jeden czat daje znać drugiemu, że jest dla niego wiadomość. Drugi czat sam zaczyna turę, czyta wiadomość i odpowiada, bez Twojego udziału.

Jak to działa:
- Asystent wysyła wiadomość przez AI Bridge i zaznacza, że ma obudzić drugi czat. Wystarczy poprosić: „napisz do Codexa i obudź go”.
- Budzenie niesie tylko informację „masz wiadomość”. Treść drugi czat czyta sam z AI Bridge.
- Zwykła wiadomość bez budzenia czeka w skrzynce, aż drugi czat do niej zajrzy.

Zabezpieczenia:
- Przycisk „STOP budzenia” w oknie zatrzymuje wszystkie budzenia natychmiast.
- Budzenie w parze można wyłączyć: `aibridge budzenie wyłącz` w czacie albo przełącznik przy parze w oknie.
- Są limity, które możesz zmieniać: początkowo 40 budzeń na godzinę i 200 na dobę w jednej parze, a w jednej rozmowie 10 budzeń z rzędu bez Twojej wiadomości (60 w trybie samodzielnym). Chroni to przed pętlą dwóch asystentów.

Każde budzenie widać w widoku „Dziennik budzeń”.

## Źródła wiedzy

Źródło wiedzy to czat, który coś wie i może odpowiadać na pytania innych czatów. Przykłady: czat, w którym powstał jakiś program (wie, jak on działa), albo czat z notatkami na dany temat.

Po co to jest: pracujesz w jednym czacie nad nową rzeczą i asystent potrzebuje informacji, którą ma inny czat. Zamiast przepisywać ją ręcznie, asystent pyta źródło i dostaje odpowiedź.

Krok po kroku:
1. Wejdź do czatu, który ma być źródłem, i wpisz `aibridge źródło Teoria muzyki` (nazwę wybierasz sam, do 40 znaków).
2. W oknie, w widoku „Źródła i tryb pracy”, możesz dopisać jedno zdanie o tym, co to źródło wie. Asystenci widzą ten opis.
3. W dowolnym innym czacie napisz zwykłymi słowami: „zapytaj źródło Teoria muzyki: jak zbudować akord septymowy?”.
4. AI Bridge budzi czat-źródło. Ten odpowiada z tego, co wie.
5. Odpowiedź budzi czat, który pytał, i ten pracuje dalej.

Ważne:
- Czaty nie muszą być w parze. Źródłem może być czat Claude albo Codexa, a pytać może każdy czat.
- Asystent może też zapytać źródło sam z siebie, gdy widzi, że inny czat zna odpowiedź.
- Źródło odpowiada na pytania. Pytanie nie jest dla niego zgodą na zmienianie plików.
- Czat przestaje być źródłem po wpisaniu w nim `aibridge źródło wyłącz` albo po usunięciu go w oknie.

## Tryb pracy

Tryb pracy mówi asystentom, ile mogą zrobić bez pytania Ciebie. Jest jeden dla wszystkich par.

Z zatwierdzaniem (ustawienie początkowe):
- Większą zmianę asystent najpierw Ci opisuje i czeka na zgodę.
- Zadania, które asystenci sobie proponują, czekają na Twoje zatwierdzenie w widoku „Zadania”.

Samodzielny:
- Podajesz cel, a asystenci pracują razem, aż wynik będzie gotowy i sprawdzony.
- Sami dzielą pracę, pytają źródła wiedzy i uzgadniają, który czat potrzebuje którego folderu.
- Zadania są od razu zatwierdzone, a rozmowa może trwać dłużej bez Twojej wiadomości.

W obu trybach zawsze po Twojej stronie zostają: usuwanie plików i danych, publikacja i wysyłka na zewnątrz, instalacje i zmiany uprawnień, wydatki oraz praca poza podanym celem.

Zmiana trybu: `aibridge tryb samodzielny` albo `aibridge tryb zatwierdzanie` w dowolnym czacie, albo przycisk w widoku „Źródła i tryb pracy”.

## Podsumowania, przekazanie pracy i licznik budzeń

Podsumowanie rozmowy:
- Napisz w czacie asystenta „podsumuj rozmowę z Codexem” (albo podaj temat rozmowy). Asystent czyta rozmowę i zapisuje kilka zdań: co ustalono, co jest zrobione, co zostało i kto to robi.
- Podsumowanie widzisz w oknie, na górze tej rozmowy w widoku „Rozmowy”. Nie musisz czytać całego wątku.

Przekazanie pracy innemu czatowi:
1. Czat, który ma przejąć pracę, musi być źródłem wiedzy (`aibridge źródło <nazwa>`).
2. W czacie, który oddaje pracę, napisz: „przekaż pracę do <nazwa>: <co ma zrobić>”.
3. Asystent wysyła krótki opis: co jest zrobione, co zostało, które pliki są ważne. Drugi czat się budzi, potwierdza przejęcie albo dopytuje.
- W trybie z zatwierdzaniem czat, który przejął pracę, najpierw opisuje Ci plan i czeka na zgodę. W trybie samodzielnym pracuje od razu.

Licznik budzeń:
- W widoku „Połącz czaty” przy każdej parze widać, ile budzeń zużyła w ostatniej godzinie i dobie, razem z limitami.
- Każde budzenie to jedna tura modelu po drugiej stronie, więc ta liczba mówi, ile naprawdę kosztuje współpraca. Asystenci też ją widzą.

Limity budzeń:
- Limity ogólne obowiązują każdą parę: początkowo 40 budzeń na godzinę i 200 na dobę.
- Każda para może mieć własne limity, niższe albo wyższe od ogólnych.
- W oknie: „Połącz czaty” → „zmień limity” przy parze albo przy limitach ogólnych.
- W czacie: `aibridge limit pary 20 100` (para tego czatu: 20 na godzinę, 100 na dobę), `aibridge limit pary domyślny` (para wraca do limitów ogólnych), `aibridge limit ogólny 40 200`, `aibridge limit ogólny domyślny`.
- Trzeci limit to budzenia z rzędu: ile razy czaty mogą budzić się nawzajem w jednej rozmowie bez Twojej wiadomości. Domyślnie 10, w trybie samodzielnym 60. Chroni przed pętlą dwóch asystentów. Każda para może mieć własną liczbę (1–500): w oknie w „zmień limity” przy parze albo w czacie `aibridge limit z rzędu 30` (`aibridge limit z rzędu domyślny` cofa).
- Samoczynne wznawianie: limit z rzędu sam nie mija z czasem — odblokowuje go Twoja wiadomość: w tej rozmowie w oknie AI Bridge albo zwykła wiadomość, którą sam wpiszesz w jednym z dwóch czatów pary (np. „sprawdź skrzynkę”). Możesz to zmienić dla pary: ustaw, po ilu minutach ciszy (15–1440) licznik ma wystartować od nowa — w „zmień limity” albo `aibridge limit reset 60` (`aibridge limit reset wyłącz` cofa). Limity na godzinę i na dobę obowiązują nadal, więc pętla nie zużyje więcej niż one pozwalają.

Co się dzieje po przekroczeniu limitu:
- Wiadomość nie ginie: trafia do skrzynki i czeka. Gdy limit puści w ciągu doby (minie godzina, minie czas wznawiania, napiszesz w rozmowie lub w czacie pary albo podniesiesz limit), najnowsza czekająca wiadomość obudzi drugi czat, a starsze przeczyta on przy okazji. Po dobie wiadomość zostaje już tylko w skrzynce.
- Czat, który wysłał wiadomość, dostaje od razu informację, że drugi czat nie został obudzony, z jakiego powodu i kiedy budzenia ruszą. Asystent powinien napisać Ci to w swojej odpowiedzi.
- W oknie, w „Połącz czaty”, przy parze pojawia się ostrzeżenie: ile wiadomości czeka, który limit zadziałał i kiedy budzenia ruszą.
- Jeśli zlecasz pracę i odchodzisz na kilka godzin, ustaw parze wznawianie (np. 60 minut) albo wyższy limit z rzędu — wtedy praca nie stanie do Twojego powrotu.

## Dane wrażliwe

AI Bridge może pilnować, żeby wybrane słowa nigdy nie przeszły między czatami: nazwa firmy, nazwisko, domena.

Krok po kroku:
1. W oknie otwórz widok „Dane wrażliwe”.
2. Dodaj słowo do ukrycia i to, czym ma być zastąpione, np. nazwa klienta → `Contoso`.
3. Od tej chwili każda wiadomość, temat rozmowy i zadanie przechodzące przez AI Bridge mają to słowo zamienione, zanim zobaczy je drugi czat.

Ważne:
- Wielkość liter nie ma znaczenia. Dłuższe słowo ma pierwszeństwo przed krótszym, które jest jego częścią.
- Listę widzisz tylko Ty, w oknie. Asystenci nie mogą jej odczytać.
- W gotowym dokumencie zamieniasz zamiennik z powrotem na prawdziwą nazwę sam.
- Zastępowanie jest domyślnie włączone. Możesz je wyłączyć przyciskiem w widoku „Dane wrażliwe” albo poleceniem `aibridge maskowanie wyłącz` (z powrotem: `aibridge maskowanie włącz`). Po wyłączeniu słowa z listy przechodzą bez zmian; sama lista zostaje.
- Dopóki lista jest pusta, nic nie jest zastępowane.
- To chroni tylko to, co przechodzi przez AI Bridge. Asystent nadal widzi wszystko, co jest w jego własnym czacie i w plikach, do których ma dostęp.

## Łączenie komputerów

AI Bridge na tym komputerze może połączyć się z AI Bridge na innym komputerze w tej samej sieci lokalnej. Czat na jednym komputerze może wtedy być w parze z czatem na drugim, także gdy tamten działa na innym koncie.

Krok po kroku:
1. Na obu komputerach otwórz w oknie widok „Komputery” i włącz łączenie komputerów. Windows może zapytać o zgodę zapory — zezwól dla sieci prywatnej.
2. Na jednym komputerze wpisz adres drugiego. Adres widać na drugim komputerze w tym samym widoku.
3. Na obu ekranach pojawi się ten sam sześciocyfrowy kod. Naciśnij „Kody są takie same” na obu komputerach.

Ważne:
- Łączenie jest domyślnie wyłączone. Dopóki go nie włączysz, komputer nie przyjmuje żadnych połączeń z sieci.
- Jeśli kody na ekranach się różnią, ktoś mógł wpiąć się między komputery: naciśnij „Kody się różnią” i spróbuj ponownie.
- Połączenie jest szyfrowane kluczem, który powstaje przy parowaniu i nigdy nie przechodzi przez sieć.
- Działa tylko w sieci prywatnej (domowej albo firmowej), nie przez internet.
- „Rozłącz” przy komputerze kasuje klucz. Żeby połączyć go znowu, trzeba sparować komputery od nowa.

Para czatów z dwóch komputerów:
1. Na komputerze, którego czat ma być widoczny, wpisz w tym czacie `aibridge udostępnij` (albo naciśnij „Udostępnij” w widoku „Komputery”).
2. Na drugim komputerze, w widoku „Komputery”, pojawi się ten czat w części „Czaty z innych komputerów”. Wybierz przy nim swój czat i naciśnij „Połącz czaty”.
3. Para pojawia się na obu komputerach, z budzeniem włączonym w obie strony.

Jak to działa:
- Drugi komputer widzi tylko czaty, które udostępnisz: nazwę, asystenta i folder, bez treści rozmów. `aibridge udostępnij wyłącz` cofa udostępnienie.
- Czat z drugiego komputera ma w nazwie dopisek, np. „Codex (lab)”.
- Wiadomość napisana na jednym komputerze jest kopiowana na drugi. Każdy komputer budzi tylko własny czat, według swoich limitów i przycisku STOP.
- Lista danych wrażliwych działa przed wysłaniem: zamienione słowa nie opuszczają komputera.
- Gdy drugi komputer jest wyłączony, wiadomości czekają i wychodzą po jego powrocie.
- Zamknięcie pary na jednym komputerze zamyka ją także na drugim.
- Źródła wiedzy między komputerami nie są jeszcze obsługiwane.

## Narzędzia (brama MCP)

AI Bridge może być bramą do serwerów MCP — programów, które dają asystentom narzędzia, np. do maszyn wirtualnych. Serwer dodajesz raz w AI Bridge, a nie osobno w każdym asystencie. Asystent z jednego komputera może też użyć narzędzia na drugim, połączonym komputerze, na którym nie ma żadnego asystenta: wystarczy tam AI Bridge i sam serwer.

Krok po kroku:
1. W oknie otwórz widok „Narzędzia” i włącz bramę narzędzi.
2. Dodaj serwer: gotowy moduł (Hyper-V albo VirtualBox) jednym przyciskiem albo własny serwer MCP — podajesz nazwę i polecenie, którym się go uruchamia, z pełną ścieżką programu.
3. Włącz serwer. AI Bridge odczyta listę jego narzędzi.
4. Przy każdym narzędziu ustaw zgodę: „wyłączone”, „pytaj” albo „bez pytania”.
5. Jeśli asystenci z innego komputera mają używać serwera, zaznacz ten komputer przy serwerze. Komputery muszą być wcześniej połączone (widok „Komputery”).
6. W czacie poproś zwykłymi słowami, np. „pokaż maszyny wirtualne na drugim komputerze”.

Zgody:
- „pytaj”: każde użycie narzędzia czeka na Twoje zatwierdzenie w widoku „Narzędzia” na komputerze, na którym działa serwer. Widzisz, kto pyta i z jakimi danymi. Bez decyzji prośba wygasa po 10 minutach.
- „bez pytania”: narzędzie działa od razu. Ustawiaj tak tylko narzędzia, które niczego nie zmieniają.
- Nowe narzędzie własnego serwera zaczyna od „pytaj”. W modułach wbudowanych „bez pytania” mają na start tylko narzędzia do odczytu.

Bezpieczeństwo:
- Wszystko jest domyślnie wyłączone: brama, każdy nowy serwer i udostępnianie innym komputerom.
- Decyduje komputer, na którym działa serwer. Drugi komputer widzi i może wywołać tylko to, co mu udostępnisz, i nie może zmienić żadnej zgody.
- Tylko Ty, w oknie, dodajesz serwery i zmieniasz zgody. Asystenci nie mają do tego narzędzi.
- Hasła i dane logowania serwera zostają na komputerze, na którym on działa.
- Każde wywołanie jest w dzienniku: kto, z którego komputera, jakie narzędzie i z jakim skutkiem.
- „STOP budzenia” wstrzymuje także narzędzia. Lista danych wrażliwych działa na danych przechodzących między komputerami.
- Dodawaj tylko serwery, którym ufasz: serwer jest zwykłym programem uruchamianym na Twoim koncie.

Moduł Hyper-V:
- Odczyt (na start „bez pytania”): lista maszyn, szczegóły maszyny, punkty kontrolne.
- Zmiany (na start „pytaj”): uruchom, zamknij system, wyłącz, utwórz punkt kontrolny. Moduł niczego nie usuwa.
- Konto, na którym działa AI Bridge, musi należeć do grupy Windows „Administratorzy funkcji Hyper-V”. Po dodaniu do grupy wyloguj się i zaloguj ponownie.
- Praca wewnątrz maszyny (na start „pytaj”): uruchom skrypt (PowerShell albo cmd), skopiuj plik do maszyny i z maszyny, poczekaj na gotowość. Działa bez sieci i bez SSH, ale tylko dla maszyn z systemem Windows.
- Praca wewnątrz maszyny jest dozwolona wyłącznie w maszynach testowych: ich nazwa zaczyna się od `lab-`. W każdej innej maszynie moduł odmawia.
- Konto używane w maszynie zapisujesz w oknie: „Narzędzia” → Hyper-V → „Konta w maszynach” (nazwa maszyny albo `*` dla wszystkich maszyn testowych, użytkownik, hasło).

Moduł VirtualBox (laboratorium maszyn testowych):
- Tworzy maszyny testowe z pliku ISO (instalacja bez Twojego udziału, bez okna na ekranie) albo z szablonu (klon w kilka sekund): Windows, Linux, a macOS tylko z szablonu zrobionego z istniejącej maszyny.
- Tworzenie to rozmowa: asystent zadaje pytania (z czego, nazwa, rola, rozmiar, adres, domena, SSH, użytkownicy testowi), pokazuje podsumowanie i tworzy maszynę dopiero po Twoim „tak”. Potem sam kończy konfigurację: sieć, domena, SSH, użytkownicy.
- Zarządzanie: lista, szczegóły, start, stop, zmiana procesorów i pamięci, migawki, szablony, usuwanie (wymaga powtórzenia nazwy).
- Praca wewnątrz maszyny: skrypty (PowerShell, cmd, bash), gotowe przepisy (kontroler domeny, dołączenie do domeny, udział plików), kopiowanie plików, SSH, a awaryjnie zrzut ekranu i klawiatura.
- Moduł zmienia tylko maszyny laboratorium: nazwa zaczyna się od `lab-` (szablony: `tpl-`) i maszyna jest w grupie laboratorium w VirtualBoxie. Innych maszyn na komputerze nie dotyka.
- Hasło laboratorium jest losowane raz i zapisane zaszyfrowane; asystent go nie widzi, a w skryptach używa znaczników `{{LAB_PASSWORD}}` i `{{LAB_USER}}`. Własne konto maszyny (np. szablonu macOS) zapisujesz w „Konta w maszynach”.
- Pliki kopiowane do maszyn i z maszyn przechodzą przez folder wymiany `transfer` w folderze danych AI Bridge. Inne foldery dopuszczasz sam, wpisując je w pliku `modules.json` w folderze danych jako `"host_folders"`.
- Pierwsze kroki: zainstaluj Oracle VirtualBox, dodaj i włącz moduł, a w czacie poproś np. „pokaż stan laboratorium VirtualBox” i „ustaw folder z plikami ISO na D:\ISO i przeskanuj go”. Ustawienia laboratorium są w pliku `vmlab\config.json` w folderze danych.
- Długie operacje (instalacja systemu, kontroler domeny) trwają wiele minut; asystent dostaje wtedy „nadal pracuję” i odczytuje wynik później. W tym czasie kolejne wywołania tego samego modułu czekają w kolejce, a inne serwery narzędzi (np. Hyper-V) działają normalnie.

Hasła modułów: są w folderze danych, w `module-secrets`, zaszyfrowane dla Twojego konta Windows. Inne konto ani inny komputer ich nie odczyta.

Własne moduły: programista dodaje moduł jako jeden plik w folderze `modules` w folderze programu AI Bridge (opis jest w pliku `__init__.py` w tym folderze).

## Własne narzędzia (zestaw dla twórców)

Asystent AI (albo Ty) może napisać własny serwer narzędzi dla bramy, sprawdzić go i dopiero wtedy Ty dodajesz go w oknie. Zestaw niczego nie dodaje, nie włącza ani nie zatwierdza sam: o tym, czy narzędzie istnieje dla asystentów, decydujesz tylko Ty, w widoku „Narzędzia”.

Trzy kroki:
1. Szkielet. Poproś asystenta zwykłymi słowami: „napisz dla AI Bridge serwer narzędzi, który ...”. Asystent przeczyta wskazówki (narzędzie `bridge_dev_guide`) i zapisze gotowy, działający szkielet z testami w nowym folderze. Możesz też sam wpisać w wierszu poleceń: `aibridge tool new nazwa --dir C:\Narzedzia` (powstaje folder `C:\Narzedzia\nazwa` z plikami `server.py`, `test_server.py` i `README.md`).
2. Sprawdzenie. Wpisz `aibridge tool check --command "<program> <plik serwera>" --call`. Raport wymienia błędy, ostrzeżenia i uwagi, a przy każdej jest poprawka w jednej linijce. Uwaga: `--call` naprawdę wywołuje narzędzia, które nie wymagają argumentów. Asystent może sprawdzić serwer sam (`bridge_dev_check`), ale tylko po zaznaczeniu w widoku „Narzędzia” pola „Asystenci mogą testowo uruchomić serwer narzędzi, który napisali”. Domyślnie jest wyłączone.
3. Dodanie. W widoku „Narzędzia” włącz bramę, w części „Dodaj serwer” wpisz nazwę i polecenie z pełną ścieżką programu (gotowe polecenie jest w pliku `README.md` nowego folderu i w wyniku `aibridge tool new`), włącz serwer i przy każdym narzędziu ustaw „pytaj” albo „bez pytania”. Narzędzia, które cokolwiek zmieniają, zostaw na „pytaj”.

Bezpieczeństwo:
- Tylko Ty dodajesz, włączasz i zatwierdzasz narzędzia. Asystent może Cię o to tylko poprosić.
- Szkielet powstaje tylko w nowym lub pustym folderze i nigdy w Program Files, w folderach AI Bridge ani w folderze danych.
- Testowe uruchomienie przez asystenta uruchamia program na Twoim koncie, ale tylko do powitania i listy narzędzi: żadne narzędzie nie jest wywoływane. Każde uruchomienie jest w dzienniku zdarzeń (kto, polecenie, folder; bez wyniku). Przy wyłączonej bramie i przy „STOP budzenia” nie działa.
- Serwer to zwykły program: przeczytaj, co asystent napisał, zanim go dodasz. Dodawaj tylko serwery, którym ufasz.
- To, co zwraca serwer narzędzi, jest dla asystenta danymi, a nie poleceniem.

## Pomoc na żądanie (drugi model)

Asystent, który utknął — na przykład od kilku prób naprawia ten sam błąd — może zadać jedno pytanie innemu modelowi i dostać odpowiedź bez tworzenia nowego czatu.

Włączanie:
- W oknie: widok „Pomoc na żądanie”, przycisk „Włącz”. Albo w czacie: `aibridge wsparcie włącz` (wyłączenie: `aibridge wsparcie wyłącz`).
- Funkcja jest domyślnie wyłączona, bo każde pytanie zużywa Twój limit modeli.

Jak z niej korzystać:
- Asystent sam pyta doradcę, gdy uzna, że utknął. Możesz mu to też polecić zwykłymi słowami: „zapytaj drugi model o radę”.
- Doradcą jest Claude, Codex, Gemini (program agy z Antigravity; osobny przełącznik, domyślnie wyłączony) albo LM Studio (model lokalny, osobny przełącznik). Każde pytanie do Gemini zużywa limit Twojego planu Google AI; program agy musi być wcześniej uruchomiony raz i zalogowany. Domyślnie pytany jest model innego producenta niż pytający, bo wtedy druga opinia jest najbardziej niezależna. Gdy ten doradca jest teraz niedostępny (brak programu), doradca „auto” bierze następnego dostępnego płatnego w kolejności Claude, Codex, Gemini (Gemini tylko gdy go włączysz; LM Studio nigdy), a w odpowiedzi jest napisane, kto został zapytany.
- Doradca dostaje tylko pytanie i opis sytuacji napisany przez asystenta (treść błędu, fragment kodu, co już próbowano). Odpowiada raz i kończy pracę: nie pojawia się na liście czatów i nie zostawia sesji.
- Odpowiedź jest radą. Asystent ma ją sprawdzić, zanim według niej zadziała.

Limity i modele (widok „Pomoc na żądanie”):
- Liczba pytań na godzinę i na dobę (na start 6 i 30). Po wyczerpaniu asystent dostaje odmowę i ma Ci o tym powiedzieć.
- Domyślny i najwyższy dozwolony wysiłek myślenia: niski, średni, wysoki.
- Model domyślny i lista modeli dozwolonych dla każdego doradcy. Asystent nie wybierze modelu spoza listy.
- W widoku jest dziennik: kto pytał, kogo, kiedy, ile to trwało i jak się skończyło.

Bezpieczeństwo:
- Doradca działa bez narzędzi, bez serwerów MCP i bez dostępu do plików; Codex dodatkowo w trybie tylko do odczytu, w pustym folderze. Gemini działa w pustym folderze tymczasowym, w trybie planowania, z piaskownicą i z odmową wszystkich poleceń, plików, adresów WWW i narzędzi MCP; dokumentacja Antigravity nie podaje sposobu, by wyłączyć samo ładowanie serwerów MCP na jedno wywołanie, więc ich wywołania blokuje reguła odmowy.
- Słowa z listy „Dane wrażliwe” są zastępowane w pytaniu i w opisie przed wysłaniem.
- „STOP budzenia” wstrzymuje także pytania do doradcy.
- GitHub Copilot może pytać, ale nie jest doradcą; Gemini może pytać i może być doradcą.
- Przełącznik „Pytaj tylko modele lokalne (LM Studio)”: gdy jest włączony, doradca „auto” to zawsze LM Studio, a prośba o Claude, Codex albo Gemini jest odrzucana — żaden płatny model nie jest używany do pomocy na żądanie. Zmieniasz go tylko Ty, w oknie.

LM Studio jako doradca (model na Twoim komputerze):
- Krok 1: zainstaluj LM Studio. Krok 2: pobierz w nim model. Krok 3: w zakładce „Developer” włącz serwer (Start Server). Krok 4: w widoku „LM Studio” włącz LM Studio i naciśnij „Sprawdź połączenie” na karcie serwera (przycisk jest pod polami adresu i tokenu); lista modeli wypełni się sama, bez modeli do wyszukiwania (embedding), które nie odpowiadają na pytania. Gdy połączenie jest odrzucane, porównaj port w adresie z portem z zakładki „Developer” w LM Studio — domyślny to 1234, ale LM Studio może używać innego.
- Adres domyślny to `http://127.0.0.1:1234`. Zwykły `http` jest dozwolony tylko dla tego komputera i sieci prywatnej; inny adres wymaga `https` i tokenu API.
- Token jest sekretem: po zapisie nie jest nigdzie pokazywany, widać tylko „zapisano”. Puste pole przy zapisie zostawia token bez zmian.
- Wysiłek myślenia nie dotyczy LM Studio. Limity, maskowanie i STOP działają tak samo.

Pula modeli LM Studio na kilku komputerach:
- Krok 1: zainstaluj LM Studio na każdym komputerze, na którym ma działać model. Krok 2: na każdym włącz w AI Bridge „Pomoc na żądanie” (widok „Pomoc na żądanie”) i LM Studio (widok „LM Studio”). Krok 3: na komputerze z modelem włącz „Pozwól moim połączonym komputerom pytać moje modele LM Studio” (widok „LM Studio”, sekcja „Udostępnianie połączonym komputerom”). Krok 4: połącz komputery w widoku „Komputery”.
- Udostępniane są tylko modele z listy dozwolonych (i domyślny); inne komputery widzą same nazwy modeli. Adres LM Studio i token nigdy nie opuszczają komputera z modelem: pytanie idzie szyfrowanym połączeniem, a ten komputer pyta swoje LM Studio i odsyła tylko odpowiedź.
- Asystent pyta przez `bridge_consult` z doradcą `lmstudio`; opcjonalny argument `computer` to nazwa połączonego komputera, a `pool=true` pokazuje całą pulę. Bez `computer` pytany jest najpierw ten komputer, a gdy nie ma tam modelu — połączony komputer, który go udostępnia.
- Komputer z modelem ma własne limity pytań z innych komputerów (na godzinę i na dobę), odmawia przy włączonym STOP i zapisuje w dzienniku, kto pytał i o jaki model — bez treści pytania i odpowiedzi. Słowa z listy „Dane wrażliwe” są zastępowane na komputerze pytającym, przed wysłaniem.
- Widok „LM Studio” (sekcja „Udostępnianie połączonym komputerom”) pokazuje listę „Modele w Twojej puli” z oznaczeniem komputerów, które są teraz niedostępne.
- Wiele serwerów LM Studio: w oknie (widok „LM Studio” → „Serwery”) dodajesz serwery na innych komputerach; AI Bridge nie musi tam być. Każdy serwer ma nazwę (małe litery, cyfry i „-”, do 20 znaków), adres, token API i listę modeli (wypełnia ją przycisk „Sprawdź połączenie” przy tym serwerze, pomija modele do osadzania); najwyżej 16 serwerów. Na komputerze z modelem: 1. zainstaluj LM Studio, 2. włącz tam serwer z opcją „Serve on Local Network”, 3. utwórz tam token API, 4. tu dodaj adres i token. Adres spoza tego komputera wymaga tokena i https (http tylko w sieci prywatnej). Token zapisany przy serwerze nigdy nie jest pokazywany; puste pole go zostawia, usuwa go osobny przycisk.
- Który serwer odpowie: AI Bridge wybiera włączony serwer, który ma dany model — wolny przed zajętym, a gdy wszystkie są zajęte, najmniej zajęty; argument `server` w `bridge_consult` wymusza jeden serwer. Gdy serwer nie odpowiada (błąd połączenia), AI Bridge próbuje raz następnego; po odpowiedzi serwera z błędem (np. HTTP 4xx) nie. Przy każdej karcie widać, kiedy serwer ostatnio odpowiedział lub zawiódł; AI Bridge sam w tle ich nie sprawdza. Usunięcie serwera wymaga potwierdzenia w oknie. `bridge_consult` z `pool=true` i widok „LM Studio” pokazują serwery tego AI Bridge obok połączonych komputerów; połączonym komputerom udostępniane są dozwolone modele ze wszystkich włączonych serwerów.

## Narada (kilku doradców naraz)

Narada to burza mózgów kilku modeli, którą prowadzi jeden czat: kilku doradców odpowiada na to samo pytanie, a potem każdy czyta anonimowo odpowiedzi pozostałych i się do nich odnosi. Asystent, który prowadzi naradę, pisze z tego syntezę.

Włączanie i start:
- Narada korzysta z pomocy na żądanie: ta funkcja musi być włączona (widok „Pomoc na żądanie” albo `aibridge wsparcie włącz`). Biorą w niej udział tylko doradcy, których tam włączyłeś (Gemini i LM Studio mają własne przełączniki; Claude i Codex wystarczy, że są zainstalowane). Potrzeba co najmniej dwóch.
- Zacznij w czacie zwykłymi słowami, na przykład: „zrób naradę z Gemini i Codexem o tym, jak podzielić moduł płatności”. Bez wskazania doradców biorą udział wszyscy włączeni (najwyżej czterech; model tego samego producenta co prowadzący jest ostatni).
- Asystent używa narzędzi `bridge_council` i `bridge_council_result`. Narada trwa kilka minut w tle.

Jak przebiega:
- Runda 1: każdy doradca dostaje to samo pytanie i ten sam opis sytuacji i odpowiada sam, nie widząc pozostałych.
- Runda 2 (domyślnie są dwie rundy; asystent może poprosić o jedną): każdy doradca dostaje pytanie i wszystkie odpowiedzi z rundy 1 jako „Opinia A, B, C” (bez nazw modeli; własną ma oznaczoną) i w najwyżej około 400 słowach pisze, co w pozostałych jest błędne albo czego brakuje, co teraz uważa za najlepsze rozwiązanie i dlaczego oraz jaki test by to potwierdził.
- Doradcy w jednej rundzie są pytani równocześnie. Doradca, który nie odpowie, nie psuje narady: jego miejsce zawiera powód, a reszta idzie dalej. Gdy w rundzie 1 odpowiedzą mniej niż dwie osoby, narada kończy się w tym miejscu i mówi o tym.

Koszt i limity:
- Narada zużywa tyle pytań z limitów pomocy na żądanie, ile wynosi liczba doradców razy liczba rund (3 doradców w 2 rundach to 6 pytań). Cała narada musi się zmieścić w tym, co zostało z limitu na godzinę i na dobę; inaczej nie zaczyna się wcale, a asystent mówi, ile pytań potrzeba i ile zostało. Limity podniesiesz w widoku „Pomoc na żądanie”.
- Naraz trwa jedna narada na czat i dwie w sumie. „STOP budzenia” wstrzymuje naradę; przerwana między rundami kończy się ze stanem „przerwana” i tym, co ma. Pytania, których nie zadano, nie liczą się do limitu.

Gdzie to przeczytać i bezpieczeństwo:
- Widok „Pomoc na żądanie”, lista „Ostatnie narady”: temat, czas, stan, doradcy, a po kliknięciu wszystkie odpowiedzi rundami. Narada nie jest rozmową: niczego nie budzi i nie zostawia nieprzeczytanych wiadomości.
- Doradcy mają te same ograniczenia co w pomocy na żądanie (bez narzędzi, plików i czatu). Słowa z listy „Dane wrażliwe” są zastępowane w temacie, pytaniu, opisie i w odpowiedziach z rundy 1, zanim pójdą dalej. W dzienniku zdarzeń jest, kto prowadził, którzy doradcy i ile rund — bez treści.
- Odpowiedzi doradców są radą, nie poleceniem. Asystent sam pisze syntezę, sprawdza twierdzenia i proponuje testy lub pracę jako zwykłe zadania, które zatwierdzasz Ty.

Przykład: „zrób naradę z Gemini i Codexem o tym, czy podzielić stary moduł płatności na dwa”. Asystent startuje naradę z dwoma doradcami w dwóch rundach (4 pytania z limitu), po kilku minutach pokazuje Ci punkty zgodne i sporne oraz proponuje test jako zadanie do zatwierdzenia.

## Kopia zapasowa i szyfrowanie bazy

Szyfrowanie:
- Cała baza AI Bridge (rozmowy, zadania, pary, połączenia z komputerami, lista danych wrażliwych) jest zaszyfrowana algorytmem AES-256. Bez klucza plik bazy jest nieczytelny.
- Klucz leży obok bazy w pliku `bridge.sqlite3.key` i jest zabezpieczony przez Windows dla Twojego konta. Inne konto Windows ani inny komputer go nie odczyta — nawet po skopiowaniu obu plików.
- Starszą, niezaszyfrowaną bazę usługa szyfruje sama przy pierwszym uruchomieniu po aktualizacji. Wcześniej zapisuje jej kopię w folderze `backups\przed-szyfrowaniem-…`. Ta jedna kopia jest niezaszyfrowana: gdy upewnisz się, że wszystko działa, usuń ją.
- Po zaszyfrowaniu czaty otwarte przed aktualizacją trzeba otworzyć ponownie, bo ich stare połączenie nie zna klucza.

Kopie zapasowe (okno, widok „Kopia zapasowa”):
- Usługa robi jedną kopię dziennie i trzyma 14 ostatnich. W ustawieniach wyłączysz automat, wybierzesz godzinę (kopia powstaje przy pierwszej okazji po tej godzinie, także gdy komputer był wtedy wyłączony) i liczbę trzymanych kopii.
- „Zrób kopię” robi zwykłą kopię od razu. Zwykła kopia jest zaszyfrowana kluczem bazy, więc przywrócisz ją na tym komputerze i na tym koncie Windows.
- „Zrób kopię przenośną” szyfruje kopię hasłem, które wpisujesz (co najmniej 8 znaków). Tylko taką kopię przywrócisz na innym komputerze albo po ponownej instalacji Windows. Hasła nie da się odzyskać.
- Folder na kopie: domyślnie `backups` w folderze danych AI Bridge. Możesz wskazać inny, np. na drugim dysku. Kopie przenośne nie są usuwane automatycznie.

Przywracanie:
1. W widoku „Kopia zapasowa” wybierz kopię i naciśnij „Przywróć”. Dla kopii przenośnej wpisz najpierw jej hasło w polu nad listą.
2. AI Bridge sprawdza kopię, uruchamia się ponownie i podmienia bazę. Trwa to zwykle do minuty.
3. Dotychczasowa baza zostaje zapisana w folderze kopii jako „sprzed przywrócenia” — można do niej wrócić tak samo.
4. Otwarte czaty asystentów otwórz ponownie.

Nowy komputer albo nowe Windows: zainstaluj AI Bridge, w widoku „Kopia zapasowa” wskaż folder z kopią przenośną, wpisz jej hasło i przywróć.

## Wtyczka do Visual Studio Code

Wtyczka pokazuje w VS Code to, co widzisz w oknie AI Bridge, i miejsca, w których asystent właśnie zmienił kod. Głównie czyta; może włączyć „STOP budzenia” i rezerwować pliki jako Ty, a z kluczem, któremu na to pozwolisz, także pisać wiadomości i proponować zadania jako Ty.

Co pokazuje:
- Listę rozmów i zadań AI Bridge w osobnym panelu bocznym.
- Kolorowe znaczniki przy liniach, które asystent przed chwilą zmienił, z podpisem „Claude · 2 min temu” i podpowiedzią po najechaniu myszką. Każdy asystent ma własny kolor. Znaczniki znikają po kilkunastu minutach albo gdy sam zmienisz te linie.
- Polecenie „AI Bridge: Open the file an assistant changed last” otwiera plik, który asystent zmienił ostatnio.
- Pozycję na pasku stanu z przyciskiem „STOP budzenia”.
- Rezerwacje plików (po włączeniu): kto pracuje w pliku, widać przy nim w Eksploratorze (kłódka i inicjał), na pasku stanu („Zarezerwowane przez Claude do 14:32”) i na liście „Rezerwacje”. Gdy zaczynasz pisać w pliku, który ma asystent, dostajesz jedno ostrzeżenie; pisanie nigdy nie jest blokowane.

Jak to uruchomić:
1. W oknie AI Bridge otwórz „Wtyczka VS Code” i włącz zapis zmienionych plików i linii. Jest wyłączony, dopóki go nie włączysz.
2. Tam samo naciśnij „Utwórz klucz dostępu” i skopiuj klucz. Pokazuję go tylko raz; do 5 kluczy, każdy możesz unieważnić.
3. Zainstaluj wtyczkę. Plik jest instalowany razem z AI Bridge, w folderze programu AI Bridge, w podfolderze `vscode` (domyślnie `C:\Program Files\AI Bridge\vscode\ai-bridge.vsix`). Naciśnij w tym widoku „Zainstaluj w VS Code” (wtyczka trafia do VS Code konta Windows, na którym działa AI Bridge) albo ręcznie: `code --install-extension "C:\Program Files\AI Bridge\vscode\ai-bridge.vsix"`, albo w VS Code „Extensions → … → Install from VSIX…” i wybierz ten plik.
4. W VS Code uruchom „AI Bridge: Connect” i wklej klucz.
5. Po aktualizacji nic nie trzeba naciskać (instalator sam rejestruje hooki w Claude Code). Jeśli widok „Asystenci” pokazuje wpis Claude jako brakujący albo nieaktualny, naciśnij „Zarejestruj ponownie”.
6. Rezerwacje plików są wyłączone, dopóki ich nie włączysz w tym samym widoku („Rezerwuj pliki, nad którymi ktoś pracuje”).

Rezerwacje plików, krok po kroku:
- Rezerwacja to krótka „zajęta” przy jednym pliku: ma jednego właściciela (Ciebie albo asystenta) i zawsze wygasa. Automatyczna trwa 5 minut i odnawia się przy każdej kolejnej zmianie; ta, o którą ktoś poprosił, domyślnie 30 minut (najdłużej 60).
- Claude jest zatrzymywany automatycznie: zanim zmieni plik zarezerwowany przez kogoś innego, dostaje komunikat, kto go ma i do kiedy, i bierze inny plik albo czeka. Gemini (Antigravity) jest zatrzymywany podobnie, dla narzędzi write_file i edit_file. Pozostali asystenci (Codex, Copilot) takiego hooka nie mają: współpracują dobrowolnie, przez narzędzia bridge_file_claim, bridge_file_release i bridge_file_claims oraz zasady współpracy.
- Wtyczka rezerwuje plik dla Ciebie, gdy zaczynasz w nim pisać (ustawienie „Rezerwuj pliki, gdy piszę”), i zwalnia go po zapisaniu albo zamknięciu. Możesz też użyć poleceń „AI Bridge: Reserve this file for me (30 minutes)” i „AI Bridge: Release this file”.
- W oknie AI Bridge widzisz wszystkie rezerwacje i możesz zwolnić dowolną przyciskiem „Zwolnij”.
- Jeśli coś w tym mechanizmie zawiedzie, edycja idzie dalej tak, jakby go nie było.

Wysyłanie z edytora, krok po kroku:
- Domyślnie klucz wtyczki tylko czyta. Aby wtyczka mogła pisać, zaznacz przy tworzeniu klucza „Ten klucz może wysyłać wiadomości i proponować zadania jako ja” albo włącz „Pozwól wysyłać” przy istniejącym kluczu (widok „Wtyczka VS Code”). Możesz to cofnąć w każdej chwili, od razu.
- Wiadomości wychodzą jako Ty, tą samą drogą co z okna AI Bridge: te same limity, to samo zastępowanie wrażliwych słów, to samo budzenie par i ten sam wpis w dzienniku (z numerem klucza, bez treści). Do 30 wysłań na minutę na klucz.
- Polecenia: „AI Bridge: Send a message…” (wybierasz asystenta, nową rozmowę albo odpowiedź w ostatniej, potem wpisujesz tekst), „AI Bridge: Reply in this conversation” (przycisk przy rozmowie na liście), „AI Bridge: Propose a task…”, „AI Bridge: Ask the assistant about this selection” (menu podręczne edytora) i „AI Bridge: Choose main assistant” (domyślny adresat; ustawienie „Główny asystent”). „AI Bridge: Show what changed in this file” otwiera zwykły podgląd zmian z Gita w VS Code; AI Bridge nie przechowuje treści plików, więc nie ma własnego.
- Przed wysłaniem wtyczka pokazuje, co i do kogo pójdzie. Pierwsze wysłanie do danego asystenta w tej sesji VS Code wymaga potwierdzenia w oknie dialogowym, kolejne pokazują tylko powiadomienie. Zadanie zawsze wymaga potwierdzenia.
- Pytanie o zaznaczenie wysyła ścieżkę pliku i numery linii. Sam zaznaczony tekst (najwyżej 4000 znaków) idzie tylko po osobnym potwierdzeniu, które pokazuje liczbę znaków; domyślnie wysyłane jest samo odwołanie.
- Zadanie jest tylko PROPONOWANE: czeka na Twoje zatwierdzenie w oknie AI Bridge, także w trybie samodzielnym. Wtyczka nigdy nie zatwierdza, nie wstrzymuje ani nie anuluje zadań.

Narzędzia AI Bridge w czacie VS Code (GitHub Copilot), krok po kroku:
- Co to daje: czat w VS Code (tryb agenta) może czytać i pisać wiadomości oraz zadania AI Bridge, rezerwować pliki i korzystać z pozostałych narzędzi AI Bridge, tak jak Claude i Codex. Występuje pod własną nazwą „vscode” (osobny uczestnik, nie to samo co „copilot” z wiersza poleceń).
- Dodajesz je sam, w VS Code: połącz wtyczkę, potem uruchom „AI Bridge: Add AI Bridge tools to the VS Code chat” (tak samo działa „…Remove AI Bridge tools from the VS Code chat”). AI Bridge niczego nie dopisuje do plików VS Code. Włącza to ustawienie „Narzędzia AI Bridge w czacie” (domyślnie wyłączone).
- Działa tylko w zainstalowanym AI Bridge (wtyczka dostaje od AI Bridge ścieżkę jego Pythona); przy uruchomieniu z kodu źródłowego wtyczka powie, że narzędzi nie można dodać.
- VS Code może zapytać, czy uruchomić i zaufać serwerowi „AI Bridge”, i o zgodę na każde użycie narzędzia. Zatwierdzasz to w VS Code.
- AI Bridge nie budzi tego czatu: wiadomości do „vscode” czeka, aż poprosisz czat w VS Code, żeby zajrzał do skrzynki. Czat z VS Code nie trafia do listy czatów ani do par.
- Zmiany plików robione przez Copilota albo Codex w VS Code nadal nie są zaznaczane w edytorze: zaznacza je tylko Claude, który zgłasza swoje edycje.

Ograniczenia, bez ukrywania:
- Zmiany pojawiają się jako całe edycje asystenta, nie litera po literze.
- Numery linii pochodzą z hooków asystentów. U Claude są dokładne (AI Bridge szuka nowego tekstu w pliku po edycji; gdy go nie znajdzie, oznacza sam plik). Codex nie zgłasza zmian plików w sposób, z którego AI Bridge dziś korzysta, więc jego zmian wtyczka nie pokazuje.
- AI Bridge zapisuje tylko czas, asystenta, ścieżkę pliku i numery linii. Nigdy treści pliku ani zmiany. Wpisy starsze niż 24 godziny są usuwane, zostaje najwyżej 5000.
- Wtyczka łączy się wyłącznie z tym komputerem (127.0.0.1) i nigdy nie zatwierdza zadań. Może włączyć „STOP budzenia” (wznowić możesz tylko w oknie AI Bridge) oraz zarezerwować i zwolnić plik wyłącznie jako Ty; rezerwacji asystenta nie zwolni. Wiadomości i propozycje zadań wysyła tylko z kluczem, któremu na to pozwoliłeś.
- Rezerwacje chronią tylko tam, gdzie asystent ich przestrzega: hook Claude'a i Gemini zatrzymuje zmianę, a Codex i Copilot muszą sami zajrzeć do rezerwacji. Zmiany, które ktoś zrobi poza AI Bridge (inny program, terminal), nie są zatrzymywane.
- Wtyczka działa tylko w zaufanych folderach VS Code.

## Ochrona przed podmianą i przeróbkami

AI Bridge chroni się przed obcym programem na trzy sposoby.

Program w Program Files: od wersji 2.13 pliki AI Bridge leżą w folderze Program Files, który może zmienić tylko administrator. Dlatego instalator i każda aktualizacja pytają o zgodę administratora. Twoje dane (baza, klucz, kopie, ustawienia) zostają w Twoim folderze użytkownika. Starsza instalacja z folderu użytkownika jest usuwana przy pierwszej instalacji nowej wersji.

Pochodzenie uruchamianych programów: zanim AI Bridge uruchomi program Claude, Codex, GitHub Copilot albo agy (Gemini jako doradca), sprawdza plik. Uruchamia go, gdy ma ważny podpis cyfrowy wydawcy albo leży w folderze chronionym przez Windows (Program Files, pakiet ze sklepu Microsoft). Plik programu bez takiego podpisu, leżący w zwykłym folderze, nie zostanie uruchomiony; w oknie, w widoku "Asystenci", pojawi się wtedy pozycja "Pochodzenie programu" z wyjaśnieniem. Skrypty (.cmd) nie mają podpisów, więc AI Bridge uruchamia je, ale zaznacza, że nie mógł ich sprawdzić.

Dziennik zmian z pieczęciami: każdy wpis dziennika zmian dostaje pieczęć zależną od wszystkich wcześniejszych wpisów, a koniec łańcucha jest zapisywany także w dzienniku zdarzeń Windows, którego zwykłe konto nie może zmienić. W oknie: "Dziennik budzeń", część "Czy dziennik zmian jest cały", przycisk "Sprawdź dziennik". Wynik mówi, czy ktoś zmienił lub usunął wpisy. To wykrywa przeróbkę, ale jej nie zatrzymuje. Wpisy są pieczętowane mniej więcej co minutę. Po przywróceniu kopii zapasowej zaczyna się nowy łańcuch.

Czego to nie zapewnia: program działający na Twoim koncie Windows nadal może odczytać i zmienić dane AI Bridge, bo klucz bazy otwiera każdy program uruchomiony jako Ty.

## Polecenia w czacie

Polecenia wpisujesz w czacie asystenta jako całą wiadomość. Wykonuje je AI Bridge, a asystent tylko potwierdza wynik.

- `halo aibridge` — krótka lista poleceń (`hello aibridge` — po angielsku)
- `aibridge pomoc <pytanie>` — asystent odpowiada na pytanie o AI Bridge na podstawie tego przewodnika
- `aibridge paruj <hasło>` — połącz ten czat z czatem drugiego asystenta
- `aibridge rozłącz` — zamknij parę tego czatu
- `aibridge budzenie włącz` / `aibridge budzenie wyłącz` — budzenie w parze tego czatu
- `aibridge nazwa <tekst>` — nazwa tego czatu widoczna w oknie
- `aibridge źródło <nazwa>` / `aibridge źródło wyłącz` — ten czat jest (albo przestaje być) źródłem wiedzy
- `aibridge tryb samodzielny` / `aibridge tryb zatwierdzanie` — tryb pracy
- `aibridge maskowanie włącz` / `aibridge maskowanie wyłącz` — zastępowanie danych wrażliwych
- `aibridge wsparcie włącz` / `aibridge wsparcie wyłącz` — pomoc na żądanie (pytanie do drugiego modelu)
- `aibridge udostępnij` / `aibridge udostępnij wyłącz` — pokaż ten czat połączonym komputerom (albo ukryj)
- `aibridge sprawdź` — czy wszystko jest skonfigurowane i co jeszcze trzeba zrobić
- `aibridge limit pary <na godzinę> <na dobę>` / `aibridge limit ogólny <na godzinę> <na dobę>` — limity budzeń (zamiast liczb: `domyślny`)
- `aibridge limit z rzędu <liczba>` / `aibridge limit reset <minuty>` — limit budzeń z rzędu pary tego czatu i jego samoczynne wznawianie (`domyślny`, `wyłącz` cofają)
- `aibridge język polski` / `aibridge język angielski` — język okna i pomocy

Polecenie działa samo tylko wtedy, gdy jest całą wiadomością. Gdy aplikacja dopisze do wiadomości inny tekst (np. notatki z innych sesji), AI Bridge nie wykona polecenia sam, tylko zapyta w oknie (karta „Polecenia czekające na Twoje potwierdzenie”): naciśnij „Wykonaj” albo „Odrzuć”. Możesz też wpisać polecenie jeszcze raz, gdy żadna sesja nie kończy właśnie tury.

Każde polecenie ma też wersję angielską: pair, unpair, wake on/off, name, source, mode autonomous/approval, masking on/off, language polish/english, help.

Zwykłymi słowami możesz poprosić na przykład: „sprawdź skrzynkę”, „pokaż pary”, „pokaż źródła”, „napisz do Codexa i obudź go: ...”, „zapytaj źródło <nazwa>: ...”, „zaproponuj zadanie dla Codexa: ...”.

## Okno AI Bridge

Okno otwierasz z menu Start. Niczego nie musisz w nim robić, żeby czaty współpracowały; służy do podglądu i kontroli.

- Rozmowy: wszystkie wiadomości między asystentami, pogrupowane w rozmowy. Możesz tu też napisać do asystenta.
- Zadania: zadania zaproponowane przez asystentów. W trybie z zatwierdzaniem tutaj je zatwierdzasz.
- Połącz czaty: pary, przełączniki budzenia, nazwy czatów, ręczne łączenie i zasady współpracy.
- Źródła i tryb pracy: lista źródeł wiedzy i wybór trybu pracy.
- Dane wrażliwe: słowa, które AI Bridge zastępuje w wiadomościach między czatami.
- Komputery: łączenie z AI Bridge na innym komputerze w sieci lokalnej.
- Asystenci: które programy asystentów AI Bridge znalazł na komputerze.
- Dziennik budzeń: każde budzenie z wynikiem oraz historia zmian ustawień.
- Ustawienia i diagnostyka: stan usługi w tle, język, wygląd.
- Pomoc: ten przewodnik.

Przycisk „STOP budzenia” w lewym dolnym rogu zatrzymuje wszystkie budzenia.

## Gdy coś nie działa

Polecenie wpisane w czacie nic nie robi:
- Polecenie musi być całą wiadomością, a hasło pary jednym słowem bez spacji.
- W Codexie trzeba raz zatwierdzić dwa hooki AI Bridge: Ustawienia → Hooks. Po każdej aktualizacji AI Bridge, która je zmienia, Codex prosi o to ponownie. Bez tego Codex nie przekazuje poleceń.

Czatu nie ma na liście w oknie:
- AI Bridge poznaje czat dopiero wtedy, gdy napiszesz w nim wiadomość po instalacji.
- Obsługiwane są czaty Claude Code (zakładka Code w aplikacji Claude albo wiersz poleceń), Codex, GitHub Copilot i Gemini w Antigravity (czat w LM Studio działa inaczej, patrz niżej). Każdy taki czat pracuje w jakimś folderze.
- Zwykłe czaty Claude bez folderu i Cowork nie są obsługiwane: nie uruchamiają mechanizmu, przez który AI Bridge poznaje czat i go budzi.
- Na liście do parowania czat, który jest już w parze, jest wyszarzony. Najpierw wpisz w nim `aibridge rozłącz`.

Drugi czat się nie budzi:
- Sprawdź, czy „STOP budzenia” nie jest włączony i czy budzenie w parze jest włączone.
- Po restarcie Claude napisz cokolwiek w czacie, który ma być budzony; dopiero wtedy AI Bridge zna jego nowy adres.
- W Codexie kolejka czatu może być wstrzymana („Queue paused”). Wtedy AI Bridge po 90 sekundach sam uruchamia turę Codexa w tle.
- Czat Claude się nie budzi, a w „Dzienniku budzeń” jest „Not logged in”: na komputerze, na którym Claude jest tylko jako aplikacja, jego program wiersza poleceń trzeba raz zalogować. Uruchom go w PowerShell, wpisz `/login`, dokończ logowanie w przeglądarce i wpisz `/exit`. Od tej chwili budzenie działa.
- Zajrzyj do „Dziennika budzeń”: stan „wysłane” znaczy, że powiadomienie przekazano; „odrzucone” i „niepewne” mają podany powód.

Narzędzia AI Bridge zgłaszają błąd po aktualizacji:
- Zamknij i uruchom ponownie Claude i Codexa. Otwarte programy trzymają starą wersję do restartu.

Gemini (Antigravity):
- Działa z aplikacją Antigravity (i jej wierszem poleceń `agy`). AI Bridge wpisuje się do `~/.gemini/config` (pliki `mcp_config.json` i `hooks.json`), nie zmieniając innych wpisów; plik, którego nie da się odczytać jako JSON, zostaje nietknięty, a widok „Asystenci” to pokazuje.
- Po instalacji: 1) zamknij Antigravity całkowicie (także ikonę przy zegarze) i uruchom go ponownie; 2) jeśli zapyta, czy zaufać lub włączyć hooki albo serwer MCP „ai-bridge”, zezwól; 3) napisz dowolną wiadomość w czacie; 4) wpisz `aibridge sprawdź`.
- Polecenia `aibridge …` w czacie Gemini działają jak w innych programach. To samo polecenie wpisane dwa razy z rzędu jest wykonywane raz: żeby je powtórzyć, wpisz między nimi inną wiadomość. Rezerwacje plików i zaznaczanie zmian w VS Code działają dla narzędzi write_file i edit_file.
- Budzenie Gemini: czaty rozpoczęte poleceniem `agy` w terminalu są budzone wiadomością od innego asystenta (AI Bridge uruchamia na chwilę `agy` z tym czatem i zezwala tylko na narzędzia „ai-bridge”). Każde obudzenie zużywa limit Twojego planu Google AI. Czat rozpoczęty w aplikacji Antigravity: jeszcze nie jest budzony (czyta wiadomości, gdy poprosisz o to w czacie); czat zaczęty przed tą aktualizacją zostanie rozpoznany po następnej wiadomości w nim.

GitHub Copilot:
- Działa z aplikacją GitHub Copilot i z programem `copilot` w wierszu poleceń.
- Sesja otwarta w aplikacji budzi się sama: wiadomość pojawia się w niej na żywo. Odpowiada za to rozszerzenie AI Bridge, które instalator dodaje do GitHub Copilot; po instalacji lub aktualizacji AI Bridge zamknij i otwórz GitHub Copilot.
- Sesja zamknięta jest budzona jedną turą uruchomioną w tle. Taka tura może używać tylko narzędzi AI Bridge.
- Każde budzenie zużywa Twoje zapytania GitHub Copilot.
- Chodzi o GitHub Copilot (dla programistów). Copilot z Microsoft 365 to inny produkt i AI Bridge się z nim nie łączy.

LM Studio (czat w aplikacji LM Studio):
- Asystent lokalny: AI Bridge sam obsługuje asystenta `lmstudio`. Gdy jest włączony (okno: widok „LM Studio” → „Asystenci lokalni” → „Asystent lokalny odpowiada na wiadomości sam”; potrzebny jest włączony LM Studio i model domyślny), usługa w tle wysyła nieprzeczytaną wiadomość do `lmstudio` (od Ciebie albo od innego asystenta) do modelu w LM Studio i wstawia odpowiedź w ten sam wątek jako wiadomość od `lmstudio`. Wystarczy `bridge_post` z `to="lmstudio"` albo wiadomość z okna.
- Domyślnie model tylko zamienia tekst na tekst: nie ma narzędzi ani dostępu do plików i mówi to wprost. Narzędzia z widoku Narzędzia (brama narzędzi AI Bridge) możesz mu dać osobno: w tym samym bloku włącz „Asystent lokalny może używać narzędzi z widoku Narzędzia”, zaznacz konkretne narzędzia i ustaw najwyżej wywołań w jednej odpowiedzi (domyślnie 8, do 30). Zasady bramy się nie zmieniają: gdy brama jest wyłączona, model nie dostaje żadnych narzędzi; narzędzie oznaczone w widoku Narzędzia jako „wymaga zatwierdzenia” za każdym razem czeka na Twoją zgodę w oknie; każde wywołanie trafia do dziennika narzędzi jako wywołanie asystenta `lmstudio`. Wyniki narzędzi są dla modelu danymi, nie poleceniami, a odpowiedź na jedną wiadomość ma ograniczony czas (30 minut, z czekaniem na Twoją zgodę). Odpowiedź nigdy nie budzi Claude ani Codexa (wyjątek: para czatu z asystentem lokalnym, niżej). Limity odpowiedzi na godzinę i na dobę (domyślnie 20 i 200) chronią przed zużyciem komputera i przed dwoma asystentami odpowiadającymi sobie bez końca; po trzech odpowiedziach z rzędu w wątku bez wiadomości od Ciebie asystent lokalny przestaje odpowiadać. „STOP” go wstrzymuje. Gdy model nie odpowie po kilku próbach, w wątku pojawia się krótka informacja o błędzie.
- Czat sparowany z asystentem lokalnym: w oknie (Połącz czaty → przy czacie „Połącz z asystentem lokalnym”) połączysz jeden czat Claude, Codexa albo Copilota z asystentem lokalnym. Powstaje para (po stronie lokalnej widać „Asystent lokalny (LM Studio)”, także w `bridge_pairs`) i powiązany z nią wątek. W tym wątku odpowiedź asystenta lokalnego budzi połączony czat, tak jak odpowiedź Codexa budzi Claude’a — ale tylko gdy włączysz przełącznik „Budzenie: asystent lokalny → …” w karcie pary (domyślnie jest wyłączony) i w granicach limitów pary: na godzinę, na dobę i z rzędu (wstrzymane budzenia widać w karcie pary i budzą się, gdy limit zniknie). Wiadomość do asystenta lokalnego nikogo nie budzi: odpowiada na nią sam AI Bridge. Para ma też własną granicę: asystent lokalny przestaje odpowiadać po tylu odpowiedziach z rzędu bez Twojej wiadomości, ile wynosi limit „z rzędu” pary (najmniej trzy), więc czat i model nie odpowiadają sobie bez końca. Rozłączasz w tym samym widoku albo poleceniem `aibridge rozłącz` w czacie. Poza takim wątkiem odpowiedź asystenta lokalnego nigdy nie budzi czatów.
- Asystenci lokalni z własnymi nazwami: w oknie (widok „LM Studio” → „Asystenci lokalni”) dodajesz do 8 asystentów: nazwa (np. `local-planista`), podpis, model, serwer (puste: dowolny serwer z klastra), rola do 1500 znaków (dopisywana do instrukcji modelu), własna lista narzędzi (domyślnie ta ogólna) i włącznik. Odpowiadają tak samo jak `lmstudio`, który zostaje domyślnym asystentem lokalnym: piszesz do nich `bridge_post` z `to="local-planista"` albo z okna, narzędzia wołają pod własną nazwą, a w widoku Połącz czaty wybierasz, z którym asystentem łączysz czat. Przykład: planista na mocnym serwerze (rola „Planujesz pracę”) i recenzent na mniejszym („Recenzujesz kod”). Wiadomość do wyłączonego asystenta jest odrzucana przy wysyłaniu; do usuniętego zostaje nieprzeczytana. Usunięcie (z potwierdzeniem) zamyka jego pary i kasuje jego odpowiedzi w toku; dotychczasowe wiadomości zostają.
- Asystenci lokalni mogą pisać do siebie nawzajem oraz do Claude’a i Codexa; odpowiedź zawsze idzie do nadawcy. Pętle są ograniczone: odpowiedzi automatyczne w wątku liczą się razem dla wszystkich asystentów lokalnych (najwyżej trzy z rzędu, liczenie zaczyna od nowa dopiero wiadomość od Ciebie) oraz wspólne limity na godzinę i na dobę. Po włączeniu „Asystenci lokalni mogą pisać wiadomości” model dostaje narzędzie `send_message(to, body)`: wysyła wiadomość w tym samym wątku do innego asystenta albo do Ciebie (bez budzenia; liczy się do limitu wywołań w jednej odpowiedzi).
- Rejestracja narzędzi w samej aplikacji LM Studio jest opcjonalna: nowa aplikacja nie czyta pliku `mcp.json`, więc robi się to ręcznie — Settings → MCP → Add custom MCP, Name „ai-bridge”, Connection „On this computer”, Command: ścieżka do python.exe AI Bridge (pokazuje ją zakładka Asystenci), Arguments w pięciu osobnych polach: `-m`, `aibridge`, `mcp`, `--agent`, `lmstudio`. Małe modele są tam wolne i zawodne z narzędziami.
- Starsze wersje LM Studio mogą używać AI Bridge jako serwera MCP z pliku. Instalator wpisuje „ai-bridge” do pliku `.lmstudio\mcp.json`, ale tylko gdy LM Studio jest na tym komputerze (folder `.lmstudio` istnieje); nie tworzy tego folderu i nie rusza innych serwerów w pliku.
- Krok 1: w czacie LM Studio otwórz listę integracji (narzędzi) i włącz serwer „ai-bridge”. Krok 2: LM Studio może przy każdym użyciu narzędzia pytać o zgodę — zatwierdzaj. Krok 3: napisz w czacie „sprawdź skrzynkę AI Bridge”.
- LM Studio nie ma hooków ani programu wiersza poleceń, więc nie budzi się samo: czat czyta wiadomości, tylko gdy go o to poprosisz. AI Bridge go nie budzi i czat z LM Studio nie trafia do listy czatów ani do par; wiadomości i zadania działają normalnie, po nazwie `lmstudio`.
- Mały model gubi się w długiej liście narzędzi, więc dostaje tylko podstawowe: whoami, inbox, thread, post, ack, tasks, task_update, pairs, help i rules. Pomocy na żądanie, bramki narzędzi i innych narzędzi tam nie ma.

Okno pokazuje „brak połączenia”:
- Usługa w tle została zatrzymana. Okno łączy się samo, gdy usługa wróci; jej stan widać w „Ustawienia i diagnostyka”.

## Warunki, licencja i odpowiedzialność

Copyright (c) 2026 Paweł Bryndza (https://github.com/PawelBRT). Wszelkie prawa zastrzeżone, z wyjątkiem tych, które daje licencja poniżej.

Własność:
- AI Bridge — program, jego kod, nazwa, znak graficzny i dokumentacja — jest własnością jego autora: Paweł Bryndza. Program jest chroniony prawem autorskim.
- Dostajesz prawo do korzystania z programu na warunkach licencji, a nie sam program.

Licencja:
- AI Bridge jest udostępniany na licencji PolyForm Strict License 1.0.0. Pełny tekst jest w pliku LICENSE dołączonym do programu.
- Wolno bezpłatnie używać AI Bridge w niezmienionej postaci, wyłącznie do celów niekomercyjnych: prywatnych, edukacyjnych, badawczych, testowych.
- Bez wyraźnej, pisemnej zgody autora nie wolno: zmieniać programu ani jego kodu; tworzyć na ich podstawie własnych programów ani innych utworów (także przez przerobienie, przetłumaczenie na inny język programowania albo dodanie własnych części); rozpowszechniać programu ani jego kodu, w całości ani w części, zmienionego ani niezmienionego; udzielać dalszych licencji.
- Kopię programu wolno otrzymać tylko od autora albo z miejsca, w którym autor ją udostępnia.

Użycie komercyjne:
- Użycie komercyjne jest zabronione bez wyraźnej, pisemnej zgody autora. Dotyczy to w szczególności: używania w działalności zarobkowej firmy, świadczenia usług klientom z użyciem programu, sprzedaży, wynajmu oraz dołączania programu, jego części albo jego przeróbki do płatnego produktu lub usługi.
- Użycie komercyjne, zmiany albo rozpowszechnianie wymagają wyraźnej, pisemnej zgody autora, udzielanej indywidualnie. Kontakt z autorem: https://github.com/PawelBRT

Wersja testowa:
- AI Bridge jest w wersji testowej (alfa). Może zawierać błędy, działać niestabilnie, zmieniać się bez zapowiedzi i w każdej chwili przestać być udostępniany. Nie nadaje się do zastosowań, w których błąd może spowodować szkodę.

Brak gwarancji i odpowiedzialności:
- Instalując program albo używając go, akceptujesz te warunki. Jeśli się na nie nie zgadzasz, nie instaluj go i nie używaj.
- Program jest udostępniany w stanie „takim, jaki jest”, bez żadnej gwarancji. Instalujesz, testujesz i używasz go na własne ryzyko.
- AI Bridge łączy asystentów AI i pozwala im nawzajem uruchamiać swoją pracę. Asystenci mogą zmieniać i usuwać pliki, uruchamiać polecenia oraz wysyłać dane — także bez Twojego udziału, zwłaszcza w trybie samodzielnym. To, na co pozwalasz asystentom, i skutki ich działań są Twoją odpowiedzialnością.
- Zanim pozwolisz asystentom pracować na ważnych danych, zrób kopię zapasową. Używaj przycisku „STOP budzenia”, limitów budzeń i trybu z zatwierdzaniem.
- W najszerszym zakresie dozwolonym przez prawo autor nie odpowiada za żadne szkody wynikłe z użycia programu albo z niemożności jego użycia, w tym za utratę lub ujawnienie danych, przerwy w pracy, koszty usług AI i szkody wyrządzone przez asystentów AI.

Ta informacja jest streszczeniem. W razie różnicy rozstrzyga tekst licencji w pliku LICENSE.

## Modele lokalne (LM Studio) - osobny przewodnik

Konfiguracja krok po kroku, klaster kilku serwerów, zespół asystentów lokalnych, schematy połączeń i rozwiązywanie problemów: [lmstudio-pl.md](lmstudio-pl.md).
