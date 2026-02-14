function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
local player = Player(creature)

    if (not attacker or not creature) then  
    	return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

    if primaryType == COMBAT_HEALING then
    	return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

    if player:isPlayer() and player:getStorageValue(3482101) - os.time() > 0 then
        primaryDamage = 0
        secondaryDamage = 0
    end

    return primaryDamage, primaryType, secondaryDamage, secondaryType
end