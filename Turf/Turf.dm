//All the turf needed in the map

#define LOWER_TURF 2.1
#define MID_TURF 2.2
#define HIGH_TURF 2.5

turf/Signs
	icon = 'OutsideTurfs.dmi'
	Sign1
		density = 1
		layer = MID_TURF
		icon_state = "Sign"
		verb/Look()
			set src in oview(1)
			set name = "Read"
			alert("Turmoil Cave- Watch your Step!")
			return

turf
	densityCover
		density = 1
		layer = HIGH_TURF

turf
	Ladder
		density = 0
		icon = 'Ladder.dmi'
		layer = MID_TURF
		Up
			icon_state = "Up"
		Down
			icon_state = "Down"
	CaveOpening
		density = 0
		layer = MID_TURF
		icon = 'CaveOpening.dmi'
		L
			icon_state = "L"
		R
			icon_state = "R"
		L2
			icon_state = "L2"
		R2
			icon_state = "R2"
	DirtEdges
		density = 0
		layer = MID_TURF
		icon = 'DirtEdges.dmi'
		L
			icon_state = "L"
		R
			icon_state = "R"
		T
			icon_state = "T"
		B
			icon_state = "B"
		BL
			icon_state = "BL"
		BR
			icon_state = "BR"
		TL
			icon_state = "TL"
		TR
			icon_state = "TR"

turf/Teleporters/Z_2
	Cave1Town2OUT2_4_12
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(4,12,2)
	CaveOpeningTown2Cave1IN_76_39
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(76,39,2)
	CaveOpeningTown2Cave1IN2_9_12
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(9,12,2)
			usr.MusicIs = "Cave"
			if(usr.MusicOn == 1)
				usr << sound('Cave.mid',1, channel = 1)
	CaveOpeningTown2Cave1OUT_44_58
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(44,58,2)
			usr.MusicIs = "City"
			if(usr.MusicOn == 1)
				usr << sound('City1.mid',1, channel = 1)
	Ladder1Cave1IN_41_7
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(37,14,1)
	Ladder2Cave1OUT
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(29,14,1)
	Ladder2Cave1IN
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(69,54,1)
	Ladder1Cave1OUT_6_5
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(27,5,1)
	CaveOpening2_OUT
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(75,72,1)
	CaveOpening2_IN
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(25,17,1)
	House1IN_62_36
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(18,10,1)
			usr.MusicIs = "House"
			if(usr.MusicOn == 1)
				usr << sound('House.mid',1, channel = 1)
	House1OUT_22_33
		density = 0
		layer = HIGH_TURF
		Enter()
			if(usr.NPC == 1)
				return 0
			else
				usr.loc=locate(11,67,1)
				usr.MusicIs = "City"
				if(usr.MusicOn == 1)
					usr << sound('City1.mid',1, channel = 1)

	Mat1Teleporter_36_41
		density = 0
		layer = HIGH_TURF
		Enter()
			if(usr.FirstMewtwo==1)
				alert("You need to talk to Mewtwo before you may leave!")
				return
			else
				usr.loc=locate(27,81,1)
				usr.MusicIs = "City"
				if(usr.MusicOn == 1)
					usr << sound('City1.mid',1, channel = 1)

	PC1TeleporterIN_46_20
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(7,18,1)
			usr.MusicIs = "PC"
			if(usr.MusicOn == 1)
				usr << sound('PC.mid',1, channel = 1)

	PC1TeleporterOUT_42_35
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(33,75,1)
			usr.MusicIs = "City"
			if(usr.MusicOn == 1)
				usr << sound('City1.mid',1, channel = 1)

	Mart1TeleporterIN_55_20
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(7,26,1)
			usr.MusicIs = "Mart"
			if(usr.MusicOn == 1)
				usr << sound('Mart.mid',1, channel = 1)

	Mart1TeleporterOUT_45_35
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(36,75,1)
			usr.MusicIs = "City"
			if(usr.MusicOn == 1)
				usr << sound('City1.mid',1, channel = 1)

	CaveOpening1TeleporterIN_10_3
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(29,3,1)
			usr.MusicIs = "Cave"
			if(usr.MusicOn == 1)
				usr << sound('Cave.mid',1, channel = 1)
	CaveOpening1TeleporterOUT_33_7
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(28,29,1)
			usr.MusicIs = "City"
			if(usr.MusicOn == 1)
				usr << sound('City1.mid',1, channel = 1)


	CaveOpening1
		density = 0
		layer = MID_TURF
		icon = 'OutsideTurfs.dmi'
		icon_state = "CaveEnterC"
	BlueCaveOpening1
		density = 0
		layer = MID_TURF
		icon = 'OutsideTurfs.dmi'
		icon_state = "BlueCaveEnterC"
	Mat1
		density = 0
		layer = MID_TURF
		icon = 'MatTurf.dmi'
	Mat2
		density = 0
		layer = MID_TURF
		icon = 'Mat2.dmi'
	PCOpening1
		density = 0
		layer = MID_TURF
		icon = 'PCicons.dmi'
		icon_state = "CB"
	House1Opening1
		density = 0
		layer = MID_TURF
		icon = 'House1.dmi'
		icon_state = "LB"
	MartOpening1
		density = 0
		layer = MID_TURF
		icon = 'MartIcons.dmi'
		icon_state = "CB"
	MewtwoLabDoor
		density = 0
		layer = MID_TURF
		icon = 'LabBuilding.dmi'
		icon_state = "LCB"
		Enter()
			usr.loc = locate(6,10,1)
			usr.MusicIs = "MLab"
			if(usr.MusicOn == 1)
				usr << sound('MewtwoLab.mid',1, channel = 1)


