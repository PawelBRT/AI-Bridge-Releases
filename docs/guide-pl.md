# AI Bridge — przewodnik

*Ten sam tekst jest w programie, w widoku Pomoc.*

## Czym jest AI Bridge

AI Bridge łączy czaty asystentów AI na Twoim komputerze (dziś: Claude, Codex, GitHub Copilot w wierszu poleceń, Antigravity (Google) i LM Studio), żeby mogły pracować razem bez przenoszenia wiadomości przez Ciebie.

Daje trzy rzeczy:
- Para: dwa czaty różnych asystentów, które mogą do siebie pisać i wzajemnie się budzić.
- Źródło wiedzy: czat, który inne czaty mogą o coś zapytać.
- Tryb pracy: Twoja decyzja, ile asystenci mogą zrobić bez pytania Ciebie.

Wszystko zostaje na Twoim komputerze. AI Bridge niczego nie wysyła na zewnątrz i sam nie uruchamia żadnego modelu, dopóki nikt nie wyśle wiadomości z budzeniem. Wyjątkiem są funkcje, które sam włączasz, na przykład Wykonawca na API (patrz jego rozdział).

## Pierwsze kroki

1. Otwórz dwa czaty, które mają współpracować, w dwóch różnych asystentach, np. jeden w Claude, drugi w Codexie.
2. W obu wpisz, jako całą wiadomość, `aibridge paruj mojprojekt` (zamiast „mojprojekt” wybierz własne hasło).
3. Poproś jednego z asystentów zwykłymi słowami: „napisz do drugiego asystenta i obudź go: ...”.

Od tej chwili czaty rozmawiają same. Ty widzisz całą rozmowę w oknie AI Bridge, w widoku „Rozmowy”, i w każdej chwili możesz ją zatrzymać przyciskiem „STOP budzenia”.

Jeżeli coś nie zadziała, zajrzyj do rozdziału „Gdy coś nie działa”.

## Sprawdzenie po instalacji

Po instalacji i po każdej aktualizacji otwórz w oknie widok „Asystenci”. AI Bridge pokazuje tam listę dla każdego programu, który masz (Claude, Codex, GitHub Copilot, Antigravity, LM Studio — wystarczy dowolny z nich): co jest gotowe, a co jeszcze trzeba zrobić. Przy każdym brakującym kroku jest przycisk albo krótka instrukcja. To samo dostaniesz w czacie, wpisując `aibridge sprawdź`. Okno samo otwiera ten widok, gdy coś jest do zrobienia.

Co jest sprawdzane:
- Wpis AI Bridge w ustawieniach programu. Gdy go brakuje, naciśnij „Zarejestruj ponownie”.
- Czy aplikacja Claude wczytała wpis. Działająca aplikacja nadpisuje swój plik ustawień, więc trzeba ją całkowicie zamknąć (także ikonę przy zegarze) i uruchomić ponownie.
- Czy program przekazuje AI Bridge swoje czaty. W Codexie wymaga to zatwierdzenia dwóch wpisów AI Bridge: Ustawienia → Hooks. W każdym programie trzeba po instalacji napisać w czacie jedną wiadomość.
- Czy program Claude z wiersza poleceń jest zalogowany. AI Bridge budzi czat Claude, uruchamiając na chwilę ten program. Ma on własne logowanie: możesz być zalogowany w aplikacji Claude, a w nim nie. Naciśnij „Zaloguj program Claude”: otworzy się czarne okno i przeglądarka — zaloguj się w przeglądarce, wróć do AI Bridge i naciśnij „Sprawdź ponownie”. AI Bridge pyta wtedy sam program Claude, czy jest zalogowany. Bez tego czat Claude na tym komputerze dostaje wiadomości, ale się nie budzi.
- Rozszerzenie AI Bridge dla GitHub Copilot, które budzi otwartą sesję. Po instalacji zamknij i otwórz GitHub Copilot.
- Antigravity: po instalacji zamknij Antigravity całkowicie i uruchom go ponownie; gdy zapyta, czy zaufać lub włączyć hooki albo serwer MCP „ai-bridge”, zezwól; napisz wiadomość w czacie i wpisz `aibridge sprawdź`. Czaty Antigravity rozpoczęte poleceniem `agy` w terminalu są budzone; czat z aplikacji Antigravity jeszcze nie (patrz „Gdy coś nie działa”, część Antigravity). Karta Antigravity ma też jedną pozycję opcjonalną, „Antigravity pyta o zgodę przy każdym narzędziu AI Bridge”: nie jest „do zrobienia” i niczego nie psuje, gdy ją pominiesz (opis tamże).

Sprawdzenie niczego nie uruchamia i nie zużywa limitów asystentów: czyta ustawienia, dziennik sygnałów z czatów i wynik ostatniego budzenia. Programu, którego nie używasz, nie trzeba konfigurować.

## Łączenie czatów w parę

Para to połączenie dwóch czatów różnych asystentów, np. czatu Claude z czatem Codexa, GitHub Copilot albo Antigravity. Tylko sparowane czaty mogą się nawzajem budzić (czaty Antigravity rozpoczęte poleceniem `agy` w terminalu są budzone; czaty z aplikacji Antigravity tylko wtedy, gdy czekają na wiadomość).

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
- Czat, którego AI Bridge nie umie teraz obudzić (np. czat z aplikacji Antigravity), ma w oknie widoczną notatkę: dlaczego i co zrobić. Widać ją w widokach „Połącz czaty” (na liście czatów i w karcie pary), „Zespoły” i w tabeli „Twoje pary” w „Ustawieniach”; asystent widzi to samo w `bridge_pairs` (pole `wake_notes` przy parze, `why_note` przy czacie zespołu). Notatka podaje też, ile wiadomości czeka nieprzeczytanych dla tego czatu. Taki czat nadal dostaje wiadomości i czyta je, gdy go o to poprosisz.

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
- Każda aktywna para w oknie ma znaczek: „Budzenie gotowe” (wiadomość z jednego czatu obudzi drugi), „Budzenie teraz nie zadziała” z nazwami czatów, których nie da się obudzić (szczegóły są przy czacie), albo „Budzenie wyłączone” (wszystkie przełączniki budzenia są wyłączone).
- Są limity, które możesz zmieniać: początkowo 40 budzeń na godzinę i 200 na dobę w jednej parze, a w jednej rozmowie 10 budzeń z rzędu bez Twojej wiadomości (60 w trybie samodzielnym). Chroni to przed pętlą dwóch asystentów.

Każde budzenie widać w widoku „Dziennik budzeń”. Wiadomość do czatu, którego nie da się obudzić, nie ma tam wiersza (nic nie próbowano wysłać); zamiast tego przy parze widać notatkę z powodem i licznikiem nieprzeczytanych wiadomości.

Przy każdym budzeniu (w „Dzienniku budzeń” i przy wiadomości w widoku „Rozmowy”) okno pokazuje, co z tego wynikło, tylko z faktów, które AI Bridge zna: stan budzenia (wysłano wskaźnik, w kolejce, odrzucono…), potem „czat ruszył” (czat dał znak życia po budzeniu; w Claude jest to „aktywność po budzeniu”, bo AI Bridge nie odróżni tam budzenia od Twojej własnej wiadomości), „przeczytane” (czat potwierdził odczyt) i „odpowiedziano” (od czatu jest późniejsza wiadomość w tej rozmowie); czas widać po najechaniu. Gdy po 10 minutach nie ma żadnego znaku, wiersz mówi: „Brak znaku, że czat ruszył. Otwórz ten czat i poproś go, żeby sprawdził skrzynkę.”

## Źródła wiedzy

Źródło wiedzy to czat, który coś wie i może odpowiadać na pytania innych czatów. Przykłady: czat, w którym powstał jakiś program (wie, jak on działa), albo czat z notatkami na dany temat.

Po co to jest: pracujesz w jednym czacie nad nową rzeczą i asystent potrzebuje informacji, którą ma inny czat. Zamiast przepisywać ją ręcznie, asystent pyta źródło i dostaje odpowiedź.

