local duration = 120

local condition1 = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(condition1, CONDITION_PARAM_TICKS, duration * 1000)
setConditionParam(condition1, CONDITION_PARAM_SKILL_AXE, 10)
setConditionParam(condition1, CONDITION_PARAM_SKILL_SWORD, 10)
setConditionParam(condition1, CONDITION_PARAM_SKILL_FISH, 10)
setConditionParam(condition1, CONDITION_PARAM_SKILL_SHIELD, 10)


function SanshokuNi(cid, var)
if isCreature(cid) then
local pos = getPlayerPosition(cid)
doSendMagicEffect(pos, 13)
doCreatureAddHealth(cid, 100)
doCreatureAddMana(cid, 100)
end
return true
end

function onUse(cid, item, frompos, item2, topos)

	local level = getPlayerLevel(cid)
	local mlevel = getPlayerMagLevel(cid)

	local exhausted_seconds = 120
	local exhausted_storagevalue = 7483


			if(os.time() > getPlayerStorageValue(cid, exhausted_storagevalue)) then
				if(isPlayer(cid)) then
					doSendMagicEffect(getPlayerPosition(cid),13)
					doAddCondition(cid, condition1)
					doRepeatFunction(120, 1000, SanshokuNi, cid)

					setPlayerStorageValue(cid, exhausted_storagevalue, os.time() + exhausted_seconds)
					doRemoveItem(item.uid, 1)
				else
					doSendMagicEffect(frompos, CONST_ME_POFF)
					doPlayerSendCancel(cid, "You can use this only on players.")
				end
			else
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				doPlayerSendCancel(cid, "You are exhausted.")
			end


	return 1
end
