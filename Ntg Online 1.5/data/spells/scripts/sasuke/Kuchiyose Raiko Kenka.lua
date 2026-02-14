local config = {
storageid = 2120002,
cooldown = 3,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

local combat1 = Combat()
combat1:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat1:setParameter(COMBAT_PARAM_EFFECT, 2)
combat1:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 44)

function onGetFormulaValues(player, level, magicLevel, magDamage)
	local min = ((level / 5) + (magicLevel * magDamage)) * 0.6
	local max = ((level / 5) + (magicLevel * magDamage)) * 0.8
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
	addEvent(function() combat1:execute(creature, variant) end, 50)
	addEvent(function() combat1:execute(creature, variant) end, 100)
	addEvent(function() combat1:execute(creature, variant) end, 150)
	addEvent(function() combat1:execute(creature, variant) end, 200)
	addEvent(function() combat1:execute(creature, variant) end, 300)
	addEvent(function() combat1:execute(creature, variant) end, 400)
	addEvent(function() combat1:execute(creature, variant) end, 500)
	addEvent(function() combat1:execute(creature, variant) end, 600)

end