# Heliotrop — specyfikacja zakresu

Projekt ConsumableAlchemy zmienia nazwę na **Heliotrop** (od znaku wiedźmińskiego z książek) i rozszerza zakres poza alchemię. Dokument opisuje cele, ograniczenia, fakty i kryteria akceptacji. Sposób realizacji, kolejność i metody ustala orkiestrator. Czytaj razem z `README.md`, `CLAUDE.md` i `docs/decisions.md`. Gdzie ten dokument jest z nimi sprzeczny, wygrywa on, a sprzeczności usuwasz (sekcja 7).

**Status informacji:** *Decyzja autora* — nie zmieniaj bez pytania. *Przyjęte* — propozycja, autor może zmienić. *Fakt (źródło)* — z zewnątrz (mody, wiki, CDPR), nie z tej instalacji. *Do weryfikacji* — sprawdź w grze albo w danych (Remastered 5.0.0.1044392, skrypty w `<gra>\content\content0\scripts\game\...`), nie z pamięci ani z modów 4.x. Gdy litera i intencja się rozjeżdżają, powiedz to autorowi. Konwencje repo bez zmian.

## 1. Zakres i zasady

Mod obejmuje każdy obszar, który autor uzna za potrzebny do zmiany, pod warunkiem że gracz nie widzi śladu moda.

| Moduł | Zakres | Status |
|---|---|---|
| M1 Alchemia | alchemia zużywalna (dawki tylko z warzenia) | działa |
| M2 Ekonomia | ceny i dostępność jedzenia oraz alkoholu u kupców | do zrobienia |
| M3 Poziomy | poziomy przeciwników i zadań, XP | do zrobienia |

Zioła, oleje, ekwipunek, craft i reszta ekonomii są poza zakresem, dopóki autor ich nie doda.

**Zasady globalne:** G1 wygląda jak vanilla (zero własnego renderowania, tylko wpisy PL + EN w istniejących miejscach UI). G2 save bez śladu moda (mod nie zapisuje nic własnego). G3 zgodność z innymi modami nie jest wymogiem. G4 moduły są niezależne i da się je usunąć osobno. G5 poza zakresem modułu jest vanilla. Dotychczasowe zasady 1–2 z README (dawki tylko z warzenia, odblokowanie i powielenie) dotyczą wyłącznie M1.

**Mod-smell** to coś, co gracz może zobaczyć bez porównania z vanillą: nowy element UI, rozbieżność między UI a faktycznym działaniem (np. cena z tooltipu ≠ pobrana), zachowanie łamiące wiarygodność świata albo tekst bez wpisu PL + EN. Każdy moduł ma w kryteriach punkt „brak mod-smellu”.

**Terminologia.** „Poziom” bez przydawki jest zabroniony. Używaj: poziom mikstury (1–3), poziom Geralta, poziom przeciwnika (vanilla), poziom bojowy (steruje statystykami po zmianach M3), poziom XP (steruje karą XP), poziom zadania.

## 2. Zmiana nazwy

- Nazwa w kodzie i ścieżkach: `Heliotrop`. Zmiana obejmuje wszystko: repo, remote, katalog, folder wdrożenia (`mods\modHeliotrop`), pliki `.ws`, prefiks `CA_` (jeden globalny w zamian), skrypty, dokumenty, komentarze. Historii git nie przepisujesz. Rename repo i katalogu lokalnego wykonuje autor.
- **Ograniczenie:** stary folder `mods\modConsumableAlchemy` nie może współistnieć z nowym (podwójne `@wrapMethod` zepsują grę), więc wdrożenie musi go usuwać, a bramka przed grą wykrywać.
- **Ograniczenie:** save bezpieczny. Zweryfikuj brak pól `saved` i `@addField` zapisujących stan. Jeśli są, zgłoś autorowi.

**Kryteria:** grep bez względu na wielkość liter po `consumablealchemy|consumable alchemy|CA_` daje zero trafień poza historią gita. `tools/check.ps1` przechodzi, gra startuje bez nowych błędów, a stan sprawdzony przez autora w grze (receptury, stół w Corvo Bianco, starty HoS i B&W) jest bez zmian.

## 3. Nadpisania XML

