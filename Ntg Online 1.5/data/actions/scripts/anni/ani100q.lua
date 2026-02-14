-- annihilator chests

function onUse(cid, item, frompos, item2, topos)

   	if item.uid == 9005 then
   		queststatus = getPlayerStorageValue(cid,9005)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Naruto Kyuubi Jacket.")
   			doPlayerAddItem(cid,7407,1)
   			setPlayerStorageValue(cid,9005,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9006 then
   		queststatus = getPlayerStorageValue(cid,9005)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Naruto Kyuubi Legs.")
   			doPlayerAddItem(cid,7406,1)
   			setPlayerStorageValue(cid,9005,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9007 then
   		queststatus = getPlayerStorageValue(cid,9005)
   		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Sasuke Shirt.")
   			doPlayerAddItem(cid,3968,1)
   			setPlayerStorageValue(cid,9005,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
   	elseif item.uid == 9008 then
		queststatus = getPlayerStorageValue(cid, 9005)
		if queststatus == -1 then
   			doPlayerSendTextMessage(cid,22,"You have found a Sasuke Legrobe.")
   			doPlayerAddItem(cid,7389,1)
   			setPlayerStorageValue(cid,9005,1)
   		else
   			doPlayerSendTextMessage(cid,22,"It is empty.")
   		end
	else
		return 0
   	end

   	return 1
end
