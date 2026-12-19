-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

-- Login und globale öffentliche API des AddOns.
local _, addon = ...
local L = addon.Console.L

PaladinRP = addon
addon.ready = false

function addon.TryText(emote)
    if not addon.ready then
        addon.Notify(L("Noch nicht geladen. Bitte wartet auf PLAYER_LOGIN.", "Not loaded yet. Wait for PLAYER_LOGIN.", "Pas encore chargé. Attendez PLAYER_LOGIN."))
        return false
    end
    if not addon.isPaladin then
        addon.Notify(L("RP-Texte sind nur für Paladine verfügbar.", "RP texts are only available for paladins.", "Textes RP réservés aux paladins."))
        return false
    end
    if type(emote) ~= "string" or emote == "" then
        addon.Notify(L(
            "Benutzung: /prp <textschlüssel>. /prp list zeigt die verfügbaren Textschlüssel.",
            "Usage: /prp <key>. /prp list shows the available text keys.",
            "Utilisation : /prp <clé>. /prp list affiche les clés de texte disponibles."
        ))
        return false
    end
    if addon.FlushPendingAmbient and addon.FlushPendingAmbient() then return true end
    emote = emote:upper()
    if not addon.CooldownReady() then
        return false
    end
    if math.random(100) > addon.db.textChance then
        return false
    end

    local text = addon.BuildText(emote)
    if not text then
        addon.Notify(L("Kein Text für ", "No text for ", "Aucun texte pour ") .. emote .. L(" vorhanden.", " available.", " disponible."), "error")
        return false
    end
    if addon.SendText(text) then
        addon.StartCooldown()
        return true
    end
    return false
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:SetScript("OnEvent", function()
    addon.InitializeDatabase()
    local _, class = UnitClass("player")
    addon.isPaladin = class == "PALADIN"
    addon.ready = true
    addon.StartAmbientSystem()
    addon.Console.Login()
end)
