local items = {
[7784] = {item = 7784, enchantid = 2262, newitem = 3841, chance = 25},
[7745] = {item = 7745, enchantid = 2262, newitem = 7748, chance = 25},
[7778] = {item = 7778, enchantid = 2262, newitem = 7779, chance = 25},
[7756] = {item = 7756, enchantid = 2262, newitem = 7757, chance = 25},
[7755] = {item = 7755, enchantid = 2262, newitem = 7787, chance = 25},
[7765] = {item = 7765, enchantid = 2262, newitem = 7764, chance = 25},
[9808] = {item = 9808, enchantid = 2262, newitem = 9817, chance = 25},
[7744] = {item = 7744, enchantid = 2262, newitem = 7741, chance = 25},
[10293] = {item = 10293, enchantid = 2262, newitem = 10292, chance = 25},
[7791] = {item = 7791, enchantid = 2262, newitem = 7792, chance = 25},

}

function onUse(cid, item, frompos, item2, topos)
	for item_id, v in pairs(items) do
		if item2.itemid == item_id and item.itemid == v.enchantid then
			if math.random(0,100) <= v.chance then
			doSendMagicEffect(frompos, 13)
            doRemoveItem(item.uid, 1)
            doTransformItem(item2.uid, v.newitem,1)
			doPlayerSendTextMessage(cid, 26,"Enchanting successful.")
		else
			doSendMagicEffect(frompos, 2)
            doRemoveItem(item2.uid, 1)
            doRemoveItem(item.uid, 1)
			doPlayerSendTextMessage(cid, 26,"Sorry your item is broken.")
            end
        end
    end
return true
end
