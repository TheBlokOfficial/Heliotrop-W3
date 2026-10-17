# Substancje — koncepcja M1 przed budową

Kierunek przyjęty przez autora: alchemia jak w Wiedźminie 1. Liczy się rodzaj składnika, nie konkretny
przedmiot. Cele, z których żaden nie ustępuje: (a) każde warzenie kosztuje składniki, (b) jedna stała
receptura na przedmiot, (c) tożsamość mikstury. Dokument znika po zbudowaniu etapu; mechanizm trafia
do [alchemy.md](../alchemy.md), powody do [decisions.md](../decisions.md).

## Model

- **Receptura** = alkohol + zioła z nazwy + substancje w ilościach. Lista się nie zmienia: nie ma
  odblokowania ani powielenia.
- **Substancje** — dziewięć z W1, w W3 to przedmioty vanilli: `Aether`, `Albedo`, `Hydragenum`, `Nigredo`,
  `Quebrith`, `Rebis`, `Rubedo`, `Vermilion`, `Vitriol`.
- **Części potworów i mutageny** nie występują w recepturach z nazwy; są źródłami substancji. Dane moda:
  tabela „źródło → substancja, ilość”; nowy potwór to jeden wiersz, nie receptura przerabiania.
- **Zioła** zostają w recepturach z nazwy (np. jaskółcze ziele w Jaskółce).
- **Czysta substancja** też jest źródłem. Vanilla warzy je z ziół i Białej Mewy
  (`def_item_alchemy_recipes_substances.xml`); receptury są w sklepach i skrzyniach.
- **Alkohol dowolny** zamiast konkretnego w każdej recepturze (W1).
- Mechanizm w skryptach alchemii, bez silnika i Flasha: silnik liczy przedmioty po nazwie, a dostępność,
  pobranie i liczniki menu ustawia skrypt (`FillItemInformation`, `alchemyMenu.ws:618-627`).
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
- Ceny bazowe substancji 13–35 (u kupca kilka razy więcej), `White Gull 1` 100.
- Vanilla ma popup wyboru przedmiotu z filtrem tagów, kategorii i listy nazw (`W3ItemSelectionPopupData`,
  `ItemSelectionPopup.ws:23`; używany w zadaniach, przy stojakach na zbroję i slotach szybkiego dostępu).
- Stół do rozkładania mutagenów (B&W) i samouczek alchemii czytają receptury wprost z XML
  ([alchemy.md](../alchemy.md#receptury-wybór-i-tabela)).

## Pytania otwarte

- **Wybór źródeł.** Gracz wybiera, z czego warzy, żeby nie zmielić rzadkiego mutagenu na Jaskółkę
  (wymóg autora). Kandydat: popup wyboru vanilli; do sprawdzenia przebieg przy kilku substancjach naraz.
- **Alkohol dowolny w menu:** jaka ikona i nazwa pozycji; które alkohole się liczą (vanilla w medytacji:
  tag `StrongAlcohol`).
- **Wywary:** receptura z samych substancji czy z mutagenem gatunku z nazwy.
- **Przypisanie substancji** do źródeł (108); punkt wyjścia: tabele W1, także rola Albedo, Nigredo, Rubedo.
- **Licznik** „Witriol 5/2” bez przedmiotu Witriol w ekwipunku — czy opis w menu może wymienić źródła.
- **Ceny substancji** (M2).
