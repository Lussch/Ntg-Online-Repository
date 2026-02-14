function onUse(cid, item, fromPosition, itemEx, toPosition)
if item.uid == 8052 and getPlayerStorageValue(cid,8000) >= 52 then
newpos = {x=fromPosition.x +1,y=fromPosition.y-0,z=fromPosition.z}
doTeleportThing(cid,newpos)
elseif item.uid == 8052 and getPlayerStorageValue(cid,8000) <= 52 then 
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You cant enter this door")
end
return true
end
