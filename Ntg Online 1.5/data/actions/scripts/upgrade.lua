--- Perfect refine system by Mock the bear (MTB).
--- Email: [email]mock_otnet@hotmail.com[/email]
-- &a = weapon attack
-- &d = weapon defense
-- &s = shield defense
-- &p = armor defense
-- # = nivel do item
-- @ = max level
local gain = {
gainArmor='&p+(2)',loseArmor='&p-(2)',
gainShield='&s+(2)',loseShield='&s-(2)',
gainAttack='&a+(2)',loseAttack='&a-(2))',
gainDefense='&d+(2)',loseDefense='&d-(2))',
maxlvl = 10,
blocked_ids = {8881}
}

local normalchance = {
[0] = {success = 90, broken = 10},
[1] = {success = 90, broken = 10},
[2] = {success = 80, broken = 10},
[3] = {success = 70, broken = 10},
[4] = {success = 60, broken = 10},
[5] = {success = 50, broken = 10},
[6] = {success = 40, broken = 10},
[7] = {success = 30, broken = 10},
[8] = {success = 20, broken = 10},
[9] = {success = 10, broken = 10}
}

local superchance = {
[0] = {success = 70, broken = 5},
[1] = {success = 70, broken = 5},
[2] = {success = 70, broken = 5},
[3] = {success = 70, broken = 5},
[4] = {success = 70, broken = 5},
[5] = {success = 70, broken = 5},
[6] = {success = 70, broken = 5},
[7] = {success = 70, broken = 5},
[8] = {success = 70, broken = 5},
[9] = {success = 70, broken = 5}
}

local normalenchant = 2312
local superenchant = 2302

if not setItemName then
    function setItemName(uid,name)
		return doItemSetAttribute(uid,'name',name)
    end
    function setItemArmor(uid,name)
		return doItemSetAttribute(uid,'armor',name)
    end
	function setItemDefense(uid,name)
		return doItemSetAttribute(uid,'defense',name)
	end
	function setItemAttack(uid,name)
		return doItemSetAttribute(uid,'attack',name)
	end
	function getItemAttack(uid)
		return getItemAttribute(uid,'attack')
	end
	function getItemDefense(uid)
		return getItemAttribute(uid,'defense')
	end
function getItemArmor(uid)
   if type(uid) == 'number' then
      return getItemAttribute(uid,'armor')
   else
      return getItemInfo(uid.itemid).armor
   end
end
end

local function isArmor(uid) -- Function by Mock the bear.
    if (getItemInfo(uid.itemid).armor ~= 0) and (getItemWeaponType(uid.uid) == 0) then
		return true
	end
	return false
end
local function isWeapon(uid) -- Function by Mock the bear.
	uid = uid or 0
	local f = getItemWeaponType(uid)
	if f == 1 or f == 2 or f == 3 then
		return true
	end
	return false
end
local function isShield(uid) -- Function by Mock the bear.
	uid = uid or 0
	if getItemWeaponType(uid) == 4 then
		return true
	end
	return false
end
local function isBow(uid) -- Function by Mock the bear.
	uid = uid or 0
	if getItemWeaponType(uid) == 5 then
		return true
	end
	return false
end
local function getWeaponLevel(uid) -- Function by Mock the bear.
   uid = uid or 0
   local name = getItemName(uid.uid) or getItemInfo(uid.itemid).name or ''
   local lvl = string.match(name,'%s%+(%d+)%s*')
   return tonumber(lvl) or 0
end
local function doTransform(s,i) -- Function by Mock the bear.
    local c = string.gsub(s,'@',gain.maxlvl)
    local c = string.gsub(c,'&a',(getItemAttack(i.uid) ~= 0 and getItemAttack(i.uid) or getItemInfo(i.itemid).attack))
    local c = string.gsub(c,'&d',(getItemDefense(i.uid) ~= 0 and getItemDefense(i.uid) or getItemInfo(i.itemid).defense))
    local c = string.gsub(c,'&s',(getItemDefense(i.uid) ~= 0 and getItemDefense(i.uid) or getItemInfo(i.itemid).defense))
    local c = string.gsub(c,'&p',(getItemArmor(i.uid) ~= 0 and getItemArmor(i.uid) or getItemInfo(i.itemid).armor))
    local c = string.gsub(c,'#',getWeaponLevel(i))
    local q =  assert(loadstring('return '..c))
    return math.floor(assert(q()))
