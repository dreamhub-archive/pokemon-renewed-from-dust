mob/var/PVPEROp

mob/proc
	BattlePVP()
		if(src.Slot1 == 1 && src.Slot1:Hp1 >= 1)
			src.PkmCanBtlnum += 1
		if(src.Slot2 == 1 && src.Slot2:Hp1 >= 1)
			src.PkmCanBtlnum += 1
		if(src.Slot3 == 1 && src.Slot3:Hp1 >= 1)
			src.PkmCanBtlnum += 1
		if(src.Slot4 == 1 && src.Slot4:Hp1 >= 1)
			src.PkmCanBtlnum += 1
		if(src.Slot5 == 1 && src.Slot5:Hp1 >= 1)
			src.PkmCanBtlnum += 1
		if(src.Slot6 == 1 && src.Slot6:Hp1 >= 1)
			src.PkmCanBtlnum += 1
		if(src.Slot1Use == 1)
			src.Slot1:WasInBattle = 1
			src.CloneIam = src.Slot1
		if(src.Slot2Use == 1)
			src.Slot2:WasInBattle = 1
			src.CloneIam = src.Slot2
		if(src.Slot3Use == 1)
			src.Slot3:WasInBattle = 1
			src.CloneIam = src.Slot3
		if(src.Slot4Use == 1)
			src.Slot4:WasInBattle = 1
			src.CloneIam = src.Slot4
		if(src.Slot5Use == 1)
			src.Slot5:WasInBattle = 1
			src.CloneIam = src.Slot5
		if(src.Slot6Use == 1)
			src.Slot6:WasInBattle = 1
			src.CloneIam = src.Slot6
		src.PkmCanBtlnum = 1
		src.PkmCanBtlnum = src.AlivePkm
		src.CloneIam:WasInBattle = 1
		src.PkmThatBattled = 1
		//Value for loading to bring player back if logged out while in battle
		src.BtlLogout = 1
		//Value to say attacking is ok
		//Makes the players mob invisible
		src.invisibility = 101
		//Freezes the Player so they cant move
		src.frozen = 1
		//density is set to 0 to make sure others can pass by them on the actual map
		src.density = 0
		src << sound('PVPBattle.mid',1, channel = 1)
		//A proc to build up the battle field
		src.CreatePVPBattleScene()
	CreatePVPBattleScene()
		//Adds black exterior
		new/obj/BattleScenes/BlackOutside/One(src.client)
		new/obj/BattleScenes/BlackOutside/Two(src.client)
		new/obj/BattleScenes/BlackOutside/Three(src.client)
		new/obj/BattleScenes/BlackOutside/Four(src.client)
		new/obj/BattleScenes/BlackOutside/Five(src.client)
		new/obj/BattleScenes/BlackOutside/Six(src.client)
		new/obj/BattleScenes/BlackOutside/Seven(src.client)
		new/obj/BattleScenes/BlackOutside/Eight(src.client)
		new/obj/BattleScenes/BlackOutside/Nine(src.client)
		new/obj/BattleScenes/BlackOutside/Ten(src.client)
		new/obj/BattleScenes/BlackOutside/Eleven(src.client)
		new/obj/BattleScenes/BlackOutside/Twelve(src.client)
		new/obj/BattleScenes/BlackOutside/Thirteen(src.client)
		new/obj/BattleScenes/BlackOutside/Fourteen(src.client)
		new/obj/BattleScenes/BlackOutside/Fifteen(src.client)
		new/obj/BattleScenes/BlackOutside/Sixteen(src.client)
		new/obj/BattleScenes/BlackOutside/Seventeen(src.client)
		new/obj/BattleScenes/BlackOutside/Eighteen(src.client)
		new/obj/BattleScenes/BlackOutside/Nineteen(src.client)
		new/obj/BattleScenes/BlackOutside/Twenty(src.client)
		new/obj/BattleScenes/BlackOutside/Twentyone(src.client)
		new/obj/BattleScenes/BlackOutside/Twentytwo(src.client)
		new/obj/BattleScenes/BlackOutside/Twentythree(src.client)
		new/obj/BattleScenes/BlackOutside/Twentyfour(src.client)
		new/obj/BattleScenes/BlackOutside/Twentyfive(src.client)
		new/obj/BattleScenes/BlackOutside/Twentysix(src.client)
		new/obj/BattleScenes/BlackOutside/Twentyseven(src.client)
		new/obj/BattleScenes/BlackOutside/Twentyeight(src.client)
		new/obj/BattleScenes/BlackOutside/Twentynine(src.client)
		new/obj/BattleScenes/BlackOutside/Thirty(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtyone(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtytwo(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtythree(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtyfour(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtyfive(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtysix(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtyseven(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtyeight(src.client)
		new/obj/BattleScenes/BlackOutside/Thirtynine(src.client)
		new/obj/BattleScenes/BlackOutside/Fourty(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtyone(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtytwo(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtythree(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtyfour(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtyfive(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtysix(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtyseven(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtyeight(src.client)
		new/obj/BattleScenes/BlackOutside/Fourtynine(src.client)
		new/obj/BattleScenes/BlackOutside/Fifty(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftyone(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftytwo(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftythree(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftyfour(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftyfive(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftysix(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftyseven(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftyeight(src.client)
		new/obj/BattleScenes/BlackOutside/Fiftynine(src.client)
		new/obj/BattleScenes/BlackOutside/Sixty(src.client)
		new/obj/BattleScenes/BlackOutside/Sixtyone(src.client)
		new/obj/BattleScenes/BlackOutside/Sixtytwo(src.client)
		new/obj/BattleScenes/BlackOutside/Sixtythree(src.client)
		new/obj/BattleScenes/BlackOutside/Sixtyfour(src.client)
		new/obj/BattleScenes/BlackOutside/Sixtyfive(src.client)
		new/obj/BattleScenes/BlackOutside/Sixtysix(src.client)
		new/obj/BattleScenes/BlackOutside/Sixtyseven(src.client)
		new/obj/BattleScenes/BlackOutside/A1(src.client)
		new/obj/BattleScenes/BlackOutside/A2(src.client)
		new/obj/BattleScenes/BlackOutside/A3(src.client)
		new/obj/BattleScenes/BlackOutside/A4(src.client)
		new/obj/BattleScenes/BlackOutside/A5(src.client)
		new/obj/BattleScenes/BlackOutside/A6(src.client)
		new/obj/BattleScenes/BlackOutside/A7(src.client)
		new/obj/BattleScenes/BlackOutside/A8(src.client)
		new/obj/BattleScenes/BlackOutside/A9(src.client)
		new/obj/BattleScenes/BlackOutside/A10(src.client)
		new/obj/BattleScenes/BlackOutside/A11(src.client)
		new/obj/BattleScenes/BlackOutside/A12(src.client)
		new/obj/BattleScenes/BlackOutside/A13(src.client)
		new/obj/BattleScenes/BlackOutside/B1(src.client)
		new/obj/BattleScenes/BlackOutside/B2(src.client)
		new/obj/BattleScenes/BlackOutside/B3(src.client)
		new/obj/BattleScenes/BlackOutside/B4(src.client)
		new/obj/BattleScenes/BlackOutside/B5(src.client)
		new/obj/BattleScenes/BlackOutside/B6(src.client)
		new/obj/BattleScenes/BlackOutside/B7(src.client)
		new/obj/BattleScenes/BlackOutside/B8(src.client)
		new/obj/BattleScenes/BlackOutside/B9(src.client)
		new/obj/BattleScenes/BlackOutside/B10(src.client)
		new/obj/BattleScenes/BlackOutside/B11(src.client)
		new/obj/BattleScenes/BlackOutside/B12(src.client)
		new/obj/BattleScenes/BlackOutside/C1(src.client)
		new/obj/BattleScenes/BlackOutside/C2(src.client)
		new/obj/BattleScenes/BlackOutside/C3(src.client)
		new/obj/BattleScenes/BlackOutside/C4(src.client)
		new/obj/BattleScenes/BlackOutside/C5(src.client)
		new/obj/BattleScenes/BlackOutside/C6(src.client)
		new/obj/BattleScenes/BlackOutside/C7(src.client)
		new/obj/BattleScenes/BlackOutside/C8(src.client)
		new/obj/BattleScenes/BlackOutside/C9(src.client)
		new/obj/BattleScenes/BlackOutside/C10(src.client)
		new/obj/BattleScenes/BlackOutside/C11(src.client)
		//adds all the peices to the grass battle scene
		new/obj/BattleScenes/Scene1/o1n3(src.client)
		new/obj/BattleScenes/Scene1/o2n3(src.client)
		new/obj/BattleScenes/Scene1/o3n3(src.client)
		new/obj/BattleScenes/Scene1/o4n3(src.client)
		new/obj/BattleScenes/Scene1/o5n3(src.client)
		new/obj/BattleScenes/Scene1/o6n3(src.client)
		new/obj/BattleScenes/Scene1/o7n3(src.client)
		new/obj/BattleScenes/Scene1/o8n3(src.client)
		new/obj/BattleScenes/Scene1/o9n3(src.client)
		new/obj/BattleScenes/Scene1/o10n3(src.client)
		new/obj/BattleScenes/Scene1/o1n4(src.client)
		new/obj/BattleScenes/Scene1/o2n4(src.client)
		new/obj/BattleScenes/Scene1/o3n4(src.client)
		new/obj/BattleScenes/Scene1/o4n4(src.client)
		new/obj/BattleScenes/Scene1/o5n4(src.client)
		new/obj/BattleScenes/Scene1/o6n4(src.client)
		new/obj/BattleScenes/Scene1/o7n4(src.client)
		new/obj/BattleScenes/Scene1/o8n4(src.client)
		new/obj/BattleScenes/Scene1/o9n4(src.client)
		new/obj/BattleScenes/Scene1/o10n4(src.client)
		new/obj/BattleScenes/Scene1/o1n5(src.client)
		new/obj/BattleScenes/Scene1/o2n5(src.client)
		new/obj/BattleScenes/Scene1/o3n5(src.client)
		new/obj/BattleScenes/Scene1/o4n5(src.client)
		new/obj/BattleScenes/Scene1/o5n5(src.client)
		new/obj/BattleScenes/Scene1/o6n5(src.client)
		new/obj/BattleScenes/Scene1/o7n5(src.client)
		new/obj/BattleScenes/Scene1/o8n5(src.client)
		new/obj/BattleScenes/Scene1/o9n5(src.client)
		new/obj/BattleScenes/Scene1/o10n5(src.client)
		new/obj/BattleScenes/Scene1/o1n6(src.client)
		new/obj/BattleScenes/Scene1/o2n6(src.client)
		new/obj/BattleScenes/Scene1/o3n6(src.client)
		new/obj/BattleScenes/Scene1/o4n6(src.client)
		new/obj/BattleScenes/Scene1/o5n6(src.client)
		new/obj/BattleScenes/Scene1/o6n6(src.client)
		new/obj/BattleScenes/Scene1/o7n6(src.client)
		new/obj/BattleScenes/Scene1/o8n6(src.client)
		new/obj/BattleScenes/Scene1/o9n6(src.client)
		new/obj/BattleScenes/Scene1/o10n6(src.client)
		new/obj/BattleScenes/Scene1/o1n7(src.client)
		new/obj/BattleScenes/Scene1/o2n7(src.client)
		new/obj/BattleScenes/Scene1/o3n7(src.client)
		new/obj/BattleScenes/Scene1/o4n7(src.client)
		new/obj/BattleScenes/Scene1/o5n7(src.client)
		new/obj/BattleScenes/Scene1/o6n7(src.client)
		new/obj/BattleScenes/Scene1/o7n7(src.client)
		new/obj/BattleScenes/Scene1/o8n7(src.client)
		new/obj/BattleScenes/Scene1/o9n7(src.client)
		new/obj/BattleScenes/Scene1/o10n7(src.client)
		new/obj/BattleScenes/Scene1/o1n8(src.client)
		new/obj/BattleScenes/Scene1/o2n8(src.client)
		new/obj/BattleScenes/Scene1/o3n8(src.client)
		new/obj/BattleScenes/Scene1/o4n8(src.client)
		new/obj/BattleScenes/Scene1/o5n8(src.client)
		new/obj/BattleScenes/Scene1/o6n8(src.client)
		new/obj/BattleScenes/Scene1/o7n8(src.client)
		new/obj/BattleScenes/Scene1/o8n8(src.client)
		new/obj/BattleScenes/Scene1/o9n8(src.client)
		new/obj/BattleScenes/Scene1/o10n8(src.client)
		//Add The bottom grass part for usrs pkm to stand on
		new/obj/BattleScenes/Scene1Mmat/M1(src.client)
		new/obj/BattleScenes/Scene1Mmat/M2(src.client)
		new/obj/BattleScenes/Scene1Mmat/M3(src.client)
		new/obj/BattleScenes/Scene1Mmat/M4(src.client)
		new/obj/BattleScenes/Scene1Mmat/M5(src.client)
		new/obj/BattleScenes/Scene1Mmat/M6(src.client)
		//Add Grass part for oponent to stand on
		new/obj/BattleScenes/Scene1Omat/O1(src.client)
		new/obj/BattleScenes/Scene1Omat/O2(src.client)
		new/obj/BattleScenes/Scene1Omat/O3(src.client)
		new/obj/BattleScenes/Scene1Omat/O4(src.client)
		new/obj/BattleScenes/Scene1Omat/O5(src.client)
		new/obj/BattleScenes/Scene1Omat/O6(src.client)
		new/obj/BattleScenes/Scene1Omat/O7(src.client)
		new/obj/BattleScenes/Scene1Omat/O8(src.client)
		new/obj/BattleScenes/Scene1Omat/O9(src.client)
		new/obj/BattleScenes/Scene1Omat/O10(src.client)
		//Creates the Text Box on the bottom
		new/obj/textboxes/BattleBox1/a1(src.client)
		new/obj/textboxes/BattleBox1/a2(src.client)
		new/obj/textboxes/BattleBox1/a3(src.client)
		new/obj/textboxes/BattleBox1/a4(src.client)
		new/obj/textboxes/BattleBox1/a5(src.client)
		new/obj/textboxes/BattleBox1/a6(src.client)
		new/obj/textboxes/BattleBox1/a7(src.client)
		new/obj/textboxes/BattleBox1/a8(src.client)
		new/obj/textboxes/BattleBox1/a9(src.client)
		new/obj/textboxes/BattleBox1/a10(src.client)
		new/obj/textboxes/BattleBox1/a11(src.client)
		new/obj/textboxes/BattleBox1/a12(src.client)
		new/obj/textboxes/BattleBox1/a13(src.client)
		new/obj/textboxes/BattleBox1/a14(src.client)
		new/obj/textboxes/BattleBox1/a15(src.client)
		new/obj/textboxes/BattleBox1/a16(src.client)
		src.CreatePVPme()
	CreatePVPOp()
		var/P
		if(src.PVPOp:Slot1Use == 1)
			P = src.PVPOp:Slot1
		if(src.PVPOp:Slot2Use == 1)
			P = src.PVPOp:Slot2
		if(src.PVPOp:Slot3Use == 1)
			P = src.PVPOp:Slot3
		if(src.PVPOp:Slot4Use == 1)
			P = src.PVPOp:Slot4
		if(src.PVPOp:Slot5Use == 1)
			P = src.PVPOp:Slot5
		if(src.PVPOp:Slot6Use == 1)
			P = src.PVPOp:Slot6
		src.OpHp1 = P:Hp1
		src.OpHp2 = P:Hp2
		src.OpAtk = P:Atk
		src.OpDef = P:Def
		src.OpSpAtk = P:SpAtk
		src.OpSpDef = P:SpDef
		src.OpSpd = P:Spd
		src.OpHighestEV = P:HighestEV
		src.OpAtkEV = P:AtkEV
		src.OpDefEV = P:DefEV
		src.OpSpAtkEV = P:SpAtkEV
		src.OpSpDefEV = P:SpDefEV
		src.OpSpdEV = P:SpdEV
		src.OpHpEV = P:HpEV
		//IVs (Individual Values)
		src.OpAtkIV = P:AtkIV
		src.OpDefIV = P:DefIV
		src.OpSpAtkIV = P:SpAtkIV
		src.OpSpDefIV = P:SpDefIV
		src.OpSpdIV = P:SpdIV
		src.OpHpIV = P:HpIV
		//Base Stat Values
		src.OpAtkBase = P:AtkBase
		src.OpDefBase = P:DefBase
		src.OpSpAtkBase = P:SpAtkBase
		src.OpSpDefBase = P:SpDefBase
		src.OpSpdBase = P:SpdBase
		src.OpHpBase = P:HpBase
		src.OpLevel = P:Clonelevel
		//Op EPs
		src.OpHpEP = P:HpEP
		src.OpAtkEP = P:AtkEP
		src.OpDefEP = P:DefEP
		src.OpSpdEP = P:SpdEP
		src.OpSpAtkEP = P:SpAtkEP
		src.OpSpDefEP = P:SpDefEP
		src.OType1 = P:PkmType1
		src.OType2 = P:PkmType2
		src.OpLevelT = "[P:Clonelevel]"
		if(P:BtlSceneMe == "Bulba")
			src.OpName = "Bulbasaur"
			new/obj/PkmFronts/Bulba/One(src.client)
			new/obj/PkmFronts/Bulba/Two(src.client)
			new/obj/PkmFronts/Bulba/Three(src.client)
			new/obj/PkmFronts/Bulba/Four(src.client)
		if(P:BtlSceneMe == "Ivy")
			src.OpName = "Ivysaur"
			new/obj/PkmFronts/Ivy/One(src.client)
			new/obj/PkmFronts/Ivy/Two(src.client)
			new/obj/PkmFronts/Ivy/Three(src.client)
			new/obj/PkmFronts/Ivy/Four(src.client)
			new/obj/PkmFronts/Ivy/Five(src.client)
			new/obj/PkmFronts/Ivy/Six(src.client)
		if(P:BtlSceneMe == "Venu")
			src.OpName = "Venusaur"
			new/obj/PkmFronts/Venu/One(src.client)
			new/obj/PkmFronts/Venu/Two(src.client)
			new/obj/PkmFronts/Venu/Three(src.client)
			new/obj/PkmFronts/Venu/Four(src.client)
			new/obj/PkmFronts/Venu/Five(src.client)
			new/obj/PkmFronts/Venu/Six(src.client)
			new/obj/PkmFronts/Venu/Seven(src.client)
			new/obj/PkmFronts/Venu/Eight(src.client)
			new/obj/PkmFronts/Venu/Nine(src.client)
		if(P:BtlSceneMe == "Squirt")
			src.OpName = "Squirtle"
			new/obj/PkmFronts/Squirt/One(src.client)
			new/obj/PkmFronts/Squirt/Two(src.client)
			new/obj/PkmFronts/Squirt/Three(src.client)
			new/obj/PkmFronts/Squirt/Four(src.client)
			new/obj/PkmFronts/Squirt/Five(src.client)
		if(P:BtlSceneMe == "Wartor")
			src.OpName = "Wartortle"
			new/obj/PkmFronts/War/One(src.client)
			new/obj/PkmFronts/War/Two(src.client)
			new/obj/PkmFronts/War/Three(src.client)
			new/obj/PkmFronts/War/Four(src.client)
			new/obj/PkmFronts/War/Five(src.client)
			new/obj/PkmFronts/War/Six(src.client)
			new/obj/PkmFronts/War/Seven(src.client)
			new/obj/PkmFronts/War/Eight(src.client)
			new/obj/PkmFronts/War/Nine(src.client)
		if(P:BtlSceneMe == "Blast")
			src.OpName = "Blastoise"
			new/obj/PkmFronts/Blast/One(src.client)
			new/obj/PkmFronts/Blast/Two(src.client)
			new/obj/PkmFronts/Blast/Three(src.client)
			new/obj/PkmFronts/Blast/Four(src.client)
			new/obj/PkmFronts/Blast/Five(src.client)
			new/obj/PkmFronts/Blast/Six(src.client)
			new/obj/PkmFronts/Blast/Seven(src.client)
			new/obj/PkmFronts/Blast/Eight(src.client)
			new/obj/PkmFronts/Blast/Nine(src.client)
		if(P:BtlSceneMe == "Char")
			src.OpName = "Charmander"
			new/obj/PkmFronts/Char/One(src.client)
			new/obj/PkmFronts/Char/Two(src.client)
			new/obj/PkmFronts/Char/Three(src.client)
			new/obj/PkmFronts/Char/Four(src.client)
		if(P:BtlSceneMe == "Meleon")
			src.OpName = "Charmeleon"
			new/obj/PkmFronts/Meleon/One(src.client)
			new/obj/PkmFronts/Meleon/Two(src.client)
			new/obj/PkmFronts/Meleon/Three(src.client)
			new/obj/PkmFronts/Meleon/Four(src.client)
			new/obj/PkmFronts/Meleon/Five(src.client)
			new/obj/PkmFronts/Meleon/Six(src.client)
			new/obj/PkmFronts/Meleon/Seven(src.client)
			new/obj/PkmFronts/Meleon/Eight(src.client)
		if(P:BtlSceneMe == "Zard")
			src.OpName = "Charizard"
			new/obj/PkmFronts/Zard/One(src.client)
			new/obj/PkmFronts/Zard/Two(src.client)
			new/obj/PkmFronts/Zard/Three(src.client)
			new/obj/PkmFronts/Zard/Four(src.client)
			new/obj/PkmFronts/Zard/Five(src.client)
			new/obj/PkmFronts/Zard/Six(src.client)
			new/obj/PkmFronts/Zard/Seven(src.client)
			new/obj/PkmFronts/Zard/Eight(src.client)
			new/obj/PkmFronts/Zard/Nine(src.client)
		if(P:BtlSceneMe == "Cater")
			src.OpName = "Caterpie"
			new/obj/PkmFronts/Cater/One(src.client)
			new/obj/PkmFronts/Cater/Two(src.client)
			new/obj/PkmFronts/Cater/Three(src.client)
			new/obj/PkmFronts/Cater/Four(src.client)
		if(P:BtlSceneMe == "Meta")
			src.OpName = "Metapod"
			new/obj/PkmFronts/Meta/One(src.client)
			new/obj/PkmFronts/Meta/Two(src.client)
			new/obj/PkmFronts/Meta/Three(src.client)
			new/obj/PkmFronts/Meta/Four(src.client)
			new/obj/PkmFronts/Meta/Five(src.client)
		if(P:BtlSceneMe == "Butter")
			src.OpName = "Butterfree"
			new/obj/PkmFronts/Free/One(src.client)
			new/obj/PkmFronts/Free/Two(src.client)
			new/obj/PkmFronts/Free/Three(src.client)
			new/obj/PkmFronts/Free/Four(src.client)
			new/obj/PkmFronts/Free/Five(src.client)
			new/obj/PkmFronts/Free/Six(src.client)
			new/obj/PkmFronts/Free/Seven(src.client)
			new/obj/PkmFronts/Free/Eight(src.client)
		if(P:BtlSceneMe == "Weed")
			src.OpName = "Weedle"
			new/obj/PkmFronts/Weed/One(src.client)
			new/obj/PkmFronts/Weed/Two(src.client)
			new/obj/PkmFronts/Weed/Three(src.client)
			new/obj/PkmFronts/Weed/Four(src.client)
		if(P:BtlSceneMe == "Kaku")
			src.OpName = "Kakuna"
			new/obj/PkmFronts/Kaku/One(src.client)
			new/obj/PkmFronts/Kaku/Two(src.client)
		if(P:BtlSceneMe == "Bee")
			src.OpName = "Beedrill"
			new/obj/PkmFronts/Bee/One(src.client)
			new/obj/PkmFronts/Bee/Two(src.client)
			new/obj/PkmFronts/Bee/Three(src.client)
			new/obj/PkmFronts/Bee/Four(src.client)
			new/obj/PkmFronts/Bee/Five(src.client)
			new/obj/PkmFronts/Bee/Six(src.client)
		if(P:BtlSceneMe == "Pidgey")
			src.OpName = "Pidgey"
			new/obj/PkmFronts/Pidgey/One(src.client)
			new/obj/PkmFronts/Pidgey/Two(src.client)
			new/obj/PkmFronts/Pidgey/Three(src.client)
			new/obj/PkmFronts/Pidgey/Four(src.client)
			new/obj/PkmFronts/Pidgey/Five(src.client)
			new/obj/PkmFronts/Pidgey/Six(src.client)
		if(P:BtlSceneMe == "Pidgeotto")
			src.OpName = "Pidgeotto"
			new/obj/PkmFronts/Pidgeotto/One(src.client)
			new/obj/PkmFronts/Pidgeotto/Two(src.client)
			new/obj/PkmFronts/Pidgeotto/Three(src.client)
			new/obj/PkmFronts/Pidgeotto/Four(src.client)
			new/obj/PkmFronts/Pidgeotto/Five(src.client)
			new/obj/PkmFronts/Pidgeotto/Six(src.client)
		if(P:BtlSceneMe == "Pidgeot")
			src.OpName = "Pidgeot"
			new/obj/PkmFronts/Pidgeot/One(src.client)
			new/obj/PkmFronts/Pidgeot/Two(src.client)
			new/obj/PkmFronts/Pidgeot/Three(src.client)
			new/obj/PkmFronts/Pidgeot/Four(src.client)
			new/obj/PkmFronts/Pidgeot/Five(src.client)
			new/obj/PkmFronts/Pidgeot/Six(src.client)
			new/obj/PkmFronts/Pidgeot/Seven(src.client)
			new/obj/PkmFronts/Pidgeot/Eight(src.client)
			new/obj/PkmFronts/Pidgeot/Nine(src.client)
		if(P:BtlSceneMe == "Ratt")
			src.OpName = "Rattata"
			new/obj/PkmFronts/Ratt/One(src.client)
			new/obj/PkmFronts/Ratt/Two(src.client)
			new/obj/PkmFronts/Ratt/Three(src.client)
			new/obj/PkmFronts/Ratt/Four(src.client)
		if(P:BtlSceneMe == "Cate")
			src.OpName = "Raticate"
			new/obj/PkmFronts/Cate/One(src.client)
			new/obj/PkmFronts/Cate/Two(src.client)
			new/obj/PkmFronts/Cate/Three(src.client)
			new/obj/PkmFronts/Cate/Four(src.client)
			new/obj/PkmFronts/Cate/Five(src.client)
			new/obj/PkmFronts/Cate/Six(src.client)
		if(P:BtlSceneMe == "Spear")
			src.OpName = "Spearow"
			new/obj/PkmFronts/Spear/One(src.client)
			new/obj/PkmFronts/Spear/Two(src.client)
			new/obj/PkmFronts/Spear/Three(src.client)
			new/obj/PkmFronts/Spear/Four(src.client)
		if(P:BtlSceneMe == "Fear")
			src.OpName = "Fearow"
			new/obj/PkmFronts/Fear/One(src.client)
			new/obj/PkmFronts/Fear/Two(src.client)
			new/obj/PkmFronts/Fear/Three(src.client)
			new/obj/PkmFronts/Fear/Four(src.client)
			new/obj/PkmFronts/Fear/Five(src.client)
			new/obj/PkmFronts/Fear/Six(src.client)
			new/obj/PkmFronts/Fear/Seven(src.client)
			new/obj/PkmFronts/Fear/Eight(src.client)
			new/obj/PkmFronts/Fear/Nine(src.client)
		if(P:BtlSceneMe == "Ek")
			src.OpName = "Ekans"
			new/obj/PkmFronts/Ek/One(src.client)
			new/obj/PkmFronts/Ek/Two(src.client)
			new/obj/PkmFronts/Ek/Three(src.client)
			new/obj/PkmFronts/Ek/Four(src.client)
		if(P:BtlSceneMe == "Arb")
			src.OpName = "Arbok"
			new/obj/PkmFronts/Ar/One(src.client)
			new/obj/PkmFronts/Ar/Two(src.client)
			new/obj/PkmFronts/Ar/Three(src.client)
			new/obj/PkmFronts/Ar/Four(src.client)
			new/obj/PkmFronts/Ar/Five(src.client)
			new/obj/PkmFronts/Ar/Six(src.client)
		if(P:BtlSceneMe == "Pika")
			src.OpName = "Pikachu"
			new/obj/PkmFronts/Pika/One(src.client)
			new/obj/PkmFronts/Pika/Two(src.client)
			new/obj/PkmFronts/Pika/Three(src.client)
			new/obj/PkmFronts/Pika/Four(src.client)
		if(P:BtlSceneMe == "Rai")
			src.OpName = "Raichu"
			new/obj/PkmFronts/Rai/One(src.client)
			new/obj/PkmFronts/Rai/Two(src.client)
			new/obj/PkmFronts/Rai/Three(src.client)
			new/obj/PkmFronts/Rai/Four(src.client)
			new/obj/PkmFronts/Rai/Five(src.client)
			new/obj/PkmFronts/Rai/Six(src.client)
			new/obj/PkmFronts/Rai/Seven(src.client)
			new/obj/PkmFronts/Rai/Eight(src.client)
		if(P:BtlSceneMe == "Sand")
			src.OpName = "Sandshrew"
			new/obj/PkmFronts/Sand/One(src.client)
			new/obj/PkmFronts/Sand/Two(src.client)
			new/obj/PkmFronts/Sand/Three(src.client)
			new/obj/PkmFronts/Sand/Four(src.client)
		if(P:BtlSceneMe == "Slash")
			src.OpName = "Sandshrew"
			new/obj/PkmFronts/Slash/One(src.client)
			new/obj/PkmFronts/Slash/Two(src.client)
			new/obj/PkmFronts/Slash/Three(src.client)
			new/obj/PkmFronts/Slash/Four(src.client)
		src.screenmessage = "[src.PVPOp] Became a [OpName] Clone!"
		src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		src.CreateBattleMeters()
