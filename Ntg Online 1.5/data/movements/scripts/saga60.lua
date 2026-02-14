function onStepIn(creature, item, position, fromPosition)
local player = Player(creature)
	if player:getStorageValue(8000) == 60 then
		player:sendTextMessage(22, "You found hidden Orochimaru cave.")
		player:setStorageValue(8000, 61)
	end
return true
end
