-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Role-playing text: CC BY-SA 4.0.
local _, addon = ...

-- Category-specific racial dialogue plus a shared category gesture.
addon.localeData.deDE.ambientRacial = {
    Dwarf = {
        PRAYER = {"Licht, halt meine Hand so ruhig wie einen Amboss.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Bei meinem Bart, ein Versprechen haelt laenger als jeder Schild.", "Bei meinem Schild und meinem Bart: Dieses Wort bleibt stehen.", "*klopft zweimal gegen seinen Schild und nickt zufrieden.*", "Ein Zwerg bricht keinen Eid, nur weil der Weg steinig wird.", "Mein Wort wird nicht weicher, nur weil der Weg bergauf führt.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Man kann einen Hammer neu schmieden. Bei einem gebrochenen Versprechen ist das schwieriger.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Wache läuft. Mein Bier wartet. In dieser Reihenfolge.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Mögen eure Stiefel halten und eure Taschen niemals leer sein.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Human = {
        PRAYER = {"Moege das Licht uns auch heute den rechten Weg zeigen.", "Licht, lass uns im Zweifel menschlich bleiben.", "*nimmt einen Augenblick Zeit fuer ein stilles Gebet.*", "Moege unsere Pflicht groesser sein als unser Stolz.", "Licht, erinnere mich an die Menschen hinter jedem Banner.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Der Eid gilt auch jenseits der Mauern von Sturmwind.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Kein Gesetzbuch erspart uns die Frage nach dem Gewissen.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Glocken der Stadt fehlen hier draußen. Ich zähle die Sterne.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge jede Heimkehr so willkommen sein wie die erste.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Undead = {
        PRAYER = {"Licht, ich bitte nicht um Wärme für meine Knochen, sondern für mein Herz.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Mein Eid hat den Tod überlebt. Er wird auch diese Nacht überstehen.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Früher fürchtete ich das Ende. Heute fürchte ich eher ein sinnloses Weitergehen.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Schlaf ist ein Luxus, den ich euch gern gönne.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge das Leben euch freundlich begegnen, solange ihr es habt.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    BloodElf = {
        PRAYER = {"Licht, bewahre mich vor dem Irrtum, Glanz mit Güte zu verwechseln.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Meine Pflicht bleibt bestehen, auch wenn der Prunk vergeht.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Stolz allein erhellt keinen Weg. Das Licht muss auch in uns wohnen.", "Eleganz ersetzt keine Aufrichtigkeit. Das musste ich lernen.", "*richtet sorgfaeltig das Gewand und senkt nachdenklich den Blick.*", "Das Licht laesst sich nicht mit blossen Worten beeindrucken.", "Nicht jeder goldene Schmuck verbirgt ein goldenes Herz.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Auch eine elegante Wache muss sich die Augen offen halten.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge euer Mut mehr leuchten als jede polierte Rüstung.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Draenei = {
        PRAYER = {"Licht, begleite auch jene, die noch nach einer Heimat suchen.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Ein langer Weg ändert nichts an einem aufrichtigen Versprechen.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Heimat ist vielleicht weniger ein Ort als die Verantwortung füreinander.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Sterne waren lange meine Weggefährten. Heute teilen wir die Wache.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge euer Weg einen Hafen finden, wenn die Reise schwer wird.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Tauren = {
        PRAYER = {"Erdenmutter, lass mich Kraft mit Sanftmut verbinden.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Ich will den Kreis schützen, nicht über ihn herrschen.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Ein großer Schatten spendet auch Schutz. Die Größe allein sagt wenig.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Ebene verrät jeden unruhigen Schritt. Ich höre zu.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge eure Kraft den Frieden nähren wie Regen die Weide.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    NightElf = {
        PRAYER = {"Möge zwischen den alten Bäumen ein freundliches Licht bewahrt bleiben.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Meine Wacht gilt den Lebenden und den Erinnerungen dieses Waldes.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Die ältesten Bäume haben viele Gewissheiten kommen und gehen sehen.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Blätter sprechen leiser als die Schritte auf diesem Pfad.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge die Ruhe der Dämmerung euch auch im Kampf begleiten.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Gnome = {
        PRAYER = {"Licht, falls du eine Anleitung hast, wäre jetzt ein guter Zeitpunkt.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Sicherheitskonzept: Niemand bleibt zurück. Keine Ausnahmen im Kleingedruckten.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Ein Modell der Gerechtigkeit ohne Mitgefühl hat einen Konstruktionsfehler.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Der Schild ist justiert. Die Nacht leider noch nicht.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Mögen alle eure Pläne einen vernünftigen Notausgang haben.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Troll = {
        PRAYER = {"Mögen die Geister meine Stimme hören, auch wenn ich leise spreche.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Ein Versprechen hält seinen Takt auch ohne Trommel.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Nicht jeder Tanz braucht einen Sieger. Manche brauchen nur Geduld.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Nacht hat ihren eigenen Rhythmus. Heute höre ich besonders genau hin.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge euer Schritt leichter sein als die Sorgen, die ihr tragt.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Orc = {
        PRAYER = {"Ahnen, bewahrt meine Hand vor unnötigem Zorn.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Ein Eid ist kein Kriegsschrei. Er muss den Kampf überdauern.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Ich habe Mut gesehen, der keine Waffe in der Hand hielt.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Sippe ruht. Meine Wacht ist ein Teil ihrer Stärke.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Mögt ihr stark genug sein, um Frieden zu wählen.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Goblin = {
        PRAYER = {"Licht, ich verspreche, diese Bitte nicht in Rechnung zu stellen.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Dieses Versprechen gilt ohne Laufzeitbegrenzung und ohne versteckte Gebühren.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Ein guter Handel bringt beiden Seiten etwas. Vergebung vielleicht auch.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Nachtschicht. Keine Zuschläge. Freiwillig. Ich erstaune mich selbst.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge euer größter Gewinn sein, dass alle heil heimkommen.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Worgen = {
        PRAYER = {"Licht, lass meine Entscheidungen lauter sein als mein inneres Knurren.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Die Gestalt mag sich ändern. Mein Wort ändert sich nicht.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Selbstbeherrschung heißt nicht, dass man nichts empfindet.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Ich brauche heute keine Laterne, nur ein offenes Ohr.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge eure innere Unruhe irgendwann einen freundlichen Ort finden.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Pandaren = {
        PRAYER = {"Ein stilles Gebet und eine Tasse Tee passen gut zusammen.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Mein Versprechen soll so beständig sein wie ein gut gepflegter Garten.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Manchmal löst eine Mahlzeit mehr Streit als eine lange Predigt.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Nacht ist ruhig. Eine gute Gelegenheit, Geduld zu üben.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge euer Weg Platz für Rast, Freundschaft und eine warme Mahlzeit lassen.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
    Skyborne = {
        PRAYER = {"Licht, lass mich die Freiheit anderer ebenso achten wie meine eigene.", "*senkt den Blick und berührt das Zeichen des Glaubens.*"},
        OATH = {"Kein Wind trägt mich so weit, dass mein Wort mich nicht mehr erreicht.", "*legt die Hand auf die Brust und verharrt einen Moment.*"},
        REFLECTION = {"Wer den Himmel kennt, weiß, dass Freiheit auch Verantwortung trägt.", "*betrachtet nachdenklich den Weg vor sich.*"},
        VIGIL = {"Die Wolken ziehen weiter. Ich bleibe, bis die Wacht endet.", "*prüft den Schildriemen und lauscht der Umgebung.*"},
        BLESSING = {"Möge jeder neue Horizont euch mehr Hoffnung als Furcht schenken.", "*hebt eine Hand zu einem stillen Segensgruß.*"},
    },
}
