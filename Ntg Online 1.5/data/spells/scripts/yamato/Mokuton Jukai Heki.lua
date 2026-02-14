local config = {
storageid = 2120006,
cooldown = 4.5,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

arr = {
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0},
{0, 0, 0, 1, 1, 3, 1, 1, 0, 0, 0},
{0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
}

combat:setArea(createCombatArea(arr))

function onGetFormulaValues(player, level, magicLevel, magDamage)
    local min = ((level / 5) + (magicLevel * magDamage)) * 12.6
    local max = ((level / 5) + (magicLevel * magDamage)) * 12.8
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
	for y = -2, 2 do
    for x = -1, 3 do
        local isPoint = (
            (y == -2 and (x == 1)) or
            (y == -1 and (x == 0 or x == 1 or x == 2)) or
            (y == 0  and (x == -1 or x == 0 or x == 2 or x == 3)) or
            (y == 1  and (x == 0 or x == 1 or x == 2)) or
            (y == 2  and (x == 1))
        )

        if isPoint then
            local position = Position(pos.x + x, pos.y + y, pos.z)
            position:sendMagicEffect(226)
        end
    end
end

	combat:execute(creature, variant)
end
