function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local xp = 30000
local position = player:getPosition()

-----------------------------------------------------------------------------------------------
if player:getStorageValue(8000) == 13 and player:getStorageValue(7001) <= 0 then
player:setStorageValue(7001, 1)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 9 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 1 then
player:setStorageValue(7001, 2)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 8 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 2 then
player:setStorageValue(7001, 3)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 7 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 3 then
player:setStorageValue(7001, 4)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 6 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 4 then
player:setStorageValue(7001, 5)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 5 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 5 then
player:setStorageValue(7001, 6)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 4 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 6 then
player:setStorageValue(7001, 7)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 3 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 7 then
player:setStorageValue(7001, 8)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 2 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 8 then
player:setStorageValue(7001, 9)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 1 more trainings.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(7001) == 9 then
player:setStorageValue(7001, 10)
player:setStorageValue(8000, 14)
player:addExperience(xp)
position:sendMagicEffect(3)
player:sendCancelMessage("You have done enough training.")
-----------------------------------------------------------------------------------------------
else
player:sendCancelMessage("You have done enough training.")
end
-----------------------------------------------------------------------------------------------
return true
end
