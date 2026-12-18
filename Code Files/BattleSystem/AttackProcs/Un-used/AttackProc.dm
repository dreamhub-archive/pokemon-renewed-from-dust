
mob/proc
	PreformAttack()
		if(src.Button1 == 1 && src.CloneIam:Atk1hurt == 1)
			src.CheckDmgWeakness()
			src.Button1 = 0
			var/AtkType
			if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk1Pwr / src.OpDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100)
			src.DeleteMsgScreen()
			src.CloneIam:PPAtk1Used -= 1
			if(src.CloneIam:Atk1Special == "Poison")
				if(src.OpPoison == 1)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					var/Poison = pick(1,2,3,4,5)
					if(Poison == 1)
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!! Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					else
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk1Special == "40SetDmg")
				Dmg = 40
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:Hp1 -= Dmg
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk1Special == "Wait1")
				src.WaitedAtk = 1
				src.WaitedAtkIs = 1
				src.screenmessage = "[src.UName] is gathering energy!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk1Special == "HpGain")
				var/Gain = round(Dmg / 2)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] for [Dmg] Damage! [src.UName] Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:Hp1 -= Dmg
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:Hp1 = src.PVPOp:Hp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk1Special == "HPloss")
				var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * src.CloneIam:Atk1Pwr / src.UDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100) / 5
				src.OpHp1 -= Dmg
				src.UHp1 -= Recoil
				src.CloneIam:Hp1 -= Recoil
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:Hp1 -= Dmg
					src.PVPOp:OpHp1 -= Recoil
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
				src.UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.CheckUDeath()
				else
					src.CheckUPVPDeath()
			if(src.CloneIam:Atk1Special == "")
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:Hp1 -= Dmg
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			if(src.PVPing == 1)
				src.PVPOp:UpdateMeeters()
			src.CheckOpDeath()
		if(src.Button2 == 1 && src.CloneIam:Atk2hurt == 1)
			src.CheckDmgWeakness()
			src.Button2 = 0
			var/AtkType
			if(src.CloneIam:Atk2Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk2Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk2Pwr / src.OpDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100)
			src.DeleteMsgScreen()
			src.CloneIam:PPAtk2Used -= 1
			if(src.CloneIam:Atk2Special == "Poison")
				if(src.OpPoison == 1)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					var/Poison = pick(1,2,3,4,5)
					if(Poison == 1)
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!! Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					else
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk2Special == "40SetDmg")
				Dmg = 40
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:Hp1 -= Dmg
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk2Special == "Wait1")
				src.WaitedAtk = 1
				src.WaitedAtkIs = 2
				src.screenmessage = "[src.UName] is gathering energy!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk2Special == "HpGain")
				var/Gain = round(Dmg / 2)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] for [Dmg] Damage! [src.UName] Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:Hp1 -= Dmg
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:Hp1 = src.PVPOp:Hp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk2Special == "HPloss")
				var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * src.CloneIam:Atk2Pwr / src.UDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100) / 5
				src.OpHp1 -= Dmg
				src.UHp1 -= Recoil
				src.CloneIam:Hp1 -= Recoil
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:Hp1 -= Dmg
					src.PVPOp:OpHp1 -= Recoil
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
				src.UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.CheckUDeath()
				else
					src.CheckUPVPDeath()
			if(src.CloneIam:Atk2Special == "")
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:Hp1 -= Dmg
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			if(src.PVPing == 1)
				src.PVPOp:UpdateMeeters()
			src.CheckOpDeath()


		if(src.Button3 == 1 && src.CloneIam:Atk3hurt == 1)
			src.CheckDmgWeakness()
			src.Button3 = 0
			var/AtkType
			if(src.CloneIam:Atk3Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk3Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk3Pwr / src.OpDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100)
			src.DeleteMsgScreen()
			src.CloneIam:PPAtk3Used -= 1
			if(src.CloneIam:Atk3Special == "Poison")
				if(src.OpPoison == 1)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					var/Poison = pick(1,2,3,4,5)
					if(Poison == 1)
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!! Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					else
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk3Special == "40SetDmg")
				Dmg = 40
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:Hp1 -= Dmg
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk3Special == "Wait1")
				src.WaitedAtk = 1
				src.WaitedAtkIs = 3
				src.screenmessage = "[src.UName] is gathering energy!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk3Special == "HpGain")
				var/Gain = round(Dmg / 2)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] for [Dmg] Damage! [src.UName] Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:Hp1 -= Dmg
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:Hp1 = src.PVPOp:Hp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
			if(src.CloneIam:Atk3Special == "HPloss")
				var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * src.CloneIam:Atk3Pwr / src.UDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100) / 5
				src.OpHp1 -= Dmg
				src.UHp1 -= Recoil
				src.CloneIam:Hp1 -= Recoil
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:Hp1 -= Dmg
					src.PVPOp:OpHp1 -= Recoil
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
				src.UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.CheckUDeath()
				else
					src.CheckUPVPDeath()
			if(src.CloneIam:Atk3Special == "")
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:Hp1 -= Dmg
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			if(src.PVPing == 1)
				src.PVPOp:UpdateMeeters()
			src.CheckOpDeath()
		if(src.Button4 == 1 && src.CloneIam:Atk4hurt == 1)
			src.CheckDmgWeakness()
			src.Button4 = 0
			var/AtkType
			if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk4Pwr / src.OpDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100)
			src.DeleteMsgScreen()
			src.CloneIam:PPAtk4Used -= 1
			if(src.CloneIam:Atk4Special == "Poison")
				if(src.OpPoison == 1)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					var/Poison = pick(1,2,3,4,5)
					if(Poison == 1)
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!! Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					else
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk4Special == "40SetDmg")
				Dmg = 40
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:Hp1 -= Dmg
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk4Special == "Wait1")
				src.WaitedAtk = 1
				src.WaitedAtkIs = 4
				src.screenmessage = "[src.UName] is gathering energy!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			if(src.CloneIam:Atk4Special == "HpGain")
				var/Gain = round(Dmg / 2)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] for [Dmg] Damage! [src.UName] Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)

				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:Hp1 -= Dmg
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:Hp1 = src.PVPOp:Hp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
			if(src.CloneIam:Atk4Special == "HPloss")
				var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * src.CloneIam:Atk4Pwr / src.UDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100) / 5
				src.OpHp1 -= Dmg
				src.UHp1 -= Recoil
				src.CloneIam:Hp1 -= Recoil
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:Hp1 -= Dmg
					src.PVPOp:OpHp1 -= Recoil
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
				src.UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 0)
					src.CheckUDeath()
				else
					src.CheckUPVPDeath()
			if(src.CloneIam:Atk4Special == "")
				if(src.PVPing == 0)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				if(src.PVPing == 1)
					src.PVPOp:Hp1 -= Dmg
					src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			if(src.PVPing == 1)
				src.PVPOp:UpdateMeeters()
			src.CheckOpDeath()
		if(src.Button1 == 1 && src.CloneIam:Atk1hurt == 0)
			src.Button1 = 0
			src.DeleteMsgScreen()
			if(src.CloneIam:Atk1Special == "DefUp")
				if(src.UDefUpLvl == 6)
					src.CloneIam:PPAtk1Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.DefUpProc()
					src.CloneIam:PPAtk1Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1]! Defence Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk1Special == "HpGain")
				src.CloneIam:PPAtk1Used -= 1
				var/Div = pick(5,6,7,8)
				var/Gain = round(src.CloneIam:Hp2 / Div)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1]! Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.UpdateMeeters()

				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:OpHp1 = src.PVPOp:OpHp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.CheckOpDeath()
			if(src.CloneIam:Atk1Special == "SpAtkUp")
				if(src.USpAtkUpLvl == 6)
					src.CloneIam:PPAtk1Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.SpAtkUpProc()
					src.CloneIam:PPAtk1Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1]! Special Attack Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk1Special == "Poison")
				if(src.OpPoison == 1)
					src.CloneIam:PPAtk1Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					var/Poison = pick(1,2,3)
					if(Poison == 1)
						src.CloneIam:PPAtk1Used -= 1
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName]! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
					else
						src.CloneIam:PPAtk1Used -= 1
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but missed!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(src.CloneIam:Atk1Special == "Sleep")
				if(src.OpSleep == 1)
					src.CloneIam:PPAtk1Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					var/Sleep = pick(1,2,3)
					if(Sleep == 1)
						src.CloneIam:PPAtk1Used -= 1
						src.OpSleep = 1
						src.OpSleepTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName]! [src.OpName] went to Sleep!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
					else
						src.CloneIam:PPAtk1Used -= 1
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but missed!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(src.CloneIam:Atk1Special == "Atk")
				if(src.OpAtkDwnLvl == 6)
					src.CloneIam:PPAtk1Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk1Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.AtkDwnProc()
					src.CheckOpDeath()
			if(src.CloneIam:Atk1Special == "Def")
				if(src.OpDefDwnLvl == 6)
					src.CloneIam:PPAtk1Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk1Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName]! Wild [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DefDwnProc()
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk1Special == "Spd")
				if(src.OpSpdDwnLvl == 6)
					src.CloneIam:PPAtk1Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk1Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.SpdDwnProc()
					src.CheckOpDeath()
		if(src.Button2 == 1 && src.CloneIam:Atk2hurt == 0)
			src.Button2 = 0
			src.DeleteMsgScreen()
			if(src.CloneIam:Atk2Special == "DefUp")
				if(src.UDefUpLvl == 6)
					src.CloneIam:PPAtk2Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.DefUpProc()
					src.CloneIam:PPAtk2Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2]! Defence Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk2Special == "HpGain")
				src.CloneIam:PPAtk2Used -= 1
				var/Div = pick(5,6,7,8)
				var/Gain = round(src.CloneIam:Hp2 / Div)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2]! Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.UpdateMeeters()
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:OpHp1 = src.PVPOp:OpHp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.CheckOpDeath()
			if(src.CloneIam:Atk2Special == "SpAtkUp")
				if(src.USpAtkUpLvl == 6)
					src.CloneIam:PPAtk2Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.SpAtkUpProc()
					src.CloneIam:PPAtk2Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2]! Special Attack Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk2Special == "Poison")
				if(src.OpPoison == 1)
					src.CloneIam:PPAtk2Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					var/Poison = pick(1,2,3)
					if(Poison == 1)
						src.CloneIam:PPAtk2Used -= 1
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName]! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
					else
						src.CloneIam:PPAtk2Used -= 1
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but missed!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(src.CloneIam:Atk2Special == "Sleep")
				if(src.OpSleep == 1)
					src.CloneIam:PPAtk2Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					var/Sleep = pick(1,2,3)
					if(Sleep == 1)
						src.CloneIam:PPAtk2Used -= 1
						src.OpSleep = 1
						src.OpSleepTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName]! [src.OpName] went to Sleep!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
					else
						src.CloneIam:PPAtk2Used -= 1
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but missed!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(src.CloneIam:Atk2Special == "Atk")
				if(src.OpAtkDwnLvl == 6)
					src.CloneIam:PPAtk2Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk2Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.AtkDwnProc()
					src.CheckOpDeath()
			if(src.CloneIam:Atk2Special == "Def")
				if(src.OpDefDwnLvl == 6)
					src.CloneIam:PPAtk2Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk2Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName]! Wild [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DefDwnProc()
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk2Special == "Spd")
				if(src.OpSpdDwnLvl == 6)
					src.CloneIam:PPAtk2Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk2Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.SpdDwnProc()
					src.CheckOpDeath()
		if(src.Button3 == 1 && src.CloneIam:Atk3hurt == 0)
			src.Button3 = 0
			src.DeleteMsgScreen()
			if(src.CloneIam:Atk3Special == "DefUp")
				if(src.UDefUpLvl == 6)
					src.CloneIam:PPAtk3Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.DefUpProc()
					src.CloneIam:PPAtk3Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3]! Defence Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk3Special == "HpGain")
				src.CloneIam:PPAtk3Used -= 1
				var/Div = pick(5,6,7,8)
				var/Gain = round(src.CloneIam:Hp2 / Div)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3]! Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.UpdateMeeters()
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:OpHp1 = src.PVPOp:OpHp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.CheckOpDeath()
			if(src.CloneIam:Atk3Special == "SpAtkUp")
				if(src.USpAtkUpLvl == 6)
					src.CloneIam:PPAtk3Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.SpAtkUpProc()
					src.CloneIam:PPAtk3Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3]! Special Attack Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk3Special == "Poison")
				if(src.OpPoison == 1)
					src.CloneIam:PPAtk3Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					var/Poison = pick(1,2,3)
					if(Poison == 1)
						src.CloneIam:PPAtk3Used -= 1
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName]! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
					else
						src.CloneIam:PPAtk3Used -= 1
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but missed!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(src.CloneIam:Atk3Special == "Sleep")
				if(src.OpSleep == 1)
					src.CloneIam:PPAtk3Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					var/Sleep = pick(1,2,3)
					if(Sleep == 1)
						src.CloneIam:PPAtk3Used -= 1
						src.OpSleep = 1
						src.OpSleepTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName]! [src.OpName] went to Sleep!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
					else
						src.CloneIam:PPAtk3Used -= 1
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but missed!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(src.CloneIam:Atk3Special == "Atk")
				if(src.OpAtkDwnLvl == 6)
					src.CloneIam:PPAtk3Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk3Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.AtkDwnProc()
					src.CheckOpDeath()
			if(src.CloneIam:Atk3Special == "Def")
				if(src.OpDefDwnLvl == 6)
					src.CloneIam:PPAtk3Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk3Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName]! Wild [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DefDwnProc()
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk3Special == "Spd")
				if(src.OpSpdDwnLvl == 6)
					src.CloneIam:PPAtk3Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk3Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.SpdDwnProc()
					src.CheckOpDeath()
		if(src.Button4 == 1 && src.CloneIam:Atk4hurt == 0)
			src.Button4 = 0
			src.DeleteMsgScreen()
			if(src.CloneIam:Atk4Special == "DefUp")
				if(src.UDefUpLvl == 6)
					src.CloneIam:PPAtk4Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.DefUpProc()
					src.CloneIam:PPAtk4Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4]! Defence Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk4Special == "HpGain")
				src.CloneIam:PPAtk4Used -= 1
				var/Div = pick(5,6,7,8)
				var/Gain = round(src.CloneIam:Hp2 / Div)
				src.CloneIam:Hp1 += Gain
				src.UHp1 += Gain
				if(src.UHp1 >= src.UHp2)
					src.UHp1 = src.UHp2
					src.CloneIam:Hp1 = src.CloneIam:Hp2
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4]! Gained [Gain] Hp Points!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.UpdateMeeters()
				if(src.PVPing == 1)
					src.PVPOp:DeleteMsgScreen()
					src.PVPOp:OpHp1 += Gain
					if(src.PVPOp:OpHp1 >= src.PVPOp:OpHp2)
						src.PVPOp:OpHp1 = src.PVPOp:OpHp2
					src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:UpdateMeeters()
				src.DeleteUHP1()
				src.DisplayUHp(copytext("[src.UHp1]",1),152)
				src.CheckOpDeath()
			if(src.CloneIam:Atk4Special == "SpAtkUp")
				if(src.USpAtkUpLvl == 6)
					src.CloneIam:PPAtk4Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.SpAtkUpProc()
					src.CloneIam:PPAtk4Used -= 1
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4]! Special Attack Increased!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk4Special == "Poison")
				if(src.OpPoison == 1)
					src.CloneIam:PPAtk4Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					var/Poison = pick(1,2,3)
					if(Poison == 1)
						src.CloneIam:PPAtk3Used -= 1
						src.OpPoison = 1
						src.OpPoisonTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName]! [src.OpName] was Poisoned!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
					else
						src.CloneIam:PPAtk4Used -= 1
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but missed!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(src.CloneIam:Atk4Special == "Sleep")
				if(src.OpSleep == 1)
					src.CloneIam:PPAtk4Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					var/Sleep = pick(1,2,3)
					if(Sleep == 1)
						src.CloneIam:PPAtk4Used -= 1
						src.OpSleep = 1
						src.OpSleepTime = pick(1,2,3,4,5)
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName]! [src.OpName] went to Sleep!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
					else
						src.CloneIam:PPAtk4Used -= 1
						if(src.PVPing == 1)
							src.PVPOp:DeleteMsgScreen()
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName], but missed!"
							src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
						if(src.PVPing == 0)
							src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but missed!"
						src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
						src.CheckOpDeath()
			if(src.CloneIam:Atk4Special == "Atk")
				if(src.OpAtkDwnLvl == 6)
					src.CloneIam:PPAtk4Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk4Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.AtkDwnProc()
					src.CheckOpDeath()
			if(src.CloneIam:Atk4Special == "Def")
				if(src.OpDefDwnLvl == 6)
					src.CloneIam:PPAtk4Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk4Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName]! Wild [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DefDwnProc()
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
			if(src.CloneIam:Atk4Special == "Spd")
				if(src.OpSpdDwnLvl == 6)
					src.CloneIam:PPAtk4Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName], but no effect!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath()
				else
					src.CloneIam:PPAtk4Used -= 1
					if(src.PVPing == 1)
						src.PVPOp:DeleteMsgScreen()
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on [src.OpName]! [src.OpName]'s Attack went down!"
						src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
					if(src.PVPing == 0)
						src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.SpdDwnProc()
					src.CheckOpDeath()