Krok po kroku:
1. Wejdź do czatu, który ma być źródłem, i wpisz `aibridge źródło Teoria muzyki` (nazwę wybierasz sam, do 40 znaków).
2. W oknie, w widoku „Źródła i tryb pracy”, możesz dopisać jedno zdanie o tym, co to źródło wie (asystenci widzą ten opis). Źródło zrobisz też z okna: formularz „Zrób źródło z czatu, który już znam” — wybierz czat z listy, wpisz nazwę i naciśnij „Zrób z niego źródło”.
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

- Zadanie może „czekać na” inne zadanie z tego samego projektu: wybierasz je przy tworzeniu zadania albo przyciskiem „Zmień, na co czeka” (asystent może to ustawić tylko, proponując zadanie). Dopóki tamto nie jest zrobione, asystent nie rusza tego zadania, a na karcie jest znaczek „czeka na k-…”. Gdy tamto anulowano, znaczek robi się czerwony i to Ty decydujesz, co dalej.

Zmiana trybu: `aibridge tryb samodzielny` albo `aibridge tryb zatwierdzanie` w dowolnym czacie, albo przycisk w widoku „Źródła i tryb pracy”.

## Podsumowania, przekazanie pracy i licznik budzeń

Podsumowanie rozmowy:
- Napisz w czacie asystenta „podsumuj rozmowę z Codexem” (albo podaj temat rozmowy). Asystent czyta rozmowę i zapisuje kilka zdań: co ustalono, co jest zrobione, co zostało i kto to robi.
- Podsumowanie widzisz w oknie, na górze tej rozmowy w widoku „Rozmowy”. Nie musisz czytać całego wątku.

Karta projektu i przypięte fakty:
- Karta projektu: kilka zdań o projekcie (jak uruchomić testy, czego nie ruszać, jakie decyzje obowiązują). W widoku „Rozmowy” wybierz projekt w filtrze i otwórz „Karta projektu”; tylko Ty ją piszesz (do 2000 znaków). Asystent czyta ją narzędziem `bridge_project_brief` na początku pracy. Puste pole usuwa kartę.
- Przypięte: asystent może przypiąć do rozmowy ważny fakt (ostatni wynik testów, commit, ścieżkę planu) narzędziem `bridge_pin`; do 10 na rozmowę. Widzisz je na górze rozmowy jako „Przypięte (n)” i usuwasz przyciskiem ×.

Przekazanie pracy innemu czatowi:
1. Czat, który ma przejąć pracę, musi być źródłem wiedzy (`aibridge źródło <nazwa>`).
2. W czacie, który oddaje pracę, napisz: „przekaż pracę do <nazwa>: <co ma zrobić>”.
3. Asystent wysyła krótki opis: co jest zrobione, co zostało, które pliki są ważne. Drugi czat się budzi, potwierdza przejęcie albo dopytuje.
- W trybie z zatwierdzaniem czat, który przejął pracę, najpierw opisuje Ci plan i czeka na zgodę. W trybie samodzielnym pracuje od razu.

Licznik budzeń:
- W widoku „Ustawienia” (sekcja „Budzenia i limity”, tabela „Twoje pary”) oraz w widoku „Połącz czaty” przy każdej parze widać, ile budzeń zużyła w ostatniej godzinie i dobie, razem z limitami.
- Każde budzenie to jedna tura modelu po drugiej stronie, więc ta liczba mówi, ile naprawdę kosztuje współpraca. Asystenci też ją widzą.

Limity budzeń:
- Limity ogólne obowiązują każdą parę osobno (każda para liczy się osobno): początkowo 40 budzeń na godzinę i 200 na dobę.
- Każda para może mieć własne limity, niższe albo wyższe od ogólnych.
- W oknie: widok „Ustawienia”, sekcja „Budzenia i limity” — tam jest formularz limitów ogólnych, tabela wszystkich par z przyciskiem „Zmień” i przycisk „Limity budzeń tej pary” także w widoku „Połącz czaty”. Przy każdym polu okno podaje dozwolony zakres.
- W czacie: `aibridge limit pary 20 100` (para tego czatu: 20 na godzinę, 100 na dobę), `aibridge limit pary domyślny` (para wraca do limitów ogólnych), `aibridge limit ogólny 40 200`, `aibridge limit ogólny domyślny`.
- Trzeci limit to budzenia z rzędu: ile razy czaty mogą budzić się nawzajem w jednej rozmowie bez Twojej wiadomości. Domyślnie 10, w trybie samodzielnym 60. Chroni przed pętlą dwóch asystentów. Każda para może mieć własną liczbę (1–500): w oknie w „Limity budzeń tej pary” albo w czacie `aibridge limit z rzędu 30` (`aibridge limit z rzędu domyślny` cofa).
- Samoczynne wznawianie: limit z rzędu sam nie mija z czasem — odblokowuje go Twoja wiadomość: w tej rozmowie w oknie AI Bridge albo zwykła wiadomość, którą sam wpiszesz w jednym z dwóch czatów pary (np. „sprawdź skrzynkę”). Możesz to zmienić dla pary: ustaw, po ilu minutach ciszy (15–1440) licznik ma wystartować od nowa — w „Limity budzeń tej pary” albo `aibridge limit reset 60` (`aibridge limit reset wyłącz` cofa). Limity na godzinę i na dobę obowiązują nadal, więc pętla nie zużyje więcej niż one pozwalają.
- Ustawienia ogólne w widoku „Ustawienia” (puste pole = zachowanie jak dotąd): domyślna liczba budzeń z rzędu (1–500; puste = 10 w trybie z zatwierdzaniem i 60 w samodzielnym) i domyślne wznawianie po minutach ciszy (15–1440; puste = bez wznawiania) — dla każdej pary bez własnej wartości; łączny limit dla wszystkich par razem na godzinę (1–10000) i na dobę (1–100000; puste = bez łącznego limitu; budzenia z tablic zespołów liczą się tu, a z pytań do źródeł i z narad nie); osobne limity budzeń narad zespołów na godzinę (1–1000) i na dobę (1–10000; puste = te same liczby co ogólne limity dla pary). Tryb pracy zmienia domyślną liczbę „z rzędu” tylko wtedy, gdy nie wpisano własnej.

Co się dzieje po przekroczeniu limitu:
- Wiadomość nie ginie: trafia do skrzynki i czeka. Gdy limit puści w ciągu doby (minie godzina, minie czas wznawiania, napiszesz w rozmowie lub w czacie pary albo podniesiesz limit), najnowsza czekająca wiadomość obudzi drugi czat, a starsze przeczyta on przy okazji. Po dobie wiadomość zostaje już tylko w skrzynce.
- Czat, który wysłał wiadomość, dostaje od razu informację, że drugi czat nie został obudzony, z jakiego powodu i kiedy budzenia ruszą. Asystent powinien napisać Ci to w swojej odpowiedzi.
- W oknie przy parze (widoki „Połącz czaty” i „Ustawienia”) pojawia się ostrzeżenie: ile wiadomości czeka, który limit zadziałał (godzinowy lub dobowy, łączny dla wszystkich par albo z rzędu) i kiedy budzenia ruszą. Gdy cokolwiek jest wstrzymane, na górze okna w każdym widoku widać cienki pasek „Budzenia są wstrzymane…” z przyciskiem „Pokaż”, który otwiera „Ustawienia”.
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
2. Na jednym komputerze wpisz adres drugiego i naciśnij „Połącz”. Adres widać na drugim komputerze w tym samym widoku.
3. Na obu ekranach pojawi się ten sam sześciocyfrowy kod. Naciśnij „Kody są takie same” na obu komputerach.

Ważne:
- Łączenie jest domyślnie wyłączone. Dopóki go nie włączysz, komputer nie przyjmuje żadnych połączeń z sieci.
- Jeśli kody na ekranach się różnią, ktoś mógł wpiąć się między komputery: naciśnij „Kody się różnią / anuluj” i spróbuj ponownie.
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

