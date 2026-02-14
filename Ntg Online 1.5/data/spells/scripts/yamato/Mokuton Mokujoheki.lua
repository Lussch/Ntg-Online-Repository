local config = {
storageid = 2120012,
cooldown = 20,
duration = 3,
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
    
    local stun = Condition(CONDITION_STUN)
	stun:setParameter(CONDITION_PARAM_TICKS, config.duration * 1000)

    local pos = creature:getPosition()
	local position = Position(pos.x+2, pos.y+1, pos.z)
	player:setStorageValue(3482101, os.time() + config.duration)
	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "100% def for " .. config.duration .. " seconds.")
	position:sendMagicEffect(222)
	player:addCondition(stun)

return true
end
