-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...

-- A missing/invalid setting keeps the historical personal-first behavior.
function addon.GetPersonalTextChance()
    local chance = type(addon.db) == "table" and addon.db.personalTextChance
    if type(chance) ~= "number" or chance ~= chance or chance < 0 or chance > 100
        or chance ~= math.floor(chance) then return 100 end
    return chance
end

-- Selection only: never send chat, bypass a gate or change a pool.
-- In mixed mode, an unavailable preferred source falls back to the other.
function addon.SelectPersonalOrStandard(personal, standard)
    local chance = addon.GetPersonalTextChance()
    if chance == 0 then return standard() end
    if chance == 100 or math.random(100) <= chance then
        local line = personal()
        if line then return line end
        return standard()
    end
    local line = standard()
    if line then return line end
    return personal()
end

-- Multiword command leaves existing custom PERSONAL keys callable.
function addon.HandlePersonalChanceCommand(command, argument, slash)
    if command ~= "personal" then return false end
    local op, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    if op:lower() ~= "chance" then return false end
    if type(addon.db) ~= "table" then return true end
    local L = addon.Console.L
    if value ~= "" then
        local chance = tonumber(value)
        if not chance or chance ~= chance or chance < 0 or chance > 100
            or chance ~= math.floor(chance) then
            addon.Notify(L("Benutzung: ", "Usage: ", "Utilisation : ") .. slash .. " personal chance 0-100", "error")
            return true
        end
        addon.db.personalTextChance = chance
    end
    addon.Notify(string.format(L("Persönliche Textpriorität: %d%%", "Personal text priority: %d%%",
        "Priorité des textes personnels : %d%%"), addon.GetPersonalTextChance()))
    return true
end



-- Optional locale-specific, per-character overrides. Do not initialize,
-- migrate or delete stored maps: missing/malformed values simply fall back.
function addon.GetLocalizedPersonalTexts()
    local db = addon.db
    if type(db) ~= "table" or type(db.personalTextsByLocale) ~= "table" then return nil end
    local lang = addon.GetOutputLanguage and addon.GetOutputLanguage() or db.outputLanguage
    if lang ~= "deDE" and lang ~= "enUS" and lang ~= "frFR" then lang = "deDE" end
    local pools = db.personalTextsByLocale[lang]
    if type(pools) == "table" then return pools end
end

function addon.GetPersonalTextKeys()
    local result = {}
    local function collect(pools)
        if type(pools) ~= "table" then return end
        for key, pool in pairs(pools) do
            if type(key) == "string" and key:match("^[A-Z][A-Z0-9_]*$") and type(pool) == "table" then
                result[key] = true
            end
        end
    end
    collect(addon.db and addon.db.personalTexts)
    collect(addon.GetLocalizedPersonalTexts())
    return result
end

local function readableName(value)
    if type(issecretvalue) == "function" and issecretvalue(value) then return nil end
    if type(value) == "string" and value ~= "" and not value:find("[%c|]") then return value end
end

