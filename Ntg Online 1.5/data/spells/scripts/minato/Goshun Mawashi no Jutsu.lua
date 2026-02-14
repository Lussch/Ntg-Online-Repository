local config = {
storageid = 2120015,
cooldown = 30,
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

	local target = creature:getTarget()

	if target then
		if not target:isPlayer() then
			player:sendCancelMessage("You can only use this jutsu on players.")
		return false
		end
		
		local targetpos = target:getPosition()
		local effect1 = Position(targetpos.x+1, targetpos.y+1, targetpos.z)
		local effect2 = Position(playerpos.x+2, playerpos.y+1, playerpos.z)
		effect1:sendMagicEffect(83)
		effect2:sendMagicEffect(130)
		target:teleportTo(playerpos)
		player:teleportTo(targetpos)
	end

return true
end
