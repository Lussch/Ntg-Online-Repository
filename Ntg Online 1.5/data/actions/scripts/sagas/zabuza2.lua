function onUse(cid, item, frompos, item2, topos)

   	if item.uid == 8046 then
   		queststatus = getPlayerStorageValue(cid,7100)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a zabuza Sword.")
   			doPlayerAddItem(cid,7888,1)
   			setPlayerStorageValue(cid,7100,1)
			setPlayerStorageValue(cid,8000,46)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	

end
   	return 1
   end
