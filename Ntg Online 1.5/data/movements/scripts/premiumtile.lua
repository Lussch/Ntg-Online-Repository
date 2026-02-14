function onStepIn(creature, item, position, fromPosition)
local player = Player(creature)
local pos = player:getPosition()

	if creature:isPlayer() and Player.isPremium(creature) then
		-- player:sendTextMessage(25, "Welcome.")
		if not player:isInGhostMode() then
			Game.sendAnimatedText("Welcome!", pos, 30)
			pos:sendMagicEffect(386)
		end
	else
		creature:teleportTo(fromPosition, false)
		player:sendCancelMessage("You are not a premium account.")
	end

return true
end
