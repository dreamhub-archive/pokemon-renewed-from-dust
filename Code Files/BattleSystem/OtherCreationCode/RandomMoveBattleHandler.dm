area
	Grass1
		Entered(mob/M)
			M.CanBattle = 1
			M.WildPkmFieldLevel = 1
			return 1
		Exited(mob/M)
			M.CanBattle = 0
			M.WildPkmFieldLevel = 0
			return 1
	Grass2
		Entered(mob/M)
			M.CanBattle = 1
			M.WildPkmFieldLevel = 2
			return 1
		Exited(mob/M)
			M.CanBattle = 0
			M.WildPkmFieldLevel = 0
			return 1
	Grass3
		Entered(mob/M)
			M.CanBattle = 1
			M.WildPkmFieldLevel = 3
			return 1
		Exited(mob/M)
			M.CanBattle = 0
			M.WildPkmFieldLevel = 0
			return 1
	Grass4
		Entered(mob/M)
			M.CanBattle = 1
			M.WildPkmFieldLevel = 4
			return 1
		Exited(mob/M)
			M.CanBattle = 0
			M.WildPkmFieldLevel = 0
			return 1


mob/Move()
	if(usr.frozen==1)
		return 0
	if(usr.QuestBattle == 1)
		var/UBattle = pick(1,2,3,4,5,6,7,8,9,10,11,12,13,14,15)
		if(UBattle == 1)
			usr.frozen = 1
			if(usr.Slot1 == usr.CloneIam)
				usr.Slot1Use = 1
			if(usr.Slot2 == usr.CloneIam)
				usr.Slot2Use = 1
			if(usr.Slot3 == usr.CloneIam)
				usr.Slot3Use = 1
			if(usr.Slot4 == usr.CloneIam)
				usr.Slot4Use = 1
			if(usr.Slot5 == usr.CloneIam)
				usr.Slot5Use = 1
			if(usr.Slot6 == usr.CloneIam)
				usr.Slot6Use = 1
			usr.CloneIam:WasInBattle = 1
			usr.BeginBattle()
	if(usr.CanBattle == 1 && usr.CloneATM == 1)
		var/UBattle = pick(1,2,3,4,5,6,7,8,9,10,11,12,13,14,15)
		if(UBattle == 1)
			usr.frozen = 1
			if(usr.Slot1 == usr.CloneIam)
				usr.Slot1Use = 1
			if(usr.Slot2 == usr.CloneIam)
				usr.Slot2Use = 1
			if(usr.Slot3 == usr.CloneIam)
				usr.Slot3Use = 1
			if(usr.Slot4 == usr.CloneIam)
				usr.Slot4Use = 1
			if(usr.Slot5 == usr.CloneIam)
				usr.Slot5Use = 1
			if(usr.Slot6 == usr.CloneIam)
				usr.Slot6Use = 1
			usr.CloneIam:WasInBattle = 1
			usr.BeginBattle()
	if(usr.CanBattle == 1 && usr.CloneATM == 0)
		var/UBattle = pick(1,2,3,4,5,6,7,8,9,10,11,12,13,14,15)
		if(UBattle == 1)
			usr.frozen = 1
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
			usr.BeginBattle()
		else
			return ..()
	return ..()