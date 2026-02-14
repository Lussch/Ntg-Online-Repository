local items = {
[7786] = {item = 7786, enchantid = 2264, newitem = 7784, chance = 25},
[7748] = {item = 7748, enchantid = 2264, newitem = 7749, chance = 25},
[7780] = {item = 7780, enchantid = 2264, newitem = 7778, chance = 25},
[7753] = {item = 7753, enchantid = 2264, newitem = 7755, chance = 25},
[7755] = {item = 7755, enchantid = 2262, newitem = 7787, chance = 25},
[7787] = {item = 7787, enchantid = 2265, newitem = 3843, chance = 25},
[7763] = {item = 8863, enchantid = 2264, newitem = 7765, chance = 25},
[7866] = {item = 7866, enchantid = 2264, newitem = 2389, chance = 25},
[9808] = {item = 9808, enchantid = 2264, newitem = 9813, chance = 25},
[7743] = {item = 7743, enchantid = 2264, newitem = 7744, chance = 25},
[10291] = {item = 10291, enchantid = 2264, newitem = 10290, chance = 25},
[7790] = {item = 7790, enchantid = 2264, newitem = 7791, chance = 25},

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
