-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Trilingual original RP lexicon; no generic racial duplication.
-- Gesprochenes ohne Markierung, *Handlungen* für /me.
local _, addon = ...

local function addUnique(pool, text)
    if type(pool) ~= "table" then return end
    for _, old in ipairs(pool) do
        if old == text then return end
    end
    pool[#pool + 1] = text
end

local lexicon = {
    MIGHT = {"May your strength serve to protect the defenseless, %s.", "*places a hand on %s's shoulder and speaks a powerful blessing.*"},
    WISDOM = {"May your insight shine brighter than any blade, %s.", "*touches %s's forehead with two fingers and murmurs a blessing of wisdom.*"},
    PROTECTION = {"You do not stand alone behind my shield, %s.", "*traces a protective sign before %s.*"},
    SALVATION = {"May your path be free of needless wrath, %s.", "*lowers a calming hand before %s and asks for peace.*"},
    FREEDOM = {"Let no bond constrain your will, %s.", "*traces a circle of light over %s that opens like a broken chain.*"},
    KINGS = {"Walk tall, %s. Dignity requires no crown.", "*bows before %s and offers a solemn blessing.*"},
    RIGHTEOUSNESS = {"My blade is no verdict without conscience.", "*raises the weapon and pauses in reflection.*"},
    COMMAND = {"Where words fail, let deeds speak for the Light.", "*raises the weapon as the seal of command shines over it.*"},
    CRUSADER = {"May my steps be resolute and my judgement considered.", "*touches the emblem and readies for battle.*"},
    FURY = {"Zeal must not consume my conscience.", "*sets the shoulders as holy energy flickers around the weapon.*"},
    LIGHT = {"A spark is enough when darkness seems too vast.", "*lets a gentle glow form over the open palm.*"},
    DEVOTION = {"While this shield stands, you have a refuge.", "*braces and turns the shield rim toward danger.*"},
    RETRIBUTION = {"I seek no quarrel. But I will end it.", "*strikes the shield rim once with the weapon's pommel.*"},
    CONCENTRATION = {"Listen to your breath, not the uproar.", "*briefly closes the eyes and finds calm amid the noise.*"},
    SHADOW = {"Let not even the deepest darkness divide us.", "*traces a shimmering protective sign against the shadows.*"},
    FIRE = {"Fire tests steel and courage alike.", "*holds a hand against an imagined flame and calls protective light.*"},
    FROST = {"Cold wind may cut our cheeks, not our solidarity.", "*draws the cloak tighter and lets a warm glow pass over the companions.*"},
    HAMMER_OF_WRATH = {"Resolve guides this throw, not wrath.", "*hurls a hammer of gathered light toward the foe.*"},
    LAYONHANDS = {"Stay with me, %s. The Light has not given up on you.", "*kneels beside %s and gently lays both hands on the wounds.*"},
    DIVINE_SHIELD = {"Sometimes even a shield needs a shield.", "*raises a radiant dome around the body and stands firm.*"},
}

local containers = { "Blessings", "GreaterBlessings", "Auras", "Seals", "Abilities" }
for _, containerName in ipairs(containers) do
    local container = addon.localeData.enUS[containerName]
    if type(container) == "table" then
        for key, lines in pairs(lexicon) do
            local node = container[key]
            if not node and containerName == "GreaterBlessings" then
                node = container["GREATER_" .. key]
            end
            if type(node) == "table" then
                local pool = node.ziel or node.gruppe
                if type(pool) == "table" then
                    for _, phrase in ipairs(lines) do
                        if phrase:find("%s", 1, true) then
                            if type(node.ziel) == "table" then addUnique(node.ziel, phrase) end
                        elseif type(node.gruppe) == "table" then
                            addUnique(node.gruppe, phrase)
                        end
                    end
                end
            end
        end
    end
end

local ambient = {
    PRAYER = {
        "*pauses in silence for a heartbeat before whispering a prayer.*",
        "The Light owes me no answer. I owe it my courage.",
        "I ask not for glory but for the strength to do right.",
        "*traces a barely visible blessing with two fingers.*",
    },
    OATH = {
        "My shield shall first shelter those who seek refuge behind it.",
        "An oath does not become true because it is spoken loudly.",
        "*checks the tabard and tightens the grip on the shield strap.*",
        "I do not wish to be infallible. I wish to be reliable.",
    },
    REFLECTION = {
        "A foe who lowers a weapon need not remain my foe.",
        "*studies a scratch on the breastplate in thoughtful silence.*",
        "Perhaps someone needs my ear more than my sword today.",
        "Justice without mercy soon becomes arrogance.",
    },
    VIGIL = {
        "The night does not belong solely to those who lurk in darkness.",
        "*walks past the sleeping companions and checks the campfire.*",
        "Sleep peacefully. I will keep watch.",
        "*checks the horizon and gently loosens stiff fingers from the weapon grip.*",
    },
    BLESSING = {
        "May the next step be easier than the last.",
        "*rests a hand briefly on a weary companion's shoulder.*",
        "May the Light accompany us even when there is no shortcut.",
        "*slowly traces a blessing above the campfire.*",
    },
}
for category, texts in pairs(ambient) do
    local pool = addon.localeData.enUS.ambient and addon.localeData.enUS.ambient[category]
    if type(pool) == "table" then
        for _, phrase in ipairs(texts) do addUnique(pool, phrase) end
    end
end

local racial = {
    Dwarf = {"By stone and steel, the Light leaves no companion behind.", "*runs a hand over the shield runes and checks the axe edge.*"},
    Human = {"No king or banner stands above conscience.", "*straightens the tabard and gives the companions an encouraging nod.*"},
    Undead = {"Even a cold hand can offer protection.", "*studies bony fingers and closes them firmly around the shield strap.*"},
    BloodElf = {"True radiance lies in deeds, not gilded armor.", "*smooths the tabard and raises the head with dignity.*"},
    Draenei = {"On long journeys hope carries farther than any map.", "*touches the emblem of faith and looks toward the horizon.*"},
    Tauren = {"Strength means placing your own step before the vulnerable.", "*bows the head reverently and listens to the wind.*"},
    NightElf = {"Even in the shade of ancient trees a light can be kept.", "*rests fingertips against the bark of a nearby tree.*"},
    Gnome = {"A good plan protects more lives than ten grand speeches.", "*carefully checks the buckles of the oversized armor.*"},
    Troll = {"An oath needs no fine words if it is kept.", "*taps a quiet rhythm against the shield with the fingers.*"},
    Orc = {"Honor is measured by whom we spare.", "*plants both feet firmly and lifts the chin.*"},
    Goblin = {"A life saved is worth more than any deal.", "*counts bandage rolls and packs an extra one.*"},
    Worgen = {"Wrath may growl within me. I will still decide.", "*extends the claws and slowly closes the hand into a fist.*"},
    Pandaren = {"Patience is no retreat but a form of strength.", "*breathes deeply and bows the head politely.*"},
    Skyborne = {"Even high above the clouds we bear responsibility for one another.", "*looks into the distance and lays a hand over the heart.*"},
}
-- Keep original racial phrases once in a fitting category, not in every category.
for race, texts in pairs(racial) do
    local racePool = assert(addon.localeData.enUS.ambientRacial[race], race)
    addUnique(racePool.REFLECTION, texts[1])
    addUnique(racePool.VIGIL, texts[2])
end
