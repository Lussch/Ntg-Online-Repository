local config = {
storageid = 2120011,
cooldown = 60,
groupcd = 3,
}

local buff = Condition(CONDITION_ATTRIBUTES)
buff:setParameter(CONDITION_PARAM_TICKS, 30 * 1000)
buff:setParameter(CONDITION_PARAM_SKILL_AXE, 10)
buff:setParameter(CONDITION_PARAM_SKILL_SWORD, 10)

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

	player:addCondition(buff)
	position:sendMagicEffect(14)

return true
end