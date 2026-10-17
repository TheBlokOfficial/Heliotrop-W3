# Heliotrop

Mod do Wiedźmina 3 (Remastered, gra 5.0), nazwany od znaku wiedźmińskiego z książek. Zmienia obszary gry,
które autor uzna za potrzebne do zmiany, tak żeby gracz nie widział śladu moda. Ten dokument opisuje projekt:
moduły, zasady, słownik, środowisko i konwencje. Sposób pracy: [CLAUDE.md](CLAUDE.md). Stan prac i następny
krok: [docs/roadmap.md](docs/roadmap.md).

## Moduły

| Moduł | Zakres | Stan | Opis |
|---|---|---|---|
| M1 Alchemia | dawki mikstur, bomb i wywarów tylko z warzenia | działa | [docs/alchemy.md](docs/alchemy.md) |
| M2 Ekonomia | ceny i dostępność jedzenia oraz alkoholu u kupców | do zbudowania | [spec](docs/spec/heliotrop-spec.md) |
| M3 Poziomy | poziomy przeciwników i zadań, XP | do zbudowania | [spec](docs/spec/heliotrop-spec.md) |

- **M1** — zamiast singletonów odnawianych medytacją dawki uzupełnia wyłącznie warzenie, za składniki.
  Intencja: alchemia jako rzemiosło, jak w Wiedźminie 1; powielenie nie boli, nie żal rzucić bomby, która chybi.
- **M2** — jedzenie i alkohol u kupców dostępne i w cenie proporcjonalnej do nagród za zlecenia; po M1
  alkohol jest składnikiem i schodzi szybciej niż w vanilli.
- **M3** — przeciwnicy zrównani z poziomem Geralta, poziomy przeciwników i zadań niewidoczne, kara XP za
  nadmiar poziomu jak w vanilli.

Zioła, oleje, ekwipunek, craft i reszta ekonomii są vanilla, dopóki autor ich nie doda.

## Zasady

Czytaj według intencji; gdy litera i intencja się rozjeżdżają, powiedz to autorowi.

Globalne:
- **G1 Wygląda profesjonalnie.** Żadnego mod-smellu. Nowy element UI, grafika czy tekst wolno dodać, jeśli
  stylem i jakością pasują do gry — jak od twórców gry, nie dorobione na kolanie. Najpierw szukaj istniejącego
  elementu i klucza lokalizacji; teksty PL + EN.
- **G2 Save bez śladu moda.** Mod nie zapisuje nic własnego (pól `saved`, `@addField`, faktów, tagów); po
  usunięciu moda gra działa.
- **G3 Zgodność z innymi modami nie jest wymogiem** (autor gra bez innych modów).
- **G4 Moduły są niezależne** i da się je usunąć osobno; moduł nie woła kodu innego modułu.
- **G5 Poza zakresem modułu — vanilla.**

M1 Alchemia:
- **A1 Dawki daje tylko warzenie.** Medytacja, łóżko, stół, alkohol ani nic innego nie odnawia consumables.
  Warzenie napełnia do limitu. Alkohol jest wyłącznie składnikiem.
- **A2 Odblokowanie i powielenie.** Jedynym sygnałem dla gracza jest lista składników w menu alchemii — po
  odblokowaniu krótsza. Każde miejsce, które pokazuje albo pobiera składniki receptury (menu, warzenie,
  tooltip, przypięta receptura), daje tę samą listę.
- **A3 Poza dawkami — vanilla:** limity i ich bonusy, pozyskanie poza warzeniem (loot, zakup, questy),
  poziomy mikstur, blokada w walce, oleje, przedmioty questowe.

## Słownik

- **Mod-smell** — coś, co wygląda na zrobione na kolanie: element UI albo grafika odstająca od gry stylem lub
  jakością, rozbieżność między UI a działaniem (cena z tooltipu ≠ pobrana), zachowanie łamiące wiarygodność
  świata, tekst bez wpisu PL + EN. Widoczna zmiana sama w sobie nie jest mod-smellem.
- **Poziomy** — „poziom” bez przydawki jest zabroniony: **poziom mikstury** (1–3, np. Jaskółka → Wzmocniona →
  Doskonała), **poziom Geralta**, **poziom przeciwnika** (vanilla), **poziom bojowy** (M3: steruje statystykami),
  **poziom XP** (M3: steruje karą XP), **poziom zadania**.
- **Consumable** — przedmiot objęty M1: mikstura, bomba albo wywar, singleton, bez tagu `Quest` (pełne
  kryterium: `HT_IsConsumableItemName`).
- **Dawki** i **limit** — vanillowe `ammo_current` i `SingletonItemGetMaxAmmo`. **Pełna kieszeń** = dawki ≥ limit.
- **Odblokowanie** — pierwsze warzenie przedmiotu, za **recepturę pełną**. Przedmiot odblokowany = posiadany
  w ekwipunku, także z 0 dawek, albo posiadany w wyższym poziomie mikstury.
