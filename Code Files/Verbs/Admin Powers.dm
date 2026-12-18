//Basic Top Admin Codes
turf
	DblClick(turf/T as turf in oview())
		if(usr.Admin==1)
			usr.loc = T
/*
proc
	Log()
		text2file("<body bgcolor=black><font color=white>[WorldLog]","Admin_Logs/WLog.htm")//This is the next log
		WorldLog = null
		sleep(50)
		Log()
*/

world
	Del()
		text2file("[WorldLog]","Admin_Logs/WLog.htm")//This is the next log
	New()
		WorldLog = "<body bgcolor=black><font color=red>World Log - [Time]</font><br>"

var/list/clients = list()
var/list/ckeys = list()
var/list/BannedPlayer = list()
var/finallog = ""
var/MobBanned

var
	WorldLog
	Time = time2text()

mob
	proc

		Ban(mob/M as mob)
			if(!M.client)
				return
			else if(M == usr) return
			else
				clients.Add(M.client.address)
				ckeys.Add(M.client.ckey)
				WorldLog += "<font size = 2><font color=white>[usr] banned [M]! Key: [M.client.ckey] || IP: [M.client.address]  -- <font color=red>[Time]</font><br>"
				del(M)

		ViewLog()

			finallog = "<body bgcolor=black><font color=red><B><U>Ban List</U></B></font><BR><BR>[BannedPlayer]<BR>"
			src << browse(finallog, "window=logs")
			return

client
	New()
		. = ..()
		if(ckeys.Find(src.ckey))
			if(clients.Find(src.address))
				del(src)
			else
				clients.Add(src.address)
				del(src)
		else if(clients.Find(src.address))
			ckeys.Add(src.ckey)
			del(src)

world
	New()
		. = ..()
		var/savefile/S
		S = new("Admin_Logs/Bans.sav")
		S["1"] >> clients
		S["2"] >> ckeys
		if(isnull(clients))
			clients = newlist()
		if(isnull(ckeys))
			ckeys = newlist()
		return .

	Del()
		. = ..()
		var/savefile/S
		S = new("Admin_Logs/Bans.sav")
		S["1"] << clients
		S["2"] << ckeys
		text2file(finallog, "Admin_Logs/BansHTML.html")
		return .

mob
	verb
		ViewBanListB()
			set hidden = 1
			usr.ViewLog()
		ViewWorldLog()
			set hidden = 1
			usr << browse(WorldLog,"window=logs")
			return




