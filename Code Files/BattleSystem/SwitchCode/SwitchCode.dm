//Delete Self and PVP has to delete Oponent if PVPing





mob/proc
	SwitchPkm()
		var/SwitchList = list()
		if(src.PkmCanBtlnum == 1)
			alert("No Pokemon To Switch with!","Switch")
			src.CanPreform = 1
			return
		if(src.QuestBattle == 1)
			alert("You are on a Quest and cannot switch Pokemon at this time!")
			src.CanPreform = 1
			return
		if(src.Slot1 && src.Slot1:Hp1 >= 1 && src.Slot1Use == 0)
			SwitchList += src.Slot1
		if(src.Slot2 && src.Slot2:Hp1 >= 1 && src.Slot2Use == 0)
			SwitchList += src.Slot2
		if(src.Slot3 && src.Slot3:Hp1 >= 1 && src.Slot3Use == 0)
			SwitchList += src.Slot3
		if(src.Slot4 && src.Slot4:Hp1 >= 1 && src.Slot4Use == 0)
			SwitchList += src.Slot4
		if(src.Slot5 && src.Slot5:Hp1 >= 1 && src.Slot5Use == 0)
			SwitchList += src.Slot5
		if(src.Slot6 && src.Slot6:Hp1 >= 1 && src.Slot6Use == 0)
			SwitchList += src.Slot6
		SwitchList += "Cancel"
		var/SwitchTo = input("Witch Pokemon would you like to Switch with?","Switch") in SwitchList
		if(SwitchTo == "Cancel")
			alert("Switching Canceled!","Switch")
			src.CanPreform = 1
		if(SwitchTo == src.Slot1)
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot1Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot1Use = 1
			if(src.Slot4Use == 1)
				usr.Slot4Use = 0
				usr.Slot1Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot1Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot1Use = 1
			src.DeleteMsgScreen()
			src.screenmessage = "[src] switched [src.UName] with [src.Slot1:PkmIis]!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam = src.Slot1
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
				src.PkmThatBattled += 1
			src.AssignValues()
		if(SwitchTo == src.Slot2)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot2Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot2Use = 1
			if(src.Slot4Use == 1)
				usr.Slot4Use = 0
				usr.Slot2Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot2Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot2Use = 1
			src.DeleteMsgScreen()
			src.screenmessage = "[src] switched [src.UName] with [src.Slot2:PkmIis]!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam = src.Slot2
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
				src.PkmThatBattled += 1
			src.AssignValues()
		if(SwitchTo == src.Slot3)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot3Use = 1
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot3Use = 1
			if(src.Slot4Use == 1)
				usr.Slot4Use = 0
				usr.Slot3Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot3Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot3Use = 1
			src.DeleteMsgScreen()
			src.screenmessage = "[src] switched [src.UName] with [src.Slot3:PkmIis]!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam = src.Slot3
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
				src.PkmThatBattled += 1
			src.AssignValues()
		if(SwitchTo == src.Slot4)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot4Use = 1
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot4Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot4Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot4Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot4Use = 1
			src.DeleteMsgScreen()
			src.screenmessage = "[src] switched [src.UName] with [src.Slot4:PkmIis]!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam = src.Slot4
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
				src.PkmThatBattled += 1
			src.AssignValues()
		if(SwitchTo == src.Slot5)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot5Use = 1
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot5Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot5Use = 1
			if(src.Slot4Use == 1)
				usr.Slot4Use = 0
				usr.Slot5Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot5Use = 1
			src.DeleteMsgScreen()
			src.screenmessage = "[src] switched [src.UName] with [src.Slot5:PkmIis]!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam = src.Slot5
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
				src.PkmThatBattled += 1
			src.AssignValues()
		if(SwitchTo == src.Slot6)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot6Use = 1
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot6Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot6Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot6Use = 1
			if(src.Slot4Use == 1)
				src.Slot4Use = 0
				src.Slot6Use = 1
			src.DeleteMsgScreen()
			src.screenmessage = "[src] switched [src.UName] with [src.Slot6:PkmIis]!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam = src.Slot6
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
				src.PkmThatBattled += 1
			src.AssignValues()

	AssignValues()
		src.UHp1 = src.CloneIam:Hp1
		src.UHp2 = src.CloneIam:Hp2
		src.UAtk = src.CloneIam:Atk
		src.UDef = src.CloneIam:Def
		src.USpAtk = src.CloneIam:SpAtk
		src.USpDef = src.CloneIam:SpDef
		src.USpd = src.CloneIam:Spd
		src.UHighestEV = src.CloneIam:HighestEV
		src.UAtkEV = src.CloneIam:AtkEV
		src.UDefEV = src.CloneIam:DefEV
		src.USpAtkEV = src.CloneIam:SpAtkEV
		src.USpDefEV = src.CloneIam:SpDefEV
		src.USpdEV = src.CloneIam:SpdEV
		src.UHpEV = src.CloneIam:HpEV
		//IVs (Individual Values)
		src.UAtkIV = src.CloneIam:AtkIV
		src.UDefIV = src.CloneIam:DefIV
		src.USpAtkIV = src.CloneIam:SpAtkIV
		src.USpDefIV = src.CloneIam:SpDefIV
		src.USpdIV = src.CloneIam:SpdIV
		src.UHpIV = src.CloneIam:HpIV
		//Base Stat Values
		src.UAtkBase = src.CloneIam:AtkBase
		src.UDefBase = src.CloneIam:DefBase
		src.USpAtkBase = src.CloneIam:SpAtkBase
		src.USpDefBase = src.CloneIam:SpDefBase
		src.USpdBase = src.CloneIam:SpdBase
		src.UHpBase = src.CloneIam:HpBase
		src.ULevel = src.CloneIam:Clonelevel
		src.c_exp = src.CloneIam:Exp
		src.n_exp = src.CloneIam:Next
		src.ULevelT = "[src.CloneIam:Clonelevel]"
		src.DeleteUHP1()
		src.DisplayUHp(copytext("[src.UHp1]",1),152)
		DeleteUMAXHP()
		src.DisplayUHpMAX(copytext("[src.UHp2]",1),152)
		src.DeletePkmMe()
		src.DeleteUText()
		src.NewPkmMe()



