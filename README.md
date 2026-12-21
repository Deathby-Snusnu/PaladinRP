# Readme

## Aktueller Quellstand: 0.9.6 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/prp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.9.5 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`, optional kategorienbezogen `AMBIENT_<KATEGORIE>`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

Für Ambient und MusicRP im RPTextStudio (ab 2.3.0 über „Persönliche Texte“ als neue lokalisierte persönliche Schlüssel anlegbar):

- `AMBIENT_DEFAULT`: eigene Ambient-Pooltexte in der gewählten RP-Ausgabesprache.
- Ambient-Kategorieschlüssel: `AMBIENT_PRAYER`, `AMBIENT_OATH`, `AMBIENT_REFLECTION`, `AMBIENT_VIGIL`, `AMBIENT_BLESSING`. Kategoriespezifisch vor dem Standardpool.
- `MUSIC_MIGHT` (Beispiel): eigener MusicRP-Pool für einen bestehenden Zauberschlüssel, nur bei aktiviertem MusicRP und erfolgreicher Zufallsprüfung. Normale persönliche Zaubertexte bleiben vorrangig.
- Ambient-Texte ohne Zielplatzhalter; MusicRP-Texte ebenfalls ohne Ziel-/Begleiterplatzhalter. `%%` ergibt ein Prozentzeichen. Sternchen-Emotes nutzen den bestehenden Ausgabeweg.
- Die Sonderpools sind in der bestehenden persönlichen Schlüsselsammlung gespeichert und können über deren gewöhnliche manuelle Textfunktion weiterhin ausdrücklich aufgerufen werden. Keine automatische neue Chat-Ausgabe. Leere/ungültige Pools oder nicht ausgewählte Sprachen ändern nichts an der Standardauswahl.

## Historischer Quellstand: 0.9.4 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `PaladinRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

### Sprachbezogene persönliche Textpools

Bei geschlossenem WoW die charakterbezogene SavedVariables-Datei zunächst sichern. Optionaler zusätzlicher Eintrag innerhalb der vorhandenen DB (Beispiel, keine vollständige Datei):

```lua
personalTextsByLocale = {
    deDE = { MIGHT = { "Mein eigener RP-Text." } },
    enUS = { MIGHT = { "My own RP line." } },
    frFR = { MIGHT = { "Mon texte RP." } },
},
```

Flache Listen oder `ziel`/`gruppe`-Pools; `%s` nur bei erlaubtem Ziel, `%%` für Prozentzeichen. Ungültige Zeilen (Steuerzeichen, Chat-Markup, fehlendes Ziel, leer oder über 255 Bytes) werden bei der neuen Auswahl übersprungen. Alte Pools bleiben sprachunabhängig und unverändert. `list` des jeweiligen AddOns enthält die Schlüssel der aktuellen Ausgabesprache und alte persönliche Schlüssel. Persönliche Ambient-/MusicRP-Poolverwaltung und Ergänzungsmodus folgen später.


## Historischer Quellstand: 0.9.3 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.9.2 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.9.1 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: PaladinRP 0.9.0

Version `0.9.0`: erste dreisprachige Inhaltswelle. Die generische rekursive Expansion wurde durch eigenständige Sprachzeilen und Emotes für alle 52 dokumentierten Zauberbuchschlüssel sowie die beiden Rettungssegen ersetzt. GrandLexicon ist in DE/EN/FR vorhanden. Alle 14 vorhandenen Ambient-Profile besitzen alle fünf Kategorien mit einer individuellen Aussage und einer passenden gemeinsamen Kategorie-Geste; ursprüngliche Rassenformulierungen bleiben in passenden Kategorien erhalten. Die vier großen Segen und Hammer des Zorns erhalten eigene Zielvarianten. Noch keine vollständige inhaltliche Gleichheit der Poolgrößen; die Rassenprofile sind keine Spielbarkeitszusage. Keine neuen numerischen IDs, keine Änderungen an Chat, Zielauflösung oder SavedVariables. Bestehende Basis- und persönliche Texte bleiben erhalten. Ingame-Abnahme ausstehend.

