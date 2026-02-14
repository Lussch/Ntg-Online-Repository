local config = {
storageid = 2120014,
cooldown = 45,
duration = 3,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, 199)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 37)

function onTargetCreature(creature, target)
    if not target or not target:isCreature() then
        return false
    end

    local condition = Condition(CONDITION_PARALYZE)
    condition:setParameter(CONDITION_PARAM_TICKS, config.duration * 1000)
    local currentSpeed = target:getBaseSpeed()
    local reduction = -math.floor(currentSpeed * 0.15)
    
    condition:setParameter(CONDITION_PARAM_SPEED, reduction)
    target:addCondition(condition)
end

combat:setCallback(CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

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

return combat:execute(creature, variant)
end