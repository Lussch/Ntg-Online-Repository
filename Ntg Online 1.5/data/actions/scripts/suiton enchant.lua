local items = {
[3841] = {item = 3841, enchantid = 2261, newitem = 7783, chance = 25},
[7779] = {item = 7779, enchantid = 2261, newitem = 7777, chance = 25},
[7757] = {item = 7757, enchantid = 2261, newitem = 7754, chance = 25},
[7764] = {item = 7764, enchantid = 2261, newitem = 7781, chance = 25},
[7770] = {item = 7770, enchantid = 2261, newitem = 7769, chance = 25},
[2412] = {item = 2412, enchantid = 2261, newitem = 7854, chance = 25},
[9808] = {item = 9808, enchantid = 2261, newitem = 9816, chance = 25},
[7741] = {item = 7741, enchantid = 2261, newitem = 7742, chance = 25},
[7792] = {item = 7792, enchantid = 2261, newitem = 7789, chance = 25},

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
