function onUse(cid, item, fromPosition, itemEx, toPosition)
if getPlayerStorageValue(cid, 1988) <= 0 then
	doPlayerAddItem(cid, 1988, 1)
	doPlayerAddItem(cid, 2160, 5)
	doPlayerAddItem(cid, 2533, 1)
	doPlayerAddItem(cid, 8297, 100)
	doPlayerAddItem(cid, 8299, 100)
	doPlayerAddItem(cid, 8301, 2)
	doPlayerAddItem(cid, 8306, 15)
	doPlayerAddItem(cid, 7963, 15)
	setPlayerStorageValue(cid, 1988, 1)
	else
	doPlayerSendTextMessage(cid, 22, "It is empty.")
end
return true
end