## Historischer Quellstand: PaladinRP 0.8.2

Version `0.8.2`: YELL ist jetzt wie bei den übrigen Klassen als Chatkanal auswählbar und bleibt in SavedVariables erhalten. Die zentrale Sprachauswahl gilt auch für YELL; *...*-Emotes bleiben /me.

## Historischer Quellstand: PaladinRP 0.8.1

Version `0.8.1`: gemeinsame Konsolenhilfe, Status und Debug, `racial 0-100` sowie Abfragen ohne Wert für chance, cooldown, racial, language/lang und channel. Diagnoseausgaben bleiben lokal; keine neuen Events oder Chat-Automatik. Bestehende Makros und Einstellungen bleiben erhalten.

## Entwicklungsstand: Zorn der Gerechtigkeit und Erlösung (trilingual)

Die Textpools der bereits registrierten Paladin-Fähigkeiten `RIGHTEOUS_FURY` (Zorn der Gerechtigkeit, Selbstzauber `mode="S"`) und `REDEMPTION` (Erlösung, freundliches Ziel `mode="F"`) wurden in `locales/deDE/Abilities.lua`, `locales/enUS/Abilities.lua` und `locales/frFR/Abilities.lua` additiv erweitert.

- `RIGHTEOUS_FURY`: zwölf zusätzliche RP-Varianten je Sprache, davon zwei `*...*`-Gesten. Keine `%s`-Zielnamen bei Selbstzaubern.
- `REDEMPTION`: acht neue zielabhängige Ansprachen mit `%s` und fünf allgemeine Texte/Gesten je Sprache. Bei nicht auflösbarem Zielnamen wählt der vorhandene Fallback allgemeine Texte.
- `FURY` (Siegel des Furors) bleibt ein eigener unveränderter Schlüssel.
- Persönliche Texte, MusicRP, Cooldowns und geschützte Ereignis-APIs wurden nicht geändert. Alle Formulierungen sind eigenständig verfasst.
- Regressionstest: `tests/test_righteous_fury_redemption_voices.py`. Keine automatische Buff-Bedankung.

Diese Arbeit ist ein PR-Entwurf, kein freigegebenes Update. Vor einem Release sind GitHub-CI und ein WoW-Forever-Ingame-Test erforderlich; die TOC-Version bleibt bis zur koordinierten Freigabe mit RPAddOns/RPTextStudio unverändert.

## Erweiterte Siegeltexte: Gerechtigkeit und weitere Siegel (Entwurf)

Die sieben vorhandenen Siegel-Schlüssel bleiben bestehen. Dieser Änderungsstand ergänzt ausschließlich die vorhandenen Textpools in den drei Locale-Dateien `locales/{deDE,enUS,frFR}/Seals.lua`:

- `SEAL_OF_JUSTICE` (Siegel der Gerechtigkeit): **12 zusätzliche Zeilen pro Sprache**, davon vier als beschreibende `*...*`-Emotes. Die bisherigen vier Zeilen bleiben erhalten.
- `RIGHTEOUSNESS`, `COMMAND`, `WISDOM`, `LIGHT`, `CRUSADER`: zusätzliche gesprochene Texte, deutsch je drei und englisch/französisch je vier Varianten. Die bisher knappen Übersetzungen werden dadurch abwechslungsreicher.
- `FURY` wurde bereits in einem vorangehenden PR erweitert und bleibt hier unverändert. `RIGHTEOUS_FURY` bleibt ein eigener Schlüssel. Der Alias `SEAL_OF_WISDOM` bleibt intakt.

Alle neuen Zeilen sind eigenständig verfasst und bewahren die bestehenden Spielregeln: keine Zielnamen bei den Selbstzaubern, keine Änderung an Chat-API, Abklingzeiten, MusicRP oder geschützten WoW-Ereignissen. Der neue Test `tests/test_seal_voices_expansion.py` prüft die Locale-Pools, Nachrichtenlängen und Selbstzauber-Einordnung.

