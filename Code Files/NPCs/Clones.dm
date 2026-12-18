mob/Clones
	Player_Icon
		density = 1
		Click()
			if(usr.CloneATM && src.CloneOwner == usr && usr.QuestBattle == 0)
				alert(usr, "Reverting back to Trainer form!", "Data Change")
				usr.icon = src.icon
				usr.icon_state = src.icon_state
				usr.CloneATM = 0
				usr.FloatWater = 0
				usr.CloneIam = null
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
			else
				return
	Bulba
		density = 1
		name = "Bulbasaur"
		icon = 'BulbaClone.dmi'
		icon_state = ""
		BtlSceneMe = "Bulba"
		PkmIis = "Bulbasaur"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Bulbasaur!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Bulbasaur!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Ivy
		density = 1
		name = "Ivysaur"
		icon = 'BulbaClone.dmi'
		icon_state = "ivy"
		BtlSceneMe = "Ivy"
		PkmIis = "Ivysaur"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Ivysaur!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Ivysaur!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.FloatWater = 0
				usr.icon = src.icon
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Venu
		density = 1
		name = "Venusaur"
		icon = 'BulbaClone.dmi'
		icon_state = "Venasaur"
		BtlSceneMe = "Venu"
		PkmIis = "Venusaur"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Venusaur!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Venusaur!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Char
		density = 1
		name = "Charmander"
		icon = 'CharClone.dmi'
		icon_state = ""
		BtlSceneMe = "Char"
		PkmIis = "Charmander"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Charmander!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Charmander!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Meleon
		density = 1
		name = "Charmeleon"
		icon = 'CharClone.dmi'
		icon_state = "meleon"
		BtlSceneMe = "Meleon"
		PkmIis = "Charmeleon"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Charmeleon!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Charmeleon!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Zard
		density = 1
		name = "Charizard"
		icon = 'CharClone.dmi'
		icon_state = "zard"
		BtlSceneMe = "Zard"
		PkmIis = "Charizard"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Charizard!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Charizard!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Squirt
		density = 1
		name = "Squirtle"
		icon = 'SquirtClone.dmi'
		icon_state = ""
		BtlSceneMe = "Squirt"
		PkmIis = "Squirtle"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Squirtle!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Squirtle!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Wartor
		density = 1
		name = "Wartortle"
		icon = 'SquirtClone.dmi'
		icon_state = "war"
		BtlSceneMe = "Wartor"
		PkmIis = "Wartortle"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Wartortle!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Wartortle!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Blast
		density = 1
		name = "Bastoise"
		icon = 'SquirtClone.dmi'
		icon_state = "blas"
		BtlSceneMe = "Blast"
		PkmIis = "Blastoise"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Bastoise!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Blastoise!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Cater
		density = 1
		name = "Caterpie"
		icon = 'CaterClone.dmi'
		icon_state = ""
		BtlSceneMe = "Cater"
		PkmIis = "Caterpie"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Caterpie!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1)
				alert(usr,"Data Change Initiated! Cloning into Caterpie!", "Data Change" && usr.QuestBattle == 0)
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Meta
		density = 1
		name = "Metapod"
		icon = 'CaterClone.dmi'
		icon_state = "meta"
		BtlSceneMe = "Meta"
		PkmIis = "Metapod"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Metapod!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Metapod!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Butter
		density = 1
		name = "Butterfree"
		icon = 'CaterClone.dmi'
		icon_state = "free"
		BtlSceneMe = "Butter"
		PkmIis = "Butterfree"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Butterfree!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Butterfree!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Weed
		density = 1
		name = "Weedle"
		icon = 'WeedClone.dmi'
		icon_state = ""
		BtlSceneMe = "Weed"
		PkmIis = "Weedle"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Weedle!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Weedle!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Kaku
		density = 1
		name = "Kakuna"
		icon = 'WeedClone.dmi'
		icon_state = "kaku"
		BtlSceneMe = "Kaku"
		PkmIis = "Kakuna"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Kakuna!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Kakuna!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Bee
		density = 1
		name = "Beedrill"
		icon = 'WeedClone.dmi'
		icon_state = "bee"
		BtlSceneMe = "Bee"
		PkmIis = "Beedrill"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Beedrill!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Beedrill!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Pidgey
		density = 1
		name = "Pidgey"
		icon = 'PidgClone.dmi'
		icon_state = "pidgey"
		BtlSceneMe = "Pidgey"
		PkmIis = "Pidgey"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Pidgey!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Pidgey!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Pidgeotto
		density = 1
		name = "Pidgeotto"
		icon = 'PidgClone.dmi'
		icon_state = "pidgeotto"
		BtlSceneMe = "Pidgeotto"
		PkmIis = "Pidgeotto"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Pidgeotto!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Pidgeotto!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Pidgeot
		density = 1
		name = "Pidgeot"
		icon = 'PidgClone.dmi'
		icon_state = "pidgeot"
		BtlSceneMe = "Pidgeot"
		PkmIis = "Pidgeot"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Pidgeot!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Pidgeot!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Ratt
		density = 1
		name = "Rattata"
		icon = 'RattaClone.dmi'
		icon_state = "rattata"
		BtlSceneMe = "Ratt"
		PkmIis = "Rattata"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Rattata!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Rattata!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Cate
		density = 1
		name = "Raticate"
		icon = 'RattaClone.dmi'
		icon_state = "raticate"
		BtlSceneMe = "Cate"
		PkmIis = "Raticate"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Raticate!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Raticate!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Spear
		density = 1
		name = "Spearow"
		icon = 'SpearClone.dmi'
		icon_state = "spearrow"
		BtlSceneMe = "Spear"
		PkmIis = "Spearow"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Spearow!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Spearow!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Fear
		density = 1
		name = "Fearow"
		icon = 'SpearClone.dmi'
		icon_state = "fearow"
		BtlSceneMe = "Fear"
		PkmIis = "Fearow"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Fearow!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Fearow!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 1
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Ek
		density = 1
		name = "Ekans"
		icon = 'EkClone.dmi'
		icon_state = "ekans"
		BtlSceneMe = "Ek"
		PkmIis = "Ekans"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Ekans!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Ekans!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Arb
		density = 1
		name = "Arbok"
		icon = 'EkClone.dmi'
		icon_state = "arbok"
		BtlSceneMe = "Arb"
		PkmIis = "Arbok"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Arbok!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Arbok!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Pika
		density = 1
		name = "Pikachu"
		icon = 'PikaClone.dmi'
		icon_state = "pikachu"
		BtlSceneMe = "Pika"
		PkmIis = "Pikachu"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Pikachu!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Pikachu!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Rai
		density = 1
		name = "Raichu"
		icon = 'PikaClone.dmi'
		icon_state = "raichu"
		BtlSceneMe = "Rai"
		PkmIis = "Raichu"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Raichu!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Raichu!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Sand
		density = 1
		name = "Sandshrew"
		icon = 'SandClone.dmi'
		icon_state = "sandshrew"
		BtlSceneMe = "Sand"
		PkmIis = "Sandshrew"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Sandshrew!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Sandshrew!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Slash
		density = 1
		name = "Sandslash"
		icon = 'SandClone.dmi'
		icon_state = "sandslash"
		BtlSceneMe = "Slash"
		PkmIis = "Sandslash"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Sandslash!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Sandslash!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	NidoranF
		density = 1
		name = "NidoranF"
		icon = 'NidoF.dmi'
		icon_state = "nidoranF"
		BtlSceneMe = "NidoF"
		PkmIis = "NidoranF"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Nidoran!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Nidoran!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Rina
		density = 1
		name = "Nidorina"
		icon = 'NidoF.dmi'
		icon_state = "nidorina"
		BtlSceneMe = "Nidorina"
		PkmIis = "Nidorina"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Nidorina!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Nidorina!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
	Queen
		density = 1
		name = "Nidoqueen"
		icon = 'NidoF.dmi'
		icon_state = "nidoqueen"
		BtlSceneMe = "Nidoqueen"
		PkmIis = "Nidoqueen"
		Click()
			if(usr.CloneATM && usr.CloneATM != src && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Nidoqueen!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.CloneATM==0 && src.CloneOwner == usr && src.Hp1 >= 1 && usr.QuestBattle == 0)
				alert(usr,"Data Change Initiated! Cloning into Nidoqueen!", "Data Change")
				usr.CloneATM = 1
				usr.CloneIam = src
				usr.icon = src.icon
				usr.FloatWater = 0
				usr.icon_state = src.icon_state
				return
			if(usr.QuestBattle == 1)
				alert(usr, "You are on a Quest are are unable to Data Change at this time!", "Data Change")
				return
