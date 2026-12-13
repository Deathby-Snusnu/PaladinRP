-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Role-playing text: CC BY-SA 4.0.
local _, addon = ...

-- Category-specific racial dialogue plus a shared category gesture.
addon.localeData.enUS.ambientRacial = {
    Dwarf = {
        PRAYER = {"Light, steady my hand as an anvil.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"By my beard, a promise lasts longer than any shield.", "By my shield and beard, that promise stands.", "*taps the shield twice and nods with satisfaction.*", "A dwarf does not break an oath when the road turns rocky.", "My word does not soften because the road climbs.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"A hammer can be reforged. A broken promise is harder to mend.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The watch goes on. My ale waits. In that order.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May your boots hold and your pockets never run empty.", "*raises a hand in a quiet blessing.*"},
    },
    Human = {
        PRAYER = {"May the Light show us the right path today.", "Light, let us remain humane even in doubt.", "*takes a moment for a silent prayer.*", "May our duty be greater than our pride.", "Light, remind me of the people behind every banner.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"My oath holds beyond the walls of Stormwind.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"No law book spares us the question of conscience.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"I miss the city bells out here. I count the stars instead.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May every homecoming be as welcome as the first.", "*raises a hand in a quiet blessing.*"},
    },
    Undead = {
        PRAYER = {"Light, I ask warmth not for my bones but for my heart.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"My oath outlived death. It will outlast this night too.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"I once feared the end. Now I fear going on without purpose.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"Sleep is a luxury I gladly leave to you.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May life treat you kindly while you have it.", "*raises a hand in a quiet blessing.*"},
    },
    BloodElf = {
        PRAYER = {"Light, keep me from mistaking brilliance for goodness.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"My duty remains when splendor fades.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"Pride alone lights no path. The Light must dwell within us.", "Elegance is no substitute for sincerity. I had to learn that.", "*straightens their robe carefully, then lowers their eyes in thought.*", "The Light is not impressed by pretty words alone.", "Not every golden ornament conceals a golden heart.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"Even an elegant watchkeeper must keep their eyes open.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May your courage shine brighter than polished armor.", "*raises a hand in a quiet blessing.*"},
    },
    Draenei = {
        PRAYER = {"Light, accompany those still searching for a home.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"A long road changes nothing about a sincere promise.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"Home may be less a place than our responsibility for one another.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The stars were my companions for a long time. Today we share the watch.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May your path find a harbor when the journey grows hard.", "*raises a hand in a quiet blessing.*"},
    },
    Tauren = {
        PRAYER = {"Earth Mother, let me join strength with gentleness.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"I will protect the circle, not rule it.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"A great shadow offers shelter too. Size alone says little.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The plains reveal every restless step. I listen.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May your strength nourish peace as rain nourishes the pasture.", "*raises a hand in a quiet blessing.*"},
    },
    NightElf = {
        PRAYER = {"May a kindly light endure among the ancient trees.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"My watch belongs to the living and to this forest's memories.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"The oldest trees have seen many certainties come and go.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The leaves speak more softly than the footsteps on this path.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May the calm of dusk accompany you even in battle.", "*raises a hand in a quiet blessing.*"},
    },
    Gnome = {
        PRAYER = {"Light, if you have a manual, now would be a good time.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"Safety protocol: nobody gets left behind. No exceptions in the fine print.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"A model of justice without compassion has a design flaw.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The shield is calibrated. The night, unfortunately, is not.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May all your plans have a sensible emergency exit.", "*raises a hand in a quiet blessing.*"},
    },
    Troll = {
        PRAYER = {"May the spirits hear my voice even when I speak softly.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"A promise keeps its rhythm even without a drum.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"Not every dance needs a victor. Some just need patience.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The night has its own rhythm. Tonight I listen especially closely.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May your step be lighter than the worries you carry.", "*raises a hand in a quiet blessing.*"},
    },
    Orc = {
        PRAYER = {"Ancestors, keep my hand from needless wrath.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"An oath is no war cry. It must outlast the battle.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"I have seen courage with no weapon in its hand.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The clan rests. My watch is part of its strength.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May you be strong enough to choose peace.", "*raises a hand in a quiet blessing.*"},
    },
    Goblin = {
        PRAYER = {"Light, I promise not to invoice this request.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"This promise has no expiration date and no hidden fees.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"A good deal benefits both sides. Perhaps forgiveness does too.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"Night shift. No bonus. Voluntary. I surprise myself.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May your greatest profit be everyone's safe return.", "*raises a hand in a quiet blessing.*"},
    },
    Worgen = {
        PRAYER = {"Light, let my decisions speak louder than my inner growl.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"My shape may change. My word does not.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"Self-control does not mean feeling nothing.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"I need no lantern tonight, only an attentive ear.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May your inner restlessness someday find a kind place.", "*raises a hand in a quiet blessing.*"},
    },
    Pandaren = {
        PRAYER = {"A quiet prayer and a cup of tea go well together.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"May my promise endure like a well-tended garden.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"Sometimes a meal resolves more conflict than a long sermon.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The night is quiet. A good chance to practice patience.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May your journey leave room for rest, friendship and a warm meal.", "*raises a hand in a quiet blessing.*"},
    },
    Skyborne = {
        PRAYER = {"Light, let me honor the freedom of others as much as my own.", "*lowers the gaze and touches the emblem of faith.*"},
        OATH = {"No wind carries me so far that my word cannot reach me.", "*rests a hand on the chest and pauses.*"},
        REFLECTION = {"Those who know the sky know that freedom carries responsibility.", "*studies the road ahead thoughtfully.*"},
        VIGIL = {"The clouds move on. I stay until the watch ends.", "*checks the shield strap and listens to the surroundings.*"},
        BLESSING = {"May every new horizon bring you more hope than fear.", "*raises a hand in a quiet blessing.*"},
    },
}
