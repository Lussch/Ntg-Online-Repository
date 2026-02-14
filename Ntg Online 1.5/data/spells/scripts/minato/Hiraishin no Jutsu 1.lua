local config = {
storageid = 2120013,
cooldown = 5,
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
	
	if os.time() - player:getStorageValue(561144) >= config.duration*60 then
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

	local posx = player:getStorageValue(561141)
	local posy = player:getStorageValue(561142)
	local posz = player:getStorageValue(561143)
	local effect1 = Position(playerpos.x+1, playerpos.y+1, playerpos.z)
	local effect2 = Position(posx+1, posy+1, posz)
	local telepos = Position(posx, posy, posz)
	player:teleportTo(telepos, false)
	effect1:sendMagicEffect(83)
	effect2:sendMagicEffect(187)

return true
end
