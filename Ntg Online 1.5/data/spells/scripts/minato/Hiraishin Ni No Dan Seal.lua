local config = {
storageid = 2120014,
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

	local target = creature:getTarget()

	if target then
		if target:isPlayer() then
			local pos = target:getPosition()
			local targetID = target:getId()
			local targetName = target:getName()
			local targetpos = Position(pos.x, pos.y, pos.z)
			player:setStorageValue(561201, targetID)
			player:setStorageValue(561202, os.time())
			targetpos:sendMagicEffect(34)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "" ..targetName.. " was sealed for 10 minutes.")
		else
			player:sendCancelMessage("You can only use this jutsu on players.")
		end
	end
return true
end