**Fakt (źródło).** Remastered (29.09.2026) i REDkit 5.0 dodały nadpisania XML przez DLC z mounterem, z `onConflict` (`default` = błąd, `replace`, `extend`). Istniejące mody tak zmieniają ceny bazowe i asortyment kupców bez skryptów. Instalują się w katalogu głównym gry (struktura DLC), nie w `mods\`. Starsze mody z XML, skryptami i w3strings przestały działać po aktualizacji, dopóki nie zostały zaktualizowane przez REDkit. Dawny powód odrzucenia XML w decisions („bundle zamiast samych skryptów”) wygasł.

**Do weryfikacji:** czy strukturę DLC da się napisać ręcznie, bez REDkit i cookowania, i wdrożyć `deploy.ps1` (katalogu `dlc` dziś nie ma) oraz czy luźny XML w `mods\` działa w 5.0.

**Kryteria:** zmiana ceny bazowej jednego przedmiotu jest widoczna w grze (tooltip i kupiec), brak nowych błędów, usunięcie folderu DLC przywraca vanillę, istniejący zapis się wczytuje.

## 4. M2 Ekonomia

**Problem (obserwacje autora).** U kupców brakuje części alkoholi albo są bardzo drogie mimo że zużywalne (np. spirytus krasnoludzki do Jaskółki). Jedzenie bez lootowania się kończy, a u kupców woda, chleb czy pieczony kurczak kosztują kilkadziesiąt koron za sztukę, czyli setki albo tysiące przy kilkunastu sztukach. Punkt odniesienia autora to nagroda 200–250 koron za typowe zlecenie, ale to **szacunek**. Spec używa liczby **R** policzonej z danych (mediana nagród za zlecenia). Po zmianie alchemii alkohol jest składnikiem i zużywa się szybciej niż w vanilli. Wyzwalacz powrotu z decisions („Alkohol tylko jako składnik”) jest więc spełniony i trzeba to w decisions zapisać.

**Fakty (źródła, do weryfikacji).** Cena u kupca ≠ cena bazowa: społeczność podaje narzut do ok. 540%, zależny od strefy, kategorii kupca, importu i targowania. Kupcy skupują po ok. 20–41,5% wartości. Mody zmieniające cenę w ścieżce transakcji miały błędy: niemożność kupna bez zasobów na cenę vanillową i transakcje za zero.

**Cele i ograniczenia:**
- Zakres: jedzenie i alkohole. Zioła vanilla do osobnej decyzji.
- *Przyjęte:* preferuj dźwignie najmniej ingerujące (cena bazowa i asortyment przez XML). Skrypt na ścieżce ceny tylko z uzasadnieniem w decisions.
- *Przyjęte:* wariant „powielenie podstawia najtańszy alkohol” zostaje odrzucony, dopóki pomiary po wdrożeniu nie pokażą, że rebalans nie wystarcza.
- Do ustalenia z danych: jak liczona jest cena u kupca i skupu, która dźwignia odpowiada za nadwyżkę, kto i gdzie sprzedaje jedzenie i alkohole z receptur, wartość R.

**Kryteria akceptacji:**
1. Brak arbitrażu: najniższa cena sprzedaży graczowi u dowolnego kupca ≥ najwyższa cena skupu u dowolnego kupca.
2. Cena ≥ 1 korona.
3. Tooltip pokazuje cenę bazową, a zakup pobiera dokładnie cenę pokazaną (test przy zasobach równych tej cenie).
4. Każdy alkohol z receptury jest dostępny u kupców w każdym regionie osiągalnym w fazie gry, w której receptura jest dostępna (minimalną liczbę kupców ustala autor po zbadaniu danych).
5. Zapis się wczytuje. Odwiedzeni kupcy dostaną nowy asortyment dopiero przy restocku.
6. Brak mod-smellu.

**Progi kosztowe (punkt wyjścia do kalibracji, nie wartości docelowe):** zapas 10–15 porcji jedzenia ≤ ok. 10–15% R, jedna sztuka alkoholu do mikstury ≤ ok. 3% R.

## 5. M3 Poziomy

**Problem.** W vanilli, nawet na najwyższym poziomie trudności, gra deklaruje otwarty świat, ale większość obszarów blokuje poziomem. Na Skellige zalecany poziom to ok. 16, mimo że fabuła nie zabrania tam jechać, a pierwszy przypadkowy pies, utopiec czy bandyta jest o ok. 10 poziomów nad Geraltem i zabija go. Vanillowa opcja skalowania wrogów podnosi tylko niższych i nie obniża wyższych.

**Wzorzec: Cyberpunk 2077, aktualizacja 2.0 (fakt, źródło).** Wszyscy NPC skalują się do poziomu gracza, a jednocześnie archetypy dostały niski, średni albo wysoki pancerz, usunięto odporności zwykłych NPC, a loot też skaluje się do poziomu. Rozróżnienie typów przeniesiono z poziomu na inne atrybuty.

**Założenia:**
- *Decyzja autora:* mechanicznie ukrywamy poziomy przeciwników i poziomy zalecane dla zadań. Niżsi od Geralta dostają jego poziom, wyżsi są obniżani do jego poziomu. Autor zostawia furtkę na inne rozwiązanie, jeśli badanie pokaże problem.
- *Przyjęte:* poziom bojowy (= poziom Geralta) steruje statystykami, a poziom XP zostaje vanillowy (z danych) i steruje karą XP. Ukrywamy w UI oba. Samo usunięcie poziomów z danych usunęłoby karę za nadmiar poziomu i otworzyło grind.
- *Ograniczenie UI:* ukrywamy tylko przez dane ze skryptu, bez zmian we Flashu (brak narzędzi). Gdy się nie da, fallback to poziom równy poziomowi Geralta, bez ikon czaszki.

**Fakty (źródła, do weryfikacji).** XP za zadanie jest stały i obcinany (do 5%) przy dużym nadmiarze poziomu Geralta (wiki: od różnicy 6, od patcha 4.0 od 10). Zabójstwa są karane podobnie. Czy zabójstwo wyższego poziomu daje premię, źródła są sprzeczne. Mod skryptowy dla 4.04 obniżał wrogów do poziomu gracza przez vanillową opcję skalowania, więc zrównanie jest wykonalne, ale kod z 4.x nie jest przenośny. Pułapki z prior art: wyjątki (dżin, minigra na pięści, segmenty Ciri), słabe NPC (strażnicy, cywile) zadają nadmierne obrażenia po podbiciu, jednolity poziom zaciera różnice między potworami (utopiec staje się podobny do gryfa).

**Niewiadome do ustalenia z danych:**
- gdzie liczony jest poziom NPC, jak wpływa na HP, obrażenia i odporności i czy istnieje wzór różnicy poziomów,
- funkcje XP za zabójstwo i zadanie oraz krzywa XP na poziom Geralta (nie zakładaj, że wykładnicza). Obawa autora: jedno zadanie wysokiego poziomu wykonane za wcześnie wywinduje Geralta o kilka poziomów naraz,
- wyjątki do zrównania (bossowie scenariuszowi, minigry, Ciri, NPC nieśmiertelni, strażnicy, zwierzęta, konie),
- zależność lootu i przedmiotów u kupców od poziomu i co się zmieni po zrównaniu,
- gdzie UI pokazuje poziom i czy da się go ukryć przez dane,
- jak zachować różnice między typami potworów (np. tabela generowana z danych vanilli). Rozwiązanie ma dopuszczać offset per typ.

**Kryteria akceptacji:**
1. Geralt na poziomie początkowym przechodzi przez Skellige bez natychmiastowej śmierci od przypadkowego przeciwnika.
2. XP z zadania i zabójstwa ≤ vanilla przy tym samym poziomie Geralta. Kara za nadmiar działa według poziomu XP, a ewentualna premia jest ograniczona do 100%.
3. Skok poziomów za jedno zadanie wykonane na poziomie początkowym mieści się w limicie ustalonym przez autora.
4. Utopiec na poziomie N jest wyraźnie słabszy niż gryf na poziomie N.
5. Minigry, Ciri, walki scenariuszowe i NPC z flagami fabularnymi nie psują się.
6. Brak widocznego poziomu przeciwnika i zadania (albo fallback z założeń).
7. Zapis się wczytuje, a usunięcie modułu przywraca vanillę.
8. Brak mod-smellu.

## 6. Decyzje zostające przy autorze

Zależność od REDkit, minimalna liczba kupców alkoholu na region i ostateczne progi kosztowe, limit skoku poziomów i zakres różnic między typami potworów, zasady dla wyjątków i sposób ukrycia poziomu w każdym miejscu UI oraz rozszerzenie zakresu o zioła i inne obszary.

## 7. Sprzeczności do usunięcia w dokumentach repo

- **README:** zdanie „Mod zmienia jedno: skąd biorą się dawki” i zasada 4 przestają być globalne. Rozdziel zasady na globalne i modułowe. Rozdziel „poziom mikstury” od pozostałych poziomów. Opisz M2 i M3.
- **`decisions.md`:** „Ekonomia ziół jak w vanilli” — zmień uzasadnienie (XML override znosi dawny powód), zioła zostają poza zakresem, historii nie usuwaj. „Alkohol tylko jako składnik” — zapisz spełnienie wyzwalacza, obserwację i reakcję. „Poziomy jak w vanilli” — zmień nazwę na „Poziomy mikstur jak w vanilli”. Dodaj wpisy o zakresie Heliotropa, rozdziale poziomu bojowego i XP, ewentualnej zależności od REDkit i wyborze dźwigni cenowych.
- **`docs/testing.md`** i **`docs/architecture.md`:** kryteria jako testy, nowe punkty zaczepienia w tabeli.

## Źródła

Nadpisania XML: `nexusmods.com/witcher3/mods/13331`, `.../14153`, `mod.io/g/the-witcher-3/r/what-does-the-remaster-mean-for-modding`. Ceny: `.../3097`, `.../7473`, `.../13754`, `witcher.fandom.com/wiki/The_Witcher_3_merchants`. Skalowanie wrogów: `.../7568`, `.../3039`, `.../3961`, `.../7464`. XP: `witcher.fandom.com/wiki/Talent_point`. Cyberpunk 2.0: `purexbox.com/news/2023/09/cyberpunk-2077-update-2-0-now-live-on-xbox-here-are-the-patch-notes`.
