-- Function called when a monster's corpse is looted
function Monster:onDropLoot(corpse)
    local mType = self:getType()

    -- Verifica se a taxa de loot está desativada
    if configManager.getNumber(configKeys.RATE_LOOT) == 0 then
        return
    end

    -- Obtém o jogador que possui o corpo
    local player = Player(corpse:getCorpseOwner())
    
    -- Verifica se o jogador existe e tem estamina suficiente
    if not player or player:getStamina() > 840 then
        local monsterLoot = mType:getLoot()

        -- Bônus de Sorte
        local percentLucky = 0
        if player:getStorageValue(STORAGEVALUE_LOOTBOOST_TIME) > os.time() then
            local lucky = player:getStorageValue(STORAGEVALUE_LOOTBOOST_RATE)
            if lucky > 0 then
                percentLucky = lucky
            end
        end

        -- Listas para itens com e sem bônus
        local bonusItems = {}
        local normalItems = {}

        -- Aplicar bônus de loot a cada item na tabela de loot
        for i = #monsterLoot, 1, -1 do
            local item = corpse:createLootItem(monsterLoot[i], percentLucky, normalItems, bonusItems)
            if not item then
                print(string.format('[Warning] DropLoot: Could not add loot item to corpse. [Monster: %s]', mType:getName()))
            end
        end

        -- Adicionar "nothing" se nenhuma lista tiver itens
        if #normalItems == 0 and #bonusItems == 0 then
            table.insert(normalItems, "nothing")
        end

        -- Notificar o jogador sobre o loot
        if player then
            local text = ("Loot of %s: %s"):format(mType:getNameDescription(), table.concat(normalItems, ", "))
			if #normalItems ~= 0 then
				text = text .. "."
			end
            if #bonusItems > 0 then
				if #normalItems ~= 0 then
					text = text .. " "
				end
                text = text .. "Lucky bonus: " .. table.concat(bonusItems, ", ") .. "."
            end
            local party = player:getParty()
            if party then
                party:broadcastPartyLoot(text)
            else
                player:sendTextMessage(MESSAGE_INFO_DESCR, text)
            end
        end
    else
        local text = ("Loot of %s: nothing (due to low stamina)."):format(mType:getNameDescription())
        local party = player:getParty()
        if party then
            party:broadcastPartyLoot(text)
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, text)
        end
    end

    -- Dispara o callback do evento ONDROPLOOT, se disponível
    if hasEventCallback(EVENT_CALLBACK_ONDROPLOOT) then
        EventCallback(EVENT_CALLBACK_ONDROPLOOT, self, corpse)
    end
end

-- Function called when a monster spawns
function Monster:onSpawn(position, startup, artificial)
    -- Trigger the ONSPAWN event callback if available
	if hasEventCallback(EVENT_CALLBACK_ONSPAWN) then
	return EventCallback(EVENT_CALLBACK_ONSPAWN, self, position, startup, artificial)
	end
	self:registerEvent("Summonprotection")
	self:registerEvent("Combat_Balance")
return true
end
