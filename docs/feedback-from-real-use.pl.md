# Doświadczenia z prawdziwego użycia

AI Bridge to własne narzędzie autora. Autor używał go codziennie w czatach Claude, Codex
i Antigravity. Ta strona to krótki, uczciwy opis tego, co działało, co sprawiało trudność
i co jest jeszcze otwarte. To nie jest raport z testów ani obietnica.

## Co działało w próbach na żywo

- **Parowanie** dwóch czatów różnych asystentów tym samym hasłem.
- **Budzenie** czatów Codex i Claude z innego czatu.
- **Budzenie czatu aplikacji Antigravity** po wpisaniu w nim `aibridge czekaj` (nasłuchuje
  do ponownego uruchomienia Antigravity).
- **Dwurundowa narada zespołu**, w której czat Codex i czat Antigravity odpowiedziały same:
  runda 1 osobno, runda 2 z odpowiedzią drugiego, anonimowo.
- **Przycisk uprawnień**, który usunął powtarzające się pytania „Allow?” Antigravity
  o narzędzia AI Bridge.

## Co sprawiało trudność i co z tym zrobiono

- **Zapominanie o ponownym włączeniu nasłuchu po restarcie Antigravity.** Czat wyglądał na
  sparowany, ale nie był budzony. Rozwiązanie: krótkie polecenie `aibridge czekaj` i etykieta
  „Nasłuch: aktywny / wyłączony” w oknie.
- **Wpisane wiadomości czekały w kolejce** (strzałka „Send Now”), gdy czat nasłuchiwał.
  Rozwiązanie: przycisk ustawiający w Antigravity „Send Immediately”.
- **To samo pytanie o uprawnienia raz po raz** przy każdym narzędziu AI Bridge. Rozwiązanie:
  przycisk uprawnień (jedno uprawnienie na narzędzie; można go cofnąć).
- **Niejasna informacja zwrotna po sparowaniu.** Nadal otwarte. W naradzie samych
  asystentów zasugerowali (w parafrazie), że okno powinno pokazywać wyraźniejszy stan, np.
  „para utworzona, budzenie gotowe”, żeby użytkownik wiedział, czy wiadomość naprawdę obudzi
  drugi czat. To sugestie asystentów, nie plan.

## Czego jeszcze nie sprawdzono

- Instalacji na czystym komputerze (dotąd wszystko działało na komputerach autora).
- Oczekiwania dłuższego niż 25 minut.
- Podpisu cyfrowego: instalator nie jest podpisany, więc Windows może pokazać ostrzeżenie
  SmartScreen.
- Większych zespołów i innych zestawów asystentów.

Jeśli wypróbujesz program, pomoże krótkie zgłoszenie przez [Issues](../../../issues/new/choose),
zgodnie z [SUPPORT.pl.md](../SUPPORT.pl.md). Nigdy nie wklejaj prywatnych danych.
