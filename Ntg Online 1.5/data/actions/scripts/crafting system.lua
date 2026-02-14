function onUse(cid, item, fromPosition, itemEx, toPosition)

	leverpos = {x = 1524, y = 1437, z = 6, stackpos=2}
	orepos1 = {x = 1524, y = 1437, z = 6, stackpos=255}
	lever = getThingfromPos(leverpos)
	ore = getThingfromPos(orepos1)
	rand = math.random(1,400)
if item.itemid == 1946 then
	doTransformItem(item.uid,item.itemid-1)
elseif item.itemid == 1945 then
	doTransformItem(item.uid,item.itemid+1)
	end

local alav = {x = 1524, y = 1437, z = 6}

local blue = {x = 1520, y = 1435, z = 6}
local green = {x = 1522, y = 1435, z = 6}
local red = {x = 1524, y = 1435, z = 6}

local final = {x = 1522, y = 1439, z = 6}



if getTileItemById(alav, 1945).uid > 0 then

--chakra pill
if getTileItemById(blue, 2149).uid > 0 and getTileItemById(red, 2270).uid > 0 and getTileItemById(green, 2146).uid > 0 then
	doCreateItem(7963, 1, final)
	doRemoveItem(getTileItemById(blue, 2149).uid, 1)
	doRemoveItem(getTileItemById(red, 2270).uid, 1)
	doRemoveItem(getTileItemById(green, 2146).uid, 1)

--health pill
elseif getTileItemById(blue, 2145).uid > 0 and getTileItemById(red, 2150).uid > 0 and getTileItemById(green, 2146).uid > 0 then
	doCreateItem(8306, 1, final)
	doRemoveItem(getTileItemById(blue, 2145).uid, 1)
	doRemoveItem(getTileItemById(red, 2150).uid, 1)
	doRemoveItem(getTileItemById(green, 2146).uid, 1)

--ultimate pill
elseif getTileItemById(blue, 7963).uid > 0 and getTileItemById(red, 8306).uid > 0 and getTileItemById(green, 7964).uid > 0 then
	doCreateItem(8305, 1, final)
	doRemoveItem(getTileItemById(blue, 7963).uid, 1)
	doRemoveItem(getTileItemById(red, 8306).uid, 1)
	doRemoveItem(getTileItemById(green, 7964).uid, 1)

--great pill
elseif getTileItemById(blue, 7963).uid > 0 and getTileItemById(red, 8306).uid > 0 then
	doCreateItem(7964, 1, final)
	doRemoveItem(getTileItemById(blue, 7963).uid, 1)
	doRemoveItem(getTileItemById(red, 8306).uid, 1)

--sanshoku ni ganyakus
elseif getTileItemById(blue, 8306).uid > 0 and getTileItemById(red, 2266).uid > 0 then
	doCreateItem(2267, 1, final)
	doRemoveItem(getTileItemById(blue, 8306).uid, 1)
	doRemoveItem(getTileItemById(red, 2266).uid, 1)

--sanshoku san ganyakus
elseif getTileItemById(blue, 7964).uid > 0 and getTileItemById(red, 2267).uid > 0 then
	doCreateItem(2272, 1, final)
	doRemoveItem(getTileItemById(blue, 7964).uid, 1)
	doRemoveItem(getTileItemById(red, 2267).uid, 1)

--sanshoku max ganyakus
elseif getTileItemById(blue, 8305).uid > 0 and getTileItemById(red, 2272).uid > 0 then
	doCreateItem(2268, 1, final)
	doRemoveItem(getTileItemById(blue, 8305).uid, 1)
	doRemoveItem(getTileItemById(red, 2272).uid, 1)

--adrenaline
elseif getTileItemById(blue, 8301).uid > 0 and getTileItemById(red, 2146).uid > 0 and getTileItemById(green, 2146).uid > 0 then
	doCreateItem(8302, 1, final)
	doRemoveItem(getTileItemById(blue, 8301).uid, 1)
	doRemoveItem(getTileItemById(red, 2146).uid, 1)
	doRemoveItem(getTileItemById(green, 2146).uid, 1)

--elite leaf forehead protector
elseif getTileItemById(blue, 8878).uid > 0 and getTileItemById(red, 7409).uid > 0 then
	doCreateItem(8876, 1, final)
	doRemoveItem(getTileItemById(blue, 8878).uid, 1)
	doRemoveItem(getTileItemById(red, 7409).uid, 1)

--elite sound forehead protector
elseif getTileItemById(blue, 8877).uid > 0 and getTileItemById(red, 7431).uid > 0 then
	doCreateItem(8871, 1, final)
	doRemoveItem(getTileItemById(blue, 8877).uid, 1)
	doRemoveItem(getTileItemById(red, 7431).uid, 1)

--uchiha bandana
elseif getTileItemById(blue, 2468).uid > 0 and getTileItemById(red, 2662).uid > 0 and getTileItemById(green, 8902).uid > 0 then
	doCreateItem(8882, 1, final)
	doRemoveItem(getTileItemById(blue, 2468).uid, 1)
	doRemoveItem(getTileItemById(red, 2662).uid, 1)
	doRemoveItem(getTileItemById(green, 8902).uid, 1)

--susano armor
elseif getTileItemById(blue, 7749).uid > 0 and getTileItemById(red, 2523).uid > 0 and getTileItemById(green, 8903).uid > 0 then
	doCreateItem(10166, 1, final)
	doRemoveItem(getTileItemById(blue, 7749).uid, 1)
	doRemoveItem(getTileItemById(red, 2523).uid, 1)
	doRemoveItem(getTileItemById(green, 8903).uid, 1)

