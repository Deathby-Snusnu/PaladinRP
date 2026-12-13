# Dreisprachiges Paladin-Lexikon (0.9.0)

Das frühere deutsche GrandLexicon besitzt jetzt englische und französische Gegenstücke. Die ursprünglichen 20 Fähigkeitspaare, 20 allgemeinen Ambient-Zeilen und 14 Rassenpaare werden in allen drei Sprachen geladen. Rassenpaare werden nur einmal in REFLECTION beziehungsweise VIGIL ergänzt, statt in jede der fünf Kategorien kopiert. Die eigenständigen AmbientRacial-Dateien enthalten die kategorisierten Profile. Allgemeine Ambient-Texte bleiben als getrennte Fallback-Pools erhalten.

Die 14 vorhandenen Rassentoken sind redaktionelle Profile, keine Aussage über aktuell spielbare Volk/Klasse-Kombinationen. Bestehende Quelldaten, persönliche Texte, Zielmodi, Makros und Chatpfade bleiben erhalten; die generische Expansion wurde durch eigene Fähigkeitsstimmen ersetzt.

Tests: `python -m unittest discover -s tests -v`, `lua5.1 tests/test_content_parity.lua` und Lua 5.4. Ingame-Abnahme ausstehend.
