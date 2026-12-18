mob/var
	OpAtk1pp = 0
	OpAtk2pp = 0
	OpAtk3pp = 0
	OpAtk4pp = 0
	Effectiveness = ""
	MyEffectiveness = ""

mob/proc
	SpeedDeath()
		if(src.UHp1 <= 0)
			src.UHp1 = 0
			src.PkmCanBtlnum -= 1
			if(src.TrainerBattle == 0)
				if(src.PkmCanBtlnum <= 0)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] Fainted! You Lost.."
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					sleep(10)
					src.UFainted = 1
					src.EndDeleteBattleHUD()
					return
				else
					src.DeathSwitch()
			else
				if(src.PkmCanBtlnum <= 0)
					var/MoneyLoss
					if(src.Money >= 400)
						MoneyLoss = round(src.Money / 4)
						sleep(10)
						src.DeleteMsgScreen()
						src.screenmessage = "[src.UName] Fainted! You Lost.. Handed Over $[MoneyLoss]!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.Money -= MoneyLoss
						sleep(10)
						src.UFainted = 1
						src.EndDeleteBattleHUD()
						return
					if(src.Money <= 99)
						MoneyLoss = 0
						sleep(10)
						src.DeleteMsgScreen()
						src.screenmessage = "[src.UName] Fainted! You Lost.."
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						sleep(10)
						src.UFainted = 1
						src.EndDeleteBattleHUD()
						return
					if(src.Money >= 100 && src.Money <= 399)
						MoneyLoss = 100
						sleep(10)
						src.DeleteMsgScreen()
						src.screenmessage = "[src.UName] Fainted! You Lost.. Handed Over $[MoneyLoss]!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.Money -= MoneyLoss
						sleep(10)
						src.UFainted = 1
						src.EndDeleteBattleHUD()
						return
					else
						MoneyLoss = 0
						sleep(10)
						src.DeleteMsgScreen()
						src.screenmessage = "[src.UName] Fainted! You Lost.."
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						sleep(10)
						src.UFainted = 1
						src.EndDeleteBattleHUD()
						return
				else
					src.DeathSwitch()

		if(src.OpHp1 <= 0)
			src.OpHp1 = 0
			src.DataGain()
			return
		if(src.OpHp1 >= 1 && src.TriedRun == 0)
			sleep(10)
			src.PreformAttack2()
		if(src.OpHp1 >= 1 && src.TriedRun == 1)
			sleep(10)
			src.TriedRun = 0
			src.CheckOpDeath3()
	EkAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				aDmgW = 1
				src.Effectiveness = "! It was not very effective!"
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Wrap
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 15 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Wrap for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Wrap for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//Leer
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.UDefDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Leer on [src.UName], but no effect!"
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Leer on [src.UName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Leer on [src.UName]! [src.UName]'s Attack went down!"
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Leer on [src.UName]! [src.UName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.UDefDwnLvl == 0)
					src.UDef = round(src.UAtk * 0.66)
				if(src.UDefDwnLvl == 1)
					src.UDef = round(src.UAtk * 0.76)
				if(src.UDefDwnLvl == 2)
					src.UDef = round(src.UAtk * 0.80)
				if(src.UDefDwnLvl == 3)
					src.UDef = round(src.UAtk * 0.84)
				if(src.UDefDwnLvl == 4)
					src.UDef = round(src.UAtk * 0.84)
				if(src.UDefDwnLvl == 5)
					src.UDef = round(src.UAtk * 0.88)
				src.UDefDwnLvl += 1
				if(src.UDef <= 1)
					src.UDef = 1
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
	PikaAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				aDmgW = 1
				src.Effectiveness = "! It was not very effective!"
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Thundershock
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Normal" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Electr" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Psychc" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "Ice" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Dragon")
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Flying" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Normal" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Normal" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ice" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Psychc" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Flying")
				DmgWeakness = 2
				src.Effectiveness = "! Its Supper effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "Ground")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "Electr")
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Flying")
				DmgWeakness = 4
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 40 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Thundershock for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Thundershock for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//Growl
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.UAtkDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName], but no effect!"
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.UAtkDwnLvl == 0)
					src.UAtk = round(src.UAtk * 0.66)
				if(src.UAtkDwnLvl == 1)
					src.UAtk = round(src.UAtk * 0.76)
				if(src.UAtkDwnLvl == 2)
					src.UAtk = round(src.UAtk * 0.80)
				if(src.UAtkDwnLvl == 3)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 4)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 5)
					src.UAtk = round(src.UAtk * 0.88)
				src.UAtkDwnLvl += 1
				if(src.UAtk <= 1)
					src.UAtk = 1
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
	BulbaAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				aDmgW = 1
				src.Effectiveness = "! It was not very effective!"
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Tackle
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//Growl
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.UAtkDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName], but no effect!"
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.UAtkDwnLvl == 0)
					src.UAtk = round(src.UAtk * 0.66)
				if(src.UAtkDwnLvl == 1)
					src.UAtk = round(src.UAtk * 0.76)
				if(src.UAtkDwnLvl == 2)
					src.UAtk = round(src.UAtk * 0.80)
				if(src.UAtkDwnLvl == 3)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 4)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 5)
					src.UAtk = round(src.UAtk * 0.88)
				src.UAtkDwnLvl += 1
				if(src.UAtk <= 1)
					src.UAtk = 1
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
	SquirtAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				aDmgW = 1
				src.Effectiveness = "no Effect "
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Tackle
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//Tail Whip
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.UDefDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Tail Whip on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Tail Whip on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Tail Whip on [src.UName]! [src.UName]'s Defence went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Tail Whip on [src.UName]! [src.UName]'s Defence went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.UDefDwnLvl == 0)
					src.UDef = round(src.UDef * 0.66)
				if(src.UDefDwnLvl == 1)
					src.UDef = round(src.UDef * 0.76)
				if(src.UDefDwnLvl == 2)
					src.UDef = round(src.UDef * 0.80)
				if(src.UDefDwnLvl == 3)
					src.UDef = round(src.UDef * 0.84)
				if(src.UDefDwnLvl == 4)
					src.UDef = round(src.UDef * 0.84)
				if(src.UDefDwnLvl == 5)
					src.UDef = round(src.UDef * 0.88)
				src.UDefDwnLvl += 1
				if(src.UDef <= 1)
					src.UDef = 1
				if(src.USpd >= src.OpSpd)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
	SandAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Scratch
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Scratch but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Scratch for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Scratch but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Scratch for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//Growl
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.UAtkDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.UAtkDwnLvl == 0)
					src.UAtk = round(src.UAtk * 0.66)
				if(src.UAtkDwnLvl == 1)
					src.UAtk = round(src.UAtk * 0.76)
				if(src.UAtkDwnLvl == 2)
					src.UAtk = round(src.UAtk * 0.80)
				if(src.UAtkDwnLvl == 3)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 4)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 5)
					src.UAtk = round(src.UAtk * 0.88)
				src.UAtkDwnLvl += 1
				if(src.UAtk <= 1)
					src.UAtk = 1
				if(src.USpd >= src.OpSpd)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
	CharAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Scratch
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Scratch but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Scratch for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Scratch but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Scratch for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//Growl
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.UAtkDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.UAtkDwnLvl == 0)
					src.UAtk = round(src.UAtk * 0.66)
				if(src.UAtkDwnLvl == 1)
					src.UAtk = round(src.UAtk * 0.76)
				if(src.UAtkDwnLvl == 2)
					src.UAtk = round(src.UAtk * 0.80)
				if(src.UAtkDwnLvl == 3)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 4)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 5)
					src.UAtk = round(src.UAtk * 0.88)
				src.UAtkDwnLvl += 1
				if(src.UAtk <= 1)
					src.UAtk = 1
				if(src.USpd >= src.OpSpd)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
	CaterAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Tackle
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//String Shot
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.USpdDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used String Shot on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used String Shot on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				var/wasfast = 0
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used String Shot on [src.UName]! [src.UName]'s Speed went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used String Shot on [src.UName]! [src.UName]'s Speed went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						wasfast = 0
					else
						wasfast = 1
				if(src.USpdDwnLvl == 0)
					src.USpd = round(src.USpd * 0.66)
				if(src.USpdDwnLvl == 1)
					src.USpd = round(src.USpd * 0.76)
				if(src.USpdDwnLvl == 2)
					src.USpd = round(src.USpd * 0.80)
				if(src.USpdDwnLvl == 3)
					src.USpd = round(src.USpd * 0.84)
				if(src.USpdDwnLvl == 4)
					src.USpd = round(src.USpd * 0.84)
				if(src.USpdDwnLvl == 5)
					src.USpd = round(src.USpd * 0.88)
				src.USpdDwnLvl += 1
				if(src.USpd <= 1)
					src.USpd = 1
				if(wasfast == 1)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
	WeedAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Poison Sting
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == ""  || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Normal" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Psychc" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Grass")
				DmgWeakness = 2
				src.Effectiveness = "! Its Supper effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison")
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 15 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Poison Sting but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Poison Sting for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Poison Sting but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Poison Sting for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//String Shot
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.USpdDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used String Shot on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.OpName] used String Shot on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				var/wasfast = 0
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used String Shot on [src.UName]! [src.UName]'s Speed went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used String Shot on [src.UName]! [src.UName]'s Speed went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						wasfast = 0
					else
						wasfast = 1
				if(src.USpdDwnLvl == 0)
					src.USpd = round(src.USpd * 0.66)
				if(src.USpdDwnLvl == 1)
					src.USpd = round(src.USpd * 0.76)
				if(src.USpdDwnLvl == 2)
					src.USpd = round(src.USpd * 0.80)
				if(src.USpdDwnLvl == 3)
					src.USpd = round(src.USpd * 0.84)
				if(src.USpdDwnLvl == 4)
					src.USpd = round(src.USpd * 0.84)
				if(src.USpdDwnLvl == 5)
					src.USpd = round(src.USpd * 0.88)
				src.USpdDwnLvl += 1
				if(src.USpd <= 1)
					src.USpd = 1
				if(wasfast == 1)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
	SpearAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Peck
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Electr" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "Electr" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel")
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Fight" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Normal" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Normal" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Fight" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Psychc" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Psychc" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Fight")
				DmgWeakness = 2
				src.Effectiveness = "! Its Supper effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Fight")
				DmgWeakness = 4
				src.Effectiveness = "! Its Supper effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Rock")
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpSpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Peck but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Peck for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Peck but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Peck for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//Growl
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.UAtkDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Growl on [src.UName]! [src.UName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.UAtkDwnLvl == 0)
					src.UAtk = round(src.UAtk * 0.66)
				if(src.UAtkDwnLvl == 1)
					src.UAtk = round(src.UAtk * 0.76)
				if(src.UAtkDwnLvl == 2)
					src.UAtk = round(src.UAtk * 0.80)
				if(src.UAtkDwnLvl == 3)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 4)
					src.UAtk = round(src.UAtk * 0.84)
				if(src.UAtkDwnLvl == 5)
					src.UAtk = round(src.UAtk * 0.88)
				src.UAtkDwnLvl += 1
				if(src.UAtk <= 1)
					src.UAtk = 1
				if(src.USpd >= src.OpSpd)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
	PidgeyAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Tackle
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpSpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return

		if(atk == 2)
			//Gust
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Electr" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dragon" && src.CloneIam:PkmType2 == "Electr" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel")
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Fight" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Normal" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Normal" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Fight" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Poison" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Psychc" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Psychc" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Fight")
				DmgWeakness = 2
				src.Effectiveness = "! Its Supper effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Fight")
				DmgWeakness = 4
				src.Effectiveness = "! Its Supper effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Rock")
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpSpAtk * 40 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Gust but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Gust for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Gust but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Gust for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
	RattAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//Tackle
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpSpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle but [src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Attacked [src.UName] with Tackle for [Dmg] Damage[src.Effectiveness]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 2)
			//Tail Whip
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(src.UDefDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Tail Whip on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.OpName] used Tail Whip on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Tail Whip on [src.UName]! [src.UName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Tail Whip on [src.UName]! [src.UName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.UDefDwnLvl == 0)
					src.UDef = round(src.UAtk * 0.66)
				if(src.UDefDwnLvl == 1)
					src.UDef = round(src.UAtk * 0.76)
				if(src.UDefDwnLvl == 2)
					src.UDef = round(src.UAtk * 0.80)
				if(src.UDefDwnLvl == 3)
					src.UDef = round(src.UAtk * 0.84)
				if(src.UDefDwnLvl == 4)
					src.UDef = round(src.UAtk * 0.84)
				if(src.UDefDwnLvl == 5)
					src.UDef = round(src.UAtk * 0.88)
				src.UDefDwnLvl += 1
				if(src.UDef <= 1)
					src.UDef = 1
				if(src.USpd >= src.OpSpd)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
	MetaAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//String Shot
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			if(src.USpdDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used String Shot on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used String Shot on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				var/wasfast = 0
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used String Shot on [src.UName]! [src.UName]'s Speed went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used String Shot on [src.UName]! [src.UName]'s Speed went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						wasfast = 0
					else
						wasfast = 1
				if(src.USpdDwnLvl == 0)
					src.USpd = round(src.USpd * 0.66)
				if(src.USpdDwnLvl == 1)
					src.USpd = round(src.USpd * 0.76)
				if(src.USpdDwnLvl == 2)
					src.USpd = round(src.USpd * 0.80)
				if(src.USpdDwnLvl == 3)
					src.USpd = round(src.USpd * 0.84)
				if(src.USpdDwnLvl == 4)
					src.USpd = round(src.USpd * 0.84)
				if(src.USpdDwnLvl == 5)
					src.USpd = round(src.USpd * 0.88)
				src.USpdDwnLvl += 1
				if(src.USpd <= 1)
					src.USpd = 1
				if(wasfast == 1)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
		if(atk == 2)
			//Harden
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(OpDefUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Harden, but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Harden, but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				if(src.OpDefUpLvl == 0)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 1)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 2)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 3)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 4)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 5)
					src.OpDef = round(src.OpDef * 1.5)
				src.OpDefUpLvl += 1
				if(src.USpd >= src.OpSpd)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
	KakuAtk()
		var/atk = pick(1,2)
		noPP
		if(src.OpAtk1pp <= 0 && src.OpAtk2pp <= 0)
			//Struggle
			atk = 0
			var/DmgWeakness
			var/aDmgW = 0
			if(src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Bug" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Water" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Grass" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Rock" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Fight" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Ground" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Psychc" || src.CloneIam:PkmType1 == "Steel" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Fire" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Rock" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Grass" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Steel" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Steel" )
				DmgWeakness = 0.5
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "" || src.CloneIam:PkmType1 == "Ground" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Bug" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Flying" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Poison" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Fire" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dragon" || src.CloneIam:PkmType1 == "Ghost" && src.CloneIam:PkmType2 == "Dark" || src.CloneIam:PkmType1 == "Electr" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Ice" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Dark" && src.CloneIam:PkmType2 == "Ghost" || src.CloneIam:PkmType1 == "Water" && src.CloneIam:PkmType2 == "Ghost")
				DmgWeakness = 0
				src.Effectiveness = "no Effect!"
				aDmgW = 1
			if(src.CloneIam:PkmType1 == "Steel"  && src.CloneIam:PkmType2 == "Rock" )
				DmgWeakness = 0.25
				src.Effectiveness = "! It was not very effective!"
				aDmgW = 1
			if(aDmgW == 0)
				DmgWeakness = 1
				src.Effectiveness = "!"
			var/Dmg = round(((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			if(aDmgW == 0 && Dmg <= 1)
				Dmg = 1
			var/Recoil = round(Dmg / 4)
			if(Recoil <= 1)
				Recoil = 1
			sleep(10)
			src.DeleteMsgScreen()
			if(src.TrainerBattle == 0)
				if(DmgWeakness == 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "Wild [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] Wild [src.OpName] receive [Recoil] Damage!"
			if(src.TrainerBattle == 1)
				if(DmgWeakness == 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] but [src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
				if(DmgWeakness != 0)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] Used Struggle on [src.UName] for [Dmg] Damage[src.Effectiveness] [src.OpName] receive [Recoil] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Recoil
			src.CloneIam:Hp1 -= Dmg
			src.UHp1 -= Dmg
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.UHp1]",1),152)
			src.UpdateMeeters()
			if(src.USpd >= src.OpSpd)
				if(src.USpd == src.OpSpd)
					src.SpeedDeath()
					return
				else
					src.CheckUDeath()
					return
			else
				src.SpeedDeath()
				return
		if(atk == 1)
			//String Shot
			if(src.OpAtk1pp <= 0)
				atk = 2
				goto noPP
			if(src.USpdDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used String Shot on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used String Shot on [src.UName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				var/wasfast = 0
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used String Shot on [src.UName]! [src.UName]'s Speed went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used String Shot on [src.UName]! [src.UName]'s Speed went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						wasfast = 0
					else
						wasfast = 1
				if(src.USpdDwnLvl == 0)
					src.USpd = round(src.USpd * 0.66)
				if(src.USpdDwnLvl == 1)
					src.USpd = round(src.USpd * 0.76)
				if(src.USpdDwnLvl == 2)
					src.USpd = round(src.USpd * 0.80)
				if(src.USpdDwnLvl == 3)
					src.USpd = round(src.USpd * 0.84)
				if(src.USpdDwnLvl == 4)
					src.USpd = round(src.USpd * 0.84)
				if(src.USpdDwnLvl == 5)
					src.USpd = round(src.USpd * 0.88)
				src.USpdDwnLvl += 1
				if(src.USpd <= 1)
					src.USpd = 1
				if(wasfast == 1)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return
		if(atk == 2)
			//Harden
			if(src.OpAtk2pp <= 0)
				atk = 1
				goto noPP
			if(OpDefUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				if(src.TrainerBattle == 0)
					src.screenmessage = "Wild [src.OpName] used Harden, but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.TrainerBattle == 1)
					src.screenmessage = "[src.TrainerOpName]'s [src.OpName] used Harden, but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.USpd >= src.OpSpd)
					if(src.USpd == src.OpSpd)
						src.SpeedDeath()
						return
					else
						src.CheckUDeath()
						return
				else
					src.SpeedDeath()
					return
			else
				if(src.OpDefUpLvl == 0)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 1)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 2)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 3)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 4)
					src.OpDef = round(src.OpDef * 1.5)
				if(src.OpDefUpLvl == 5)
					src.OpDef = round(src.OpDef * 1.5)
				src.OpDefUpLvl += 1
				if(src.USpd >= src.OpSpd)
					src.CheckUDeath()
					return
				else
					src.SpeedDeath()
					return

