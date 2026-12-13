-- SPDX-License-Identifier: MPL-2.0
local addon = {}
local expansionPools = {}
for line in io.lines("PaladinRP.toc") do
    local path = line:gsub("\\","/")
    if path:match("^locales/.*%.lua$") or path=="data/ForeverSpellbook.lua" then
        local lang = path:match("^locales/(%w+)/Expansion%.lua$")
        if lang then
            expansionPools[lang] = {}
            for _, category in ipairs({"Abilities","Seals","Blessings","GreaterBlessings","Auras"}) do
                for key, node in pairs(addon.localeData[lang][category]) do
                    if node.ziel and #node.ziel > 0 then
                        expansionPools[lang][#expansionPools[lang]+1] = {
                            node=node, groupSize=#node.gruppe, label=lang.."/"..category.."/"..key,
                        }
                    end
                end
            end
        end
        assert(loadfile(path))("PaladinRP",addon)
    end
end
local languages={"deDE","enUS","frFR"}
local categories={"PRAYER","OATH","REFLECTION","VIGIL","BLESSING"}
local races={"Dwarf","Human","Undead","BloodElf","Draenei","Tauren","NightElf","Gnome","Troll","Orc","Goblin","Worgen","Pandaren","Skyborne"}
local function valid(pool, minimum, target)
    assert(type(pool)=="table" and #pool>=minimum,"pool depth")
    for _,line in ipairs(pool) do
        assert(type(line)=="string" and #line>0 and #line<=255 and not line:find("[%c|]"),line)
        assert((line:sub(1,1)=="*")==(line:sub(-1)=="*"),line)
        assert(not line:gsub("%%[%%s]",""):find("%%"),line)
        assert(target or not line:find("%s",1,true),line)
    end
end
local function get(root,key)
    if key:sub(1,8)=="GREATER_" then return root.GreaterBlessings[key:sub(9)] end
    for _,kind in ipairs({"Blessings","GreaterBlessings","Auras","Seals","Abilities"}) do
        if root[kind][key] then return root[kind][key] end
    end
end
local generic = {deDE="Das Licht sei Zeuge.",enUS="Let the Light bear witness.",frFR="Que la Lumiere en soit temoin."}
for _,lang in ipairs(languages) do
    local root=addon.localeData[lang]
    for _,entry in ipairs(expansionPools[lang]) do
        local speech, gesture = false, false
        for i=entry.groupSize+1,#entry.node.gruppe do
            local line = entry.node.gruppe[i]
            local found = false
            for _,targetLine in ipairs(entry.node.ziel) do
                if targetLine == line then found = true; break end
            end
            assert(found,entry.label.." missing target expansion: "..line)
            if line:sub(1,1)=="*" then gesture=true else speech=true end
        end
        assert(speech and gesture,entry.label.." missing expansion speech or gesture")
    end
    local n=0
    for key,meta in pairs(addon.foreverSpellbook) do
        local node=assert(get(root,key),lang.."/"..key)
        valid(node.gruppe,2,false)
        if node.ziel then valid(node.ziel,1,true) end
        if meta.mode=="S" then
            for _,line in ipairs(node.ziel or {}) do assert(not line:find("%s",1,true),key..":"..line) end
        end
        for _,line in ipairs(node.gruppe) do assert(line~=generic[lang],key.." generic expansion") end
        n=n+1
    end
    assert(n==52)
    for _,key in ipairs({"MIGHT","WISDOM","KINGS","SALVATION"}) do
        valid(root.GreaterBlessings[key].ziel,3,true)
    end
    valid(root.Abilities.HAMMER_OF_WRATH.ziel,2,true)
    for _,race in ipairs(races) do
        for _,category in ipairs(categories) do
            valid(root.ambientRacial[race][category],2,false)
        end
    end
end
print("PaladinRP: 52 spellbook keys, greater blessings and 70 ambient paths per locale")
