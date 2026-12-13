-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- Role-playing dialogue, emote, ambient, and translation text in this
-- file is licensed under the Creative Commons Attribution-ShareAlike
-- 4.0 International License.

local _, addon = ...

addon.localeData.frFR.GreaterBlessings = {MIGHT={name="Bénédiction de puissance supérieure",gruppe={"Que la Lumière accorde sa force à notre compagnie."}},WISDOM={name="Bénédiction de sagesse supérieure",gruppe={"Que la Lumière nous accorde à tous la sagesse."}},KINGS={name="Bénédiction des rois supérieure",gruppe={"Que la bénédiction des rois repose sur nous tous."}},SALVATION={name="Bénédiction de salut supérieure",gruppe={"Que les regards hostiles se détournent de notre compagnie."}}}

-- Distinct friendly-target voices for greater blessings.
local greater = addon.localeData.frFR.GreaterBlessings
local targetVoices = {
    MIGHT = {"Que vos compagnons mettent leur force au service les uns des autres, %s.", "Que vos rangs portent ensemble ce qui serait trop lourd à porter seul.", "*lève les mains au-dessus de %s et des compagnons rassemblés.*"},
    WISDOM = {"Que de sages conseils accompagnent vos compagnons, %s.", "Que vos rangs gardent une pensée claire même au milieu du vacarme.", "*trace au-dessus de %s un signe qui se répand dans les rangs.*"},
    KINGS = {"Que chacun à vos côtés marche la tête haute, %s.", "Vos compagnons portent leur dignité sans couronne.", "*incline la tête devant %s tandis qu'un éclat doré traverse les compagnons.*"},
    SALVATION = {"Que la colère ennemie épargne vos compagnons, %s.", "Que vos rangs accomplissent leur devoir sans attirer inutilement l'attention.", "*abaisse la main devant %s tandis que la vive lueur au-dessus des rangs s'estompe.*"},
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
