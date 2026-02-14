function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local kgenin = {
[1] = {id = 11717, count = 1},
[2] = {id = 11721, count = 1},
[3] = {id = 11725, count = 1},
[4] = {id = 11729, count = 1}
}

local kchunin = {
[1] = {id = 11733, count = 1},
[2] = {id = 2426, count = 1},
[3] = {id = 2436, count = 1},
[4] = {id = 11734, count = 1}
}

local kjounin = {
[1] = {id = 10148, count = 1},
[2] = {id = 10149, count = 1},
[3] = {id = 10150, count = 1},
[4] = {id = 10154, count = 1}
}

local kkage = {
[1] = {id = 12543, count = 1},
[2] = {id = 12544, count = 1},
[3] = {id = 12545, count = 1},
[4] = {id = 12546, count = 1}
}

local position = player:getPosition()

	if item.itemid == 13363 then
		local reward = math.random(1, #kgenin)
		local id = kgenin[reward].id
		local count = kgenin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13364 then
		local reward = math.random(1, #kchunin)
		local id = kchunin[reward].id
		local count = kchunin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13365 then
		local reward = math.random(1, #kjounin)
		local id = kjounin[reward].id
		local count = kjounin[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)
	elseif item.itemid == 13366 then
		local reward = math.random(1, #kkage)
		local id = kkage[reward].id
		local count = kkage[reward].count
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You opened a "..item:getName().." and won "..count.."x "..getItemName(id).."!")
		item:transform(id, count)
		position:sendMagicEffect(14)

	end
return true
end