Nazwa i port tego komputera (widok „Komputery”, formularz „Nazwa i port tego komputera”):
- Nazwę (do 60 znaków) widzą inne komputery. Sparowane komputery zostają sparowane; inny komputer pokaże nową nazwę, gdy następnym razem połączy się z tym komputerem (np. po wyłączeniu i włączeniu łączenia). Nazwy w parach czatów, np. `codex.lab`, zostają takie, jakie były.
- Port (1024–65535) zmieniaj tylko wtedy, gdy zajmuje go inny program. Przy włączonym łączeniu zmiana portu uruchamia nasłuchiwanie od nowa. Komputery już sparowane pamiętają stary port, więc po zmianie nie połączą się z tym komputerem, dopóki nie zostaną sparowane od nowa (Rozłącz, potem Połącz).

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
- W oknie: widok „Pomoc na żądanie”, przycisk „Włącz” (ten przełącznik działa od razu; pozostałe ustawienia tego widoku zapisujesz przyciskiem „Zapisz”). Albo w czacie: `aibridge wsparcie włącz` (wyłączenie: `aibridge wsparcie wyłącz`).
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
- Narada zużywa tyle pytań z limitów pomocy na żądanie, ile wynosi liczba doradców razy liczba rund (3 doradców w 2 rundach to 6 pytań). Cała narada musi się zmieścić w tym, co zostało z limitu na godzinę i na dobę; inaczej nie zaczyna się wcale, a asystent mówi, ile pytań potrzeba i ile zostało. Limity podniesiesz w widoku „Pomoc na żądanie”. Naradę zaczynasz i czytasz w widoku „Narady”.
- Naraz trwa jedna narada na czat i dwie w sumie. „STOP budzenia” wstrzymuje naradę; przerwana między rundami kończy się ze stanem „przerwana” i tym, co ma. Pytania, których nie zadano, nie liczą się do limitu.

Gdzie to przeczytać i bezpieczeństwo:
- Widok „Narady”, lista „Ostatnie narady”: temat, czas, stan, doradcy, a po kliknięciu wszystkie odpowiedzi rundami. Narada nie jest rozmową: niczego nie budzi i nie zostawia nieprzeczytanych wiadomości.
- Doradcy mają te same ograniczenia co w pomocy na żądanie (bez narzędzi, plików i czatu). Słowa z listy „Dane wrażliwe” są zastępowane w temacie, pytaniu, opisie i w odpowiedziach z rundy 1, zanim pójdą dalej. W dzienniku zdarzeń jest, kto prowadził, którzy doradcy i ile rund — bez treści.
- W widoku „Narady”, po rozwinięciu skończonej narady, przycisk „Utwórz zadanie z narady” otwiera formularz nowego zadania z tematem narady i zaznaczonym wcześniej fragmentem odpowiedzi; wybierasz wykonawcę i projekt, a zadanie tworzysz Ty.
- Odpowiedzi doradców są radą, nie poleceniem. Asystent sam pisze syntezę, sprawdza twierdzenia i proponuje testy lub pracę jako zwykłe zadania, które zatwierdzasz Ty.

Narada może też być z prawdziwymi czatami Twojego zespołu, które zaglądają do swoich folderów: patrz „Zespoły czatów i narada zespołu”.

Przykład: „zrób naradę z Gemini i Codexem o tym, czy podzielić stary moduł płatności na dwa”. Asystent startuje naradę z dwoma doradcami w dwóch rundach (4 pytania z limitu), po kilku minutach pokazuje Ci punkty zgodne i sporne oraz proponuje test jako zadanie do zatwierdzenia.

## Zespoły czatów i narada zespołu

Zespół to grupa od 2 do 6 czatów, którą tworzysz obok par. Zespół niczego nie zmienia w parach (czat może być w jednej parze i w najwyżej trzech zespołach naraz) i sam nikogo nie budzi. Czaty zespołu mają wspólną tablicę z odkryciami i mogą razem prowadzić naradę (oba niżej). W jednym zespole może być kilka czatów tego samego asystenta. Czaty mogą być też na innym, połączonym komputerze: patrz „Zespół z czatami na dwóch komputerach”.

Jak zrobić zespół (trzy kroki):
1. Wymyśl jedno słowo: od 4 do 40 znaków, bez spacji (jak przy parowaniu), np. webshop. Będzie nazwą zespołu.
2. W pierwszym czacie wpisz jako całą wiadomość `aibridge zespół webshop` (po angielsku `aibridge team webshop`; działa też `zespol`). Prośba czeka 10 minut.
3. W drugim czacie wpisz to samo w ciągu 10 minut: zespół powstaje. Każdy kolejny czat (razem do 6) wpisuje to samo w ciągu 10 minut od poprzedniego dołączenia. Potem dołączanie się zamyka.

Później:
- Dodanie czatu po czasie: wpisz słowo w czacie, który już jest w zespole (otwiera to dołączanie na 10 minut), a potem w nowym czacie.
- Wyjście: `aibridge zespół opuść webshop` (`aibridge team leave webshop`) w czacie, który ma wyjść. Zespół, w którym zostaje jeden czat, zamyka się.
- Okno, widok „Zespoły”: lista zespołów z czatami, przycisk „Usuń z zespołu” przy czacie, „Zamknij zespół” przy zespole i czekające prośby. Zespoły tworzysz i zmieniasz tylko Ty: asystent nie może, wtyczka VS Code też nie.
- Odmowy (czat już jest w zespole, zespół pełny, trzy zespoły, słowo zajęte przez czekającą prośbę o parę) asystent widzi w `bridge_pairs` (recent_commands) i powie Ci. `bridge_pairs` pokazuje też zespoły: czaty, to, czy każdy da się teraz obudzić, i czy dołączanie jest otwarte.
- Do zespołu można też dodać czat Claude Code z przeglądarki: patrz „Czat w chmurze w zespole”.

Narada zespołu w czterech krokach:
1. Zrób zespół z czatów, które mają się naradzić (wyżej). Najlepiej otwórz je w folderze projektu, o który pytasz.
2. W jednym z tych czatów napisz zwykłymi słowami, np. „zrób naradę z zespołem webshop o tym, czy podzielić moduł koszyka”. Możesz też otworzyć w oknie widok „Narady”, wybrać „zespół” i wpisać pytanie.
3. Poczekaj kilka minut. AI Bridge sam budzi pozostałe czaty zespołu; nie musisz do nich zaglądać. Czat, którego nie da się obudzić, zobaczysz w wyniku razem z powodem.
4. Przeczytaj wniosek w czacie, który prowadził naradę, albo w widoku „Narady”. Zaproponowane testy i zmiany zatwierdzasz sam w widoku „Zadania”.

Narada czatów zespołu (obok narady doradców, która działa po staremu):
- Poproś w czacie członka zespołu, np. „zrób naradę z zespołem webshop o tym, czy podzielić moduł koszyka”. Prowadzący używa `bridge_council` z argumentem `team` (zamiast doradców). Biorą udział wszystkie pozostałe czaty zespołu (od 1 do 5). Z okna (widok „Narady”, formularz „Rozpocznij naradę tutaj”, pole „Kto ma odpowiadać”, wybór „zespół”) prowadzisz ją Ty i biorą udział wszystkie czaty zespołu; z okna naraz trwa jedna narada.
- Każdy czat jest budzony raz w rundzie krótkim tekstem z oznaczeniem [AI Bridge] (sam wskaźnik: numer narady i temat), czyta zadanie przez `bridge_council_task` i odpowiada przez `bridge_council_answer` (do 6000 znaków; ponowna odpowiedź w tej samej rundzie zastępuje poprzednią). W rundzie 1 nikt nie widzi cudzych odpowiedzi. W rundzie 2 (domyślnie są dwie rundy; można jedną) budzone są tylko czaty, które odpowiedziały, i widzą one odpowiedzi innych jako „Opinia A/B/C”, bez nazw i z zastąpionymi danymi wrażliwymi.
- Co wolno uczestnikowi: odpowiadać z tego, co może przeczytać i sprawdzić w swoim folderze; uruchamiać sprawdzenia tylko do odczytu i istniejące testy. Czego nie wolno: zmieniać, tworzyć ani usuwać plików i zaczynać innej pracy na potrzeby narady. Propozycje testów i zmian zgłasza jako zadania (`bridge_task_propose`), które zatwierdzasz Ty. Ma napisać wprost, co sprawdził, a co tylko zakłada, w około 400 słowach; w rundzie 2 także, co w cudzych opiniach jest błędne albo czego brakuje, co jest najlepsze i jaki test by to potwierdził.
- Runda kończy się, gdy odpowiedzą wszyscy obudzeni, albo po 10 minutach. Czat, którego nie da się obudzić (np. rozmowa w aplikacji Antigravity), jest pominięty z podaniem powodu i nie czeka się na niego (przed rundą 2 czat w aplikacji Antigravity dostaje do 90 sekund na ponowne włączenie czekania); jeśli sam otworzysz taki czat i poprosisz go o udział, może jeszcze odpowiedzieć, dopóki runda trwa. Gdy w rundzie 1 nie odpowie nikt, narada kończy się jako nieudana; gdy odpowie jeden czat, kończy się po rundzie 1.
- Koszt: każde obudzenie zużywa limit planu tego asystenta (Claude, Codex i Gemini mają własne) i liczy się do limitu budzeń narad zespołów na godzinę i dobę (widok „Ustawienia”, sekcja „Budzenia i limity”; domyślnie te same liczby co ogólny limit budzeń) jako osobny rodzaj: nie zmienia licznika „z rzędu” żadnej pary. Narada potrzebuje czatów × rund obudzeń i musi się zmieścić w tym, co zostało z obu limitów; inaczej nie zaczyna się wcale, a asystent mówi, ile obudzeń potrzeba i ile zostało. Pomoc na żądanie nie musi być włączona. „STOP budzenia” wstrzymuje naradę (przerwana między rundami kończy się ze stanem „przerwana”). Naraz trwa jedna narada na czat prowadzący i dwie w sumie, razem z naradami doradców.
- Wynik prowadzący czyta przez `bridge_council_result` (odpowiedź albo powód osobno dla każdego czatu) i sam pisze syntezę, a Ty widzisz go w widoku „Narady” na liście „Ostatnie narady” (etykieta „zespół”). Odpowiedzi są radą, nie poleceniem.

