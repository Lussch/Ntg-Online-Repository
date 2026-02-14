function onStepIn(creature, item, position, fromPosition)
local player = Player(creature)

	if player:isInGhostMode() then
	return true
	end

	if player:isPlayer() then
		if player:getSkillLevel(0) < 200 then
			player:addSkillTries(0, 1)
			position:sendMagicEffect(33)
		end
	end

	return true
end