mob/Admin1/verb
	Teleport_To_Loc()
		set category="GM Control"
		switch(input("Teleport?", "Admin Control") in list ("Yes","No"))
			if("Yes")
				var/xx=input("What x coordinate?","Teleport")as num
				var/yy=input("What y coordinate?","Teleport")as num
				var/zz=input("What z coordinate?","Teleport")as num
				usr.loc=locate(xx,yy,zz)
				usr.CanBattle = 0
			if("No")
				return
	Change_name(mob/M in world,T as text)
		set category="GM Control"
		M.name = T
	End_Player_Battle()
		set category="GM Control"
		set name = "End Client Battle"
		var/who=list()
		for(var/mob/A in world)
			if(A:BtlLogout == 1)
				who += A
		who += "Cancel"
		var/C = input("Who Would you like to End Battle for?","End Battle") in who
		if(C == "Cancel")
			alert("Battle End Canceled")
			return
		else
			switch(input("Ask [C] to end Battle?", "End Battle") in list ("Yes","No"))
				if("Yes")
					switch(input(C,"Do you want to end battle?", "End Battle") in list ("Yes","No"))
						if("Yes")
							alert(C,"Ending Battle")
							alert(usr,"Ended [C]'s Battle")
							sleep(10)
							C:EndDeleteBattleHUD()
						if("No")
							alert(C,"Battle End Canceled")
							alert("[C] canceled ending the Battle")
							return
				if("No")
					alert(C,"Ending Battle")
					alert(usr,"Ended [C]'s Battle")
					sleep(10)
					C:EndDeleteBattleHUD()
	Kick_Out(mob/M as mob in world)
		set category="GM Control"
		set name = "Kick Out"
		if(M == usr)
			alert("Haha! You cant kick yourself out! Last I checked your foot could not reach the back of ur butt! Too bad..")
			return
		if(M.client)
			switch(input("Are you sure you want to kick out [M]?", "Kick Out") in list ("Yes","No"))
				if("Yes")
					var/M_why
					M_why = input(src,"Why are you kicking out [M]?","Kicking Out",M_why) as null|text
					M << "You have been Kicked Out for 5 minutes because:\n [M_why]\n Log back in before that and suffer the consequences!"
					world << "[M] was thrown to the ground and kicked out because:\n [M_why]"
					sleep(10)
					del(M)
				if("No")
					alert(usr, "Kick Out Canceled!")
					return
		else
			usr << "You cant drop kick NPCs!! duh! X_X"
			return

	Teleport(mob/M as mob|obj in world)
		set category="GM Control"
		set name = "Teleport"
		switch(input("Are you sure you want to Teleport to [M]?", "Teleport") in list ("Yes","No"))
			if("Yes")
				usr.x = M.x
				usr.y = M.y
				usr.z = M.z
				usr.CanBattle = 0
				view(6) << "[usr] teleported to [M]"
				return
			if("No")
				alert(usr, "Teleportation Canceled!")
				return
	Server_time()
		set category="GM Control"
		set name = "Server Run Time"
		var/h=0
		var/m=0
		var/s=0
		var/d=0
		var/tp=null
		tp=world.time
		s=round(tp/10)
		while(s>=60)
			s-=60
			++m
		while(m>=60)
			m-=60
			++h
		while(h>=24)
			h-=24
			++d
		if(m<10)
			m=num2text(m)
			m="0[m]"
		if(s<10)
			s=num2text(s)
			s="0[s]"
		usr << "Server has been up and running for:\n [d] Days, [h] hours, [m] minutes, & [s] seconds"
		return

	Intangability()
		set name = "Intangability (Fly)"
		set category = "GM Control"
		if(usr.density == 0)
			density = 1
			alert("You are now tangable")
			return
		if(usr.density == 1)
			density = 0               // if your body has 0 density you could walk through things.. think about it logically
			alert("You become intangable")
			return
	Max_Stats()
		set name = "Max Clone Stats"
		set category = "GM Control"
		var/MaxL = list()
		for(var/mob/Clones/A in usr)
			MaxL += A
		var/D = input("What Pokemon Would you like to Max?","Pokemon Max") in MaxL + list("Cancel")
		if(D == "Cancel")
			alert("Max Pokemon Stats Canceled")
			return
		else
			D:Clonelevel = 100
			D:Hp1 = 9999
			D:Hp2 = 9999
			D:Atk = 999
			D:Def = 999
			D:SpAtk = 999
			D:SpDef = 999
			D:Spd = 999
			D:Exp = 0
			D:Next = 99999999
			D:HpBase = 999
			D:AtkBase = 999
			D:DefBase = 999
			D:SpAtkBase = 999
			D:SpDefBase = 999
			D:SpdBase = 999
			D:icon_state = "Max"
			if(D:PkmIis == "Bulbasaur" || D:PkmIis == "Ivysaur" || D:PkmIis == "Venusaur")
				D:PkmIis = "Venusaur"
				D:name = "Venusaur MAX ([usr.name])"
				D:BtlSceneMe = "Venu"
			if(D:PkmIis == "Charmander" || D:PkmIis == "Charmeleon" || D:PkmIis == "Charizard")
				D:PkmIis = "Charizard"
				D:name = "Charizard MAX ([usr.name])"
				D:BtlSceneMe = "Zard"
			if(D:PkmIis == "Squirtle" || D:PkmIis == "Wartortle" || D:PkmIis == "Blastoise")
				D:PkmIis = "Blastoise"
				D:name = "Blastoise MAX ([usr.name])"
				D:BtlSceneMe = "Blast"
			if(D:PkmIis == "Caterpie" || D:PkmIis == "Metapod" || D:PkmIis == "Butterfree")
				D:PkmIis = "Butterfree"
				D:name = "Butterfree MAX ([usr.name])"
				D:BtlSceneMe = "Butter"
			if(D:PkmIis == "Weedle" || D:PkmIis == "Kakuna" || D:PkmIis == "Beedrill")
				D:PkmIis = "Beedrill"
				D:name = "Beedrill MAX ([usr.name])"
				D:BtlSceneMe = "Bee"
			if(D:PkmIis == "Pidgey" || D:PkmIis == "Pidgeotto" || D:PkmIis == "Pidgeot")
				D:PkmIis = "Pidgeot"
				D:name = "Pidgeot MAX ([usr.name])"
				D:BtlSceneMe = "pidgeot"
			if(D:PkmIis == "Rattata" || D:PkmIis == "Raticate")
				D:PkmIis = "Raticate"
				D:name = "Raticate MAX ([usr.name])"
				D:BtlSceneMe = "Cate"
			if(D:PkmIis == "Spearow" || D:PkmIis == "Fearow")
				D:PkmIis = "Fearow"
				D:name = "Fearow MAX ([usr.name])"
				D:BtlSceneMe = "Fear"
			if(D:PkmIis == "Ekans" || D:PkmIis == "Arbok")
				D:PkmIis = "Arbok"
				D:name = "Arbok MAX ([usr.name])"
				D:BtlSceneMe = "Arb"
			if(D:PkmIis == "Pikachu" || D:PkmIis == "Raichu")
				D:PkmIis = "Raichu"
				D:name = "Raichu MAX ([usr.name])"
				D:BtlSceneMe = "Rai"
			if(D:PkmIis == "Sandshrew" || D:PkmIis == "Sandslash")
				D:PkmIis = "Sandslash"
				D:name = "Sandslash MAX ([usr.name])"
				D:BtlSceneMe = "Slash"
			alert("[D] now has Max Pokemon Stats!")
			return


