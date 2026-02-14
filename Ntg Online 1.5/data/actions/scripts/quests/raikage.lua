function onUse(cid, item, frompos, item2, topos)

mwallpos = {x=1802, y=1892, z=10, stackpos=1} -- pozycja pierwszej sciany
mwall1pos = {x=1802, y=1892, z=10, stackpos=1} -- pozycja drugiej sciany
getpiece1 = getThingfromPos(mwall1pos)
if item.uid == 6000 and item.itemid == 1945 and getpiece1.itemid == 3766 then
doRemoveItem(getpiece1.uid,1)
potwor1pos = {x=184, y=82, z=8} -- pozycja pierwszego potworka
potwor2pos = {x=187, y=82, z=8} -- pozycja drugiego potworka
potwor3pos = {x=184, y=86, z=8} -- pozycja trzeciego potworka
potwor4pos = {x=187, y=86, z=8} -- pozycja czwartego potworka
doSummonCreature("Itachi Imitation", potwor1pos) -- nazwa pierwszego potworka
doSummonCreature("Kisame Imitation", potwor2pos) -- nazwa drugiego potworka
doSummonCreature("Deidara Imitation", potwor3pos) -- nazwa trzeciego potworka
doSummonCreature("Sasori Imitation", potwor4pos) -- nazwa czwartego potworka
doTransformItem(item.uid,item.itemid+1)
elseif item.uid == 6000 and item.itemid == 1946 then
doCreateItem(3766,1,mwallpos)
doTransformItem(item.uid,item.itemid-1)
else
doPlayerSendTextMessage(cid,22,"Sorry, not possible.")
end
return 1
end
