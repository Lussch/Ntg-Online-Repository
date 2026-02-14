local config = {
storageid = 2120011,
cooldown = 15,
groupcd = 3,
}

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

	if creature:getDirection() == 0 then
		for x = -1, 1 do
			local trapPos = Position(pos.x+x, pos.y-2, pos.z)
			local trap = doCreateItem(5262, 1, trapPos)
			doDecayItem(trap)
		end
	
	elseif creature:getDirection() == 1 then
		for y = -1, 1 do
			local trapPos = Position(pos.x+2, pos.y+y, pos.z)
			local trap = doCreateItem(5261, 1, trapPos)
			doDecayItem(trap)
		end
	elseif creature:getDirection() == 2 then
		for x = -1, 1 do
			local trapPos = Position(pos.x+x, pos.y+2, pos.z)
			local trap = doCreateItem(5262, 1, trapPos)
			doDecayItem(trap)
		end
	elseif creature:getDirection() == 3 then
		for y = -1, 1 do
			local trapPos = Position(pos.x-2, pos.y+y, pos.z)
			local trap = doCreateItem(5261, 1, trapPos)
			doDecayItem(trap)
		end
	end

end
