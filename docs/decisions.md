# Rozstrzygnięcia — Heliotrop

Rozstrzygnięcia autora z powodem. Odrzucone warianty są tu po to, żeby do nich nie wracać bez nowego
argumentu. Rozstrzygnięcie ma nazwę, nie numer; odwołanie to link do nagłówka. Zasady G1–G5 i A1–A3 są
w [README.md](../README.md). Pytania otwarte: [roadmap.md](roadmap.md#do-decyzji-autora). Mechanizm M1:
[alchemy.md](alchemy.md).

## Heliotrop

### Zakres Heliotropa
Mod obejmuje każdy obszar, który autor uzna za potrzebny do zmiany, pod warunkiem braku mod-smellu (G1):
M1 alchemia, M2 ekonomia jedzenia i alkoholu, M3 poziomy. Reszta — vanilla (G5), dopóki autor jej nie doda.
Moduły niezależne (G4), żeby każdą zmianę dało się wycofać osobno. Nazwa od znaku wiedźmińskiego z książek.

### Nadpisania XML
Gra 5.0 i REDkit 5.0 dodały nadpisania XML przez DLC z mounterem (`onConflict`: `default` = błąd, `replace`,
`extend`); tak mody zmieniają ceny bazowe i asortyment kupców bez skryptów. Dawny powód odrzucania zmian
w danych gry („bundle zamiast samych skryptów”) wygasł. Czy DLC da się napisać ręcznie, bez REDkit
i cookowania — do weryfikacji ([roadmap](roadmap.md)); zależność od REDkit rozstrzyga autor.

## Alchemia

### Warzenie napełnia do limitu
Uwarzony przedmiot można warzyć ponownie, gdy brakuje choć jednej dawki. Powody: dolewka przy 2/3 kosztuje
tyle co przy 0/3 — jak medytacja w vanilli; skille limitu zyskują sens (większa pojemność = tańsza dawka); nowy
poziom mikstury od razu ma max, bez przenoszenia dawek. Odrzucone: 1 warzenie = 1 dawka; uzysk kilku sztuk.

### Limit jak w vanilli
Atrybut `ammo` wg poziomu mikstury + bonusy vanilli (`S_Alchemy_s08`, `EET_Mutagen03`, `EISB_RedWolf_2`,
`S_Perk_20`); wywary 1. Powód: spójność z [warzeniem do limitu](#warzenie-napełnia-do-limitu) i z opisami
skilli w grze. Odrzucone: stałe 3 (psuło opisy skilli); baza 3 + bonusy.

### Poziomy mikstur jak w vanilli
Wyższy poziom mikstury usuwa niższy, niższego nie można warzyć, mając wyższy.

### Zakres systemu
Mikstury, bomby, wywary — medytacja nie ma odnawiać niczego alchemicznego. Oleje vanilla: przedmiot oleju się
nie zużywa, więc nie łamie spójności. Przedmioty z tagiem `Quest` poza systemem. Odrzucone: oleje jako
zużywalne — nowa mechanika zamiast zmiany źródła dawek.

### Alkohol tylko jako składnik
W recepturze stały, ×1; zużywa się szybciej niż w vanilli ([alchemy.md](alchemy.md#obecna-tabela)). Wyzwalacz
powrotu (zdobywanie alkoholu trudne albo irytujące) jest spełniony: u kupców brakuje części alkoholi albo są
bardzo drogie (np. spirytus krasnoludzki do Jaskółki). Reakcja: rebalans ceny i dostępności w M2
([dźwignie cenowe](#dźwignie-cenowe)). Odrzucone, dopóki pomiary po M2 nie pokażą, że rebalans nie wystarcza:
powielenie podstawia najtańszy posiadany alkohol, jak medytacja.

### Odblokowanie i powielenie
Pierwsze warzenie za pełną recepturę, każde kolejne za krótszą. Powód: inaczej każde warzenie (części
potworów, rzadkie minerały) byłoby kilkukrotnie droższe niż jednorazowe w vanilli. Sygnałem jest sama lista
składników — precedens vanilli: poziomy mikstur 1/2/3 mają różne listy bez wyjaśnień. Odblokowanie =
posiadanie przedmiotu, także z 0 dawek: bez danych w zapisie, a mikstur nie da się sprzedać ani wyrzucić.
Pozyskanie poza warzeniem też odblokowuje, posiadanie wyższego poziomu mikstury — też (ulepszenie zużywa
niższy poziom; starty dodatków dają poz. 2 z recepturą poz. 1). Odrzucone: znacznik `isNew` — menu alchemii go nie rysuje.

### Warzenie tylko w menu alchemii
Odrzucone: medytacja warzy z zapasu składników — ciche zabieranie składników jest niejawne i myli.

### Pozyskanie poza warzeniem jak w vanilli
Nowy przedmiot z lootu, zakupu, questu czy startu dostaje max; posiadany z lootu i zakupu jest odrzucany
(„already cooked”), z questu — napełniany do max (`AddItemQuest`, `quest_function.ws:2012-2016`).
Powód: gotowych mikstur w świecie i tak prawie nie ma (poz. 2/3 wcale). Odrzucone: z lootu 1 dawka, posiadany +1.

### Blokada warzenia w walce
Jak w vanilli (`IsInCombat`), łagodniejsza niż medytacji (`IsThreatened`); nie zrównywać. Skille limitu
decydują o liczbie bomb na jedną walkę, a dodatkowe dawki trzeba opłacić składnikami.

### Nadmiar ponad limit zostaje
Nie przycinamy go przy odczycie — przy wczytywaniu zapisu bonusy limitu mogą być jeszcze nieprzywrócone →
trwała utrata dawek. Nadmiar schodzi przy użyciu; warzenie zablokowane do spadku poniżej limitu.

### Stół w Corvo Bianco bez premii
Consumables nie dostają premii stołu (+1 ponad max przy odnawianiu = dawka bez warzenia, A1); mikstury
i bomby questowe dostają ją jak w vanilli (A3). Odrzucone: stół wyłączony dla wszystkich; warzenie przy stole
daje max + 1 — dawka ponad limit to nowa mechanika.

### Rzadkie składniki nie trafiają do sklepów
Części potworów i mutageny nie dochodzą do asortymentu kupców: zielarze sprzedają zioła, karczmy i kupcy —
alkohol i jedzenie, mistrzów alchemii w grze nie ma. Powód: wiarygodność świata — pięć mutagenów Katakana
na półce to pięć zabitych Katakanów. Odrzucone: podaż rzadkich składników przez sklepy jako lek na grind.

### Wywar Wodnej Baby jak w vanilli
Darmowa dawka przy nałożeniu i utrata opłaconej przy wygaśnięciu zostają (A3).

### Posiadanie daje recepturę
Posiadany consumable ma znaną recepturę: brakującą dodaje się po cichu przy dodaniu przedmiotu i przy
każdym wczytaniu zapisu. W vanilli posiadaną miksturę odnawia medytacja, w modzie dawki daje tylko warzenie,
więc przedmiot bez receptury byłby jednorazowy (quest prologu daje Puszczyka, starty HoS / B&W ok. 20
przedmiotów, dalej bomby dwimerytowe, Czarna Krew, Jaskółka). Po cichu, bo vanilla też nie ogłasza dodania
consumable; receptury te liczą się do statystyk osiągnięć. Odrzucone: łatanie przypadek po przypadku
(źródeł w questach nie da się wyliczyć); komunikat „Nowa receptura”; receptura tylko dla poz. ≥ 2 (nie
pokrywa poz. 1 i wywarów); warzenie bez receptury (niespójność menu i tooltipów).

### Przedmioty specjalne poza systemem
`Pops Antidote` (przedmiot zadania q303 bez tagu `Quest`) i `ReinaldsPhiltre` (bez receptury) zostają
vanilla, jak `Snow Ball` / `Village drink`. Feromony i `Killer Whale 1` (zwykłe receptury z lootu i sklepów)
są w systemie.

### Tekst przy pełnej kieszeni
Consumable z kompletem dawek dostaje w komunikacie i w prawym panelu menu „Masz już wszystkie dawki” /
„Already fully stocked” i stoi pod filtrem według składników („Posiada” / „Brak składników”), nie pod
„Już wykonane”. Powód: vanillowy „Już masz ten przedmiot” i „Już wykonane” znaczą „uwarzone na zawsze” —
zostają dla niższych poziomów wypartych przez posiadany wyższy (mikstura to jedna linia). Tekst wg języka
gry w skrypcie (PL, reszta EN), bo `.w3strings` są szyfrowane i nie ma narzędzia. Odrzucone: czwarty filtr
„Uzupełniono” — wymaga zmian we Flashu; ukrycie niższych poziomów — łamie vanillowy filtr bez potrzeby.

### Dwa poziomy mikstury naraz na liście
Niepełna Jaskółka 1 (dolewka) i znana receptura Jaskółki 2 (ulepszenie) widoczne obok siebie; w ekwipunku
nigdy obie. Odrzucone: ukrywanie niższego poziomu przy znanej wyższej recepturze.

## Receptury

### Receptury ręcznie w tabeli
Receptury ręcznie dopracowane w tabeli, nie liczone regułą w grze; do moda trafia generowany `.ws`. Powód:
reguła dawała kolizje i odbierała miksturom symbolikę. Odrzucone reguły: próg ceny bez dzielnika ilości
(poz. 3 był pułapką kosztową); reguła powszechności składników (nie tanieją receptury z samych powszechnych
składników); „wyrzuć najdroższy składnik” (zostawia rzadkie, nierówne oszczędności).

### Podmiany składników
Obie receptury projektujemy razem; powielenie nie musi być podzbiorem pełnej, a podmiany są zalecane, jeśli
zachowują unikatowość. Pełna receptura też może się zmienić. Odrzucone: dynamiczna podmiana wg ekwipunku —
mod-smell.

### Części potworów według wysiłku
Część z wysiłkiem 3 (`Ghoul blood`, `Drowner brain`, `Drowned dead tongue`, `Nekker heart`, `Arachas venom`,
`Alghoul bone marrow`) zostaje w powieleniu; wysiłek 4–5 → tematyczny zamiennik. To samo dla mutagenów
w wywarach: zostają tylko mutageny południcy i nocnicy (wysiłek 3), zamiennik jest składnikiem sygnaturowym.
Powód: pospolita część to logistyka jak zebranie zioła (W1), rzadka — osobne polowanie przy każdym powieleniu.
Wyzwalacz powrotu: polowanie na pospolite części okazuje się uciążliwe. Odrzucone: powielenie bez części.

### Powielenie bez przedmiotu niższego poziomu
Pełna receptura poz. 2/3 zużywa przedmiot niższego poziomu, a niższego nie wolno warzyć, mając wyższy
([poziomy mikstur](#poziomy-mikstur-jak-w-vanilli)) — z nim ponowne warzenie byłoby niemożliwe.

### Wysiłek receptury
Σ (wysiłek składnika − 1) × ilość, obok maksimum. Wysiłek składnika 1–5 liczy `ingredients.py` z danych gry,
bez ręcznych wyjątków. Powód: składnik z każdego sklepu nic nie kosztuje, a każda część potwora to kolejne
zabicie. Odrzucone: suma poziomów bez ilości.

### Składnik sygnaturowy
Powielenie każdej rodziny ma składnik, którego nie ma w powieleniu żadnej innej rodziny tego rodzaju (alkohol
i proszek się nie liczą); identyczny zestaw dwóch rodzin jest błędem. Powód: wymóg różnicy > 1 składnika
wydłużałby powielenie, a ono ma nie boleć.

## Ekonomia

### Dźwignie cenowe
Przyjęte: najpierw dźwignie najmniej ingerujące: cena bazowa i asortyment przez [nadpisania XML](#nadpisania-xml).
Skrypt na ścieżce ceny tylko z uzasadnieniem tutaj. Powód: mody zmieniające cenę w transakcji miały błędy
(zakup niemożliwy przy zasobach na cenę vanillową, transakcje za zero) — mod-smell.

### Ekonomia ziół jak w vanilli
Ceny ziół u kupców i ilość ziół w lootcie bez zmian; zioła poza M2 do osobnej decyzji autora. Powód: koszt
powielenia reguluje [tabela receptur](#receptury-ręcznie-w-tabeli). Dawny drugi powód (zmiana wymagała bundli)
wygasł wraz z [nadpisaniami XML](#nadpisania-xml). Odrzucone (do decyzji autora): tańsze zioła, więcej ziół.

## Poziomy

### Poziom bojowy i poziom XP
Decyzja autora: poziomy przeciwników i zalecane poziomy zadań są mechanicznie ukryte; niżsi od Geralta dostają
jego poziom, wyżsi są obniżani do niego (furtka na inne rozwiązanie, jeśli badanie pokaże problem). Przyjęte:
poziom bojowy (= poziom Geralta) steruje statystykami, poziom XP zostaje vanillowy z danych i steruje karą XP;
w UI oba ukryte. Powód: samo usunięcie poziomów z danych
zniosłoby karę za nadmiar poziomu i otworzyło grind. Odrzucone: vanillowe skalowanie — podnosi tylko niższych.

## Projekt

### Bez wydania
Mod nie trafia na Nexusa ani mod.io; nie ma paczki, numeru wersji ani strony moda. Autor gra sam, publiczne
repozytorium wystarcza. Odrzucone: paczka zip z wersją 1.0 i tagiem w gicie, strona moda dla gracza.

### Mod poza listą modów w grze
Zakładka „Mody” w grze 5.0 to przeglądarka mod.io: lista pochodzi z natywnego `GetInstalledModList`
(`modHandlerSystem.ws:111`) i zawiera tylko subskrypcje mod.io. Mod z folderu `mods` się do niej nie dopisze.
Odrzucone: wydanie przez mod.io / REDkit ([bez wydania](#bez-wydania)).
