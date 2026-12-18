mob/var
	GymLeader1 = 0

mob/GymLeaders
	GymLeader1
		icon = 'NPCGymLeaders.dmi'
		icon_state = "Gym1"
		name = "Leader Lorona"
		NPC = 1
		verb/Challenge_Leader()
			set src in oview(1)
			if(usr.GymLeader1 == 1)
				alert(usr,"You have already defeated Gym Leader Lorona!","Callenge")
				return
			if(usr.GymLeader1 == 0)
				switch(alert(usr,"Challenge Leader Lorona?","Challenge","Challenge","Cancel"))
					if("Cancel")
						alert("Challenge Canceled!")
						return
					if("Challenge")
						if(usr.CloneATM == 0)
							if(usr.Slot1:Hp1 >= 1)
								usr.CloneIam = usr.Slot1
								usr.Slot1Use = 1
							if(usr.Slot1:Hp1 <= 0 && usr.Slot2:Hp1 >= 1)
								usr.CloneIam = usr.Slot2
								usr.Slot2Use = 1
							if(usr.Slot1:Hp1 <= 0 && usr.Slot2:Hp1 <= 0 && usr.Slot3:Hp1 >= 1)
								usr.CloneIam = usr.Slot3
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
						usr.CloneIam:WasInBattle = 1
						usr.TrainerBattle = 1
						usr.TrainerMoneyGain = 5000
						usr.TrainerOpName = "[src.name]"
						usr.FirstOpOut = 1
						usr.GymLeader1 = 1
						usr.frozen = 1
						usr.TrainerBtlLogOut = 1
						usr.TrainerBtlLogoutIs = "G1"
						usr.TrainerPkmOps = 4
						usr.TrainerPkmOutis = 1
						usr.TrainerPkm1is = "Spearow7"
						usr.TrainerPkm2is = "Sandshrew9"
						usr.TrainerPkm3is = "Spearow12"
						usr.TrainerPkm4is = "Pidgey10"
						usr.BeginBattle()
