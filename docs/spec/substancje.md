# Substancje — koncepcja M1 przed budową

Kierunek przyjęty przez autora: alchemia jak w Wiedźminie 1. Liczy się rodzaj składnika, nie konkretny
przedmiot. Cele, z których żaden nie ustępuje: (a) każde warzenie kosztuje składniki, (b) jedna stała
receptura na przedmiot, (c) tożsamość mikstury. Dokument znika po zbudowaniu etapu; mechanizm trafia
do [alchemy.md](../alchemy.md), powody do [decisions.md](../decisions.md).

## Model

- **Receptura** = alkohol + zioła z nazwy + substancje w ilościach. Lista się nie zmienia: nie ma
  odblokowania ani powielenia.
- **Substancje** — dziewięć z W1: `Aether`, `Albedo`, `Hydragenum`, `Nigredo`, `Quebrith`, `Rebis`, `Rubedo`,
  `Vermilion`, `Vitriol`. Docelowo to kategorie składników, nie przedmioty w ekwipunku; w W3 istnieją jako
  przedmioty vanilli (definicja daje nazwę i ikonę kategorii).
- **Części potworów i mutageny** nie występują w recepturach z nazwy; są źródłami substancji. Dane moda:
  tabela „źródło → substancja, ilość”; nowy potwór to jeden wiersz, nie receptura przerabiania.
- **Zioła** zostają w recepturach z nazwy (np. jaskółcze ziele w Jaskółce).
- **Alkohol** to kategoria jak substancja: pasuje każdy, gracz wybiera, który zużyć (W1).
- **Gracz wybiera źródło** każdej kategorii w panelu receptury; slot pokazuje wybrany przedmiot, więc warzenie
  zabiera dokładnie to, co widać. Wymaga przeróbki panelu we Flashu ([projekt panelu](#projekt-panelu)).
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
  i tooltip (nazwa, „Składnik alchemiczny”). Pod rzędem slotów jest pusta przestrzeń do przycisku „Wykonaj”.

## Projekt panelu

- Slot kategorii pokazuje wybrany przedmiot (ikona, „masz/potrzeba”); slot zioła — bez zmian.
- Kliknięcie slotu kategorii rozwija pod rzędem slotów pasek posiadanych źródeł tej kategorii; wybór
  podmienia przedmiot w slocie. Na padzie to samo przyciskiem akcji na zaznaczonym slocie.
- Brak jakiegokolwiek źródła: slot pokazuje ikonę kategorii z czerwonym tłem i „0/N”, jak brakujące zioło.
- Odrzucone: popup wyboru przedmiotu vanilli (`ItemSelectionPopup.ws`) — inny wygląd, interfejs ze świata gry;
  kilka wierszy tej samej mikstury na liście — liczba wierszy rośnie z liczbą źródeł; ikona SVG „dowolny
  alkohol” — alkohol też wybiera się ze źródeł.
- Stół do rozkładania mutagenów (B&W) i samouczek alchemii czytają receptury wprost z XML
  ([alchemy.md](../alchemy.md#receptury-wybór-i-tabela)).

## Pytania otwarte

- **Flash:** czy panel alchemii da się przerobić (narzędzie, format `.redswf`, wdrożenie, gamepad).
- **Gdzie widać kategorię:** slotu (np. tooltip „Witriol” zamiast „Składnik alchemiczny”) i składnika
  (linia w tooltipie w ekwipunku); czy potrzebny znak kategorii na slocie (grafika).
- **Domyślne źródło** w slocie przy otwarciu receptury; czy rzadkie (mutageny) mogą być domyślne.
- **Ilość:** ile jednostek kategorii daje jedno źródło; czy slot może łączyć kilka źródeł.
- **Ikona kategorii** przy braku źródeł: ikona przedmiotu substancji vanilli; dla alkoholu do ustalenia.
- **Przedmioty substancji w świecie** (sklepy, skrzynie, receptury substancji, stare zapisy): usunąć czy
  liczyć jako źródło.
- **Alkohole w kategorii:** które się liczą (vanilla w medytacji: tag `StrongAlcohol`).
- **Wywary:** receptura z samych substancji czy z mutagenem gatunku z nazwy.
- **Przypisanie substancji** do źródeł (108); punkt wyjścia: tabele W1, także rola Albedo, Nigredo, Rubedo.
- **Ceny substancji** (M2).
