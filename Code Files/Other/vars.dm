//Game Varriables

var
	PlayerNum = 0

mob/var
	//Tells us what music was playing..
	MusicIs = ""
	//PVP Vars
	PVPOp = 0
	PVPon = 0
	//In Game Var for Saving Puposes
	InGame = 0
	Admin=0
	Mute=0
	Money = 1000
	FontColor = "#FFFFFF"
	NameColor = "#FFFFFF"
	//Can Float on Water if FloatWater = 1
	FloatWater = 0
	//Talked to Mewtwo 1st Time
	FirstMewtwo = 0
	//How Many Clones discovered
	CloneNum = 0
	//Is currently a clone
	CloneATM = 0
	//The Pokemon you are cloned as
	CloneIam = null
	//Current Clone HP
	Hp1 = 0
	Hp2 = 0
	//Clones EXP
	Exp = 0
	Next = 0
	//Clone Level
	Clonelevel = 1
	//Current Clone Attack 1
	HasAtk1 = 0
	PPAtk1Used = 0
	PPAtk1Const = 0
	Atk1Pwr = 0
	Atk1Typ = ""
	Atk1hurt = 0
	//Current Clone Attack 2
	HasAtk2 = 0
	PPAtk2Used = 0
	PPAtk2Const = 0
	Atk2Pwr = 0
	Atk2Typ = ""
	Atk2hurt = 0
	//Current Clone Attack 3
	HasAtk3 = 0
	PPAtk3Used = 0
	PPAtk3Const = 0
	Atk3Pwr = 0
	Atk3Typ = ""
	Atk3hurt = 0
	//Current Clone Attack 4
	HasAtk4 = 0
	PPAtk4Used = 0
	PPAtk4Const = 0
	Atk4Pwr = 0
	Atk4Typ = ""
	Atk4hurt = 0
	//Owner of the Clone Mob
	CloneOwner
	//Has cloning device
	HASdevice = 0
	//Percent of data
	PercentC
	//Usr's List of PKM avaliable
	AvaliPKM = list()
	//PKM Data Percent Value
	DataPer = 0
	//Has already Cloned the pokemon
	HasIt
	//pkm Values
	Atk
	Def
	SpAtk
	SpDef
	Spd
	//EVs are the pkms highest stat and if deafeat a pokemon with ie. high atk,
	//will give 1 AtkEV to player
	//If when leveling, EV = 4, add +1 to that stat area
	//Up to 510 EV till leveling per stat
	HighestEV
	AtkEV
	DefEV
	SpAtkEV
	SpDefEV
	SpdEV
	HpEV
	//Effort Points Op Varsto add EP when Defeated
	AtkEP
	DefEP
	SpAtkEP
	SpDefEP
	SpdEP
	HpEP
	//IVs (Individual Values)
	AtkIV
	DefIV
	SpAtkIV
	SpDefIV
	SpdIV
	HpIV
	//Base Stat Values
	AtkBase
	DefBase
	SpAtkBase
	SpDefBase
	SpdBase
	HpBase
	//current EXP
	c_exp
	//needed ECXP
	n_exp
	//frozen var for non movement when placed in a battle
	frozen = 0

	//value to tell what pokemon it is for battle scene
	BtlSceneMe = ""
	//Pokemon Type
	PkmType1 = ""
	PkmType2 = ""
	//Special vaule reducing var for non damage attacks
	Atk1Special = ""
	Atk2Special = ""
	Atk3Special = ""
	Atk4Special = ""
	//Battle Logout Var
	BtlLogout = 0
	CanBattle = 0
	PkmIis = ""
	//Slot Positions For Clones
	Slot1 = 0
	Slot2 = 0
	Slot3 = 0
	Slot4 = 0
	Slot5 = 0
	Slot6 = 0
	//Player Slot
	PlayerSlot
	//NPC
	NPC = 0

var/client/CloneList = new/list()
var/tempList = list()
var/DelIs