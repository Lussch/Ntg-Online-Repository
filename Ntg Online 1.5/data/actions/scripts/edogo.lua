local config = {
percent = 15, --- porcentagem do chakra que perde
level1 = 49,
level2 = 149,
level3 = 349,
level4 = 449,
}

function onUse(cid, item, frompos, item2, topos)

local msg = "You cannot have more\nedo tensei summon(s)\n\nLevel <-> [Summons]\n\n50------------[1]\n150-----------[2]\n350-----------[3]\n450-----------[4]"


local vocs = {"Kabuto", "Orochimaru", "Tobirama", "Rikudou Sennin"}

if(not(isInArray(vocs, getPlayerVocationName(cid)))) then
return doPlayerSendTextMessage(cid, 26, "You cannot use this object.")
end

local edo_name = getItemAttribute(item.uid, "edoname")
local edo_pname = getItemAttribute(item.uid, "edopname")
local far1 = {x = 1, y = 1, z = 11}

if #getCreatureSummons(cid) < 1 and getPlayerLevel(cid) > config.level1 or #getCreatureSummons(cid) < 2 and getPlayerLevel(cid) > config.level2 or #getCreatureSummons(cid) < 3 and getPlayerLevel(cid) > config.level3 or #getCreatureSummons(cid) < 4 and getPlayerLevel(cid) > config.level4 then

	local mana = math.ceil(getCreatureMaxMana(cid) * (config.percent)/100)
	doCreatureAddMana(cid, -mana, 1)
	doRemoveItem(item.uid, 1)

	local summon = doCreateMonster(edo_name, far1)
	doConvinceCreature(cid, summon)
	setCreatureName(summon, "[EDO] ".. edo_pname .."", "a ".. edo_pname .."")
	doTeleportThing(summon, topos)
	doSendMagicEffect(topos, 2)
	doCreatureSay(cid, "EDO TENSEI!", 19)
else
	doPlayerPopupFYI(cid, msg)
end
    return true
end
