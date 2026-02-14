function onUse(cid, item, fromPosition, itemEx, toPosition)
	if item.itemid == 2148 and item.type == 100 then
		doChangeTypeItem(item.uid, item.type - item.type)
		doPlayerAddItem(cid, 2152, 1)
	elseif item.itemid == 2152 and item.type == 100 then
		doChangeTypeItem(item.uid, item.type - item.type)
		doPlayerAddItem(cid, 2160, 1)
	elseif item.itemid == 2152 and item.type < 100 then
		doChangeTypeItem(item.uid, item.type - 1)
		doPlayerAddItem(cid, 2148, 100)
	elseif item.itemid == 2160 then
		doChangeTypeItem(item.uid, item.type - 1)
		doPlayerAddItem(cid, 2152, 100)
	else
		return FALSE
	end
	return TRUE
end
