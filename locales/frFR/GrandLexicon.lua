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
    MIGHT = {"Que votre force serve à protéger les sans-défense, %s.", "*pose une main sur l'épaule de %s et prononce une bénédiction de force.*"},
    WISDOM = {"Que votre discernement brille davantage que toute lame, %s.", "*effleure le front de %s de deux doigts et murmure une bénédiction de sagesse.*"},
    PROTECTION = {"Vous n'êtes pas seul derrière mon bouclier, %s.", "*trace un signe protecteur devant %s.*"},
    SALVATION = {"Que votre chemin soit épargné par les colères inutiles, %s.", "*abaisse une main apaisante devant %s et demande la paix.*"},
    FREEDOM = {"Qu'aucun lien n'entrave votre volonté, %s.", "*trace au-dessus de %s un cercle de lumière qui s'ouvre telle une chaîne brisée.*"},
    KINGS = {"Marchez la tête haute, %s. La dignité n'exige aucune couronne.", "*incline la tête devant %s et offre une bénédiction solennelle.*"},
    RIGHTEOUSNESS = {"Ma lame n'est pas un verdict dépourvu de conscience.", "*redresse son arme et marque un instant de réflexion.*"},
    COMMAND = {"Là où les mots échouent, que les actes parlent pour la Lumière.", "*lève son arme tandis que le sceau d'autorité s'illumine.*"},
    CRUSADER = {"Que mes pas soient résolus et mon jugement réfléchi.", "*touche son emblème et se prépare au combat.*"},
    FURY = {"Le zèle ne doit pas dévorer ma conscience.", "*redresse les épaules tandis que l'énergie sacrée vacille autour de l'arme.*"},
    LIGHT = {"Une étincelle suffit lorsque les ténèbres semblent immenses.", "*laisse une douce lueur se former au-dessus de sa paume.*"},
    DEVOTION = {"Tant que ce bouclier tient, vous avez un refuge.", "*affermit ses appuis et tourne le bord du bouclier vers le danger.*"},
    RETRIBUTION = {"Je ne cherche pas la querelle. Mais j'y mettrai fin.", "*frappe une fois le bord du bouclier du pommeau de son arme.*"},
    CONCENTRATION = {"Écoutez votre souffle, pas le vacarme.", "*ferme brièvement les yeux et trouve le calme au milieu du bruit.*"},
    SHADOW = {"Que même les ténèbres les plus profondes ne nous divisent pas.", "*trace un signe protecteur scintillant contre les ombres.*"},
    FIRE = {"Le feu éprouve autant l'acier que le courage.", "*oppose une main à une flamme imaginaire et invoque une lumière protectrice.*"},
    FROST = {"Le vent froid peut mordre nos joues, pas notre solidarité.", "*resserre sa cape et laisse une lueur chaude parcourir les compagnons.*"},
    HAMMER_OF_WRATH = {"La résolution guide ce lancer, non la colère.", "*projette un marteau de lumière concentrée vers l'ennemi.*"},
    LAYONHANDS = {"Restez avec moi, %s. La Lumière ne vous a pas abandonné.", "*s'agenouille près de %s et pose délicatement les mains sur les blessures.*"},
    DIVINE_SHIELD = {"Parfois, même un bouclier a besoin d'un bouclier.", "*déploie un dôme rayonnant autour de sa silhouette et tient bon.*"},
}