--ultimate sannin coat
elseif getTileItemById(blue, 8906).uid > 0 and getTileItemById(red, 8891).uid > 0 and getTileItemById(green, 8903).uid > 0 then
	doCreateItem(8907, 1, final)
	doRemoveItem(getTileItemById(blue, 8906).uid, 1)
	doRemoveItem(getTileItemById(red, 8891).uid, 1)
	doRemoveItem(getTileItemById(green, 8903).uid, 1)

-- edo uchiha fighting armor
elseif getTileItemById(blue, 10166).uid > 0 and getTileItemById(red, 2523).uid > 0 and getTileItemById(green, 8907).uid > 0 then
	doCreateItem(8854, 1, final)
	doRemoveItem(getTileItemById(blue, 10166).uid, 1)
	doRemoveItem(getTileItemById(red, 2523).uid, 1)
	doRemoveItem(getTileItemById(green, 8907).uid, 1)

elseif getTileItemById(blue, 8873).uid > 0 and getTileItemById(red, 8901).uid > 0 and getTileItemById(green, 8904).uid > 0 then
	doCreateItem(10153, 1, final)
	doRemoveItem(getTileItemById(blue, 8873).uid, 1)
	doRemoveItem(getTileItemById(red, 8901).uid, 1)
	doRemoveItem(getTileItemById(green, 8904).uid, 1)

elseif getTileItemById(blue, 10153).uid > 0 and getTileItemById(red, 2426).uid > 0 and getTileItemById(green, 2436).uid > 0 then
	doCreateItem(7424, 1, final)
	doRemoveItem(getTileItemById(blue, 10153).uid, 1)
	doRemoveItem(getTileItemById(red, 2426).uid, 1)
	doRemoveItem(getTileItemById(green, 2436).uid, 1)

elseif getTileItemById(blue, 7746).uid > 0 and getTileItemById(red, 2187).uid > 0 and getTileItemById(green, 2461).uid > 0 then
	doCreateItem(10152, 1, final)
	doRemoveItem(getTileItemById(blue, 7746).uid, 1)
	doRemoveItem(getTileItemById(red, 2187).uid, 1)
	doRemoveItem(getTileItemById(green, 2461).uid, 1)

elseif getTileItemById(blue, 2189).uid > 0 and getTileItemById(red, 2165).uid > 0 and getTileItemById(green, 7857).uid > 0 then
	doCreateItem(7864, 1, final)
	doRemoveItem(getTileItemById(blue, 2189).uid, 1)
	doRemoveItem(getTileItemById(red, 2165).uid, 1)
	doRemoveItem(getTileItemById(green, 7857).uid, 1)

elseif getTileItemById(blue, 2510).uid > 0 and getTileItemById(red, 2407).uid > 0 and getTileItemById(green, 7861).uid > 0 then
	doCreateItem(7752, 1, final)
	doRemoveItem(getTileItemById(blue, 2510).uid, 1)
	doRemoveItem(getTileItemById(red, 2407).uid, 1)
	doRemoveItem(getTileItemById(green, 7861).uid, 1)

elseif getTileItemById(blue, 2440).uid > 0 and getTileItemById(red, 2165).uid > 0 and getTileItemById(green, 7861).uid > 0 then
	doCreateItem(7746, 1, final)
	doRemoveItem(getTileItemById(blue, 2440).uid, 1)
	doRemoveItem(getTileItemById(red, 2165).uid, 1)
	doRemoveItem(getTileItemById(green, 7861).uid, 1)

elseif getTileItemById(blue, 9811).uid > 0 and getTileItemById(red, 9810).uid > 0 then
	doCreateItem(9809, 1, final)
	doRemoveItem(getTileItemById(blue, 9811).uid, 1)
	doRemoveItem(getTileItemById(red, 9810).uid, 1)

elseif getTileItemById(blue, 7773).uid > 0 and getTileItemById(red, 7772).uid > 0 then
	doCreateItem(7771, 1, final)
	doRemoveItem(getTileItemById(blue, 7773).uid, 1)
	doRemoveItem(getTileItemById(red, 7772).uid, 1)

elseif getTileItemById(blue, 7776).uid > 0 and getTileItemById(red, 7775).uid > 0 then
	doCreateItem(7774, 1, final)
	doRemoveItem(getTileItemById(blue, 7776).uid, 1)
	doRemoveItem(getTileItemById(red, 7775).uid, 1)

elseif getTileItemById(blue, 9807).uid > 0 and getTileItemById(red, 9806).uid > 0 and getTileItemById(green, 9805).uid > 0 then
	doCreateItem(9808, 1, final)
	doRemoveItem(getTileItemById(blue, 9807).uid, 1)
	doRemoveItem(getTileItemById(red, 9806).uid, 1)
	doRemoveItem(getTileItemById(green, 9805).uid, 1)

elseif getTileItemById(blue, 10289).uid > 0 and getTileItemById(red, 10290).uid > 0 then
	doCreateItem(7879, 1, final)
	doRemoveItem(getTileItemById(blue, 10289).uid, 1)
	doRemoveItem(getTileItemById(red, 10290).uid, 1)

elseif getTileItemById(blue, 2191).uid > 0 and getTileItemById(red, 10291).uid > 0 then
	doCreateItem(2170, final)
	doRemoveItem(getTileItemById(blue, 2191).uid, 1)
	doRemoveItem(getTileItemById(red, 10291).uid, 1)

-----------------------------------------------------------------------------
else
	doPlayerSendTextMessage(cid,22,"You need right items to make crafting.")
end
end

return true
end
