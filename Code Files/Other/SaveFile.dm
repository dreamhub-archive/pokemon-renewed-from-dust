//Save Handling procs

client
	proc
		Save()
			var/savefile/S = new("World/Players/[ckey].sav")
			S["mob"] << mob
		Load()
			if(fexists("World/Players/[ckey].sav"))
				alert("Now Loading!")
				var/savefile/S = new("World/Players/[ckey].sav")
				S["mob"] >> mob
				mob << sound(null,1, channel = 1)
				world << "<b> [mob] has joined us!</b>"
				if(mob.BtlLogout == 1)
					mob.invisibility = 0
					mob.frozen = 0
					mob.density = 1
					mob.OpAtkDwnLvl = 0
					mob.OpDefDwnLvl = 0
					mob.OpSpdDwnLvl = 0
					mob.UAtkDwnLvl = 0
					mob.UDefDwnLvl = 0
					mob.USpdDwnLvl = 0
					mob.BtlLogout = 0
					mob.TotalEXPGain = 0
					mob.PkmThatBattled = 0
					mob.WildBtl = 0
					mob.some1lvd = 0
					mob.PkmBtldData["Pokemon"] = ""
					mob.some1Evolved = 0
					mob.PkmLvd["Evolve"] = ""
					mob.PkmLvd["PkmLvd"] = ""
					mob.Btd["Pkm"] = ""
					mob.Slot1Use = 0
					mob.Slot2Use = 0
					mob.Slot3Use = 0
					mob.Slot4Use = 0
					mob.Slot5Use = 0
					mob.Slot6Use = 0
					mob.TotalEXPGain = 0
					var/Ap
					if(mob.Slot1)
						Ap += 1
					if(mob.Slot2)
						Ap += 1
					if(mob.Slot3)
						Ap += 1
					if(mob.Slot4)
						Ap += 1
					if(mob.Slot5)
						Ap += 1
					if(mob.Slot6)
						Ap += 1
					mob.AlivePkm = Ap
					if(mob.PVPing == 1)
						mob.PVPing = 0
					if(mob.TrainerBtlLogOut == 1)
						if(mob.TrainerBtlLogoutIs == "T1")
							mob.NPCBattled1 = 0
						if(mob.TrainerBtlLogoutIs == "T2")
							mob.NPCBattled2 = 0
						if(mob.TrainerBtlLogoutIs == "G1")
							mob.GymLeader1 = 0
						mob.TrainerBattle = 0
						mob.TrainerBtlLogOut = 0
						mob.TrainerBtlLogoutIs = ""
					var/la = 0
					for(var/mob/Clones/A in mob)
						if(mob:Slot1 == A && A.Hp1 >= 1)
							la += 1
						if(mob:Slot2 == A && A.Hp1 >= 1)
							la += 1
						if(mob.Slot3 == A && A.Hp1 >= 1)
							la += 1
						if(mob.Slot4 == A && A.Hp1 >= 1)
							la += 1
						if(mob.Slot5 == A && A.Hp1 >= 1)
							la += 1
						if(mob.Slot6 == A && A.Hp1 >= 1)
							la += 1

					if(la <= 0)
						mob.CanBattle = 0
						mob.loc=locate(8,20,1)
						if(mob.MusicOn == 1)
							mob << sound('PC.mid',1, channel = 1)
						for(var/mob/Clones/A in mob)
							if(A:CloneOwner == mob && mob:Slot1 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot2 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot3 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot4 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot5 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot6 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
					else
						if(mob.MusicIs == "Cave" && mob.MusicOn == 1)
							mob << sound('Cave.mid',1, channel = 1)
						if(mob.MusicIs == "City" && mob.MusicOn == 1)
							mob << sound('City1.mid',1, channel = 1)
						if(mob.MusicIs == "PC" && mob.MusicOn == 1)
							mob << sound('PC.mid',1, channel = 1)
						if(mob.MusicIs == "Mart" && mob.MusicOn == 1)
							mob << sound('Mart.mid',1, channel = 1)
						if(mob.MusicIs == "MLab" && mob.MusicOn == 1)
							mob << sound('MewtwoLab.mid',1, channel = 1)
						if(mob.MusicIs == "Quest1" && mob.MusicOn == 1)
							mob << sound('Quest1.mid',1, channel = 1)
				else
					if(mob.MusicIs == "Cave" && mob.MusicOn == 1)
						mob << sound('Cave.mid',1, channel = 1)
					if(mob.MusicIs == "City" && mob.MusicOn == 1)
						mob << sound('City1.mid',1, channel = 1)
					if(mob.MusicIs == "PC" && mob.MusicOn == 1)
						mob << sound('PC.mid',1, channel = 1)
					if(mob.MusicIs == "Mart" && mob.MusicOn == 1)
						mob << sound('Mart.mid',1, channel = 1)
					if(mob.MusicIs == "MLab" && mob.MusicOn == 1)
						mob << sound('MewtwoLab.mid',1, channel = 1)
					if(mob.MusicIs == "Quest1" && mob.MusicOn == 1)
						mob << sound('Quest1.mid',1, channel = 1)
			if(fexists("OldSaves/[ckey].sav"))
				alert("Now Loading!")
				var/savefile/S = new("OldSaves/[ckey].sav")
				S["mob"] >> mob
				mob << sound(null,1, channel = 1)
				world << "<b> [mob] has joined us!</b>"
				mob << "<b> New Updates were added!</b>"

				var/F = 1
				if(mob:contents.Find(/mob/PKMAvaliable/Spear_21))
					F = 0
					if(mob:contents.Find(/mob/PKMAvaliable/Ek_23))
						F = 2
				if(F == 0)
					new/mob/PKMAvaliable/Ek_23(mob)
					new/mob/PKMAvaliable/Arb_24(mob)
					new/mob/PKMAvaliable/Pika_25(mob)
					new/mob/PKMAvaliable/Rai_26(mob)
					new/mob/PKMAvaliable/Sand_27(mob)
					new/mob/PKMAvaliable/Slash_28(mob)
				if(F == 1)
					new/mob/PKMAvaliable/Spear_21(mob)
					new/mob/PKMAvaliable/Fear_22(mob)
					new/mob/PKMAvaliable/Ek_23(mob)
					new/mob/PKMAvaliable/Arb_24(mob)
					new/mob/PKMAvaliable/Pika_25(mob)
					new/mob/PKMAvaliable/Rai_26(mob)
					new/mob/PKMAvaliable/Sand_27(mob)
					new/mob/PKMAvaliable/Slash_28(mob)

				//Add new updates!!


				if(mob.BtlLogout == 1)
					mob.invisibility = 0
					mob.frozen = 0
					mob.density = 1
					mob.OpAtkDwnLvl = 0
					mob.OpDefDwnLvl = 0
					mob.OpSpdDwnLvl = 0
					mob.UAtkDwnLvl = 0
					mob.UDefDwnLvl = 0
					mob.USpdDwnLvl = 0
					mob.BtlLogout = 0
					mob.TotalEXPGain = 0
					mob.PkmThatBattled = 0
					mob.WildBtl = 0
					mob.some1lvd = 0
					mob.PkmBtldData["Pokemon"] = ""
					mob.some1Evolved = 0
					mob.PkmLvd["Evolve"] = ""
					mob.PkmLvd["PkmLvd"] = ""
					mob.Btd["Pkm"] = ""
					mob.Slot1Use = 0
					mob.Slot2Use = 0
					mob.Slot3Use = 0
					mob.Slot4Use = 0
					mob.Slot5Use = 0
					mob.Slot6Use = 0
					mob.TotalEXPGain = 0
					var/Ap
					if(mob.Slot1)
						Ap += 1
					if(mob.Slot2)
						Ap += 1
					if(mob.Slot3)
						Ap += 1
					if(mob.Slot4)
						Ap += 1
					if(mob.Slot5)
						Ap += 1
					if(mob.Slot6)
						Ap += 1
					mob.AlivePkm = Ap
					if(mob.PVPing == 1)
						mob.PVPing = 0
					if(mob.TrainerBtlLogOut == 1)
						if(mob.TrainerBtlLogoutIs == "T1")
							mob.NPCBattled1 = 0
						if(mob.TrainerBtlLogoutIs == "T2")
							mob.NPCBattled2 = 0
						mob.TrainerBattle = 0
						mob.TrainerBtlLogOut = 0
						mob.TrainerBtlLogoutIs = ""
					var/la = 0
					for(var/mob/Clones/A in mob)
						if(mob:Slot1 == A && A.Hp1 >= 1)
							la += 1
						if(mob:Slot2 == A && A.Hp1 >= 1)
							la += 1
						if(mob.Slot3 == A && A.Hp1 >= 1)
							la += 1
						if(mob.Slot4 == A && A.Hp1 >= 1)
							la += 1
						if(mob.Slot5 == A && A.Hp1 >= 1)
							la += 1
						if(mob.Slot6 == A && A.Hp1 >= 1)
							la += 1

					if(la <= 0)
						mob.CanBattle = 0
						mob.loc=locate(8,20,1)
						if(mob.MusicOn == 1)
							mob << sound('PC.mid',1, channel = 1)
						for(var/mob/Clones/A in mob)
							if(A:CloneOwner == mob && mob:Slot1 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot2 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot3 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot4 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot5 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
							if(A:CloneOwner == mob && mob:Slot6 == A)
								A:Hp1 = A:Hp2
								A:PPAtk1Used = A:PPAtk1Const
								A:PPAtk2Used = A:PPAtk2Const
								A:PPAtk3Used = A:PPAtk3Const
								A:PPAtk4Used = A:PPAtk4Const
					else
						if(mob.MusicIs == "Cave" && mob.MusicOn == 1)
							mob << sound('Cave.mid',1, channel = 1)
						if(mob.MusicIs == "City" && mob.MusicOn == 1)
							mob << sound('City1.mid',1, channel = 1)
						if(mob.MusicIs == "PC" && mob.MusicOn == 1)
							mob << sound('PC.mid',1, channel = 1)
						if(mob.MusicIs == "Mart" && mob.MusicOn == 1)
							mob << sound('Mart.mid',1, channel = 1)
						if(mob.MusicIs == "MLab" && mob.MusicOn == 1)
							mob << sound('MewtwoLab.mid',1, channel = 1)
						if(mob.MusicIs == "Quest1" && mob.MusicOn == 1)
							mob << sound('Quest1.mid',1, channel = 1)
				else
					if(mob.MusicIs == "Cave" && mob.MusicOn == 1)
						mob << sound('Cave.mid',1, channel = 1)
					if(mob.MusicIs == "City" && mob.MusicOn == 1)
						mob << sound('City1.mid',1, channel = 1)
					if(mob.MusicIs == "PC" && mob.MusicOn == 1)
						mob << sound('PC.mid',1, channel = 1)
					if(mob.MusicIs == "Mart" && mob.MusicOn == 1)
						mob << sound('Mart.mid',1, channel = 1)
					if(mob.MusicIs == "MLab" && mob.MusicOn == 1)
						mob << sound('MewtwoLab.mid',1, channel = 1)
					if(mob.MusicIs == "Quest1" && mob.MusicOn == 1)
						mob << sound('Quest1.mid',1, channel = 1)
			else
				alert("No Save file")
				return
	Del()
		if(fexists("OldSaves/[ckey].sav"))
			fdel("OldSaves/[ckey].sav")
		WorldLog += "<font size = 2><b><font color=red>[mob] Logged Out! -- [Time]</b></font><br>"
		world << "<b><font size=1 color=red>[mob] Logged Out!</font></b>"
		PlayerNum -= 1
		if(mob.InGame == 1)
			Save()
			..()


mob
	Logout()
		del(usr)
		..()

world
	Del()
		for(var/mob/A in world)
			if(A.client)
				del(A)


mob/var/oldFile = 0

mob
	Write(var/savefile/S)
		..()
		S["x"] << x
		S["y"] << y
		S["z"] << z
		S["verbs"] << verbs
	Read(var/savefile/S)
		..()
		loc = locate(S["x"], S["y"], S["z"])
		verbs += S["verbs"]

