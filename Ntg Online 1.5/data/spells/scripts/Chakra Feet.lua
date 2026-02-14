local config = {
storageid = 2120000,
cooldown = 2,
hastepercent = 15,
duration = 60,
groupcd = 3,
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, 14)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, 0)
combat:setParameter(COMBAT_PARAM_TARGETCASTERORTOPMOST, 1)

function onTargetCreature(creature, target)
    if not target or not target:isCreature() then
        return
    end

    local condition = Condition(CONDITION_HASTE)
    condition:setParameter(CONDITION_PARAM_TICKS, config.duration * 1000)
    local currentSpeed = target:getBaseSpeed()
    local haste = math.floor(currentSpeed * config.hastepercent / 100)
    
    condition:setParameter(CONDITION_PARAM_SPEED, haste)
    target:addCondition(condition)
end

combat:setCallback(CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

function onCastSpell(creature, variant)
    local player = Player(creature)
    local playerpos = player:getPosition()
    local position = Position(playerpos.x, playerpos.y, playerpos.z)
    local group = player:getGroup()
	
	if player:getCondition(CONDITION_PARALYZE) then
        player:sendCancelMessage("You cannot use Chakra Feet while paralyzed.")
        playerpos:sendMagicEffect(3)
        return false
    end
    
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