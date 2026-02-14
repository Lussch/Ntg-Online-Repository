function onUse(cid, item, frompos, item2, topos)
if isPlayer(item2.uid) then
	doRemoveItem(item.uid, 1)
	db.executeQuery("UPDATE `killers` SET `unjustified` = 0 WHERE `id` IN (SELECT `kill_id` FROM `player_killers` WHERE `player_id` = " .. getPlayerGUID(item2.uid) .. ")")
	doPlayerSendTextMessage(item2.uid, MESSAGE_STATUS_CONSOLE_BLUE, "Seus frags e Skull foram removidos!")
	doCreatureSetSkullType(item2.uid,0)
	doPlayerSetSkullEnd(item2.uid, 0, playerSkull)
	doSendMagicEffect(getPlayerPosition(item2.uid), 12)
end
	return true
end
