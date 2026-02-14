function reset(cid, var)
	local pos = {x = 1525, y = 1436, z = 7}
	local tile = Tile(pos)
	local cam = tile:getItemById(1459, 1)

	if cam then
		cam:transform(1458, 1)
	end
return true
end

function onStepIn(creature, item, position, fromPosition)
	local pos = {x = 1525, y = 1436, z = 7}
	local tile = Tile(pos)
	local cam = tile:getItemById(1458, 1)
	local player = Player(creature)

	if cam and player:getStorageValue(8000) == 5 then
		cam:transform(1459, 1)
		player:sendTextMessage(22, "You made a photo.")
		addEvent(reset, 5000)
		player:setStorageValue(8000, 6)
	end
return true
end
