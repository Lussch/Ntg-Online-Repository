local config = {
ressTime = 30,
}

function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	local player = Player(creature)
	local pos = player:getPosition()

    if (not attacker or not creature) then  
    	return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

    if primaryType == COMBAT_HEALING then
    	return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

	if Tile(pos):hasFlag(TILESTATE_PVPZONE) then
		return primaryDamage, primaryType, secondaryDamage, secondaryType 
	end

	local health = player:getHealth()
	local group = player:getGroup()
	local vocation = player:getVocation()
	local corpse = vocation:getCorpse()

    if player:isPlayer() and (math.abs(primaryDamage) >= health or math.abs(secondaryDamage) >= health) then
		player:setItemOutfit(corpse, -1)
		player:setNoMove(true)
		player:sendExtendedOpcode(12, "open")
		player:addHealth(1-health)
		player:setStorageValue(250121, 1)
		player:setStorageValue(250122, group:getId())
		player:setStorageValue(250123, os.time()+config.ressTime)
		player:setGroup(Group(0))
		dieTimer(player)
        primaryDamage = 0
        secondaryDamage = 0
    end

    return primaryDamage, primaryType, secondaryDamage, secondaryType
end

function onExtendedOpcode(player, opcode, buffer)
    if opcode == 12 then
        if buffer == "temple" then
            player:setStorageValue(250121, -1)
            playerDie(player)
        elseif buffer == "ress" then
            player:setStorageValue(250121, -1)
            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Waiting for ress.")
        end
    end
end
