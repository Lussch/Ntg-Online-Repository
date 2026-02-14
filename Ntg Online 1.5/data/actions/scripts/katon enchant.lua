local items = {
[7783] = {item = 7783, enchantid = 2263, newitem = 7785, chance = 25},
[7746] = {item = 7746, enchantid = 2263, newitem = 7747, chance = 25},
[7777] = {item = 7777, enchantid = 2263, newitem = 1763, chance = 25},
[7754] = {item = 7754, enchantid = 2263, newitem = 7753, chance = 25},
[7781] = {item = 7781, enchantid = 2263, newitem = 7782, chance = 25},
[7769] = {item = 7769, enchantid = 2263, newitem = 7768, chance = 25},
[7854] = {item = 7854, enchantid = 2263, newitem = 7866, chance = 25},
[9808] = {item = 9808, enchantid = 2263, newitem = 9814, chance = 25},
[10289] = {item = 10289, enchantid = 2263, newitem = 10291, chance = 25},
[7789] = {item = 7789, enchantid = 2263, newitem = 7788, chance = 25},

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
