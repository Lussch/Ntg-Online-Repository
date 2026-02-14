function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()

-----------------------------------------------------------------------------------------------
if player:getStorageValue(8000) == 62 and player:getStorageValue(7062) <= 0 then
player:setStorageValue(7062, 1)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 5 more leafs.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7062) == 1 then
player:setStorageValue(7062, 2)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 4 more leafs.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7062) == 2 then
player:setStorageValue(7062, 3)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 3 more leafs.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7062) == 3 then
player:setStorageValue(7062, 4)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 2 more leafs.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7062) == 4 then
player:setStorageValue(7062, 5)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 1 more leafs.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7062) == 5 then
player:setStorageValue(7062, 6)
player:setStorageValue(8000, 63)
position:sendMagicEffect(3)
player:addExperience(750000)
player:sendTextMessage(22, "You have enough leafs.")
-----------------------------------------------------------------------------------------------
else
player:sendCancelMessage("You can't pick it now.")
-----------------------------------------------------------------------------------------------
end
return true
end
