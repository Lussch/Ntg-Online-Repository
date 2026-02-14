function onUse(cid, item, fromPosition, itemEx, toPosition)
	local value = math.random(7794, 7799)
	if fromPosition.x ~= CONTAINER_POSITION then
		doSendMagicEffect(fromPosition, 2)
	end
	doTransformItem(item.uid, value)
	doCreatureSay(cid, getCreatureName(cid) .. ' rolled a ' .. value - 7793 .. '.', TALKTYPE_ORANGE_1)
	return TRUE
end