local containers = { "Blessings", "GreaterBlessings", "Auras", "Seals", "Abilities" }
for _, containerName in ipairs(containers) do
    local container = addon.localeData.frFR[containerName]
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
        "*reste en silence le temps d'un battement avant de murmurer une prière.*",
        "La Lumière ne me doit aucune réponse. Je lui dois mon courage.",
        "Je ne demande pas la gloire, mais la force de bien agir.",
        "*trace de deux doigts un signe de bénédiction à peine visible.*",
    },
    OATH = {
        "Mon bouclier doit d'abord abriter ceux qui cherchent refuge derrière lui.",
        "Un serment ne devient pas vrai parce qu'on le prononce fort.",
        "*vérifie son tabard et resserre sa prise sur la sangle du bouclier.*",
        "Je ne souhaite pas être infaillible. Je souhaite être digne de confiance.",
    },
    REFLECTION = {
        "Un adversaire qui baisse son arme n'a pas à rester mon adversaire.",
        "*observe une rayure sur la cuirasse dans un silence méditatif.*",
        "Peut-être quelqu'un a-t-il aujourd'hui davantage besoin de mon écoute que de mon épée.",
        "La justice sans miséricorde devient vite arrogance.",
    },
    VIGIL = {
        "La nuit n'appartient pas seulement à ceux qui rôdent dans l'ombre.",
        "*longe les compagnons endormis et vérifie le feu de camp.*",
        "Dormez paisiblement. Je monterai la garde.",
        "*scrute l'horizon et desserre doucement ses doigts raidis sur la poignée.*",
    },
    BLESSING = {
        "Que le prochain pas soit plus facile que le précédent.",
        "*pose brièvement une main sur l'épaule d'un compagnon épuisé.*",
        "Que la Lumière nous accompagne même lorsque le chemin n'offre aucun raccourci.",
        "*trace lentement un signe de bénédiction au-dessus du feu de camp.*",
    },
}
for category, texts in pairs(ambient) do
    local pool = addon.localeData.frFR.ambient and addon.localeData.frFR.ambient[category]
    if type(pool) == "table" then
        for _, phrase in ipairs(texts) do addUnique(pool, phrase) end
    end
end

local racial = {
    Dwarf = {"Par la pierre et l'acier, la Lumière n'abandonne aucun compagnon.", "*effleure les runes du bouclier et vérifie le tranchant de la hache.*"},
    Human = {"Aucun roi ni étendard ne prime sur la conscience.", "*rajuste son tabard et adresse un signe encourageant aux compagnons.*"},
    Undead = {"Même une main froide peut offrir protection.", "*observe ses doigts osseux et les referme fermement sur la sangle du bouclier.*"},
    BloodElf = {"Le véritable éclat réside dans les actes, non dans une armure dorée.", "*lisse son tabard et relève la tête avec dignité.*"},
    Draenei = {"Sur les longs chemins, l'espoir porte plus loin que toute carte.", "*touche le symbole de foi et regarde vers l'horizon.*"},
    Tauren = {"La force consiste à se placer devant les plus vulnérables.", "*incline la tête avec respect et écoute le vent.*"},
    NightElf = {"Même à l'ombre des arbres anciens, une lumière peut être préservée.", "*pose le bout des doigts sur l'écorce d'un arbre proche.*"},
    Gnome = {"Un bon plan protège plus de vies que dix grands discours.", "*vérifie soigneusement les boucles de son armure trop lourde.*"},
    Troll = {"Un serment tenu n'a pas besoin de belles paroles.", "*tapote un rythme discret contre le bouclier.*"},
    Orc = {"L'honneur se mesure à ceux que nous épargnons.", "*ancre les pieds au sol et relève le menton.*"},
    Goblin = {"Une vie sauvée vaut plus que toute affaire.", "*compte les rouleaux de bandages et en range un de plus.*"},
    Worgen = {"La colère peut gronder en moi. C'est moi qui déciderai.", "*étend ses griffes et referme lentement la main en poing.*"},
    Pandaren = {"La patience n'est pas un recul, mais une forme de force.", "*respire profondément et incline poliment la tête.*"},
    Skyborne = {"Même au-dessus des nuages, nous sommes responsables les uns des autres.", "*regarde au loin et pose une main sur le cœur.*"},
}
-- Keep original racial phrases once in a fitting category, not in every category.
for race, texts in pairs(racial) do
    local racePool = assert(addon.localeData.frFR.ambientRacial[race], race)
    addUnique(racePool.REFLECTION, texts[1])
    addUnique(racePool.VIGIL, texts[2])
end
