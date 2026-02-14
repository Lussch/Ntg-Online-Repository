function onStepIn(creature, item, position, fromPosition)
local pos = creature:getPosition()
local tile = Tile(pos)
local count = tile:getCreatureCount()

	if creature:isPlayer() and count > 1 then
		creature:teleportTo(fromPosition, false)
		creature:sendCancelMessage("Only 1 player at a time")
	end

return true
end
