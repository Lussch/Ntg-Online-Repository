local config = {
storageid = 2120012,
cooldown = 10,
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

	local target = creature:getTarget()
	local summons = player:getSummons()

	if target then
		local pos = target:getPosition()
		local targetpos = Position(pos.x, pos.y, pos.z)
		player:teleportTo(targetpos, false)
	end
	
	if #summons < 1 then
		local outfit = player:getOutfit()
		local health = player:getHealth()
		local maxHealth = player:getMaxHealth()
		local speed = player:getSpeed()
		local createpos = {x = 1, y = 1, z = 11}
		local playerpos = player:getPosition()
		local monster = Game.createMonster("Bunshin", createpos)

		if monster then
			player:addSummon(monster)
			monster:rename("".. player:getName() .."", "a ".. player:getName() .."")
			monster:setMaxHealth(maxHealth/2)
			monster:addHealth(maxHealth/2)
			monster:changeSpeed(speed/2)
			monster:setOutfit(outfit)
			monster:teleportTo(playerpos, false)
			playerpos:sendMagicEffect(5)
		else
			player:sendCancelMessage("There is not enough room.")
			position:sendMagicEffect(CONST_ME_POFF)
		end
	end

return true
end
