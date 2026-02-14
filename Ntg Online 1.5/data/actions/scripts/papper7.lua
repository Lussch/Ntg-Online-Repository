function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()
player:addPremiumDays(7)
player:save()
doRemoveItem(item.uid, 1)
position:sendMagicEffect(13)
return true
end
