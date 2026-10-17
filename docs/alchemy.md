# M1 Alchemia

Jak moduł działa, na czym opiera się w vanilli, dane receptur i narzędzia. Zasady A1–A3 i słownik:
[README.md](../README.md). Powody: [decisions.md](decisions.md#alchemia). Adresy vanilli to nazwa funkcji plus
`plik:linia` w skryptach instalacji 5.0.0.1044392. „Poz.” w tym dokumencie = poziom mikstury.

Skrypty (`src/Heliotrop/content/scripts/local/`): `Heliotrop_Alchemy_common.ws` (klasyfikacja, tekst przy
pełnej kieszeni), `_inventory.ws` (blokada odnawiania, alkohol i powiadomienia, stół w Corvo Bianco),
`_brewing.ws` (menedżer i menu alchemii), `_recipes.ws` (wybór receptury), `_owned.ws` (receptury
posiadanych consumables), `_recipes_table.ws` (generowany z tabeli receptur, nie edytować ręcznie).

## Klasyfikacja — `HT_IsConsumableItemName`

Consumable = singleton **i** (bomba (`category == petard`) **lub** tag `Potion` — także wywary z tagiem
`Mutagen`), z wyłączeniem: `Snow Ball`, `Tutorial Bomb`, `Village drink`, `Pops Antidote`, `ReinaldsPhiltre`
([przedmioty specjalne](decisions.md#przedmioty-specjalne-poza-systemem)), tag `Quest`, tag `NoAdditionalAmmo`
(bomby z farbą `q703_paint_bomb_*`), `TAG_INFINITE_AMMO`. `HT_IsConsumableItem(id)` (`@addMethod` na
`CInventoryComponent`) dodatkowo wymaga inwentarza wiedźmina (`W3PlayerWitcher`, nie `thePlayer` — [niżej](#posiadany-consumable-znana-receptura)). W systemie są też `Killer Whale 1` i feromony
(zwykłe receptury z lootu i sklepów). Limit jest [vanillowy](decisions.md#limit-jak-w-vanilli).

## Punkty zaczepienia

| Mechanika | Vanilla | Mod |
|---|---|---|
| Każde odnawianie (medytacja `MeditationRestoring` `playerWitcher.ws:10249`, łóżko, stół, `RecoverGeralt`, NG+ `:1191`, tutorial) przechodzi przez `SingletonItemRefillAmmo` (`inventoryComponent.ws:3575`) | ustawia max | `@wrapMethod`: zainicjalizowany consumable (`is_initialized != 0`) → nic; reszta → vanilla; inicjalizacja nowego consumable (`OnItemAdded` `:4817`) → vanilla, potem [receptura](#posiadany-consumable-znana-receptura) |
| Inicjalizacja: `OnItemAdded` (`inventoryComponent.ws:4817`) woła odnawianie, potem `is_initialized = 1` | max | vanilla |
| Limit: `SingletonItemGetMaxAmmo` (`:3779`) | atrybut `ammo` + bonusy | bez zmian |
| Nadmiar ponad limit | przycina tylko przy zmianie skilla/zestawu (`SkillReduceBombAmmoBonus`, `r4Player.ws:11743`) | bez zmian ([powód](decisions.md#nadmiar-ponad-limit-zostaje)) |
| Alkohol i powiadomienia: `SingletonItemsRefillAmmo` (`:3641`) / `NoAlco`, sterowane prywatnym `HasNotFilledSingletonItem` (`:3712`) | | `@replaceMethod HasNotFilledSingletonItem`: pomija consumables |
| Tutorial „uzupełnij alkoholem”: `SingletonItemRemoveAmmo` (`:3749`) dodaje fakt `tut_alch_refill` | | `@replaceMethod`: nie dla consumables |
| Stół w Corvo Bianco: `ManageSingletonItemsBonus` (`:3832`) z `ApplyAlchemyTableBuff` (`quest_function.ws:7927`) | +1 ponad max | `@replaceMethod`: kopia vanilli z pominięciem consumables |
| Wczytanie zapisu: `ApplyPatchFixes` (`playerWitcher.ws:738`, wołane przy `spawnData.restored`, `:365`) | poprawki zapisów | `@wrapMethod`: uczy receptur posiadanych consumables ([niżej](#posiadany-consumable-znana-receptura)) |
| Loot i zakup: `GiveItemTo` (`:745`) | posiadany singleton → odmowa „already cooked” | bez zmian ([powód](decisions.md#pozyskanie-poza-warzeniem-jak-w-vanilli)) |
| Czy wolno warzyć: `W3AlchemyManager.CanCookRecipe` (`alchemyManager.ws:141`) | `EAE_CannotCookMore` dla posiadanych | `@replaceMethod`: posiadany consumable zablokowany tylko przy pełnej kieszeni |
| Warzenie: `CookItem` (`alchemyManager.ws:208`) | nowy przedmiot max, posiadany bez zmian | `@wrapMethod`: po vanilli każdy egzemplarz poniżej limitu → `SingletonItemSetAmmo(max)` |
| Próba warzenia: `CR4AlchemyMenu.CreateItem` (`alchemyMenu.ws:332`) | `panel_alchemy_exception_already_cooked` | `@wrapMethod`: przy pełnej kieszeni `HT_FullStockText` bez wołania vanilli; po warzeniu przeładowanie listy |
| Pozycje menu: `CR4AlchemyMenu.PopulateData` (prywatna, `alchemyMenu.ws:386`) | `cantCookReason` z `AlchemyExceptionToString` (`:505`) | `@replaceMethod`, kopia vanilli; przy pełnej kieszeni `cantCookReason` = `HT_FullStockText`, a `canCookStatusForFilter` według składników (`HT_HasIngredients`) — pozycja pod „Posiada / Brak składników” zamiast „Już wykonane” |
| Składniki receptury | | [sekcja niżej](#receptury-wybór-i-tabela) |

## Receptury: wybór i tabela

`HT_GetRecipeIngredients(recipe)` zwraca składniki, które gracz płaci teraz: `HT_GetTableIngredients(name,
isCopy, out ingredients)` z generowanej tabeli. `isCopy` = przedmiot odblokowany (`HT_IsCopyRecipe`:
consumable i `GetItemQuantityByName > 0` albo w ekwipunku ten sam przedmiot wyższego poz., po nazwie „Rodzina N”;
wywary bez poziomów) → receptura powielania, inaczej pełna. Receptury spoza tabeli (oleje,
questowe) → vanillowe `requiredIngredients`. Klucz: nazwa receptury (`name_name` z XML, `Recipe for Swallow 1`).

Generowany plik: dyspozytor → po jednej funkcji ze `switch` na `name` na rodzaj (`_Potion` / `_Bomb` /
`_Decoction`) → po jednej małej funkcji na recepturę (`HT_TableRecipe_*`) — duże funkcje nie mieszczą się
w kompilatorze (`HACK_NO_MEMORY_TO_COMPILE_*`, `gameEffectManager.ws:201`).

**Każde miejsce, które czyta składniki, idzie przez `HT_GetRecipeIngredients`** (zasada A2):
- `W3AlchemyManager.GetRecipe` (`@replaceMethod`) — dla `CanCookRecipe`, `CookItem`, `GetRequiredIngredients`.
- `W3AlchemyManager.GetRecipes` (`@wrapMethod`) — lista w menu (`m_recipeList[id].requiredIngredients`,
  `alchemyMenu.ws:605`).
- globalna `getAlchemyRecipeFromName` (`alchemyManager.ws:534`; `@wrapMethod` bez klasy) — tooltip receptury
  (`guiBaseInventoryComponent.ws:776`), przypięta receptura (`inventoryMenu.ws:4464`, `guiTooltipComponent.ws:714`).
- `CR4AlchemyMenu.CreateItem` — vanilla przeładowuje listę tylko dla `level > 1` (`alchemyMenu.ws:351`), a po
  odblokowaniu lista musi się przeliczyć także dla poz. 1.

Dwa miejsca czytają pełną recepturę wprost z XML, z pominięciem moda — nie łatane, póki pełna receptura
w tabeli = vanilla: tutorial alchemii `AddThunderBoltIngredients` (`quests\tutorialManager\UITutorials\alchemy.ws:195`,
metoda stanu) i stół do rozkładania mutagenów (B&W, `gameplay\interactive\mutagenDismantlingTable.ws:17-60`).
W3 nie ma zamienników składników: `CanCookRecipe` sprawdza po nazwie.

## Mechanika vanilli istotna dla modułu

- **Menu:** `GetRecipes` wymusza `forceAll = true` (`alchemyManager.ws:398`) — widać wszystkie poznane
  receptury, także niższego poziomu (blokuje je `CanCookRecipe`). Status `EAE_CannotCookMore` chowa pozycję
  pod filtrem „Już wykonane” (Flash, domyślnie wyłączony; `canCookStatusForFilter`, `alchemyMenu.ws:459/514`).
  Filtr czyta osobny status (`canCookStatusForFilter`, z `CanCookRecipe(…, true)`, `:459`), więc filtr
  i napis/blokadę (`canCookStatus`, `cantCookReason`) da się ustawić niezależnie.
- **Tekst „already cooked”** (`AlchemyExceptionToString`, `alchemyTypes.ws:103`) trafia do menu, komunikatu
  przy warzeniu i HUD przy lootcie posiadanego singletona (`inventoryComponent.ws:777`, bez zmian).
- **Receptury od startu nowej gry** (`playerWitcher.ws:260`): Jaskółka 1, Kot 1, Biały Miód 1, Samum 1,
  Kartacz 1, oleje na upiory i trupojady, Alcohest.
- **Walka:** warzenie zablokowane przy `IsInCombat()` (`alchemyManager.ws:156`); medytacja przy `IsThreatened()`.
- **Alkohol w medytacji:** 1 sztuka najtańszego `StrongAlcohol` na całą medytację
  (`GetAlcoholForAlchemicalItemsRefill`, `playerWitcher.ws:5621`).
- **Wywar Wodnej Baby** (`EET_Mutagen03`): przy nałożeniu +1 dawka każdej miksturze i bombie (także z 0),
  przy wygaśnięciu −1.
- **Pełne dawki z pominięciem odnawiania:** `AddItemQuest` i pokrewne (`quest_function.ws:2016/2053/2135/5958/6004`)
  i przedmioty startowe nowej gry (`r4Player.ws:15482`) wołają wprost `SingletonItemSetAmmo(max)`. Nie łatać (A3).

## Posiadany consumable = znana receptura

Dawki daje tylko warzenie, więc consumable bez receptury byłby jednorazowy. Reguła: posiadany consumable
ma znaną recepturę; brakującą dodaje się po cichu (`AddAlchemyRecipe(r, true, true)`,
`playerWitcher.ws:4851`, idempotentne, bez komunikatu; liczy się do statystyk osiągnięć). Nic w save'ie.
Mapowanie receptura → `cookedItem_name` z `alchemy_recipes` jest w `HT_LearnRecipesOfConsumables(wiedźmin,
nazwy)`; pomija przedmiot, gdy znana jest którakolwiek receptura, która go warzy. Wołają ją:
- `SingletonItemRefillAmmo`, gałąź inicjalizacji — każde dodanie do ekwipunku gracza (quest, łup, zakup,
  start): `HT_LearnRecipeOfConsumable(wiedźmin, nazwa)`. Obejmuje samodzielne starty dodatków
  (`StandaloneEp1_1` / `StandaloneEp2_1`): vanilla czyści receptury (`playerWitcher.ws:11595` / `:12090`)
  przed dodaniem zestawu (`:11662` / `:12157`);
- `ApplyPatchFixes` — każde wczytanie zapisu: `HT_LearnRecipesOfOwnedConsumables(this)` (cały ekwipunek;
  naprawa zapisów sprzed reguły).

Wiedźmina podaje się jawnie (`this`, `(W3PlayerWitcher)GetEntity()`), a nie przez `thePlayer` /
`GetWitcherPlayer()`: start dodatku i wczytanie zapisu działają, zanim gra ustawi `thePlayer` (sprawdzone
w grze: globalny gracz pusty w `ApplyPatchFixes` i przy dodawaniu zestawu startowego).

## Degradacja

Usunięcie modułu (G2): vanilla przy medytacji uzupełnia tylko dawki < limit (`inventoryComponent.ws:3599`);
nadmiar schodzi przy użyciu. Dodanie w trakcie gry: posiadane przedmioty są od razu odblokowane.

## Dane receptur z gry

- Receptury: `def_item_alchemy_recipes_potions.xml` / `_petards.xml` / `_mutagens.xml` (+ `dlc\ep1|bob`),
  węzeł `<custom><alchemy_recipes>`.
- Poz. 1: `Dwarven spirit`; poz. 2: `Alcohest` + przedmiot poz. 1; poz. 3: `White Gull 1` + przedmiot poz. 2.
  Bomby analogicznie, bez alkoholu. Wywar = `Dwarven spirit` + mutagen potwora + 1–2 zioła.
- Limity `ammo`: mikstury 3/4/5 (Zamieć 2/3/4, Biały Miód 1/2/5, Odwar Raffarda 2/2/3, Orka 3, feromony 2),
  bomby 2/3/4, wywary 1.
- Ceny w XML są bazowe — w sklepie wielokrotnie wyższe; do porównań względnych wystarczą.
- Mikstur poz. 2/3 nie ma w lootcie ani u kupców (tylko w zestawach startów dodatków).

## Narzędzia (`tools/recipes/`)

Szczegóły w docstringach. Wspólne dane gry (`bundle.py`, `loot.py`, `x/`) są w `tools/gamedata/`.
- `recipes.py` → `data.json` (przedmioty i receptury z `x/`, gitignorowany).
- `ingredients.py` → `ingredient_catalog.json` (commitowany): cena, sklepy, świat, potwory i **wysiłek 1–5**
  każdego składnika tabeli.
- `rules.py` + `validate.py [--errors-only]` — reguły tabeli (`error` blokuje bramkę: kolizja, brak składnika
  sygnaturowego; `warn` do przejrzenia).
- `report.py [--base <ref>]` → `report.html` (gitignorowany): vanilla, pełna i powielenie obok siebie.
- `generate.py [--check]` → waliduje tabelę i generuje `Heliotrop_Alchemy_recipes_table.ws`.
- **`recipes_table.json`** — tabela receptur, edytowana ręcznie: klucz = nazwa receptury; pola `item`,
  `family`, `level`, `kind`, `full`, `copy` (listy `[nazwa, ilość]`), `note` (uzasadnienie). 92 receptury:
  40 mikstur, 24 bomby, 28 wywarów.

## Obecna tabela

Pełna receptura = vanilla. Powielenie według [rozstrzygnięć](decisions.md#receptury): baza (alkohol ×1;
w bombach proszek `Saltpetre` / `Stammelfords dust` / `Alchemists powder`) + 1–3 składniki, w tym sygnaturowy
wspólny dla poziomów rodziny; `White Gull 1` → `Alcohest`; mutagen tylko w wywarach południcy i nocnicy.
`validate.py`: 0 błędów, 0 ostrzeżeń. Wyjątki: powielenie Białego Miodu 1 = pełna (ma tylko dwa składniki);
powielenie Puszczyka 1 bez części potwora (przychodzi w prologu, składniki od zielarki w Białym Sadzie);
wywar 15 ma jeden składnik poza alkoholem. Alkohol: 1 sztuka na każde warzenie (vanilla: 1 na medytację);
`Dwarven spirit` w 20 sklepach, `Alcohest` w 21.
