function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)

    if (not attacker or not creature) then  
    	return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

    if primaryType == COMBAT_HEALING then
    	return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

    if (creature:isMonster() and attacker:isMonster()) and (creature:getMaster() == attacker:getMaster()) then
	local pos = creature:getPosition()
        primaryDamage = 0
        secondaryDamage = 0
    end

    if (creature:isMonster() and attacker:isPlayer()) and (creature:getMaster() == attacker) then
	local pos = creature:getPosition()
        primaryDamage = 0
        secondaryDamage = 0
    end

    if (attacker:isMonster() and creature:isPlayer()) and (attacker:getMaster() == creature) then
	local pos = creature:getPosition()
        primaryDamage = 0
        secondaryDamage = 0
    end

    return primaryDamage, primaryType, secondaryDamage, secondaryType
end