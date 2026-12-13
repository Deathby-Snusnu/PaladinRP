-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Individually authored supplemental RP dialogue and gestures.
-- No generic recursive fillers, no target substitution, no chat or event code.
local _, addon = ...
local root = addon.localeData.deDE
local voices = {
    Abilities = {
        HOLY_LIGHT = {"Nicht jede Wunde braucht ein Wunder. Aber jede verdient Beachtung.", "*hält die Hände ruhig, während ein warmer Schein zusammenfließt.*"},
        PURIFY = {"Nicht alles, was an uns haftet, gehört zu uns.", "*streicht einen matten Schatten mit einer behutsamen Geste fort.*"},
        LAYONHANDS = {"Das Licht hat heute noch keinen Feierabend.", "*kniet nieder und legt beide Hände in einen warmen Lichtschein.*"},
        REDEMPTION = {"Die Geschichte ist noch nicht zu Ende. Es fehlt ein Kapitel.", "*hält ein heiliges Zeichen hoch und wartet schweigend auf eine Antwort.*"},
        CONSECRATION = {"Dieser Boden steht vorübergehend unter himmlischer Verwaltung.", "*senkt die Hand, während goldene Linien über den Boden wandern.*"},
        EXORCISM = {"Dieser Ort hat keinen Platz für ungebetene Finsternis.", "*hält das Glaubenszeichen entschlossen vor den aufflackernden Schatten.*"},
        FLASH_OF_LIGHT = {"Ein Augenblick Hoffnung ist besser als keiner.", "*öffnet die Faust und lässt einen kurzen warmen Lichtblitz aufleuchten.*"},
        VOICE_OF_TRUTH = {"Die Wahrheit braucht weder Krone noch Trompete.", "*richtet sich auf und spricht mit überraschend ruhiger Stimme.*"},
        TURN_UNDEAD = {"Die Ruhe der Toten ist kein leerer Brauch.", "*hebt das heilige Zeichen, während ein blasser Lichtbogen aufsteigt.*"},
        HOLY_SHOCK = {"Manchmal ist das Licht sanft. Manchmal sehr entschieden.", "*öffnet die Hand in einem kurzen, intensiven Lichtimpuls.*"},
        LIGHT_WATCH = {"Hoffnung soll nicht unbeaufsichtigt bleiben.", "*hält einen kleinen Lichtfunken schützend zwischen den Händen.*"},
        CLEANSE = {"Manches lässt sich nicht mit Stahl aus der Welt schaffen.", "*führt eine ruhige Kreisbewegung aus, bis ein trüber Schein vergeht.*"},
        HAMMER_OF_WRATH = {"Der letzte Einwand ist hiermit eingereicht.", "*lässt einen goldenen Hammer zwischen den Fingern Gestalt annehmen.*"},
        HOLY_WRATH = {"Finsternis, heute ist kein guter Tag für dich.", "*hebt beide Arme, während ein Kranz aus Licht aufstrahlt.*"},
        DIVINE_FAVOR = {"Heute bitte ich um eine gute Gelegenheit, nicht um einen leichten Sieg.", "*atmet tief ein und hält die Hände einen Moment still.*"},
        OATH_OF_LIGHT = {"Ein Versprechen soll auch dann gelten, wenn niemand zuhört.", "*berührt das heilige Zeichen mit zwei Fingern und spricht einen leisen Eid.*"},
        DIVINE_PROTECTION = {"Mein Mut ist groß. Ein wenig Beistand schadet trotzdem nicht.", "*zieht die Arme an den Körper, als ein Lichtmantel Gestalt annimmt.*"},
        HAMMER_OF_JUSTICE = {"Die Verhandlung ist eröffnet. Das Urteil folgt unmittelbar.", "*hebt die Hand, bis die Kontur eines leuchtenden Hammers erscheint.*"},
        RIGHTEOUS_FURY = {"Wenn schon jemand Ärger bekommt, dann bitte ich.", "*tritt bewusst vor die Gefährten und hebt die Waffe entschlossen.*"},
        DIVINE_INTERVENTION = {"Heute zählt, dass jemand den nächsten Morgen erlebt.", "*hält das heilige Symbol mit beiden Händen und senkt entschlossen den Blick.*"},
        HOLY_SHIELD = {"Ein Schild mit göttlicher Unterstützung. Endlich vernünftiges Werkzeug.", "*dreht den Schild, bis goldene Runen an seinem Rand aufflammen.*"},
        DIVINE_SHIELD = {"Mein Glaube ist unerschütterlich. Meine Rüstung leider nicht.", "*betrachtet die strahlende Kuppel ringsum mit einem erleichterten Nicken.*"},
        HAMMER_OF_THE_RIGHTEOUS = {"Mein Hammer ist kein Gesetzbuch, aber er kennt den Ernst der Lage.", "*führt einen entschlossenen Hieb, begleitet von goldenen Lichtsplittern.*"},
        SACRIFICE = {"Lasten werden leichter, wenn man sie nicht allein trägt.", "*legt eine Hand an die Brust und hält die andere schützend ausgestreckt.*"},
        TEMPLARS_BULWARK = {"Solange hier noch jemand Schutz braucht, bleibt dieses Bollwerk stehen.", "*verankert die Stiefel fest und richtet den Schild gerade aus.*"},
        SWIFT_JUDGEMENT = {"Eine rasche Entscheidung muss keine hastige sein.", "*strafft die Schultern und sammelt sich für die nächste Entscheidung.*"},
        JUDGEMENT = {"Ein Urteil braucht Verantwortung, auch wenn es keinen Applaus bekommt.", "*hebt das Siegel und lässt dessen Licht in einem entschlossenen Impuls aufbrechen.*"},
        HOLY_STRIKE = {"Mein Stahl folgt meinem Eid, nicht meiner Laune.", "*führt einen klaren Hieb, während heiliges Licht über die Waffe zieht.*"},
        REPENTANCE = {"Noch ist Zeit, einen anderen Weg zu wählen.", "*senkt die Waffe und hält einen Augenblick schweigend inne.*"},
        SUMMON_WARHORSE = {"Der Weg wird nicht kürzer, aber meine Stiefel werden dankbar sein.", "*zeichnet ein Lichtzeichen, aus dem sich die Gestalt eines Pferdes abhebt.*"},
        SUMMON_CHARGER = {"Auch ein stolzes Ross braucht einen verlässlichen Weggefährten.", "*hebt die Zügel eines aus goldenen Funken erscheinenden Streitrosses.*"},
    },
    Seals = {
        RIGHTEOUSNESS = {"Mein Urteil soll nicht härter sein als mein Gewissen.", "*betrachtet den goldenen Schimmer an der Waffe und nickt bedächtig.*"},
        LIGHT = {"Meine Waffe soll nicht nur Wunden schlagen, sondern Hoffnung wecken.", "*streicht über den warm leuchtenden Waffengriff.*"},
        SEAL_OF_WISDOM = {"Ein guter Gedanke ist auch mitten im Kampf etwas wert.", "*verfolgt eine feine goldene Linie bis zum Knauf der Waffe.*"},
        FURY = {"Zorn braucht einen festen Griff und ein wachsames Gewissen.", "*prüft die eigene Haltung, während das Siegel auf der Waffe glüht.*"},
        SEAL_OF_JUSTICE = {"Gerechtigkeit beginnt manchmal damit, dass jemand innehält.", "*zeichnet eine geschlossene goldene Linie über der Waffe.*"},
        CRUSADER = {"Der Weg ist weit. Der nächste Schritt ist überschaubar.", "*richtet den Wappenrock und nimmt einen entschlossenen Stand ein.*"},
        COMMAND = {"Ein guter Befehl beginnt mit Verantwortung für die Folgen.", "*hält die Waffe aufrecht, bis ein klares Siegel darüber erscheint.*"},
    },
    Blessings = {
        WISDOM = {"Möge der Verstand länger durchhalten als mein Manavorrat.", "*zeichnet eine kleine goldene Rune und betrachtet sie nachdenklich.*"},
        PROTECTION = {"Ein Schild ist nur so viel wert wie der Schutz, den er bietet.", "*spannt mit einer Geste einen goldenen Schutzbogen auf.*"},
        FREEDOM = {"Wer frei gehen kann, entscheidet auch selbst, wohin.", "*öffnet die Hände, als lösten sich unsichtbare Fesseln.*"},
        KINGS = {"Eine Krone ist schwer. Würde sollte leichter zu tragen sein.", "*neigt das Haupt und lässt einen feinen goldenen Schein aufsteigen.*"},
        MIGHT = {"Kraft ist ein Werkzeug. Entscheidend ist, wofür wir sie nutzen.", "*legt die Hand an den Waffengurt und hebt sie zu einem kräftigenden Segen.*"},
        SALVATION = {"Nicht jede Schlacht verlangt, dass alle gleichzeitig im Mittelpunkt stehen.", "*senkt beschwichtigend die Hand und lässt den auffälligen Schein verblassen.*"},
    },
    GreaterBlessings = {
        WISDOM = {"Lasst uns nicht nur gemeinsam handeln, sondern gemeinsam nachdenken.", "*zeichnet mehrere kleine Lichtzeichen über den versammelten Reihen.*"},
        KINGS = {"Würde ist kein Privileg des Adels. Sie gehört allen.", "*hebt beide Hände über die Reihen und neigt ehrerbietig das Haupt.*"},
        MIGHT = {"Wenn viele Schultern dieselbe Last tragen, wird sie leichter.", "*breitet die Arme aus, während goldene Strahlen über die Reihen wandern.*"},
        SALVATION = {"Wir brauchen keine Ehrenplätze im Blickfeld des Feindes.", "*führt die Hand über die Reihen, während ein goldener Schleier zur Ruhe kommt.*"},
    },
    Auras = {
        DEVOTION = {"Wer hinter mir steht, darf sich auf mehr als gute Absichten verlassen.", "*richtet den Schild nach außen, während ein schützender Schein aufsteigt.*"},
        CONCENTRATION = {"Nicht jedes Geräusch verdient einen Platz in meinen Gedanken.", "*zählt zwei ruhige Atemzüge und blendet den Lärm ringsum aus.*"},
        SHADOW = {"Finsternis ist kein Grund, den eigenen Kompass zu verlieren.", "*beobachtet, wie der Schatten an einem schimmernden Schutzsaum zerfällt.*"},
        FROST = {"Der Winter darf unsere Stiefel prüfen, nicht unsere Entschlossenheit.", "*schüttelt Reif vom Handschuh und lässt einen warmen Schimmer aufsteigen.*"},
        FIRE = {"Das Feuer darf wärmen. Mehr wurde nicht vereinbart.", "*hält einen leuchtenden Schutzkreis gegen die aufsteigende Hitze.*"},
        RETRIBUTION = {"Ein Angriff auf die Schutzlosen ist keine Einladung zur Gleichgültigkeit.", "*klopft mit der freien Hand gegen den Schild, bis ein heller Ton erklingt.*"},
    },
}
for category, entries in pairs(voices) do
    for key, lines in pairs(entries) do
        local node = assert(root[category] and root[category][key], category.."/"..key)
        local pools = {(assert(node.gruppe, category.."/"..key.."/gruppe"))}
        if node.ziel and #node.ziel > 0 then pools[#pools+1] = node.ziel end
        for _, pool in ipairs(pools) do
            for _, line in ipairs(lines) do
                local found = false
                for _, old in ipairs(pool) do if old == line then found = true; break end end
                if not found then pool[#pool+1] = line end
            end
        end
    end
end

-- HAMMER_OF_WRATH is an enemy-targeted spell in the documented spellbook.
local hammer = root.Abilities.HAMMER_OF_WRATH
hammer.ziel = hammer.ziel or {}
for _, line in ipairs({"%s, das Licht hat seinen letzten Einwand noch nicht erhoben.", "*schleudert einen goldenen Lichtbogen in Richtung %s.*"}) do
    local found = false
    for _, old in ipairs(hammer.ziel) do if old == line then found = true; break end end
    if not found then hammer.ziel[#hammer.ziel+1] = line end
end
