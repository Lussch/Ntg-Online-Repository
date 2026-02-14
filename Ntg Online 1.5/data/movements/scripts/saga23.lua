function onStepIn(creature, item, position, fromPosition)
	local opponents = {
		[1] = {x = 1351, y = 1379, z = 7, opponent = "Kiba"},
		[2] = {x = 1386, y = 1379, z = 7, opponent = "Hinata"},
		[3] = {x = 1351, y = 1394, z = 7, opponent = "Lee"},
		[4] = {x = 1386, y = 1394, z = 7, opponent = "Tenten"}
	}

	local player = Player(creature)
	local pos = player:getPosition()
	local getopponent = math.random(1, #opponents)
	local telepos = Position{x=opponents[getopponent].x, y=opponents[getopponent].y, z=opponents[getopponent].z}

	if player:getStorageValue(8000) == 23 then
		player:teleportTo(telepos, false)
		pos:sendMagicEffect(11)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You fight with "..opponents[getopponent].opponent.."")
	else
		player:teleportTo(fromPosition, false)
		player:sendCancelMessage("You cannot enter now.")
	end
return true
end
