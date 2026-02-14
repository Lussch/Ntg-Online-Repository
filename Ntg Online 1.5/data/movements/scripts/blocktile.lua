function onStepIn(creature, item, position, fromPosition)
if creature:isPlayer() then
creature:teleportTo(fromPosition, false)
end
return true
end
