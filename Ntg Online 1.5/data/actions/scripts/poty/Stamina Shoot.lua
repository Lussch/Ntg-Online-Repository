function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()
player:addSoul(50)
item:remove(1)
position:sendMagicEffect(14)
return true
end