**Veröffentlichung:** Dies ist ein vorbereiteter Text-PR, noch keine neue Release-Version. Vor dem Merge sind CI und der Ingame-Test mit `SEAL_OF_JUSTICE` sinnvoll; anschließend die Versionierung gemeinsam mit RPAddOns/RPTextStudio abstimmen.

## Erweiterte FURY-Textsammlung (Entwicklungsstand)

Für `Siegel des Furors` (`FURY`) wurden die **bestehenden** Rollenspieltexte in `locales/deDE/Seals.lua`, `locales/enUS/Seals.lua` und `locales/frFR/Seals.lua` um eigenständige, volkstümliche Schutz- und Standhaftigkeitsmotive ergänzt. Jede Sprache hat mindestens 17 Zeilen, darunter vier `*...*`-RP-Aktionen. Der Zauber bleibt ein Selbstzauber (`mode="S"`); die neuen Texte enthalten daher keine Zielnamen und keine `%s`-Platzhalter.

Der bestehende Schlüssel `RIGHTEOUS_FURY` bleibt unverändert und ist **nicht** mit `FURY` gleichzusetzen. Persönliche Textüberschreibungen, MusicRP-Priorität, Chat-Cooldown und das AddOn-Ereignissystem bleiben unverändert. Der neue Test `tests/test_fury_seal_voices.py` prüft Sprachabdeckung, sicherheitsrelevante Textgrenzen und die Selbstzauber-Einordnung. Keine automatische Ausgabe durch Buff-Ereignisse.

**Veröffentlichung:** Noch keine neue TOC-Version und kein Release: zunächst CI sowie den Ingame-Test mit `FURY` abwarten und anschließend Versionierung und RPAddOns-Submodulstand gemeinsam anpassen.

## MusicRP: optionale Songmotive

Sechs neue, eigenständig formulierte Musik-Anspielungen für Paladine (z. B. Bromli Fassbart) in **deDE, enUS und frFR**.
Die Referenzen nennen Band und Song intern, übernehmen aber keine geschützten Songtextzeilen.
Jeder Pool bietet eine gesprochene und eine `/me`-Variante. Auch Bogen- und Schusswaffen-Jäger werden nicht auf einen Waffentyp festgelegt.

```text
/prp music on
/prp music chance 15
/prp music status
/prp music off
```

MusicRP ist **standardmäßig ausgeschaltet**. Bei einem aktivierten MusicRP werden passende Texte nach den persönlichen Texten und vor den regulären Rassen-/Klassentexten ausgewählt. Die normale RP-Ausgabechance, Cooldown- und Chatprüfung gelten weiterhin. Fehlt eine MusicRP-Variante, bleiben die bisherigen Texte unverändert verfügbar.

## Paladin RP

### Beschreibung

Paladin RP enthält deutsche, englische und französische Rollenspieltexte zu
Segen, großen Segen, Auren, Siegeln, Fähigkeiten und Völkern.
`/prp <schlüssel>` versucht, einen zufälligen Text anhand der gespeicherten
Textchance und Abklingzeit auszugeben. Es gibt keine automatische Auslösung
durch Zauber und keine eigene grafische Einstellungsoberfläche. Das AddOn
benötigt kein anderes AddOn; das optionale RP Control Center kann vorhandene
Einstellungen über ein gemeinsames Fenster ändern.

Die öffentliche Schnittstelle bleibt `_G.PaladinRP.TryText(emote)`.
Beispiel für ein Makro nach dem Login:

```text
/run PaladinRP.TryText("HAMMER_OF_WRATH")
```

Die API liefert `true` nach einem erfolgreichen Chat-API-Aufruf, andernfalls
`false`. Vor `PLAYER_LOGIN` wird der Aufruf mit einer Meldung abgelehnt.
Nur Paladine können RP-Texte senden; andere Klassen können Hilfe und
Einstellungen verwenden.

