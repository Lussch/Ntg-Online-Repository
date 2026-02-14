function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if fromPosition.x ~= CONTAINER_POSITION then
        fromPosition:sendMagicEffect(9)
    else
        local position = player:getPosition()
        position:sendMagicEffect(CONST_ME_HITBYFIRE)
        position:sendMagicEffect(9)
        player:say("Ouch! Instead, place it on the ground next time.", TALKTYPE_MONSTER_SAY)
        player:addHealth(-10)
    end

    item:remove()
    return true
end
