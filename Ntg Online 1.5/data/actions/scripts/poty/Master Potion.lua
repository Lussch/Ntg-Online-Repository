local duration = 60

local condition1 = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(condition1, CONDITION_PARAM_TICKS, duration * 1000)
setConditionParam(condition1, CONDITION_PARAM_SKILL_AXE, 10)
setConditionParam(condition1, CONDITION_PARAM_SKILL_SWORD, 10)
setConditionParam(condition1, CONDITION_PARAM_SKILL_DISTANCE, 10)
setConditionParam(condition1, CONDITION_PARAM_SKILL_FIST, 10)

function onUse(cid, item, frompos, item2, topos)
local exhausted_seconds = 60
local exhausted_storagevalue = 7484

if(os.time() > getPlayerStorageValue(cid, exhausted_storagevalue)) then
	doAddCondition(cid, condition1)
	setPlayerStorageValue(cid, exhausted_storagevalue, os.time() + exhausted_seconds)
	doSendMagicEffect(topos, 13)
	doRemoveItem(item.uid, 1)
else
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	doPlayerSendCancel(cid, "You are exhausted.")
end
return true
end
