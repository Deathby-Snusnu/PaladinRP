-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Individually authored supplemental RP dialogue and gestures.
-- No generic recursive fillers, no target substitution, no chat or event code.
local _, addon = ...
local root = addon.localeData.enUS
local voices = {
    Abilities = {
        HOLY_LIGHT = {"Not every wound needs a miracle. Every wound deserves attention.", "*holds both hands steady as a warm glow gathers.*"},
        PURIFY = {"Not everything that clings to us belongs to us.", "*brushes a dull shadow aside with a gentle gesture.*"},
        LAYONHANDS = {"The Light has not finished its shift today.", "*kneels and lowers both hands into a warm glow.*"},
        REDEMPTION = {"The story is not finished. There is a chapter missing.", "*raises a sacred emblem and waits silently for an answer.*"},
        CONSECRATION = {"This ground is temporarily under celestial administration.", "*lowers a hand as golden lines spread across the ground.*"},
        EXORCISM = {"This place has no room for uninvited darkness.", "*holds the emblem of faith firmly before the flickering shadows.*"},
        FLASH_OF_LIGHT = {"One moment of hope is better than none.", "*opens a fist and releases a brief warm flash.*"},
        VOICE_OF_TRUTH = {"Truth needs neither crown nor trumpet.", "*straightens and speaks in a remarkably calm voice.*"},
        TURN_UNDEAD = {"The rest of the dead is no empty custom.", "*raises the sacred symbol as a pale arc of light rises.*"},
        HOLY_SHOCK = {"Sometimes the Light is gentle. Sometimes quite decisive.", "*opens a hand in a short, intense pulse of light.*"},
        LIGHT_WATCH = {"Hope should not be left unattended.", "*cups a small spark of light protectively between the hands.*"},
        CLEANSE = {"Some things cannot be put right with steel.", "*makes a calm circular motion until a cloudy glow fades.*"},
        HAMMER_OF_WRATH = {"The final objection has hereby been lodged.", "*lets a golden hammer take shape between the fingers.*"},
        HOLY_WRATH = {"Darkness, today is not your lucky day.", "*raises both arms as a wreath of light flares.*"},
        DIVINE_FAVOR = {"Today I ask for a good opportunity, not an easy victory.", "*breathes deeply and holds both hands still for a moment.*"},
        OATH_OF_LIGHT = {"A promise should hold even when no one is listening.", "*touches the sacred emblem with two fingers and speaks a quiet oath.*"},
        DIVINE_PROTECTION = {"My courage is great. A little assistance still cannot hurt.", "*draws the arms close as a mantle of light takes shape.*"},
        HAMMER_OF_JUSTICE = {"The hearing is open. The verdict follows immediately.", "*raises a hand until the outline of a luminous hammer appears.*"},
        RIGHTEOUS_FURY = {"If someone must draw trouble, let it be me.", "*steps deliberately before the companions and raises the weapon firmly.*"},
        DIVINE_INTERVENTION = {"Today what matters is that someone sees the next dawn.", "*holds the sacred symbol in both hands and lowers the gaze resolutely.*"},
        HOLY_SHIELD = {"A shield with divine assistance. At last, sensible equipment.", "*turns the shield until golden runes flare along its rim.*"},
        DIVINE_SHIELD = {"My faith is unshakable. My armor, unfortunately, is not.", "*regards the radiant dome with a relieved nod.*"},
        HAMMER_OF_THE_RIGHTEOUS = {"My hammer is no law book, but it knows the gravity of the situation.", "*delivers a resolute strike accompanied by golden shards of light.*"},
        SACRIFICE = {"Burdens grow lighter when carried together.", "*places one hand at the chest and extends the other protectively.*"},
        TEMPLARS_BULWARK = {"As long as someone here needs shelter, this bulwark stands.", "*plants both boots firmly and sets the shield straight.*"},
        SWIFT_JUDGEMENT = {"A quick decision need not be a hasty one.", "*sets the shoulders and gathers focus for the next judgement.*"},
        JUDGEMENT = {"A verdict needs responsibility, even without applause.", "*raises the seal and releases its light in a decisive pulse.*"},
        HOLY_STRIKE = {"My steel follows my oath, not my mood.", "*delivers a clean strike as holy light sweeps over the weapon.*"},
        REPENTANCE = {"There is still time to choose a different path.", "*lowers the weapon and pauses silently for a moment.*"},
        SUMMON_WARHORSE = {"The road will not grow shorter, but my boots will be grateful.", "*traces a sign of light from which the shape of a horse emerges.*"},
        SUMMON_CHARGER = {"Even a proud steed needs a dependable traveling companion.", "*raises the reins of a charger appearing from golden sparks.*"},
    },
    Seals = {
        RIGHTEOUSNESS = {"Let my judgement be no harsher than my conscience.", "*studies the golden sheen on the weapon and nods thoughtfully.*"},
        LIGHT = {"Let my weapon inspire hope as well as dealing blows.", "*brushes a hand over the warmly glowing weapon grip.*"},
        SEAL_OF_WISDOM = {"A good thought is worth something even in battle.", "*follows a fine golden line to the weapon's pommel.*"},
        FURY = {"Wrath needs a firm grip and a vigilant conscience.", "*checks the stance as the seal glows on the weapon.*"},
        SEAL_OF_JUSTICE = {"Justice sometimes begins when someone stops.", "*traces a closed golden line above the weapon.*"},
        CRUSADER = {"The road is long. The next step is manageable.", "*straightens the tabard and takes a resolute stance.*"},
        COMMAND = {"A good command begins with responsibility for the consequences.", "*holds the weapon upright until a clear seal appears above it.*"},
    },
    Blessings = {
        WISDOM = {"May good judgement outlast my supply of mana.", "*traces a small golden rune and studies it thoughtfully.*"},
        PROTECTION = {"A shield is only worth the protection it offers.", "*raises a golden protective arc with a gesture.*"},
        FREEDOM = {"Those free to walk may choose where to go.", "*opens both hands as if unseen bonds were loosening.*"},
        KINGS = {"A crown is heavy. Dignity should be easier to carry.", "*bows the head as a fine golden shimmer rises.*"},
        MIGHT = {"Strength is a tool. What matters is how we use it.", "*touches the weapon belt and raises a hand in a blessing of strength.*"},
        SALVATION = {"Not every battle calls for everyone to be the center of attention.", "*lowers a soothing hand and lets the conspicuous glow fade.*"},
    },
    GreaterBlessings = {
        WISDOM = {"Let us think together, not merely act together.", "*traces several small signs of light above the gathered ranks.*"},
        KINGS = {"Dignity is no privilege of nobility. It belongs to everyone.", "*raises both hands over the ranks and bows respectfully.*"},
        MIGHT = {"When many shoulders share a burden, it grows lighter.", "*spreads both arms as golden rays pass over the ranks.*"},
        SALVATION = {"We need no seats of honor in the enemy's gaze.", "*passes a hand over the ranks as a golden veil settles.*"},
    },
    Auras = {
        DEVOTION = {"Those behind me may rely on more than good intentions.", "*turns the shield outward as a protective glow rises.*"},
        CONCENTRATION = {"Not every noise deserves a place in my thoughts.", "*counts two calm breaths and tunes out the surrounding noise.*"},
        SHADOW = {"Darkness is no reason to lose one's compass.", "*watches shadow dissolve at a shimmering protective edge.*"},
        FROST = {"Winter may test our boots, not our resolve.", "*shakes frost from a gauntlet and raises a warm shimmer.*"},
        FIRE = {"The fire may warm us. Nothing more was agreed.", "*holds a glowing protective circle against the rising heat.*"},
        RETRIBUTION = {"An attack on the defenseless is no invitation to indifference.", "*taps the shield with the free hand until a bright tone rings.*"},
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
for _, line in ipairs({"%s, the Light has not made its final objection yet.", "*sends a golden arc of light toward %s.*"}) do
    local found = false
    for _, old in ipairs(hammer.ziel) do if old == line then found = true; break end end
    if not found then hammer.ziel[#hammer.ziel+1] = line end
end
