local config = {
storageid = 2120011,
cooldown = 60,
groupcd = 3,
}

local buff = Condition(CONDITION_ATTRIBUTES)
buff:setParameter(CONDITION_PARAM_TICKS, 30 * 1000)
buff:setParameter(CONDITION_PARAM_SKILL_AXE, 10)
buff:setParameter(CONDITION_PARAM_SKILL_SHIELD, 10)

local sasukebuff = Condition(CONDITION_ATTRIBUTES)
sasukebuff:setParameter(CONDITION_PARAM_TICKS, 30 * 1000)
sasukebuff:setParameter(CONDITION_PARAM_SKILL_AXE, 10)
sasukebuff:setParameter(CONDITION_PARAM_SKILL_SHIELD, 10)

local kakashibuff = Condition(CONDITION_ATTRIBUTES)
kakashibuff:setParameter(CONDITION_PARAM_TICKS, 30 * 1000)
kakashibuff:setParameter(CONDITION_PARAM_SKILL_AXE, 10)
kakashibuff:setParameter(CONDITION_PARAM_SKILL_SHIELD, 10)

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

	local vocation = player:getVocation()
	
	if vocation:getName() == "Sasuke" then
		player:addCondition(sasukebuff)
	elseif vocation:getName() == "Kakashi" then
		player:addCondition(kakashibuff)
	else
		player:addCondition(buff)
	end

	position:sendMagicEffect(264)

return true
end