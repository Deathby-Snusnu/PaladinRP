-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- Role-playing dialogue, emote, ambient, and translation text in this
-- file is licensed under the Creative Commons Attribution-ShareAlike
-- 4.0 International License.

-- Greater blessings data.
-- ==========================================
-- PALADIN RP
-- GROSSE SEGEN
-- ==========================================

local _, addon = ...

addon.localeData.deDE.GreaterBlessings = {

    ["MIGHT"] = {
        name = "Großer Segen der Macht",

        ziel = {
            "Das Licht gebe Euren Reihen Macht und Stärke.",
            "Möge das Licht jeden Arm an Eurer Seite stärken.",
            "Möge die Kraft des Lichts Eure Reihen erfüllen.",
            "Eure Gefährten sollen mit Mut und Kraft voranschreiten.",
            "Das Licht stärke alle, die an Eurer Seite kämpfen.",
        },

        gruppe = {
            "Das Licht gebe uns Macht und Stärke.",
            "Möge die Stärke des Lichts unsere Reihen erfüllen.",
            "Jeder von uns finde die Kraft, standhaft zu bleiben.",
            "Gemeinsam tragen wir Stärke in die Schlacht.",
            "Das Licht stärke uns alle.",
        },
    },

    ["WISDOM"] = {
        name = "Großer Segen der Weisheit",

        ziel = {
            "Das Licht gebe Euren Reihen Weisheit.",
            "Möge das Licht die Gedanken Eurer Gefährten erhellen.",
            "Klarheit begleite jeden, der an Eurer Seite steht.",
            "Eure Reihen mögen mit Bedacht handeln.",
            "Das Licht leite die Gedanken Eurer Verbündeten.",
        },

        gruppe = {
            "Das Licht gebe uns Weisheit.",
            "Möge unser Geist vom Licht geführt werden.",
            "Lasst uns mit klarem Geist und ruhigem Urteil handeln.",
            "Möge Weisheit unsere Schritte lenken.",
            "Das Licht erhelle unsere Gedanken.",
        },
    },

    ["KINGS"] = {
        name = "Großer Segen der Könige",

        ziel = {
            "Möge das Licht Euren Reihen Stärke und Würde verleihen.",
            "Das Licht erhebe Mut und Kraft all jener an Eurer Seite.",
            "Mögen Eure Gefährten aufrecht und entschlossen stehen.",
            "Eure Reihen sollen in Stärke und Würde zusammenstehen.",
            "Mögen Mut, Kraft und Anmut Eure Verbündeten begleiten.",
        },

        gruppe = {
            "Möge das Licht uns Stärke und Würde verleihen.",
            "Mögen Stärke und Würde uns begleiten.",
            "Möge jeder von uns aufrecht und entschlossen handeln.",
            "Gemeinsam stehen wir stark im Licht.",
            "Das Licht erhebe uns alle.",
        },
    },

    ["SALVATION"] = {
        name = "Großer Segen der Rettung",

        ziel = {
            "Möge der Zorn des Feindes an Euren Reihen vorübergehen.",
            "Das Licht lenke feindliche Augen von Euren Gefährten fort.",
            "Eure Verbündeten mögen wirken, ohne unnötig Aufmerksamkeit zu wecken.",
            "Möge der Feind andere Bedrohungen zuerst erkennen.",
            "Das Licht halte den Blick des Feindes von Euren Reihen fern.",
        },

        gruppe = {
            "Möge der Zorn des Feindes an uns vorübergehen.",
            "Das Licht lenke feindliche Augen von uns fort.",
            "Wir wirken mit Bedacht und ziehen keinen unnötigen Zorn auf uns.",
            "Mögen unsere Feinde ihre Aufmerksamkeit anderswo binden.",
            "Das Licht halte den Blick des Feindes von uns fern.",
        },
    },
}

-- Distinct friendly-target voices for greater blessings.
local greater = addon.localeData.deDE.GreaterBlessings
local targetVoices = {
    MIGHT = {"Eure Gefährten mögen ihre Kraft füreinander einsetzen, %s.", "Mögen eure Reihen gemeinsam tragen, was allein zu schwer wäre.", "*hebt beide Hände über %s und die versammelten Gefährten.*"},
    WISDOM = {"Möge kluger Rat eure Gefährten begleiten, %s.", "Lasst eure Reihen auch im Getöse einen klaren Gedanken bewahren.", "*zeichnet über %s ein Lichtzeichen, das sich über die Reihen verteilt.*"},
    KINGS = {"Möge jeder an Eurer Seite aufrecht gehen, %s.", "Eure Gefährten tragen Würde auch ohne Krone.", "*neigt vor %s das Haupt und lässt einen goldenen Glanz über die Gefährten ziehen.*"},
    SALVATION = {"Möge der feindliche Zorn Eure Gefährten verschonen, %s.", "Eure Reihen mögen ihren Auftrag erfüllen, ohne unnötig aufzufallen.", "*senkt vor %s die Hand, während der helle Schein über den Reihen verblasst.*"},
}
for key, lines in pairs(targetVoices) do
    local node = assert(greater[key], key)
    node.ziel = node.ziel or {}
    for _, line in ipairs(lines) do
        local found = false
        for _, old in ipairs(node.ziel) do if old == line then found = true; break end end
        if not found then node.ziel[#node.ziel+1] = line end
    end
end
