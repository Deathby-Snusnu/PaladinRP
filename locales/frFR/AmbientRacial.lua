-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Role-playing text: CC BY-SA 4.0.
local _, addon = ...

-- Category-specific racial dialogue plus a shared category gesture.
addon.localeData.frFR.ambientRacial = {
    Dwarf = {
        PRAYER = {"Lumière, rends ma main aussi stable qu'une enclume.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Par ma barbe, une promesse dure plus longtemps qu un bouclier.", "Par mon bouclier et ma barbe, cette promesse tiendra.", "*tapote deux fois son bouclier et hoche la tete, avec satisfaction.*", "Un nain ne rompt pas son serment parce que la route devient rocailleuse.", "Ma parole ne s'amollit pas parce que la route monte.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"On peut reforger un marteau. Réparer une promesse brisée est plus difficile.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"La garde continue. Ma bière attend. Dans cet ordre.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que vos bottes tiennent et que vos poches ne se vident jamais.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Human = {
        PRAYER = {"Que la Lumiere nous montre la voie aujourd hui.", "Lumiere, laisse-nous rester humains meme dans le doute.", "*prend un instant pour prier en silence.*", "Puisse notre devoir etre plus grand que notre fierte.", "Lumière, rappelle-moi les personnes derrière chaque étendard.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Mon serment vaut au-delà des murs de Hurlevent.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Aucun code ne nous dispense d'interroger notre conscience.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Les cloches de la ville me manquent ici. Je compte les étoiles.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que chaque retour soit aussi bienvenu que le premier.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Undead = {
        PRAYER = {"Lumière, je demande de la chaleur non pour mes os, mais pour mon cœur.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Mon serment a survécu à la mort. Il survivra aussi à cette nuit.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Autrefois je craignais la fin. Aujourd'hui je crains plutôt de continuer sans but.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Le sommeil est un luxe que je vous laisse volontiers.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que la vie vous soit douce tant qu'elle vous appartient.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    BloodElf = {
        PRAYER = {"Lumière, garde-moi de confondre éclat et bonté.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Mon devoir demeure quand le faste s'efface.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"L orgueil seul n eclaire aucun chemin. La Lumiere doit vivre en nous.", "L'elegance ne remplace pas la sincerite. Je l'ai appris.", "*ajuste soigneusement sa tenue puis baisse les yeux, en pleine réflexion.*", "La Lumiere ne se laisse pas impressionner par de belles paroles.", "Tout ornement doré ne cache pas un cœur d'or.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Même une garde élégante exige de garder les yeux ouverts.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que votre courage brille plus que toute armure polie.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Draenei = {
        PRAYER = {"Lumière, accompagne ceux qui cherchent encore un foyer.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Un long chemin ne change rien à une promesse sincère.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Le foyer est peut-être moins un lieu que notre responsabilité mutuelle.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Les étoiles furent longtemps mes compagnes. Aujourd'hui nous partageons la garde.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que votre chemin trouve un havre lorsque le voyage devient difficile.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Tauren = {
        PRAYER = {"Terre-Mère, permets-moi d'unir force et douceur.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Je veux protéger le cercle, non le dominer.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Une grande ombre offre aussi un abri. La taille seule dit peu.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"La plaine révèle chaque pas inquiet. J'écoute.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que votre force nourrisse la paix comme la pluie nourrit la prairie.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    NightElf = {
        PRAYER = {"Qu'une lumière bienveillante demeure parmi les arbres anciens.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Ma veille appartient aux vivants et aux souvenirs de cette forêt.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Les plus vieux arbres ont vu passer bien des certitudes.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Les feuilles parlent plus bas que les pas sur ce sentier.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que le calme du crépuscule vous accompagne même au combat.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Gnome = {
        PRAYER = {"Lumière, si tu as un manuel, c'est le moment.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Protocole de sécurité : personne ne reste en arrière. Aucune exception en petits caractères.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Un modèle de justice sans compassion présente un défaut de conception.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Le bouclier est calibré. La nuit, malheureusement, ne l'est pas.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que tous vos plans aient une issue de secours raisonnable.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Troll = {
        PRAYER = {"Que les esprits entendent ma voix même quand je parle doucement.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Une promesse garde son rythme même sans tambour.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Toutes les danses n'exigent pas de vainqueur. Certaines demandent seulement de la patience.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"La nuit a son propre rythme. Ce soir j'écoute avec une attention particulière.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que votre pas soit plus léger que les soucis que vous portez.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Orc = {
        PRAYER = {"Ancêtres, préservez ma main de la colère inutile.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Un serment n'est pas un cri de guerre. Il doit survivre au combat.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"J'ai vu du courage qui ne tenait aucune arme.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Le clan repose. Ma veille fait partie de sa force.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Puissiez-vous avoir la force de choisir la paix.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Goblin = {
        PRAYER = {"Lumière, je promets de ne pas facturer cette demande.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Cette promesse n'a ni date d'expiration ni frais cachés.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Une bonne affaire profite aux deux parties. Le pardon aussi, peut-être.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Service de nuit. Sans prime. Volontaire. Je m'étonne moi-même.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que votre plus grand bénéfice soit le retour de tous sains et saufs.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Worgen = {
        PRAYER = {"Lumière, que mes décisions parlent plus fort que mon grondement intérieur.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Ma forme peut changer. Ma parole ne change pas.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"La maîtrise de soi ne signifie pas ne rien ressentir.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Je n'ai pas besoin de lanterne ce soir, seulement d'une oreille attentive.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que votre agitation intérieure trouve un jour un lieu bienveillant.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Pandaren = {
        PRAYER = {"Une prière silencieuse et une tasse de thé vont bien ensemble.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Que ma promesse dure comme un jardin bien entretenu.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Parfois un repas apaise plus de conflits qu'un long sermon.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"La nuit est calme. Une bonne occasion d'exercer la patience.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que votre voyage laisse place au repos, à l'amitié et à un repas chaud.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
    Skyborne = {
        PRAYER = {"Lumière, que je respecte la liberté des autres autant que la mienne.", "*baisse les yeux et touche le symbole de foi.*"},
        OATH = {"Aucun vent ne m'emporte si loin que ma parole ne puisse me rejoindre.", "*pose une main sur la poitrine et marque une pause.*"},
        REFLECTION = {"Qui connaît le ciel sait que la liberté porte aussi des responsabilités.", "*contemple avec réflexion le chemin devant soi.*"},
        VIGIL = {"Les nuages poursuivent leur route. Je reste jusqu'à la fin de la garde.", "*vérifie la sangle du bouclier et écoute les alentours.*"},
        BLESSING = {"Que chaque nouvel horizon vous apporte davantage d'espoir que de crainte.", "*lève une main en un salut de bénédiction silencieux.*"},
    },
}
