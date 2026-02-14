local mtrs = {
	["Scout Frog"] = {storage = 1234, value = 1, chance = 10, classe = "Frog"},
	["Soldier Frog"] = {storage = 1234, value = 1, chance = 10, classe = "Frog"},
	["Elite Frog"] = {storage = 1234, value = 1, chance = 10, classe = "Frog"},
	["Ninja Frog"] = {storage = 1234, value = 1, chance = 10, classe = "Frog"},
	["Master Frog"] = {storage = 1234, value = 1, chance = 10, classe = "Frog"},

	["Scout Snail"] = {storage = 1234, value = 2, chance = 10, classe = "Snail"},
	["Soldier Snail"] = {storage = 1234, value = 2, chance = 10, classe = "Snail"},
	["Elite Snail"] = {storage = 1234, value = 2, chance = 10, classe = "Snail"},
	["Ninja Snail"] = {storage = 1234, value = 2, chance = 10, classe = "Snail"},
	["Master Snail"] = {storage = 1234, value = 2, chance = 10, classe = "Snail"},

	["Scout Snake"] = {storage = 1234, value = 3, chance = 10, classe = "Snake"},
	["Soldier Snake"] = {storage = 1234, value = 3, chance = 10, classe = "Snake"},
	["Elite Snake"] = {storage = 1234, value = 3, chance = 10, classe = "Snake"},
	["Ninja Snake"] = {storage = 1234, value = 3, chance = 10, classe = "Snake"},
	["Master Snake"] = {storage = 1234, value = 3, chance = 10, classe = "Snake"},
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local pos = player:getPosition()
	for kuchiyose_name, v in pairs(mtrs) do
		if target:isCreature() and target:getName() == kuchiyose_name then
			if math.random(0,100) <= v.chance then
				toPosition:sendMagicEffect(3)
				pos:sendMagicEffect(14)
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You made a blood pact with "..v.classe..".")
				Game.sendAnimatedText("Success!", pos, 30)
				item:remove(1)
				target:remove()
				player:setStorageValue(v.storage, v.value)
			else
				toPosition:sendMagicEffect(3)
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, ""..v.classe.." wasn't interested to made a pact whit you.")
				Game.sendAnimatedText("Failed!", pos, 180)
				item:remove(1)
				target:remove()
			end
		end
	end
return true
end