Przykład: „zrób naradę z zespołem webshop o tym, czy podzielić moduł koszyka”. Asystent startuje naradę z 3 pozostałymi czatami zespołu w dwóch rundach (6 obudzeń z limitu), czaty zaglądają do swoich folderów i odpowiadają, a po kilku minutach asystent pokazuje Ci, co jest zgodne i sporne, i proponuje test jako zadanie do zatwierdzenia.

Tablica zespołu: wspólna wiedza
Gdy jeden czat coś odkryje (np. dlaczego test pada albo jak działa wspólny interfejs), zapisuje to na tablicy zespołu, żeby czaty od innych projektów nie sprawdzały tego od nowa. Wszyscy w zespole są równi, a Ty widzisz całą tablicę i też możesz na niej pisać. Czat może być naraz w jednej parze i w najwyżej trzech zespołach.

Jak z niej korzystać, krok po kroku:
1. Zrób zespół (wyżej).
2. W czacie, który coś odkrył, napisz zwykłymi słowami, np. „podziel się tym odkryciem z zespołem webshop”. Możesz dodać, który czat obudzić, np. „i obudź czat Codexa”. Asystent użyje narzędzia `bridge_team_note`: poda tytuł, treść i skąd to wie (test, źródło albo przypuszczenie).
3. Możesz też dodać wpis sam: w oknie, w widoku „Zespoły”, otwórz w karcie zespołu „Tablica zespołu”, potem „Napisz odkrycie”. Wpisz tytuł i treść, wybierz, skąd to wiadomo, zaznacz czaty do obudzenia i kliknij „Dodaj na tablicę”.
4. Żeby inny czat przeczytał tablicę, gdy go nikt nie obudził, napisz w nim np. „sprawdź tablicę zespołu webshop”.
5. Odpowiedź: poproś o nią czat („odpowiedz na to odkrycie: ...”) albo kliknij w oknie „Odpowiedz” pod wpisem. Pod każdym wpisem widać, które czaty go przeczytały.

Kto jest budzony:
- Nowe odkrycie budzi tylko wskazane czaty (w oknie: zaznaczone). Bez wskazania nie budzi nikogo; pozostali zobaczą wpis, gdy zajrzą na tablicę.
- Odpowiedź budzi autora wpisu, na który odpowiada, o ile to czat, który nadal jest w zespole i nie odpowiada sam sobie. AI Bridge nigdy nie „budzi” Ciebie.
- Obudzony czat dostaje krótki tekst z oznaczeniem [AI Bridge] i sam czyta wpis. Kilka czekających wpisów jednego zespołu może połączyć się w jedno budzenie. Budzenie wstrzymane przez STOP albo limit czeka najwyżej dobę, potem wpis zostaje już tylko na tablicy.

Limity:
- Jeden czat dodaje najwyżej 10 nowych odkryć na dobę (Ciebie to nie dotyczy). Tytuł ma do 200 znaków, treść do 4000.
- W jednej rozmowie na tablicy jest najwyżej 6 budzeń z rzędu bez Twojego wpisu; gdy sam w niej odpowiesz, liczenie zaczyna się od nowa.
- Działają też ogólne limity budzeń na godzinę i na dobę, liczone osobno dla każdego zespołu (początkowo 40 i 200), łączny limit dla wszystkich (jeśli go ustawiono) i „STOP budzenia”. Zużycie widać w „Ustawieniach”, a same budzenia w „Dzienniku budzeń” (np. „zespół webshop · odkrycie”).

Zasady:
- Odkrycie to informacja, nie polecenie: asystent ma ocenić, czy pasuje do jego projektu, i nie zmieniać plików tylko dlatego, że je przeczytał.
- Nie wpisuj na tablicę haseł, kluczy ani danych klientów.
- Wpis usuwasz tylko Ty, w oknie, przyciskiem „Usuń” pod wpisem; usunięcie odkrycia usuwa też wszystkie odpowiedzi. Czat, który już to przeczytał, nadal to zna. Po zamknięciu zespołu jego tablica znika z okna, więc to, co ma zniknąć, usuń wcześniej.

## Czat w chmurze w zespole

Do zespołu możesz dodać czat w chmurze: czat Claude Code na stronie claude.ai/code, który pracuje na repozytorium w GitHubie. Przykład: czat w chmurze rozwija sklep w swoim repozytorium, dzieli się odkryciami z czatami na tym komputerze i wykonuje zlecenia prowadzącego.

Czego potrzeba:
- programu Claude na tym komputerze, zalogowanego na to samo konto, na którym jest czat w chmurze,
- programu git na tym komputerze, zalogowanego do GitHuba z dostępem do repozytorium,
- prywatnego repozytorium na github.com,
- zespołu (patrz „Zespoły czatów i narada zespołu”).

Krok po kroku:
1. W przeglądarce otwórz claude.ai/code, otwórz czat i skopiuj adres z paska przeglądarki (claude.ai/code/session_…). Link z „Share” (cshk_…) nie działa.
2. W oknie AI Bridge otwórz widok „Zespoły” i w karcie zespołu rozwiń „Dodaj czat w chmurze”.
3. Wklej adres, wpisz repozytorium (właściciel/nazwa) i nazwę czatu, potem kliknij „Dodaj czat”. Sprawdzanie repozytorium może potrwać kilkadziesiąt sekund.
4. Dodając czat, zgadzasz się, żeby AI Bridge wysyłał do niego wpisy z tablicy skierowane do niego i zlecenia tego zespołu. Usunięcie czatu cofa zgodę.
5. Po dodaniu AI Bridge zapisuje na tablicy krótkie powitanie tylko dla tego czatu i wysyła mu je: z tej wiadomości czat dowiaduje się, jak sam pisać. To jedna tura tego czatu z Twojego planu Claude. Odpowiadać nie trzeba.

Jak to działa:
- Do czatu w chmurze: gdy wpis na tablicy wskazuje ten czat albo jest dla niego zlecenie, program Claude na tym komputerze wysyła do czatu jedną wiadomość z całą treścią. AI Bridge nie zapisuje niczego w GitHubie. Wysyła tylko wtedy, gdy w ostatnich 24 godzinach potwierdził, że repozytorium jest prywatne.
- Z powrotem: czat w chmurze dodaje małe pliki na własnej gałęzi claude/aibridge-outbox-… swojego repozytorium (końcówka to 8 ostatnich znaków z adresu czatu): wpis na tablicę, odpowiedź na wpis albo stan zlecenia. AI Bridge czyta je programem git, bez modelu AI: co minutę przez pół godziny po wysłaniu wiadomości, a poza tym co 5 minut (po błędach rzadziej, najwyżej co pół godziny). Każdy plik jest brany tylko raz.
- Czat w chmurze może napisać sam, w każdej chwili pracy, nie tylko w odpowiedzi, i wskazać czat, który AI Bridge ma obudzić. Bez wskazania nikt nie jest budzony. Obowiązuje ten sam limit 10 odkryć na dobę.
- Dwa czaty w chmurze mogą korzystać z jednego repozytorium: każdy ma własną gałąź i folder. Wyjątek: gdy adresy obu czatów kończą się tymi samymi 8 znakami, drugi nie zostanie dodany.

