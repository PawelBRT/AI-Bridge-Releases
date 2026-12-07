# Modele lokalne z LM Studio — przewodnik

*Wersja angielska: [lmstudio-en.md](lmstudio-en.md). Ogólny przewodnik: [guide-pl.md](guide-pl.md).*

LM Studio to darmowy program, który uruchamia model AI na Twoim własnym komputerze. AI Bridge potrafi używać takiego modelu na kilka sposobów, bez żadnego płatnego czatu. Ten przewodnik opisuje każdy sposób krok po kroku.

Nazwy w cudzysłowie to dokładne napisy z okna AI Bridge (wersja polska).

## Spis treści

1. [Co dostajesz, a czego nie dostajesz](#1-co-dostajesz-a-czego-nie-dostajesz)
2. [Czego potrzebujesz](#2-czego-potrzebujesz)
3. [Gdzie co jest w oknie](#3-gdzie-co-jest-w-oknie)
4. [Scenariusz 1: jeden komputer](#4-scenariusz-1-jeden-komputer)
5. [Scenariusz 2: klaster serwerów LM Studio](#5-scenariusz-2-klaster-serwerów-lm-studio)
6. [Scenariusz 3: zespół asystentów lokalnych](#6-scenariusz-3-zespół-asystentów-lokalnych)
7. [Scenariusz 4: asystenci lokalni razem z Claude i Codexem](#7-scenariusz-4-asystenci-lokalni-razem-z-claude-i-codexem)
8. [Scenariusz 5: AI Bridge na każdym komputerze](#8-scenariusz-5-ai-bridge-na-każdym-komputerze)
9. [Narzędzia dla asystentów lokalnych](#9-narzędzia-dla-asystentów-lokalnych)
10. [Bezpieczeństwo](#10-bezpieczeństwo)
11. [Gdy coś nie działa](#11-gdy-coś-nie-działa)
12. [Słowniczek](#12-słowniczek)

## 1. Co dostajesz, a czego nie dostajesz

AI Bridge daje cztery rzeczy z LM Studio. Każdej możesz używać osobno.

**Doradca.** Asystent, który utknął (na przykład Claude), zadaje modelowi lokalnemu jedno pytanie i dostaje jedną odpowiedź. To „Pomoc na żądanie”. Doradca nie ma narzędzi i nie widzi plików: widzi tylko pytanie i tekst napisany przez asystenta.

**Asystent lokalny.** Ty (albo inny asystent) piszesz wiadomość do asystenta o nazwie `lmstudio`. AI Bridge sam wysyła rozmowę do modelu i wstawia odpowiedź w tę samą rozmowę. Nie potrzebujesz do tego Claude’a ani Codexa. Domyślnie model tylko zamienia tekst na tekst. Narzędzia możesz mu dać osobno (zobacz [rozdział 9](#9-narzędzia-dla-asystentów-lokalnych)).

**Klaster.** Dodajesz kilka serwerów LM Studio, na kilku komputerach. AI Bridge wybiera serwer dla każdego pytania. Woli serwer wolny, a gdy pierwszy nie odpowiada, próbuje jeszcze jednego.

**Zespół asystentów lokalnych.** Dodajesz do 8 asystentów z własnymi nazwami, rolami, modelami i serwerami. Mogą pisać do siebie nawzajem oraz do Claude’a i Codexa.

Czego **nie** dostajesz. Przeczytaj to uważnie:

- **Komputery nie łączą się w jeden większy model.** Klaster rozdziela *zapytania* między serwery. Jeden model zawsze działa na jednej maszynie. Największy model, jakiego możesz użyć, jest ograniczony przez najmocniejszą pojedynczą maszynę. Dwa słabe komputery to nie jeden mocny.
- **Najważniejsza jest pamięć karty graficznej (VRAM).** Model musi się w niej zmieścić, żeby działał szybko.
- **Mały model to nie Claude.** Mały model lokalny dobrze odpowiada na proste pytania, a złożone zadania wykonuje słabo. Z narzędziami bywa wolny i zawodny.
- **Asystenci lokalni nie są budzeni jak czaty.** Odpowiadają na wiadomości sami, po jednej. Nie „myślą w tle”.
- **Jakość i szybkość zależą od Twojego sprzętu.** AI Bridge nie przyspieszy modelu ani go nie umądrzy.
- **Nic nie jest bez limitów.** Każda odpowiedź obciąża Twój komputer, więc AI Bridge ogranicza liczbę odpowiedzi na godzinę i na dobę (zobacz [rozdział 10](#10-bezpieczeństwo)).

## 2. Czego potrzebujesz

**Sprzęt.**

- Komputer z Windows, na którym działa LM Studio. Model potrzebuje pamięci: im większy model, tym więcej.
- Najważniejsza jest pamięć karty graficznej (VRAM). Zasada ogólna: mały model (około 4 miliardów parametrów) działa na zwykłym komputerze. Do pracy z narzędziami celuj w kartę z 24 GB pamięci lub więcej.
- Bez karty graficznej model liczy na procesorze. Działa, ale wolno.
- Przykład z prawdziwego testu na zwykłym komputerze: mały model 4B odpowiedział na pytanie doradcy w 13–23 sekundy, a na wiadomość do asystenta lokalnego w mniej niż minutę.

**Oprogramowanie.**

- LM Studio (lmstudio.ai) na każdym komputerze, który ma uruchamiać model.
- AI Bridge na komputerze, na którym pracują Twoi asystenci. AI Bridge **nie musi** być na innych komputerach, które tylko uruchamiają LM Studio (scenariusz 2).

**Sieć.**

- Dla jednego komputera: nic.
- Dla klastra: wszystkie komputery w tej samej sieci prywatnej (domowej lub firmowej), osiągalne po adresie IP, z zaporą otwartą na port LM Studio.

**Token.**

- LM Studio na *tym* komputerze nie wymaga tokenu.
- Każdy serwer LM Studio na *innym* komputerze wymaga tokenu API. Tworzysz go w LM Studio i wklejasz do AI Bridge. AI Bridge odrzuca taki serwer bez tokenu.

**Uwaga o instalatorze.** Instalator AI Bridge nie ma podpisu cyfrowego. Program antywirusowy na innym komputerze może go zablokować. Zobacz [rozdział 11](#11-gdy-coś-nie-działa).

## 3. Gdzie co jest w oknie

| Gdzie | Co tam robisz |
|---|---|
| **„LM Studio”** (menu z lewej) | Cała konfiguracja. Trzy sekcje: **„Serwery”**, **„Asystenci lokalni”**, **„Udostępnianie połączonym komputerom”**. |
| **„Asystenci”** | Pokazuje, co jest podłączone. Przycisk „Ustaw” prowadzi do widoku „LM Studio”. |
| **„Pomoc na żądanie”** | Tylko ustawienia doradcy: „Używaj LM Studio jako doradcy”, „Pytaj tylko modele lokalne (LM Studio) — do pomocy na żądanie nie jest używany żaden płatny model”, limity, dziennik. |
| **„Połącz czaty”** | Łączenie czatu Claude, Codex lub Copilot z asystentem lokalnym („Połącz z asystentem lokalnym”). |
| **„Narzędzia”** | Jakie narzędzia istnieją i które wymagają Twojej zgody. |
| **„Rozmowy”** | Tu piszesz do asystenta lokalnego i czytasz jego odpowiedzi. |

Na górze widoku „LM Studio” jest główny przełącznik: „Włącz LM Studio” / „Wyłącz LM Studio”. To ten sam przełącznik co „Używaj LM Studio jako doradcy” w „Pomoc na żądanie”. Gdy jest wyłączony, nie działa ani doradca, ani asystenci lokalni.

Przycisk „STOP budzenia” (lewy dolny róg) zatrzymuje także wszystko, co opisano tutaj.

## 4. Scenariusz 1: jeden komputer

LM Studio i AI Bridge działają na tym samym komputerze.

```mermaid
flowchart LR
    CH["Czaty Claude i Codex"] -->|"narzędzia MCP"| SV["Usługa AI Bridge"]
    YOU["Ty w oknie AI Bridge"] --> SV
    SV -->|"HTTP na 127.0.0.1:1234"| LM["Serwer LM Studio"]
    LM --> MD["Model w pamięci"]
    MD --> LM
    LM -->|"tekst odpowiedzi"| SV
    SV -->|"odpowiedź w rozmowie"| YOU
    SV -->|"rada"| CH
```

**Kroki.**

1. **Zainstaluj LM Studio** (lmstudio.ai) i uruchom je.
2. **Pobierz model.** W LM Studio otwórz zakładkę „Discover” i pobierz model. Na pierwszy test wybierz mały (około 4 miliardów parametrów). Nie wybieraj modelu „embedding”: on zamienia tekst na liczby i nie odpowiada na pytania.
3. **Włącz serwer.** W zakładce „Developer” włącz serwer („Start Server”). LM Studio pokazuje **port** serwera. Domyślnie to `1234`, ale na Twoim komputerze może być inny. Zapamiętaj numer.
4. **Sprawdź, czy serwer nadal działa.** Serwer może się wyłączyć, gdy otworzysz ustawienia LM Studio. Jeśli AI Bridge nie może się później połączyć, zajrzyj tu najpierw.
5. **Otwórz „LM Studio” w AI Bridge**, sekcja **„Serwery”**. Na liście jest już jeden serwer z domyślnym adresem `http://127.0.0.1:1234`. Jeśli Twój port jest inny, zmień adres (na przykład `http://127.0.0.1:1235`) i naciśnij „Zapisz serwer”. Jeśli lista jest pusta, naciśnij „Dodaj serwer”: nazwa (na przykład `local`), adres, token zostaw pusty.
6. **Naciśnij „Sprawdź połączenie”** na karcie serwera. Gdy działa, AI Bridge pokazuje „Połączono. Modele na tym serwerze: N.” i wypełnia listę modeli. Modele do wyszukiwania (embedding) są pomijane same. Jeśli nic nie ma na liście („Połączono, ale LM Studio nie pokazuje żadnego modelu”), pobierz model i załaduj go w LM Studio.
7. **Włącz LM Studio** przyciskiem „Włącz LM Studio” na górze widoku (albo „Używaj LM Studio jako doradcy” w „Pomoc na żądanie”). To włącznik doradcy.
8. **Ustaw model domyślny.** W „Pomoc na żądanie” wypełnij pole „LM Studio — model domyślny”. Po udanym sprawdzeniu połączenia AI Bridge wpisuje tam pierwszy model z serwera, jeśli pole jest puste. Zapisz przyciskiem „Zapisz ustawienia”. Asystent lokalny potrzebuje tego modelu.
9. **Włącz Pomoc na żądanie** w widoku „Pomoc na żądanie” („Włącz”), jeśli inni asystenci mają pytać model lokalny o radę.
10. **Włącz asystenta lokalnego.** W widoku „LM Studio”, sekcja **„Asystenci lokalni”**, włącz „Asystent lokalny odpowiada na wiadomości sam” i naciśnij „Zapisz ustawienia asystenta lokalnego”.
11. **Pierwsza wiadomość próbna.** Otwórz „Rozmowy”, utwórz nową rozmowę i napisz wiadomość do asystenta `lmstudio`, na przykład: „Cześć, odpowiedz jednym zdaniem”. Odpowiedź pojawi się w tej samej rozmowie, od `lmstudio`. Mały model potrzebuje od kilku sekund do około minuty.

Jeśli odpowiedź nie przychodzi, przejdź do [rozdziału 11](#11-gdy-coś-nie-działa).

**Opcjonalnie: narzędzia w samej aplikacji LM Studio.** Obecna aplikacja LM Studio (jej okno może mieć tytuł „Bionic”) nie czyta pliku `mcp.json`, więc narzędzia AI Bridge można tam dodać tylko ręcznie: Settings, potem MCP, potem „Add custom MCP”. Name: `ai-bridge`. Connection: „On this computer”. Command: plik `python.exe` z AI Bridge (na przykład w `C:\Program Files\AI Bridge\python\`; dokładną ścieżkę pokazuje widok „Asystenci”). Arguments, w pięciu osobnych polach: `-m`, `aibridge`, `mcp`, `--agent`, `lmstudio`.

To jest opcjonalne i **niezalecane** dla małych modeli: w prawdziwym teście mały model potrzebował tam minut i był zawodny z narzędziami. Zalecany sposób to asystent lokalny uruchamiany przez AI Bridge (krok 10 wyżej).

## 5. Scenariusz 2: klaster serwerów LM Studio

Jeden AI Bridge, kilka serwerów LM Studio na innych komputerach. AI Bridge jest potrzebny tylko na pierwszym komputerze.

```mermaid
flowchart TD
    Q["Pytanie lub wiadomość do asystenta lokalnego"] --> S1{"Które włączone serwery mają ten model na liście?"}
    S1 -->|"niektóre mają"| C["Kandydaci"]
    S1 -->|"żaden nie ma"| S2{"Serwery bez znanej listy modeli?"}
    S2 -->|"są"| C
    S2 -->|"nie ma"| ERR["Błąd: żaden serwer nie obsłuży tego modelu"]
    C --> SORT["Kolejność: najpierw wolne serwery, potem najmniej zajęty, potem kolejność z Twojej listy"]
    SORT --> T1["Próba na pierwszym serwerze"]
    T1 -->|"odpowiedź"| OK["Odpowiedź wraca"]
    T1 -->|"błąd HTTP, np. 401 lub 404"| STOP1["Wraca błąd. Bez próby na innym serwerze"]
    T1 -->|"brak połączenia"| T2["Jedna próba na drugim serwerze"]
    T2 -->|"odpowiedź"| OK
    T2 -->|"też zawodzi"| ERR2["Wraca błąd"]
```

```mermaid
flowchart LR
    AB["AI Bridge na tym komputerze"] -->|"http 192.168.1.21:1234 i token"| A["server-a: LM Studio z modelem 1"]
    AB -->|"http 192.168.1.22:1234 i token"| B["server-b: LM Studio z modelem 2"]
    AB -->|"http 192.168.1.23:1234 i token"| C["server-c: LM Studio z modelem 1"]
```

**Na każdym komputerze z LM Studio** (nazwijmy go komputerem serwera):

1. Zainstaluj LM Studio i pobierz w nim model.
2. W zakładce „Developer” włącz serwer i zaznacz **„Serve on Local Network”**, żeby był osiągalny z innych komputerów.
3. **Utwórz token API** w ustawieniach serwera i skopiuj go. Trzymaj go w tajemnicy.
4. Zanotuj **adres IP** tego komputera i **port** pokazany w LM Studio (na przykład `192.168.1.21` i `1234`).
5. Upewnij się, że zapora Windows na tym komputerze przepuszcza ten port w sieci prywatnej.

**W AI Bridge** (na komputerze głównym), widok „LM Studio”, sekcja **„Serwery”**. Zrób to dla każdego serwera:

1. W części „Dodaj serwer” wpisz: nazwę (małe litery, cyfry i `-`, do 20 znaków, na przykład `server-a`), adres (na przykład `http://192.168.1.21:1234`) i token.
2. Naciśnij „Dodaj serwer”.
3. Naciśnij **„Sprawdź połączenie”** na nowej karcie. Modele serwera pojawią się na karcie.
4. Powtórz dla pozostałych serwerów.

**Zasady dotyczące adresu (AI Bridge odrzuca wszystko inne):**

- Zwykłe `http://` działa tylko dla tego komputera i dla **adresów IP z sieci prywatnej** (takich jak `192.168.x.x` albo `10.x.x.x`). *Nazwa* komputera nie jest przyjmowana z `http`. Użyj adresu IP.
- Każdy inny adres musi zaczynać się od `https://`.
- Adres inny niż ten komputer **wymaga tokenu**.
- W adresie nie może być nazwy użytkownika, hasła, `?` ani `#`.
- **Uwaga: zwykłe `http` nie jest szyfrowane.** Na schemacie powyżej pytania, odpowiedzi i token idą między AI Bridge a serwerami LM Studio otwartym tekstem. Kto podsłuchuje tę sieć, może je odczytać. Używaj `http` tylko w sieci, której ufasz (na przykład osobna sieć dla serwerów modeli).
- To co innego niż połączenie między dwoma AI Bridge'ami (scenariusz 5): tamto jest zawsze szyfrowane.
- Gdy sieć nie jest zaufana, wybierz jedno: adres `https` (serwer pośredniczący z certyfikatem przed LM Studio), VPN albo własna szyfrowana sieć LM Studio (LM Link), albo AI Bridge na każdym komputerze (scenariusz 5).

**Jak AI Bridge wybiera serwer:**

1. Kandydatami są tylko włączone serwery, które mają potrzebny model na liście. (Serwer, który nie ma jeszcze listy modeli, może obsłużyć dowolny model, ale tylko wtedy, gdy żaden serwer nie ma tego modelu na liście.)
2. Serwer bez żadnego trwającego zapytania jest wybierany przed zajętym. Wśród zajętych pierwszy jest najmniej zajęty. Poza tym decyduje kolejność z Twojej listy.
3. Jeśli wybrany serwer **jest nieosiągalny**, AI Bridge próbuje następnego kandydata **jeden raz**.
4. Jeśli serwer odpowie błędem (na przykład zły token, HTTP 401), AI Bridge **nie** próbuje innego serwera. Usuń przyczynę.
5. Karta każdego serwera pokazuje, kiedy ostatnio odpowiedział albo zawiódł. AI Bridge nie sprawdza serwerów w tle, tylko przy prawdziwym zapytaniu albo gdy naciśniesz „Sprawdź połączenie”.

Asystenta lokalnego możesz związać z jednym serwerem (pole „Serwer”) albo zostawić „dowolny serwer z klastra”. Duże modele potrzebują serwera z dużą pamięcią: umieść je na najmocniejszej maszynie i przypisz asystenta do tego serwera.

## 6. Scenariusz 3: zespół asystentów lokalnych

Oprócz `lmstudio` możesz dodać do 8 własnych asystentów. Każdy ma nazwę, rolę, model i serwer.

**Kroki.** Widok „LM Studio”, sekcja **„Asystenci lokalni (własne nazwy)”**:

1. Włącz „Asystent lokalny odpowiada na wiadomości sam” (zobacz scenariusz 1) i zapisz.
2. W części „Dodaj asystenta lokalnego” wypełnij:
   - **Nazwa:** małe litery, cyfry, `_` i `-`, na przykład `local-planista`. Nazwy `claude`, `codex`, `copilot`, `lmstudio` i `all` są zajęte.
   - **Podpis w oknie**, na przykład „Planista”.
   - **Model:** puste oznacza model domyślny LM Studio.
   - **Serwer:** serwer z Twojej listy albo „dowolny serwer z klastra”.
   - **Rola:** do 1500 znaków. Jest dopisywana do instrukcji modelu, na przykład „Planujesz pracę. Dziel zadanie na krótkie kroki”.
3. Naciśnij „Dodaj asystenta”. Powtórz dla kolejnego.
4. Żeby mogli pisać do siebie, zaznacz **„Asystenci lokalni mogą pisać wiadomości do siebie nawzajem i do Ciebie”** i zapisz. Model dostaje wtedy narzędzie `send_message(to, body)`. Wstawia ono wiadomość w tę samą rozmowę, do innego asystenta albo do Ciebie. `send_message` liczy się jako jedno z wywołań narzędzi w odpowiedzi.

**Przykład: planista i recenzent.**

- `local-planista`, serwer `server-a` (mocna maszyna), rola: „Planujesz pracę. Gdy plan jest gotowy, wyślij go do local-recenzent przez send_message.”
- `local-recenzent`, serwer `server-b` (słabsza maszyna), rola: „Recenzujesz plany i kod. Odpowiadasz krótką listą problemów.”

W „Rozmowach” napisz zadanie do `local-planista`. Odpowie Tobie i (przez `send_message`) przekaże plan do `local-recenzent`. Recenzent odpowie planiście, a planista może odpowiedzieć z powrotem.

```mermaid
sequenceDiagram
    participant U as Ty
    participant P as local-planista na server-a
    participant R as local-recenzent na server-b
    U->>P: zadanie
    P->>U: wiadomość automatyczna 1 - odpowiedź dla Ciebie
    P->>R: wiadomość automatyczna 2 - plan, przez send_message
    R->>P: wiadomość automatyczna 3 - recenzja
    Note over P,R: Limit to trzy wiadomości automatyczne z rzędu
    P--xR: czwarta wiadomość nie dostaje odpowiedzi i zostaje nieprzeczytana
    U->>P: Twoja nowa wiadomość zaczyna liczenie od nowa
```

**Limit odpowiedzi automatycznych z rzędu.**

- AI Bridge liczy wiadomości pisane automatycznie przez asystentów lokalnych w jednej rozmowie, *razem dla wszystkich*. Po **trzech z rzędu** żaden asystent lokalny nie odpowiada na następną. Wiadomość zostaje nieprzeczytana.
- Liczenie zaczyna od nowa dopiero Twoja wiadomość (albo wiadomość z czatu Claude lub Codex, którego AI Bridge sam nie prowadzi).
- Oprócz tego limitu działają wspólne limity godzinowy i dobowy dla wszystkich asystentów lokalnych.
- Asystent lokalny nigdy nie odpowiada na własną wiadomość.
- Wiadomość do asystenta, którego wyłączyłeś, jest odrzucana przy wysyłaniu. Wiadomość do usuniętego zostaje nieprzeczytana.

Usunięcie asystenta („Usuń asystenta”) wymaga potwierdzenia, rozłącza jego pary i odrzuca jego odpowiedzi w toku. Dotychczasowe wiadomości zostają.

## 7. Scenariusz 4: asystenci lokalni razem z Claude i Codexem

Możesz połączyć czat Claude, Codex lub GitHub Copilot z asystentem lokalnym. Czat może wtedy zlecać modelowi lokalnemu drobne zadania, a odpowiedź może go obudzić.

**Łączenie.** Widok „Połącz czaty”:

1. Znajdź czat na liście i naciśnij **„Połącz z asystentem lokalnym”**.
2. Wybierz asystenta („Z którym asystentem lokalnym?”) i potwierdź przyciskiem „Połącz”. Asystent lokalny musi być włączony.
3. Powstaje para i powiązana rozmowa. Strona lokalna jest pokazana jako „Asystent lokalny (LM Studio)” (albo podpis nazwanego asystenta).

Parę zamykasz w tym samym widoku albo wpisując w czacie `aibridge rozłącz`.

**Budzenie zwrotne.** Gdy asystent lokalny odpowie w powiązanej rozmowie, może obudzić połączony czat, tak jak Codex budzi Claude’a. Steruje tym przełącznik w karcie pary: **„Budzenie: asystent lokalny → ...”** (w miejscu kropek stoi nazwa połączonego czatu).

- Jest **domyślnie wyłączony**. Budzenie płatnego czatu zużywa limit, więc decydujesz Ty.
- Obowiązują limity budzeń pary: na godzinę, na dobę i z rzędu. Wstrzymane budzenie czeka i wychodzi, gdy limit się zwolni.
- Wiadomość **do** asystenta lokalnego nikogo nie budzi. Odpowiada na nią sam AI Bridge.
- Poza taką powiązaną rozmową odpowiedź asystenta lokalnego nigdy nie budzi czatu.

```mermaid
sequenceDiagram
    participant CH as Połączony czat Claude
    participant SV as Usługa AI Bridge
    participant LM as LM Studio na server-a
    participant YOU as Ty
    CH->>SV: wiadomość do asystenta lokalnego w powiązanej rozmowie
    SV->>SV: sprawdza przełącznik, limity, STOP i limit z rzędu
    SV->>LM: rozmowa jako tekst plus rola
    LM-->>SV: tekst odpowiedzi
    SV->>CH: odpowiedź w tej samej rozmowie
    opt Przełącznik budzenia włączony i limity pary pozwalają
        SV-->>CH: powiadomienie o budzeniu - masz wiadomość
    end
    YOU->>SV: wszystko przeczytasz w Rozmowach
```

**Limit w rozmowie powiązanej z parą.** Limit odpowiedzi automatycznych jest taki sam jak w scenariuszu 3, ale w rozmowie powiązanej z parą obowiązuje limit „z rzędu” tej pary, jeśli jest wyższy niż trzy. Limity budzeń i ten limit to dwa niezależne zatrzymania.

**Tylko modele lokalne.** W „Pomoc na żądanie” jest przełącznik **„Pytaj tylko modele lokalne (LM Studio) — do pomocy na żądanie nie jest używany żaden płatny model”**. Gdy jest włączony, prośba o Claude’a lub Codexa jako doradcę jest odrzucana, a doradca „auto” to zawsze LM Studio. Dotyczy to wyłącznie Pomocy na żądanie. Nie zmienia tego, co Twoje czaty Claude i Codex robią same.

## 8. Scenariusz 5: AI Bridge na każdym komputerze

AI Bridge można zainstalować na kilku komputerach i połączyć je w widoku „Komputery”. Każdy komputer zachowuje swój adres LM Studio i swój token. Komputery wymieniają tylko **nazwy modeli** i **odpowiedzi**.

```mermaid
flowchart LR
    subgraph A["Komputer A: AI Bridge i LM Studio"]
        ABA["AI Bridge A"] --> LMA["LM Studio A: adres i token zostają tutaj"]
    end
    subgraph B["Komputer B: AI Bridge i LM Studio"]
        ABB["AI Bridge B"] --> LMB["LM Studio B: adres i token zostają tutaj"]
    end
    ABA <-->|"szyfrowane połączenie: nazwy modeli, treść pytania, treść odpowiedzi"| ABB
```

**Kroki.**

1. Zainstaluj LM Studio i AI Bridge na każdym komputerze. Pobierz model, włącz serwer, dodaj go w AI Bridge (scenariusz 1).
2. Połącz komputery w widoku „Komputery” (zobacz ogólny przewodnik).
3. Na komputerze, który ma model, otwórz „LM Studio”, sekcja **„Udostępnianie połączonym komputerom”**, zaznacz **„Pozwól moim połączonym komputerom pytać moje modele LM Studio”** i zapisz. Ustaw limity „Pytań z innych komputerów na godzinę” i „na dobę”.
4. Na komputerze pytającym „Pomoc na żądanie” widzi teraz modele drugiego komputera („Modele w Twojej puli”).

**Co jest udostępniane.**

- Oferowane są tylko modele z listy dozwolonych (i model domyślny). Inne komputery widzą **same nazwy**.
- Pytanie idzie szyfrowanym połączeniem. Odpowiada własne LM Studio właściciela, ze swoim adresem i tokenem, które nigdy nie opuszczają jego komputera. Wraca tylko tekst odpowiedzi (albo krótki błąd).
- Właściciel odmawia, gdy jest włączony STOP, i ma własne limity pytań z innych komputerów.
- Słowa z „Dane wrażliwe” są zastępowane na komputerze pytającym, przed wysłaniem.

**Ważne: ta pula służy do Pomocy na żądanie (doradcy).** Asystenci lokalni używają tylko serwerów z listy własnego AI Bridge. Nie korzystają z modeli połączonych komputerów.

**Kiedy to lepszy wybór niż scenariusz 2?**

- Nie chcesz, żeby token API wędrował na komputer pytający. W scenariuszu 2 główny AI Bridge przechowuje token każdego serwera. Tutaj każdy właściciel trzyma swój.
- Każdy komputer ma własne limity i własny STOP.
- Komputery nie mają być sterowane z jednego miejsca.

**Kiedy lepszy jest scenariusz 2?** Gdy chcesz, żeby modele obsługiwali asystenci *lokalni*, gdy chcesz mieć jedno miejsce z ustawieniami albo gdy pozostałe komputery tylko uruchamiają LM Studio i nie chcesz na nich instalować AI Bridge.

## 9. Narzędzia dla asystentów lokalnych

Domyślnie asystent lokalny **nie ma narzędzi**. Nie czyta plików, nie otwiera linków i niczego nie uruchamia.

Możesz mu dać narzędzia z bramy narzędzi AI Bridge:

1. W widoku **„Narzędzia”** włącz bramę, dodaj serwer narzędzi i włącz go. Każdemu narzędziu ustaw „wyłączone”, „pytaj” albo „bez pytania”.
2. W widoku „LM Studio”, sekcja „Asystenci lokalni”, włącz **„Asystent lokalny może używać narzędzi z widoku Narzędzia”**.
3. Zaznacz narzędzia, których model może używać („Zaznacz narzędzia, których model może używać”). Nazwany asystent może mieć własną listę („Własna lista narzędzi (zamiast ogólnej)”).
4. Ustaw **„Najwyżej wywołań narzędzi w jednej odpowiedzi (od 1 do 30)”**. Domyślnie 8. Gdy limit się wyczerpie, model dostaje polecenie, by odpowiedzieć tym, co ma.
5. Zapisz przyciskiem „Zapisz ustawienia asystenta lokalnego”.

**Zasady, które się nie zmieniają:**

- Narzędzie, które model może wywołać, musi być w danej chwili oferowane przez bramę **i** znajdować się na Twojej liście. Gdy brama jest wyłączona, model nie dostaje żadnych narzędzi.
- Narzędzie ustawione na **„pytaj”** czeka na Twoją zgodę w widoku „Narzędzia” **za każdym razem**. Asystent lokalny jest wywołującym jak każdy inny.
- Model wywołuje jedno narzędzie naraz. Wynik narzędzia trafia do modelu jako *dane*, nie jako polecenie.
- Każde wywołanie jest w dzienniku narzędzi, jako wywołanie asystenta (`lmstudio` albo nadanej przez Ciebie nazwy).
- STOP wstrzymuje także narzędzia, również w środku odpowiedzi.
- Jedna odpowiedź ma limit czasu 30 minut, razem z czekaniem na Twoją zgodę. Jeśli nie zdecydujesz w ciągu 10 minut, wywołanie wygasa.

```mermaid
sequenceDiagram
    participant LM as Model w LM Studio
    participant SV as Usługa AI Bridge
    participant GW as Brama narzędzi
    participant W as Ty w widoku Narzędzia
    participant TS as Serwer narzędzi
    LM->>SV: prosi o narzędzie
    SV->>GW: kolejkuje wywołanie jako asystent lokalny
    GW->>W: pokazuje wywołanie - czeka na zgodę
    SV->>SV: odkłada odpowiedź w bazie
    W->>GW: Zatwierdź
    GW->>TS: uruchamia narzędzie
    TS-->>GW: wynik
    GW-->>SV: wywołanie jest zakończone
    SV->>LM: kontynuuje z wynikiem oznaczonym jako dane
    LM-->>SV: końcowy tekst odpowiedzi
    SV->>SV: wstawia odpowiedź do rozmowy
```

Odpowiedź czeka odłożona w bazie, więc przetrwa ponowne uruchomienie usługi. Jeśli odmówisz albo czas minie, model dostaje taką informację i odpowiada bez narzędzia.

Mały model często gubi się w długiej liście narzędzi i może w ogóle ich nie wywoływać. Daj mu tylko kilka, naprawdę potrzebnych.

## 10. Bezpieczeństwo

- **Tokeny nigdy nie są pokazywane.** Po zapisaniu okno pokazuje tylko „Token jest zapisany”. Puste pole przy zapisie zostawia stary token. „Usuń zapisany token” go kasuje. Token jest przechowywany osobno od ustawień i nie trafia do asystentów ani na inne komputery.
- **Co zostaje na komputerze:** przy domyślnym adresie (ten komputer) pytanie nigdy go nie opuszcza. Adresy i tokeny serwerów nigdy nie są przekazywane asystentom. Asystent widzi tylko nazwę serwera, jego modele i to, czy jest osiągalny.
- **Co opuszcza komputer:** w klastrze treść pytania (a dla doradcy także kontekst) trafia na komputer serwera w Twojej sieci. Zwykłe `http` nie jest szyfrowane. W przypadku połączonych komputerów idzie szyfrowanym połączeniem, tylko do komputera, który połączyłeś i który włączył udostępnianie.
- **Maskowanie.** Słowa z listy „Dane wrażliwe” są zastępowane w wiadomościach przechodzących przez AI Bridge oraz w pytaniu i kontekście wysyłanych do doradcy. Model nie zobaczy prawdziwego słowa, jeśli jest na liście. To chroni tylko to, co przechodzi przez AI Bridge, a nie zawartość plików, które czyta narzędzie.
- **Doradca** nie ma narzędzi ani plików. Jego odpowiedź to rada, nigdy polecenie.
- **Asystenci lokalni** traktują wiadomości od innych asystentów i wyniki narzędzi jako dane, a nie polecenia od Ciebie.
- **STOP.** Przycisk „STOP budzenia” wstrzymuje asystentów lokalnych, doradcę i narzędzia. Odpowiedź w toku jest odrzucana bez wstawienia, a wiadomość zostaje nieprzeczytana.
- **Limity** (wartości domyślne; możesz je zmienić): doradca 6 pytań na godzinę i 30 na dobę; asystenci lokalni 20 odpowiedzi automatycznych na godzinę i 200 na dobę; pytania z połączonych komputerów 20 na godzinę i 200 na dobę; 8 wywołań narzędzi w jednej odpowiedzi. Nieudane próby też się liczą.
- **Ponawianie.** Nieudana odpowiedź jest próbowana jeszcze trzy razy (po 30 sekundach, 2 minutach i 10 minutach). Po ostatniej porażce w rozmowie pojawia się krótka informacja, bez adresu i bez tokenu. Odpowiedź, która już wywołała narzędzia, nie jest powtarzana, bo wywołania miały skutki.
- **Dziennik zmian.** AI Bridge zapisuje zmiany tych ustawień, odpowiedzi lokalne, wywołania narzędzi i wiadomości między asystentami, z rozmiarami i nazwami, bez treści. Dziennik zmian widzisz w widoku „Dziennik budzeń”.
- **Przekierowania** nie są wykonywane, więc token trafia tylko pod adres, który ustawiłeś.

## 11. Gdy coś nie działa

| Objaw | Przyczyna | Co zrobić |
|---|---|---|
| „LM Studio could not be reached (ConnectionRefusedError)” | Serwer w LM Studio jest wyłączony albo port w adresie jest zły. | W LM Studio, zakładka „Developer”: sprawdź, czy serwer działa, i odczytaj port. Wpisz ten sam port w adresie. Domyślny to 1234, ale może być inny. Serwer może się wyłączyć po otwarciu ustawień LM Studio: włącz go ponownie. |
| Brak połączenia z serwerem na innym komputerze | Serwer nie nasłuchuje w sieci albo blokuje go zapora. | W LM Studio zaznacz „Serve on Local Network”. Zezwól na port w zaporze Windows tamtego komputera. Sprawdź adres IP. |
| „LM Studio answered with HTTP 401” albo „403 (check the API token)” | Token jest zły, brakuje go albo został usunięty w LM Studio. | Utwórz nowy token w LM Studio. Na karcie serwera w AI Bridge wklej go i naciśnij „Zapisz serwer”, potem „Sprawdź połączenie”. |
| „an address other than this computer needs an API token” | Dodano adres zdalny bez tokenu. | Wpisz token. |
| „plain http is allowed only for this computer and private-network addresses” | Adres to *nazwa* komputera albo adres publiczny. | Użyj prywatnego adresu IP (na przykład `http://192.168.1.21:1234`) albo `https`. |
| „answered with a redirect” albo „not JSON; check the address” | Adres wskazuje coś innego niż LM Studio albo złą ścieżkę. | Użyj samego `http://adres:port`, bez ścieżki. |
| Po „Sprawdź połączenie” nie ma żadnego modelu | Nie pobrano albo nie załadowano modelu. Są tylko modele embedding. | Pobierz model w LM Studio i załaduj go. Naciśnij „Sprawdź połączenie” jeszcze raz. |
| Jedyny model to „embedding” | Modele embedding nie odpowiadają na pytania, więc AI Bridge je pomija. | Pobierz model do rozmowy (nie „embedding”). |
| „no enabled LM Studio server can serve this model” | Żaden włączony serwer nie ma tego modelu na liście. | Naciśnij „Sprawdź połączenie” na serwerach, sprawdź, czy serwer jest „Włączony” i czy nazwa modelu się zgadza. |
| Odpowiedź nie przychodzi: asystent lokalny jest wyłączony | „Asystent lokalny odpowiada na wiadomości sam” jest wyłączone albo LM Studio jest wyłączony. | Włącz oba: główny przełącznik „Włącz LM Studio” i asystenta lokalnego, potem zapisz. |
| Odpowiedź nie przychodzi: brak modelu domyślnego | Asystent lokalny nie ma modelu do użycia. | Wypełnij „LM Studio — model domyślny” w „Pomoc na żądanie” albo ustaw model nazwanemu asystentowi. |
| Odpowiedź nie przychodzi: limit wyczerpany | Osiągnięto limit godzinowy lub dobowy odpowiedzi automatycznych. | Widok „LM Studio” pokazuje zużycie. Zwiększ „Odpowiedzi automatycznych na godzinę” lub „na dobę” albo poczekaj. |
| Odpowiedź nie przychodzi: włączony STOP | Naciśnięto „STOP budzenia”. | Zwolnij STOP. |
| Odpowiedź nie przychodzi: limit z rzędu | W tej rozmowie osiągnięto trzy wiadomości automatyczne z rzędu. | Napisz sam wiadomość w tej rozmowie. To zaczyna liczenie od nowa. |
| Odpowiedź nie przychodzi: asystent wyłączony | Wiadomość do wyłączonego asystenta jest odrzucana. | Włącz asystenta w „Asystenci lokalni”. |
| Odpowiedź przychodzi dopiero po minutach | Mały lub duży model na słabym sprzęcie albo model się właśnie ładuje. | Użyj mniejszego modelu. Sprawdź pamięć karty graficznej. Odpowiedź może trwać do 5 minut na jedno wywołanie modelu. |
| Po kilku próbach w rozmowie jest „The local model could not answer” | Wszystkie próby zawiodły. | Przeczytaj powód w komunikacie. Użyj „Sprawdź połączenie”. |
| Pomoc na żądanie odmawia: „help on demand is off” | Przełącznik doradcy jest wyłączony. | Włącz „Pomoc na żądanie” i „Używaj LM Studio jako doradcy”. |
| Pomoc na żądanie odmawia: „the user did not allow the model” | Modelu nie ma na liście dozwolonych. | Dopisz go do „LM Studio — dozwolone modele” albo ustaw jako domyślny. |
| Pomoc na żądanie odmawia: „only local models” | Włączone jest „Pytaj tylko modele lokalne”. | Pytaj doradcę `lmstudio` albo `auto`, albo wyłącz przełącznik. |
| Model nie wywołuje narzędzi | Mały model jest zawodny z narzędziami. | Zaoferuj mniej narzędzi. Użyj większego modelu. Sprawdź, czy brama jest włączona, a narzędzia zaznaczone. Nie używaj narzędzi w samej aplikacji LM Studio z małymi modelami. |
| Wywołanie narzędzia długo czeka | Narzędzie jest ustawione na „pytaj”. | Zatwierdź je w widoku „Narzędzia”. Bez decyzji wygasa po 10 minutach. |
| Instalator jest blokowany | Instalator nie ma podpisu. Antywirus na innym komputerze może go zablokować. | Pobieraj plik tylko od autora. Poproś administratora o zezwolenie albo dodaj wyjątek dla tego pliku. Nie wyłączaj antywirusa. |

## 12. Słowniczek

- **Doradca.** Model, któremu asystent zadaje jedno pytanie, gdy utknął. Odpowiada raz i nie ma narzędzi.
- **Token API.** Tajny tekst, którego LM Studio żąda przy połączeniu z innego komputera. Traktuj go jak hasło.
- **Klaster.** Kilka serwerów LM Studio używanych przez jeden AI Bridge. Rozdziela zapytania. Nie łączy maszyn w jeden duży model.
- **Model embedding.** Model, który zamienia tekst na liczby do wyszukiwania. Nie odpowiada na pytania.
- **Przełączenie awaryjne (failover).** Próba na innym serwerze, gdy pierwszy jest nieosiągalny. AI Bridge robi to jeden raz.
- **Brama narzędzi.** Część AI Bridge, która oferuje asystentom narzędzia i pyta Ciebie o zgodę.
- **Połączone komputery.** Komputery połączone ze sobą w widoku „Komputery”.
- **Asystent lokalny.** Model w LM Studio, który odpowiada na wiadomości sam, uruchamiany przez AI Bridge.
- **LM Studio.** Program, który uruchamia model AI na komputerze i udostępnia go innym programom pod adresem w sieci lokalnej.
- **Model.** Sama sztuczna inteligencja: duży plik ładowany do pamięci.
- **Para.** Dwaj asystenci, którzy mogą do siebie pisać i wzajemnie się budzić.
- **Port.** Numer po adresie, na przykład `:1234`, który mówi, z którym programem na komputerze rozmawiać.
- **Serwer (w LM Studio).** Część LM Studio, która czeka na pytania pod adresem i portem.
- **VRAM.** Pamięć karty graficznej. Model, który się w niej mieści, działa szybko.
- **Budzenie zwrotne.** Odpowiedź asystenta lokalnego budząca czat, który jest z nim połączony.
