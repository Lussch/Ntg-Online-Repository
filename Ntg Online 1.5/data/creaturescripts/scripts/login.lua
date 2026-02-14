function onLogin(player)
    local loginStr = "Welcome to {" .. configManager.getString(configKeys.SERVER_NAME) .. "}!"
    if player:getLastLoginSaved() <= 0 then
		player:setStorageValue(1500, 0)
        loginStr = loginStr .. " Please choose your outfit."
        player:sendOutfitWindow()
    else
        if loginStr ~= "" then
            player:sendTextMessage(MESSAGE_STATUS_DEFAULT, loginStr)
        end
        loginStr = string.format("Your last visit was on {%s}.", os.date("%a %b %d %X %Y", player:getLastLoginSaved()))
    end
    player:sendTextMessage(MESSAGE_STATUS_DEFAULT, loginStr)

    -- Guild Leaders Highlight
    if configManager.getBoolean(configKeys.GUILD_LEADER_SQUARE) and player:getAccountType() < ACCOUNT_TYPE_GAMEMASTER then
        Game.guildLeaderSquare(player:getId())
    end

    -- XP Potion
    if player:getStorageValue(STORAGEVALUE_POTIONXP_ID) ~= -1 and player:getStorageValue(STORAGEVALUE_POTIONXP_TEMPO) <= os.time() then
        player:setStorageValue(STORAGEVALUE_POTIONXP_ID, -1)
        player:setStorageValue(STORAGEVALUE_POTIONXP_TEMPO, -1)
        player:sendCancelMessage("Your bonus experience time from the experience potion has ended!")
        player:getPosition():sendMagicEffect(CONST_ME_POFF)
    elseif player:getStorageValue(STORAGEVALUE_POTIONXP_ID) ~= -1 and player:getStorageValue(STORAGEVALUE_POTIONXP_TEMPO) > os.time() then
        local idPlayer = player:getId()
        addEvent(function()
            local player = Player(idPlayer)
            if player then
                player:setStorageValue(STORAGEVALUE_POTIONXP_ID, -1)
                player:setStorageValue(STORAGEVALUE_POTIONXP_TEMPO, -1)
                player:sendCancelMessage("Your bonus experience time from the experience potion has ended!")
                player:getPosition():sendMagicEffect(CONST_ME_POFF)
            end
        end, (player:getStorageValue(STORAGEVALUE_POTIONXP_TEMPO) - os.time()) * 1000)
    end

    -- Loot Potion
    if player:getStorageValue(STORAGEVALUE_LOOT_ID) ~= -1 and player:getStorageValue(STORAGEVALUE_LOOT_TEMPO) <= os.time() then
        player:setStorageValue(STORAGEVALUE_LOOT_ID, -1)
        player:setStorageValue(STORAGEVALUE_LOOT_TEMPO, -1)
        player:sendCancelMessage("Your bonus loot time from the potion has ended!")
        player:getPosition():sendMagicEffect(CONST_ME_POFF)
    elseif player:getStorageValue(STORAGEVALUE_LOOT_ID) ~= -1 and player:getStorageValue(STORAGEVALUE_LOOT_TEMPO) > os.time() then
        local idPlayer = player:getId()
        addEvent(function()
            local player = Player(idPlayer)
            if player then
                player:setStorageValue(STORAGEVALUE_LOOT_ID, -1)
                player:setStorageValue(STORAGEVALUE_LOOT_TEMPO, -1)
                player:sendCancelMessage("Your bonus loot time from the potion has ended!")
                player:getPosition():sendMagicEffect(CONST_ME_POFF)
            end
        end, (player:getStorageValue(STORAGEVALUE_LOOT_TEMPO) - os.time()) * 1000)
    end
	
	-- Revert vocation
	doRevertVocation(player, false)

    -- Events
    player:registerEvent("PlayerDeath")
    player:registerEvent("AnimationUp")
    player:registerEvent("DropLoot")
    player:registerEvent("Summonprotection")
    player:registerEvent("PvP")

	player:registerEvent("Combat_Balance")
	player:registerEvent("DeathSystem")
	player:registerEvent("DeathSystemWindow")

    return true
end
