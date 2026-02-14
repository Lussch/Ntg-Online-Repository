local config = {
storageid = 2120007,
cooldown = 5.5,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

function onGetFormulaValues(player, level, magicLevel, magDamage)
	local min = ((level / 5) + (magicLevel * magDamage)) * 3.6
	local max = ((level / 5) + (magicLevel * magDamage)) * 3.8
	return -min, -max
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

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

	addEvent(function() combat:execute(creature, variant) end, 200)
	addEvent(function() combat:execute(creature, variant) end, 400)
	addEvent(function() combat:execute(creature, variant) end, 600)
	addEvent(function() combat:execute(creature, variant) end, 800)

	local target = creature:getTarget()

	if target then
		local pos = target:getPosition()
		local targetpos = Position(pos.x, pos.y, pos.z)
		addEvent(function() doSendDistanceShoot(position, targetpos, 47) end, 100)
		addEvent(function() doSendDistanceShoot(position, targetpos, 47) end, 200)
		addEvent(function() doSendDistanceShoot(position, targetpos, 48) end, 300)
		addEvent(function() doSendDistanceShoot(position, targetpos, 48) end, 400)
		addEvent(function() doSendDistanceShoot(position, targetpos, 49) end, 500)
		addEvent(function() doSendDistanceShoot(position, targetpos, 49) end, 600)
		addEvent(function() doSendDistanceShoot(position, targetpos, 50) end, 700)
		addEvent(function() doSendDistanceShoot(position, targetpos, 50) end, 800)
	end

end