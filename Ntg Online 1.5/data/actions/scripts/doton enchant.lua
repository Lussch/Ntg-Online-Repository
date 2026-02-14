local items = {
[2379] = {item = 2379, enchantid = 2265, newitem = 7786, chance = 25},
[7747] = {item = 7747, enchantid = 2265, newitem = 7745, chance = 25},
[2455] = {item = 2455, enchantid = 2265, newitem = 7780, chance = 25},
[7752] = {item = 7752, enchantid = 2265, newitem = 7756, chance = 25},
[7787] = {item = 7787, enchantid = 2265, newitem = 3843, chance = 25},
[9808] = {item = 9808, enchantid = 2265, newitem = 9815, chance = 25},
[10290] = {item = 10290, enchantid = 2265, newitem = 10293, chance = 25},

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