-- Validate each localized line before random selection. Legacy class pools
-- keep their established rendering and routing unchanged.
local function choosePersonalLine(pool, target, pet)
    if type(pool) ~= "table" then return nil end
    target, pet = readableName(target), readableName(pet)
    local valid = {}
    local function choose(lines, name)
        if type(lines) ~= "table" then return nil end
        valid = {}
        for _, line in ipairs(lines) do
            if type(line) == "string" and not line:find("[%c|]") then
                local missing = false
                local value = line:gsub("%%([%%a-zA-Z])", function(token)
                    if token == "%" then return "%" end
                    if token == "s" and name then return name end
                    if token == "p" and pet then return pet end
                    missing = true
                    return ""
                end)
                local first, last = value:sub(1,1) == "*", value:sub(-1) == "*"
                local payload = first and last and value:sub(2,-2) or value
                payload = payload:match("^%s*(.-)%s*$")
                if not missing and first == last and payload ~= "" and (first and #payload or #value) <= 255
                    and not value:find("[%c|]") and payload:sub(1,1) ~= "/" then
                    valid[#valid+1] = value
                end
            end
        end
        if #valid > 0 then return valid[math.random(#valid)] end
    end
    return choose(pool, target) or (target and choose(pool.ziel, target))
        or choose(pool.gruppe, target) or choose(pool.ziel, nil)
end

function addon.GetLocalizedPersonalText(key, target, pet)
    local pools = addon.GetLocalizedPersonalTexts()
    return pools and choosePersonalLine(pools[key], target, pet) or nil
end

-- Protected WoW clients may return secret strings for unit names.
-- Select target-free text without comparing or interpolating secret values.
local function SafeUnitName(unit)
    local name = UnitName(unit)
    if type(issecretvalue) == "function" and issecretvalue(name) then
        return nil
    end
    return name
end

local GREATER_PREFIX = "GREATER_"
local LEGACY_KEY_ALIASES = { HAMMER = "HAMMER_OF_WRATH", JUDGMENT = "JUDGEMENT" }

local FRIENDLY_OR_SELF = {
    MIGHT=true, WISDOM=true, PROTECTION=true, SALVATION=true, FREEDOM=true, KINGS=true,
    GREATER_MIGHT=true, GREATER_WISDOM=true, GREATER_KINGS=true, GREATER_SALVATION=true,
    LAYONHANDS=true, PURIFY=true, CLEANSE=true,
}
-- HAMMER_OF_JUSTICE is hostile-targeted and intentionally not FRIENDLY_OR_SELF.
local SELF_ONLY = {
    DEVOTION=true, RETRIBUTION=true, CONCENTRATION=true, SHADOW=true, FIRE=true, FROST=true,
    RIGHTEOUSNESS=true, COMMAND=true, RIGHTEOUS_FURY=true, DIVINE_SHIELD=true,
}

local function ChooseArray(pool, targetName)
    if type(pool) ~= "table" or #pool == 0 then return nil end
    local usable = {}
    for _, text in ipairs(pool) do
        if type(text) == "string" and text ~= "" then
            local needsTarget = text:find("%s",1,true) ~= nil
            if not needsTarget or targetName then usable[#usable+1] = text end
        end
    end
    if #usable == 0 then return nil end
    local text = usable[math.random(#usable)]
    if targetName then text = text:gsub("%%s", function() return targetName end) end
    return text
end

local function ChooseText(pool, targetName)
    if type(pool) ~= "table" then return nil end
    if #pool > 0 then return ChooseArray(pool, targetName) end
    if targetName then
        local text = ChooseArray(pool.ziel, targetName)
        if text then return text end
    end
    local text = ChooseArray(pool.gruppe, targetName)
    if text then return text end
    -- Never substitute the caster name when a self spell has no other target.
    return ChooseArray(pool.ziel, targetName)
end

local function GetFriendlyTargetOrSelf()
    if UnitExists("target") and UnitCanAssist("player", "target") then
        if UnitIsUnit and UnitIsUnit("target", "player") then return nil end
        return SafeUnitName("target")
    end
    return nil
end

local function ResolveTargetName(key)
    -- Forever client metadata controls target names for all spellbook keys.
    -- Older custom text keys continue to use their established behaviour.
    local metadata = addon.foreverSpellbook and addon.foreverSpellbook[key]
    if metadata then
        local mode = metadata.mode
        if mode == "S" then return nil end
        if mode == "F" then return GetFriendlyTargetOrSelf() end
        if not UnitExists("target") then return nil end
        if UnitIsUnit and UnitIsUnit("target", "player") then return nil end
        if mode == "E" then
            if type(UnitCanAttack) == "function"
                and UnitCanAttack("player", "target") then
                return SafeUnitName("target")
            end
            return nil
        end
        if mode == "D" then
            if (type(UnitCanAttack) == "function"
                    and UnitCanAttack("player", "target"))
                or (type(UnitCanAssist) == "function"
                    and UnitCanAssist("player", "target")) then
                return SafeUnitName("target")
            end
            return nil
        end
    end
    if SELF_ONLY[key] then return nil end
    if FRIENDLY_OR_SELF[key] then return GetFriendlyTargetOrSelf() end
    if UnitExists("target") then
        if UnitIsUnit and UnitIsUnit("target", "player") then return nil end
        return SafeUnitName("target")
    end
end

local function FindLocalePool(language, key, skipRacial)
    local race = addon.GetPlayerRaceToken and addon.GetPlayerRaceToken() or select(2, UnitRace("player"))
    if race == "Scourge" then race = "Undead" end

    if string.sub(key, 1, #GREATER_PREFIX) == GREATER_PREFIX then
        local baseKey = string.sub(key, #GREATER_PREFIX + 1)
        local greater = addon.GetLocalePoolExact(language, "GreaterBlessings", baseKey)
        if greater then return greater end
    end
    if not skipRacial and math.random(100) <= (addon.db and addon.db.racialTextChance or 40) then
        local racial = addon.GetLocalePoolExact(language, "Racial", race, key)
        if racial then return racial end
    end
    for _, tableName in ipairs({"Blessings","GreaterBlessings","Auras","Seals","Abilities"}) do
        local pool = addon.GetLocalePoolExact(language, tableName, key)
        if pool then return pool end
    end
end

function addon.GetTextPool(key)
    key = LEGACY_KEY_ALIASES[key] or key
    local lang = addon.GetOutputLanguage()
    return FindLocalePool(lang, key) or FindLocalePool("deDE", key)
end

function addon.BuildText(key)
    -- Keep older /prp hammer macros and personal text overrides working.
    local originalKey = key
    key = LEGACY_KEY_ALIASES[key] or key
    local targetName = ResolveTargetName(key)
    local function personalText()
        local localized = addon.GetLocalizedPersonalText(key, targetName)
            or addon.GetLocalizedPersonalText(originalKey, targetName)
            or (key == "HAMMER_OF_WRATH" and addon.GetLocalizedPersonalText("HAMMER", targetName))
        if localized then return localized end
        local personal = addon.db.personalTexts and
            (addon.db.personalTexts[key] or addon.db.personalTexts[originalKey]
                or (key == "HAMMER_OF_WRATH" and addon.db.personalTexts.HAMMER))
        if personal then
            local text = ChooseText(personal, targetName)
            if text then return text end
        end
    end
    local function standardText()
        if addon.ChooseMusicText then
            local music = addon.ChooseMusicText(key)
            if music then return music end
        end
        local pool = addon.GetTextPool(key)
        local text = ChooseText(pool, targetName)
        if text or targetName then return text end

        local language = addon.GetOutputLanguage()
        pool = FindLocalePool(language, key, true) or FindLocalePool("deDE", key, true)
        return ChooseText(pool, targetName)
    end
    return addon.SelectPersonalOrStandard(personalText, standardText)
end

addon.ChooseStructuredText = ChooseText
addon.BuildRPText = addon.BuildText
