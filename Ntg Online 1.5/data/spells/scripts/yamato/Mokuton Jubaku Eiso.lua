local config = {
storageid = 2120009,
cooldown = 6.5,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

function onGetFormulaValues(player, level, magicLevel, magDamage)
	local min = ((level / 5) + (magicLevel * magDamage)) * 20.7
	local max = ((level / 5) + (magicLevel * magDamage)) * 20.9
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

	local target = creature:getTarget()

	if target then
		local pos = target:getPosition()
		local targetpos = Position(pos.x+2, pos.y+1, pos.z)
		targetpos:sendMagicEffect(71)
	end
return combat:execute(creature, variant)
end
