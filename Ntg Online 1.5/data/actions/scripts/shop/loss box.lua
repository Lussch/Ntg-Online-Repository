function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local distance = {
[1] = {id = 7765, count = 1},
[2] = {id = 12072, count = 1},
[3] = {id = 12073, count = 1},
[4] = {id = 7781, count = 1},
[5] = {id = 7782, count = 1}
}

local taijutsu = {
[1] = {id = 7756, count = 1},
[2] = {id = 7757, count = 1},
[3] = {id = 7754, count = 1},
[4] = {id = 7755, count = 1},
[5] = {id = 7753, count = 1}
}

local defense = {
[1] = {id = 7788, count = 1},
[2] = {id = 7789, count = 1},
[3] = {id = 7791, count = 1},
[4] = {id = 7792, count = 1},
[5] = {id = 7793, count = 1}
}

local accessory = {
[1] = {id = 9808, count = 1},
[2] = {id = 9813, count = 1},
[3] = {id = 9814, count = 1},
[4] = {id = 9815, count = 1},
[5] = {id = 9816, count = 1},
[6] = {id = 9817, count = 1},
[7] = {id = 2368, count = 1},
[8] = {id = 7741, count = 1},
[9] = {id = 7742, count = 1},
[10] = {id = 7743, count = 1},
[11] = {id = 7744, count = 1},
[12] = {id = 7740, count = 1}
}

local position = player:getPosition()

	if item.itemid == 2231 then
		local reward = math.random(1, #distance)
		local id = distance[reward].id
		local count = distance[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 2354 then
		local reward = math.random(1, #taijutsu)
		local id = taijutsu[reward].id
		local count = taijutsu[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 2632 then
		local reward = math.random(1, #defense)
		local id = defense[reward].id
		local count = defense[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 2634 then
		local reward = math.random(1, #accessory)
		local id = accessory[reward].id
		local count = accessory[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	end
return true
end
