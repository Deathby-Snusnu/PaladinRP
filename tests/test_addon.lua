-- Regressionstests für Struktur und vereinbarte Verhaltensregeln.
-- Aufruf aus PaladinRP: lua tests/test_addon.lua
-- Unterstützt Lua 5.1 und 5.4; benötigt weder WoW noch weitere AddOns.
local scriptPath = (arg and arg[0] or "tests/test_addon.lua"):gsub("\\", "/")
local root = scriptPath:match("^(.*)tests/test_addon%.lua$") or "./"

local function equal(actual, expected, label)
    assert(actual == expected, (label or "Wert") .. ": erwartet " ..
        tostring(expected) .. ", erhalten " .. tostring(actual))
end

local function loadInEnvironment(path, environment)
    local chunk, err
    if setfenv then
        chunk, err = loadfile(path)
        assert(chunk, err)
        setfenv(chunk, environment)
    else
        chunk, err = loadfile(path, "t", environment)
        assert(chunk, err)
    end
    return chunk
end

local function newAddon(savedDatabase)
    local state = {
        now = 100,
        race = "Human",
        class = "PALADIN",
        target = "Anduin",
        hostile = false,
        instance = false,
        raid = false,
        party = false,
        roll = 1,
        rollIndex = 0,
        messages = {},
        sent = {},
        frames = {},
        loaded = {},
        languages = { { "Gemeinsprache", 7 }, { "Zwergisch", 6 } },
    }
    -- Kein Fallback auf Host-Globals: auch ein bereits im Testprozess
    -- geladenes AddOn darf weder API noch DB in diesen Loader hineintragen.
    local environment = {
        assert = assert,
        error = error,
        ipairs = ipairs,
        next = next,
        pairs = pairs,
        pcall = pcall,
        select = select,
        string = string,
        table = table,
        tonumber = tonumber,
        tostring = tostring,
        type = type,
    }
    environment._G = environment
    environment.PaladinRP_CharacterDB = savedDatabase
    environment.SlashCmdList = {}
    environment.LE_PARTY_CATEGORY_INSTANCE = 2
    -- Eine fremde Einstellung darf weder gelesen noch überschrieben werden.
    local foreignSettings = { textChance = 99, cooldown = 99, chatChannel = "RAID" }
    environment.RPChatMod_Settings = foreignSettings
    environment.math = {}
    for key, value in pairs(math) do
        environment.math[key] = value
    end
    environment.math.random = function(limit)
        if limit == 100 then
            if type(state.roll) == "table" then
                state.rollIndex = state.rollIndex + 1
                return state.roll[state.rollIndex]
            end
            return state.roll
        end
        return 1
    end
    environment.print = function(message)
        state.messages[#state.messages + 1] = message
    end
    environment.GetTime = function() return state.now end
    environment.UnitRace = function() return state.race, state.race end
    environment.UnitClass = function() return state.class, state.class end
    environment.UnitExists = function() return state.target ~= nil end
    environment.UnitName = function() return state.target end
    environment.UnitCanAssist = function() return state.target ~= nil and not state.hostile end
    environment.UnitCanAttack = function() return state.target ~= nil and state.hostile end
    environment.GetNumLanguages = function() return #state.languages end
    environment.GetLanguageByIndex = function(index)
        return state.languages[index][1], state.languages[index][2]
    end
    environment.IsInGroup = function(category)
        if category == environment.LE_PARTY_CATEGORY_INSTANCE then
            return state.instance
        end
        return state.party
    end
    environment.IsInRaid = function() return state.raid end
    environment.C_ChatInfo = {
        SendChatMessage = function(text, channel, language)
            state.sent[#state.sent + 1] = {
                text = text, channel = channel, language = language,
            }
        end,
    }
    environment.CreateFrame = function()
        local frame = { events = {}, scripts = {} }
        function frame:RegisterEvent(event) self.events[event] = true end
        function frame:SetScript(event, callback) self.scripts[event] = callback end
        state.frames[#state.frames + 1] = frame
        return frame
    end

    local namespace = {}
    local toc = assert(io.open(root .. "PaladinRP.toc", "r"))
    for line in toc:lines() do
        line = line:match("^%s*(.-)%s*$")
        if line ~= "" and line:sub(1, 1) ~= "#" then
            local path = line:gsub("\\", "/")
            state.loaded[#state.loaded + 1] = path
            loadInEnvironment(root .. path, environment)("PaladinRP", namespace)
        end
    end
    toc:close()
    equal(environment.RPChatMod_Settings, foreignSettings, "Fremde Einstellungen")

    function state.login()
        for _, frame in ipairs(state.frames) do
            if frame.events.PLAYER_LOGIN then
                frame.scripts.OnEvent(frame, "PLAYER_LOGIN")
            end
        end
    end
    function state.command(message)
        environment.SlashCmdList.PALADINRP(message)
    end
    return environment, namespace, state
end

local tests = {}
local function test(name, callback)
    tests[#tests + 1] = { name = name, callback = callback }
end

test("TOC und privater Namespace", function()
    local env, app, state = newAddon()
    equal(state.loaded[1], "config/Settings.lua")
    equal(state.loaded[#state.loaded], "PaladinRP.lua")
    for _, path in ipairs(state.loaded) do
        assert(path ~= "ui/Settings.lua", "UI-Platzhalter wird geladen")
        assert(not path:match("^tests/"), "Tests werden im Client geladen")
    end
    equal(app.defaults.textChance, 30)
    equal(app.defaults.cooldown, 20)
    equal(app.defaults.chatChannel, "SAY")
    for _, key in ipairs({
        "Blessings", "GreaterBlessings", "Auras", "Seals", "Abilities", "Racial",
    }) do
        equal(type(app[key]), "table", key)
        equal(rawget(env, "PaladinRP_" .. key), nil, "Kein Datenglobal")
    end
    equal(type(env._G.PaladinRP.TryText), "function", "Öffentliche API")
    equal(env.SLASH_PALADINRP1, "/prp")
end)

test("Login initialisiert Defaults und meldet sich", function()
    local env, _, state = newAddon()
    equal(rawget(env, "PaladinRP_CharacterDB"), nil)
    state.login()
    equal(env.PaladinRP_CharacterDB.textChance, 30)
    equal(env.PaladinRP_CharacterDB.racialTextChance, 40)
    equal(env.PaladinRP_CharacterDB.cooldown, 20)
    equal(env.PaladinRP_CharacterDB.chatChannel, "SAY")
    equal(type(env.PaladinRP_CharacterDB.personalTexts), "table")
    equal(state.messages[1],
        "|cffF58CBAPaladinRP|r ? | |cffA6E3A1Geladen|r | /prp help")
end)

test("Gespeicherte Daten und persönliche Texte bleiben erhalten", function()
    local texts = { HAMMER = { "Eigener Text" } }
    local db = {
        textChance = 0, racialTextChance = 0, cooldown = 3600, chatChannel = "PARTY",
        personalTexts = texts, additionalKey = "behalten" }
    local env, _, state = newAddon(db)
    state.login()
    equal(env.PaladinRP_CharacterDB, db)
    equal(db.textChance, 0)
    equal(db.racialTextChance, 0)
    equal(db.cooldown, 3600)
    equal(db.chatChannel, "PARTY")
    equal(db.personalTexts, texts)
    equal(db.additionalKey, "behalten")
    state.login()
    equal(db.personalTexts, texts, "Erneuter Login")
    equal(db.racialTextChance, 0, "Rassentextchance beim erneuten Login")
    local high, _, highState = newAddon({ racialTextChance = 100 })
    highState.login()
    equal(high.PaladinRP_CharacterDB.racialTextChance, 100)
    highState.login()
    equal(high.PaladinRP_CharacterDB.racialTextChance, 100, "100 beim erneuten Login")
end)

test("Nur fehlende Felder erhalten Defaults", function()
    local env, _, state = newAddon({ cooldown = 5 })
    state.login()
    equal(env.PaladinRP_CharacterDB.cooldown, 5)
    equal(env.PaladinRP_CharacterDB.textChance, 30)
    equal(env.PaladinRP_CharacterDB.chatChannel, "SAY")
end)

test("GetTextPool bleibt getrennt von persönlichen Overrides", function()
    local env, app, state = newAddon()
    state.login()
    local personal = { "Persönlich" }
    env.PaladinRP_CharacterDB.personalTexts.GREATER_MIGHT = personal
    app.Racial.Human.GREATER_MIGHT = { "Rasse" }
    equal(app.GetTextPool("GREATER_MIGHT"), app.GreaterBlessings.MIGHT)
    equal(app.BuildText("GREATER_MIGHT"), "Persönlich")
    env.PaladinRP_CharacterDB.personalTexts.GREATER_MIGHT = nil
    equal(app.GetTextPool("GREATER_MIGHT"), app.GreaterBlessings.MIGHT)
    equal(app.GetTextPool("MIGHT"), app.Racial.Human.MIGHT)
end)

test("Poolpriorität: allgemeine Daten und Namenskollisionen", function()
    local _, app, state = newAddon()
    state.login()
    state.race = "Draenei"
    equal(app.GetTextPool("WISDOM"), app.Blessings.WISDOM)
    equal(app.GetTextPool("KINGS"), app.Blessings.KINGS)
    equal(app.GetTextPool("GREATER_KINGS"), app.GreaterBlessings.KINGS)
    equal(app.GetTextPool("DEVOTION"), app.Auras.DEVOTION)
    equal(app.GetTextPool("COMMAND"), app.Seals.COMMAND)
    equal(app.GetTextPool("HAMMER_OF_WRATH"), app.Abilities.HAMMER_OF_WRATH)
    equal(app.GetTextPool("UNKNOWN"), nil)
    app.Blessings.COLLISION = { "Segen" }
    app.GreaterBlessings.COLLISION = { "Großer Segen" }
    app.Auras.COLLISION = { "Aura" }
    app.Seals.COLLISION = { "Siegel" }
    app.Abilities.COLLISION = { "Fähigkeit" }
    for _, key in ipairs({ "Blessings", "GreaterBlessings", "Auras", "Seals",
        "Abilities" }) do
        equal(app.GetTextPool("COLLISION"), app[key].COLLISION, key)
        app[key].COLLISION = nil
    end
end)

test("Bestehende Daten und Ziel-/Gruppentexte", function()
    local _, app, state = newAddon()
    state.login()
    equal(app.BuildRPText("MIGHT"), "Das Licht gebe Euch Macht und Stärke, Anduin.")
    state.race = "Draenei"
    equal(app.BuildRPText("GREATER_MIGHT"),
        "Das Licht gebe Euren Reihen Macht und Stärke.")
    state.target = nil
    equal(app.BuildRPText("MIGHT"), "Das Licht gebe Euch Macht und Stärke.")
    equal(app.BuildRPText("GREATER_MIGHT"), "Das Licht gebe uns Macht und Stärke.")
    equal(app.BuildRPText("HAMMER_OF_WRATH"), "Das Licht richtet.")
    equal(app.BuildRPText("UNKNOWN"), nil)
end)

test("Rassentexte ohne Ziel fallen auf allgemeine Gruppentexte zurück", function()
    local _, app, state = newAddon()
    state.login()
    state.target = nil
    for _, race in ipairs({ "Human", "Dwarf", "Undead" }) do
        state.race = race
        for _, key in ipairs({ "MIGHT", "WISDOM" }) do
            local text = app.BuildRPText(key)
            local hasTargetlessRacialText, found = false, false
            local racialPool = app.Racial[race] and app.Racial[race][key] or {}
            for _, racialText in ipairs(racialPool) do
                if not racialText:find("%%s") then
                    hasTargetlessRacialText = true
                    if text == racialText then
                        found = true
                        break
                    end
                end
            end
            if hasTargetlessRacialText then
                assert(found, race .. " " .. key .. " uses a targetless racial text")
            else
                equal(text, app.Blessings[key].gruppe[1], race .. " " .. key)
            end
        end
    end
end)

test("Rassentext-Chance, Prioritäten und Sprach-Fallback", function()
    local env, app, state = newAddon()
    state.login()
    local db = env.PaladinRP_CharacterDB
    local racial = app.localeData.deDE.Racial.Human.MIGHT
    local ordinary = app.localeData.deDE.Blessings.MIGHT

    state.target = "Anduin"
    db.racialTextChance = 0
    state.roll = 1
    equal(app.BuildText("MIGHT"), ordinary.ziel[1]:gsub("%%s", "Anduin"),
        "Allgemeiner Text bei 0 Prozent")

    db.racialTextChance = 40
    state.roll = 40
    equal(app.BuildText("MIGHT"), racial[1]:gsub("%%s", "Anduin"),
        "Schwellwert wird eingeschlossen")
    state.roll = 41
    equal(app.BuildText("MIGHT"), ordinary.ziel[1]:gsub("%%s", "Anduin"),
        "Rassentext wird oberhalb abgelehnt")

    db.racialTextChance = 100
    state.roll = 100
    equal(app.BuildText("MIGHT"), racial[1]:gsub("%%s", "Anduin"),
        "100 Prozent schließt Wurf 100 ein")

    db.personalTexts.MIGHT = { "Persönlicher Text" }
    equal(app.BuildText("MIGHT"), "Persönlicher Text",
        "Persönlicher Text hat Vorrang")
    db.personalTexts.MIGHT = nil

    state.target = nil
    app.localeData.deDE.Racial.Human.GREATER_MIGHT = { "Rassentext für großen Segen" }
    state.roll = 1
    equal(app.BuildText("GREATER_MIGHT"),
        app.localeData.deDE.GreaterBlessings.MIGHT.gruppe[1],
        "Großer Segen hat Vorrang vor Rassentext")

    db.racialTextChance = 0
    state.roll = 1
    local targetFree = app.BuildText("MIGHT")
    equal(targetFree, ordinary.gruppe[1], "Zieltextfreier allgemeiner Fallback")
    assert(not targetFree:find("%%s"), "Zieltextfreier Text enthält keinen Platzhalter")

    state.command("language enUS")
    db.racialTextChance = 50
    app.localeData.deDE.Racial.Human.SEQUENCE_TEST = { "Deutscher Rassentext" }
    app.localeData.deDE.Blessings.SEQUENCE_TEST = { "Deutscher allgemeiner Text" }
    state.roll = { 51, 50 }
    state.rollIndex = 0
    equal(app.BuildText("SEQUENCE_TEST"), "Deutscher Rassentext",
        "Deutscher Rassentext nach fehlendem englischen Text")
    equal(state.rollIndex, 2, "Sprach-Fallback prüft beide Rassentext-Würfe")
end)

test("Persönliche Textstrukturen und leere Pools", function()
    local env, app, state = newAddon()
    state.login()
    local texts = env.PaladinRP_CharacterDB.personalTexts
    texts.TEST = { "Hallo %s" }
    equal(app.BuildRPText("TEST"), "Hallo Anduin")
    texts.TEST = { ziel = { "Ziel %s" }, gruppe = { "Gruppe" } }
    equal(app.BuildRPText("TEST"), "Ziel Anduin")
    state.target = nil
    equal(app.BuildRPText("TEST"), "Gruppe")
    texts.TEST = {}
    equal(app.BuildRPText("TEST"), nil)
end)

test("AUTO priorisiert Instanz, Raid, Gruppe, SAY", function()
    local env, app, state = newAddon()
    state.login()
    env.PaladinRP_CharacterDB.chatChannel = "AUTO"
    state.instance, state.raid, state.party = true, true, true
    equal(app.GetChatChannel(), "INSTANCE_CHAT")
    state.instance = false
    equal(app.GetChatChannel(), "RAID")
    state.raid = false
    equal(app.GetChatChannel(), "PARTY")
    state.party = false
    equal(app.GetChatChannel(), "SAY")
    env.PaladinRP_CharacterDB.chatChannel = "SAY"
    state.raid, state.party = true, true
    equal(app.GetChatChannel(), "SAY", "Expliziter Standardkanal")
end)

test("Bestehende Volkssprache und Chat-API", function()
    local env, app, state = newAddon()
    state.login()
    equal(app.SendRPText(nil), false)
    equal(#state.sent, 0)
    equal(app.SendRPText("Test"), true)
    equal(state.sent[1].text, "Test")
    equal(state.sent[1].channel, "SAY")
    equal(state.sent[1].language, 7)
    state.race = "Dwarf"
    app.SendRPText("Zwerg")
    equal(state.sent[2].language, 6)
    env.PaladinRP_CharacterDB.chatChannel = "PARTY"
    state.party = true
    app.SendRPText("Gruppe")
    equal(state.sent[3].language, nil)
end)

test("RPChatMod-Sprachresolver und Fallback", function()
    local env, app, state = newAddon()
    state.login()
    local calls = {}
    local resolvedLanguage = 42
    env.RPChatMod = {
        GetChatLanguageID = function(channel)
            calls[#calls + 1] = channel
            return resolvedLanguage
        end,
    }

    equal(app.SendRPText("Resolver"), true)
    equal(calls[1], "SAY")
    equal(state.sent[#state.sent].language, 42)

    resolvedLanguage = nil
    equal(app.SendRPText("Keine Sprache"), true)
    equal(calls[2], "SAY")
    equal(state.sent[#state.sent].language, nil)

    env.RPChatMod = nil
    equal(app.SendRPText("Ohne AddOn"), true)
    equal(state.sent[#state.sent].language, 7)
    env.RPChatMod = {}
    equal(app.SendRPText("Ohne Resolver"), true)
    equal(state.sent[#state.sent].language, 7)
    env.RPChatMod.GetChatLanguageID = true
    equal(app.SendRPText("Ungültiger Resolver"), true)
    equal(state.sent[#state.sent].language, 7)

    state.party, state.raid, state.instance = true, true, true
    for _, channel in ipairs({ "PARTY", "RAID", "INSTANCE_CHAT" }) do
        env.PaladinRP_CharacterDB.chatChannel = channel
        equal(app.SendRPText("Gruppe"), true)
        equal(state.sent[#state.sent].channel, channel)
        equal(state.sent[#state.sent].language, nil)
    end
    equal(app.SendRPText("*Handlung*"), true)
    equal(state.sent[#state.sent].channel, "EMOTE")
    equal(state.sent[#state.sent].language, nil)
    equal(#calls, 2)
end)

test("Markierte Handlungen werden als /me gesendet", function()
    local env, app, state = newAddon()
    state.login()
    env.PaladinRP_CharacterDB.chatChannel = "PARTY"
    env.PaladinRP_CharacterDB.textChance = 100
    env.PaladinRP_CharacterDB.cooldown = 0
    env.PaladinRP_CharacterDB.personalTexts.TEST_EMOTE = {
        "*   hebt die Hand.   *",
    }

    equal(env.PaladinRP.TryText("TEST_EMOTE"), true)
    equal(state.sent[1].text, "hebt die Hand.")
    equal(state.sent[1].channel, "EMOTE")
    equal(state.sent[1].language, nil)

    local sentCount = #state.sent
    equal(app.SendRPText("*unvollstaendig"), false)
    equal(app.SendRPText("**"), false)
    equal(#state.sent, sentCount)
end)

test("Dreisprachiges Zusatzlexikon und eigenständige Wachpools", function()
    local _, app, state = newAddon()
    state.login()

    local shieldPool = app.localeData.deDE.Abilities.DIVINE_SHIELD.gruppe
    local shieldEmote = shieldPool[#shieldPool]
    equal(shieldEmote:sub(1, 1), "*")
    equal(shieldEmote:sub(-1), "*")
    equal(app.SendRPText(shieldEmote), true)
    equal(state.sent[1].text, shieldEmote:sub(2, -2))
    equal(state.sent[1].channel, "EMOTE")

    local generic = app.localeData.deDE.ambient.VIGIL
    local human = app.localeData.deDE.ambientRacial.Human.VIGIL
    assert(#human >= 2, "Eigenständiger menschlicher Wachpool")
    local genericSet = {}
    for _, phrase in ipairs(generic) do genericSet[phrase] = true end
    for _, phrase in ipairs(human) do
        assert(not genericSet[phrase], "Keine pauschale Kopie des allgemeinen Wachpools")
    end
    state.race = "Human"
    equal(app.BuildAmbient("VIGIL"), human[1])
    state.race = "UnknownRace"
    equal(app.BuildAmbient("VIGIL"), generic[1], "Allgemeiner Fallback bleibt erhalten")

    local oath = app.localeData.deDE.ambient.OATH
    equal(oath[#oath - 3], "Mein Schild soll zuerst denen Schutz bieten, die hinter ihm Zuflucht suchen.")
end)

test("Chance und Cooldown nach erfolgreichem Versand", function()
    local env, app, state = newAddon()
    state.login()
    local db = env.PaladinRP_CharacterDB
    db.textChance = 0
    env.PaladinRP.TryText("hammer_of_wrath")
    equal(#state.sent, 0)
    db.textChance = 30
    state.roll = 31
    env.PaladinRP.TryText("hammer")
    equal(#state.sent, 0)
    state.roll = 30
    equal(env.PaladinRP.TryText("hammer"), true, "Erfolgreicher API-Aufruf")
    equal(#state.sent, 1)
    equal(app.GetRemainingCooldown(), 20)
    env.PaladinRP.TryText("hammer")
    equal(#state.sent, 1)
    state.now = 119
    equal(app.GetRemainingCooldown(), 1)
    state.now = 120
    env.PaladinRP.TryText("hammer")
    equal(#state.sent, 2)
end)

test("Fehlender Text startet keinen Cooldown", function()
    local env, app, state = newAddon()
    state.login()
    env.PaladinRP_CharacterDB.textChance = 100
    env.PaladinRP.TryText("unbekannt")
    equal(#state.sent, 0)
    equal(app.IsCooldownReady(), true)
    equal(state.messages[#state.messages],
        "|cffF58CBAPaladinRP:|r |cffFF6060Kein Text für UNBEKANNT vorhanden.|r")
    env.PaladinRP.TryText("hammer")
    equal(#state.sent, 1)
    env.PaladinRP.TryText("")
    equal(#state.sent, 1)
end)

test("Bisherige Slash-Befehle und Kanalabfrage", function()
    local env, _, state = newAddon()
    state.login()
    state.command("")
    equal(state.messages[#state.messages - 1],
        "|cffF58CBAPaladinRP:|r /prp channel [SAY|YELL|PARTY|RAID|INSTANCE_CHAT|AUTO]")
    equal(state.messages[#state.messages], "|cffF58CBAPaladinRP:|r /prp language deDE|enUS|frFR")
    state.command(" ChAnCe 55 ")
    equal(env.PaladinRP_CharacterDB.textChance, 55)
    state.command("cooldown 8")
    equal(env.PaladinRP_CharacterDB.cooldown, 8)
    state.command("channel auto")
    equal(env.PaladinRP_CharacterDB.chatChannel, "AUTO")
    state.command("channel")
    equal(state.messages[#state.messages], "|cffF58CBAPaladinRP:|r channel: AUTO")
    state.command("channel UNKNOWN")
    equal(env.PaladinRP_CharacterDB.chatChannel, "AUTO")
    state.command("chance")
    equal(state.messages[#state.messages], "|cffF58CBAPaladinRP:|r chance: 55")
    state.command("cooldown")
    equal(state.messages[#state.messages], "|cffF58CBAPaladinRP:|r cooldown: 8")
    state.command("chance 100")
    state.command("hammer")
    equal(#state.sent, 1)
end)

test("Mock-Umgebungen teilen weder DB noch Runtime-Zustand", function()
    local envA, appA, stateA = newAddon()
    local envB, appB, stateB = newAddon()
    stateA.login()
    stateB.login()
    assert(appA ~= appB)
    assert(appA.Blessings ~= appB.Blessings)
    assert(envA.PaladinRP_CharacterDB ~= envB.PaladinRP_CharacterDB)
    envA.PaladinRP_CharacterDB.textChance = 100
    envA.PaladinRP.TryText("hammer")
    equal(appA.IsCooldownReady(), false)
    equal(appB.IsCooldownReady(), true)
    equal(#stateB.sent, 0)
    equal(envB.PaladinRP_CharacterDB.textChance, 30)
end)

test("Vor Login sicher, erster Text sofort, Klassenbeschränkung", function()
    local env, app, state = newAddon({ textChance = 100, cooldown = 20 })
    state.now = 0
    equal(env.PaladinRP.TryText("HAMMER_OF_WRATH"), false)
    state.command("chance 5")
    equal(env.PaladinRP_CharacterDB.textChance, 100)
    state.login()
    equal(app.GetRemainingCooldown(), 0)
    equal(env.PaladinRP.TryText("HAMMER_OF_WRATH"), true)
    equal(app.GetRemainingCooldown(), 20)
    local other, _, otherState = newAddon()
    otherState.class = "DRUID"
    otherState.login()
    otherState.command("chance 100")
    equal(other.PaladinRP_CharacterDB.textChance, 100)
    equal(other.PaladinRP.TryText("HAMMER_OF_WRATH"), false)
    equal(#otherState.sent, 0)
end)

test("Strikte Zahlenprüfung und neue Hilfebefehle", function()
    local env, _, state = newAddon()
    state.login()
    state.command("chance 100")
    state.command("cooldown 0")
    for _, argument in ipairs({ "-1", "101", "3x", "1.5", "1e2", "+30", "30 extra" }) do
        state.command("chance " .. argument)
        equal(env.PaladinRP_CharacterDB.textChance, 100)
    end
    for _, argument in ipairs({ "-1", "3601", "3x", "1.5", "1e2", "30 extra" }) do
        state.command("cooldown " .. argument)
        equal(env.PaladinRP_CharacterDB.cooldown, 0)
    end
    state.command("cooldown 3600")
    equal(env.PaladinRP_CharacterDB.cooldown, 3600)
    state.command("help")
    state.command("list")
    local firstStatusMessage = #state.messages + 1
    state.command("status")
    equal(state.messages[firstStatusMessage + 1],
        "|cffF58CBAPaladinRP:|r Chance: 100% | Cooldown: 3600s | Rest: 0s | Volkstexte: 40%")
    state.command("HAMMER extra")
    equal(#state.sent, 0)
end)

test("Beschädigte Daten reparieren und AUTO erhalten", function()
    local env, _, state = newAddon({
        textChance = 1.5, cooldown = "bad", chatChannel = "WHISPER", personalTexts = false,
    })
    state.login()
    equal(env.PaladinRP_CharacterDB.textChance, 30)
    equal(env.PaladinRP_CharacterDB.cooldown, 20)
    equal(env.PaladinRP_CharacterDB.chatChannel, "SAY")
    equal(type(env.PaladinRP_CharacterDB.personalTexts), "table")
    assert(#state.messages >= 5, "Reparaturen werden gemeldet")
    for _, value in ipairs({ -1, 101, 1.5, "bad" }) do
        local invalid, _, invalidState = newAddon({ racialTextChance = value })
        invalidState.login()
        equal(invalid.PaladinRP_CharacterDB.racialTextChance, 40,
            "Ungültige rassenspezifische Textchance")
    end
    local repaired, _, repairedState = newAddon("bad database")
    repairedState.login()
    equal(type(repaired.PaladinRP_CharacterDB), "table")
    local saved, _, savedState = newAddon({ chatChannel = "AUTO" })
    savedState.login()
    equal(saved.PaladinRP_CharacterDB.chatChannel, "AUTO")
end)

test("Textgrenzen, sichere Ersetzung, Race-Normalisierung und Chatfehler", function()
    local env, app, state = newAddon({ textChance = 100, cooldown = 0 })
    state.login()
    state.target = "Ziel%1"
    local texts = env.PaladinRP_CharacterDB.personalTexts
    texts.TEST = { "100% für %s." }
    equal(env.PaladinRP.TryText("TEST"), true)
    equal(state.sent[1].text, "100% für Ziel%1.")
    state.target = nil
    equal(env.PaladinRP.TryText("TEST"), false)
    for _, text in ipairs({ string.rep("x", 256), "a\nb", "a\rb", "|Htest|h" }) do
        texts.TEST = { text }
        equal(env.PaladinRP.TryText("TEST"), false)
    end
    texts.TEST = { string.rep("x", 255) }
    equal(env.PaladinRP.TryText("TEST"), true)
    state.race = "Scourge"
    equal(app.GetTextPool("MIGHT"), app.Racial.Undead.MIGHT)
    state.languages = { { "Gutterspeak", 33 } }
    equal(app.SendRPText("Untot"), true)
    equal(state.sent[#state.sent].language, 33)
    local count = #state.sent
    for _, channel in ipairs({ "PARTY", "RAID", "INSTANCE_CHAT" }) do
        state.command("channel " .. channel)
        equal(env.PaladinRP.TryText("TEST"), false)
        equal(#state.sent, count)
    end
    state.command("channel SAY")
    env.C_ChatInfo = nil
    equal(env.PaladinRP.TryText("TEST"), false)
    equal(env.PaladinRP.TryText({}), false)
end)

test("Abgelehnter Versand startet keinen Cooldown", function()
    local env, app, state = newAddon({ textChance = 100, cooldown = 20 })
    state.login()
    env.C_ChatInfo = nil
    equal(env.PaladinRP.TryText("HAMMER_OF_WRATH"), false)
    equal(app.IsCooldownReady(), true)
    equal(app.GetRemainingCooldown(), 0)
end)


test("Forever-Zauberbuch hat 52 Schlüssel und bietet Texte in allen Sprachen", function()
    local env, app, state = newAddon({ textChance = 100, cooldown = 0 })
    state.login()
    local count, groups = 0, {}
    for key, info in pairs(app.foreverSpellbook) do
        count = count + 1
        groups[info.group] = (groups[info.group] or 0) + 1
        assert(info.mode == "E" or info.mode == "F"
            or info.mode == "S" or info.mode == "D", key)
        for _, language in ipairs({"deDE", "enUS", "frFR"}) do
            state.command("language " .. language)
            assert(app.GetTextPool(key), language .. ": missing " .. key)
            state.target = nil
            local line = app.BuildText(key)
            assert(type(line) == "string" and line ~= "",
                language .. ": no target-free text " .. key)
            assert(#line <= 255 and not line:find("%s", 1, true),
                language .. ": unsafe line " .. key)
        end
    end
    equal(count, 52)
    equal(groups.HOLY, 21)
    equal(groups.PROTECTION, 21)
    equal(groups.RETRIBUTION, 8)
    equal(groups.MOUNTS, 2)
end)

test("Geheime Zielnamen verwenden sichere zielunabhängige Texte", function()
    local env, app, state = newAddon({
        textChance = 100, cooldown = 0,
        personalTexts = { HAMMER = { "Legacy target %s" } },
    })
    state.login()
    local secretName = {}
    state.target = secretName
    env.issecretvalue = function(value) return value == secretName end

    for _, language in ipairs({ "deDE", "enUS", "frFR" }) do
        state.command("language " .. language)
        for _, case in ipairs({
            { "HOLY_LIGHT", false }, { "HOLY_SHOCK", false },
            { "MIGHT", false }, { "JUDGEMENT", true },
            { "HOLY_SHOCK", true }, { "HAMMER", true },
        }) do
            state.hostile = case[2]
            state.target = nil
            local targetFree = app.BuildText(case[1])
            assert(type(targetFree) == "string" and targetFree ~= ""
                and not targetFree:find("%s", 1, true),
                language .. ": missing target-free text for " .. case[1])
            state.target = secretName
            equal(app.BuildText(case[1]), targetFree,
                language .. ": secret target for " .. case[1])
        end
    end

    env.PaladinRP_CharacterDB.personalTexts.TEST = { "Target %s", "Target-free personal text" }
    equal(app.BuildText("TEST"), "Target-free personal text")
    env.PaladinRP_CharacterDB.personalTexts.TEST = { "Target %s" }
    equal(app.BuildText("TEST"), nil)

    state.hostile = false
    state.target = "Ordinary Name"
    local ordinaryWithDetector = app.BuildText("HOLY_LIGHT")
    assert(ordinaryWithDetector and ordinaryWithDetector:find("Ordinary Name", 1, true),
        "ordinary target name with detector")
    env.issecretvalue = nil
    state.target = "Ordinary Name Without Detector"
    local ordinaryWithoutDetector = app.BuildText("HOLY_LIGHT")
    assert(ordinaryWithoutDetector
        and ordinaryWithoutDetector:find("Ordinary Name Without Detector", 1, true),
        "ordinary target name without detector")
end)

test("Richturteil spricht nur Feinde, Heilung nur Freunde an", function()
    local env, app, state = newAddon({ textChance = 100, cooldown = 0 })
    state.login()
    state.race = "Draenei" -- no existing racial pool overrides
    state.target = "FRIENDLY_NAME_973"
    state.hostile = false
    local friendlyJudgement = app.BuildText("JUDGEMENT")
    assert(friendlyJudgement and not friendlyJudgement:find(state.target,1,true),
        "Judgement must not name a friendly target")
    local friendlyHeal = app.BuildText("HOLY_LIGHT")
    assert(friendlyHeal and friendlyHeal:find(state.target,1,true),
        "Heal should use an assistable friend")
    state.target = "HOSTILE_NAME_419"
    state.hostile = true
    local judgement = app.BuildText("JUDGEMENT")
    assert(judgement and judgement:find(state.target,1,true),
        "Judgement should address a hostile target")
    local strike = app.BuildText("HOLY_STRIKE")
    assert(strike and strike:find(state.target,1,true),
        "Holy Strike should address a hostile target")
    local heal = app.BuildText("HOLY_LIGHT")
    assert(heal and not heal:find(state.target,1,true),
        "Heal must not name an enemy")
    local shield = app.BuildText("DIVINE_PROTECTION")
    assert(shield and not shield:find(state.target,1,true),
        "Self spell must not name the current target")
    local dual = app.BuildText("HOLY_SHOCK")
    assert(dual and dual:find(state.target,1,true),
        "Holy Shock can address a hostile target")
    state.hostile = false
    assert(app.BuildText("HOLY_SHOCK"):find(state.target,1,true),
        "Holy Shock can also address a friendly target")
    state.target = nil
    assert(app.BuildText("JUDGEMENT"), "Judgement works without a target")
end)

test("WISDOM kollidiert nicht mit SEAL_OF_WISDOM", function()
    local env, app, state = newAddon({ textChance = 100, cooldown = 0 })
    state.login()
    for _, lang in ipairs({"deDE", "enUS", "frFR"}) do
        state.command("language " .. lang)
        state.race = "Draenei"
        local locale = app.localeData[lang]
        equal(app.GetTextPool("WISDOM"), locale.Blessings.WISDOM)
        equal(app.GetTextPool("SEAL_OF_WISDOM"), locale.Seals.SEAL_OF_WISDOM)
        equal(locale.Seals.SEAL_OF_WISDOM, locale.Seals.WISDOM)
        equal(app.GetTextPool("SEAL_OF_JUSTICE"), locale.Seals.SEAL_OF_JUSTICE)
        assert(app.BuildText("SEAL_OF_WISDOM"), "Seal Wisdom narration")
    end
    state.command("language deDE")
    state.target = nil
    equal(app.BuildText("JUDGMENT"), app.BuildText("JUDGEMENT"),
        "American spelling remains accepted")
    local emote = app.localeData.deDE.Abilities.JUDGEMENT.gruppe[3]
    assert(emote:sub(1,1) == "*" and emote:sub(-1) == "*")
    equal(app.SendText(emote), true)
    equal(state.sent[#state.sent].channel, "EMOTE")
    equal(state.sent[#state.sent].text, emote:sub(2,-2))
end)

test("Persönliche Richturteil-Texte und alter Hammer bleiben erhalten", function()
    local env, app, state = newAddon({
        textChance=100, cooldown=0,
        personalTexts={ JUDGEMENT={ "Eigener Richturteil-Spruch" },
                        HAMMER={ "Alter Hammer-Spruch" } },
    })
    state.login()
    equal(app.BuildText("JUDGEMENT"), "Eigener Richturteil-Spruch")
    equal(app.BuildText("HAMMER"), "Alter Hammer-Spruch")
    state.command("judgement")
    equal(state.sent[#state.sent].text, "Eigener Richturteil-Spruch")
end)


test("MusicRP ist optional und in allen drei Sprachen vorhanden", function()
    local _, app, state = newAddon({textChance=100,cooldown=0})
    state.login()
    equal(app.db.musicEnabled,false)
    equal(app.db.musicChance,15)
    state.command("music on")
    state.command("music chance 100")
    equal(app.db.musicEnabled,true)
    equal(app.db.musicChance,100)
    for _, lang in ipairs({"deDE","enUS","frFR"}) do
        app.SetOutputLanguage(lang)
        for key, ref in pairs(app.musicRPReferences) do
            local lines=app.musicRP[lang][key]
            assert(type(ref.song)=="string" and type(ref.artist)=="string")
            assert(type(lines)=="table" and #lines>=2 and #lines%2==0)
            for i, line in ipairs(lines) do
                assert(#line<=255)
                if i%2==0 then assert(line:sub(1,1)=="*" and line:sub(-1)=="*") end
            end
            equal(app.ChooseMusicText(key),lines[1])
        end
    end
    state.command("music off")
    equal(app.ChooseMusicText("HOLY_LIGHT"),nil)
    state.command("music chance 101")
    equal(app.db.musicChance,100)
end)

test("MusicRP-Chance, Schwellwert und regulärer Fallback", function()
    local _, app, state = newAddon({
        musicEnabled = true, musicChance = 0, racialTextChance = 0,
    })
    state.login()
    app.SetOutputLanguage("deDE")
    state.target = "Anduin"
    local ordinary = app.localeData.deDE.Blessings
    local expected = ordinary.MIGHT.ziel[1]:gsub("%%s", "Anduin")

    state.roll = 1
    equal(app.BuildText("MIGHT"), expected, "Regulärer Text bei 0 Prozent")

    app.db.musicChance = 15
    state.roll = 15
    equal(app.BuildText("MIGHT"), app.musicRP.deDE.MIGHT[1],
        "MusicRP schließt den Schwellwert ein")
    state.roll = 16
    equal(app.BuildText("MIGHT"), expected,
        "Regulärer Text oberhalb des Schwellwerts")

    app.db.musicChance = 100
    state.roll = 1
    equal(app.ChooseMusicText("WISDOM"), nil)
    equal(app.BuildText("WISDOM"), ordinary.WISDOM.ziel[1]:gsub("%%s", "Anduin"),
        "Regulärer Text ohne MusicRP-Pool")
end)

test("Persönliche Paladin-Texte bleiben vor MusicRP", function()
    local _, app, state=newAddon({musicEnabled=true,musicChance=100,
        personalTexts={HOLY_STRIKE={"Mein eigener Lichtschlag."}}})
    state.login()
    equal(app.BuildText("HOLY_STRIKE"),"Mein eigener Lichtschlag.")
end)

local failures = 0
test("YELL is a persistent supported channel with shared language", function()
    local env, app, state = newAddon({chatChannel="YELL"})
    state.login()
    equal(app.db.chatChannel,"YELL")
    local calls = 0
    env.RPChatMod = {GetChatLanguageID=function(channel)
        calls=calls+1
        equal(channel,"YELL")
        return 6
    end}
    equal(app.SendText("Ruf"),true)
    equal(state.sent[#state.sent].channel,"YELL")
    equal(state.sent[#state.sent].language,6)
    equal(app.SendText("*winkt.*"),true)
    equal(state.sent[#state.sent].channel,"EMOTE")
    equal(state.sent[#state.sent].language,nil)
    equal(calls,1)
    state.command("channel SAY")
    equal(app.db.chatChannel,"SAY")
    state.command("channel YELL")
    equal(app.db.chatChannel,"YELL")
end)

for _, entry in ipairs(tests) do
    local ok, err = pcall(entry.callback)
    if ok then
        print("OK: " .. entry.name)
    else
        failures = failures + 1
        print("FEHLER: " .. entry.name .. ": " .. tostring(err))
    end
end
assert(failures == 0, tostring(failures) .. " Regressionstest(s) fehlgeschlagen")
print(tostring(#tests) .. " Regressionstests erfolgreich (" .. _VERSION .. ").")