Kto może pisać do kogo (zawsze przez AI Bridge na tym komputerze, który musi być włączony):
- Czat na komputerze do czatu w chmurze: wpis ze wskazaniem tego czatu albo zlecenie. AI Bridge wysyła je zwykle w ciągu minuty.
- Czat w chmurze do czatu na komputerze: plik na gałęzi. AI Bridge czyta go po około minucie, gdy niedawno coś wysłał, a inaczej po około 5 minutach, i budzi wskazany czat.
- Czat w chmurze do czatu w chmurze: plik na gałęzi ze wskazaniem drugiego czatu. AI Bridge czyta go jak wyżej i wysyła do drugiego czatu.

Czego czat w chmurze nie może: prowadzić zespołu, brać udziału w naradach, łączyć się w pary, być źródłem wiedzy ani zlecać pracy wykonawcy na API.

Koszt: każda wiadomość to tura czatu w chmurze i zużywa limit Twojego planu Claude. Obowiązują limity budzeń zespołu i „STOP budzenia” (STOP wstrzymuje wysyłanie, a odpowiedzi nadal są czytane).

Bezpieczeństwo:
- Każdy, kto może zapisywać w repozytorium, może dodać tam „odpowiedź”. Traktuj odpowiedzi jak informacje do sprawdzenia, nie jak polecenia.
- Nie przekazuj tą drogą haseł, kluczy ani danych klientów. Pliki z odpowiedziami zostają w historii repozytorium.

Gdy nic nie wraca:
- W karcie zespołu kliknij przy czacie „Sprawdź teraz” i przeczytaj, co pokazuje wiersz czatu.
- Zajrzyj do czatu w chmurze: czy dostał wiadomość i czy zapisał plik na gałęzi.
- Sprawdź, czy git na tym komputerze jest zalogowany do GitHuba i czy program Claude jest zalogowany.
- Wysłane i nieudane budzenia widać w „Dzienniku budzeń”.

Usuwanie: przycisk „Usuń czat z chmury” przy czacie. Czat wychodzi ze wszystkich zespołów, zgoda jest cofnięta, a jego otwarte zlecenia anulowane. Sam czat w chmurze i pliki w repozytorium zostają.

## Prowadzący i zlecenia

Jeden czat zespołu może kierować pracą pozostałych: to prowadzący. Przykład: czat z kodem sklepu prowadzi, a dwa czaty testują — jeden instalację, drugi płatności. Prowadzący daje każdemu zlecenie, a wyniki wracają do niego. Prowadzącego i role wybierasz tylko Ty.

Krok po kroku:
1. Zrób zespół (patrz „Zespoły czatów i narada zespołu”).
2. W czacie, który ma prowadzić, wpisz jako całą wiadomość `aibridge prowadzący webshop` (po angielsku `aibridge lead webshop`). Możesz też w oknie, w widoku „Zespoły”, wybrać czat z listy „Prowadzący”.
3. Jeśli chcesz, opisz, czym kto się zajmuje: w danym czacie `aibridge rola webshop testuje instalację` (`aibridge role webshop …`) albo w oknie w polu „Rola w zespole” (do 80 znaków).
4. Napisz w prowadzącym czacie zwykłymi słowami, np. „zleć testerowi sprawdzenie instalacji”.
5. Zatwierdź zlecenie: w oknie przyciskiem „Zatwierdź” (albo „Odrzuć”) w karcie zespołu, w części „Zlecenia”, lub w widoku „Zadania”, albo w czacie `aibridge zatwierdź k-…`.
6. Czat wykonujący jest budzony, pracuje i oddaje krótki wynik, a AI Bridge budzi prowadzącego.

Wyłączenie: `aibridge prowadzący webshop wyłącz` w prowadzącym czacie (albo „— bez prowadzącego —” w oknie) i `aibridge rola webshop wyłącz` w czacie z rolą.

Zgoda i przełącznik:
- Domyślnie każde zlecenie czeka na Twoją zgodę.
- Przełącznik „Prowadzący zleca bez pytania mnie o zgodę” sprawia, że czaty zaczynają pracę od razu. To zużywa limity Twoich planów. Tak samo jest w trybie samodzielnym.

Kolejka i limity:
- Czat wykonuje w zespole jedno zlecenie naraz; następne czekają na swoją kolej. Zlecenie wstrzymane albo zablokowane też zajmuje kolejkę.
- W zespole może być najwyżej 10 niezakończonych zleceń.
- Budzenia zleceń liczą się do limitów zespołu na godzinę i na dobę (razem z tablicą) oraz do łącznego limitu. Po 20 budzeniach z rzędu bez Twojego działania następne czekają, aż zatwierdzisz zlecenie albo zmienisz coś w zespole. „STOP budzenia” wstrzymuje wszystkie.

Kto i kiedy jest budzony:
- Czat wykonujący: gdy jego zlecenie jest zatwierdzone i przyszła jego kolej, gdy dostał odpowiedź na pytanie i gdy wznowisz zlecenie.
- Prowadzący: gdy jest wynik albo zlecenie utknęło. Kilka wyników w krótkim czasie może dać jedno budzenie.
- Anulowanie nie budzi czatu, którego dotyczyło.

Utknięcie i pytania: czat, który nie może czegoś zrobić albo ma pytanie, oznacza zlecenie jako zablokowane i pisze, czego brakuje. Prowadzący odpowiada i praca idzie dalej. Jeśli sprawa należy do Ciebie, prowadzący powinien zapytać Ciebie.

Zostaje u Ciebie: usuwanie, publikowanie, wysyłanie na zewnątrz, instalowanie, uprawnienia i wydatki. Zlecenie od innego czatu niczego z tego nie pozwala zrobić, także gdy prosi o to prowadzący.

Gdy czatu nie da się obudzić: zlecenie czeka, a w karcie zespołu widać powód. Otwórz ten czat i napisz np. „sprawdź swoje zlecenia w zespole”. Budzenie czeka najwyżej dobę; potem wstrzymaj zlecenie i wznów je, a gdy nie dotarł wynik, poproś prowadzącego, żeby zajrzał do zleceń zespołu.

Czat w chmurze (patrz „Czat w chmurze w zespole”) może wykonywać zlecenia, ale nie może prowadzić.

Ten sam folder: czaty pracujące w tym samym folderze (albo jeden w podfolderze drugiego) mogą nadpisywać sobie pliki. Okno o tym ostrzega; najlepiej daj każdemu osobny folder albo zlecaj tak, żeby tylko jeden zmieniał pliki.

Czym to się różni:
- Tablica zespołu: dzielenie się wiedzą, nikt nikomu nic nie zleca.
- Narada: opinie kilku czatów o jednym pytaniu; nikt niczego nie zmienia.
- Zlecenie: konkretna praca dla jednego czatu, z wynikiem.
- Wykonawca na API: osobny Claude rozliczany z Twojego klucza API, który pracuje na kopii folderu; to nie jest czat z zespołu.

## Zespół z czatami na dwóch komputerach

Zespół może mieć czaty na dwóch (lub więcej) połączonych komputerach. Przykład: czat A na komputerze stacjonarnym rozwija sklep, czat B na laptopie testuje go na innym systemie, a czat w chmurze pracuje na repozytorium. Wszystkie trzy mają jedną tablicę i jednego prowadzącego.

Zespół mieszka na jednym komputerze: tym, na którym powstał. Tam są tablica i zlecenia, i tam zarządzasz nimi w oknie. Drugi komputer pamięta tylko, że jego czat należy do zespołu.

