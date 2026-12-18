mob/proc
	CreateGymPidgey10()
		new/obj/PkmFronts/Pidgey/One(src.client)
		new/obj/PkmFronts/Pidgey/Two(src.client)
		new/obj/PkmFronts/Pidgey/Three(src.client)
		new/obj/PkmFronts/Pidgey/Four(src.client)
		new/obj/PkmFronts/Pidgey/Five(src.client)
		new/obj/PkmFronts/Pidgey/Six(src.client)
		//Oponent Variables for battle
		src.OpHp1 = 29
		src.OpHp2 = 29
		src.OpAtk = 15
		src.OpDef = 14
		src.OpSpAtk = 13
		src.OpSpDef = 13
		src.OpSpd = 17
		//Effort Point Values
		src.OpAtkEP = 0
		src.OpDefEP = 0
		src.OpSpAtkEP = 0
		src.OpSpDefEP = 0
		src.OpSpdEP = 1
		src.OpHpEP = 0
		src.OpAtk1pp = 35
		src.OpAtk2pp = 35
		src.OpAtk3pp = 0
		src.OpAtk4pp = 0
		//oponent level
		src.OpLevel = 10
		src.OType1 = "Normal"
		src.OType2 = "Flying"

		src.OpName = "Pidgey"
		src.OpLevelT = "10"
		if(src.FirstOpOut == 0)
			src.DeleteLastPkmTxt()
			src.DisplayOpScreenName(copytext(src.OpName,1),230)
			src.DisplayOpLevel(copytext(src.OpLevelT,1),233)
			src.UpdateMeeters()
			src.screenmessage = "[src.TrainerOpName] sent out Pidgey!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.FirstOpOut == 1)
			src.FirstOpOut = 0
			src.CreateSelf()
	CreateGymSpearow12()
		new/obj/PkmFronts/Spear/One(src.client)
		new/obj/PkmFronts/Spear/Two(src.client)
		new/obj/PkmFronts/Spear/Three(src.client)
		new/obj/PkmFronts/Spear/Four(src.client)
		//Oponent Variables for battle
		src.OpHp1 = 32
		src.OpHp2 = 32
		src.OpAtk = 20
		src.OpDef = 13
		src.OpSpAtk = 13
		src.OpSpDef = 13
		src.OpSpd = 22
		//Effort Point Values
		src.OpAtkEP = 0
		src.OpDefEP = 0
		src.OpSpAtkEP = 0
		src.OpSpDefEP = 0
		src.OpSpdEP = 1
		src.OpHpEP = 0
		src.OpAtk1pp = 35
		src.OpAtk2pp = 40
		src.OpAtk3pp = 0
		src.OpAtk4pp = 0
		//oponent level
		src.OpLevel = 12
		src.OType1 = "Normal"
		src.OType2 = "Flying"

		src.OpName = "Spearow"
		src.OpLevelT = "12"
		if(src.FirstOpOut == 0)
			src.DeleteLastPkmTxt()
			src.DisplayOpScreenName(copytext(src.OpName,1),230)
			src.DisplayOpLevel(copytext(src.OpLevelT,1),233)
			src.UpdateMeeters()
			src.screenmessage = "[src.TrainerOpName] sent out Spearow!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.FirstOpOut == 1)
			src.FirstOpOut = 0
			src.CreateSelf()
	CreateGymSandshrew9()
		new/obj/PkmFronts/Sand/One(src.client)
		new/obj/PkmFronts/Sand/Two(src.client)
		new/obj/PkmFronts/Sand/Three(src.client)
		new/obj/PkmFronts/Sand/Four(src.client)
		//Oponent Variables for battle
		src.OpHp1 = 29
		src.OpHp2 = 29
		src.OpAtk = 19
		src.OpDef = 21
		src.OpSpAtk = 9
		src.OpSpDef = 11
		src.OpSpd = 13
		//Effort Point Values
		src.OpAtkEP = 0
		src.OpDefEP = 1
		src.OpSpAtkEP = 0
		src.OpSpDefEP = 0
		src.OpSpdEP = 0
		src.OpHpEP = 0
		src.OpAtk1pp = 35
		src.OpAtk2pp = 40
		src.OpAtk3pp = 0
		src.OpAtk4pp = 0
		//oponent level
		src.OpLevel = 9
		src.OType1 = "Ground"
		src.OType2 = ""

		src.OpName = "Sandshrew"
		src.OpLevelT = "9"
		if(src.FirstOpOut == 0)
			src.DeleteLastPkmTxt()
			src.DisplayOpScreenName(copytext(src.OpName,1),230)
			src.DisplayOpLevel(copytext(src.OpLevelT,1),233)
			src.UpdateMeeters()
			src.screenmessage = "[src.TrainerOpName] sent out Sandshrew!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.FirstOpOut == 1)
			src.FirstOpOut = 0
			src.CreateSelf()
	CreateGymSpearow7()
		new/obj/PkmFronts/Spear/One(src.client)
		new/obj/PkmFronts/Spear/Two(src.client)
		new/obj/PkmFronts/Spear/Three(src.client)
		new/obj/PkmFronts/Spear/Four(src.client)
		//Oponent Variables for battle
		src.OpHp1 = 23
		src.OpHp2 = 23
		src.OpAtk = 14
		src.OpDef = 10
		src.OpSpAtk = 10
		src.OpSpDef = 10
		src.OpSpd = 15
		//Effort Point Values
		src.OpAtkEP = 0
		src.OpDefEP = 0
		src.OpSpAtkEP = 0
		src.OpSpDefEP = 0
		src.OpSpdEP = 1
		src.OpHpEP = 0
		src.OpAtk1pp = 35
		src.OpAtk2pp = 40
		src.OpAtk3pp = 0
		src.OpAtk4pp = 0
		//oponent level
		src.OpLevel = 7
		src.OType1 = "Normal"
		src.OType2 = "Flying"

		src.OpName = "Spearow"
		src.OpLevelT = "7"
		if(src.FirstOpOut == 0)
			src.DeleteLastPkmTxt()
			src.DisplayOpScreenName(copytext(src.OpName,1),230)
			src.DisplayOpLevel(copytext(src.OpLevelT,1),233)
			src.UpdateMeeters()
			src.screenmessage = "[src.TrainerOpName] sent out Spearow!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.FirstOpOut == 1)
			src.FirstOpOut = 0
			src.CreateSelf()