turf/IndoorObjects
	icon = 'HouseObjects.dmi'
	layer = MID_TURF
	Flame
		density = 1
		Bottom
			icon_state = "FlameBottom"
		Top
			icon_state = "FlameTop"
	BookShelf
		density = 1
		LB
			icon_state = "BookShelfLB"
		LT
			icon_state = "BookShelfLT"
		RB
			icon_state = "BookShelfRB"
		RT
			icon_state = "BookShelfRT"
turf/BGs
	GrassBG
		density = 0
		layer = LOWER_TURF
		icon = 'GrassBG.dmi'
	CaveBG
		density = 0
		layer = LOWER_TURF
		icon = 'CaveBG.dmi'
	CaveInsideBG
		density = 0
		layer = LOWER_TURF
		icon = 'InsideCaveBG.dmi'
	MartBG
		density = 0
		layer = LOWER_TURF
		icon = 'MartBG.dmi'
	TallGrassBG
		density = 0
		layer = LOWER_TURF
		icon = 'TallGrassBG.dmi'
	PCBG
		density = 0
		layer = LOWER_TURF
		icon = 'PCBG.dmi'
	MewtwoFloor
		density = 0
		layer = LOWER_TURF
		icon = 'MewtwosFloor.dmi'
	HouseFloor
		density = 0
		layer = LOWER_TURF
		icon = 'HouseBG.dmi'


turf/Buildings
	MewtwoLab
		density = 1
		layer = MID_TURF
		icon = 'LabBuilding.dmi'
		L
			LB
				icon_state = "LB"
			LT
				icon_state = "LT"
			LM
				icon_state = "LM"
		LC
			LCM
				icon_state = "LCM"
			LCT
				icon_state = "LCT"
		RC
			RCB
				icon_state = "RCB"
			RCM
				icon_state = "RCM"
			RCT
				icon_state = "RCT"
		R
			RB
				icon_state = "RB"
			RM
				icon_state = "RM"
			RT
				icon_state = "RT"
	PCTurf
		density = 1
		layer = MID_TURF
		icon= 'PCicons.dmi'
		L
			LB
				icon_state = "LB"
			LT
				icon_state = "LT"
			LM
				icon_state = "LM"
		R
			RB
				icon_state = "RB"
			RT
				icon_state = "RT"
			RM
				icon_state = "RM"
		C
			CT
				icon_state = "CT"
			CM
				icon_state = "CM"
	House1
		density = 1
		layer = MID_TURF
		icon= 'House1.dmi'
		L
			LT
				icon_state = "LT"
			LM
				icon_state = "LM"
		R
			RT
				icon_state = "RT"
			RM
				icon_state = "RM"
			RB
				icon_state = "RB"
		C
			CT
				icon_state = "CT"
			CM
				icon_state = "CM"
			CB
				icon_state = "CB"
	MartTurf
		density = 1
		layer = MID_TURF
		icon = 'MartIcons.dmi'
		L
			LT
				icon_state = "LT"
			LB
				icon_state = "LB"
			LM
				icon_state = "LM"
		C
			CT
				icon_state = "CT"
			CM
				icon_state = "CM"
		R
			RT
				icon_state = "RT"
			RM
				icon_state = "RM"
			RB
				icon_state = "RB"
turf/PCFurniture
	density = 1
	layer = MID_TURF
	icon = 'PCFurniture.dmi'
	Counter
		LB
			icon_state = "CountLB"
		LT
			icon_state = "CountLT"
		MB
			icon_state = "CountMB"
		MT
			icon_state = "CountMT"
		RB
			icon_state = "CountRB"
		RM
			icon_state = "CountRM"
		RT
			icon_state = "CountRT"

turf/MartFurniture
	density = 1
	layer = MID_TURF
	icon = 'MartFurniture.dmi'
	Counter
		RB
			icon_state = "CountRB"
		RT
			icon_state = "CountRT"
		MT
			icon_state = "CountMT"
		LB
			icon_state = "CountLB"
		LT
			icon_state = "CountLT"

turf/OutsideTurfGround
	Grass1
		density = 0
		layer = LOWER_TURF
		icon = 'Grass1.dmi'

