function onUse(cid, item, frompos, item2, topos)

			if getPlayerItemCount(cid, 2122) >= 1 and getPlayerItemCount(cid, 7449) >= 1 then

				local playerpos = getPlayerPosition(cid)

				local doorpos = {x = frompos.x, y = frompos.y, z = frompos.z, stackpos = 253}

				local doorpos1 = {x = frompos.x, y = frompos.y-1, z = frompos.z, stackpos = 253}

				local doorpos2 = {x = frompos.x, y = frompos.y+1, z = frompos.z, stackpos = 253}

				if playerpos.y == doorpos.y + 1 and playerpos.x == doorpos.x then

					doTeleportThing(cid, doorpos1)

					doSendMagicEffect(doorpos1, 12)

					doCreatureSetLookDir(cid, 0)

				elseif playerpos.x == doorpos.x - 1 and playerpos.y == doorpos.y then

					doMoveCreature(cid, 1)

				elseif playerpos.y == doorpos.y - 1 and playerpos.x == doorpos.x then

					doTeleportThing(cid, doorpos2)

					doSendMagicEffect(doorpos2, 12)

					doCreatureSetLookDir(cid, 2)

				elseif playerpos.y == doorpos.y and playerpos.x == doorpos.x + 1 then

					doMoveCreature(cid, 3)

				elseif playerpos.x == doorpos.x + 1 and playerpos.y == doorpos.y - 1 then

					doTeleportThing(cid, doorpos2)

					doSendMagicEffect(doorpos2, 12)

					doCreatureSetLookDir(cid, 2)

				elseif playerpos.x == doorpos.x - 1 and playerpos.y == doorpos.y - 1 then

					doTeleportThing(cid, doorpos2)

					doSendMagicEffect(doorpos2, 12)

					doCreatureSetLookDir(cid, 2)

				elseif playerpos.x == doorpos.x + 1 and playerpos.y == doorpos.y + 1 then

					doTeleportThing(cid, doorpos1)

					doSendMagicEffect(doorpos1, 12)

					doCreatureSetLookDir(cid, 0)

				elseif playerpos.x == doorpos.x - 1 and playerpos.y == doorpos.y + 1 then

					doTeleportThing(cid, doorpos1)

					doSendMagicEffect(doorpos1, 12)

					doCreatureSetLookDir(cid, 0)

				end

			else
					doPlayerSendTextMessage(cid, 25, "You cannot pass this door.")

			end

    return 1

end
