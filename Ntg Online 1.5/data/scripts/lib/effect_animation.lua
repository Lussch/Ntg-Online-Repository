-- Define function to handle aura effect start
function Spell:startEffectAnimation(player, auraEffect)
    local effect = player:getOutfit()
    effect.lookAura = auraEffect
    player:setOutfit(effect)
    -- print("Genki Dama effect START, aura id:", auraEffect)
end

-- Define function to handle aura effect stop
function Spell:stopEffectAnimation(player, targetPos)
    local effect = player:getOutfit()
    effect.lookAura = 0
    player:setOutfit(effect)
    -- print("Genki Dama effect STOP") 
    -- Send the distance effect of Genki Dama at the position of the target creature
    -- print("Dynamic Genki dama distance effect sent at position:", targetPos.x, targetPos.y, targetPos.z)
    player:getPosition():sendDistanceEffect(targetPos, 85)
    -- Apply damage to monsters around the player position
    -- Modular area range and damage already working for custom atribute spells
    applyDamageToMonstersAroundPosition(player, targetPos, 1, 10000, 1) -- Random values used to test on real spell min and max need to return from combat spell function.
end