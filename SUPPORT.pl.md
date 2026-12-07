# Wsparcie

**English: [SUPPORT.md](SUPPORT.md)**

AI Bridge to własne narzędzie autora, udostępnione takie, jakie jest; powstaje na potrzeby
autora i nie jest oferowane jako produkt ani usługa.

**NIE ma gwarantowanej odpowiedzi, NIE ma gwarantowanego czasu odpowiedzi, NIE ma
gwarantowanej poprawki i NIE ma umowy o wsparcie.** Pytania i zgłoszenia błędów autor czyta,
gdy ma czas.

AI Bridge to **oprogramowanie w wersji alfa**, a wsparcie jest udzielane **w miarę
możliwości**. Dobrowolne dary dla autora nie kupują wsparcia, pierwszeństwa ani niczego
innego. Nie istnieje cennik ani oferta wsparcia.

## Dla alfa-testerów

Autor szuka osób, które przetestują tę wersję alfa (zob.
[Szukamy alfa-testerów](README.pl.md#szukamy-alfa-testerów)). Testowanie jest dobrowolne i
nieodpłatne, a bycie testerem nie daje wsparcia, pierwszeństwa ani licencji poza
[LICENSE](LICENSE). Zacznij, proszę, w maszynie wirtualnej (np. Hyper-V lub VirtualBox ze
świeżym Windows 10/11) albo na zapasowym komputerze, z folderami i danymi testowymi i
wcześniej zrobionymi kopiami zapasowymi; dopiero później, jeśli zdecydujesz, na własnym
komputerze, i nigdy z ważnymi danymi lub danymi klientów. Wychodzą nowe wersje z nowymi
funkcjami, które nie są stale testowane, więc coś, co działało wcześniej, może przestać
działać. Zgłoszenia są mile widziane i przydatne,
ale autor nie gwarantuje odpowiedzi, czasu odpowiedzi, poprawki ani tego, że jakaś sugestia
zostanie wprowadzona.

## Gdzie pytać

1. **Najpierw przeczytaj pomoc.** Okno AI Bridge ma **Pomoc**, a w czacie możesz wpisać
   `aibridge pomoc <pytanie>`. Przewodniki są w [docs/](docs/README.md). Rozdział
   „Gdy coś nie działa” wymienia typowe przyczyny (nieufane hooki Codexa, niezalogowany
   program wiersza poleceń Claude, włączony STOP, limity budzeń).
2. **Pytanie:** otwórz [zgłoszenie](../../issues/new/choose) i wybierz „Question”.
3. **Błąd:** otwórz [zgłoszenie](../../issues/new/choose) i wybierz „Bug report”.
4. **Problem z bezpieczeństwem:** nie używaj zgłoszeń. Zob. [SECURITY.md](SECURITY.md).
5. **Użycie w firmie lub do celów komercyjnych:** zob. [COMMERCIAL.pl.md](COMMERCIAL.pl.md).

## Co dołączyć do zgłoszenia błędu

- Wersja AI Bridge (widoczna w oknie; nazwa instalatora `AIBridge-Setup-<wersja>.exe`).
- Wersja Windows (np. z `winver`).
- Z jakich programów asystentów korzystasz i ich wersje, jeśli je znasz (Claude, Codex,
  GitHub Copilot, Gemini (Antigravity / `agy`), LM Studio, VS Code).
- Co zrobiłeś, krok po kroku, czego oczekiwałeś i co się stało.
- Wynik polecenia `aibridge sprawdź` (wpisanego w czacie) albo zrzut ekranu widoku
  „Asystenci”, jeśli problem dotyczy konfiguracji.

## NIE wklejaj prywatnych danych

Zgłoszenia na tej stronie są **publiczne**. Zanim cokolwiek wkleisz, przeczytaj to i usuń:

- tokeny, klucze API, hasła, klucze dostępu wtyczki VS Code, zawartość
  `bridge.sqlite3.key`;
- nazwy klientów, firm, osób, komputerów, domen, adresy;
- rozmowy między asystentami i wszystko z Twoich plików;
- dzienniki lub zrzuty ekranu, których nie sprawdziłeś wiersz po wierszu.

Jeśli nie da się opisać problemu bez prywatnych danych, opisz go ogólnie, a my
powiemy, czego jeszcze potrzeba.
