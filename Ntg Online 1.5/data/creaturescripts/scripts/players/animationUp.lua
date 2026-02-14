function onAdvance(player, skill, oldLevel, newLevel)
local pos = player:getPosition()
local position = Position(pos.x+1, pos.y+1, pos.z)

if skill == SKILL_LEVEL or newLevel <= oldLevel then
	if newLevel > oldLevel then
		Game.sendAnimatedText("Level!", pos, 30)
		player:addHealth(player:getMaxHealth())
		player:addMana(player:getMaxMana())
		position:sendMagicEffect(325)
	end
elseif skill == SKILL_MAGLEVEL then
	if newLevel > oldLevel then
		Game.sendAnimatedText("Chakra Up!", pos, math.random(1,255))
	end
end

return true
end