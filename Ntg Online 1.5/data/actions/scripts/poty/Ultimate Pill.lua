local config = {
phealth = 80, --- porcentagem de heal
pchakra = 100, --- porcentagem de chakra
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()
local level = 300
local exhausted_seconds = 1
local exhausted_storagevalue1 = 7480
local exhausted_storagevalue2 = 7481

local health = math.ceil(player:getMaxHealth() * (config.phealth)/100)
local chakra = math.ceil(player:getMaxMana() * (config.pchakra)/100)

	if player:getLevel() < level then
		doPlayerSendCancel(cid, "Only for level "..level..".")
	return true
	end

	if(os.time() > player:getStorageValue(exhausted_storagevalue)) then
		if player:isPlayer() then
			position:sendMagicEffect(14)
			player:addHealth(health)
			player:addMana(chakra)
			player:setStorageValue(exhausted_storagevalue1, os.time() + exhausted_seconds)
			player:setStorageValue(exhausted_storagevalue2, os.time() + exhausted_seconds)
			item:remove(1)
		else
			position:sendMagicEffect(3)
			player:sendCancelMessage("You can use this only on players.")
		end
	else
		position:sendMagicEffect(3)
		player:sendCancelMessage("You are exhausted.")
	end


return true
end
