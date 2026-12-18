//Defining layers for turf to allow items to be stacked

#define LOWER_TURF 2.1
#define MID_TURF 2.2
#define HIGH_TURF 2.5




mob/var/CanChoosePlayr = 1

//This proc is only working once the player exits the video and comes to the main window..

mob/Login()
	usr.BeginGame()
	usr.ClonedPkmScore()
	winshow(usr,"gameinfo",0)
	winshow(usr,"logs",0)
	winset(usr, "default.TalkButton", "text=World")


mob/proc/BeginGame()
	if(src.InGame == 1)
		return
	PlayerNum += 1
	src.GrantMedal("Login")
	src.Worlding = 1
	WorldLog += "<font size = 2><b><font color=green>[src] Logged In! IP: [src.client:address] -- [Time]</b></font><br>"
	src.loc=locate(3,3,1)
	src << sound('Opening.mid',1, channel = 1)
	src << browse(info,"window=gameinfo")
	if(src.key=="Swift_falcon240")
		src:verbs += typesof(/mob/Admin1/verb)
		src:verbs += typesof(/mob/Admin2/verb)
		src.name = "[src.key] (Owner)"
		src.Admin=1
		world << "<b><font size=1 color=red>[src] is logging in!</font></b>"
		return
	if(src.key=="AiresDragon")
		src:verbs += typesof(/mob/Admin1/verb)
		src:verbs += typesof(/mob/Admin2/verb)
		src.name = "[src.key] (Owner)"
		src.Admin=1
		world << "<b><font size=1 color=red>[src] is logging in!</font></b>"
		return
	if(src.key=="Brett kozak")
		del(src)
	if(src.client:address == "69.26.80.172")
		del(src)
	if(src.key=="Ezra Shadowfox")
		src:verbs += typesof(/mob/Admin1/verb)
		src:verbs += typesof(/mob/Admin2/verb)
		src.name = "[src.key] (Admin)"
		src.Admin=1
		world << "<b><font size=1 color=red>[src] is logging in!</font></b>"
		return
	if(src.key=="Icesword553344")
		src:verbs += typesof(/mob/Admin1/verb)
		src:verbs -= typesof(/mob/Admin2/verb)
		src.Admin=1
		src.name = "[src.key] (GM)"
		world << "<b><font size=1 color=red>[src] is logging in!</font></b>"
		return
	else
		src:verbs -= typesof(/mob/Admin1/verb)
		src:verbs -= typesof(/mob/Admin2/verb)
		alert(src, "If you need help please click the ? button before asking Staff!")
		world << "<b><font size=1 color=red>[src] is logging in!</font></b>"
		return

//These are the screen turfs at the begining of the game

turf/SelectionScreen
	Screen
		density = 1
		layer = LOWER_TURF
		icon = 'SelectionScreen.dmi'
	TrainerScreen
		density = 1
		layer = LOWER_TURF
		icon = 'TrainerCharScreen.dmi'

//New and Load buttons to start the game

turf/Begining
	New
		name="New"
		icon = 'NewButton.dmi'
		density=1
		layer = MID_TURF
		Click()
			if(fexists("OldSaves/[usr.ckey].sav"))
				switch(input("Are you sure you want to re-create?", "Re-Create") in list ("Yes","No"))
					if("Yes")
						fdel("OldSaves/[usr.ckey].sav")
						usr.NameColor = "#CCCCCC"
						usr.FontColor = "#66FF33"
						usr << "<b><font size=1 color=white>Character Deleted, now re-creating.</font></b>"
						usr.FirstMewtwo=1
						usr.InGame = 1
						usr.AddAvaliable()
						usr.New_Game()
					else
						usr << "<b><font size=3 color=white>Canceled deleting</font></b>"
						return
			if(fexists("World/Players/[usr.ckey].sav"))
				switch(input("Are you sure you want to re-create?", "Re-Create") in list ("Yes","No"))
					if("Yes")
						fdel("World/Players/[usr.ckey].sav")
						usr.NameColor = "#CCCCCC"
						usr.FontColor = "#66FF33"
						usr << "<b><font size=1 color=white>Character Deleted, now re-creating.</font></b>"
						usr.FirstMewtwo=1
						usr.InGame = 1
						usr.AddAvaliable()
						usr.New_Game()
					else
						usr << "<b><font size=3 color=white>Canceled deleting</font></b>"
						return
			else
				usr.NameColor = "#CCCCCC"
				usr.FontColor = "#66FF33"
				usr.AddAvaliable()
				usr.FirstMewtwo=1
				usr.InGame = 1
				usr.New_Game()
	Load
		name="Load"
		icon = 'LoadButton.dmi'
		density=1
		layer = MID_TURF
		Click()
			usr.InGame = 1
			usr.client.Load()
			return ..()

//This next code will send a player to a charater selection screen.

mob/proc
	New_Game()
		if(src.Admin==1)
			src.loc=locate(19,2,1)
			alert(src,"Please Click A Character To Chose It (Now Added Admin Extras!)")
		if(src.Admin == 0)
			src.loc=locate(11,2,1)
			alert(src,"Please Click A Character To Chose It")
		sleep(10)
		return

//This object box is an overlay for the character chosen so players know what they chose
//The Arrows Navigate the Choosing screen

