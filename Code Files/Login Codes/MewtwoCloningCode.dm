mob/var/PkmOnMe = 1

//First the Cloning Machine Object

obj/Clone_Machine
	density = 1
	icon = 'CloningMacheine.dmi'
	R
		TR
			icon_state = "TR"
		BR
			icon_state = "BR"
	L
		TL
			icon_state = "TL"
		BL
			icon_state = "BL"

//BlackWall is to create an area for new mobs to be used in tabs, but blocked off on map & unseen

obj/BlackWall
	density = 1
	opacity = 1
	icon = 'BlackWalls.dmi'

//Now we add Mewtwo, the operator

mob/NPC/MewtwoOperator
	density = 1
	icon = 'MewtwoCloner.dmi'
	verb/Talk()
		set src in oview(1)
		if(usr.FirstMewtwo == 1)
			alert("Welcome to my Cloning Lab, I am Mewtwo. I have called you here to help me gather Pokeon Data for cloning.")
			alert("You received a Shifting Device!")
			usr.HASdevice = 1
			alert("I need Pokemon data to conduct some of my own needed research.. So far I have been able to create this Machine that will take Pokemon data and send it to your Shifting Device.")
			alert("When you battle and defeat pokemon, you will slowly gain data on that Pokemon. If you bring the compleated data here, I can add the cloned Pokemons Data to your shifting device.")
			alert("For now however, I will give you a choice of Bulbasaur, Charmander, or Squirtle as your first clone Pokemon.")
			switch(alert("What Clone Would You Like?","Cloning Menu","Bulbasaur","Charmander","Squirtle"))
				if("Bulbasaur")
					//Create an icon to revert back to human form stats tab
					var/mob/Clones/Player_Icon/P = new/mob/Clones/Player_Icon(usr)
					P.icon = usr.icon
					P.icon_state = usr.icon_state
					P.CloneOwner = usr
					P.name = "Human ([usr.name])"
					usr.GrantMedal("Bulbasaur Fan")

					//Create the Bulbasaur Icon for Stats tab
					var/mob/Clones/Bulba/A = new/mob/Clones/Bulba(usr)

					A.CloneOwner = usr
					A.name = "[A.name] ([usr.name])"
					usr.CloneNum += 1
					A.PkmIis = "Bulbasaur"

					//Add Pokemon Stats
					A.Clonelevel = 5
					A.Hp1 = 19
					A.Hp2 = 19
					A.Atk = 9
					A.Def = 9
					A.SpAtk = 11
					A.SpDef = 11
					A.Spd = 9

					//Add Exp
					A.Exp = 0
					A.Next = 50

					//EPs Given After Battle
					A.AtkEP = 0
					A.DefEP = 0
					A.SpAtkEP = 1
					A.SpDefEP = 0
					A.SpdEP = 0
					A.HpEP = 0

					//Highest EV
					A.HighestEV = "SpDef"

					A.AtkBase = 49
					A.DefBase = 49
					A.SpAtkBase = 65
					A.SpDefBase = 65
					A.SpdBase = 45
					A.HpBase = 45

					//Add Attacks
					A.HasAtk1 = "Tackle"
					A.PPAtk1Used = 35
					A.PPAtk1Const = 35
					A.Atk1Pwr = 35
					A.Atk1Typ = "Normal"
					A.Atk1hurt = 1
					//Add 2nd atk
					A.HasAtk2 = "Growl"
					A.PPAtk2Used = 40
					A.PPAtk2Const = 40
					A.Atk2Pwr = 0
					A.Atk2Typ = "Normal"
					A.Atk2hurt = 0
					A.Atk2Special = "Atk"

					A.PkmType1 = "Grass"
					A.PkmType2 = "Poison"

					//Adding Player and Pokemon to slots
					usr.PlayerSlot = P
					usr.Slot1 = A

					for(var/mob/PKMAvaliable/Bulba_1/D in usr.contents)
						D.DataPer = 100
						D.HasIt = 1

					usr.FirstMewtwo=0
					alert("Received Bulbasaur Clone!")
					return
				if("Charmander")
					//Create an icon to revert back to human form stats tab
					var/mob/Clones/Player_Icon/P = new/mob/Clones/Player_Icon(usr)
					P.icon = usr.icon
					P.icon_state = usr.icon_state
					P.CloneOwner = usr
					P.name = "Human ([usr.name])"
					usr.GrantMedal("Charmander Fan")


					//Create the Charmander Icon for Stats tab
					var/mob/Clones/Char/A = new/mob/Clones/Char(usr)

					A.CloneOwner = usr
					A.PkmIis = "Charmander"
					A.name = "[A.name] ([usr.name])"
					usr.CloneNum += 1

					//Add Pokemon Stats
					A.Clonelevel = 5
					A.Hp1 = 19
					A.Hp2 = 19
					A.Atk = 10
					A.Def = 9
					A.SpAtk = 11
					A.SpDef = 10
					A.Spd = 11

					//Add Exp
					A.Exp = 0
					A.Next = 50

					//Highest EV
					A.HighestEV = "Atk"


					A.AtkBase = 52
					A.DefBase = 43
					A.SpAtkBase = 60
					A.SpDefBase = 50
					A.SpdBase = 65
					A.HpBase = 39

					A.AtkEP = 0
					A.DefEP = 0
					A.SpAtkEP = 0
					A.SpDefEP = 0
					A.SpdEP = 1
					A.HpEP = 0

					//Add Attacks
					A.HasAtk1 = "Scratch"
					A.PPAtk1Used = 35
					A.PPAtk1Const = 35
					A.Atk1Pwr = 40
					A.Atk1Typ = "Normal"
					A.Atk1hurt = 1
					//Add 2nd atk
					A.HasAtk2 = "Growl"
					A.PPAtk2Used = 40
					A.PPAtk2Const = 40
					A.Atk2Pwr = 0
					A.Atk2Typ = "Normal"
					A.Atk2hurt = 0
					A.Atk2Special = "Atk"

					//Adding Player and Pokemon to slots
					usr.PlayerSlot = P
					usr.Slot1 = A

					A.PkmType1 = "Fire"
					for(var/mob/PKMAvaliable/Char_4/D in usr.contents)
						D.DataPer = 100
						D.HasIt = 1

					usr.FirstMewtwo=0
					alert("Received Charmander Clone!")
					return
				if("Squirtle")
					//Create an icon to revert back to human form stats tab
					var/mob/Clones/Player_Icon/P = new/mob/Clones/Player_Icon(usr)
					P.icon = usr.icon
					P.icon_state = usr.icon_state
					P.CloneOwner = usr
					P.name = "Human ([usr.name])"


					//Create the Squirtle Icon for Stats tab
					var/mob/Clones/Squirt/A = new/mob/Clones/Squirt(usr)

					A.CloneOwner = usr
					A.PkmIis = "Squirtle"
					A.name = "[A.name] ([usr.name])"
					usr.CloneNum += 1
					usr.GrantMedal("Squirtle Fan")

					//Add Pokemon Stats
					A.Clonelevel = 5
					A.Hp1 = 19
					A.Hp2 = 19
					A.Atk = 9
					A.Def = 11
					A.SpAtk = 10
					A.SpDef = 11
					A.Spd = 9

					//Add Exp
					A.Exp = 0
					A.Next = 50

					//Highest EV
					A.HighestEV = "Atk"


					A.AtkEP = 0
					A.DefEP = 1
					A.SpAtkEP = 0
					A.SpDefEP = 0
					A.SpdEP = 0
					A.HpEP = 0

					A.AtkBase = 48
					A.DefBase = 65
					A.SpAtkBase = 50
					A.SpDefBase = 64
					A.SpdBase = 43
					A.HpBase = 44

					A.HasAtk1 = "Tackle"
					A.PPAtk1Used = 35
					A.PPAtk1Const = 35
					A.Atk1Pwr = 35
					A.Atk1Typ = "Normal"
					A.Atk1hurt = 1
					//Add 2nd atk
					A.HasAtk2 = "Tail Whip"
					A.PPAtk2Used = 30
					A.PPAtk2Const = 30
					A.Atk2Pwr = 0
					A.Atk2Typ = "Normal"
					A.Atk2hurt = 0
					A.Atk2Special = "Def"

					//Adding Player and Pokemon to slots
					usr.PlayerSlot = P
					usr.Slot1 = A

					A.PkmType1 = "Water"
					for(var/mob/PKMAvaliable/Squirt_7/D in usr.contents)
						D.DataPer = 100
						D.HasIt = 1

					usr.FirstMewtwo=0
					alert("Received Squirtle Clone!")
					return
		else
			switch(alert("What would you like to do?","Cloning Menu","Clone Pokemon","Delete Clone Data","Cancel"))
				if("Clone Pokemon")
					var/who = list()
					for(var/mob/PKMAvaliable/Z in usr)
						if(Z.DataPer == 100 && Z.HasIt == 0)
							who += Z
					var/CloneWillBe = input("What Pokemon Would you like to Clone?","Cloning Menu") in who + list("Cancel")
					if(CloneWillBe == "Cancel")
						alert("Cloning Menu Closed", "Clone Data")
						return
					if(CloneWillBe:PkmIis == "Bulbasaur")
						var/mob/Clones/Bulba/A = new/mob/Clones/Bulba(usr)
						A.CloneOwner = usr
						A.PkmIis = "Bulbasaur"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 19
						A.Hp2 = 19
						A.Atk = 10
						A.Def = 9
						A.SpAtk = 9
						A.SpDef = 11
						A.Spd = 9

						//Highest EV
						A.HighestEV = "SpDef"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 1
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0


						A.AtkBase = 49
						A.DefBase = 49
						A.SpAtkBase = 65
						A.SpDefBase = 65
						A.SpdBase = 45
						A.HpBase = 45

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"

						A.PkmType1 = "Grass"
						A.PkmType2 = "Poison"

						for(var/mob/PKMAvaliable/Bulba_1/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Bulbasaur! Bulbasaur Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Bulbasaur!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Ivysaur")
						var/mob/Clones/Ivy/A = new/mob/Clones/Ivy(usr)

						A.CloneOwner = usr
						A.PkmIis = "Ivysaur"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 21
						A.Hp2 = 21
						A.Atk = 12
						A.Def = 11
						A.SpAtk = 11
						A.SpDef = 13
						A.Spd = 11

						//Highest EV
						A.HighestEV = "SpDef"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 1
						A.SpDefEP = 1
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 62
						A.DefBase = 63
						A.SpAtkBase = 80
						A.SpDefBase = 80
						A.SpdBase = 60
						A.HpBase = 60

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"
						//Add 3rd atk
						A.HasAtk3 = "Leech Seed"
						A.PPAtk3Used = 10
						A.PPAtk3Const = 10
						A.Atk3Pwr = 0
						A.Atk3Typ = "Grass"
						A.Atk3hurt = 0
						A.Atk3Special = "HPgain"

						A.PkmType1 = "Grass"
						A.PkmType2 = "Poison"

						for(var/mob/PKMAvaliable/Ivy_2/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned an Ivysaur! Ivysaur Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned an Ivysaur!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Venusaur")
						var/mob/Clones/Venu/A = new/mob/Clones/Venu(usr)

						A.CloneOwner = usr
						A.PkmIis = "Venusaur"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 23
						A.Hp2 = 23
						A.Atk = 14
						A.Def = 13
						A.SpAtk = 13
						A.SpDef = 15
						A.Spd = 13

						//Highest EV
						A.HighestEV = "SpDef"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 2
						A.SpDefEP = 1
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 82
						A.DefBase = 83
						A.SpAtkBase = 100
						A.SpDefBase = 100
						A.SpdBase = 80
						A.HpBase = 80

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"
						//Add 3rd atk
						A.HasAtk3 = "Leech Seed"
						A.PPAtk3Used = 10
						A.PPAtk3Const = 10
						A.Atk3Pwr = 0
						A.Atk3Typ = "Grass"
						A.Atk3hurt = 0
						A.Atk3Special = "HPgain"
						//Add 4th atk
						A.HasAtk4 = "Vine Whip"
						A.PPAtk4Used = 15
						A.PPAtk4Const = 15
						A.Atk4Pwr = 35
						A.Atk4Typ = "Grass"
						A.Atk4hurt = 1

						A.PkmType1 = "Grass"
						A.PkmType2 = "Poison"
						//Add Pokemon to slots or PC

						for(var/mob/PKMAvaliable/Venu_3/Z in usr)
							Z.HasIt = 1
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Venusaur! Venusaur Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Venusaur!", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Charmander")
						var/mob/Clones/Char/A = new/mob/Clones/Char(usr)

						A.CloneOwner = usr
						A.PkmIis = "Charmander"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Stats
						A.Clonelevel = 5
						A.Hp1 = 19
						A.Hp2 = 19
						A.Atk = 10
						A.Def = 9
						A.SpAtk = 11
						A.SpDef = 10
						A.Spd = 11

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Atk"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 1
						A.HpEP = 0


						A.AtkBase = 52
						A.DefBase = 43
						A.SpAtkBase = 60
						A.SpDefBase = 50
						A.SpdBase = 65
						A.HpBase = 39

						//Add Attacks
						A.HasAtk1 = "Scratch"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 40
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 1
						A.Atk2Special = "Atk"

						A.PkmType1 = "Fire"

						for(var/mob/PKMAvaliable/Char_4/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Charmander! Charmander Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Charmander", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Charmeleon")
						var/mob/Clones/Meleon/A = new/mob/Clones/Meleon(usr)

						A.CloneOwner = usr
						A.PkmIis = "Charmeleon"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 21
						A.Hp2 = 21
						A.Atk = 12
						A.Def = 10
						A.SpAtk = 11
						A.SpDef = 11
						A.Spd = 13

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 1
						A.SpDefEP = 0
						A.SpdEP = 1
						A.HpEP = 0

						A.AtkBase = 64
						A.DefBase = 58
						A.SpAtkBase = 80
						A.SpDefBase = 65
						A.SpdBase = 80
						A.HpBase = 58

						//Add Attacks
						A.HasAtk1 = "Scratch"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 40
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"
						//Add 3rd atk
						A.HasAtk3 = "Ember"
						A.PPAtk3Used = 25
						A.PPAtk3Const = 25
						A.Atk3Pwr = 40
						A.Atk3Typ = "Fire"
						A.Atk3hurt = 1

						A.PkmType1 = "Fire"

						for(var/mob/PKMAvaliable/Meleon_5/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Charmeleon! Charmeleon Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Charmeleon", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Charizard")

						var/mob/Clones/Zard/A = new/mob/Clones/Zard(usr)

						A.CloneOwner = usr
						A.PkmIis = "Charizard"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 23
						A.Hp2 = 23
						A.Atk = 14
						A.Def = 12
						A.SpAtk = 14
						A.SpDef = 13
						A.Spd = 15

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 3
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 84
						A.DefBase = 78
						A.SpAtkBase = 109
						A.SpDefBase = 85
						A.SpdBase = 100
						A.HpBase = 78

						//Add Attacks
						A.HasAtk1 = "Scratch"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 40
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"
						//Add 3rd atk
						A.HasAtk3 = "Ember"
						A.PPAtk3Used = 25
						A.PPAtk3Const = 25
						A.Atk3Pwr = 40
						A.Atk3Typ = "Fire"
						A.Atk3hurt = 1
						//Add 4th atk
						A.HasAtk4 = "Dragon Claw"
						A.PPAtk4Used = 15
						A.PPAtk4Const = 15
						A.Atk4Pwr = 80
						A.Atk4Typ = "Dragon"
						A.Atk4hurt = 1

						A.PkmType1 = "Fire"
						A.PkmType2 = "Flying"

						for(var/mob/PKMAvaliable/Zard_6/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Charizard! Charizard Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Charizard", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Squirtle")
						var/mob/Clones/Squirt/A = new/mob/Clones/Squirt(usr)

						A.CloneOwner = usr
						A.PkmIis = "Squirtle"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 19
						A.Hp2 = 19
						A.Atk = 9
						A.Def = 11
						A.SpAtk = 10
						A.SpDef = 11
						A.Spd = 9

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "SpDef"

						A.AtkEP = 0
						A.DefEP = 1
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 48
						A.DefBase = 65
						A.SpAtkBase = 50
						A.SpDefBase = 64
						A.SpdBase = 43
						A.HpBase = 44

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Tail Whip"
						A.PPAtk2Used = 30
						A.PPAtk2Const = 30
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Def"

						A.PkmType1 = "Water"

						for(var/mob/PKMAvaliable/Squirt_7/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Squirtle! Squirtle Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Squirtle", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Wartortle")
						var/mob/Clones/Wartor/A = new/mob/Clones/Wartor(usr)

						A.CloneOwner = usr
						A.PkmIis = "Wartortle"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 20
						A.Hp2 = 20
						A.Atk = 11
						A.Def = 13
						A.SpAtk = 11
						A.SpDef = 13
						A.Spd = 10

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "SpDef"

						A.AtkEP = 0
						A.DefEP = 1
						A.SpAtkEP = 0
						A.SpDefEP = 1
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 63
						A.DefBase = 80
						A.SpAtkBase = 65
						A.SpDefBase = 80
						A.SpdBase = 58
						A.HpBase = 59

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Tail Whip"
						A.PPAtk2Used = 30
						A.PPAtk2Const = 30
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Def"

						A.HasAtk3 = "Bubble"
						A.PPAtk3Used = 30
						A.PPAtk3Const = 30
						A.Atk3Pwr = 20
						A.Atk3Typ = "Water"
						A.Atk3hurt = 1

						A.PkmType1 = "Water"

						for(var/mob/PKMAvaliable/Wartor_8/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Wartortle! Wartortle Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Wartortle", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Blastoise")
						var/mob/Clones/Blast/A = new/mob/Clones/Blast(usr)

						A.CloneOwner = usr
						A.PkmIis = "Blastoise"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 22
						A.Hp2 = 22
						A.Atk = 13
						A.Def = 15
						A.SpAtk = 13
						A.SpDef = 15
						A.Spd = 12

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "SpDef"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 3
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 83
						A.DefBase = 100
						A.SpAtkBase = 85
						A.SpDefBase = 105
						A.SpdBase = 78
						A.HpBase = 79

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Tail Whip"
						A.PPAtk2Used = 30
						A.PPAtk2Const = 30
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Def"

						A.HasAtk3 = "Bubble"
						A.PPAtk3Used = 30
						A.PPAtk3Const = 30
						A.Atk3Pwr = 20
						A.Atk3Typ = "Water"
						A.Atk3hurt = 1

						//Add 4th atk
						A.HasAtk4 = "Flash Cannon"
						A.PPAtk4Used = 10
						A.PPAtk4Const = 10
						A.Atk4Pwr = 80
						A.Atk4Typ = "Steel"
						A.Atk4hurt = 1

						A.PkmType1 = "Water"

						for(var/mob/PKMAvaliable/Blast_9/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Blastoise! Blastoise Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Blastoise", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Caterpie")
						var/mob/Clones/Cater/A = new/mob/Clones/Cater(usr)

						A.CloneOwner = usr
						A.PkmIis = "Caterpie"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 19
						A.Hp2 = 19
						A.Atk = 8
						A.Def = 8
						A.SpAtk = 7
						A.SpDef = 7
						A.Spd = 9

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 2
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 30
						A.DefBase = 35
						A.SpAtkBase = 20
						A.SpDefBase = 20
						A.SpdBase = 45
						A.HpBase = 45

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "String Shot"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						//Bug
						A.Atk2Typ = "Grass"
						A.Atk2hurt = 0
						A.Atk2Special = "Spd"

						A.PkmType1 = "Bug"

						for(var/mob/PKMAvaliable/Cater_10/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Caterpie! Caterpie Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Caterpie", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Metapod")
						var/mob/Clones/Meta/A = new/mob/Clones/Meta(usr)

						A.CloneOwner = usr
						A.PkmIis = "Metapod"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 20
						A.Hp2 = 20
						A.Atk = 7
						A.Def = 10
						A.SpAtk = 7
						A.SpDef = 7
						A.Spd = 8

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 2
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 20
						A.DefBase = 55
						A.SpAtkBase = 25
						A.SpDefBase = 25
						A.SpdBase = 30
						A.HpBase = 50

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1

						//Add 2nd atk
						A.HasAtk2 = "Harden"
						A.PPAtk2Used = 30
						A.PPAtk2Const = 30
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "DefUp"

						A.PkmType1 = "Bug"

						for(var/mob/PKMAvaliable/Meta_11/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Metapod! Metapod Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Metapod", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Butterfree")
						var/mob/Clones/Butter/A = new/mob/Clones/Butter(usr)

						A.CloneOwner = usr
						A.PkmIis = "Butterfree"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 21
						A.Hp2 = 21
						A.Atk = 9
						A.Def = 10
						A.SpAtk = 13
						A.SpDef = 13
						A.Spd = 12

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 2
						A.SpDefEP = 1
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 45
						A.DefBase = 50
						A.SpAtkBase = 80
						A.SpDefBase = 80
						A.SpdBase = 70
						A.HpBase = 60

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk

						A.HasAtk2 = "Harden"
						A.PPAtk2Used = 30
						A.PPAtk2Const = 30
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "DefUp"

						//Add 3rd atk
						A.HasAtk3 = "Confusion"
						A.PPAtk3Used = 25
						A.PPAtk3Const = 25
						A.Atk3Pwr = 50
						A.Atk3Typ = "Psychc"
						A.Atk3hurt = 1

						A.PkmType1 = "Bug"
						A.PkmType2 = "Flying"

						for(var/mob/PKMAvaliable/Butter_12/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Butterfree! Butterfree Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Butterfree", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Weedle")
						var/mob/Clones/Weed/A = new/mob/Clones/Weed(usr)

						A.CloneOwner = usr
						A.PkmIis = "Weedle"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 19
						A.Hp2 = 19
						A.Atk = 8
						A.Def = 8
						A.SpAtk = 7
						A.SpDef = 7
						A.Spd = 10

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 1
						A.HpEP = 0

						A.AtkBase = 35
						A.DefBase = 30
						A.SpAtkBase = 20
						A.SpDefBase = 20
						A.SpdBase = 50
						A.HpBase = 40

						//Add Attacks
						A.HasAtk1 = "Poison Sting"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 15
						A.Atk1Typ = "Poison"
						A.Atk1hurt = 1

						//Add 2nd atk
						A.HasAtk2 = "String Shot"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						//Bug
						A.Atk2Typ = "Grass"
						A.Atk2hurt = 0
						A.Atk2Special = "Spd"

						A.PkmType1 = "Bug"
						A.PkmType2 = "Poison"

						for(var/mob/PKMAvaliable/Weed_13/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Weedle! Weedle Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Weedle", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Kakuna")
						var/mob/Clones/Kaku/A = new/mob/Clones/Kaku(usr)

						A.CloneOwner = usr
						A.PkmIis = "Kakuna"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 19
						A.Hp2 = 19
						A.Atk = 7
						A.Def = 10
						A.SpAtk = 7
						A.SpDef = 7
						A.Spd = 8

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Def"

						A.AtkEP = 0
						A.DefEP = 2
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 25
						A.DefBase = 50
						A.SpAtkBase = 25
						A.SpDefBase = 25
						A.SpdBase = 35
						A.HpBase = 45

						//Add Attacks
						A.HasAtk1 = "Poison Sting"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 15
						A.Atk1Typ = "Poison"
						A.Atk1hurt = 1

						//Add 2nd atk
						A.HasAtk2 = "String Shot"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						//Bug
						A.Atk2Typ = "Grass"
						A.Atk2hurt = 0
						A.Atk2Special = "Spd"

						A.PkmType1 = "Bug"
						A.PkmType2 = "Poison"

						for(var/mob/PKMAvaliable/Kaku_14/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Kakuna! Kakuna Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Kakuna", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Beedrill")
						var/mob/Clones/Bee/A = new/mob/Clones/Bee(usr)

						A.CloneOwner = usr
						A.PkmIis = "Beedrill"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 21
						A.Hp2 = 21
						A.Atk = 13
						A.Def = 9
						A.SpAtk = 9
						A.SpDef = 13
						A.Spd = 12

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Atk"

						A.AtkEP = 2
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 1
						A.SpdEP = 0
						A.HpEP = 0

						A.AtkBase = 80
						A.DefBase = 40
						A.SpAtkBase = 45
						A.SpDefBase = 80
						A.SpdBase = 75
						A.HpBase = 65

						//Add Attacks
						A.HasAtk1 = "Poison Sting"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 15
						A.Atk1Typ = "Poison"
						A.Atk1hurt = 1

						//Add 2nd atk
						A.HasAtk2 = "String Shot"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						//Bug
						A.Atk2Typ = "Grass"
						A.Atk2hurt = 0
						A.Atk2Special = "Spd"

						//Add 3rd atk
						A.HasAtk3 = "Harden"
						A.PPAtk3Used = 30
						A.PPAtk3Const = 30
						A.Atk3Pwr = 0
						A.Atk3Typ = "Normal"
						A.Atk3hurt = 0
						A.Atk3Special = "DefUp"

						A.PkmType1 = "Bug"
						A.PkmType2 = "Poison"

						for(var/mob/PKMAvaliable/Bee_15/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Beedrill! Beedrill Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Beedrill", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Pidgey")
						var/mob/Clones/Pidgey/A = new/mob/Clones/Pidgey(usr)

						A.CloneOwner = usr
						A.PkmIis = "Pidgey"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 19
						A.Hp2 = 19
						A.Atk = 9
						A.Def = 9
						A.SpAtk = 8
						A.SpDef = 8
						A.Spd = 10

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 1
						A.HpEP = 0

						A.AtkBase = 45
						A.DefBase = 40
						A.SpAtkBase = 35
						A.SpDefBase = 35
						A.SpdBase = 56
						A.HpBase = 40

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1

						A.PkmType1 = "Normal"
						A.PkmType2 = "Flying"

						for(var/mob/PKMAvaliable/Pidgey_16/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Pidgey! Pidgey Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Pidgey", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Pidgeotto")
						var/mob/Clones/Pidgeotto/A = new/mob/Clones/Pidgeotto(usr)

						A.CloneOwner = usr
						A.PkmIis = "Pidgeotto"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 21
						A.Hp2 = 21
						A.Atk = 11
						A.Def = 10
						A.SpAtk = 10
						A.SpDef = 10
						A.Spd = 12

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 2
						A.HpEP = 0

						A.AtkBase = 60
						A.DefBase = 55
						A.SpAtkBase = 50
						A.SpDefBase = 50
						A.SpdBase = 71
						A.HpBase = 63

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1

						//Add Attacks
						A.HasAtk2 = "Gust"
						A.PPAtk2Used = 35
						A.PPAtk2Const = 35
						A.Atk2Pwr = 40
						A.Atk2Typ = "Flying"
						A.Atk2hurt = 1

						A.PkmType1 = "Normal"
						A.PkmType2 = "Flying"

						for(var/mob/PKMAvaliable/Pidgeotto_17/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Pidgeotto! Pidgeotto Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Pidgeotto", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Pidgeot")
						var/mob/Clones/Pidgeot/A = new/mob/Clones/Pidgeot(usr)

						A.CloneOwner = usr
						A.PkmIis = "Pidgeot"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 23
						A.Hp2 = 23
						A.Atk = 13
						A.Def = 12
						A.SpAtk = 12
						A.SpDef = 12
						A.Spd = 14

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 3
						A.HpEP = 0

						A.AtkBase = 80
						A.DefBase = 75
						A.SpAtkBase = 70
						A.SpDefBase = 70
						A.SpdBase = 91
						A.HpBase = 83

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1

						//Add Attacks
						A.HasAtk2 = "Gust"
						A.PPAtk2Used = 35
						A.PPAtk2Const = 35
						A.Atk2Pwr = 40
						A.Atk2Typ = "Flying"
						A.Atk2hurt = 1

						//Add Attacks
						A.HasAtk3 = "Quick Attack"
						A.PPAtk3Used = 30
						A.PPAtk3Const = 30
						A.Atk3Pwr = 40
						A.Atk3Typ = "Normal"
						A.Atk3hurt = 1

						A.PkmType1 = "Normal"
						A.PkmType2 = "Flying"

						for(var/mob/PKMAvaliable/Pidgeot_18/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Pidgeot! Pidgeot Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Pidgeot", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Rattata")
						var/mob/Clones/Ratt/A = new/mob/Clones/Ratt(usr)

						A.CloneOwner = usr
						A.PkmIis = "Rattata"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 18
						A.Hp2 = 18
						A.Atk = 10
						A.Def = 8
						A.SpAtk = 7
						A.SpDef = 8
						A.Spd = 12

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 1
						A.HpEP = 0

						A.AtkBase = 56
						A.DefBase = 35
						A.SpAtkBase = 25
						A.SpDefBase = 35
						A.SpdBase = 72
						A.HpBase = 30

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1

						A.HasAtk2 = "Tail Whip"
						A.PPAtk2Used = 30
						A.PPAtk2Const = 30
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Def"

						A.PkmType1 = "Normal"

						for(var/mob/PKMAvaliable/Rattata_19/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Rattata! Rattata Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Rattata", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Raticate")
						var/mob/Clones/Cate/A = new/mob/Clones/Cate(usr)

						A.CloneOwner = usr
						A.PkmIis = "Raticate"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 20
						A.Hp2 = 20
						A.Atk = 13
						A.Def = 11
						A.SpAtk = 10
						A.SpDef = 12
						A.Spd = 14

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 2
						A.HpEP = 0

						A.AtkBase = 55
						A.DefBase = 81
						A.SpAtkBase = 60
						A.SpDefBase = 50
						A.SpdBase = 70
						A.HpBase = 97

						//Add Attacks
						A.HasAtk1 = "Tackle"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Tail Whip"
						A.PPAtk2Used = 30
						A.PPAtk2Const = 30
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Def"
						//Add Attacks
						A.HasAtk3 = "Quick Attack"
						A.PPAtk3Used = 30
						A.PPAtk3Const = 30
						A.Atk3Pwr = 40
						A.Atk3Typ = "Normal"
						A.Atk3hurt = 1

						A.PkmType1 = "Normal"

						for(var/mob/PKMAvaliable/Raticate_20/Z in usr)
							Z.HasIt = 1

						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Raticate! Raticate Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Raticate", "Clone Data")
						usr.AlivePkm += 1

						return
					if(CloneWillBe:PkmIis == "Spearow")
						var/mob/Clones/Spear/A = new/mob/Clones/Spear(usr)
						A.CloneOwner = usr
						A.PkmIis = "Spearow"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 19
						A.Hp2 = 19
						A.Atk = 11
						A.Def = 8
						A.SpAtk = 8
						A.SpDef = 8
						A.Spd = 12

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 1
						A.HpEP = 0


						A.AtkBase = 60
						A.DefBase = 30
						A.SpAtkBase = 31
						A.SpDefBase = 31
						A.SpdBase = 70
						A.HpBase = 40

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Peck"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Flying"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"

						A.PkmType1 = "Normal"
						A.PkmType2 = "Flying"

						for(var/mob/PKMAvaliable/Spear_21/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Spearow! Spearow Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Spearow!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Fearow")
						var/mob/Clones/Spear/A = new/mob/Clones/Spear(usr)
						A.CloneOwner = usr
						A.PkmIis = "Spearow"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 21
						A.Hp2 = 21
						A.Atk = 14
						A.Def = 11
						A.SpAtk = 11
						A.SpDef = 11
						A.Spd = 15

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 2
						A.HpEP = 0


						A.AtkBase = 90
						A.DefBase = 65
						A.SpAtkBase = 61
						A.SpDefBase = 61
						A.SpdBase = 100
						A.HpBase = 65

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Peck"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 35
						A.Atk1Typ = "Flying"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"

						A.PkmType1 = "Normal"
						A.PkmType2 = "Flying"

						for(var/mob/PKMAvaliable/Fear_22/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Fearow! Fearow Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Fearow!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Ekans")
						var/mob/Clones/Ek/A = new/mob/Clones/Ek(usr)
						A.CloneOwner = usr
						A.PkmIis = "Ekans"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 18
						A.Hp2 = 18
						A.Atk = 11
						A.Def = 9
						A.SpAtk = 9
						A.SpDef = 10
						A.Spd = 10

						//Highest EV
						A.HighestEV = "Atk"

						A.AtkEP = 1
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0


						A.AtkBase = 60
						A.DefBase = 44
						A.SpAtkBase = 40
						A.SpDefBase = 54
						A.SpdBase = 55
						A.HpBase = 35

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Wrap"
						A.PPAtk1Used = 20
						A.PPAtk1Const = 20
						A.Atk1Pwr = 15
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Leer"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Def"
						//Add 3rd atk
						A.HasAtk3 = "Poison Sting"
						A.PPAtk3Used = 35
						A.PPAtk3Const = 35
						A.Atk3Pwr = 15
						A.Atk3Typ = "Poison"
						A.Atk3hurt = 1

						A.PkmType1 = "Poison"
						A.PkmType2 = ""

						for(var/mob/PKMAvaliable/Ek_23/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Ekans! Ekans Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Ekans!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Arbok")
						var/mob/Clones/Arb/A = new/mob/Clones/Arb(usr)
						A.CloneOwner = usr
						A.PkmIis = "Arbok"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 21
						A.Hp2 = 21
						A.Atk = 13
						A.Def = 11
						A.SpAtk = 11
						A.SpDef = 12
						A.Spd = 13

						//Highest EV
						A.HighestEV = "Atk"

						A.AtkEP = 2
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0


						A.AtkBase = 85
						A.DefBase = 69
						A.SpAtkBase = 65
						A.SpDefBase = 79
						A.SpdBase = 80
						A.HpBase = 60

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Wrap"
						A.PPAtk1Used = 20
						A.PPAtk1Const = 20
						A.Atk1Pwr = 15
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Leer"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Def"
						//atk 3
						A.HasAtk3 = "Bite"
						A.PPAtk3Used = 25
						A.PPAtk3Const = 25
						A.Atk3Pwr = 60
						A.Atk3Typ = "Dark"
						A.Atk3hurt = 1

						A.PkmType1 = "Poison"
						A.PkmType2 = ""

						for(var/mob/PKMAvaliable/Arb_24/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned an Arbok! Arbok Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned an Arbok!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Pikachu")
						var/mob/Clones/Pika/A = new/mob/Clones/Pika(usr)
						A.CloneOwner = usr
						A.PkmIis = "Pikachu"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 18
						A.Hp2 = 18
						A.Atk = 10
						A.Def = 8
						A.SpAtk = 10
						A.SpDef = 9
						A.Spd = 14

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 2
						A.HpEP = 0


						A.AtkBase = 55
						A.DefBase = 30
						A.SpAtkBase = 50
						A.SpDefBase = 40
						A.SpdBase = 90
						A.HpBase = 35

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Thundershock"
						A.PPAtk1Used = 30
						A.PPAtk1Const = 30
						A.Atk1Pwr = 40
						A.Atk1Typ = "Electr"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"


						A.PkmType1 = "Electr"
						A.PkmType2 = ""

						for(var/mob/PKMAvaliable/Pika_25/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Pikachu! Pikachu Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Pikachu!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Raichu")
						var/mob/Clones/Rai/A = new/mob/Clones/Rai(usr)
						A.CloneOwner = usr
						A.PkmIis = "Raichu"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 21
						A.Hp2 = 21
						A.Atk = 14
						A.Def = 10
						A.SpAtk = 14
						A.SpDef = 13
						A.Spd = 15

						//Highest EV
						A.HighestEV = "Spd"

						A.AtkEP = 0
						A.DefEP = 0
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 3
						A.HpEP = 0


						A.AtkBase = 90
						A.DefBase = 55
						A.SpAtkBase = 90
						A.SpDefBase = 80
						A.SpdBase = 100
						A.HpBase = 60

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Thundershock"
						A.PPAtk1Used = 30
						A.PPAtk1Const = 30
						A.Atk1Pwr = 40
						A.Atk1Typ = "Electr"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Growl"
						A.PPAtk2Used = 40
						A.PPAtk2Const = 40
						A.Atk2Pwr = 0
						A.Atk2Typ = "Normal"
						A.Atk2hurt = 0
						A.Atk2Special = "Atk"
							//Add Attacks
						A.HasAtk3 = "Thunderbolt"
						A.PPAtk3Used = 15
						A.PPAtk3Const = 15
						A.Atk3Pwr = 95
						A.Atk3Typ = "Electr"
						A.Atk3hurt = 1

						A.HasAtk4 = "Quick Attack"
						A.PPAtk4Used = 30
						A.PPAtk4Const = 30
						A.Atk4Pwr = 40
						A.Atk4Typ = "Normal"
						A.Atk4hurt = 1


						A.PkmType1 = "Electr"
						A.PkmType2 = ""

						for(var/mob/PKMAvaliable/Rai_26/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Raichu! Raichu Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Raichu!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Sandshrew")
						var/mob/Clones/Sand/A = new/mob/Clones/Sand(usr)
						A.CloneOwner = usr
						A.PkmIis = "Sandshrew"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 20
						A.Hp2 = 20
						A.Atk = 12
						A.Def = 13
						A.SpAtk = 7
						A.SpDef = 8
						A.Spd = 9

						//Highest EV
						A.HighestEV = "Def"

						A.AtkEP = 0
						A.DefEP = 1
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0


						A.AtkBase = 75
						A.DefBase = 85
						A.SpAtkBase = 20
						A.SpDefBase = 30
						A.SpdBase = 40
						A.HpBase = 50

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Scratch"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 40
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1

						A.PkmType1 = "Ground"
						A.PkmType2 = ""

						for(var/mob/PKMAvaliable/Sand_27/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Sandshrew! Sandshrew Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Sandshrew!", "Clone Data")
						usr.AlivePkm += 1
						return
					if(CloneWillBe:PkmIis == "Sandslash")
						var/mob/Clones/Slash/A = new/mob/Clones/Slash(usr)
						A.CloneOwner = usr
						A.PkmIis = "Sandslash"
						A.name = "[A.name] ([usr.name])"
						usr.CloneNum += 1

						//Add Pokemon Stats
						A.Clonelevel = 5
						A.Hp1 = 22
						A.Hp2 = 22
						A.Atk = 15
						A.Def = 16
						A.SpAtk = 9
						A.SpDef = 10
						A.Spd = 11

						//Highest EV
						A.HighestEV = "Def"

						A.AtkEP = 0
						A.DefEP = 2
						A.SpAtkEP = 0
						A.SpDefEP = 0
						A.SpdEP = 0
						A.HpEP = 0


						A.AtkBase = 100
						A.DefBase = 110
						A.SpAtkBase = 45
						A.SpDefBase = 55
						A.SpdBase = 65
						A.HpBase = 75

						//Add Exp
						A.Exp = 0
						A.Next = 50

						//Add Attacks
						A.HasAtk1 = "Scratch"
						A.PPAtk1Used = 35
						A.PPAtk1Const = 35
						A.Atk1Pwr = 40
						A.Atk1Typ = "Normal"
						A.Atk1hurt = 1
						//Add 2nd atk
						A.HasAtk2 = "Poison Sting"
						A.PPAtk2Used = 35
						A.PPAtk2Const = 35
						A.Atk2Pwr = 15
						A.Atk2Typ = "Poison"
						A.Atk2hurt = 1


						A.PkmType1 = "Ground"
						A.PkmType2 = ""

						for(var/mob/PKMAvaliable/Slash_28/Z in usr)
							Z.HasIt = 1
						//Add Pokemon to slots or PC
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6)
							alert(usr, "Cloning Compleate! Cloned a Sandslash! Sandslash Clone was transfered to your PC Box","Clone Data")
							return
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 && usr.Slot6 == 0)
							usr.Slot6 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot5 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot4 = A
						if(usr.Slot1 && usr.Slot2 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot3 = A
						if(usr.Slot1 && usr.Slot2 == 0 && usr.Slot3 == 0 && usr.Slot4 == 0 && usr.Slot5 == 0 && usr.Slot6 == 0)
							usr.Slot2 = A
						alert(usr, "Cloning Compleate! Cloned a Sandslash!", "Clone Data")
						usr.AlivePkm += 1
						return
				if("Delete Clone Data")
					if(usr.CloneNum == 1)
						alert("You cannot delete your last clone!", "Clone Data")
						return
					else
						for(var/mob/PKMAvaliable/C in usr.contents)
							if(C.HasIt == 1)
								var/dWho = list()
								dWho += C
								var/mob/A = input("What clone would you like to delete?") in dWho + "Cancel"
								if(A == "Cancel")
									alert("Deletion Canceled!","Clone Data")
									return
								else
									if(A.name == "Bulbbasaur")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Bulba/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Bulba_1/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Ivysaur")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Ivy/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Ivy_2/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Venusaur")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Venu/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Venu_3/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Charmander")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Char/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Char_4/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Charmeleon")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Meleon/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Meleon_5/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Charizard")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Zard/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Zard_6/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Squirtle")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Squirt/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Squirt_7/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Wartortle")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Wartor/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Wartor_8/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Bastoise")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Blast/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Blast_9/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Caterpie")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Cater/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Cater_10/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Metapod")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Meta/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Meta_11/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Butterfree")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Butter/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Butter_12/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Weedle")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Weed/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Weed_13/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Kakuna")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Kaku/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Kaku_14/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Beedrill")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Bee/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Bee_15/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Pidgey")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Pidgey/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Pidgey_16/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Pidgeotto")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Pidgeotto/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Pidgeotto_17/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Pidgeot")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Pidgeot/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Pidgeot_18/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Rattata")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Ratt/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Rattata_19/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Raticate")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Cate/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Raticate_20/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Spearow")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Spear/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Spear_21/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
									if(A.name == "Fearow")
										switch(input("Are you sure you would like to delete the [A.name] Clone?", "Clone Data") in list ("Yes","No"))
											if("Yes")
												for(var/mob/Clones/Fear/P in usr.contents)
													if(src.Slot1 == P)
														src.Slot1 = src.Slot2
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot2 == P)
														src.Slot2 = src.Slot3
														src.Slot3 = src.Slot4
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot3 == P)
														src.Slot3 = src.Slot3
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot4 == P)
														src.Slot4 = src.Slot5
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot5 == P)
														src.Slot5 = src.Slot6
														src.Slot6 = null
														usr.AlivePkm -= 1
													if(src.Slot6 == P)
														src.Slot6 = null
														usr.AlivePkm -= 1
													del P
													for(var/mob/PKMAvaliable/Fear_22/Z in usr)
														Z.HasIt = 1
														Z.DataPer = 0
													alert("Clone Deleted!","Clone Data")
													return
											if("No")
												alert("Removal of Data Canceled!","Clone Data")
												return
				if("Cancel")
					alert("Cloning Menu Closed", "Clone Data")
					return


