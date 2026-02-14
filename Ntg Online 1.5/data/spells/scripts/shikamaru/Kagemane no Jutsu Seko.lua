local config = {
storageid = 2120015,
cooldown = 30,
duration = 3,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, 199)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 37)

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
		target:addCondition(stun)
	end
return combat:execute(creature, variant)
end