obj/Box
	Blue_Box
		density = 1
		icon='BlueBox.dmi'
		icon_state = "Blue"
	RightArrow1
		density = 1
		icon = 'Arrows2.dmi'
		icon_state = "R"
		//Add a usr.loc = locate(x,y,z) on click to next page
	LeftArrow1
		density = 1
		icon = 'Arrows2.dmi'
		icon_state = "L"
		//Add a usr.loc = locate(x,y,z) on click to previous page

// These are the characters to choose from

turf/Triner_Characters
	Trainer1
		density=1
		icon = 'Ticons.dmi'
		icon_state = "1"
		layer = MID_TURF
		Click()
			if(usr.CanChoosePlayr == 1)
				usr.CanChoosePlayr = 0
				src.overlays += /obj/Box/Blue_Box
				switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
					if("Yes")
						usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
						world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
						src.overlays -= /obj/Box/Blue_Box
						usr.icon= 'Trainer1.dmi'
						if(usr.MusicOn == 0)
							usr << sound('MewtwoLab.mid',1, channel = 1)
							usr.MusicIs = "MLab"
						usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
						sleep(10)
						alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
						return
					if("No")
						src.overlays -= /obj/Box/Blue_Box
						usr.CanChoosePlayr = 1
						return
			else
				return
	Trainer2
		density=1
		icon = 'Ticons.dmi'
		icon_state = "2"
		layer = MID_TURF
		Click()
			if(usr.CanChoosePlayr == 1)
				usr.CanChoosePlayr = 0
				src.overlays += /obj/Box/Blue_Box
				switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
					if("Yes")
						usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
						world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
						src.overlays -= /obj/Box/Blue_Box
						usr.icon= 'Trainer2.dmi'
						if(usr.MusicOn == 0)
							usr << sound('MewtwoLab.mid',1, channel = 1)
							usr.MusicIs = "MLab"
						usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
						sleep(10)
						alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
						return
					if("No")
						src.overlays -= /obj/Box/Blue_Box
						usr.CanChoosePlayr = 1
						return
			else
				return
	Trainer3
		density=1
		icon = 'Ticons.dmi'
		icon_state = "3"
		layer = MID_TURF
		Click()
			if(usr.CanChoosePlayr == 1)
				usr.CanChoosePlayr = 0
				src.overlays += /obj/Box/Blue_Box
				switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
					if("Yes")
						usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
						world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
						src.overlays -= /obj/Box/Blue_Box
						usr.icon= 'Trainer3.dmi'
						if(usr.MusicOn == 0)
							usr << sound('MewtwoLab.mid',1, channel = 1)
							usr.MusicIs = "MLab"
						usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
						sleep(10)
						alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
						return
					if("No")
						src.overlays -= /obj/Box/Blue_Box
						usr.CanChoosePlayr = 1
						return
			else
				return
	Trainer4
		density=1
		icon = 'Ticons.dmi'
		icon_state = "4"
		layer = MID_TURF
		Click()
			if(usr.CanChoosePlayr == 1)
				usr.CanChoosePlayr = 0
				src.overlays += /obj/Box/Blue_Box
				switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
					if("Yes")
						usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
						world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
						src.overlays -= /obj/Box/Blue_Box
						usr.icon= 'Trainer4.dmi'
						if(usr.MusicOn == 0)
							usr << sound('MewtwoLab.mid',1, channel = 1)
							usr.MusicIs = "MLab"
						usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
						sleep(10)
						alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
						return
					if("No")
						src.overlays -= /obj/Box/Blue_Box
						usr.CanChoosePlayr = 1
						return
			else
				return
	GMTrainers
		R
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "R"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "Raikou"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return
		S
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "S"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "Suicune"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return
		E
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "E"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "Entei"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return
		Ice
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "Ice"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "Regice"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return
		Rock
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "Rock"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "Regirock"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return
		Steel
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "Steel"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "Registeel"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return
		Azelf
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "Azelf"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "Azelf"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return
		mesprit
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "mesprit"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "mesprit"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return
		uxie
			density=1
			icon = 'GMTrainers.dmi'
			icon_state = "uxie"
			layer = MID_TURF
			Click()
				if(usr.CanChoosePlayr == 1)
					usr.CanChoosePlayr = 0
					src.overlays += /obj/Box/Blue_Box
					switch(input("Are you sure you want to be this trainer?", "Character") in list ("Yes","No"))
						if("Yes")
							usr.name = input("What Name Would you Like to be known As?","Username", usr.name)
							world << "<b><font size=1 color=green> [usr] has joined us!</font></b>"
							src.overlays -= /obj/Box/Blue_Box
							usr.icon= 'Legendaries.dmi'
							usr.icon_state = "uxie"
							if(usr.MusicOn == 0)
								usr << sound('MewtwoLab.mid',1, channel = 1)
								usr.MusicIs = "MLab"
							usr.loc=locate(6,10,1) //Locate to Mewtwos Lab
							sleep(10)
							alert(usr, "Mewtwo: Come Here! I need to ask a favor of you..")
							return
						if("No")
							src.overlays -= /obj/Box/Blue_Box
							usr.CanChoosePlayr = 1
							return
				else
					return


