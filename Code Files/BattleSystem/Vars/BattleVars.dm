
//Total EXP gained within the battle for use with EXP Gain Calculation after battle
mob/var/TotalEXPGain = 0

//Damage Weakness VAriable for use in Damage Calculation
mob/var/DmgWeakness = 1

//List of Pokemon who Battled
mob/var/Btd[0]

//List of Pokemon Fainted and Data Percentage
mob/var/PkmBtldData[0]

//List of Pokemon who Leveled
mob/var/PkmLvd[0]

//If its a wild pkm battle
mob/var/WildBtl = 0

//Money Ammount Gained in a PVP battle
mob/var/PVP_Money_Gain = 0

//If the Player who lost is Handing Over Money
//This is here in case the loser has too little money to give as prize money
mob/var/PVP_Handed_Over = 0

//If any mob Evolved
mob/var/some1Evolved = 0

//If any mob Leveled
mob/var/some1lvd = 0

//Slot Use Vars
mob/var
	Slot1Use = 0
	Slot2Use = 0
	Slot3Use = 0
	Slot4Use = 0
	Slot5Use = 0
	Slot6Use = 0

//Button Vars
mob
	var
		CanPreform = 1
		Button1 = 0
		Button2 = 0
		Button3 = 0
		Button4 = 0

//Number of Pokemon Able to Battle
mob/var/PkmCanBtlnum = 0

//Trainer Battle Vars
mob/var
	TrainerBattle = 0
	//Number of pkm trainer has
	TrainerPkmOps = 0
	NPCBattled1 = 0
	NPCBattled2 = 0
	TrainerPkm1is = ""
	TrainerPkm2is = ""
	TrainerPkm3is = ""
	TrainerPkm4is = ""
	TrainerPkm5is = ""
	TrainerPkm6is = ""
	//What pokemon is out
	TrainerPkmOutis = 0
	FirstOpOut = 0
	TrainerOpName = ""
	TrainerMoneyGain = 10

//Attack Learning Vars
mob/var
	HasLeechSeed = 0
	HasVineWhip = 0
	HasPoisonpowder = 0
	HasSleepPowder = 0
	HasTakeDown = 0
	HasRazorLeaf = 0
	HasGrowth = 0
	HasDoubleEdge = 0
	HasPetalDance = 0
	HasSynthesis = 0
	HasSolarBeam = 0
	HasEmber = 0
	HasDragonRage = 0
	HasScaryFace = 0
	HasFireFang = 0
	HasSlash = 0
	HasWingAttack = 0
	HasFlamethrower = 0
	HasHeatWave = 0
	HasFlareBlitz = 0
	HasWithdraw = 0
	HasWaterGun = 0
	HasBite = 0
	HasRapidSpin = 0
	HasWaterPulse = 0
	HasAquaTail = 0
	HasSkullBash = 0
	HasHydoPump = 0
	HasHarden = 0
	HasConfusionAtk = 0
	HasGust = 0
	HasPsybeam = 0
	HasTwineedle = 0
	HasRage = 0
	HasPursuit = 0
	HasPinMissle = 0
	HasAssurance = 0
	HasPoisonJab = 0
	HasBugBuzz = 0
	HasQuickAttack = 0
	HasTwister = 0
	HasAirSlash = 0
	HasHyperFang = 0
	HasSuckerPunch = 0
	HasCrunch = 0
	HasSuperFang = 0
	HasFuryAttack = 0
	HasAerialAce = 0
	HasDrillPeck = 0
	HasAcid = 0
	HasMudBomb = 0
	HasGunkShot = 0
	HasSlam = 0
	HasThunderbolt = 0
	HasDischarge = 0
	HasFeint = 0
	HasThunder = 0
	HasSwift = 0
	HasFurySwipes = 0
	HasRollout = 0
	HasCrushClaw = 0


mob
	var/tmp	// should always be tmp vars to avoid saving them with the mob
		atom/movable/HUDmeter/OpHPmeter
		atom/movable/HUDmeter/UrHPmeter
		atom/movable/HUDmeter/ExpMeter

mob/var
	WasInBattle = 0
	PkmThatBattled = 0
	WildPkmFieldLevel = 0
	PkmUseable = 0
	//Says ur in a PVP battle
	PVPing = 0
	//Var used in end battle hud proc
	//Used to reset Hp
	UFainted = 0
	//Values For Oponent
	OpHp1 = 0
	OpHp2 = 0
	OpAtk = 0
	OpDef = 0
	OpSpAtk = 0
	OpSpDef = 0
	OpSpd = 0
	OpHighestEV = 0
	OpAtkEV = 0
	OpDefEV = 0
	OpSpAtkEV = 0
	OpSpDefEV = 0
	OpSpdEV = 0
	OpHpEV = 0
	//Op IVs (Individual Values)
	OpAtkIV = 0
	OpDefIV = 0
	OpSpAtkIV = 0
	OpSpDefIV = 0
	OpSpdIV = 0
	OpHpIV = 0
	//Op Base Stat Values
	OpAtkBase = 0
	OpDefBase = 0
	OpSpAtkBase = 0
	OpSpDefBase = 0
	OpSpdBase = 0
	OpHpBase = 0
	OpLevel = 1
	//Op EP Values
	OpAtkEP = 0
	OpDefEP = 0
	OpSpAtkEP = 0
	OpSpDefEP = 0
	OpSpdEP = 0
	OpHpEP = 0
	//Temp Values for Self
	UHp1 = 0
	UHp2 = 0
	UAtk = 0
	UDef = 0
	USpAtk = 0
	USpDef = 0
	USpd = 0
	UHighestEV = 0
	UAtkEV = 0
	UDefEV = 0
	USpAtkEV = 0
	USpDefEV = 0
	USpdEV = 0
	UHpEV = 0
	//IVs (Individual Values)
	UAtkIV = 0
	UDefIV = 0
	USpAtkIV = 0
	USpDefIV = 0
	USpdIV = 0
	UHpIV = 0
	//Base Stat Values
	UAtkBase = 0
	UDefBase = 0
	USpAtkBase = 0
	USpDefBase = 0
	USpdBase = 0
	UHpBase = 0
	ULevel = 0
	//Oponents Types
	OType1 = ""
	OType2 = ""
	//Op Battle Status Vars
	OpAtkDwnLvl = 0
	OpDefDwnLvl = 0
	OpSpdDwnLvl = 0
	OpDefUpLvl = 0
	OpSleep = 0
	OpPoison = 0
	OpSleepTime = 0
	OpPoisonTime = 0
	OpHPloss = 0
	//Battle Status Vars- Self
	UAtkDwnLvl = 0
	UDefDwnLvl = 0
	USpdDwnLvl = 0
	UDefUpLvl = 0
	//Other Battle Status Vars
	HPgain = 0
	USpAtkUpLvl = 0
	TypeSame = 0
	AtkUse = 0
	WaitedAtk = 0
	WaitedAtkIs = 0
	//Var that Im in a quest and can battle randomly
	QuestBattle = 0
	//Quest Faint Var
	UFaintedQuest = 0
	//Say u completed Quest1
	Quest1Complete = 0
