function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local sgenin = {
[1] = {id = 11719, count = 1},
[2] = {id = 11723, count = 1},
[3] = {id = 11727, count = 1},
[4] = {id = 11731, count = 1}
}

local schunin = {
[1] = {id = 11736, count = 1},
[2] = {id = 10166, count = 1},
[3] = {id = 10153, count = 1},
[4] = {id = 11737, count = 1}
}

local sjounin = {
[1] = {id = 10171, count = 1},
[2] = {id = 10144, count = 1},
[3] = {id = 10143, count = 1},
[4] = {id = 10147, count = 1}
}

local skage = {
[1] = {id = 12505, count = 1},
[2] = {id = 12506, count = 1},
[3] = {id = 12507, count = 1},
[4] = {id = 12538, count = 1}
}

local position = player:getPosition()

	if item.itemid == 13375 then
		local reward = math.random(1, #sgenin)
		local id = sgenin[reward].id
		local count = sgenin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13376 then
		local reward = math.random(1, #schunin)
		local id = schunin[reward].id
		local count = schunin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13377 then
		local reward = math.random(1, #sjounin)
		local id = sjounin[reward].id
		local count = sjounin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13378 then
		local reward = math.random(1, #skage)
		local id = skage[reward].id
		local count = skage[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	end
return true
end
