local config = {
percent = 40, --- porcentagem de heal
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()
local exhausted_seconds = 1
local exhausted_storagevalue = 7480

local health = math.ceil(player:getMaxHealth() * (config.percent)/100)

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
