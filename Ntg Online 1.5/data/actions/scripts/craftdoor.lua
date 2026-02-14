function getPlayersInArea(fromPos, toPos) -- Function made ??by Vodkart
local players = {}
    for _, pid in ipairs(getPlayersOnline()) do
        if isInRange(getPlayerPosition(pid), fromPos, toPos) then
            table.insert(players, pid)
        end
    end
    return players
end

function onUse(cid, item, frompos, item2, topos)

local from1,to1 = {x=1515, y=1434, z=6},{x=1525, y=1439, z=6} -- começo e final do mapa
local tele1 = {x = 1518, y = 1438, z = 6}
local tele2 = {x = 1518, y = 1440, z = 6}

local config = {
-- Config --
-- [ACTIONID] = {area = getPlayersInArea(AREA QUE IRA CHECAR (FROMPOS,TOPOS)), amountOfPlayers = QUANTIDADE QUE CABE}
[5000] = {area = getPlayersInArea({x = 1515, y = 1434, z = 6}, {x = 1525, y = 1439, z = 6}), amountOfPlayers = 1},
-- Config --
}

if getPlayerLevel(cid) < 50 then
doPlayerSendCancel(cid, 'Você precisa ter level 50 ou mais para entrar')
return true
end

if isInRange(getCreaturePosition(cid), from1, to1) then
doTeleportThing(cid, tele2, true)
doSendMagicEffect(tele2, 12)
doCreatureSetLookDir(cid, 2)
return true
end



    if config[item.actionid] then
        if #config[item.actionid].area < config[item.actionid].amountOfPlayers then
            doTeleportThing(cid, tele1, true)
			doSendMagicEffect(tele1, 12)
			doCreatureSetLookDir(cid, 0)
        else
            doPlayerSendCancel(cid, "The room already reached its limit "..config[item.actionid].amountOfPlayers.." player 's wait someone out .")
        end
    end
return true
end

function getPlayersInArea(fromPos, toPos) -- Function made ??by Vodkart
local players = {}
    for _, pid in ipairs(getPlayersOnline()) do
        if isInRange(getPlayerPosition(pid), fromPos, toPos) then
            table.insert(players, pid)
        end
    end
    return players
end
