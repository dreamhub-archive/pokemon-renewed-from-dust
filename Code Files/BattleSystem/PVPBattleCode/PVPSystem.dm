
mob/verb
	PVPAllow()
		set hidden = 1
		if(usr.PVPon == 0)
			usr.PVPon = 1
			alert("PvP Requests On")
			return
		if(usr.PVPon == 1)
			usr.PVPon = 0
			alert("PvP Requests Off")
			return
	PVPRequest()
		set name = "PvP Requests (On/Off)"
		set category = "Game Options"
		if(usr.PVPon == 0)
			switch(input("Would you like to allow PvP requests?","PvP Options") in list("Yes","No"))
				if("Yes")
					usr.PVPon = 1
					alert("PvP Requests On")
					return
				if("No")
					alert("PvP Requests still Off")
					return
		if(usr.PVPon == 1)
			switch(input("Would you like to block PvP requests?","PvP Options") in list ("Yes","No"))
				if("Yes")
					usr.PVPon = 0
					alert("PvP Requests Off")
					return
				if("No")
					alert("PvP Requests still On")
					return
	Challenge()
		set name = "Challenge Player"
		set category = "Game Options"
		var/who=list()
		if(src.PVPon == 0)
			alert("Turn PVP requests On First to Challenge someone!")
			return
		for(var/mob/A in world)
			if(A.PVPon == 1)
				who += A
		who -= src
		who += "Cancel"
		var/C = input("Who Would you like to Challenge?","Challenge Request") in who
		if(C == "Cancel")
			alert("Callenge Canceled!")
			return
		if(C != "Cancel" && C:BtlLogout == 1)
			alert("Cannot Challenge [C] at this time!")
			return
		if(C != "Cancel" && C:BtlLogout == 0)
			var/Cha = input(C,"[usr] is Challenging you to a battle.. Accept?","Challenge") in list("Yes","No")
			if(Cha == "No")
				alert(usr,"[C] has declined your challenge!","Challenge")
				return
			if(Cha == "Yes")
				usr.PVPOp = C
				C:PVPOp = usr
				usr.PVPing = 1
				C:PVPing = 1
				usr.GrantMedal("PVP Battle")
				C:GrantMedal("PVP Battle")
				sleep(10)
				C:B4BattleClone = C:CloneIam
				src.B4BattleClone = src.CloneIam
				if(C:CloneATM == 1)
					if(C:CloneIam == C:Slot1)
						C:Slot1Use = 1
					if(C:CloneIam == C:Slot2)
						C:Slot2Use = 1
					if(C:CloneIam == C:Slot3)
						C:Slot3Use = 1
					if(C:CloneIam == C:Slot4)
						C:Slot4Use = 1
					if(C:CloneIam == C:Slot5)
						C:Slot5Use = 1
					if(C:CloneIam == C:Slot6)
						C:Slot6Use = 1
				if(C:CloneATM == 0)
					if(C:Slot1:Hp1 >= 1)
						C:CloneIam = C:Slot1
						C:Slot1Use = 1
					if(C:Slot1:Hp1 <= 0 && C:Slot2:Hp1 >= 1)
						C:CloneIam = C:Slot2
						C:Slot2Use = 1
					if(C:Slot1:Hp1 <= 0 && C:Slot2:Hp1 <= 0 && C:Slot3:Hp1 >= 1)
						C:CloneIam = C:Slot3
						C:Slot3Use = 1
					if(C:Slot1:Hp1 <= 0 && C:Slot2:Hp1 <= 0 && C:Slot3:Hp1 <= 0 && C:Slot4:Hp1 >= 1)
						C:CloneIam = C:Slot4
						C:Slot4Use = 1
					if(C:Slot1:Hp1 <= 0 && C:Slot2:Hp1 <= 0 && C:Slot3:Hp1 <= 0 && C:Slot4:Hp1 <= 0 && C:Slot5:Hp1 >= 1)
						C:CloneIam = C:Slot5
						C:Slot5Use = 1
					if(C:Slot1:Hp1 <= 0 && C:Slot2:Hp1 <= 0 && C:Slot3:Hp1 <= 0 && C:Slot4:Hp1 <= 0 && C:Slot5:Hp1 <= 0 && usr.Slot6:Hp1 >= 1)
						C:CloneIam = C:Slot6
						C:Slot6Use = 1

				if(usr.CloneATM == 1)

					if(usr.CloneIam == usr.Slot1)
						usr.Slot1Use = 1
					if(usr.CloneIam == usr.Slot2)
						usr.Slot2Use = 1
					if(usr.CloneIam == usr.Slot3)
						usr.Slot3Use = 1
					if(usr.CloneIam == usr.Slot4)
						usr.Slot4Use = 1
					if(usr.CloneIam == usr.Slot5)
						usr.Slot5Use = 1
					if(usr.CloneIam == usr.Slot6)
						usr.Slot6Use = 1
				if(usr.CloneATM == 0)
					if(usr.Slot1:Hp1 >= 1)
						usr.CloneIam = usr.Slot1
						usr.Slot1Use = 1
					if(usr.Slot1:Hp1 <= 0 && usr.Slot2:Hp1 >= 1)
						usr.CloneIam = usr.Slot2
						usr.Slot2Use = 1
					if(usr.Slot1:Hp1 <= 0 && usr.Slot2:Hp1 <= 0 && usr.Slot3:Hp1 >= 1)
						usr.CloneIam = src.Slot3
						usr.Slot3Use = 1
					if(usr.Slot1:Hp1 <= 0 && usr.Slot2:Hp1 <= 0 && usr.Slot3:Hp1 <= 0 && usr.Slot4:Hp1 >= 1)
						usr.CloneIam = usr.Slot4
						usr.Slot4Use = 1
					if(usr.Slot1:Hp1 <= 0 && usr.Slot2:Hp1 <= 0 && usr.Slot3:Hp1 <= 0 && usr.Slot4:Hp1 <= 0 && usr.Slot5:Hp1 >= 1)
						usr.CloneIam = usr.Slot5
						usr.Slot5Use = 1
					if(usr.Slot1:Hp1 <= 0 && usr.Slot2:Hp1 <= 0 && usr.Slot3:Hp1 <= 0 && usr.Slot4:Hp1 <= 0 && usr.Slot5:Hp1 <= 0 && usr.Slot6:Hp1 >= 1)
						usr.CloneIam = usr.Slot6
						usr.Slot6Use = 1
				if(C:CloneIam:Spd >= usr.CloneIam:Spd)
					if(C:CloneIam:Spd == usr.CloneIam:Spd)
						usr.CanPreform = 1
						C:CanPreform = 0
						usr.BattlePVP()
						C:BattlePVP()
					else
						usr.CanPreform = 0
						C:CanPreform = 1
						usr.BattlePVP()
						C:BattlePVP()
				else
					usr.CanPreform = 1
					C:CanPreform = 0
					usr.BattlePVP()
					C:BattlePVP()


