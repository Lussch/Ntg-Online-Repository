function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local pos = player:getPosition()
local duration = 20
local rate = 50
	if player:getStorageValue(STORAGEVALUE_LOOTBOOST_TIME) < os.time() then
		player:setStorageValue(STORAGEVALUE_LOOTBOOST_TIME, os.time()+duration*60)
		player:setStorageValue(STORAGEVALUE_LOOTBOOST_RATE, rate)
		pos:sendMagicEffect(14)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Você agora tem "..rate.."% a mais de loot por "..duration.." minutos!")
		item:remove(1)
    else
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Você deve esperar acabar o efeito para usar novamente!")
	end
return true
end
