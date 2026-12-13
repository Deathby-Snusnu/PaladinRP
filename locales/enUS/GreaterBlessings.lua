-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- Role-playing dialogue, emote, ambient, and translation text in this
-- file is licensed under the Creative Commons Attribution-ShareAlike
-- 4.0 International License.

local _, addon = ...

addon.localeData.enUS.GreaterBlessings = {MIGHT={name="Greater Blessing of Might",gruppe={"May the Light grant our company strength.","*raises a hand as a broad blessing of strength settles over the company.*"}},WISDOM={name="Greater Blessing of Wisdom",gruppe={"May the Light grant wisdom to us all."}},KINGS={name="Greater Blessing of Kings",gruppe={"May the blessing of kings rest upon us all."}},SALVATION={name="Greater Blessing of Salvation",gruppe={"May hostile eyes be turned from our company."}}}

-- Distinct friendly-target voices for greater blessings.
local greater = addon.localeData.enUS.GreaterBlessings
local targetVoices = {
    MIGHT = {"May your companions use their strength for one another, %s.", "May your ranks carry together what would be too heavy alone.", "*raises both hands over %s and the assembled companions.*"},
    WISDOM = {"May wise counsel accompany your companions, %s.", "Let your ranks keep a clear thought even amid the uproar.", "*traces a sign over %s that spreads across the ranks.*"},
    KINGS = {"May everyone at your side walk tall, %s.", "Your companions carry dignity without a crown.", "*bows before %s as a golden radiance passes over the companions.*"},
    SALVATION = {"May hostile wrath pass over your companions, %s.", "May your ranks fulfill their duty without drawing needless attention.", "*lowers a hand before %s as the bright glow over the ranks fades.*"},
}
for key, lines in pairs(targetVoices) do
    local node = assert(greater[key], key)
    node.ziel = node.ziel or {}
    for _, line in ipairs(lines) do
        local found = false
        for _, old in ipairs(node.ziel) do if old == line then found = true; break end end
        if not found then node.ziel[#node.ziel+1] = line end
    end
end
