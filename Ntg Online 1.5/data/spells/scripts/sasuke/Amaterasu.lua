local config = {
storageid = 2120008,
cooldown = 6,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

local combat1 = Combat()
combat1:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat1:setParameter(COMBAT_PARAM_EFFECT, 81)

function onGetFormulaValues(player, level, magicLevel, magDamage)
    local min = ((level / 5) + (magicLevel * magDamage)) * 17.1
    local max = ((level / 5) + (magicLevel * magDamage)) * 17.3
    return -min, -max
end

function onGetFormulaValues1(player, level, magicLevel, magDamage)
	local min = 450
	local max = 450
	return -min, -max
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")
combat1:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues1")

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
	local vocation = player:getVocation()

	if target then
		local pos = target:getPosition()
		local targetpos = Position(pos.x+1, pos.y, pos.z)
		targetpos:sendMagicEffect(80)
	end
	
	if vocation:getName() == "Sasuke" then
		position:sendMagicEffect(262)
	elseif vocation:getName() == "Itachi" then
		position:sendMagicEffect(263)
	end
	
	addEvent(function() combat1:execute(creature, variant) end, 2000)
	addEvent(function() combat1:execute(creature, variant) end, 4000)
	addEvent(function() combat1:execute(creature, variant) end, 6000)
	addEvent(function() combat1:execute(creature, variant) end, 8000)
	addEvent(function() combat1:execute(creature, variant) end, 10000)
	combat:execute(creature, variant)
return true
end