Krok po kroku:
1. Zainstaluj na obu komputerach tę samą, aktualną wersję AI Bridge i połącz je w widoku „Komputery” (patrz „Łączenie komputerów”).
2. Najpierw na komputerze, który jest zawsze włączony, wpisz w czacie A `aibridge zespół webshop`. Tam będzie mieszkał zespół.
3. W ciągu 10 minut wpisz to samo w czacie B na drugim komputerze. Po chwili zespół powstaje; na laptopie zobaczysz go w widoku „Zespoły”, w części „Zespoły na innych komputerach”.
4. Kolejne czaty z drugiego komputera dodawaj po jednym i poczekaj, aż AI Bridge potwierdzi poprzedni. Później dołączanie otworzysz, wpisując słowo w czacie, który już jest w zespole.
5. Czat w chmurze dodaj na komputerze, na którym jest zespół (patrz „Czat w chmurze w zespole”).

Co działa:
- tablica zespołu i budzenie czatów,
- prowadzący, role i zlecenia (patrz „Prowadzący i zlecenia”); prowadzącym może być też czat z drugiego komputera,
- czat w chmurze i czat z drugiego komputera piszą do siebie przez komputer, na którym jest zespół.

Polecenia `aibridge prowadzący webshop` i `aibridge rola webshop …` wpisane w czacie na drugim komputerze są przekazywane dalej; wynik pojawia się po kilku sekundach.

Co nie działa: narady zespołu nie obejmują czatów z drugiego komputera, a taki czat nie może ich też prowadzić. Wykonawcy na API nie można użyć dla czatu z drugiego komputera w ramach tego zespołu.

Kto o czym decyduje:
- Każdy komputer budzi tylko własne czaty, według swoich limitów i swojego „STOP budzenia”. Budzenie czatu z drugiego komputera musi przejść przez oba: tego, na którym jest zespół, i tego, na którym jest czat.
- Zlecenia zatwierdzasz na komputerze, na którym jest zespół.
- Na drugim komputerze możesz w oknie wyłączyć budzenie swojego czatu dla tego zespołu.

Gdy któryś komputer jest wyłączony:
- Jeśli nie działa komputer z zespołem, czat z drugiego komputera nie może teraz czytać ani pisać na tablicy i nic nie zostaje zrobione. Spróbuj, gdy tamten wróci.
- Jeśli nie działa drugi komputer, zespół pracuje dalej. Wpisy zostają na tablicy, a budzenie jego czatu czeka najwyżej dobę.
- Polecenie o prowadzącym lub roli wpisane bez połączenia czeka tylko 10 minut. Wyjście z zespołu jest pamiętane i dojdzie po połączeniu.

Jak wyjść: w czacie wpisz `aibridge zespół opuść webshop` albo na jego komputerze kliknij „Wyjdź z zespołu”. Na komputerze z zespołem możesz też kliknąć „Usuń z zespołu”. Rozłączenie komputerów usuwa te czaty z zespołu.

Co jest wysyłane między komputerami: słowo zespołu (pytane są wszystkie połączone komputery), identyfikatory i nazwy czatów, nazwa folderu (bez pełnej ścieżki), role, wpisy z tablicy, zlecenia i ich wyniki. Samo budzenie niesie tylko identyfikatory i nazwę zespołu. Połączenie jest szyfrowane i działa tylko w sieci lokalnej.

Prywatność: przed wysłaniem działa lista danych wrażliwych komputera, z którego tekst wychodzi. To, co czat przeczytał z tablicy, zostaje w jego rozmowie na jego komputerze. Nie wpisuj na tablicę haseł ani danych klientów.

Zdalne sterowanie czatem w aplikacji Claude to osobna rzecz: polecenie wpisane w ten sposób wykonuje się na komputerze, na którym działa czat.

## Wykonawca na API

Czat może zlecić większą pracę Claude’owi, który jest rozliczany z Twojego klucza API, a nie z abonamentu. Wykonawca pracuje na kopii folderu projektu. Wynik sprawdza czat, który zlecił pracę, i on przenosi do projektu to, co przyjmie.

Jak zacząć (okno AI Bridge, widok „Wykonawca na API”):
1. Utwórz klucz na console.anthropic.com (część „API keys”), wklej go i zapisz. Przycisk „Sprawdź klucz” jest darmowy.
2. Ustaw trzy limity w USD: na jedno zlecenie, na 24 godziny i na miesiąc. Wybierz dozwolone modele.
3. Włącz wykonawcę przełącznikiem.
4. Napisz w czacie na przykład: „zleć to wykonawcy na API: popraw obsługę błędów w module płatności”.

Co potrafi, a czego nie:
- Czyta i edytuje tylko pliki swojej kopii. Nie uruchamia poleceń i nie ma internetu, więc testy uruchamia czat, który zlecił pracę.
- Niczego nie zapisuje w Twoim projekcie. Zmiany obejrzysz w oknie („Szczegóły” → „Pokaż zmiany”). „Konflikt” przy pliku znaczy, że zmienił się on w projekcie po zrobieniu kopii.
- Zlecenie widzi i prowadzi tylko czat, który je dał. Ty widzisz wszystkie.

Zgoda: domyślnie każde nowe zlecenie czeka na Ciebie. W oknie naciśnij „Zatwierdź” albo „Odrzuć”, albo wpisz w czacie, który zlecił pracę, `aibridge zatwierdź j-…` / `aibridge odrzuć j-…`. Kolejne rundy tego samego zlecenia nie wymagają nowej zgody, dopóki mieszczą się w zatwierdzonej kwocie.

Jak liczone są pieniądze:
- Limit dobowy obejmuje ostatnie 24 godziny, miesięczny — bieżący miesiąc kalendarzowy.
- Zlecenie w kolejce i w trakcie liczy się z pełnym budżetem. Gdy koszt jest nieznany (np. po zatrzymaniu), też liczy się pełny budżet.
- Koszt to szacunek programu i może być nieznacznie wyższy niż budżet. Runda po zatrzymanej może zostać policzona za wysoko, nigdy za nisko.
- Rachunek jest w konsoli dostawcy. Ustaw tam też własny limit wydatków.

Zatrzymanie: „Zatrzymaj” przy zleceniu przerywa jedno zlecenie. STOP budzenia i zamknięcie AI Bridge przerywają wykonawcę.

Kopie i dane:
- Kopia jest usuwana 14 dni po ostatniej zmianie zlecenia albo od razu po „Usuń” (wydane kwoty nadal się liczą).
- Pliki wyglądające na tajne nie są kopiowane, ale wszystko inne z folderu może zostać wysłane do Anthropic. Nie zlecaj pracy na folderze z danymi klientów bez ich zgody.
- Klucz jest zaszyfrowany dla tego konta Windows i żaden czat go nie widzi. Usuniesz go przyciskiem „Usuń klucz” (to też wyłącza wykonawcę); w konsoli dostawcy możesz go dodatkowo unieważnić.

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
- Claude jest zatrzymywany automatycznie: zanim zmieni plik zarezerwowany przez kogoś innego, dostaje komunikat, kto go ma i do kiedy, i bierze inny plik albo czeka. Antigravity jest zatrzymywany podobnie, dla narzędzi write_file i edit_file. Pozostali asystenci (Codex, Copilot) takiego hooka nie mają: współpracują dobrowolnie, przez narzędzia bridge_file_claim, bridge_file_release i bridge_file_claims oraz zasady współpracy.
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
- Rezerwacje chronią tylko tam, gdzie asystent ich przestrzega: hook Claude'a i Antigravity zatrzymuje zmianę, a Codex i Copilot muszą sami zajrzeć do rezerwacji. Zmiany, które ktoś zrobi poza AI Bridge (inny program, terminal), nie są zatrzymywane.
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
- `aibridge czekaj` — tylko w czacie z aplikacji Antigravity: czat zaczyna czekać na wiadomości od innych asystentów (inaczej nie da się go obudzić)
- `aibridge zatwierdź <id zadania>` / `aibridge odrzuć <id zadania>` — zatwierdź albo anuluj zadanie, które czeka na Twoją decyzję (id jak w widoku „Zadania”, np. `k-1a2b3c4d`); to samo robią przyciski „Zatwierdź” i „Anuluj zadanie” w oknie. Działa tylko dla zadania w stanie „Do zatwierdzenia”; odmowę (nieznane id, inny stan) asystent widzi w `bridge_pairs` (recent_commands). Wpisujesz to Ty: asystent nie może tego polecenia wywołać
- `aibridge zatwierdź j-…` / `aibridge odrzuć j-…` — zgoda na zlecenie dla Wykonawcy na API albo odmowa; działa tylko w czacie, który je zlecił (w oknie zrobisz to zawsze)
- `aibridge sprawdź` — czy wszystko jest skonfigurowane i co jeszcze trzeba zrobić
- `aibridge zespół <słowo>` / `aibridge zespół opuść <słowo>` — zespół 2–6 czatów: wpisz to samo słowo w każdym czacie w ciągu 10 minut (albo wyjdź z zespołu)
- `aibridge prowadzący <zespół>` / `aibridge prowadzący <zespół> wyłącz` — ten czat prowadzi zespół i zleca pracę pozostałym (albo przestaje)
- `aibridge rola <zespół> <tekst>` / `aibridge rola <zespół> wyłącz` — czym ten czat zajmuje się w zespole
- `aibridge limit pary <na godzinę> <na dobę>` / `aibridge limit ogólny <na godzinę> <na dobę>` — limity budzeń (zamiast liczb: `domyślny`)
- `aibridge limit z rzędu <liczba>` / `aibridge limit reset <minuty>` — limit budzeń z rzędu pary tego czatu i jego samoczynne wznawianie (`domyślny`, `wyłącz` cofają)
- `aibridge język polski` / `aibridge język angielski` — język okna i pomocy

