local config = {
storageid = 2120009,
cooldown = 6.5,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 16)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 10)

function onGetFormulaValues(player, level, magicLevel, magDamage)
    local min = ((level / 5) + (magicLevel * magDamage)) * 4.1
    local max = ((level / 5) + (magicLevel * magDamage)) * 4.3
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

	addEvent(function() combat:execute(creature, variant) end, 1)
	addEvent(function() combat:execute(creature, variant) end, 400)
	addEvent(function() combat:execute(creature, variant) end, 600)
	addEvent(function() combat:execute(creature, variant) end, 800)
	addEvent(function() combat:execute(creature, variant) end, 1000)

end