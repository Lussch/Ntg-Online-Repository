local config = {
storageid = 2120015,
cooldown = 60,
duration = 30,
percent = 10,
groupcd = 3,
}

function HealStatus(player)
	if Player(player) then
	local player = Player(player)
	local pos = player:getPosition()
	local position = Position(pos.x, pos.y, pos.z)
	local health = math.ceil(player:getMaxHealth() * (config.percent)/100)
	local mana = math.ceil(player:getMaxMana() * (config.percent)/100)
		player:addHealth(health)
		player:addMana(mana)
		player:addSoul(5)
	end
return true
end

function onCastSpell(creature, variant)
	local player = Player(creature)
	local playerpos = player:getPosition()
	local position = Position(playerpos.x, playerpos.y, playerpos.z)
	local group = player:getGroup()
	local outfit = {lookType = 350}
    
	if player and group:getId() <= config.groupcd then
		if os.time() - player:getStorageValue(config.storageid) >= config.cooldown then
			player:setStorageValue(config.storageid, os.time())
		else
			player:sendCancelMessage("Your skill is in cooldown, you must wait " .. math.ceil(config.cooldown - (os.time() - player:getStorageValue(config.storageid))) .. " seconds.")
			position:sendMagicEffect(3)
			return false
		end
	end
	
	local position = Position(playerpos.x+1, playerpos.y, playerpos.z)
	position:sendMagicEffect(112)
	doSetCreatureOutfit(creature, outfit, config.duration*1000)
	doRepeatFunction(config.duration, 1000, HealStatus, player:getId())

return true
end