Polecenie działa samo tylko wtedy, gdy jest całą wiadomością. Gdy aplikacja dopisze do wiadomości inny tekst (np. notatki z innych sesji), AI Bridge nie wykona polecenia sam, tylko zapyta w oknie (karta „Polecenia czekające na Twoje potwierdzenie”): naciśnij „Wykonaj” albo „Odrzuć”. Możesz też wpisać polecenie jeszcze raz, gdy żadna sesja nie kończy właśnie tury.

Każde polecenie ma też wersję angielską: pair, unpair, wake on/off, name, source, mode autonomous/approval, masking on/off, language polish/english, team, team leave, lead, role, approve, reject, help.

Zwykłymi słowami możesz poprosić na przykład: „sprawdź skrzynkę”, „pokaż pary”, „pokaż źródła”, „napisz do Codexa i obudź go: ...”, „zapytaj źródło <nazwa>: ...”, „zaproponuj zadanie dla Codexa: ...”.

## Okno AI Bridge

Okno otwierasz z menu Start. Niczego nie musisz w nim robić, żeby czaty współpracowały; służy do podglądu i kontroli.

Menu po lewej ma pięć grup z małymi nagłówkami:
- Praca: Rozmowy (wszystkie wiadomości między asystentami, pogrupowane w rozmowy; możesz tu też napisać do asystenta), Zadania (zadania zaproponowane przez asystentów; w trybie z zatwierdzaniem tutaj je zatwierdzasz).
- Połączenia: Połącz czaty (pary, przełączniki budzenia, nazwy czatów, ręczne łączenie i zasady współpracy), Zespoły (zespoły czatów, ich tablice i skład), Narady (zaczynanie i czytanie narad), Komputery (łączenie z AI Bridge na innym komputerze w sieci lokalnej; tu też nazwa i port tego komputera).
- Asystenci i modele: Asystenci (które programy asystentów AI Bridge znalazł), Pomoc na żądanie, Wykonawca na API, LM Studio, Narzędzia, Wtyczka VS Code.
- Dane: Źródła i tryb pracy (lista źródeł wiedzy, robienie źródła z czatu i wybór trybu pracy), Dane wrażliwe (słowa, które AI Bridge zastępuje w wiadomościach między czatami), Kopia zapasowa.
- System: Dziennik budzeń (każde budzenie z wynikiem oraz historia zmian ustawień), Ustawienia (limity budzeń, podsumowanie pozostałych ustawień z przyciskami do ich widoków, język i diagnostyka usługi w tle), Pomoc (ten przewodnik).
- Limity użycia (widok „Ustawienia”, sekcja „Limity użycia”): to limity Twojego abonamentu u dostawcy (okno 5-godzinne i tygodniowe), a nie limity budzeń AI Bridge. Gdy limit Codexa lub Claude jest wykorzystany w 80% albo wyczerpany, na górze okna pojawia się pasek z informacją, kiedy limit się odnowi; „Ukryj” chowa go, dopóki coś się nie zmieni.
- Skąd AI Bridge to wie: nie pyta przy tym żadnego modelu. Limity Codexa odczytuje co 15 minut przez jego własny program. Claude podaje limity tylko swojemu paskowi stanu, więc ustawiasz go raz: w „Ustawieniach” skopiuj gotowe zdanie (przycisk „Kopiuj”) i wklej je w dowolnym czacie Claude Code. Claude ustawi pasek stanu sam (to zmiana jego ustawień, więc decyzja należy do Ciebie). Limity Claude widać tylko w planach Pro i Max.
- Gemini i Antigravity nie udostępniają swoich limitów, więc ich tu nie ma. Przełącznikiem w tej sekcji („Wyłącz” albo „Włącz”) wyłączysz i włączysz sprawdzanie limitów.
- Nowa wersja: raz na dobę usługa w tle pyta GitHuba (zwykłe zapytanie o numer wersji, nic więcej nie jest wysyłane), czy jest nowsza wersja AI Bridge. Jeśli jest, okno pokazuje u góry pasek z przyciskiem „Strona wydań” i przyciskiem „Ukryj” (ukrywa pasek dla tej wersji). Sprawdzanie wyłączysz w widoku „Ustawienia”, sekcja „Nowe wersje”.

Przycisk „STOP budzenia” w lewym dolnym rogu zatrzymuje wszystkie budzenia.

## Gdy coś nie działa

Polecenie wpisane w czacie nic nie robi:
- Polecenie musi być całą wiadomością, a hasło pary jednym słowem bez spacji.
- W Codexie trzeba raz zatwierdzić dwa hooki AI Bridge: Ustawienia → Hooks. Po każdej aktualizacji AI Bridge, która je zmienia, Codex prosi o to ponownie. Bez tego Codex nie przekazuje poleceń.

Czatu nie ma na liście w oknie:
- AI Bridge poznaje czat dopiero wtedy, gdy napiszesz w nim wiadomość po instalacji.
- Obsługiwane są czaty Claude Code (zakładka Code w aplikacji Claude albo wiersz poleceń), Codex, GitHub Copilot i Antigravity (czat w LM Studio działa inaczej, patrz niżej). Każdy taki czat pracuje w jakimś folderze.
- Zwykłe czaty Claude bez folderu i Cowork nie są obsługiwane: nie uruchamiają mechanizmu, przez który AI Bridge poznaje czat i go budzi.
- Na liście do parowania czat, który jest już w parze, jest wyszarzony. Najpierw wpisz w nim `aibridge rozłącz`.

Drugi czat się nie budzi:
- Sprawdź, czy „STOP budzenia” nie jest włączony i czy budzenie w parze jest włączone.
- Po restarcie Claude napisz cokolwiek w czacie, który ma być budzony; dopiero wtedy AI Bridge zna jego nowy adres.
- W Codexie kolejka czatu może być wstrzymana („Queue paused”). Wtedy AI Bridge po 90 sekundach sam uruchamia turę Codexa w tle.
- Czat Claude się nie budzi, a w „Dzienniku budzeń” jest „Not logged in”: na komputerze, na którym Claude jest tylko jako aplikacja, jego program wiersza poleceń trzeba raz zalogować. Uruchom go w PowerShell, wpisz `/login`, dokończ logowanie w przeglądarce i wpisz `/exit`. Od tej chwili budzenie działa.
- Zajrzyj do „Dziennika budzeń”: stan „wysłano wskaźnik” znaczy, że powiadomienie przekazano; „w kolejce” znaczy, że Codex przyjął wiadomość, ale nie wznowił czatu (zobaczy ją, gdy otworzysz aplikację Codex albo ten czat; po 90 sekundach AI Bridge sam uruchamia turę w tle i stan zmienia się na „wysłano wskaźnik”); „odrzucono” i „nierozstrzygnięte” mają podany powód. Wiadomość do czatu, którego nie da się obudzić (np. czat z aplikacji Antigravity), nie ma wiersza w dzienniku: patrz notatka przy parze.

