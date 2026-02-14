local cfg = {
["Naruto"] = {roupa = 180},
["Sasuke"] = {roupa = 181},
["Kiba"] = {roupa = 182},
["Lee"] = {roupa = 183},
["Gaara"] = {roupa = 184},
["Sakura"] = {roupa = 185},
["Neji"] = {roupa = 186},
["Itachi"] = {roupa = 286},
["Kakashi"] = {roupa = 290},
["Tenten"] = {roupa = 394},
["Hinata"] = {roupa = 395},
["Chouji"] = {roupa = 436},
["Shino"] = {roupa = 437},
["Shikamaru"] = {roupa = 438},
["Sai"] = {roupa = 451},
["Yamato"] = {roupa = 471},
["Obito"] = {roupa = 527},
["Hidan"] = {roupa = 571},
["Kankuro"] = {roupa = 664},
["Ino"] = {roupa = 668},
["Temari"] = {roupa = 674},
["Minato"] = {roupa = 711},
["Bee"] = {roupa = 713},
["Kisame"] = {roupa = 723},
["Madara"] = {roupa = 724},
["Hashirama"] = {roupa = 762},
["Tsunade"] = {roupa = 763},
["Kakuzu"] = {roupa = 771},
["Deidara"] = {roupa = 781},
["Kabuto"] = {roupa = 796},
["Jiraya"] = {roupa = 797},
["Tobirama"] = {roupa = 798},
["Orochimaru"] = {roupa = 799},
["Nagato"] = {roupa = 868},
["Konan"] = {roupa = 869},

["Rikudou Sennin"] = {roupa = 365},
}

function onStepIn(creature, item, position, fromPosition)
	if creature:isPlayer() then
		local player = Player(creature)
		local getVoc = player:getVocation()
		local voc = getVoc:getName()
		local config = cfg[voc]

		if config then
			doSetCreatureOutfit(player, {lookType = config.roupa}, -1)
		end
	end

return true
end

function onStepOut(creature, item, position, fromPosition)
	local player = Player(creature)

	if creature:isPlayer() then
		doRemoveCondition(player, CONDITION_OUTFIT)
	end

return true
end
