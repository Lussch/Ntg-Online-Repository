-- annihilator chests

function onUse(cid, item, frompos, item2, topos)

   	if item.uid == 9015 then
   		queststatus = getPlayerStorageValue(cid,9014)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Sage Coat.")
   			doPlayerAddItem(cid,7464,1)
   			setPlayerStorageValue(cid,9014,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9016 then
   		queststatus = getPlayerStorageValue(cid,9014)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Gaara Coat.")
   			doPlayerAddItem(cid,8865,1)
   			setPlayerStorageValue(cid,9014,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9017 then
   		queststatus = getPlayerStorageValue(cid,9014)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Yondaime COat.")
   			doPlayerAddItem(cid,7408,1)
   			setPlayerStorageValue(cid,9014,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9018 then
		queststatus = getPlayerStorageValue(cid, 9014)
		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Madara Mask.")
   			doPlayerAddItem(cid,8855,1)
   			setPlayerStorageValue(cid,9014,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
	else
		return 0
   	end

   	return 1
end
