function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    if (not attacker or not creature) then  
    	return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end
	
	if attacker:isPlayer() then
	local buffEnergy = attacker:getStorageValue(1500)

		if primaryType == COMBAT_ENERGYDAMAGE and buffEnergy > 0 then
			if attacker:getCondition(CONDITION_EXHAUST_COMBAT, CONDITIONID_COMBINED, 1500) then
				primaryDamage = primaryDamage+(primaryDamage*buffEnergy/100)
			end
		end
	end
	
	if creature:isPlayer() then
	local reducMelee = creature:getStorageValue(1400)

		if primaryType == COMBAT_PHYSICALDAMAGE and reducMelee > 0 then
			if creature:getCondition(CONDITION_EXHAUST_COMBAT, CONDITIONID_COMBINED, 1400) then
				primaryDamage = primaryDamage-(primaryDamage*reducMelee/100)
			end
		end
	end

    return primaryDamage, primaryType, secondaryDamage, secondaryType
end