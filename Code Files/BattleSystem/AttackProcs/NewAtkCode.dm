
mob/proc
	PreformAttack()
		var/AtkPwr
		var/AtkType
		var/Special = ""
		var/Hurt
		var/AtkName = ""
		var/Wait
		if(src.Button1 == 1)
			src.CheckDmgWeakness()
			src.Button1 = 0
			Special = "[src.CloneIam:Atk1Special]"
			AtkPwr = src.CloneIam:Atk1Pwr
			src.CloneIam:PPAtk1Used -= 1
			AtkName = "[src.CloneIam:HasAtk1]"
			if(src.CloneIam:Atk1hurt == 1)
				Hurt = 1
			if(src.CloneIam:Atk1hurt == 0)
				Hurt = 0
			if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1 || src.CloneIam:Atk1Typ == src.CloneIam:PkmType2)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1 && src.CloneIam:Atk1Typ != src.CloneIam:PkmType2)
				AtkType = src.UAtk
			if(Special == "Wait1")
				src.WaitedAtk = 1
				src.WaitedAtkIs = 1
				Wait = 1
				src.screenmessage = "[src.UName] is gathering energy!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
		if(src.Button2 == 1)
			src.CheckDmgWeakness()
			src.Button2 = 0
			AtkPwr = src.CloneIam:Atk2Pwr
			Special = "[src.CloneIam:Atk2Special]"
			src.CloneIam:PPAtk2Used -= 1
			AtkName = "[src.CloneIam:HasAtk2]"
			if(src.CloneIam:Atk2hurt == 1)
				Hurt = 1
			if(src.CloneIam:Atk2hurt == 0)
				Hurt = 0
			if(src.CloneIam:Atk2Typ == src.CloneIam:PkmType1 || src.CloneIam:Atk2Typ == src.CloneIam:PkmType2)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk2Typ != src.CloneIam:PkmType1 && src.CloneIam:Atk2Typ != src.CloneIam:PkmType2)
				AtkType = src.UAtk
			if(Special == "Wait1")
				src.WaitedAtk = 1
				src.WaitedAtkIs = 2
				Wait = 1
				src.screenmessage = "[src.UName] is gathering energy!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
		if(src.Button3 == 1)
			src.CheckDmgWeakness()
			src.Button3 = 0
			AtkPwr = src.CloneIam:Atk3Pwr
			Special = "[src.CloneIam:Atk3Special]"
			src.CloneIam:PPAtk3Used -= 1
			AtkName = "[src.CloneIam:HasAtk3]"
			if(src.CloneIam:Atk3hurt == 1)
				Hurt = 1
			if(src.CloneIam:Atk3hurt == 0)
				Hurt = 0
			if(src.CloneIam:Atk3Typ == src.CloneIam:PkmType1 || src.CloneIam:Atk3Typ == src.CloneIam:PkmType2)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk3Typ != src.CloneIam:PkmType1 && src.CloneIam:Atk3Typ != src.CloneIam:PkmType2)
				AtkType = src.UAtk
			if(Special == "Wait1")
				src.WaitedAtk = 1
				src.WaitedAtkIs = 3
				Wait = 1
				src.screenmessage = "[src.UName] is gathering energy!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
		if(src.Button4 == 1)
			src.CheckDmgWeakness()
			src.Button4 = 0
			AtkPwr = src.CloneIam:Atk4Pwr
			Special = "[src.CloneIam:Atk4Special]"
			src.CloneIam:PPAtk4Used -= 1
			AtkName = "[src.CloneIam:HasAtk4]"
			if(src.CloneIam:Atk4hurt == 1)
				Hurt = 1
			if(src.CloneIam:Atk4hurt == 0)
				Hurt = 0
			if(src.CloneIam:Atk4Typ == src.CloneIam:PkmType1 || src.CloneIam:Atk4Typ == src.CloneIam:PkmType2)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk4Typ != src.CloneIam:PkmType1 && src.CloneIam:Atk4Typ != src.CloneIam:PkmType2)
				AtkType = src.UAtk
			if(Special == "Wait1")
				src.WaitedAtk = 1
				src.WaitedAtkIs = 2
				Wait = 1
				src.screenmessage = "[src.UName] is gathering energy!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
		if(Hurt == 1)
			src.DeleteMsgScreen()
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * AtkPwr / src.OpDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100)
			if(Wait == 1)
				Dmg = 0
			if(src.DmgWeakness == 0 && Special != "40SetDmg")
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src]'s [src.UName] Tried to Attack [src.PVPOp]'s [src.OpName] with [AtkName] but had no effect!"
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
				if(src.PVPing == 0 && src.TrainerBattle == 1)
					src.screenmessage = "[src.UName] Tried to Attack [src.TrainerOpName]'s [src.OpName] with [AtkName] but had no effect!"
				if(src.PVPing == 0 && src.TrainerBattle == 0)
					src.screenmessage = "[src.UName] Tried to Attack Wild [src.OpName] with [AtkName] but had no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(Special == "Poison")
				if(src.OpPoison == 1)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
						src.PVPOp:screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] Attacked [src.TrainerOpName]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					var/Poison = pick(1,2,3,4,5)
					if(Poison == 1)
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]! [src.OpName] was Poisoned!"
							src.PVPOp:screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						if(src.PVPing == 0 && src.TrainerBattle == 1)
							src.screenmessage = "[src.UName] Attacked [src.TrainerOpName]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness] [src.TrainerOpName]'s [src.OpName] was Poisoned!"
						if(src.PVPing == 0 && src.TrainerBattle == 0)
							src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness] Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.DeleteUHP1()
						src.DisplayUHp(copytext("[src.UHp1]",1),152)
					else
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
							src.PVPOp:screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
							src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						if(src.PVPing == 0 && src.TrainerBattle == 1)
							src.screenmessage = "[src.UName] Attacked [src.TrainerOpName]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
						if(src.PVPing == 0 && src.TrainerBattle == 0)
							src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.DeleteUHP1()
						src.DisplayUHp(copytext("[src.UHp1]",1),152)
			if(Special == "40SetDmg")
				Dmg = 40
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src]'s [src.UName] Attacked [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
					src.PVPOp:screenmessage = "[src]'s [src.UName] Attacked [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
				if(src.PVPing == 0 && src.TrainerBattle == 1)
					src.screenmessage = "[src.UName] Attacked [src.TrainerOpName]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
				if(src.PVPing == 0 && src.TrainerBattle == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
			if(Special == "HPGain")
				var/Gain = round(Dmg / 2)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.screenmessage = "[src.UName] used [AtkName] for [Dmg] Damage[src.MyEffectiveness] [src.UName] Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:screenmessage = "[src.UName] used [AtkName] for [Dmg] Damage[src.MyEffectiveness] [src.UName] Gained [Gain] Hp Points!"
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:Hp1 = src.PVPOp:Hp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(Special == "HPloss")
				var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * AtkPwr / src.UDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100) / 5
				src.OpHp1 -= Dmg
				src.UHp1 -= Recoil
				src.CloneIam:Hp1 -= Recoil
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:OpHp1 -= Recoil
					src.screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness] [src.UName] took [Recoil] Recoil Damage!"
					src.PVPOp:screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness] [src.UName] took [Recoil] Recoil Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness] [src.UName] took [Recoil] Recoil Damage!"
				src.UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.CheckUDeath()
				if(src.PVPing == 1)
					src.CheckUPVPDeath()
			if(Special == "")
				if(src.PVPing == 1)
					src.screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:screenmessage = "[src]'s [src.UName] Attacked [src.PVPOp]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0 && src.TrainerBattle == 1)
					src.screenmessage = "[src.UName] Attacked [src.TrainerOpName]'s [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0 && src.TrainerBattle == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [AtkName] for [Dmg] Damage[src.MyEffectiveness]"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			if(src.PVPing == 1)
				src.PVPOp:CloneIam:Hp1 -= Dmg
				src.PVPOp:UHp1 -= Dmg
				src.PVPOp:UpdateMeeters()
				src.CheckPVPOpDeath()
			if(src.PVPing == 0)
				src.CheckOpDeath()
		if(Hurt == 0)
			src.DeleteMsgScreen()
			if(Special == "DefUp")
				if(src.UDefUpLvl == 6)
					src.CloneIam:PPAtk2Used -= 1
					src.screenmessage = "[src.UName] used [AtkName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:screenmessage = "[src.UName] used [AtkName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.CheckOpDeath()
				else
					src.DefUpProc()
					src.CloneIam:PPAtk2Used -= 1
					src.screenmessage = "[src.UName] used [AtkName]! Defence Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:screenmessage = "[src.UName] used [AtkName]! Defence Increased!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.CheckOpDeath()
			if(Special == "HPGain")
				var/Div = pick(5,6,7,8)
				var/Gain = round(src.CloneIam:Hp2 / Div)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.screenmessage = "[src.UName] used [AtkName]! [src.UName] Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.UpdateMeeters()
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:screenmessage = "[src.UName] used [AtkName]! [src.UName] Gained [Gain] Hp Points!"
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:OpHp1 = src.PVPOp:OpHp2
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					src.PVPOp:UpdateMeeters()
					src.CheckPVPOpDeath()
				else
					src.DeleteUHP1()
					src.DisplayUHp(copytext("[src.UHp1]",1),152)
					src.CheckOpDeath()
			if(Special == "SpAtkUp")
				if(src.USpAtkUpLvl == 6)
					src.screenmessage = "[src.UName] used [AtkName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.CheckOpDeath()
				else
					src.SpAtkUpProc()
					src.screenmessage = "[src.UName] used [AtkName]! Special Attack Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.CheckOpDeath()
			if(Special == "Spd")
				if(src.OpSpdDwnLvl == 6)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [AtkName] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName], but no effect!"
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName], but no effect!"
					if(src.PVPing == 1)
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
				else
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [AtkName] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName]! [src.TrainerOpName]'s [src.OpName]'s Attack went down!"
					src.SpdDwnProc()
					if(src.PVPing == 1)
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(Special == "Def")
				if(src.OpDefDwnLvl == 6)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [AtkName] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName], but no effect!"
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName], but no effect!"
					if(src.PVPing == 1)
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
				else
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [AtkName] on [src.OpName]! Wild [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName]! [src.TrainerOpName]'s [src.OpName]'s Attack went down!"
					src.DefDwnProc()
					if(src.PVPing == 1)
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()

			if(Special == "Atk")
				if(src.OpAtkDwnLvl == 6)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [AtkName] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName], but no effect!"
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName], but no effect!"
					if(src.PVPing == 1)
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
				else
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [AtkName] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName]! [src.TrainerOpName]'s [src.OpName]'s Attack went down!"
					src.AtkDwnProc()
					if(src.PVPing == 1)
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()

			if(Special == "Poison")
				if(src.OpPoison == 1)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [AtkName] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName], but no effect!"
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName], but no effect!"
					if(src.PVPing == 1)
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
				else
					var/Poison = pick(1,2,3)
					if(Poison == 1)
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [AtkName] on [src.OpName]! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						if(src.PVPing == 0 && src.TrainerBattle == 0)
							src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
						if(src.PVPing == 0 && src.TrainerBattle == 1)
							src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName]! [src.TrainerOpName]'s [src.OpName] was Poisoned!"
						if(src.PVPing == 1)
							src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
							src.CheckPVPOpDeath()
						else
							src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
							src.CheckOpDeath()
					else
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [AtkName] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						if(src.PVPing == 0 && src.TrainerBattle == 0)
							src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName], but missed!"
						if(src.PVPing == 0 && src.TrainerBattle == 1)
							src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName], but missed!"
						if(src.PVPing == 1)
							src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
							src.CheckPVPOpDeath()
						else
							src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
							src.CheckOpDeath()
			if(Special == "Sleep")
				if(src.OpSleep == 1)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [AtkName] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
					if(src.PVPing == 0 && src.TrainerBattle == 0)
						src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName], but no effect!"
					if(src.PVPing == 0 && src.TrainerBattle == 1)
						src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName], but no effect!"
					if(src.PVPing == 1)
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckPVPOpDeath()
					else
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
				else
					var/Sleep = pick(1,2,3)
					if(Sleep == 1)
						src.OpSleep = 1
						src.OpSleepTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [AtkName] on [src.OpName]! [src.OpName] went to Sleep!"
							src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						if(src.PVPing == 0 && src.TrainerBattle == 0)
							src.screenmessage = "[src.UName] used [AtkName] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
						if(src.PVPing == 0 && src.TrainerBattle == 1)
							src.screenmessage = "[src.UName] used [AtkName] on [src.TrainerOpName]'s [src.OpName]! [src.TrainerOpName]'s [src.OpName] went to Sleep!"
						if(src.PVPing == 1)
							src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
							src.CheckPVPOpDeath()
						else
							src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
							src.CheckOpDeath()
					else
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
						if(src.PVPing == 0 && src.TrainerBattle == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but missed!"
						if(src.PVPing == 0 && src.TrainerBattle == 1)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.TrainerOpName]'s [src.OpName], but missed!"
						if(src.PVPing == 1)
							src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
							src.CheckPVPOpDeath()
						else
							src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
							src.CheckOpDeath()