end
function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isCreature(itemEx.uid) == true then
	return doPlayerSendCancel(cid, "You can only use on items.")
	end
	
	local list = {}
	for i, tid in ipairs(getPlayersOnline()) do
		list[i] = tid
	end

        local level = getWeaponLevel(itemEx)
		local normal = normalchance[level]
		local super = superchance[level]

         if item.uid == 0 or item.itemid == 0 then return false end
		 toPosition.stackpos = 255
         if isInArray(gain.blocked_ids, itemEx.itemid)
          or (not getItemWeaponType(itemEx.uid) or getItemWeaponType(itemEx.uid) > 5)
           or (getItemWeaponType(itemEx.uid) == 0 and not isArmor(itemEx))
             or itemEx.itemid == 0 or itemEx.type > 1 or isItemStackable(itemEx.uid) then
                doPlayerSendCancel(cid, "You cant refine this item.")
                return TRUE
         end

		if ((item.itemid == normalenchant and not(normal)) or (item.itemid == superenchant and not(super))) and level > 0 then
		return doPlayerSendCancel(cid,"Your item is on max level, you can't upgrade it.")
		end
		
		--if item.itemid == normalenchant then
		--doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"Trying refine with "..normal.success.."% of sucess!")
		--elseif item.itemid == superenchant then
		--doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"Trying refine with "..super.success.."% of sucess!")
		--end
	
		--doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"Trying refine with "..normal.success.."% of sucess!")
        if (item.itemid == normalenchant and normal.success >= math.random(0,100) or item.itemid == superenchant and super.success >= math.random(0,100)) then
			local nm = getItemName(itemEx.uid)
			local slot = nm:match('(%[.+%])') or '' ---If you server use slot system dont change it ^^
			slot = slot~='' and ' '..slot or slot
            setItemName(itemEx.uid, getItemNameById(itemEx.itemid)..' +'..(level+1)..slot)
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"Your item has been upgrated to +"..(level+1)..slot..".")
            doSendMagicEffect(toPosition, 388)
            if isArmor(itemEx) then
				local get = doTransform(gain.gainArmor,itemEx)
				setItemArmor(itemEx.uid,get)
			elseif isBow(itemEx.uid) then
				setItemAttack(itemEx.uid, doTransform(gain.gainAttack,itemEx))
			elseif isWeapon(itemEx.uid) then
				setItemAttack(itemEx.uid, doTransform(gain.gainAttack,itemEx))
				setItemDefense(itemEx.uid, doTransform(gain.gainDefense,itemEx))
            elseif isShield(itemEx.uid) then
				setItemDefense(itemEx.uid, doTransform(gain.gainShield,itemEx))
			end
			if level+1 >= gain.maxlvl then
				for i = 1, #list do
					if getPlayerLanguage(list[i]) == 0 then
						doPlayerSendTextMessage(list[i], 21, ""..getCreatureName(cid).." upgraded "..getItemInfo(itemEx.itemid).name.." to +"..(level+1).."!")
					elseif getPlayerLanguage(list[i]) == 1 then
						doPlayerSendTextMessage(list[i], 21, ""..getCreatureName(cid).." upgraded "..getItemInfo(itemEx.itemid).name.." to +"..(level+1).."!")
					elseif getPlayerLanguage(list[i]) == 2 then
						doPlayerSendTextMessage(list[i], 21, ""..getCreatureName(cid).." aprimorou "..getItemInfo(itemEx.itemid).name.." para +"..(level+1).."!")
					end
				end
			end
        else
			if (item.itemid == normalenchant and normal.broken >= math.random(0,100) or item.itemid == superenchant and super.broken >= math.random(0,100)) then
			local nm = getItemName(itemEx.uid)
				doRemoveItem(itemEx.uid,1)
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"The upgrade failed and your item was destroyed.")
			else
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"The upgrade failed and your item was preserved.")
			end
			doSendMagicEffect(toPosition, 2)
        end
	doRemoveItem(item.uid,1)
	return true
end