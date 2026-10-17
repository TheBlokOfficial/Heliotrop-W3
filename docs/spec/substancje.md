# Substancje — koncepcja M1 przed budową

Kierunek przyjęty przez autora: alchemia jak w Wiedźminie 1. Liczy się rodzaj składnika, nie konkretny
przedmiot. Cele, z których żaden nie ustępuje: (a) każde warzenie kosztuje składniki, (b) jedna stała
receptura na przedmiot, (c) tożsamość mikstury. Dokument znika po zbudowaniu etapu; mechanizm trafia
do [alchemy.md](../alchemy.md), powody do [decisions.md](../decisions.md).

## Model

- **Receptura** = alkohol + zioła z nazwy + substancje w ilościach. Lista się nie zmienia: nie ma
  odblokowania ani powielenia.
- **Substancje** — dziewięć z W1: `Aether`, `Albedo`, `Hydragenum`, `Nigredo`, `Quebrith`, `Rebis`, `Rubedo`,
  `Vermilion`, `Vitriol`. To kategorie składników, nie przedmioty w ekwipunku: definicja przedmiotu vanilli
  zostaje tylko jako nazwa i ikona kategorii. Egzemplarze w świecie (sklepy, skrzynie, receptury substancji)
  usuwamy w danych gry ([nadpisania XML](../roadmap.md)); do tego czasu i w starych zapisach są źródłem.
- **Części potworów i mutageny** nie występują w recepturach z nazwy; są źródłami substancji. Dane moda:
  tabela „źródło → substancja, ilość”; nowy potwór to jeden wiersz, nie receptura przerabiania.
- **Zioła** zostają w recepturach z nazwy (np. jaskółcze ziele w Jaskółce).
- **Alkohol** to kategoria jak substancja: pasuje każdy, gracz wybiera, który zużyć (W1).
- **Gracz wybiera źródło** każdej kategorii w slocie receptury; slot pokazuje wybrany przedmiot, więc warzenie
  zabiera dokładnie to, co widać ([projekt panelu](#projekt-panelu)).
- Dostępność, pobranie i liczniki menu ustawia skrypt (`FillItemInformation`, `alchemyMenu.ws:618-627`);
  silnik liczy przedmioty po nazwie.
- Etap zastąpi rozstrzygnięcia: odblokowanie i powielenie, alkohol tylko jako składnik (stały alkohol),
  podmiany składników, części potworów według wysiłku, „W3 nie ma zamienników”. Nowy argument przeciw
  [dynamicznej podmianie](../decisions.md#podmiany-składników): lista receptury się nie zmienia, zmieniają
  się tylko źródła.

## Fakty z danych gry

- Zioła w recepturach: 34, wszystkie wysiłek 1–2.
- Części potworów w grze: 71, w recepturach mikstur, bomb i wywarów 16. Mutageny: 37, w wywarach 29.
- Każda część potwora z receptur rozkłada się u rzemieślnika na jeden z 11 rodzajów (`Monstrous heart`,
  `Monstrous essence`…, `recycling_parts`) — to warstwa kraftingu, etap jej nie zmienia. Mutageny,
  zioła i minerały nie mają `recycling_parts`.
- Ceny bazowe substancji 13–35 (u kupca kilka razy więcej), `White Gull 1` 100. Vanilla warzy je z ziół
  i Białej Mewy (`def_item_alchemy_recipes_substances.xml`); receptury są w sklepach i skrzyniach.
- Panel receptury (screeny autora): rząd slotów „Wymagane składniki” z licznikiem „masz/potrzeba”; brak
  składnika = czerwone tło i czerwony licznik; slot zaznacza się kliknięciem; najechanie daje poświatę
  i tooltip (nazwa, „Składnik alchemiczny”).
- Kliknięcie slotu składnika wywołuje w skrypcie `OnBuyIngredient(item)` (`alchemyMenu.ws:208`); vanilla
  kupuje nim brakujący składnik u alchemika i nic nie robi bez kupca.

## Projekt panelu

Wzór: [mod Nexus 8081](https://www.nexusmods.com/witcher3/mods/8081) (screeny u autora) — przełączanie
składnika w slocie („Select Ingredient” / „Change Ingredient” na pasku podpowiedzi), kategoria w tooltipie
(„Alchemy ingredient – Mutagen”), substancje w oknie łupu („Modest Source of Vitriol, Rubedo”, nazwy
w kolorach substancji). Nie bierzemy z niego: substancji jako przedmiotów i kategorii „Substance
Distillation” (przerabianie), wymogu ogniska.

- Slot kategorii pokazuje wybrany przedmiot (ikona, „masz/potrzeba”); slot zioła — bez zmian.
- Przełączanie: przycisk na zaznaczonym slocie kategorii zmienia źródło na następne posiadane; podpowiedź
  na pasku przycisków. Rozwijany pasek źródeł — dopiero gdy przełączanie okaże się uciążliwe.
- Jedno źródło na slot: ilość kategorii pochodzi z jednego przedmiotu, bez mieszania.
- Domyślne źródło: to, którego gracz ma najwięcej; mutagen nigdy, jeśli jest inne źródło.
- Kategoria widoczna w drugiej linii tooltipa slotu i składnika w ekwipunku („Składnik alchemiczny –
  Witriol”) oraz w oknie łupu; kolory substancji tylko, jeśli wyglądają jak część gry (G1).
- Brak jakiegokolwiek źródła: slot pokazuje ikonę kategorii z czerwonym tłem i „0/N”, jak brakujące zioło;
  tooltip nie wymienia źródeł — gracz poznaje je z opisów składników (lista „widzianych” wymagałaby zapisu, G2).
- Odrzucone: popup wyboru przedmiotu vanilli (`ItemSelectionPopup.ws`) — inny wygląd, interfejs ze świata gry;
  kilka wierszy tej samej mikstury na liście — liczba wierszy rośnie z liczbą źródeł; ikona SVG „dowolny
  alkohol” — alkohol też wybiera się ze źródeł.
- Stół do rozkładania mutagenów (B&W) i samouczek alchemii czytają receptury wprost z XML
  ([alchemy.md](../alchemy.md#receptury-wybór-i-tabela)).

## Pytania otwarte

- **Przełączanie bez Flasha:** czy `OnBuyIngredient` przychodzi też bez kupca i z pada; czy odświeżenie slotów
  ze skryptu podmienia ikonę i licznik; jak dodać podpowiedź na pasku przycisków. Inaczej — przeróbka Flasha.
- **Okno łupu:** czy da się dopisać linię substancji ze skryptu.
- **Poziom ze stężenia** (jak we wzorze): jedna receptura na miksturę, poziom zależy od stężenia substancji
  i jakości alkoholu. Research: co traci vanillowe zdobywanie receptur poziomów 2 i 3; wpływ na
  [poziomy mikstur](../decisions.md#poziomy-mikstur-jak-w-vanilli). Od tego zależy też, ile jednostek daje
  jedno źródło.
- **Ikona pustego slotu alkoholu.**
- **Alkohole w kategorii:** które się liczą (vanilla w medytacji: tag `StrongAlcohol`).
- **Wywary:** receptura z samych substancji czy z mutagenem gatunku z nazwy.
- **Przypisanie substancji** do źródeł (108); punkt wyjścia: tabele W1, także rola Albedo, Nigredo, Rubedo.
- **Ceny substancji** (M2).
