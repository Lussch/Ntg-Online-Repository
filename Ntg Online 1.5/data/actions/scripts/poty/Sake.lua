local duration = 30

local condition1 = createConditionObject(CONDITION_DRUNK, duration * 1000)

local condition2 = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(condition2, CONDITION_PARAM_TICKS, duration * 1000)
setConditionParam(condition2, CONDITION_PARAM_SKILL_SWORD, 15)
setConditionParam(condition2, CONDITION_PARAM_SKILL_AXE, 15)

function onUse(cid, item, frompos, item2, topos)
local exhausted_seconds = 60
local exhausted_storagevalue = 7483

if(os.time() > getPlayerStorageValue(cid, exhausted_storagevalue)) then
	if getPlayerVocationName(cid) == "Rock Lee" or getPlayerVocationName(cid) == "Lee" or getPlayerVocation(cid) == 999 then
		doAddCondition(cid, condition1)
		doAddCondition(cid, condition2)
		setPlayerStorageValue(cid, exhausted_storagevalue, os.time() + exhausted_seconds)
		doSendMagicEffect(topos, 13)
		doRemoveItem(item.uid, 1)
	end
else
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	doPlayerSendCancel(cid, "You are exhausted.")
end
return true
end
