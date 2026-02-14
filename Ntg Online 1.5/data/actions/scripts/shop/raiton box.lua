function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local rgenin = {
[1] = {id = 11716, count = 1},
[2] = {id = 11720, count = 1},
[3] = {id = 11724, count = 1},
[4] = {id = 11728, count = 1}
}

local rchunin = {
[1] = {id = 8855, count = 1},
[2] = {id = 2523, count = 1},
[3] = {id = 8901, count = 1},
[4] = {id = 11732, count = 1}
}

local rjounin = {
[1] = {id = 8882, count = 1},
[2] = {id = 8854, count = 1},
[3] = {id = 7417, count = 1},
[4] = {id = 7424, count = 1}
}

local rkage = {
[1] = {id = 12539, count = 1},
[2] = {id = 12540, count = 1},
[3] = {id = 12541, count = 1},
[4] = {id = 12542, count = 1}
}

local position = player:getPosition()

	if item.itemid == 13357 then
		local reward = math.random(1, #rgenin)
		local id = rgenin[reward].id
		local count = rgenin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13358 then
		local reward = math.random(1, #rchunin)
		local id = rchunin[reward].id
		local count = rchunin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13359 then
		local reward = math.random(1, #rjounin)
		local id = rjounin[reward].id
		local count = rjounin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13360 then
		local reward = math.random(1, #rkage)
		local id = rkage[reward].id
		local count = rkage[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	end
return true
end
