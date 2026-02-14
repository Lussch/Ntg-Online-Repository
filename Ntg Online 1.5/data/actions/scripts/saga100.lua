function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()

if player:getStorageValue(8000) == 100 and item.itemid == 2154 then
player:sendTextMessage(22, "You have learnt something special.")
position:sendMagicEffect(14)
player:setStorageValue(8000, 101)
item:remove(1)
player:addExperience(3000000)
end

return true
end