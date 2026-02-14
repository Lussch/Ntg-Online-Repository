local config = {
storageid = 2120012,
cooldown = 10,
duration = 2,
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
    local stun = Condition(CONDITION_STUN)
	stun:setParameter(CONDITION_PARAM_TICKS, config.duration * 1000)

	if target then
		local pos = target:getPosition()
		local targetpos = Position(pos.x, pos.y, pos.z)
		targetpos:sendMagicEffect(343)
		local targetpos = Position(pos.x+2, pos.y, pos.z)
		targetpos:sendMagicEffect(342)
		target:addCondition(stun)
	end
return true
end
