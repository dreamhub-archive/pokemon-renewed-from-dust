mob/var/TrainerBtlLogOut = 0
mob/var/TrainerBtlLogoutIs = 0
mob/var/TrainerName = ""

obj/BtlO
	icon = 'BattleOverlay.dmi'
	layer = FLOAT_LAYER

mob/NPCBattlers
	Trainer1
		icon = 'NPCTrainers.dmi'
		icon_state = "M1South"
		name = "Mark"
		NPC = 1
		New()
			..()
			spawn() src.CHKBttl()
		proc
			CHKBttl()
				//For any Player within 6 squares down Battle
				for(var/mob/M in oview(5))
					if(M.x == src.x && M.y <= src.y && M.client && M.NPCBattled1 == 0 && M.BtlLogout == 0)
						if(M.CloneATM == 0)
							if(M.Slot1:Hp1 >= 1)
								M.CloneIam = M.Slot1
								M.Slot1Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 >= 1)
								M.CloneIam = M.Slot2
								M.Slot2Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 <= 0 && M.Slot3:Hp1 >= 1)
								M.CloneIam = M.Slot3
								M.Slot3Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 <= 0 && M.Slot3:Hp1 <= 0 && M.Slot4:Hp1 >= 1)
								M.CloneIam = M.Slot4
								M.Slot4Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 <= 0 && M.Slot3:Hp1 <= 0 && M.Slot4:Hp1 <= 0 && M.Slot5:Hp1 >= 1)
								M.CloneIam = M.Slot5
								M.Slot5Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 <= 0 && M.Slot3:Hp1 <= 0 && M.Slot4:Hp1 <= 0 && M.Slot5:Hp1 <= 0 && M.Slot6:Hp1 >= 1)
								M.CloneIam = M.Slot6
								M.Slot6Use = 1
						if(M.CloneATM == 1)
							if(M.CloneIam == M.Slot1)
								M.Slot1Use = 1
							if(M.CloneIam == M.Slot2)
								M.Slot2Use = 1
							if(M.CloneIam == M.Slot3)
								M.Slot3Use = 1
							if(M.CloneIam == M.Slot4)
								M.Slot4Use = 1
							if(M.CloneIam == M.Slot5)
								M.Slot5Use = 1
							if(M.CloneIam == M.Slot6)
								M.Slot6Use = 1
						M.CloneIam:WasInBattle = 1
						M.TrainerBattle = 1
						M.TrainerMoneyGain = 1000
						M.TrainerOpName = "[src.name]"
						M.FirstOpOut = 1
						M.NPCBattled1 = 1
						M.TrainerBtlLogOut = 1
						M.TrainerBtlLogoutIs = "T1"
						M.TrainerPkmOps = 2
						M.TrainerPkmOutis = 1
						M.frozen = 1
						M.TrainerPkm1is = "Bulbasaur3"
						M.TrainerPkm2is = "Charmander3"
						alert(M,"[src.name]: Ha! I can see you! Lets battle!","Pokemon Battle")
						sleep(5)
						M.BeginBattle()
				spawn(1) src.CHKBttl()
	Trainer2
		icon = 'NPCTrainers.dmi'
		icon_state = "M1West"
		name = "Tyler"
		NPC = 1
		New()
			..()
			spawn() src.CHKBttl()
		proc
			CHKBttl()
				//For any Player within 4 squares left Battle
				for(var/mob/M in oview(7))
					if(M.y == src.y && M.x <= src.x && M.client && M.NPCBattled2 == 0 && M.BtlLogout == 0)
						if(M.CloneATM == 0)
							if(M.Slot1:Hp1 >= 1)
								M.CloneIam = M.Slot1
								M.Slot1Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 >= 1)
								M.CloneIam = M.Slot2
								M.Slot2Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 <= 0 && M.Slot3:Hp1 >= 1)
								M.CloneIam = M.Slot3
								M.Slot3Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 <= 0 && M.Slot3:Hp1 <= 0 && M.Slot4:Hp1 >= 1)
								M.CloneIam = M.Slot4
								M.Slot4Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 <= 0 && M.Slot3:Hp1 <= 0 && M.Slot4:Hp1 <= 0 && M.Slot5:Hp1 >= 1)
								M.CloneIam = M.Slot5
								M.Slot5Use = 1
							if(M.Slot1:Hp1 <= 0 && M.Slot2:Hp1 <= 0 && M.Slot3:Hp1 <= 0 && M.Slot4:Hp1 <= 0 && M.Slot5:Hp1 <= 0 && M.Slot6:Hp1 >= 1)
								M.CloneIam = M.Slot6
								M.Slot6Use = 1
						if(M.CloneATM == 1)
							if(M.CloneIam == M.Slot1)
								M.Slot1Use = 1
							if(M.CloneIam == M.Slot2)
								M.Slot2Use = 1
							if(M.CloneIam == M.Slot3)
								M.Slot3Use = 1
							if(M.CloneIam == M.Slot4)
								M.Slot4Use = 1
							if(M.CloneIam == M.Slot5)
								M.Slot5Use = 1
							if(M.CloneIam == M.Slot6)
								M.Slot6Use = 1
						M.CloneIam:WasInBattle = 1
						M.TrainerBattle = 1
						M.TrainerMoneyGain = 500
						M.TrainerOpName = "[src.name]"
						M.FirstOpOut = 1
						M.NPCBattled2 = 1
						M.TrainerBtlLogOut = 1
						M.TrainerBtlLogoutIs = "T2"
						M.TrainerPkmOps = 1
						M.frozen = 1
						M.TrainerPkmOutis = 1
						M.TrainerPkm1is = "Squirtle5"
						alert(M,"[src.name]: Hey, Lets battle!","Pokemon Battle")
						sleep(5)
						M.BeginBattle()
				spawn(1) src.CHKBttl()