mob/proc
	DeleteUText()
		for(var/obj/Text3/O in usr.client.screen)
			del O
	DeletePkmMe()
		for(var/obj/PkmBacks/A in usr.client.screen)
			del A
	NewPkmMe()
		if(src.CloneIam:BtlSceneMe == "Bulba")
			src.UName = "Bulbasaur"
			src.CreateBulbaMe2()
		if(src.CloneIam:BtlSceneMe == "Ivy")
			src.UName = "Ivysaur"
			src.CreateIvyMe2()
		if(src.CloneIam:BtlSceneMe == "Venu")
			src.UName = "Venusaur"
			src.CreateVenuMe2()
		if(src.CloneIam:BtlSceneMe == "Squirt")
			src.UName = "Squirtle"
			src.CreateSquirtMe2()
		if(src.CloneIam:BtlSceneMe == "Wartor")
			src.UName = "Wartortle"
			src.CreateWartorMe2()
		if(src.CloneIam:BtlSceneMe == "Blast")
			src.UName = "Blastoise"
			src.CreateBlastMe2()
		if(src.CloneIam:BtlSceneMe == "Char")
			src.UName = "Charmander"
			src.CreateCharMe2()
		if(src.CloneIam:BtlSceneMe == "Meleon")
			src.UName = "Charmeleon"
			src.CreateMeleonMe2()
		if(src.CloneIam:BtlSceneMe == "Zard")
			src.UName = "Charizard"
			src.CreateZardMe2()
		if(src.CloneIam:BtlSceneMe == "Cater")
			src.UName = "Caterpie"
			src.CreateCaterMe2()
		if(src.CloneIam:BtlSceneMe == "Meta")
			src.UName = "Metapod"
			src.CreateMetaMe2()
		if(src.CloneIam:BtlSceneMe == "Butter")
			src.UName = "Butterfree"
			src.CreateButterMe2()
		if(src.CloneIam:BtlSceneMe == "Weed")
			src.UName = "Weedle"
			src.CreateWeedMe2()
		if(src.CloneIam:BtlSceneMe == "Kaku")
			src.UName = "Kakuna"
			src.CreateKakuMe2()
		if(src.CloneIam:BtlSceneMe == "Bee")
			src.UName = "Beedrill"
			src.CreateBeeMe2()
		if(src.CloneIam:BtlSceneMe == "Pidgey")
			src.UName = "Pidgey"
			src.CreatePidgeyMe2()
		if(src.CloneIam:BtlSceneMe == "Pidgeotto")
			src.UName = "Pidgeotto"
			src.CreatePidgeottoMe2()
		if(src.CloneIam:BtlSceneMe == "Pidgeot")
			src.UName = "Pidgeot"
			src.CreatePidgeottoMe2()
		if(src.CloneIam:BtlSceneMe == "Ratt")
			src.UName = "Rattata"
			src.CreateRattMe2()
		if(src.CloneIam:BtlSceneMe == "Cate")
			src.UName = "Raticate"
			src.CreateCateMe2()
		if(src.CloneIam:BtlSceneMe == "Spear")
			src.UName = "Spearow"
			src.CreateSpearMe2()
		if(src.CloneIam:BtlSceneMe == "Fear")
			src.UName = "Fearow"
			src.CreateFearMe2()
		if(src.CloneIam:BtlSceneMe == "Ek")
			src.UName = "Ekans"
			src.CreateEkMe2()
		if(src.CloneIam:BtlSceneMe == "Arb")
			src.UName = "Arbok"
			src.CreateArbMe2()
		if(src.CloneIam:BtlSceneMe == "Pika")
			src.UName = "Pikachu"
			src.CreatePikaMe2()
		if(src.CloneIam:BtlSceneMe == "Rai")
			src.UName = "Raichu"
			src.CreateRaiMe2()
		if(src.CloneIam:BtlSceneMe == "Sand")
			src.UName = "Sandshrew"
			src.CreateSandMe2()
		if(src.CloneIam:BtlSceneMe == "Slash")
			src.UName = "Sandslash"
			src.CreateSlashMe2()
	PVPOpDeathValueChange()
		src.OpHp1 = src.PVPOp:CloneIam:Hp1
		src.OpHp2 = src.PVPOp:CloneIam:Hp2
		src.OpAtk = src.PVPOp:CloneIam:Atk
		src.OpDef = src.PVPOp:CloneIam:Def
		src.OpSpAtk = src.PVPOp:CloneIam:SpAtk
		src.OpSpDef = src.PVPOp:CloneIam:SpDef
		src.OpSpd = src.PVPOp:CloneIam:Spd
		src.OpHighestEV = src.PVPOp:CloneIam:HighestEV
		src.OpAtkEV = src.PVPOp:CloneIam:AtkEV
		src.OpDefEV = src.PVPOp:CloneIam:DefEV
		src.OpSpAtkEV = src.PVPOp:CloneIam:SpAtkEV
		src.OpSpDefEV = src.PVPOp:CloneIam:SpDefEV
		src.OpSpdEV = src.PVPOp:CloneIam:SpdEV
		src.OpHpEV = src.PVPOp:CloneIam:HpEV
		//IVs (Individual Values)
		src.OpAtkIV = src.PVPOp:CloneIam:AtkIV
		src.OpDefIV = src.PVPOp:CloneIam:DefIV
		src.OpSpAtkIV = src.PVPOp:CloneIam:SpAtkIV
		src.OpSpDefIV = src.PVPOp:CloneIam:SpDefIV
		src.OpSpdIV = src.PVPOp:CloneIam:SpdIV
		src.OpHpIV = src.PVPOp:CloneIam:HpIV
		//Base Stat Values
		src.OpAtkBase = src.PVPOp:CloneIam:AtkBase
		src.OpDefBase = src.PVPOp:CloneIam:DefBase
		src.OpSpAtkBase = src.PVPOp:CloneIam:SpAtkBase
		src.OpSpDefBase = src.PVPOp:CloneIam:SpDefBase
		src.OpSpdBase = src.PVPOp:CloneIam:SpdBase
		src.OpHpBase = src.PVPOp:CloneIam:HpBase
		src.OpLevel = src.PVPOp:CloneIam:Clonelevel
		//Op EPs
		src.OpHpEP = src.PVPOp:CloneIam:HpEP
		src.OpAtkEP = src.PVPOp:CloneIam:AtkEP
		src.OpDefEP = src.PVPOp:CloneIam:DefEP
		src.OpSpdEP = src.PVPOp:CloneIam:SpdEP
		src.OpSpAtkEP = src.PVPOp:CloneIam:SpAtkEP
		src.OpSpDefEP = src.PVPOp:CloneIam:SpDefEP
		src.OType1 = src.PVPOp:CloneIam:PkmType1
		if(src.PVPOp:CloneIam:BtlSceneMe == "Bulba")
			src.OpName = "Bulbasaur"
			new/obj/PkmFronts/Bulba/One(src.client)
			new/obj/PkmFronts/Bulba/Two(src.client)
			new/obj/PkmFronts/Bulba/Three(src.client)
			new/obj/PkmFronts/Bulba/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Ivy")
			src.OpName = "Ivysaur"
			new/obj/PkmFronts/Ivy/One(src.client)
			new/obj/PkmFronts/Ivy/Two(src.client)
			new/obj/PkmFronts/Ivy/Three(src.client)
			new/obj/PkmFronts/Ivy/Four(src.client)
			new/obj/PkmFronts/Ivy/Five(src.client)
			new/obj/PkmFronts/Ivy/Six(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Venu")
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
		if(src.PVPOp:CloneIam:BtlSceneMe == "Squirt")
			src.OpName = "Squirtle"
			new/obj/PkmFronts/Squirt/One(src.client)
			new/obj/PkmFronts/Squirt/Two(src.client)
			new/obj/PkmFronts/Squirt/Three(src.client)
			new/obj/PkmFronts/Squirt/Four(src.client)
			new/obj/PkmFronts/Squirt/Five(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Wartor")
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
		if(src.PVPOp:CloneIam:BtlSceneMe == "Blast")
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
		if(src.PVPOp:CloneIam:BtlSceneMe == "Char")
			src.OpName = "Charmander"
			new/obj/PkmFronts/Char/One(src.client)
			new/obj/PkmFronts/Char/Two(src.client)
			new/obj/PkmFronts/Char/Three(src.client)
			new/obj/PkmFronts/Char/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Meleon")
			src.OpName = "Charmeleon"
			new/obj/PkmFronts/Meleon/One(src.client)
			new/obj/PkmFronts/Meleon/Two(src.client)
			new/obj/PkmFronts/Meleon/Three(src.client)
			new/obj/PkmFronts/Meleon/Four(src.client)
			new/obj/PkmFronts/Meleon/Five(src.client)
			new/obj/PkmFronts/Meleon/Six(src.client)
			new/obj/PkmFronts/Meleon/Seven(src.client)
			new/obj/PkmFronts/Meleon/Eight(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Zard")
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
		if(src.PVPOp:CloneIam:BtlSceneMe == "Cater")
			src.OpName = "Caterpie"
			new/obj/PkmFronts/Cater/One(src.client)
			new/obj/PkmFronts/Cater/Two(src.client)
			new/obj/PkmFronts/Cater/Three(src.client)
			new/obj/PkmFronts/Cater/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Meta")
			src.OpName = "Metapod"
			new/obj/PkmFronts/Meta/One(src.client)
			new/obj/PkmFronts/Meta/Two(src.client)
			new/obj/PkmFronts/Meta/Three(src.client)
			new/obj/PkmFronts/Meta/Four(src.client)
			new/obj/PkmFronts/Meta/Five(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Butter")
			src.OpName = "Butterfree"
			new/obj/PkmFronts/Free/One(src.client)
			new/obj/PkmFronts/Free/Two(src.client)
			new/obj/PkmFronts/Free/Three(src.client)
			new/obj/PkmFronts/Free/Four(src.client)
			new/obj/PkmFronts/Free/Five(src.client)
			new/obj/PkmFronts/Free/Six(src.client)
			new/obj/PkmFronts/Free/Seven(src.client)
			new/obj/PkmFronts/Free/Eight(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Weed")
			src.OpName = "Weedle"
			new/obj/PkmFronts/Weed/One(src.client)
			new/obj/PkmFronts/Weed/Two(src.client)
			new/obj/PkmFronts/Weed/Three(src.client)
			new/obj/PkmFronts/Weed/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Kaku")
			src.OpName = "Kakuna"
			new/obj/PkmFronts/Kaku/One(src.client)
			new/obj/PkmFronts/Kaku/Two(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Bee")
			src.OpName = "Beedrill"
			new/obj/PkmFronts/Bee/One(src.client)
			new/obj/PkmFronts/Bee/Two(src.client)
			new/obj/PkmFronts/Bee/Three(src.client)
			new/obj/PkmFronts/Bee/Four(src.client)
			new/obj/PkmFronts/Bee/Five(src.client)
			new/obj/PkmFronts/Bee/Six(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Pidgey")
			src.OpName = "Pidgey"
			new/obj/PkmFronts/Pidgey/One(src.client)
			new/obj/PkmFronts/Pidgey/Two(src.client)
			new/obj/PkmFronts/Pidgey/Three(src.client)
			new/obj/PkmFronts/Pidgey/Four(src.client)
			new/obj/PkmFronts/Pidgey/Five(src.client)
			new/obj/PkmFronts/Pidgey/Six(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Pidgeotto")
			src.OpName = "Pidgeotto"
			new/obj/PkmFronts/Pidgeotto/One(src.client)
			new/obj/PkmFronts/Pidgeotto/Two(src.client)
			new/obj/PkmFronts/Pidgeotto/Three(src.client)
			new/obj/PkmFronts/Pidgeotto/Four(src.client)
			new/obj/PkmFronts/Pidgeotto/Five(src.client)
			new/obj/PkmFronts/Pidgeotto/Six(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Pidgeot")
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
		if(src.PVPOp:CloneIam:BtlSceneMe == "Ratt")
			src.OpName = "Rattata"
			new/obj/PkmFronts/Ratt/One(src.client)
			new/obj/PkmFronts/Ratt/Two(src.client)
			new/obj/PkmFronts/Ratt/Three(src.client)
			new/obj/PkmFronts/Ratt/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Cate")
			src.OpName = "Raticate"
			new/obj/PkmFronts/Cate/One(src.client)
			new/obj/PkmFronts/Cate/Two(src.client)
			new/obj/PkmFronts/Cate/Three(src.client)
			new/obj/PkmFronts/Cate/Four(src.client)
			new/obj/PkmFronts/Cate/Five(src.client)
			new/obj/PkmFronts/Cate/Six(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Spear")
			src.OpName = "Spearow"
			new/obj/PkmFronts/Spear/One(src.client)
			new/obj/PkmFronts/Spear/Two(src.client)
			new/obj/PkmFronts/Spear/Three(src.client)
			new/obj/PkmFronts/Spear/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Fear")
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
		if(src.PVPOp:CloneIam:BtlSceneMe == "Ek")
			src.OpName = "Ekans"
			new/obj/PkmFronts/Ek/One(src.client)
			new/obj/PkmFronts/Ek/Two(src.client)
			new/obj/PkmFronts/Ek/Three(src.client)
			new/obj/PkmFronts/Ek/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Arb")
			src.OpName = "Arbok"
			new/obj/PkmFronts/Ar/One(src.client)
			new/obj/PkmFronts/Ar/Two(src.client)
			new/obj/PkmFronts/Ar/Three(src.client)
			new/obj/PkmFronts/Ar/Four(src.client)
			new/obj/PkmFronts/Ar/Five(src.client)
			new/obj/PkmFronts/Ar/Six(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Pika")
			src.OpName = "Pikachu"
			new/obj/PkmFronts/Pika/One(src.client)
			new/obj/PkmFronts/Pika/Two(src.client)
			new/obj/PkmFronts/Pika/Three(src.client)
			new/obj/PkmFronts/Pika/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Rai")
			src.OpName = "Raichu"
			new/obj/PkmFronts/Rai/One(src.client)
			new/obj/PkmFronts/Rai/Two(src.client)
			new/obj/PkmFronts/Rai/Three(src.client)
			new/obj/PkmFronts/Rai/Four(src.client)
			new/obj/PkmFronts/Rai/Five(src.client)
			new/obj/PkmFronts/Rai/Six(src.client)
			new/obj/PkmFronts/Rai/Seven(src.client)
			new/obj/PkmFronts/Rai/Eight(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Sand")
			src.OpName = "Sandshrew"
			new/obj/PkmFronts/Sand/One(src.client)
			new/obj/PkmFronts/Sand/Two(src.client)
			new/obj/PkmFronts/Sand/Three(src.client)
			new/obj/PkmFronts/Sand/Four(src.client)
		if(src.PVPOp:CloneIam:BtlSceneMe == "Slash")
			src.OpName = "Sandshrew"
			new/obj/PkmFronts/Slash/One(src.client)
			new/obj/PkmFronts/Slash/Two(src.client)
			new/obj/PkmFronts/Slash/Three(src.client)
			new/obj/PkmFronts/Slash/Four(src.client)

		sleep(10)
		src.DeleteMsgScreen()
		src.PVPOp:DeleteMsgScreen()
		src.screenmessage = "[src.PVPOp] sent out [src.OpName]!"
		src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
		src.DisplayOpScreenName(copytext(src.OpName,1),230)
		src.DisplayOpLevel(copytext(src.OpLevelT,1),233)
		src.UpdateMeeters()
		sleep(10)
		src.PVPOp:CheckOpDeath()
	UpdateSwitch()
		src.DisplayUScreenName(copytext(src.UName,1),170)
		src.DisplayULevel(copytext(src.ULevelT,1),173)
		src.DisplayUAtk1(copytext(src.CloneIam:HasAtk1,1),65)
		src.DisplayUAtk2(copytext(src.CloneIam:HasAtk2,1),65)
		src.DisplayUAtk3(copytext(src.CloneIam:HasAtk3,1),65)
		src.DisplayUAtk4(copytext(src.CloneIam:HasAtk4,1),65)
		if(src.PVPing == 1)
			src.PVPOp:PVPOpDeathValueChange()
		if(src.PVPing == 0)
			src.UpdateMeeters()
			sleep(15)
			src.CheckOpDeath()
	CreateBulbaMe2()
		new/obj/PkmBacks/Bulba/One(src.client)
		new/obj/PkmBacks/Bulba/Two(src.client)
		new/obj/PkmBacks/Bulba/Three(src.client)
		new/obj/PkmBacks/Bulba/Four(src.client)
		src.UpdateSwitch()
	CreateIvyMe2()
		new/obj/PkmBacks/Ivy/One(src.client)
		new/obj/PkmBacks/Ivy/Two(src.client)
		new/obj/PkmBacks/Ivy/Three(src.client)
		new/obj/PkmBacks/Ivy/Four(src.client)
		new/obj/PkmBacks/Ivy/Five(src.client)
		new/obj/PkmBacks/Ivy/Six(src.client)
		src.UpdateSwitch()
	CreateVenuMe2()
		new/obj/PkmBacks/Venu/One(src.client)
		new/obj/PkmBacks/Venu/Two(src.client)
		new/obj/PkmBacks/Venu/Three(src.client)
		new/obj/PkmBacks/Venu/Four(src.client)
		new/obj/PkmBacks/Venu/Five(src.client)
		new/obj/PkmBacks/Venu/Six(src.client)
		src.UpdateSwitch()
	CreateSquirtMe2()
		new/obj/PkmBacks/Squirt/One(src.client)
		new/obj/PkmBacks/Squirt/Two(src.client)
		new/obj/PkmBacks/Squirt/Three(src.client)
		new/obj/PkmBacks/Squirt/Four(src.client)
		src.UpdateSwitch()
	CreateWartorMe2()
		new/obj/PkmBacks/Wartor/One(src.client)
		new/obj/PkmBacks/Wartor/Two(src.client)
		new/obj/PkmBacks/Wartor/Three(src.client)
		new/obj/PkmBacks/Wartor/Four(src.client)
		new/obj/PkmBacks/Wartor/Five(src.client)
		new/obj/PkmBacks/Wartor/Six(src.client)
		src.UpdateSwitch()
	CreateBlastMe2()
		new/obj/PkmBacks/Blast/One(src.client)
		new/obj/PkmBacks/Blast/Two(src.client)
		new/obj/PkmBacks/Blast/Three(src.client)
		new/obj/PkmBacks/Blast/Four(src.client)
		new/obj/PkmBacks/Blast/Five(src.client)
		new/obj/PkmBacks/Blast/Six(src.client)
		src.UpdateSwitch()
	CreateCharMe2()
		new/obj/PkmBacks/Char/One(src.client)
		new/obj/PkmBacks/Char/Two(src.client)
		new/obj/PkmBacks/Char/Three(src.client)
		new/obj/PkmBacks/Char/Four(src.client)
		src.UpdateSwitch()
	CreateMeleonMe2()
		new/obj/PkmBacks/Meleon/One(src.client)
		new/obj/PkmBacks/Meleon/Two(src.client)
		new/obj/PkmBacks/Meleon/Three(src.client)
		new/obj/PkmBacks/Meleon/Four(src.client)
		new/obj/PkmBacks/Meleon/Five(src.client)
		new/obj/PkmBacks/Meleon/Six(src.client)
		src.UpdateSwitch()
	CreateZardMe2()
		new/obj/PkmBacks/Zard/One(src.client)
		new/obj/PkmBacks/Zard/Two(src.client)
		new/obj/PkmBacks/Zard/Three(src.client)
		new/obj/PkmBacks/Zard/Four(src.client)
		new/obj/PkmBacks/Zard/Five(src.client)
		new/obj/PkmBacks/Zard/Six(src.client)
		new/obj/PkmBacks/Zard/Seven(src.client)
		new/obj/PkmBacks/Zard/Eight(src.client)
		src.UpdateSwitch()
	CreateCaterMe2()
		new/obj/PkmBacks/Cater/One(src.client)
		new/obj/PkmBacks/Cater/Two(src.client)
		new/obj/PkmBacks/Cater/Three(src.client)
		new/obj/PkmBacks/Cater/Four(src.client)
		src.UpdateSwitch()
	CreateMetaMe2()
		new/obj/PkmBacks/Meta/One(src.client)
		new/obj/PkmBacks/Meta/Two(src.client)
		new/obj/PkmBacks/Meta/Three(src.client)
		new/obj/PkmBacks/Meta/Four(src.client)
		src.UpdateSwitch()
	CreateButterMe2()
		new/obj/PkmBacks/Butter/One(src.client)
		new/obj/PkmBacks/Butter/Two(src.client)
		new/obj/PkmBacks/Butter/Three(src.client)
		new/obj/PkmBacks/Butter/Four(src.client)
		new/obj/PkmBacks/Butter/Five(src.client)
		new/obj/PkmBacks/Butter/Six(src.client)
		new/obj/PkmBacks/Butter/Seven(src.client)
		new/obj/PkmBacks/Butter/Eight(src.client)
		src.UpdateSwitch()
	CreateWeedMe2()
		new/obj/PkmBacks/Weed/One(src.client)
		new/obj/PkmBacks/Weed/Two(src.client)
		new/obj/PkmBacks/Weed/Three(src.client)
		new/obj/PkmBacks/Weed/Four(src.client)
		new/obj/PkmBacks/Weed/Five(src.client)
		src.UpdateSwitch()
	CreateKakuMe2()
		new/obj/PkmBacks/Kaku/One(src.client)
		new/obj/PkmBacks/Kaku/Two(src.client)
		new/obj/PkmBacks/Kaku/Three(src.client)
		new/obj/PkmBacks/Kaku/Four(src.client)
		src.UpdateSwitch()
	CreateBeeMe2()
		new/obj/PkmBacks/Bee/One(src.client)
		new/obj/PkmBacks/Bee/Two(src.client)
		new/obj/PkmBacks/Bee/Three(src.client)
		new/obj/PkmBacks/Bee/Four(src.client)
		new/obj/PkmBacks/Bee/Five(src.client)
		new/obj/PkmBacks/Bee/Six(src.client)
		new/obj/PkmBacks/Bee/Seven(src.client)
		new/obj/PkmBacks/Bee/Eight(src.client)
		new/obj/PkmBacks/Bee/Nine(src.client)
		src.UpdateSwitch()
	CreatePidgeyMe2()
		new/obj/PkmBacks/Pidgey/One(src.client)
		new/obj/PkmBacks/Pidgey/Two(src.client)
		new/obj/PkmBacks/Pidgey/Three(src.client)
		new/obj/PkmBacks/Pidgey/Four(src.client)
		new/obj/PkmBacks/Pidgey/Five(src.client)
		src.UpdateSwitch()
	CreatePidgeottoMe2()
		new/obj/PkmBacks/Pidgeotto/One(src.client)
		new/obj/PkmBacks/Pidgeotto/Two(src.client)
		new/obj/PkmBacks/Pidgeotto/Three(src.client)
		new/obj/PkmBacks/Pidgeotto/Four(src.client)
		new/obj/PkmBacks/Pidgeotto/Five(src.client)
		src.UpdateSwitch()
	CreatePidgeotMe2()
		new/obj/PkmBacks/Pidgeot/One(src.client)
		new/obj/PkmBacks/Pidgeot/Two(src.client)
		new/obj/PkmBacks/Pidgeot/Three(src.client)
		new/obj/PkmBacks/Pidgeot/Four(src.client)
		new/obj/PkmBacks/Pidgeot/Five(src.client)
		new/obj/PkmBacks/Pidgeot/Six(src.client)
		src.UpdateSwitch()
	CreateRattMe2()
		new/obj/PkmBacks/Ratt/One(src.client)
		new/obj/PkmBacks/Ratt/Two(src.client)
		new/obj/PkmBacks/Ratt/Three(src.client)
		new/obj/PkmBacks/Ratt/Four(src.client)
		new/obj/PkmBacks/Ratt/Five(src.client)
		new/obj/PkmBacks/Ratt/Six(src.client)
		src.UpdateSwitch()
	CreateCateMe2()
		new/obj/PkmBacks/Cate/One(src.client)
		new/obj/PkmBacks/Cate/Two(src.client)
		new/obj/PkmBacks/Cate/Three(src.client)
		new/obj/PkmBacks/Cate/Four(src.client)
		new/obj/PkmBacks/Cate/Five(src.client)
		new/obj/PkmBacks/Cate/Six(src.client)
		src.UpdateSwitch()
	CreateSlashMe2()
		new/obj/PkmBacks/Slash/One(src.client)
		new/obj/PkmBacks/Slash/Two(src.client)
		new/obj/PkmBacks/Slash/Three(src.client)
		new/obj/PkmBacks/Slash/Four(src.client)
		new/obj/PkmBacks/Slash/Five(src.client)
		new/obj/PkmBacks/Slash/Six(src.client)
		src.UpdateSwitch()
	CreateSandMe2()
		new/obj/PkmBacks/Sand/One(src.client)
		new/obj/PkmBacks/Sand/Two(src.client)
		new/obj/PkmBacks/Sand/Three(src.client)
		new/obj/PkmBacks/Sand/Four(src.client)
		src.UpdateSwitch()
	CreateRaiMe2()
		new/obj/PkmBacks/Rai/One(src.client)
		new/obj/PkmBacks/Rai/Two(src.client)
		new/obj/PkmBacks/Rai/Three(src.client)
		new/obj/PkmBacks/Rai/Four(src.client)
		new/obj/PkmBacks/Rai/Five(src.client)
		new/obj/PkmBacks/Rai/Six(src.client)
		new/obj/PkmBacks/Rai/Seven(src.client)
		src.UpdateSwitch()
	CreatePikaMe2()
		new/obj/PkmBacks/Pika/One(src.client)
		new/obj/PkmBacks/Pika/Two(src.client)
		new/obj/PkmBacks/Pika/Three(src.client)
		new/obj/PkmBacks/Pika/Four(src.client)
		new/obj/PkmBacks/Pika/Five(src.client)
		new/obj/PkmBacks/Pika/Six(src.client)
		new/obj/PkmBacks/Pika/Seven(src.client)
		src.UpdateSwitch()
	CreateArbMe2()
		new/obj/PkmBacks/Arb/One(src.client)
		new/obj/PkmBacks/Arb/Two(src.client)
		new/obj/PkmBacks/Arb/Three(src.client)
		new/obj/PkmBacks/Arb/Four(src.client)
		new/obj/PkmBacks/Arb/Five(src.client)
		new/obj/PkmBacks/Arb/Six(src.client)
		new/obj/PkmBacks/Arb/Seven(src.client)
		new/obj/PkmBacks/Arb/Eight(src.client)
		new/obj/PkmBacks/Arb/Nine(src.client)
		src.UpdateSwitch()
	CreateEkMe2()
		new/obj/PkmBacks/Ek/One(src.client)
		new/obj/PkmBacks/Ek/Two(src.client)
		new/obj/PkmBacks/Ek/Three(src.client)
		new/obj/PkmBacks/Ek/Four(src.client)
		new/obj/PkmBacks/Ek/Five(src.client)
		new/obj/PkmBacks/Ek/Six(src.client)
		new/obj/PkmBacks/Ek/Seven(src.client)
		new/obj/PkmBacks/Ek/Eight(src.client)
		src.UpdateSwitch()
	CreateSpearMe2()
		new/obj/PkmBacks/Spear/One(src.client)
		new/obj/PkmBacks/Spear/Two(src.client)
		new/obj/PkmBacks/Spear/Three(src.client)
		new/obj/PkmBacks/Spear/Four(src.client)
		new/obj/PkmBacks/Spear/Five(src.client)
		new/obj/PkmBacks/Spear/Six(src.client)
		new/obj/PkmBacks/Spear/Seven(src.client)
		src.UpdateSwitch()
	CreateFearMe2()
		new/obj/PkmBacks/Fear/One(src.client)
		new/obj/PkmBacks/Fear/Two(src.client)
		new/obj/PkmBacks/Fear/Three(src.client)
		new/obj/PkmBacks/Fear/Four(src.client)
		new/obj/PkmBacks/Fear/Five(src.client)
		new/obj/PkmBacks/Fear/Six(src.client)
		new/obj/PkmBacks/Fear/Seven(src.client)
		new/obj/PkmBacks/Fear/Eight(src.client)
		new/obj/PkmBacks/Fear/Nine(src.client)
		src.UpdateSwitch()