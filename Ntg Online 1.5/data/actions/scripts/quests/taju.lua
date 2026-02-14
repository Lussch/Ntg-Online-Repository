-- annihilator chests

function onUse(cid, item, frompos, item2, topos)

   	if item.uid == 9020 then
   		queststatus = getPlayerStorageValue(cid,9020)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Taijutsu Legs.")
   			doPlayerAddItem(cid,8868,1)
   			setPlayerStorageValue(cid,9020,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   		else
		return 0
   	end

   	return 1
end