mob/Admin2/verb
	Game_Status(T as text)
		set name = "Game Status"
		set category = "Admin Control"
		alert("Game status now set")
		world.status = "<b>Pokemon RFD- Version 1.01 Beta! [T]</b>"
	BanPlayer(mob/M as mob in world)
		set category = "Admin Control"
		set name = "Ban Player"
		alert(usr, "[M] Was Banned!")
		world << "[M] was Kicked out and Banned!"
		usr.Ban(M)
	ViewBanList()
		set category = "Admin Control"
		set name = "Ban List"
		usr.ViewLog()
	RemoveFromBanList()
		set category = "Admin Control"
		set name = "Remove Ban"
		var/i = input("Remove IP or Ckey") in list ("IP","Ckey","Cancel")
		switch(i)
			if("IP")
				var/o = input("Remove what?") in clients
				clients.Remove(o)
			if("Ckey")
				var/o = input("Remove what?") in ckeys
				ckeys.Remove(o)
			if("Cancel")
				return
	Give_Verb()
		set category = "Admin Control"
		var/playerCount = 0
		for(var/mob/D in world)
			if(D.client)
				++playerCount
		var/mob/players[playerCount]
		var/i = 1
		for(var/mob/M in world)
			if(M.client&&M != usr)
				players[i] = M
				++i
		var/M = input("Who would you like to give a verb to?") in players
		if(M:client)
			var/question = input("Which verb would you like to give?") in usr.verbs
			alert(usr,"Are you sure you would like to give this verb?","Are ya sure?","Yes","No")
			if("Yes")
				M:verbs += question
			M << "[usr] gives you the [question:name] verb."
			usr << "You give [M] the [question:name] verb."
	Play_Music(S as sound, V as num)
		set category = "Admin Control"
		oview() << sound(null)
		usr << sound(null)
		oview() << sound(S,volume=V)
		usr << sound(S,volume=V)

	Steal_Icon(mob/M in world)
		set category = "Admin Control"
		usr.icon = M.icon
		usr.icon_state = M.icon_state
	Reboot_Server()
		set name = "Reboot Server"
		set category = "Admin Control"
		world << "-Game Announcement- \nPokemon Renewed From Dust will Reboot in 30 seconds!"
		sleep(250)
		world << "Game Reboot in 5 seconds"
		sleep(10)
		world << "4"
		sleep(10)
		world << "3"
		sleep(10)
		world << "2"
		sleep(10)
		world << "1"
		sleep(10)
		world.Reboot()

	Summon(mob/M in world)
		set category="Admin Control"
		set name = "Summon"
		if(M.client)
			switch(input("Are you sure you want to summon [M]?", "Summon") in list ("Yes","No"))
				if("Yes")
					if(M.BtlLogout == 1)
						alert("Cannot Summon [M] at this time! [M] is in a battle!")
						return
					else
						usr << "You summoned [M] to your presence."
						M:loc = usr.loc
						M:CanBattle = 0
						M << "[usr] summoned you to their presence."
						return
				if("No")
					alert(usr, "Summon Canceled!")
					return
		else
			usr << "You cant summon NPCs!! duh! X_X"
			return
	View_Log()
		set category="Admin Control"
		set name = "View World Log"
		usr << browse(WorldLog,"window=Logs")
		return
		/*
		usr<<browse(Logs)
		usr<<browse(file2text("Admin_Logs/WLog.htm"))
		*/
	Give_Admin()
		set category="Admin Control"
		set name = "Give Basic Admin"
		var/who=list()
		for(var/mob/A in world)
			if(A.client)
				who += A
		who += "Cancel"
		var/C = input("Who Would you like to give Admin to?","Basic Admin") in who
		if(C == "Cancel")
			alert("Give Admin Canceled")
			return
		else
			switch(input("Are you sure you want to give powers to [C]?", "Give Admin") in list ("Yes","No"))
				if("Yes")
					alert("[C] Now has basic Admin powers")
					alert(C,"[usr] has granted you Basic Admin powers!")
					C:verbs += typesof(/mob/Admin1/verb)
					C:Admin=1
					world << "[usr] Granted [C] Basic Admin Powers!"
				if("No")
					alert("Give Admin Canceled")
					return
	Take_Admin()
		set category="Admin Control"
		set name = "Take Basic Admin"
		var/who=list()
		for(var/mob/A in world)
			if(A.Admin == 1)
				who += A
		who += "Cancel"
		var/C = input("Who Would you like to take Admin from?","Basic Admin") in who
		if(C == "Cancel")
			alert("Take Admin Canceled")
			return
		else
			switch(input("Are you sure you want to Take Away [C]'s Powers?", "Take Admin") in list ("Yes","No"))
				if("Yes")
					alert("[C] Now has basic Admin powers")
					alert(C,"[usr] has granted you Basic Admin powers!")
					C:verbs -= typesof(/mob/Admin1/verb)
					C:Admin=0
					world << "[usr] Took Away [C]'s Admin Powers!"
				if("No")
					alert("Take Admin Canceled")
					return
	Advanced_Edit(var/O as obj|mob|turf in view(src))
		set name = "Advanced Edit"
		set category = "Admin Control"
		var/variable = input("Which var?","Var") in O:vars + list("Cancel")
		if(variable == "Cancel")
			return
		var/default
		var/typeof = O:vars[variable]
		if(isnull(typeof))
			default = "Text"
		else if(isnum(typeof))
			default = "Num"
			dir = 1
		else if(istext(typeof))
			default = "Text"
		else if(isloc(typeof))
			default = "Reference"
		else if(isicon(typeof))
			typeof = "\icon[typeof]"
			default = "Icon"
		else if(istype(typeof,/atom) || istype(typeof,/datum))
			default = "Type"
		else if(istype(typeof,/list))
			default = "List"
		else if(istype(typeof,/client))
			default = "Cancel"
		else
			default = "File"
		var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
		switch(class)
			if("Cancel")
				return
			if("Restore to default")
				O:vars[variable] = initial(O:vars[variable])
			if("Text")
				O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
			if("Num")
				O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
			if("Type")
				O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
			if("Reference")
				O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
			if("File")
				O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
			if("Icon")
				O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
			if("List")
				input("This is what's in [variable]") in O:vars[variable] + list("Close")
			if("Null")
				if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
					O:vars[variable] = null
	Create_Object()
		set name = "Create Object"
		set category = "Admin Control"
		var/varItem = input("What do you want to make?","Create obj") in typesof(/obj/Objects) + list("Cancel")
		if(varItem == "Cancel")
			return
		new varItem(locate(src.x,src.y,src.z))
	Delete_In_View(mob/M as mob|obj|turf in oview(6)|"Cancel")
		set category="Admin Control"
		if("Cancel")
			return
		else
			del(M)
	SummonAll(mob/M in world)
		set category="Admin Control"
		set name = "Summon Any Mob"
		switch(input("Are you sure you want to summon [M]?", "Summon") in list ("Yes","No"))
			if("Yes")
				if(M.BtlLogout == 1)
					alert("Cannot Summon [M] at this time! [M] is in a battle!")
					return
				else
					usr << "You summoned [M] to your presence."
					M:loc = usr.loc
					M:CanBattle = 0
					M << "[usr] summoned you to their presence."
					return
			if("No")
				alert(usr, "Summon Canceled!")
				return
	Edit_Player_Clones()
		set category="Admin Control"
		set name = "Edit Player Clones"
		var/Pl
		var/Player=list()
		for(var/mob/A in world)
			if(A.client)
				Player += A
		Player += "Cancel"
		var/C = input("Whos Clones would you like to edit?","Clone Editing") in Player
		if(C == "Cancel")
			alert("Clone Editing Canceled")
			return
		else
			Pl = C
			var/EditC=list()
			for(var/mob/Clones/B in C)
				EditC += B
				if(C:PlayerSlot == B)
					EditC -= B
			EditC += "Cancel"
			var/D = input("Witch Clone Would You Like to Edit?","Clone Editing") in EditC
			if(D == "Cancel")
				alert("Clone Editing Canceled")
				return
			else
				var/Value=list()
				Value += "Hp"
				Value += "Level"
				Value += "Attack"
				Value += "Defence"
				Value += "SpAttack"
				Value += "SpDefence"
				Value += "Speed"
				Value += "Base Hp"
				Value += "Base Attack"
				Value += "Base Defence"
				Value += "Base SpAttack"
				Value += "Base SpDefence"
				Value += "Base Speed"
				Value += "Auto Max Stats"
				Value += "Cancel"
				var/V = input("Edit what value?","Clone Editing") in Value
				if(V == "Cancel")
					alert("Clone Editing Canceled")
					return
				if(V == "Hp")
					var/Amnt = input("Set Clone Hp to what Value?","Hp Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:Hp1 = Amnt
						D:Hp2 = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Hp Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Hp Value to [Amnt]!</font></b>"
						return
				if(V == "Level")
					var/Amnt = input("Set Clone Level to what Value?","Level Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:Clonelevel = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Level Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Level Value to [Amnt]!</font></b>"
						return
				if(V == "Attack")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:Atk = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Defence")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:Def = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "SpAttack")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:SpAtk = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "SpDefence")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:SpDef = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Speed")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:Spd = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Base Hp")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:HpBase = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Base Attack")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:AtkBase = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Base Defence")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:DefBase = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Base SpAttack")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:SpAtkBase = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Base SpDefence")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:SpDefBase = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Base Speed")
					var/Amnt = input("Set Clone Attack to what Value?","Attack Value") as num
					if(Amnt <= 0 )
						alert("No Ammount Found")
						return
					else
						D:SpdBase = Amnt
						C << "<b><font size=1 color=red>[src] Changed [D]'s Attack Value to [Amnt]!</font></b>"
						src << "<b><font size=1 color=red>[src] Changed your [D]'s Attack Value to [Amnt]!</font></b>"
						return
				if(V == "Auto Max Stats")
					D:Clonelevel = 100
					D:Hp1 = 9999
					D:Hp2 = 9999
					D:Atk = 999
					D:Def = 999
					D:SpAtk = 999
					D:SpDef = 999
					D:Spd = 999
					D:Exp = 0
					D:Next = 99999999
					D:HpBase = 999
					D:AtkBase = 999
					D:DefBase = 999
					D:SpAtkBase = 999
					D:SpDefBase = 999
					D:SpdBase = 999
					D:icon_state = "Max"
					if(D:PkmIis == "Bulbasaur" || D:PkmIis == "Ivysaur" || D:PkmIis == "Venusaur")
						D:PkmIis = "Venusaur"
						D:name = "Venusaur MAX ([Pl:name])"
						D:BtlSceneMe = "Venu"
					if(D:PkmIis == "Charmander" || D:PkmIis == "Charmeleon" || D:PkmIis == "Charizard")
						D:PkmIis = "Charizard"
						D:name = "Charizard MAX ([Pl:name])"
						D:BtlSceneMe = "Zard"
					if(D:PkmIis == "Squirtle" || D:PkmIis == "Wartortle" || D:PkmIis == "Blastoise")
						D:PkmIis = "Blastoise"
						D:name = "Blastoise MAX ([Pl:name])"
						D:BtlSceneMe = "Blast"
					if(D:PkmIis == "Caterpie" || D:PkmIis == "Metapod" || D:PkmIis == "Butterfree")
						D:PkmIis = "Butterfree"
						D:name = "Butterfree MAX ([Pl:name])"
						D:BtlSceneMe = "Butter"
					if(D:PkmIis == "Weedle" || D:PkmIis == "Kakuna" || D:PkmIis == "Beedrill")
						D:PkmIis = "Beedrill"
						D:name = "Beedrill MAX ([Pl:name])"
						D:BtlSceneMe = "Bee"
					if(D:PkmIis == "Pidgey" || D:PkmIis == "Pidgeotto" || D:PkmIis == "Pidgeot")
						D:PkmIis = "Pidgeot"
						D:name = "Pidgeot MAX ([Pl:name])"
						D:BtlSceneMe = "pidgeot"
					if(D:PkmIis == "Rattata" || D:PkmIis == "Raticate")
						D:PkmIis = "Raticate"
						D:name = "Raticate MAX ([Pl:name])"
						D:BtlSceneMe = "Cate"
					if(D:PkmIis == "Spearow" || D:PkmIis == "Fearow")
						D:PkmIis = "Fearow"
						D:name = "Fearow MAX ([Pl:name])"
						D:BtlSceneMe = "Fear"
					if(D:PkmIis == "Ekans" || D:PkmIis == "Arbok")
						D:PkmIis = "Arbok"
						D:name = "Arbok MAX ([Pl:name])"
						D:BtlSceneMe = "Arb"
					if(D:PkmIis == "Pikachu" || D:PkmIis == "Raichu")
						D:PkmIis = "Raichu"
						D:name = "Raichu MAX ([Pl:name])"
						D:BtlSceneMe = "Rai"
					if(D:PkmIis == "Sandshrew" || D:PkmIis == "Sandslash")
						D:PkmIis = "Sandslash"
						D:name = "Sandslash MAX ([Pl:name])"
						D:BtlSceneMe = "Slash"
					alert("[D] now has Max Pokemon Stats!")
					return