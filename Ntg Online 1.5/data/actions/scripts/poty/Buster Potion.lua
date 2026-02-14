function BusterPotion(player, effect)
local player = Player(player)
local position = player:getPosition()
	if isCreature(player) then
		position:sendMagicEffect(effect)
		player:addHealth(100)
	end
return true
end

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()
local duration = 60
local exhausted_seconds = 60
local exhausted_storagevalue = 7482

	if(os.time() > player:getStorageValue(exhausted_storagevalue)) then
		if player:isPlayer() then
			position:sendMagicEffect(14)
			player:addHealth(health)
			doRepeatFunction(duration, 1000, BusterPotion, player:getId(), 14)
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
