# Roadmapa — Heliotrop

Co dalej: to, czego jeszcze nie zbudowano, i pytania czekające na autora. Koncepcja M2 i M3, kryteria
akceptacji i źródła: [spec](spec/heliotrop-spec.md). Rozstrzygnięcia: [decisions.md](decisions.md).

## Stan

- **M1 Alchemia** — działa w grze ([alchemy.md](alchemy.md)). Tabela receptur czeka na ocenę autora w zwykłej
  grze; część checklisty niesprawdzona ([testing.md](testing.md#m1--niesprawdzone-punkty)). Następny model:
  substancje zamiast konkretnych części potworów ([spec](spec/substancje.md)).
- **M2 Ekonomia, M3 Poziomy** — tylko koncepcja w specu.

## Następne kroki

- [ ] **1. Zmiana nazwy w grze:** test dymny po wdrożeniu `modHeliotrop`
  ([checklista](testing.md#bieżąca-checklista-zmiana-nazwy-na-heliotrop)); autor zmienia nazwę repo na GitHubie
  i katalogu lokalnego (`D:\Projekty\Heliotrop`) przy zamkniętej sesji, architekt ustawia `remote`.
- [ ] **2. Nadpisania XML** (spec, sekcja 3): czy DLC z nadpisaniem da się napisać ręcznie, bez REDkit,
  i wdrożyć `deploy.ps1`; czy luźny XML w `mods\` działa w 5.0. Próba: cena bazowa jednego przedmiotu.
  Gotowe, gdy: zmiana widoczna w tooltipie i u kupca, usunięcie DLC przywraca vanillę, zapis się wczytuje.
- [ ] **3. Research M2** z danych gry: wzór ceny u kupca i skupu, która dźwignia daje nadwyżkę, kto i gdzie
  sprzedaje jedzenie i alkohole z receptur, liczba R (mediana nagród za zlecenia). Wynik: `docs/economy.md`
  i tabela do decyzji autora.
- [ ] **4. Research M3** — niewiadome ze specu (sekcja 5): poziom NPC a statystyki, XP za zabójstwo i zadanie,
  krzywa XP, wyjątki, loot a poziom, poziom w UI, różnice między typami potworów. Wynik: `docs/levels.md`.
- [ ] **5. Research substancji** ([spec](spec/substancje.md#pytania-otwarte)): przełączanie źródła
  w slocie bez Flasha (test z logiem w grze), linia substancji w oknie łupu, poziom mikstury ze stężenia,
  tabele substancji z W1, szkic tabeli „źródło → substancja” i kilku receptur. Wynik: odpowiedzi w specu i pytania do autora.
- [ ] **M1 w praktyce** (przy okazji grania): autor odhacza checklistę M1. Ocena receptur powielania
  odpada — zastąpi je [model substancji](spec/substancje.md).

## Do decyzji autora

Ze specu (sekcja 6), w miarę postępu researchu: zależność od REDkit (po kroku 2); minimalna liczba kupców
alkoholu na region i progi kosztowe (po kroku 3); limit skoku poziomów Geralta za jedno zadanie, zakres różnic
między typami potworów, zasady dla wyjątków i sposób ukrycia poziomu w każdym miejscu UI (po kroku 4);
rozszerzenie zakresu o zioła i inne obszary. Model substancji: [pytania w specu](spec/substancje.md#pytania-otwarte)
(po kroku 5).

## Szlif

Brak.