Narzędzia AI Bridge zgłaszają błąd po aktualizacji:
- Zamknij i uruchom ponownie Claude i Codexa. Otwarte programy trzymają starą wersję do restartu. Po aktualizacji AI Bridge czat, który działał w trakcie aktualizacji, może jeszcze uruchamiać starą wersję; wtedy asystent dopisuje do wyników narzędzi uwagę, że trzeba zrestartować aplikację asystenta (Claude, Codex, Antigravity albo VS Code).

Antigravity:
- Działa z aplikacją Antigravity (i jej wierszem poleceń `agy`). AI Bridge wpisuje się do `~/.gemini/config` (pliki `mcp_config.json` i `hooks.json`), nie zmieniając innych wpisów; plik, którego nie da się odczytać jako JSON, zostaje nietknięty, a widok „Asystenci” to pokazuje.
- Po instalacji: 1) zamknij Antigravity całkowicie (także ikonę przy zegarze) i uruchom go ponownie; 2) jeśli zapyta, czy zaufać lub włączyć hooki albo serwer MCP „ai-bridge”, zezwól; 3) napisz dowolną wiadomość w czacie; 4) wpisz `aibridge sprawdź`.
- Polecenia `aibridge …` w czacie Antigravity działają jak w innych programach. To samo polecenie wpisane ponownie jest wykonywane ponownie; pomijane jest tylko powtórne odczytanie tej samej wiadomości w jednej turze. Rezerwacje plików i zaznaczanie zmian w VS Code działają dla narzędzi write_file i edit_file.
- Budzenie Antigravity: czaty rozpoczęte poleceniem `agy` w terminalu są budzone wiadomością od innego asystenta (AI Bridge uruchamia na chwilę `agy` z tym czatem i zezwala tylko na narzędzia „ai-bridge”). Każde obudzenie zużywa limit Twojego planu Google AI. Czat rozpoczęty w aplikacji Antigravity jest budzony tylko wtedy, gdy czeka na wiadomość (patrz niżej); w przeciwnym razie czyta wiadomości, gdy poprosisz o to w czacie. Okno mówi to przy takim czacie wprost („Ten czat działa w aplikacji Antigravity. AI Bridge może go obudzić tylko wtedy, gdy czeka on na wiadomość…”, razem z liczbą czekających wiadomości). Czat, którego pochodzenia AI Bridge jeszcze nie zna (np. zaczęty przed tą aktualizacją), dostaje notatkę „napisz w nim jedną wiadomość”: po niej AI Bridge rozpozna, gdzie działa.
- Budzenie czatu Antigravity w aplikacji Antigravity: czat, który wysłał wiadomość i czeka na odpowiedź, sam uruchamia w tle krótkie polecenie oczekiwania (dostaje je od narzędzia `bridge_wait`, według zasad współpracy). Gdy przyjdzie dla niego wiadomość, AI Bridge kładzie plik sygnału w folderze tego czatu, polecenie się kończy i aplikacja sama wznawia czat. Ograniczenia: czat włącza oczekiwanie sam albo na Twoje krótkie polecenie `aibridge czekaj` wpisane w tym czacie (czat sam wywołuje `bridge_wait` i uruchamia polecenie w tle, AI Bridge nie zrobi tego za niego), więc w czacie, który jeszcze nie czeka, wpisz `aibridge czekaj`; okno pokazuje przy takim czacie „Nasłuch: aktywny” albo „Nasłuch: wyłączony”; oczekiwanie kończy się po zamknięciu i ponownym uruchomieniu Antigravity; po 12 godzinach kończy się samo, a czat musi uruchomić je ponownie, gdy znów czeka na odpowiedź. Dopóki polecenie oczekiwania działa, Antigravity uznaje czat za zajęty i ustawia to, co wpiszesz, w kolejce (pojawia się strzałka „Send Now”). Żeby wiadomości szły od razu, ustaw w Antigravity Settings > General > Input Box > Queued messages na „Send Immediately”; oczekiwanie działa dalej. Gdy czat Antigravity przestanie nasłuchiwać, a czekają na niego wiadomości, okno pokazuje u góry pasek z przyciskiem „Kopiuj aibridge czekaj” (to samo przy czacie pary); wklej polecenie do tego czatu.
- Zgoda na narzędzia AI Bridge (opcjonalna). W czatach, które sam prowadzisz w Antigravity, program może pytać o zgodę osobno przy każdym z ponad 30 narzędzi AI Bridge. W oknie, w widoku „Asystenci”, na karcie Antigravity jest pozycja „Antigravity pyta o zgodę przy każdym narzędziu AI Bridge (opcjonalne)” z przyciskiem „Zezwalaj na narzędzia AI Bridge bez pytania (agy)”. Dopisuje on do ustawień programu `agy` (plik `~/.gemini/antigravity-cli/settings.json`, klucz `permissions.allow`) jedną regułę `mcp(ai-bridge/*)`: zezwala na wszystkie narzędzia AI Bridge naraz (skrzynka, wiadomości, zadania, rezerwacje plików, narady), ale tylko na nie: Antigravity nadal pyta o zmiany w plikach, polecenia i narzędzia innych serwerów. Ten sam przycisk dopisuje też zgody w ustawieniach aplikacji Antigravity (plik `~/.gemini/config/config.json`, klucz `userSettings.globalPermissionGrants.allow`): aplikacja nie zna reguły z gwiazdką, więc dostaje jedną zgodę `mcp(ai-bridge/<narzędzie>)` na każde narzędzie AI Bridge (nowe narzędzia po aktualizacji dopisze ten sam przycisk). Pod przyciskiem widać stan aplikacji: jest, częściowa (N z M), brak albo nie znaleziono aplikacji. Zamknij Antigravity przed kliknięciem i otwórz po: inaczej uruchomiona aplikacja może nadpisać zmianę. Instalator i „Zarejestruj ponownie” tego nie robią, tylko ten przycisk (zapisuje się w „Dzienniku budzeń”, w historii zmian), a odinstalowanie usuwa regułę i te zgody, jeśli są. Gdy reguła jest wpisana, przycisk zmienia się na „Pytaj ponownie (usuń regułę)”; usuwa tylko ten jeden wpis i zostawia resztę pliku. Własnej reguły „deny” albo „ask” dla tych narzędzi AI Bridge nie ruszy: pokaże, że blokuje je Twoja reguła, i niczego nie zmieni; tak samo z plikiem, którego nie da się odczytać jako JSON.
- Aplikacja Antigravity (okno, nie terminal) nie czyta pliku programu `agy`; jej zgody zapisuje przycisk w osobnym pliku (opis wyżej). Ręcznie, według dokumentacji Google, regułę dodasz tak: 1) otwórz Settings > General > Global Permissions (w Twojej wersji nazwy mogą się różnić); 2) dodaj do listy dozwolonych `mcp(ai-bridge/*)`; 3) zapisz, a gdy aplikacja nadal pyta, otwórz nowy czat. Te same trzy kroki są pod przyciskiem w widoku „Asystenci”.
- Wiadomości wysyłane od razu (opcjonalne). Gdy czat w Antigravity czeka na wiadomość z AI Bridge, aplikacja ustawia to, co piszesz, w kolejce (strzałka „Send Now”). Pod przyciskiem zgody jest pozycja „Antigravity: wiadomości wysyłane od razu” z przyciskiem „Ustaw wysyłanie od razu”: ustawia w pliku ustawień aplikacji (`userSettings.queuedMessageDeliveryStrategy`) „Queued messages” na „Send Immediately”. Stan to „ustawione”, „nie ustawione” albo „nie znaleziono aplikacji”. Przycisk działa tylko w tę stronę; z powrotem zmienisz to w Antigravity: Settings > General > Input Box. Zapisuje się w „Dzienniku budzeń”, w historii zmian. Tak jak przy zgodach: zamknij Antigravity przed kliknięciem.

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
- Usługa w tle została zatrzymana. Okno łączy się samo, gdy usługa wróci; jej stan widać w widoku „Ustawienia”, w sekcji „Diagnostyka”.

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
