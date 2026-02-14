local duration = 30
local exhausted_seconds = 30
local exhausted_storagevalue = 7485

local ichibibuff = Condition(CONDITION_ATTRIBUTES)
ichibibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)
ichibibuff:setParameter(CONDITION_PARAM_SKILL_DISTANCE, 10)

local nibibuff = Condition(CONDITION_ATTRIBUTES)
nibibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)
nibibuff:setParameter(CONDITION_PARAM_SKILL_AXE, 10)

local sambibuff = Condition(CONDITION_ATTRIBUTES)
sambibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)
sambibuff:setParameter(CONDITION_PARAM_SKILL_SHIELD, 10)

local yonbibuff = Condition(CONDITION_ATTRIBUTES)
yonbibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)
yonbibuff:setParameter(CONDITION_PARAM_STAT_MAGICPOINTSPERCENT, 104)

local gobibuff = Condition(CONDITION_ATTRIBUTES)
gobibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)
gobibuff:setParameter(CONDITION_PARAM_SKILL_SWORD, 10)

local rokubibuff = Condition(CONDITION_ATTRIBUTES)
rokubibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)
rokubibuff:setParameter(CONDITION_PARAM_STAT_MAXHITPOINTS, 1000)

local nanabibuff = Condition(CONDITION_ATTRIBUTES)
nanabibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)

local hachibibuff = Condition(CONDITION_ATTRIBUTES)
hachibibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)
hachibibuff:setParameter(CONDITION_PARAM_SKILL_FISHING, 20)

local kyuubibuff = Condition(CONDITION_ATTRIBUTES)
kyuubibuff:setParameter(CONDITION_PARAM_TICKS, duration * 1000)

local bijuus = {
[2289] = {name = "Ichibi", level = 200, effect = 409, buffname = ichibibuff, health = 0, mana = 0},
[2291] = {name = "Nibi", level = 200, effect = 410, buffname = nibibuff, health = 0, mana = 0},
[2292] = {name = "Sambi", level = 200, effect = 411, buffname = sambibuff, health = 0, mana = 0},
[2295] = {name = "Yonbi", level = 200, effect = 412, buffname = yonbibuff, health = 0, mana = 0},
[2294] = {name = "Gobi", level = 200, effect = 413, buffname = gobibuff, health = 0, mana = 0},
[2293] = {name = "Rokubi", level = 200, effect = 414, buffname = rokubibuff, health = 0, mana = 0},
[2296] = {name = "Nanabi", level = 200, effect = 415, buffname = nanabibuff, health = 0, mana = 150},
[2299] = {name = "Hachibi", level = 200, effect = 416, buffname = hachibibuff, health = 0, mana = 0},
[2298] = {name = "Kyuubi", level = 200, effect = 417, buffname = kyuubibuff, health = 100, mana = 0},
}

function BijuuStatus(player, effect, name)
if isCreature(player) then
local player = Player(player)
local pos = player:getPosition()
local position = Position(pos.x+1, pos.y, pos.z)
position:sendMagicEffect(effect)
	for bijuu, b in pairs(bijuus) do
		if b.name == name then
			if b.health > 0 then
				doCreatureAddHealth(player, b.health)
			elseif b.mana > 0 then
				doCreatureAddMana(player, b.mana)
			end
		end
	end
end
return true
end

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item.uid ~= getPlayerSlotItem(player, CONST_SLOT_AMMO).uid then
		player:sendCancelMessage("Put the scroll in the correct slot!")
	return true
	end

for bijuu_scroll, v in pairs(bijuus) do
	if item.itemid == bijuu_scroll then
		if player:getLevel() < v.level then
			player:sendCancelMessage("Only for level 200.")
		return true
		end

		if(os.time() > player:getStorageValue(exhausted_storagevalue)) then
			if player:isPlayer() then
				player:addCondition(v.buffname)
				doRepeatFunction(30, 1000, BijuuStatus, player:getId(), v.effect, v.name)
				player:setStorageValue(exhausted_storagevalue, os.time() + exhausted_seconds)
			end
		else
			player:getPosition():sendMagicEffect(CONST_ME_POFF)
			player:sendCancelMessage("You are exhausted.")
		end
	end
end

return true
end
