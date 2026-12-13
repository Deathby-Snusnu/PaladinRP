-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Individually authored supplemental RP dialogue and gestures.
-- No generic recursive fillers, no target substitution, no chat or event code.
local _, addon = ...
local root = addon.localeData.frFR
local voices = {
    Abilities = {
        HOLY_LIGHT = {"Toute blessure n'exige pas un miracle, mais chacune mérite notre attention.", "*garde les mains immobiles tandis qu'une lueur chaude se rassemble.*"},
        PURIFY = {"Tout ce qui s'accroche à nous ne nous appartient pas.", "*écarte une ombre terne d'un geste délicat.*"},
        LAYONHANDS = {"La Lumière n'a pas encore fini son service aujourd'hui.", "*s'agenouille et plonge ses mains dans une lueur chaude.*"},
        REDEMPTION = {"L'histoire n'est pas terminée. Il manque un chapitre.", "*lève un symbole sacré et attend une réponse en silence.*"},
        CONSECRATION = {"Ce sol relève temporairement de l'administration céleste.", "*abaisse la main tandis que des lignes dorées parcourent le sol.*"},
        EXORCISM = {"Ce lieu n'a pas de place pour les ténèbres indésirables.", "*présente résolument le symbole de foi aux ombres vacillantes.*"},
        FLASH_OF_LIGHT = {"Un instant d'espoir vaut mieux que rien.", "*ouvre le poing et libère un bref éclair chaleureux.*"},
        VOICE_OF_TRUTH = {"La vérité n'a besoin ni de couronne ni de trompette.", "*se redresse et parle d'une voix étonnamment calme.*"},
        TURN_UNDEAD = {"Le repos des morts n'est pas une vaine coutume.", "*lève le symbole sacré tandis qu'un arc pâle s'élève.*"},
        HOLY_SHOCK = {"Parfois la Lumière est douce. Parfois très résolue.", "*ouvre la main dans une brève impulsion lumineuse.*"},
        LIGHT_WATCH = {"L'espoir ne doit pas rester sans surveillance.", "*protège une petite étincelle entre ses mains.*"},
        CLEANSE = {"Certaines choses ne se règlent pas par l'acier.", "*effectue un mouvement circulaire calme jusqu'à dissipation d'une lueur trouble.*"},
        HAMMER_OF_WRATH = {"La dernière objection est ainsi déposée.", "*laisse un marteau doré prendre forme entre ses doigts.*"},
        HOLY_WRATH = {"Ténèbres, ce n'est pas votre jour de chance.", "*lève les bras tandis qu'une couronne de lumière s'embrase.*"},
        DIVINE_FAVOR = {"Aujourd'hui je demande une bonne occasion, pas une victoire facile.", "*respire profondément et immobilise un instant ses mains.*"},
        OATH_OF_LIGHT = {"Une promesse doit tenir même lorsque personne n'écoute.", "*effleure le symbole sacré de deux doigts et prononce un serment discret.*"},
        DIVINE_PROTECTION = {"Mon courage est grand. Un peu d'aide ne fera pourtant pas de mal.", "*ramène les bras contre le corps tandis qu'un manteau lumineux prend forme.*"},
        HAMMER_OF_JUSTICE = {"L'audience est ouverte. Le verdict suit sans délai.", "*lève la main jusqu'à ce qu'apparaisse le contour d'un marteau lumineux.*"},
        RIGHTEOUS_FURY = {"Si quelqu'un doit attirer les ennuis, que ce soit moi.", "*se place délibérément devant les compagnons et lève son arme.*"},
        DIVINE_INTERVENTION = {"Aujourd'hui, l'essentiel est que quelqu'un voie l'aube prochaine.", "*tient le symbole sacré des deux mains et baisse résolument les yeux.*"},
        HOLY_SHIELD = {"Un bouclier avec assistance divine. Enfin du matériel raisonnable.", "*tourne le bouclier jusqu'à ce que des runes dorées s'allument sur son bord.*"},
        DIVINE_SHIELD = {"Ma foi est inébranlable. Mon armure, hélas, ne l'est pas.", "*contemple le dôme rayonnant avec un signe de tête soulagé.*"},
        HAMMER_OF_THE_RIGHTEOUS = {"Mon marteau n'est pas un code de lois, mais il connaît la gravité de la situation.", "*porte un coup résolu accompagné d'éclats dorés.*"},
        SACRIFICE = {"Les fardeaux s'allègent lorsqu'on ne les porte pas seul.", "*pose une main sur la poitrine et tend l'autre en protection.*"},
        TEMPLARS_BULWARK = {"Tant que quelqu'un aura besoin d'un abri ici, ce rempart tiendra.", "*ancre ses bottes au sol et redresse son bouclier.*"},
        SWIFT_JUDGEMENT = {"Une décision rapide n'est pas forcément précipitée.", "*redresse les épaules et se concentre pour la prochaine décision.*"},
        JUDGEMENT = {"Un jugement exige de la responsabilité, même sans applaudissements.", "*lève le sceau et libère sa lumière d'une impulsion résolue.*"},
        HOLY_STRIKE = {"Mon acier suit mon serment, pas mon humeur.", "*porte un coup net tandis qu'une lumière sacrée parcourt son arme.*"},
        REPENTANCE = {"Il est encore temps de choisir une autre voie.", "*abaisse son arme et marque un instant de silence.*"},
        SUMMON_WARHORSE = {"La route ne sera pas plus courte, mais mes bottes seront reconnaissantes.", "*trace un signe lumineux d'où se détache la silhouette d'un cheval.*"},
        SUMMON_CHARGER = {"Même un fier destrier a besoin d'un compagnon de route fiable.", "*saisit les rênes d'un destrier qui apparaît dans des étincelles dorées.*"},
    },
    Seals = {
        RIGHTEOUSNESS = {"Que mon jugement ne soit pas plus dur que ma conscience.", "*observe l'éclat doré de son arme et hoche la tête.*"},
        LIGHT = {"Que mon arme suscite aussi l'espoir au lieu de ne porter que des coups.", "*effleure la poignée de son arme doucement lumineuse.*"},
        SEAL_OF_WISDOM = {"Une bonne idée a sa valeur même au combat.", "*suit une fine ligne dorée jusqu'au pommeau de l'arme.*"},
        FURY = {"La colère exige une prise ferme et une conscience vigilante.", "*vérifie ses appuis tandis que le sceau luit sur son arme.*"},
        SEAL_OF_JUSTICE = {"La justice commence parfois lorsque quelqu'un s'arrête.", "*trace une ligne dorée fermée au-dessus de son arme.*"},
        CRUSADER = {"La route est longue. Le prochain pas reste à notre portée.", "*rajuste son tabard et prend une posture résolue.*"},
        COMMAND = {"Un bon ordre commence par la responsabilité de ses conséquences.", "*tient son arme droite jusqu'à ce qu'un sceau net apparaisse au-dessus.*"},
    },
    Blessings = {
        WISDOM = {"Que le discernement dure plus longtemps que mes réserves de mana.", "*trace une petite rune dorée et la contemple.*"},
        PROTECTION = {"Un bouclier vaut la protection qu'il offre.", "*déploie d'un geste un arc protecteur doré.*"},
        FREEDOM = {"Qui peut marcher librement choisit aussi sa destination.", "*ouvre les mains comme si des liens invisibles se défaisaient.*"},
        KINGS = {"Une couronne est lourde. La dignité devrait être plus facile à porter.", "*incline la tête tandis qu'une fine lueur dorée monte.*"},
        MIGHT = {"La force est un outil. L'essentiel est l'usage que nous en faisons.", "*touche son ceinturon et lève la main en bénédiction de force.*"},
        SALVATION = {"Toutes les batailles n'exigent pas que chacun soit au centre de l'attention.", "*abaisse la main d'un geste apaisant et laisse la lueur voyante s'estomper.*"},
    },
    GreaterBlessings = {
        WISDOM = {"Ne nous contentons pas d'agir ensemble, réfléchissons ensemble.", "*trace plusieurs petits signes lumineux au-dessus des rangs.*"},
        KINGS = {"La dignité n'est pas un privilège de la noblesse. Elle appartient à tous.", "*lève les mains au-dessus des rangs et incline la tête avec respect.*"},
        MIGHT = {"Lorsque plusieurs épaules portent un fardeau, il s'allège.", "*écarte les bras tandis que des rayons dorés traversent les rangs.*"},
        SALVATION = {"Nous n'avons pas besoin de places d'honneur dans le regard de l'ennemi.", "*passe la main au-dessus des rangs tandis qu'un voile doré s'apaise.*"},
    },
    Auras = {
        DEVOTION = {"Qui se tient derrière moi peut compter sur plus que de bonnes intentions.", "*oriente le bouclier vers l'extérieur tandis qu'une lueur protectrice s'élève.*"},
        CONCENTRATION = {"Tous les bruits ne méritent pas une place dans mes pensées.", "*compte deux respirations calmes et fait abstraction du vacarme.*"},
        SHADOW = {"Les ténèbres ne sont pas une raison de perdre sa boussole.", "*observe l'ombre se dissiper au bord d'une protection scintillante.*"},
        FROST = {"L'hiver peut éprouver nos bottes, pas notre résolution.", "*secoue le givre de son gant et fait monter une lueur chaude.*"},
        FIRE = {"Le feu peut nous réchauffer. Rien de plus n'a été convenu.", "*oppose un cercle protecteur lumineux à la chaleur montante.*"},
        RETRIBUTION = {"Une attaque contre les sans-défense n'appelle pas l'indifférence.", "*tapote le bouclier de sa main libre jusqu'à ce qu'un son clair retentisse.*"},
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
for _, line in ipairs({"%s, la Lumière n'a pas encore soulevé sa dernière objection.", "*projette un arc de lumière dorée vers %s.*"}) do
    local found = false
    for _, old in ipairs(hammer.ziel) do if old == line then found = true; break end end
    if not found then hammer.ziel[#hammer.ziel+1] = line end
end
