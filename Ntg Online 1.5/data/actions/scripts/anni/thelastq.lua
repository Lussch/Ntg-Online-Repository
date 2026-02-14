-- annihilator chests

function onUse(cid, item, frompos, item2, topos)

   	if item.uid == 7100 then
   		queststatus = getPlayerStorageValue(cid,6106)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Hiraishin Kunai.")
   			doPlayerAddItem(cid,2372,1)
   			setPlayerStorageValue(cid,6006,1)
   			setPlayerStorageValue(cid,6106,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 7101 then
		queststatus = getPlayerStorageValue(cid, 6106)
		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Ultimate Flame Paper.")
   			doPlayerAddItem(cid,2257,1)
   			setPlayerStorageValue(cid,6006,1)
   			setPlayerStorageValue(cid,6106,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
	else
		return 0
   	end

   	return 1
end
