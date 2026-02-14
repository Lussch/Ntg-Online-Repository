local config = {
storageid = 2120015,
cooldown = 45,
duration = 30,
heal = 1000,
groupcd = 3,
}

function HealStatus(player)
	if Player(player) then
	local player = Player(player)
	local pos = player:getPosition()
	local position = Position(pos.x, pos.y, pos.z)
	local health = math.ceil(config.heal)
		position:sendMagicEffect(386)
		player:addHealth(health)
	end
return true
end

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

	doRepeatFunction(config.duration, 1000, HealStatus, player:getId())

return true
end
