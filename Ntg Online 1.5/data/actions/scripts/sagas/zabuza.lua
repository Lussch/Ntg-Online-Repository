function onUse(cid, item, fromPosition, itemEx, toPosition)
if item.uid == 8045 and getPlayerStorageValue(cid,8000) >= 45 then
newpos = {x=fromPosition.x -0,y=fromPosition.y+1,z=fromPosition.z}
doTeleportThing(cid,newpos)
elseif item.uid == 8045 and getPlayerStorageValue(cid,8000) <= 44 then
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You cant enter this door now!")
end
return true
end
