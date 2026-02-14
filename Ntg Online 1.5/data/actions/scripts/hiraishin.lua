local config = {
percent = 35, --- porcentagem do chakra que perde
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
local pos = player:getPosition()
local getvoc = player:getVocation()
local voc = getvoc:getId()
local position1 = Position(pos.x+1, pos.y+1, pos.z)
local position2 = Position(toPosition.x+1, toPosition.y+1, toPosition.z)
local chakrapercent = math.ceil(player:getMaxMana() * (config.percent)/100)
local vocs = {123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 558, 559, 397, 398, 399, 400, 401, 402 ,403 ,404, 405, 406, 407, 594, 595, 999}

if(not(isInArray(vocs, voc))) then
player:sendCancelMessage("Você não pode usar hiraishin.")
return true
end

if player:getMana() < chakrapercent then
player:sendCancelMessage("Você não tem chakra suficiente.")
return true
end

if target:hasProperty(CONST_PROP_BLOCKSOLID) or target:hasProperty(CONST_PROP_BLOCKPROJECTILE) then
player:sendCancelMessage("You cannot use hiraishin there.")
return true
end

if not(player:getPathTo(toPosition)) then
player:sendCancelMessage("You cannot use hiraishin there.")
return true
end

if Tile(pos):hasFlag(TILESTATE_PROTECTIONZONE) or Tile(toPosition):hasFlag(TILESTATE_PROTECTIONZONE) then
player:sendCancelMessage("You cannot use this here.")
return true
end

if Tile(pos):hasFlag(TILESTATE_PVPZONE) or Tile(toPosition):hasFlag(TILESTATE_PVPZONE) then
player:sendCancelMessage("You cannot use this here.")
return true
end

if Tile(pos):hasFlag(TILESTATE_NOPVPZONE) or Tile(toPosition):hasFlag(TILESTATE_NOPVPZONE) then
player:sendCancelMessage("You cannot use this here.")
return true
end

if Tile(pos):hasFlag(TILESTATE_NOLOGOUT) or Tile(toPosition):hasFlag(TILESTATE_NOLOGOUT) then
player:sendCancelMessage("You cannot use this here.")
return true
end

position1:sendMagicEffect(83)
position2:sendMagicEffect(83)
doSendDistanceShoot(pos, toPosition, 47)
player:teleportTo(toPosition, false)
player:addMana(-chakrapercent, 1)

return true
end