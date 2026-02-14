local s = {5618,5619,5617}
function onStepIn(creature, item, position, fromPosition)
local player = Player(creature)
local pos = player:getPosition()
k = player:getStorageValue(s[2]) - os.time()
if k <= 0 then
t = loadstring(player:getStorageValue(s[1]))()
local position1 = Position(t.x+1, t.y+1, t.z)
player:teleportTo(t, false)
position1:sendMagicEffect(88)
player:setStorageValue(s[3], -1)
else
player:sendTextMessage(19, "Wait "..k.." seconds.")
end
return true
end