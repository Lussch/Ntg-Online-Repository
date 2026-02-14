function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local position = player:getPosition()

-----------------------------------------------------------------------------------------------
if player:getStorageValue(8000) == 78 and player:getStorageValue(6007) <= 0 then
player:setStorageValue(6007, 1)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 9 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 1 then
player:setStorageValue(6007, 2)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 8 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 2 then
player:setStorageValue(6007, 3)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 7 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 3 then
player:setStorageValue(6007, 4)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 6 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 4 then
player:setStorageValue(6007, 5)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 5 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 5 then
player:setStorageValue(6007, 6)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 4 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 6 then
player:setStorageValue(6007, 7)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 3 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 7 then
player:setStorageValue(6007, 8)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 2 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 8 then
player:setStorageValue(6007, 9)
position:sendMagicEffect(3)
player:sendCancelMessage("You need 1 more statues.")
-----------------------------------------------------------------------------------------------
elseif player:getStorageValue(6007) == 9 then
player:setStorageValue(6007, 10)
player:setStorageValue(8000, 79)
position:sendMagicEffect(3)
player:addExperience(1500000)
doPlayerSTextMessage(cid,22,"You have enough statues.")
-----------------------------------------------------------------------------------------------
else
player:sendCancelMessage("You can't pick it now.")
end
-----------------------------------------------------------------------------------------------
return true
end