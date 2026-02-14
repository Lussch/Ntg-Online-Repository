local config = {
storageid = 2120015,
cooldown = 60,
duration = 10,
groupcd = 3,
}

function susanooEffect(player, effect)
if isCreature(player) then
local player = Player(player)
local pos = player:getPosition()
local position = Position(pos.x+1, pos.y, pos.z)
position:sendMagicEffect(effect)
end
return true
end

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

	player:setStorageValue(3482101, os.time() + config.duration)
	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "100% def for " .. config.duration .. " seconds.")
	doRepeatFunction(20, 590, susanooEffect, player:getId(), 149)

return true
end
