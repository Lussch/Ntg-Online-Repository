function onUse(player, item, fromPosition, target, toPosition, isHotkey)

	if item.actionid == 0 then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "Only the worthy may pass.")
	return false
	end

	if player:getLevel() >= item.actionid - 1000 then
	local playerpos = player:getPosition()
	local doorpos = Position(fromPosition.x, fromPosition.y, fromPosition.z)
	local doorpos1 = Position(fromPosition.x, fromPosition.y-1, fromPosition.z)
	local doorpos2 = Position(fromPosition.x, fromPosition.y+1, fromPosition.z)
		if playerpos.y == doorpos.y + 1 and playerpos.x == doorpos.x then
			player:teleportTo(doorpos1, false)
			doorpos1:sendMagicEffect(13)
			doCreatureSetLookDir(player, 0)
		elseif playerpos.x == doorpos.x - 1 and playerpos.y == doorpos.y then
			player:teleportTo(doorpos1, false)
			doorpos1:sendMagicEffect(13)
			doCreatureSetLookDir(player, 0)
		elseif playerpos.y == doorpos.y - 1 and playerpos.x == doorpos.x then
			player:teleportTo(doorpos2, false)
			doorpos2:sendMagicEffect(13)
			doCreatureSetLookDir(player, 2)
		elseif playerpos.y == doorpos.y and playerpos.x == doorpos.x + 1 then
			player:teleportTo(doorpos2, false)
			doorpos2:sendMagicEffect(13)
			doCreatureSetLookDir(player, 2)
		elseif playerpos.x == doorpos.x + 1 and playerpos.y == doorpos.y - 1 then
			player:teleportTo(doorpos2, false)
			doorpos2:sendMagicEffect(13)
			doCreatureSetLookDir(player, 2)
		elseif playerpos.x == doorpos.x - 1 and playerpos.y == doorpos.y - 1 then
			player:teleportTo(doorpos2, false)
			doorpos2:sendMagicEffect(13)
			doCreatureSetLookDir(player, 2)
		elseif playerpos.x == doorpos.x + 1 and playerpos.y == doorpos.y + 1 then
			player:teleportTo(doorpos1, false)
			doorpos1:sendMagicEffect(13)
			doCreatureSetLookDir(player, 0)
		elseif playerpos.x == doorpos.x - 1 and playerpos.y == doorpos.y + 1 then
			player:teleportTo(doorpos1, false)
			doorpos1:sendMagicEffect(13)
			doCreatureSetLookDir(player, 0)
		end
	else
		player:sendTextMessage(25, "You need "..(item.actionid - 1000).." level to enter.")
	end

return true
end
