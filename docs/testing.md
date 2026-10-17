# Testy w grze — Heliotrop

Test robi autor po wdrożeniu (`deploy.ps1`), na **zwykłym zapisie** z poznanymi recepturami (pułapki niżej).
Checklistę bieżącego wycinka aktualizuje gałąź, która zmienia kod; zaliczony punkt, który opisuje trwałe
zachowanie, przechodzi do „Potwierdzone”.

## Test dymny (po każdym wdrożeniu)

- [ ] Gra startuje bez błędów kompilacji moda; zapis się wczytuje.
- [ ] Medytacja nie uzupełnia posiadanej, niepełnej mikstury.
- [ ] Menu alchemii: odblokowana Jaskółka 1 pokazuje recepturę powielania (`Dwarven spirit`, 3× `Celandine`,
  `Drowner brain`); uwarzenie niepełnej mikstury daje max.

## Bieżąca checklista: zmiana nazwy na Heliotrop

- [ ] W `<gra>\mods` jest tylko `modHeliotrop`; test dymny przechodzi.
- [ ] Stół w Corvo Bianco i receptury startowe HoS / B&W działają jak przed zmianą (punkty M1 niżej).

## M1 — niesprawdzone punkty

Receptury:
- [ ] Jaskółka 1 nieodblokowana → pełna receptura (`Dwarven spirit`, 5× `Celandine`, `Drowner brain`); zaraz
  po uwarzeniu prawy panel pokazuje powielenie, bez zamykania menu.
- [ ] Mikstura z 0 dawek → receptura powielania; warzenie przy 0/x i 1/3 zabiera jej składniki i daje max.
- [ ] Posiadany Kot 2 (start dodatku albo po ulepszeniu) → Kot 1 w menu i w tooltipie z recepturą powielania
  (`Dwarven spirit`, 2× `Berbercane fruit`, `Allspice root`).
- [ ] Puszczyk 1 posiadany → powielenie: `Dwarven spirit`, 2× `Verbena`, bez jadu krabopająka.
- [ ] Ponowne warzenie poz. 2 i 3 bez przedmiotu niższego poziomu mikstury (Jaskółka 2: `Alcohest`,
  3× `Celandine`, 2× `Drowner brain`); poz. 3: `Alcohest` zamiast `White Gull 1`.
- [ ] Wywar: medytacja go nie odnawia; po wypiciu da się uwarzyć ponownie; przy 1/1 „Masz już wszystkie dawki”.
- [ ] Tooltip receptury w ekwipunku i przypięta receptura pokazują tę samą listę co menu.

Dawki i limity:
- [ ] Limity vanilli: Jaskółka 1 x/3, bomby poz. 1 x/2, wywar 1/1; Optymalizacja (`S_Alchemy_s08`) podnosi
  limit bomb, warzenie napełnia do nowego limitu; ulepszenie (Jaskółka 2) ma od razu max.
- [ ] Medytacja nie zużywa alkoholu.
- [ ] Zakup lub loot posiadanej mikstury → vanillowa odmowa; nowy przedmiot z lootu lub sklepu → max.

Degradacja (G2):
- [ ] Po usunięciu moda zapis się wczytuje; mikstura 0/x odnawia się medytacją; bomba ponad max schodzi
  przy użyciu.

Posiadanie daje recepturę, starty i stół:
- [ ] Zapis z Puszczykiem 0 dawek, bez jego receptury → po wczytaniu Puszczyk jest na liście alchemii
  z recepturą powielania.
- [ ] Nowa gra: po otrzymaniu Puszczyka w prologu jest na liście alchemii.
- [ ] Dodanie receptury z posiadania nie pokazuje komunikatu „Nowa receptura”.
- [ ] Kupiony u kupca albo wyjęty ze skrzyni consumable bez znanej receptury → od razu na liście alchemii
  (ryzyko: znacznik `is_initialized` przechodzi z przedmiotem i receptura dochodzi dopiero po wczytaniu).
- [ ] Nowa gra HoS: menu alchemii pokazuje receptury startowych przedmiotów (także poz. 1 i wywary), da się
  je uwarzyć ponownie.
- [ ] Corvo Bianco, stół włączony, medytacja: questowa mikstura lub bomba dostaje +1 ponad max, consumable nie.

## Potwierdzone w grze

- Mikstura z kompletem dawek pokazuje w prawym panelu i w komunikacie „Masz już wszystkie dawki”; przedmiot
  uwarzony na zawsze w vanilli — „Już masz ten przedmiot”.
- `@addMethod` działa na `CInventoryComponent`; `@wrapMethod` bez klasy na globalnej funkcji się kompiluje.
- Medytacja nie odnawia mikstur ani bomb (także na starcie HoS) i nie pokazuje komunikatu o odnowieniu.
- Posiadaną miksturę można uwarzyć ponownie; mikstura z 0 dawek zostaje w ekwipunku.
- Nowa gra B&W: menu alchemii od razu pokazuje receptury całego zestawu startowego; zapis bez tych receptur
  dostaje je po wczytaniu.
- Po zdjęciu skilla Optymalizacja vanilla przycina nadmiar bomb; zapis z nadmiarem pokazuje np. `5/3`, nie
  odnawia się, nadmiar schodzi przy użyciu.

## Pułapki testowe

- **Samodzielny start dodatku:** vanilla czyści receptury, mod dodaje tylko receptury startowych consumables —
  to nie jest stan do ogólnych testów alchemii.
- Mod nie pojawia się w zakładce „Mody” w grze ([powód](decisions.md#mod-poza-listą-modów-w-grze)); znak
  wczytania to test dymny.
- Wywar Wodnej Baby dodaje i zabiera dawki — vanilla; przy teście limitów nie mieć go aktywnego.
