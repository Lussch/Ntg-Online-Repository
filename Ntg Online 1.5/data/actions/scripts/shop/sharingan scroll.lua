local bijuus = {

                ["Ichibi Imitation"] = {scroll = 2289, count = 1, chance = 20},
                ["Nibi Imitation"] = {scroll = 2291, count = 1, chance = 20},
                ["Sambi Imitation"] = {scroll = 2292, count = 1, chance = 20},
                ["Yonbi Imitation"] = {scroll = 2295, count = 1, chance = 20},
                ["Gobi Imitation"] = {scroll = 2294, count = 1, chance = 20},
                ["Rokubi Imitation"] = {scroll = 2293, count = 1, chance = 20},
                ["Nanabi Imitation"] = {scroll = 2296, count = 1, chance = 20},
                ["Hachibi Imitation"] = {scroll = 2297, count = 1, chance = 20},
                ["Kyuubi Imitation"] = {scroll = 2298, count = 1, chance = 20},
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local pos = player:getPosition()
	for bijuu_name, b in pairs(bijuus) do
		if target:isCreature() and target:getName() == bijuu_name then
			if math.random(0,100) <= b.chance then
				toPosition:sendMagicEffect(3)
				pos:sendMagicEffect(14)
				Game.sendAnimatedText("Success!", pos, 30)
				item:remove(1)
				target:remove()
				player:addItem(b.scroll, b.count)
			else
				toPosition:sendMagicEffect(3)
				Game.sendAnimatedText("Failed!", pos, 180)
				item:remove(1)
				target:remove()
			end
		end
	end
return true
end
