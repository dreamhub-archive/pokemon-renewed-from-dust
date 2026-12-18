#define LOWER_TURF 2.1
#define MID_TURF 2.2
#define HIGH_TURF 2.5

turf/Gym
	Gym1
		icon = 'TurfZ.dmi'
		layer = HIGH_TURF
		density = 1
		Right
			BR
				icon_state = "GymBR"
			TR
				icon_state = "GymTR"
			MR
				icon_state = "GymMR"
		Middle
			TMR
				icon_state = "GymTMR"
			TML
				icon_state = "GymTML"
			MML
				icon_state = "GymMML"
			MMR
				icon_state = "GymMMR"
			BML
				icon_state = "GymBML"
		Left
			BL
				icon_state = "GymBL"
			TL
				icon_state = "GymTL"
			ML
				icon_state = "GymML"
	GymDoor
		icon = 'TurfZ.dmi'
		icon_state = "GymBMR"
		layer = HIGH_TURF
		density = 0
		Enter()
			usr.loc=locate(49,38,1)
	GymFloor
		icon = 'TurfZ.dmi'
		icon_state = "Floor"
		layer = LOWER_TURF
		density = 0

	GymLeave1
		density = 0
		layer = HIGH_TURF
		Enter()
			usr.loc=locate(72,96,1)


turf/Waters
	Water1
		icon = 'Water1.dmi'
		layer = MID_TURF
		Enter(mob/M)
			if(M.FloatWater==1)
				return 1
			else
				return 0
	Water2
		icon = 'Water2.dmi'
		layer = MID_TURF
		Enter(mob/M)
			if(M.FloatWater==1)
				return 1
			else
				return 0
	Water3
		icon = 'Water3.dmi'
		layer = MID_TURF
		Enter(mob/M)
			if(M.FloatWater==1)
				return 1
			else
				return 0
	WaterEdges
		icon = 'OutsideTurfs.dmi'
		layer = HIGH_TURF
		EdgeType1
			Enter(mob/M)
				if(M.FloatWater==1)
					return 1
				else
					return 0
			C1
				icon_state = "WaterEdgeC1"

			C2
				icon_state = "WaterEdgeC2"
			C3
				icon_state = "WaterEdgeC3"
			C4
				icon_state = "WaterEdgeC4"
			S1
				icon_state = "WaterEdgeS1"
			S2
				icon_state = "WaterEdgeS2"
			S3
				icon_state = "WaterEdgeS3"
			S4
				icon_state = "WaterEdgeS4"