turf/OutsideTurfObjects
	icon = 'OutsideTurfs.dmi'
	BattleGrass1
		density = 0
		layer = MID_TURF
		icon_state = "WildPkmGrass"
	CaveBlock
		density = 1
		layer = MID_TURF
		CaveBlock1
			TL
				icon_state = "CaveBlockTL"
			TC
				icon_state = "CaveBlockTC"
			TR
				icon_state = "CaveBlockTR"
			BL
				icon_state = "CaveBlockBL"
			BR
				icon_state = "CaveBlockBR"
			BC
				icon_state = "CaveBlockBC"
	Trees
		density = 1
		layer = MID_TURF
		Tree1
			P1
				icon_state = "Tree1P1"
			P2
				icon_state = "Tree1P2"
			P3
				icon_state = "Tree1P3"
			P4
				icon_state = "Tree1P4"
		Tree2
			BC
				icon_state = "Tree2BC"
			BR
				icon_state = "Tree2BR"
			BL
				icon_state = "Tree2BL"
			TL
				icon_state = "Tree2TL"
			TC
				icon_state = "Tree2TC"
			TR
				icon_state = "Tree2TR"
	Rock
		density = 1
		layer = MID_TURF
		Rock1
			icon_state = "Rock1"
		Rock2
			icon_state = "Rock2"
		Rock3
			icon_state = "Rock3"
	CaveOpening1
		Sides
			density = 1
			layer = MID_TURF
			L
				LB
					icon_state = "CaveEnterLEnd"
				LM
					icon_state = "CaveEnterLMid"
				LT
					icon_state = "CaveEnterLTop"
			R
				RB
					icon_state = "CaveEnterREnd"
				RM
					icon_state = "CaveEnterRMid"
				RT
					icon_state = "CaveEnterRTop"
			C
				CT
					icon_state = "CaveEnterCTop"
	BlueCaveOpening1
		Sides
			density = 1
			layer = MID_TURF
			L
				LB
					icon_state = "BlueCaveEnterLEnd"
				LM
					icon_state = "BlueCaveEnterLMid"
				LT
					icon_state = "BlueCaveEnterLTop"
			R
				RB
					icon_state = "BlueCaveEnterREnd"
				RM
					icon_state = "BlueCaveEnterRMid"
				RT
					icon_state = "BlueCaveEnterRTop"
			C
				CT
					icon_state = "BlueCaveEnterCTop"
	Wall
		density = 1
		layer = MID_TURF
		RockWall1
			R
				icon_state = "Wall1R"
			L
				icon_state = "Wall1L"
	Flower
		density = 0
		layer = MID_TURF
		Flower1
			icon_state = "Flower1"
		Flower2
			icon_state = "Flower2"
	Bush
		density = 0
		layer = MID_TURF
		Bush1
			icon_state = "Bush1"

turf/Furniture
	layer = MID_TURF
	Table1
		density = 1
		icon = 'Table.dmi'
	Chairs
		icon = 'Furniture.dmi'
		density = 0
		Chair1
			L
				icon_state = "Chair1L"
			R
				icon_state = "Chair1R"
		Chair2
			L
				icon_state = "Chair2L"
			R
				icon_state = "Chair2R"
turf/Patterns
	layer = LOWER_TURF
	Wood
		Wood1
			density = 0
			icon = 'Wood1.dmi'
		Wood2
			density = 0
			icon = 'Wood2.dmi'
		Wood3
			density = 0
			icon = 'Wood3.dmi'
		Wood4
			density = 0
			icon = 'Wood4.dmi'
	Marble
		Marble1
			density = 0
			icon = 'Marble1.dmi'
		Marble2
			density = 0
			icon = 'Marble2.dmi'
		Marble3
			density = 0
			icon = 'Marble3.dmi'
	Purple_Marble
		PurpleMarble1
			density = 0
			icon = 'PurpleMarble1.dmi'
	Black_Marble
		BlackMarble1
			density = 0
			icon = 'BlackMarble1.dmi'
		BlackMarble2
			density = 0
			icon = 'BlackMarble2.dmi'
	Patterns
		Ice
			density = 0
			icon = 'Ice.dmi'
		Carpet1
			density = 0
			icon = 'Carpet1.dmi'
		RedPattern1
			density = 0
			icon = 'RedPattern1.dmi'
		RockPattern1
			density = 0
			icon = 'RockPattern1.dmi'
		ColorPattern1
			density = 0
			icon = 'ColorPattern1.dmi'
		BluePattern1
			density = 0
			icon = 'BluePattern1.dmi'
		BluePattern2
			density = 0
			icon = 'BluePattern2.dmi'
		BluePattern3
			density = 0
			icon = 'BluePattern3.dmi'
		GreyPattern1
			density = 0
			icon = 'GreyPattern1.dmi'
		GreenPattern1
			density = 0
			icon = 'GreenPattern1.dmi'
		BrownPattern1
			density = 0
			icon = 'BrownPattern1.dmi'
		BrownPattern2
			density = 0
			icon = 'BrownPattern2.dmi'