local config = {
storageid = 2120009,
cooldown = 6.5,
groupcd = 3,
}

local combat1 = Combat()
combat1:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

local arr1 = {
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 1, 1, 0},
{0, 0, 0, 1, 1, 2},
{0, 0, 0, 1, 1, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
}

combat1:setArea(createCombatArea(arr1))

local combat2 = Combat()
combat2:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

local arr2 = {
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 1, 1, 0, 0, 0},
{2, 1, 1, 0, 0, 0},
{0, 1, 1, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
{0, 0, 0, 0, 0, 0},
}

combat2:setArea(createCombatArea(arr2))

local combat3 = Combat()
combat3:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

local arr3 = {
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 2, 0, 0},
{0, 1, 1, 1, 0},
{0, 1, 1, 1, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
}

combat3:setArea(createCombatArea(arr3))

local combat4 = Combat()
combat4:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

local arr4 = {
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 1, 1, 1, 0},
{0, 1, 1, 1, 0},
{0, 0, 2, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
{0, 0, 0, 0, 0},
}

combat4:setArea(createCombatArea(arr4))

function onGetFormulaValues1(player, level, magicLevel, magDamage)
    local min = ((level / 5) + (magicLevel * magDamage)) * 20.7
    local max = ((level / 5) + (magicLevel * magDamage)) * 20.9
    return -min, -max
end
function onGetFormulaValues2(player, level, magicLevel, magDamage)
    local min = ((level / 5) + (magicLevel * magDamage)) * 20.7
    local max = ((level / 5) + (magicLevel * magDamage)) * 20.9
    return -min, -max
end
function onGetFormulaValues3(player, level, magicLevel, magDamage)
    local min = ((level / 5) + (magicLevel * magDamage)) * 20.7
    local max = ((level / 5) + (magicLevel * magDamage)) * 20.9
    return -min, -max
end
function onGetFormulaValues4(player, level, magicLevel, magDamage)
    local min = ((level / 5) + (magicLevel * magDamage)) * 20.7
    local max = ((level / 5) + (magicLevel * magDamage)) * 20.9
    return -min, -max
end

combat1:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues1")
combat2:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues2")
combat3:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues3")
combat4:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues4")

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
    if creature:getDirection() == 1 then
        local position = Position(pos.x+2, pos.y+1, pos.z)
        position:sendMagicEffect(91)
        combat1:execute(creature, variant)
    elseif creature:getDirection() == 2 then
        local position = Position(pos.x+1, pos.y+2, pos.z)
        position:sendMagicEffect(91)
        combat4:execute(creature, variant)
    elseif creature:getDirection() == 3 then
        local position = Position(pos.x, pos.y+1, pos.z)
        position:sendMagicEffect(91)
        combat2:execute(creature, variant)
    elseif creature:getDirection() == 0 then
        local position = Position(pos.x+1, pos.y, pos.z)
        position:sendMagicEffect(91)
        combat3:execute(creature, variant)
    end
end
