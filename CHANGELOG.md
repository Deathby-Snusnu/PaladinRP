# Changelog

## Aktueller Quellstand: 0.9.6 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/prp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.9.5 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`, optional kategorienbezogen `AMBIENT_<KATEGORIE>`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

## Historischer Quellstand: 0.9.4 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `PaladinRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

## Historischer Quellstand: 0.9.3 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.9.2 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.9.1 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: 0.9.0 (unveröffentlicht)

- Individuelle Originaldialoge und Emotes für 52 Zauberbuchschlüssel und SALVATION/GREATER_SALVATION in DE/EN/FR ersetzen die rekursive generische Expansion. Keine neuen Handler oder ID-Zuordnungen.
- GrandLexicon-Fähigkeits-, Ambient- und Rassenformulierungen in EN/FR übersetzt, wiederholte Ambient-Kopien durch kategorisierte Profile ersetzt.
- 70 kategorisierte Ambient-Pfade je Sprache (14 vorhandene Profile × fünf Kategorien); vier große Segen und Hammer des Zorns mit zielbezogenen Ergänzungen. Keine ungeprüfte neue Rassen-/Klassenkombination.
- Versionsangaben synchronisiert; keine Änderungen an Chat, Zielauflösung, persönlichen Texten oder SavedVariables.

## Historischer Quellstand: 0.8.2 (unveröffentlicht)

Version `0.8.2` entspricht der TOC.

- YELL als zulässiger gespeicherter Chatkanal, Konsolenhilfe und Validierung angeglichen.
- Regression für YELL-Sprachauswahl, Emote-Vorrang und Speicherung.

## Historischer Quellstand: 0.8.1 (unveröffentlicht)

Version `0.8.1` entspricht der TOC. Gemeinsame Konsolendiagnose und Hilfe, Rassentextchance und lesende Einstellungsabfragen ergänzt. Ambient-Vormerkung kann diagnostiziert werden, ohne sie zu verändern. Keine Änderungen an Textpools oder SavedVariables.

Aenderungen an PaladinRP werden in dieser Datei dokumentiert.

## Aktueller Quellstand: 0.8.0 (unveröffentlicht)

- **Richturteil** (`JUDGEMENT`, Alias `JUDGMENT`) mit umfangreichen eigenen /say- und /me-Texten in Deutsch, Englisch und Französisch eingeführt.
- Gegen das Forever-Paladin-Zauberbuch (Build 1.60.1.70790) abgeglichen: **52 eindeutige Schlüssel** für Heilig, Schutz, Vergeltung und Reittiere. **26 bisher fehlende** RP-Schlüssel ergänzt, darunter Heiliger Stoß, Weihe, Heiliger Schild und Buße.
- `SEAL_OF_WISDOM` als eindeutigen Siegel-Schlüssel neben dem bisherigen `WISDOM` (Segen der Weisheit) ergänzt. Neues `SEAL_OF_JUSTICE` ohne Änderung bestehender Siegel.
- Zielauflösung je Fähigkeit: Freund, Gegner, beide oder keine Namen; keine feindlichen Namensansprachen für befreundete Ziele.
- Python- und Lua-5.1/5.4-Regressionstests für Sprachparität, Zielregeln, Emotes, Bestandsschutz und TOC-Ladereihenfolge.

## Historischer Quellstand: 0.7.0 (unveröffentlicht)

- Fuer unterstuetzende Schluessel wird kein eigener Charaktername als Ersatz
  fuer ein fehlendes freundliches Ziel eingesetzt. Ziel- und Poolregeln
  stehen in der README.
- Die Lua-Suite prueft persoenliche Pools ueber `BuildText` und stellt den
  `UnitCanAssist`-Mock bereit, passend zum aktuellen Laufzeitpfad.
- `RIGHTEOUS_FURY` mit lokalisierten Selbstbuff-Texten ergaenzt; zwei deutsche
  Segens-Emotes geschlechtsneutral formuliert.
- Zielbehandlung fuer Selbstzauber und ziellose Rassentexte abgesichert.

## [0.6.0] - 2026-10-26

### Dokumentation

- TOC-Version, persoenlichen Fallback, Zielregeln und Locale-Erweiterungen
  am aktuellen Code ausgerichtet; gemeinsame Anleitungen verlinkt.

### Änderungen

- `HAMMER_OF_WRATH` als kanonischen Schluessel eingefuehrt; bestehende
  `HAMMER`-Makros und persoenliche Texte bleiben kompatibel.
- Gemeinsame Kernfunktionen in `TryText` auf `BuildText`, `SendText` und
  `CooldownReady` umgestellt; bisherige Funktionsnamen bleiben als Aliase.
- Dokumentation und Integrationstests um die projektweit einheitliche
  Kernmodulschnittstelle ergaenzt.
- Datenbank, Textauswahl, Chat, Cooldown und Befehle in eigene Core-Module
  ausgelagert. Die Hauptdatei enthaelt die oeffentliche API
  `PaladinRP.TryText` und das Login-Ereignis.
