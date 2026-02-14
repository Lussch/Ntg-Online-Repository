local config = {
    storageid = 2120011,
    cooldown = 5,
    groupcd = 3,
}

function onCastSpell(creature, variant)
    local player = Player(creature)
    local playerpos = player:getPosition()
    local position = Position(playerpos.x, playerpos.y, playerpos.z)
    local group = player:getGroup()
    
    if player and group:getId() <= config.groupcd then
        if os.time() - player:getStorageValue(config.storageid) >= config.cooldown then
            player:setStorageValue(config.storageid, os.time())
        else
            player:sendCancelMessage("Your skill is in cooldown, you must wait " .. math.ceil(config.cooldown - (os.time() - player:getStorageValue(config.storageid))) .. " seconds.")
            position:sendMagicEffect(3)
            return false
        end
    end
    
    local summons = player:getSummons()
    
    if #summons >= 3 then
        player:sendCancelMessage("You cannot have more bunshins.")
        return false
    end

    local outfit = player:getOutfit()
    local health = player:getHealth()
    local maxHealth = player:getMaxHealth()
    local speed = player:getSpeed()
    local createpos = {x = 1, y = 1, z = 11}
    
    for i = 1, 2 do
        local monster = Game.createMonster("Kage Bunshin", createpos)

        if monster then
            player:addSummon(monster)
            position:sendMagicEffect(55)
            monster:rename("".. player:getName() .."", "a ".. player:getName() .."")
            monster:setMaxHealth(maxHealth / 2)
            monster:addHealth(maxHealth / 2)
            monster:changeSpeed(speed / 2)
            monster:setOutfit(outfit)
            monster:teleportTo(playerpos, false)
        else
            player:sendCancelMessage("There is not enough room.")
            position:sendMagicEffect(CONST_ME_POFF)
        end
    end

    return true
end
