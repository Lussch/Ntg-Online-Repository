function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()
local exhausted_seconds = 1
local exhausted_storagevalue = 7480

local health_min = 250
local health_max = 250

local health = math.random(health_min, health_max)
	if(os.time() > player:getStorageValue(exhausted_storagevalue)) then
		if player:isPlayer() then
			position:sendMagicEffect(14)
			player:addHealth(health)
			player:setStorageValue(exhausted_storagevalue, os.time() + exhausted_seconds)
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
