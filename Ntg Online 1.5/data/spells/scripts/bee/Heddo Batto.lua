local config = {
storageid = 2120004,
cooldown = 3.5,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

arr = {
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0},
{0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0},
{0, 0, 0, 1, 1, 3, 1, 1, 0, 0, 0},
{0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0},
{0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
}

combat:setArea(createCombatArea(arr))

function onGetFormulaValues(player, level, magicLevel, magDamage)
    local min = ((level / 5) + (magicLevel * magDamage)) * 7.6
    local max = ((level / 5) + (magicLevel * magDamage)) * 7.8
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
    
    local pos = creature:getPosition()
	local position1 = Position(pos.x, pos.y-1, pos.z)
	local position2 = Position(pos.x+2, pos.y-1, pos.z)
	local position3 = Position(pos.x, pos.y+1, pos.z)
	local position4 = Position(pos.x+2, pos.y+1, pos.z)
	local position5 = Position(pos.x-1, pos.y-1, pos.z)
	local position6 = Position(pos.x+3, pos.y-1, pos.z)
	local position7 = Position(pos.x-1, pos.y+2, pos.z)
	local position8 = Position(pos.x+3, pos.y+2, pos.z)
	position1:sendMagicEffect(70)
	position2:sendMagicEffect(70)
	position3:sendMagicEffect(70)
	position4:sendMagicEffect(70)
	addEvent(function() position5:sendMagicEffect(70) end, 200)
	addEvent(function() position6:sendMagicEffect(70) end, 200)
	addEvent(function() position7:sendMagicEffect(70) end, 200)
	addEvent(function() position8:sendMagicEffect(70) end, 200)
	combat:execute(creature, variant)
end