## Dokumentation

[Sammlungsübersicht](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/README.md) · [Changelog](CHANGELOG.md) ·
[Texteditor und Handbuch](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/docs/RPTextStudio/HANDBUCH.md) ·
[Verpackung und gemeinsame Tests](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/docs/VERPACKUNG.md)

Die gemeinsamen relativen Links setzen den vollständigen Sammlungs-Checkout
voraus. Im einzelnen AddOn-Repository sind die Anleitungen über das
[Sammlungsrepository](https://github.com/Deathby-Snusnu/RPAddOns) erreichbar.

## Installation

Kopiere den Ordner `PaladinRP` in das Add-on-Verzeichnis des gewünschten
Clients:

```text
<WoW-Installationsordner>\<Client>\Interface\AddOns\PaladinRP
```

Aktiviere **Paladin RP** im AddOn-Menü. Änderungen an den Quelldateien erfordern
normalerweise `/reload` oder einen Neustart des Spiels. Die Ladeliste steht in
[PaladinRP.toc](PaladinRP.toc).
Das Installations-ZIP enthält Laufzeitdateien und Lizenz-/Rechtehinweise,
aber keine Entwicklungsdokumentation, Tests, Git- oder Editor-Dateien.

## PaladinRP 0.8.0: vollständiger Forever-Zauberbuch-Abgleich

Der aktuelle Katalog berücksichtigt **52 Zauberbuch-Einträge** aus dem
Forever-Client (Build 1.60.1.70790): 21 Heilig, 21 Schutz,
8 Vergeltung und 2 Reittier-Fähigkeiten. 26 zuvor fehlende,
eindeutige RP-Schlüssel sind in **deDE, enUS und frFR** neu hinzugekommen.
Das ist ein Textkatalog, **keine Aussage darüber, ob dein Paladin die
entsprechende Fähigkeit bereits gelernt hat**. Manche erfordern Talente,
passende Stufen oder ein bestimmtes Volk.

Quelle: <https://foreverchanges.pro/de/spellbook/paladin>

### Richturteil

**Richturteil** hat den Schlüssel `JUDGEMENT`, mit dem amerikanischen
Alias `JUDGMENT`. Beispiel im deutschen Client:

```text
#showtooltip Richturteil
/cast Richturteil
/prp JUDGEMENT
```

`/cast` wirkt den Zauber. `/prp` löst lediglich einen zufälligen
RP-Text oder ein `/me`-Emote aus und erkennt **keinen tatsächlichen
Zaubererfolg**. Die Ausgabe beachtet weiterhin Textchance und Cooldown.

### Weitere neue Schlüssel

| Heilig | Schutz | Vergeltung / Reittiere |
| --- | --- | --- |
| `HOLY_LIGHT`, `REDEMPTION`, `CONSECRATION` | `DIVINE_PROTECTION`, `SEAL_OF_JUSTICE` | `JUDGEMENT`, `HOLY_STRIKE` |
| `EXORCISM`, `FLASH_OF_LIGHT`, `VOICE_OF_TRUTH` | `DIVINE_INTERVENTION`, `HOLY_SHIELD` | `REPENTANCE` |
| `TURN_UNDEAD`, `HOLY_SHOCK`, `LIGHT_WATCH` | `HAMMER_OF_THE_RIGHTEOUS`, `SACRIFICE` | `SUMMON_WARHORSE` |
| `HOLY_WRATH`, `DIVINE_FAVOR`, `OATH_OF_LIGHT` | `TEMPLARS_BULWARK`, `SWIFT_JUDGEMENT` | `SUMMON_CHARGER` |
| `SEAL_OF_WISDOM` | | |

Alle übrigen Zauberbuch-Einträge verwenden bestehende Schlüssel aus
`Blessings`, `GreaterBlessings`, `Auras`, `Seals` und `Abilities`.
`data/ForeverSpellbook.lua` dokumentiert alle 52 Schlüssel mit Zielregeln.

**Achtung bei Weisheit:** `WISDOM` bleibt aus Kompatibilitätsgründen der
*Segen der Weisheit*. Für das *Siegel der Weisheit* benutze ausdrücklich
`SEAL_OF_WISDOM`. Das neue `SEAL_OF_JUSTICE` steht für das *Siegel
der Gerechtigkeit*. Bisherige Siegel-, Segen-, Aura- und Hammer-Schlüssel
bleiben unverändert verwendbar.

### Sichere Zielbehandlung

- Freundliche Heilungen, Segen und Rettungszauber verwenden ausschließlich
  assistierbare Ziele, nicht den eigenen Charakter als ersetzten Namen.
- Richturteil, Heiliger Stoß und weitere feindgerichtete Fähigkeiten
  dürfen nur angreifbare Ziele beim Namen nennen.
- `HOLY_SHOCK` kann befreundete oder feindliche Ziele ansprechen.
- Selbstzauber, Auren, Siegel, Flächeneffekte und Reittiere übernehmen
  keinen zufällig ausgewählten Zielnamen.
- Ist kein passendes Ziel vorhanden, wird ein allgemeiner Text benutzt.
  Persönliche `PaladinRP_CharacterDB.personalTexts` haben stets Vorrang.

Neue Paladin-Aktionen verwenden je Sprache mehrere eigene Sätze und
`*...*`-Emotes. Alte persönliche Texte, bestehende Defaults und das
vorgemerkte Ambient-Verhalten bleiben erhalten.

## Schnellstart

Nach dem Login zeigt `/prp` die bisherige Kurzhilfe. Zum Ausprobieren:

```text
/prp chance 100
/prp cooldown 0
/prp hammer_of_wrath
/prp JUDGEMENT
/prp HOLY_STRIKE
/prp HOLY_SHIELD
/prp might
/prp greater_might
```

Die letzten beiden Aufrufe können bei einem freundlichen Ziel Zieltexte
verwenden, soweit der gewählte Pool diese anbietet. Stelle anschließend die
gewünschten Werte wieder ein, beispielsweise Chance 30 und Cooldown 20.

## Befehle

| Befehl | Bedeutung |
| --- | --- |
| `/prp` oder `/prp help` | Hilfe mit Beispielen |
| `/prp list` | Für den Charakter verwendbare Textschlüssel auflisten |
| `/prp list racial` | Schlüssel des aktuellen Volks auflisten |
| `/prp list all` | Rassen- und klassenspezifische Schlüssel mit Herkunft auflisten |
| `/prp status` | Aktuelle Einstellungen anzeigen |
| `/prp <schlüssel>` | Versucht die Ausgabe eines Textes |
| `/prp chance [0-100]` | Textchance anzeigen oder als ganze Zahl einstellen |
| `/prp cooldown [0-3600]` | Abklingzeit anzeigen oder in ganzen Sekunden einstellen |
| `/prp channel` | Aktuellen Kanal anzeigen |
| `/prp channel <kanal>` | `SAY`, `PARTY`, `RAID`, `INSTANCE_CHAT` oder `AUTO` einstellen |
| `/prp language [deDE\|enUS\|frFR]` | RP-Ausgabesprache anzeigen oder setzen |

Die Herkunfts- und Fallback-Regeln der drei Listenvarianten stehen im
[Listen-Handbuch](../../docs/LISTEN-HANDBUCH.md).

Groß-/Kleinschreibung von Befehlen, Kanälen und Textschlüsseln ist unerheblich.
Beispiele für Schlüssel sind `MIGHT`, `WISDOM`, `PROTECTION`, `SALVATION`,
`FREEDOM`, `KINGS`, `GREATER_MIGHT`, `GREATER_WISDOM`, `GREATER_KINGS`,
`GREATER_SALVATION`, `DEVOTION`, `RETRIBUTION`, `CONCENTRATION`, `SHADOW`,
`FIRE`, `FROST`, `RIGHTEOUSNESS`, `COMMAND`, `LIGHT`, `CRUSADER`, `FURY`,
`HAMMER`, `LAYONHANDS` und `DIVINE_SHIELD`.

Ungültige Zahlen, Dezimalwerte und zusätzliche Argumente werden abgelehnt,
nicht begrenzt oder teilweise gelesen.

Texte zwischen `*Sternchen*` werden als `/me`-Emote ausgegeben; die
Sternchen werden entfernt. Diese Handlungen verwenden immer `EMOTE`,
unabhängig vom eingestellten Sprachkanal.

## Einstellungen

[config/Settings.lua](config/Settings.lua) enthält `addon.defaults`:

- `outputLanguage = "deDE"`: RP-Ausgabesprache `deDE`, `enUS` oder `frFR`.
- `textChance = 30`: Wahrscheinlichkeit, ganze Zahl 0 bis 100.
- `cooldown = 20`: Mindestabstand, ganze Zahl 0 bis 3600 Sekunden.
- `chatChannel = "SAY"`: Standardkanal, auch in Gruppen und Schlachtzügen.

Die Einstellungen und persönlichen Texte bleiben unter
`PaladinRP_CharacterDB` pro Charakter gespeichert. Gültige gespeicherte
Werte bleiben erhalten; fehlende Felder werden ergänzt und beschädigte
Werte mit einer Meldung auf Standardwerte zurückgesetzt.
Die RP-Ausgabesprache lässt sich mit `/prp language deDE|enUS|frFR` setzen;
ohne Argument zeigt der Befehl die aktive Sprache. Fehlende ältere Textpools
fallen auf Deutsch zurück.

`AUTO` wählt zuerst die Instanzgruppe, dann den Schlachtzug, dann die Gruppe,
sonst `SAY`. Ein nicht verfügbarer expliziter Gruppen-, Raid- oder Instanzkanal
bricht die Ausgabe mit einer Meldung ab, ohne öffentlichen SAY-Fallback.
Bei `SAY` wird die bekannte Volkssprache anhand ihrer sprachunabhängigen ID
gewählt, falls der Charakter diese Sprache beherrscht.

Der erste Text ist sofort möglich, sofern die Textchance ihn auslöst.
Nach einem erfolgreichen Chat-API-Aufruf beginnt der Cooldown. Abgelehnte
Texte starten ihn nicht; eine serverseitige Zustellung wird nicht bestätigt.

## Eigene Texte

Bearbeite die passenden Dateien unter `locales/<locale>/`. Die Dateien
erhalten die private AddOn-Tabelle durch `local _, addon = ...`; die Textdaten
liegen je Sprache unter `addon.localeData.<locale>` in den Tabellen
`Blessings`, `GreaterBlessings`, `Auras`, `Seals`, `Abilities` und `Racial`.

Pools können einfache Listen oder Tabellen mit `ziel`- und `gruppe`-Listen sein.
`%s` wird durch den für den Schlüssel aufgelösten Namen ersetzt.
Die Ersetzung ist literal, keine `string.format`-Formatierung: andere
Prozentzeichen bleiben unverändert. Ohne aufgelösten Namen werden Texte mit
`%s` nicht ausgegeben. Nach der Ersetzung gelten maximal 255 Bytes, keine
Zeilenumbrüche und keine `|`-Chatmarkierungen.

Segen mit den Schlüsseln MIGHT, WISDOM, PROTECTION, SALVATION, FREEDOM,
KINGS sowie GREATER_MIGHT, GREATER_WISDOM, GREATER_KINGS,
GREATER_SALVATION, LAYONHANDS, PURIFY und CLEANSE verwenden den Namen eines
freundlichen Ziels. Ist `UnitIsUnit` verfügbar, wird der eigene Charakter
nicht als Zielname eingesetzt. Ohne geeignetes Ziel wird kein eigener Name
als Ersatz eingefügt. DEVOTION, RETRIBUTION, CONCENTRATION, SHADOW, FIRE,
FROST, RIGHTEOUSNESS, COMMAND, RIGHTEOUS_FURY und DIVINE_SHIELD verwenden
keinen Zielnamen. Für die 52 Forever-Zauberbuch-Schlüssel gelten die oben dokumentierten
Zielkategorien aus `data/ForeverSpellbook.lua`. Zusätzliche ältere,
nicht im Katalog enthaltene RP-Schlüssel behalten ihre bisherige
Zielbehandlung.
Bei strukturierten Pools wird mit Namen zuerst `ziel`, danach `gruppe`
versucht; anschließend sind zielunabhängige Einträge aus `ziel` möglich.
Dies bestätigt keinen Zaubererfolg.

Persönliche Pools können zusätzlich unter
`PaladinRP_CharacterDB.personalTexts["SCHLÜSSEL"]` hinterlegt werden.
Beispiel nach dem Login:

```text
/run PaladinRP_CharacterDB.personalTexts.HAMMER={"Das Licht richtet, %s.","Das Licht richtet."}
```

Für die Auswahl gilt unverändert:

1. Nutzbarer persönlicher Text mit dem vollständigen Schlüssel.
2. Bei `GREATER_`: passender großer Segen ohne Präfix.
3. Rassenspezifischer Pool.
4. Normaler Segen.
5. Großer Segen.
6. Aura.
7. Siegel.
8. Sonstige Fähigkeit.

Beispielsweise hat der normale Segen `WISDOM` Vorrang vor dem gleichnamigen
Siegel. Ein unbrauchbarer persönlicher Pool verhindert die Locale-Auswahl
nicht. Zuerst wird die gewählte Sprache, bei fehlendem Pool Deutsch
durchsucht. Innerhalb dieser Auswahl zählt zunächst der erste vorhandene
Pool. Liefert er ohne Zielnamen keinen nutzbaren Text, wird zusätzlich eine
Auswahl ohne Rassentabelle versucht; mit Zielnamen erfolgt dieser erneute
Versuch nicht.

## Projektstruktur

Wichtige Dateien und Ordner:

```text
PaladinRP/
├── PaladinRP.toc
├── PaladinRP.lua
├── config/Settings.lua
├── locales/
│   ├── Init.lua
│   ├── deDE/, enUS/, frFR/
│   └── Finalize.lua
├── core/
│   ├── Database.lua
│   ├── Text.lua
│   ├── Chat.lua
│   ├── Cooldown.lua
│   ├── Ambient.lua
│   └── Commands.lua
├── data/
├── ui/Settings.lua
├── tests/
│   ├── test_addon.lua
│   ├── test_dispel_texts.py
│   ├── test_gender_neutral_blessings.py
│   ├── test_grand_lexicon.py
│   └── test_self_target_contract.py
├── AMBIENT.md
├── GRAND-LEXICON.md
├── README.md
├── CHANGELOG.md
├── LICENSE
├── LICENSE-TEXTS
└── NOTICE
```

- [PaladinRP.lua](PaladinRP.lua): Login und globale öffentliche API.
- [core/Database.lua](core/Database.lua): Initialisierung und Validierung der Charakterdaten.
- [core/Text.lua](core/Text.lua): Poolpriorität, Auswahl und Textaufbereitung.
- [core/Chat.lua](core/Chat.lua): Kanal, Volkssprache und Chat-Ausgabe.
- [core/Cooldown.lua](core/Cooldown.lua): Gemeinsamer Cooldown-Zustand.
- [core/Ambient.lua](core/Ambient.lua): Ambient-Timer und vorgemerkte Texte.
- [core/Commands.lua](core/Commands.lua): Registrierung und Verarbeitung von `/prp`.
- [ui/Settings.lua](ui/Settings.lua): Platzhalter nur im Quellprojekt, nicht in TOC oder ZIP.
- `locales/`: Laufzeittexte je Sprache. Die parallel vorhandenen Dateien unter
  `data/` sind nicht in der TOC-Ladefolge enthalten.
- `locales/<locale>/Expansion.lua`: zusätzliche geladene Textbestände,
  die RP Text Studio nicht bearbeitet.

Die Kernmodule verwenden `BuildText`, `SendText`, `CooldownReady` und
`StartCooldown`, wie die anderen AddOns. Die bisherigen Namen `BuildRPText`,
`SendRPText` und `IsCooldownReady` bleiben als Aliase erhalten.
`PaladinRP.TryText` ist die öffentliche manuelle Schnittstelle.

Die TOC lädt zunächst Konfiguration, das Forever-Zauberbuch und Sprachdaten, dann die Kernmodule und
zuletzt die Hauptdatei. Interne Funktionen und Daten teilen ausschließlich
die private AddOn-Tabelle; die globalen Datencontainer und
`RPChatMod_Settings` entfallen. Extern bleiben `PaladinRP.TryText` und die
charakterbezogene DB erreichbar.

## Tests

[tests/test_addon.lua](tests/test_addon.lua) ist eine source-only Testsuite.
Sie gehört nicht zur TOC und wird im Spiel nicht geladen. Die Tests benötigen
einen eigenständigen Lua-Interpreter, aber keinen WoW-Client und keine
zusätzliche Bibliothek.

Aus dem Ordner `PaladinRP` jeweils mit Lua 5.1 und Lua 5.4 ausführen:

```text
lua tests\test_addon.lua
```

Der ausführbare Name kann lokal abweichen; unter Windows kann stattdessen der
vollständige Pfad zur jeweiligen `lua.exe` verwendet werden.

Jeder Test lädt die Dateien anhand der TOC in eine neue Mock-Umgebung mit
eigener privater AddOn-Tabelle, DB und Client-Zustand. Geprüft werden
Namespace-Isolation, öffentliche API, Login, DB-Erhalt, Textdaten und
Poolpriorität einschließlich `GREATER_`, Ziel-/Gruppentexte, Kanal- und
Sprachwahl, Chance, Cooldown, Slash-Befehle, strikte Eingabeprüfung,
Klassenbeschränkung, Textgrenzen und Fehlerfälle. Die Tests sind nur im
Quellprojekt vorhanden, nicht im Installations-ZIP.

Die Suite prüft persönliche Überschreibungen über `BuildText`, wo sie
ausgewertet werden; `GetTextPool` bleibt auf Locale-Pools beschränkt. Der
Client-Mock stellt außerdem `UnitCanAssist` für die Zielauswahl bereit.

## Kompatibilität

Die TOC deklariert `Interface: 16001` und Version `0.8.0`. Prüfe die passende
Interface-Version für deinen Client; weitere unterstützte Client-Versionen
sind nicht festgelegt.

Für den Versand wird `C_ChatInfo.SendChatMessage` vorausgesetzt; es gibt
keinen Legacy-Fallback. Die Lua-Tests ersetzen die verwendeten WoW-APIs durch
Mocks und belegen deshalb keine vollständige Ingame-Kompatibilität.

## Lizenz

Dieses AddOn verwendet eine **geteilte Lizenzierung nach Dateityp**:

- Programmcode: **Mozilla Public License 2.0 (MPL-2.0)**, siehe
  [LICENSE](./LICENSE).
- RP-Dialoge, Emote-/Ambient-Texte und Übersetzungen: **CC BY-SA 4.0**, siehe
  [LICENSE-TEXTS](./LICENSE-TEXTS).
- Die verbindliche Zuordnung einer Lua-Datei steht in ihrem
  `SPDX-License-Identifier`.

Weitere Hinweise und der Markenhinweis stehen in [NOTICE](./NOTICE).

## Ambient-Erweiterung (21.10.2026)

Klassen- und rassenspezifisches, dreisprachiges Ambient-System; Konfiguration
mit `/prp ambient`. Details in [AMBIENT.md](AMBIENT.md).
