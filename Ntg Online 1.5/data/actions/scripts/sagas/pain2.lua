function onUse(cid, item, fromPosition, itemEx, toPosition)
local newpos = {x = 1505, y = 1613, z = 7}
if item.uid == 8084 and getPlayerStorageValue(cid,8000) >= 83 then
doTeleportThing(cid,newpos)
elseif item.uid == 8084 and getPlayerStorageValue(cid,8000) <= 82 then
if getPlayerLanguage(cid) == 0 then
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You cant enter this door")
elseif getPlayerLanguage(cid) == 1 then
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "No puedes entrar en esta puerta")
elseif getPlayerLanguage(cid) == 2 then
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Você não pode entrar nesta porta")
end
end
return true
end
