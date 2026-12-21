-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local L = addon.Console.L

-- Dynamic text-key listing, including keys added through RP Text Studio.
-- "list": usable for this character; "list racial": racial keys for this race;
-- "list all": all races/classes, with source labels.
local function ShowDynamicList(mode, kind)
    if mode ~= "" and mode ~= "racial" and mode ~= "all" then
        addon.Notify(L("Benutzung: /", "Usage: /", "Utilisation : /") .. kind .. " list [racial|all]")
        return
    end
    local race = addon.GetPlayerRaceToken and addon.GetPlayerRaceToken() or select(2, UnitRace("player"))
    local _, class = UnitClass("player")
    local found = {}
    local function Add(key, source)
        if type(key) ~= "string" then return end
        if not found[key] then found[key] = {} end
        found[key][source] = true
    end
    local function Flat(pool, source)
        if type(pool) ~= "table" then return end
        for key, val in pairs(pool) do
            if type(val) == "table" then Add(key, source) end
        end
    end
    local function Racial(pool, source)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for raceKey, values in pairs(pool) do Flat(values, source .. ":" .. raceKey) end
        else
            Flat(pool[race], source .. ":" .. tostring(race))
        end
    end
    local function Class(pool, source)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for classKey, values in pairs(pool) do Flat(values, source .. ":" .. classKey) end
        else
            Flat(pool[class], source .. ":" .. tostring(class))
        end
    end
    local function RaceClass(pool)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for raceKey, classes in pairs(pool) do
                for classKey, values in pairs(classes) do
                    Flat(values, L("Rasse+Klasse:", "Race+Class:", "Race+Classe :") .. raceKey .. "/" .. classKey)
                end
            end
        else
            local classes = pool[race]
            if type(classes) == "table" then Flat(classes[class], L("Rasse+Klasse:", "Race+Class:", "Race+Classe :") .. tostring(race) .. "/" .. tostring(class)) end
        end
    end
    local lang = addon.GetOutputLanguage and addon.GetOutputLanguage() or "deDE"
    for _, locale in ipairs({lang, "deDE"}) do
        local data = addon.localeData and addon.localeData[locale]
        if type(data) == "table" then
            if mode ~= "racial" then
                if kind == "prp" then
                    for _, tableName in ipairs({"Blessings", "Auras", "Seals", "Abilities"}) do Flat(data[tableName], tableName) end
                    if type(data.GreaterBlessings) == "table" then
                        for key, val in pairs(data.GreaterBlessings) do
                            if type(val) == "table" then Add("GREATER_" .. key, "GreaterBlessings") end
                        end
                    end
                elseif kind == "rc" then
                    Flat(data.generalTexts, L("Allgemein", "General", "Général"))
                    Class(data.classTexts, L("Klasse", "Class", "Classe"))
                    RaceClass(data.raceClassTexts)
                else
                    Flat(data.texts, L("Allgemein", "General", "Général"))
                end
            end
            if kind == "prp" then Racial(data.Racial, L("Rasse", "Race", "Race"))
            elseif kind == "rc" then Racial(data.raceTexts, L("Rasse", "Race", "Race"))
            else Racial(data.racial, L("Rasse", "Race", "Race")) end
        end
    end
    if mode ~= "racial" and type(addon.db) == "table" then Flat(addon.db.personalTexts, L("Persönlich", "Personal", "Personnel")) end
    if mode ~= "racial" and addon.GetLocalizedPersonalTexts then Flat(addon.GetLocalizedPersonalTexts(), L("Persönlich", "Personal", "Personnel")) end
    local keys = {}
    for key in pairs(found) do keys[#keys + 1] = key end
    table.sort(keys)
    addon.Notify(L("Textschlüssel (", "Text keys (", "Clés de texte (") .. (mode == "" and L("aktuell", "current", "actuel") or mode) .. "): " .. #keys)
    if #keys == 0 then addon.Notify(L("Keine passenden Textschlüssel gefunden.", "No matching text keys found.", "Aucune clé de texte correspondante.")) end
    for _, key in ipairs(keys) do
        if mode == "all" then
            local sources = {}
            for source in pairs(found[key]) do sources[#sources + 1] = source end
            table.sort(sources)
            addon.Notify(key .. " [" .. table.concat(sources, ", ") .. "]")
        else
            addon.Notify(key)
        end
    end
end

local function ShowHelp()
    addon.Notify(addon.Console.L("Hilfe", "Help", "Aide"))
    addon.CommandHelp("/prp")
    addon.Notify("/prp personal chance [0-100]")
    addon.Notify("/prp might")
    addon.Notify("/prp wisdom")
    addon.Notify("/prp protection")
    addon.Notify("/prp freedom")
    addon.Notify("/prp kings")
    addon.Notify("/prp devotion")
    addon.Notify("/prp judgement | holy_strike | holy_shield")
    addon.Notify("/prp retribution")
    addon.Notify("/prp help | list [racial|all] | status")
    addon.Notify("/prp chance 0-100 | /prp cooldown 0-3600")
    addon.Notify("/prp channel [SAY|YELL|PARTY|RAID|INSTANCE_CHAT|AUTO]")
    addon.Notify("/prp language deDE|enUS|frFR")
end

local function HandleChannel(argument)
    if argument == "" then
        addon.Notify(string.format(
            L("Aktueller Chatkanal: %s. ", "Current chat channel: %s. ", "Canal actuel : %s. ") ..
            L("Benutzung: /prp channel SAY|YELL|PARTY|RAID|INSTANCE_CHAT|AUTO", "Usage: /prp channel SAY|YELL|PARTY|RAID|INSTANCE_CHAT|AUTO", "Utilisation : /prp channel SAY|YELL|PARTY|RAID|INSTANCE_CHAT|AUTO"),
            addon.db.chatChannel
        ))
        return
    end

    local channel = argument:upper()
    if not addon.channels[channel] then
        addon.Notify(L("Ungültiger Chatkanal. ", "Invalid chat channel. ", "Canal de chat invalide. ") ..
            L("Erlaubt sind SAY, YELL, PARTY, RAID, INSTANCE_CHAT und AUTO.", "Allowed: SAY, YELL, PARTY, RAID, INSTANCE_CHAT and AUTO.", "Canaux autorisés : SAY, YELL, PARTY, RAID, INSTANCE_CHAT et AUTO."), "error")
        return
    end
    addon.db.chatChannel = channel
    addon.Notify(string.format(L("Chatkanal auf %s gesetzt.", "Chat channel set to %s.", "Canal défini sur %s."), channel))
end

local function HandleChance(argument)
    local value = tonumber(argument)
    if not argument:match("^%d+$") or not addon.ValidNumber(value, 100) then
        addon.Notify(L("Benutzung: /prp chance <ganze Zahl 0-100>", "Usage: /prp chance <integer 0-100>", "Utilisation : /prp chance <entier 0-100>"))
        return
    end
    addon.db.textChance = value
    addon.Notify(string.format(L("Textchance: %d%%", "Text chance: %d%%", "Chance de texte : %d%%"), value))
end

local function HandleCooldown(argument)
    local value = tonumber(argument)
    if not argument:match("^%d+$") or not addon.ValidNumber(value, 3600) then
        addon.Notify(L("Benutzung: /prp cooldown <ganze Zahl 0-3600>", "Usage: /prp cooldown <integer 0-3600>", "Utilisation : /prp cooldown <entier 0-3600>"))
        return
    end
    addon.db.cooldown = value
    addon.Notify(string.format(L("Cooldown: %d Sekunden", "Cooldown: %d seconds", "Recharge : %d secondes"), value))
end

local function HandleLanguage(argument)
    if argument == "" then
        addon.Notify(L("Ausgabesprache: ", "Output language: ", "Langue de sortie : ") .. addon.GetOutputLanguage() .. " (deDE, enUS, frFR)")
        return
    end
    local aliases = { de = "deDE", dede = "deDE", deDE = "deDE", en = "enUS", enus = "enUS", enUS = "enUS", fr = "frFR", frfr = "frFR", frFR = "frFR" }
    local language = aliases[argument] or aliases[string.lower(argument or "")]
    if not language or not addon.outputLanguages[language] then
        addon.Notify(L("Sprachen: deDE, enUS, frFR", "Languages: deDE, enUS, frFR", "Langues : deDE, enUS, frFR"))
        return
    end
    local ok, reason = addon.SetOutputLanguage(language)
    if not ok then
        if reason == "not_loaded" then
            addon.Notify(L("Sprachdateien für ", "Language files for ", "Fichiers de langue pour ") .. language .. L(" wurden nicht geladen. Bitte AddOn-Dateien/TOC prüfen.", " were not loaded. Check addon files/TOC.", " non chargés. Vérifiez les fichiers/TOC."))
        else
            addon.Notify(L("Sprache konnte nicht aktiviert werden.", "Language could not be activated.", "Impossible d’activer la langue."))
        end
        return
    end
    addon.Notify(L("Ausgabesprache: ", "Output language: ", "Langue de sortie : ") .. language .. " (" .. addon.outputLanguageNames[language] .. ")")
end

local handlers = {
    language = HandleLanguage,
    lang = HandleLanguage,
    channel = HandleChannel,
    chance = HandleChance,
    cooldown = HandleCooldown,
}




local function HandleAmbient(argument)
    local cmd, rest = (argument or ""):match("^(%S+)%s*(.-)%s*$")
    cmd = cmd and cmd:lower() or "status"
    if cmd == "on" or cmd == "off" then
        addon.db.ambientEnabled = cmd == "on"
        addon.ResetAmbientTimer()
    elseif cmd == "chance" then
        local n = tonumber(rest)
        if not n or n%1~=0 or n<0 or n>100 then addon.Notify("ambient chance 0-100");return end
        addon.db.ambientChance=n
    elseif cmd == "interval" then
        local a,b=rest:match("^(%d+)%s+(%d+)$")
        a,b=tonumber(a),tonumber(b)
        if not a or not b or a<30 or b<a or a>3600 or b>7200 then addon.Notify("ambient interval MIN MAX (30..3600 / 30..7200)");return end
        addon.db.ambientMinInterval=a;addon.db.ambientMaxInterval=b;addon.ResetAmbientTimer()
    elseif cmd == "combat" then
        if rest ~= "on" and rest ~= "off" then addon.Notify("ambient combat on|off");return end
        addon.db.ambientInCombat = rest == "on"
    elseif cmd == "test" then
        local category=rest:upper()
        if category=="" then category=nil end
        if category and not addon.GetLocalePoolExact(addon.GetOutputLanguage(),"ambient",category) then addon.Notify(L("Unbekannte Kategorie: ", "Unknown category: ", "Catégorie inconnue : ")..category);return end
        if not addon.TryAmbient(category,true) then addon.Notify(L("Ambient derzeit nicht verfügbar (Klasse/Kampf/Cooldown/Aktivierung).", "Ambient currently unavailable (class/combat/cooldown/activation).", "Ambiance indisponible (classe/combat/recharge/activation).")); end
        return
    elseif cmd ~= "status" then
        addon.Notify(L("ambient on|off, chance N, interval MIN MAX, combat on|off, test [KATEGORIE], status", "ambient on|off, chance N, interval MIN MAX, combat on|off, test [CATEGORY], status", "ambient on|off, chance N, interval MIN MAX, combat on|off, test [CATÉGORIE], status"));return
    end
    local on, off = L("an", "on", "actif"), L("aus", "off", "inactif")
    addon.Notify(string.format(
        L("Ambient: %s | Chance: %d%% | Intervall: %d-%ds | Kampf: %s",
          "Ambient: %s | Chance: %d%% | Interval: %d-%ds | Combat: %s",
          "Ambiance : %s | Chance : %d%% | Intervalle : %d-%ds | Combat : %s"),
        addon.db.ambientEnabled and on or off, addon.db.ambientChance,
        addon.db.ambientMinInterval, addon.db.ambientMaxInterval,
        addon.db.ambientInCombat and on or off
    ))
end

local function HandleMusic(argument)
    local action, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    action = (action or ""):lower()
    if action == "on" or action == "off" then
        addon.db.musicEnabled = action == "on"
    elseif action == "chance" then
        local n = tonumber(value)
        if not addon.ValidNumber(n, 100) then
            addon.Notify("music chance 0-100")
            return
        end
        addon.db.musicChance = n
    elseif action ~= "" and action ~= "status" then
        addon.Notify("music on|off|status|chance 0-100")
        return
    end
    addon.Notify(string.format(L("MusicRP: %s | Chance %d%%", "MusicRP: %s | Chance %d%%", "MusicRP : %s | Chance %d%%"), addon.db.musicEnabled and L("an", "on", "actif") or L("aus", "off", "inactif"), addon.db.musicChance))
end

function addon.HandleCommand(message)
    if not addon.ready then
        addon.Notify(L("Noch nicht geladen. Bitte wartet auf PLAYER_LOGIN.", "Not loaded yet. Wait for PLAYER_LOGIN.", "Pas encore chargé. Attendez PLAYER_LOGIN."))
        return
    end
    local command, argument = (message or ""):match("^%s*(%S+)%s*(.-)%s*$")
    command = command and command:lower() or "help"
    argument = argument or ""
    if command == "?" then command = "help" end
    if addon.HandlePersonalChanceCommand and addon.HandlePersonalChanceCommand(command, argument, "/prp") then return end
    if addon.HandleCommandQuery(command, argument, "/prp") then return end
    if command == "help" and argument == "" then
        ShowHelp()
        return
    end

    if command == "list" then
        ShowDynamicList(argument:lower(), "prp")
        return
    end
    if command == "status" and argument == "" then
        addon.CommandStatus()
        return
    end
    if command == "debug" and argument == "" then addon.CommandDebug("PALADIN"); return end
    if command == "ambient" then HandleAmbient(argument); return end
    if command == "music" then HandleMusic(argument); return end
    local handler = handlers[command]
    if handler then
        handler(argument)
        return
    end
    if argument ~= "" then
        addon.Notify(L("Benutzung: /prp <textschlüssel>. /prp help zeigt die Befehle.", "Usage: /prp <key>. /prp help lists commands.", "Utilisation : /prp <clé>. /prp help affiche les commandes."))
        return
    end
    PaladinRP.TryText(command)
end

SLASH_PALADINRP1 = "/prp"
SlashCmdList["PALADINRP"] = addon.HandleCommand