- **Powielenie** — każde kolejne warzenie, za krótszą **recepturę powielania** (w kodzie `copy` / `isCopy`).
- **Tabela receptur** — `tools/recipes/recipes_table.json`, źródło prawdy obu receptur każdego consumable.

## Środowisko, wdrożenie, narzędzia

- **Gra:** `D:\gry\steam\steamapps\common\the witcher 3` — Steam, Remastered, `bin\x64_dx12\witcher3.exe`
  w wersji **5.0.0.1044392**. Wiedzy o 4.x nie zakładaj, sprawdzaj w skryptach vanilli tej instalacji:
  `<gra>\content\content0\scripts\game\...` (tylko do odczytu; `plik:linia` w dokumentach dotyczą tej
  instalacji). Dodatki są w `content0`, katalogu `dlc` nie ma.
- **Kompilacja:** kompilatora poza grą nie ma. Gra kompiluje skrypty przy starcie i pokazuje błędy w oknie.
  Ostrzeżenia `[content0] ... not marked as abstract` / `has no autostate` są z vanilli — ignoruj.
- **Bramka przed grą:** przed każdym wdrożeniem `powershell -ExecutionPolicy Bypass -File tools/check.ps1` —
  aktualność wygenerowanej tabeli receptur, błędy reguł receptur, lint `.ws` (pułapki 1 i 2), brak danych gry
  w gicie, brak starej kopii moda w folderze gry.
- **Wdrożenie:** `powershell -ExecutionPolicy Bypass -File deploy.ps1 [-GameDir <ścieżka>]` (albo
  `deploy.bat`): `src/Heliotrop` → `<gra>\mods\modHeliotrop` (gra wczytuje z `mods\` tylko foldery
  zaczynające się od `mod`); usuwa też folder moda sprzed zmiany nazwy (dwie kopie = podwójne
  `@wrapMethod`, gra się nie skompiluje).
- **Dane gry:** XML-e wyciągane z bundli przez `tools/gamedata/bundle.py` do `tools/gamedata/x/`. Danych gry
  nie commituj (`tools/gamedata/x/`, `tools/recipes/data.json`).
- Pliki czytaj i zmieniaj narzędziami Read/Edit/Write — PowerShell 5.1 psuje polskie znaki
  (`Set-Content` zapisuje w ANSI).

## Struktura

```text
src/Heliotrop/content/scripts/local/     skrypty: Heliotrop_<Moduł>_<obszar>.ws (spis: dokument modułu)
tools/gamedata/                          wspólne dane gry: czytnik bundli, tabele lootu, x/ (gitignorowany)
tools/recipes/                           M1: tabela receptur → generator .ws (docs/alchemy.md)
tools/check.ps1                          bramka przed grą
tools/lint_ws.py                         lint .ws: pułapki 1 i 2 kompilatora
docs/                                    dokumentacja (spis w CLAUDE.md), docs/spec/ — koncepcja etapu
deploy.bat / deploy.ps1                  instalacja do folderu gry
```

## Konwencje

- Adnotacje kompilatora (`@wrapMethod`, `@replaceMethod`, `@addMethod`; działają też na metodach `private`
  i `final`) tylko w **nowych** plikach w `content\scripts\local\`. Plików vanilli nie nadpisujemy — mod
  nie wymaga Script Mergera.
- Wszystko własne ma prefiks `HT_`; plik skryptu należy do jednego modułu. Styl vanilli: taby, `if(...)`.
- Każdy punkt zaczepienia w vanilli ma wiersz w tabeli „Punkty zaczepienia” w dokumencie modułu.
- **Komentarz mówi, dlaczego kod jest taki. Nigdy nie mówi, skąd się wziął** (sesja, wersja, „wcześniej
  było…”) — historia jest w gicie.
- Kod, komentarze i commity po angielsku; dokumenty po polsku. Tekst w grze: istniejący klucz lokalizacji
  albo nowy wpis PL + EN.
- Nie kasuj danych, których nie rozumiesz.

## Pułapki kompilatora

1. W funkcji z `@wrapMethod` słowo `wrappedMethod` może wystąpić tylko raz — każde kolejne daje „Could not
   find function 'wrappedMethod'”. Najpierw ustal, co robić, potem jedno wywołanie.
2. Zmienne deklaruje się na początku funkcji — deklaracja po instrukcji to błąd kompilacji.
3. Kompilator vanilli nie mieści dużych funkcji (vanilla obchodzi to `HACK_NO_MEMORY_TO_COMPILE_*`) — stąd
   generator tnie tabelę receptur na jedną małą funkcję na recepturę.
4. Metody tablicy (`Size()` itd.) tylko na zmiennej — `F().Size()` na tablicy zwróconej z funkcji daje „Only
   arrays coming from variables can be modified”.

Pułapki mechaniki vanilli: dokument modułu. Pułapki testowe: [docs/testing.md](docs/testing.md#pułapki-testowe).
