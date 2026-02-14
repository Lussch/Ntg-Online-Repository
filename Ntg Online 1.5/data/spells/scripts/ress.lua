local config = {
storageid = 2120001,
cooldown = 2,
groupcd = 3,
}

function onCastSpell(creature, variant)
	countplayer = 0
	local player = Player(creature)
	local playerpos = player:getPosition()
	local position = Position(playerpos.x, playerpos.y, playerpos.z)
	local group = player:getGroup()
	local frontpos = player:getPosition()
    frontpos:getNextPosition(player:getDirection(), 1)
	local targetPlayer = Tile(frontpos):getTopCreature()
	
	if(not targetPlayer or not targetPlayer:getPlayer()) then
		player:sendCancelMessage("You need someone in your front.")
	return false
	end
	
	local targetgroup = targetPlayer:getGroup()
	if targetPlayer:isPlayer() and targetgroup:getId() > 0 then
		player:sendCancelMessage("No players to revive.")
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

	doRevivePlayer(targetPlayer, 100)
	local position = Position(frontpos.x+1, frontpos.y+1, frontpos.z)
	position:sendMagicEffect(430)

return true
end
