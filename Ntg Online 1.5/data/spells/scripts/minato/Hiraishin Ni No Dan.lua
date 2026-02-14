local config = {
storageid = 2120014,
cooldown = 1,
groupcd = 3,
duration = 10,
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
	
	if os.time() - player:getStorageValue(561202) >= config.duration*60 then
		player:sendCancelMessage("Your seal has expired. Make a new one.")
	return false
	end

	if Tile(playerpos):hasFlag(TILESTATE_PVPZONE) then
		player:sendCancelMessage("You cannot use this jutsu here.")
	return false
	end

	if Tile(playerpos):hasFlag(TILESTATE_NOLOGOUT) then
		player:sendCancelMessage("You cannot use this jutsu here.")
	return false
	end

	local playerID = player:getStorageValue(561201)
	if playerID > 0 then
		local target = Creature(playerID)

		if not target then
			player:sendCancelMessage("Player not found.")
		return false
		end

		local targetpos = target:getPosition()

		if Tile(targetpos):hasFlag(TILESTATE_PROTECTIONZONE) then
			player:sendCancelMessage("This player is in pz.")
		return false
		end

		local effect1 = Position(playerpos.x+1, playerpos.y+1, playerpos.z)
		local effect2 = Position(targetpos.x+1, targetpos.y+1, targetpos.z)
		player:teleportTo(targetpos)
		effect1:sendMagicEffect(83)
		effect2:sendMagicEffect(187)
	end

return true
end
