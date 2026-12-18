mob/proc
	CreateTrainerBulbasaur3()
		new/obj/PkmFronts/Bulba/One(src.client)
		new/obj/PkmFronts/Bulba/Two(src.client)
		new/obj/PkmFronts/Bulba/Three(src.client)
		new/obj/PkmFronts/Bulba/Four(src.client)
		//Oponent Variables for battle
		src.OpHp1 = 15
		src.OpHp2 = 15
		src.OpAtk = 7
		src.OpDef = 7
		src.OpSpAtk = 8
		src.OpSpDef = 8
		src.OpSpd = 7
		//Effort Point Values
		src.OpAtkEP = 0
		src.OpDefEP = 0
		src.OpSpAtkEP = 1
		src.OpSpDefEP = 0
		src.OpSpdEP = 0
		src.OpHpEP = 0
		//IVs (Individual Values)
		src.OpAtkIV = 0
		src.OpDefIV = 0
		src.OpSpAtkIV = 1
		src.OpSpDefIV = 1
		src.OpSpdIV = 4
		src.OpHpIV = 4
		//Base Stat Values
		src.OpHpBase = 45
		src.OpAtkBase = 49
		src.OpDefBase = 49
		src.OpSpAtkBase = 65
		src.OpSpDefBase = 65
		src.OpSpdBase = 45
		src.OpAtk1pp = 35
		src.OpAtk2pp = 40
		src.OpAtk3pp = 0
		src.OpAtk4pp = 0
		//oponent level
		src.OpLevel = 3
		src.OType1 = "Grass"
		src.OType2 = "Poison"

		src.OpName = "Bulbasaur"
		src.OpLevelT = "3"
		if(src.FirstOpOut == 0)
			src.DeleteLastPkmTxt()
			src.DisplayOpScreenName(copytext(src.OpName,1),230)
			src.DisplayOpLevel(copytext(src.OpLevelT,1),233)
			src.UpdateMeeters()
			src.screenmessage = "[src.TrainerOpName] sent out Bulbasaur!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.FirstOpOut == 1)
			src.FirstOpOut = 0
			src.CreateSelf()
	CreateTrainerCharmander3()
		new/obj/PkmFronts/Char/One(src.client)
		new/obj/PkmFronts/Char/Two(src.client)
		new/obj/PkmFronts/Char/Three(src.client)
		new/obj/PkmFronts/Char/Four(src.client)
		//Oponent Variables for battle
		src.OpHp1 = 15
		src.OpHp2 = 15
		src.OpAtk = 8
		src.OpDef = 7
		src.OpSpAtk = 8
		src.OpSpDef = 8
		src.OpSpd = 9
		//Effort Values
		src.OpHighestEV = "SpAtk"
		src.OpAtk1pp = 35
		src.OpAtk2pp = 40
		src.OpAtk3pp = 0
		src.OpAtk4pp = 0
		//Effort Point Values
		src.OpAtkEP = 0
		src.OpDefEP = 0
		src.OpSpAtkEP = 0
		src.OpSpDefEP = 0
		src.OpSpdEP = 1
		src.OpHpEP = 0
		//IVs (Individual Values)
		src.OpAtkIV = 14
		src.OpDefIV = 22
		src.OpSpAtkIV = 22
		src.OpSpDefIV = 15
		src.OpSpdIV = 17
		src.OpHpIV = 10
		//Base Stat Values
		src.OpHpBase = 39
		src.OpAtkBase = 52
		src.OpDefBase = 43
		src.OpSpAtkBase = 60
		src.OpSpDefBase = 50
		src.OpSpdBase = 65
		//oponent level
		src.OpLevel = 3

		src.OType1 = "Fire"


		src.OpName = "Charmander"
		src.OpLevelT = "3"

		if(src.FirstOpOut == 0)
			src.DeleteLastPkmTxt()
			src.DisplayOpScreenName(copytext(src.OpName,1),230)
			src.DisplayOpLevel(copytext(src.OpLevelT,1),233)
			src.UpdateMeeters()
			src.screenmessage = "[src.TrainerOpName] sent out Charmander!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.FirstOpOut == 1)
			src.CreateSelf()
	CreateTrainerSquirtle5()
		new/obj/PkmFronts/Squirt/One(src.client)
		new/obj/PkmFronts/Squirt/Two(src.client)
		new/obj/PkmFronts/Squirt/Three(src.client)
		new/obj/PkmFronts/Squirt/Four(src.client)
		new/obj/PkmFronts/Squirt/Five(src.client)
		//Oponent Variables for battle
		src.OpHp1 = 19
		src.OpHp2 = 19
		src.OpAtk = 9
		src.OpDef = 11
		src.OpSpAtk = 10
		src.OpSpDef = 11
		src.OpSpd = 9
		//Effort Values
		src.OpHighestEV = "Def"
		//Effort Point Values
		src.OpAtkEP = 0
		src.OpDefEP = 1
		src.OpSpAtkEP = 0
		src.OpSpDefEP = 0
		src.OpSpdEP = 0
		src.OpHpEP = 0
		src.OpAtk1pp = 35
		src.OpAtk2pp = 30
		src.OpAtk3pp = 0
		src.OpAtk4pp = 0
		//Base Stat Values
		src.OpHpBase = 44
		src.OpAtkBase = 48
		src.OpDefBase = 65
		src.OpSpAtkBase = 50
		src.OpSpDefBase = 64
		src.OpSpdBase = 43
		//oponent level
		src.OpLevel = 5
		src.OType1 = "Water"

		src.OpName = "Squirtle"
		src.OpLevelT = "5"
		if(src.FirstOpOut == 0)
			src.DeleteLastPkmTxt()
			src.DisplayOpScreenName(copytext(src.OpName,1),230)
			src.DisplayOpLevel(copytext(src.OpLevelT,1),233)
			src.screenmessage = "[src.TrainerOpName] sent out Squirtle!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.UpdateMeeters()
			src.CanPreform = 1
		if(src.FirstOpOut == 1)
			src.CreateSelf()
