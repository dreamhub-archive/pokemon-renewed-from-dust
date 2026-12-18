
mob/proc
	CalculateIVsStats(mob/M)
		//Re-Calculate IVs
		M.AtkIV = round(((M.Atk - 5) * 100 / M.Clonelevel) - 2 * M.AtkBase - round(M.AtkEV / 4))
		M.DefIV = round(((M.Def - 5) * 100 / M.Clonelevel) - 2 * M.DefBase - round(M.DefEV / 4))
		M.SpAtkIV = round(((M.SpAtk - 5) * 100 / M.Clonelevel) - 2 * M.SpAtkBase - round(M.SpAtkEV / 4))
		M.SpDefIV = round(((M.SpDef - 5) * 100 / M.Clonelevel) - 2 * M.SpDefBase - round(M.SpDefEV / 4))
		M.SpdIV = round(((M.Spd - 5) * 100 / M.Clonelevel) - 2 * M.SpdBase - round(M.SpdEV / 4))
		M.HpIV = round(((M.Hp2 - M.Clonelevel - 10) * 100 / M.Clonelevel) - (2 * M.HpBase) - round(M.HpEV / 4))
		//Makes sure its not a negative IV
		if(M.AtkIV <= 0)
			M.AtkIV = 0
		if(M.DefIV <= 0)
			M.DefIV = 0
		if(M.SpAtkIV <= 0)
			M.SpAtkIV = 0
		if(M.SpDefIV <= 0)
			M.SpDefIV = 0
		if(M.SpdIV <= 0)
			M.SpdIV = 0
		if(M.HpIV <= 0)
			M.HpIV = 0
		//Re-Calculate Stats with new IVs and Base Stats
		//Previous Hp
		var/HpM = M.Hp2
		//Calculate stats gain
		M.Hp2 = round(((M.HpIV + 2 * M.HpBase + round(M.HpEV / 4)) * M.Clonelevel / 100) + 10 + M.Clonelevel)
		M.Atk = round(((M.AtkIV + 2 * M.AtkBase + round(M.AtkEV / 4)) * M.Clonelevel / 100) +5)
		M.Def = round(((M.DefIV + 2 * M.DefBase + round(M.DefEV / 4)) * M.Clonelevel / 100) +5)
		M.SpAtk = round(((M.SpAtkIV + 2 * M.SpAtkBase + round(M.SpAtkEV / 4)) * M.Clonelevel / 100) +5)
		M.SpDef = round(((M.SpDefIV + 2 * M.SpDefBase + round(M.SpDefEV / 4)) * M.Clonelevel / 100) +5)
		M.Spd = round(((M.SpdIV + 2 * M.SpdBase + round(M.SpdEV / 4)) * M.Clonelevel / 100) +5)
		//Add Gained Hp
		var/AddHp = M.Hp2 - HpM
		M.Hp1 += AddHp

	LevelCheck2(mob/M)
		M.HpEV += src.OpHpEP
		M.AtkEV += src.OpAtkEP
		M.DefEV += src.OpDefEP
		M.SpdEV += src.OpSpdEP
		M.SpAtkEV += src.OpSpAtkEP
		M.SpDefEV += src.OpSpDefEP
		if(M.Exp >= M:Next)
			CheckAgain

			src.some1lvd = 1

			//Add a level
			M.Clonelevel += 1
			//delete exp from leveling
			M.Exp -= M.Next
			//Calculate needed exp for next level up
			M.Next = M.Clonelevel * M.Clonelevel * M.Clonelevel
			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)
			//Reset EVs
			M.HpEV = 0
			M.AtkEV = 0
			M.DefEV = 0
			M.SpAtkEV = 0
			M.SpDefEV = 0
			M.SpdEV = 0
			if(M.Exp >= M.Next)
				sleep(10)
				goto CheckAgain
			else
				src.PkmLvd["PkmLvd"] += "[M.PkmIis] Leveled to lv.[M.Clonelevel]! "