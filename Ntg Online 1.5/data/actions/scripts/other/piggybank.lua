function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if math.random(6) == 1 then
		item:getPosition():sendMagicEffect(29)
		player:addItem(2148, 1)
		item:transform(2115)
	else
		item:getPosition():sendMagicEffect(29)
		player:addItem(2152, 1)
	end
	return true
end