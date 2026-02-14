function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local pos = player:getPosition()
local duration = 2
local rate = 20
	if player:getStorageValue(STORAGEVALUE_EXPBOOST_TIME) < os.time() then
		player:setStorageValue(STORAGEVALUE_EXPBOOST_TIME, os.time()+duration*60*60)
		player:setStorageValue(STORAGEVALUE_EXPBOOST_RATE, rate)
		pos:sendMagicEffect(14)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Você agora tem "..rate.."% a mais de exp por "..duration.." horas!")
		item:remove(1)
	end
return true
end
