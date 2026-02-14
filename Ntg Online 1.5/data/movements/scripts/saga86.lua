function onStepIn(creature, item, position, fromPosition)
local player = Player(creature)
	if player:getStorageValue(8000) == 86 then
		player:sendTextMessage(22, "Your saga log has been updated.")
		player:setStorageValue(8000, 87)
	end
return true
end
