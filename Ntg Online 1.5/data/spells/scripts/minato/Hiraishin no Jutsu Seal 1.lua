local config = {
storageid = 2120012,
cooldown = 1,
groupcd = 3,
}

function onCastSpell(creature, variant)
	local player = Player(creature)
	local playerpos = player:getPosition()
	local position = Position(playerpos.x, playerpos.y, playerpos.z)
	local group = player:getGroup()
    
	if player and group:getId() <= config.groupcd then
		if os.time() - player:getStorageValue(config.storageid) >= config.cooldown then
			player:setStorageValue(config.storageid, os.time())
		else
			player:sendCancelMessage("Your skill is in cooldown, you must wait " .. math.ceil(config.cooldown - (os.time() - player:getStorageValue(config.storageid))) .. " seconds.")
			position:sendMagicEffect(3)
			return false
		end
	end

	if Tile(playerpos):hasFlag(TILESTATE_PVPZONE) then
		player:sendCancelMessage("You cannot use this jutsu here.")
	return false
	end

	if Tile(playerpos):hasFlag(TILESTATE_NOLOGOUT) then
		player:sendCancelMessage("You cannot use this jutsu here.")
	return false
	end

	local hiraishin = doCreateItem(2335,1,position)
	doDecayItem(hiraishin)
	player:setStorageValue(561141, playerpos.x)
	player:setStorageValue(561142, playerpos.y)
	player:setStorageValue(561143, playerpos.z)
	player:setStorageValue(561144, os.time())
	position:sendMagicEffect(14)
	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Position of seal for 10 minutes has been saved.")

return true
end