- Standardwerte nach `addon.defaults` und Textdaten in den privaten
  AddOn-Namespace verschoben. `RPChatMod_Settings` und globale Textcontainer
  werden nicht mehr benoetigt; `PaladinRP_CharacterDB` bleibt erhalten.
- TOC-Ladereihenfolge an die Module angepasst und den funktionslosen
  UI-Platzhalter aus der Ladeliste entfernt, ohne seine Datei zu loeschen.
- README mit deutschen Kapiteln, relativen Links, Modulbeschreibung und
  Verhaltensregeln aktualisiert.
- Zahlenargumente strikt als ganze Zahlen geprueft: Chance 0-100,
  Cooldown 0-3600.
- Beschaedigte Charakterdaten mit Meldung repariert, gueltige Werte erhalten.
- Explizit nicht verfuegbare Gruppenkanaele brechen ohne oeffentlichen
  SAY-Fallback ab.
- Erste Textausgabe ohne anfaengliche Cooldown-Sperre; RP-Ausgabe nur fuer
  Paladine.
- Literale Platzhalterersetzung und Textpruefung auf maximal 255 Bytes,
  Zeilenumbrueche und Chat-Markierungen.
- Sprachunabhaengige Volkssprach-IDs und Normalisierung von Scourge zu Undead.
- Mit `*...*` markierte Handlungstexte werden ohne Sternchen als `/me`-Emotes
  gesendet.
- Vor-Login-Aufrufe der API werden sicher abgelehnt; `PaladinRP.TryText`
  liefert einen booleschen Status.
- RP-Ausgabesprache pro Charakter (`deDE`, `enUS`, `frFR`) mit sofortiger
  Aktivierung nach dem Umschalten. Sprachdateien werden einzeln initialisiert;
  eine nicht geladene Sprache kann nicht aktiviert werden.

### Hinzugefuegt

- Lokalisierte Rollenspieltexte fuer `PURIFY`, `CLEANSE` und
  `HAMMER_OF_JUSTICE`; die aktuellen Zielregeln stehen in der README.
- Der deutsche Grosslexikon-Textbestand wurde um Zauber, Auren, Segen,
  Ambient- und Rassentexte erweitert.
- Dynamische Schluessellisten mit `/prp list`, `/prp list racial` und
  `/prp list all` ergaenzt.
- `/prp help`, `/prp list` und `/prp status`.
- TOC-gesteuerte Regressionstests in `tests/test_addon.lua` fuer Lua 5.1 und
  Lua 5.4 mit isolierten Mock-Umgebungen; nicht Bestandteil des Installations-ZIP.
- `/prp channel` zum Anzeigen und Aendern des Ausgabe-Chatkanals pro Charakter.
- SAY als Standardkanal unabhaengig vom Gruppenstatus; der Ausgabechat bleibt
  ueber `config/Settings.lua` konfigurierbar.
- Zusaetzliche Rollenspieltexte fuer Hammer des Zorns, Handauflegung und
  Goettlichen Schild.
- Zusaetzliche Gruppen- und Zieltexte fuer vorhandene Auren, normale Segen,
  grosse Segen und Siegel.
- Zusaetzliche zwergische und menschliche Rassentexte sowie zwergische Texte
  fuer Kreuzfahrer, Rechtschaffenheit und Furor.
- Eindeutige `GREATER_`-Textschluessel fuer grosse Segen zur Vermeidung von
  Namenskonflikten mit normalen Segen.

## [0.2.0] - 2026-10-14

### Geaendert

- Einheitliche Textauswahl und Fallback-Logik.
- Personaltexte blockieren Locale-Fallback nicht mehr.
- Erweiterter DE/EN/FR-Textvorrat.

## [0.1.0] - 2026-10-06

### Hinzugefügt

- Grundstruktur des WoW-Addons mit TOC-Metadaten und charakterbezogen
  gespeicherten Einstellungen.
- `/prp`-Befehl fuer zufaellige Rollenspieltexte.
- Textpools fuer Segen, grosse Segen, Auren, Siegel, Faehigkeiten und Voelker.
- Zielbezogene Texte mit `%s`-Ersetzung sowie Gruppentexte ohne Ziel.
- Einstellbare Textchance und Abklingzeit.
- Automatische Auswahl des Chatkanals abhaengig vom Gruppenstatus.
- Deutschsprachige Projektdokumentation in der README.

### Hinweis

- Die Datei fuer die Einstellungsoberflaeche ist vorhanden, eine grafische
  Konfigurationsoberflaeche ist jedoch nicht implementiert.

## Ambient-Erweiterung (21.10.2026)

Klassen- und rassenspezifisches, dreisprachiges Ambient-System; Konfiguration mit `/prp ambient`. Details in `AMBIENT.md`.

## Ambient-Textausbau (21.10.2026)

- Sechs neue Varianten je allgemeiner Kategorie, plus Rassentexte fuer Zwerg, Mensch und Blutelf. Keine Aenderung an den Ambient-Triggern oder SavedVariables.
