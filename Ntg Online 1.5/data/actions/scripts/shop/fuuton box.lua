function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local fgenin = {
[1] = {id = 11718, count = 1},
[2] = {id = 11722, count = 1},
[3] = {id = 11726, count = 1},
[4] = {id = 11730, count = 1}
}

local fchunin = {
[1] = {id = 7449, count = 1},
[2] = {id = 7463, count = 1},
[3] = {id = 8873, count = 1},
[4] = {id = 11735, count = 1}
}

local fjounin = {
[1] = {id = 8902, count = 1},
[2] = {id = 8903, count = 1},
[3] = {id = 8904, count = 1},
[4] = {id = 8905, count = 1}
}

local fkage = {
[1] = {id = 11738, count = 1},
[2] = {id = 8907, count = 1},
[3] = {id = 11739, count = 1},
[4] = {id = 11740, count = 1}
}

local position = player:getPosition()

	if item.itemid == 13369 then
		local reward = math.random(1, #fgenin)
		local id = fgenin[reward].id
		local count = fgenin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13370 then
		local reward = math.random(1, #fchunin)
		local id = fchunin[reward].id
		local count = fchunin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13371 then
		local reward = math.random(1, #fjounin)
		local id = fjounin[reward].id
		local count = fjounin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13372 then
		local reward = math.random(1, #fkage)
		local id = fkage[reward].id
		local count = fkage[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	end
return true
end
