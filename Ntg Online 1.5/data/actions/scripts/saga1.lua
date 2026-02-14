function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()

if player:getStorageValue(8000) == 2 and item.itemid == 2688 then
player:sendTextMessage(22, "You have learnt something special.")
position:sendMagicEffect(14)
player:setStorageValue(8000, 3)
player:addExperience(1500)
end

return true
end
