-- annihilator chests

function onUse(cid, item, frompos, item2, topos)

   	if item.uid == 9010 then
   		queststatus = getPlayerStorageValue(cid,9009)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Kazekage Coat.")
   			doPlayerAddItem(cid,7434,1)
   			setPlayerStorageValue(cid,9009,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9011 then
   		queststatus = getPlayerStorageValue(cid,9009)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Kazekage Forehead.")
   			doPlayerAddItem(cid,7435,1)
   			setPlayerStorageValue(cid,9009,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9012 then
   		queststatus = getPlayerStorageValue(cid,9009)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Hokage Coat.")
   			doPlayerAddItem(cid,3969,1)
   			setPlayerStorageValue(cid,9009,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9013 then
		queststatus = getPlayerStorageValue(cid, 9009)
		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Hokage Forehead.")
   			doPlayerAddItem(cid,2658,1)
   			setPlayerStorageValue(cid,9009,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
	else
		return 0
   	end

   	return 1
end
