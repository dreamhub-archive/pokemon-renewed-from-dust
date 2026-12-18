mob/proc
	PreformDmgAtkUse1()
		src.CheckDmgWeakness()
		var/AtkType
		if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1)
			AtkType = src.USpAtk
		if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1)
			AtkType = src.UAtk
		var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk1Pwr / src.OpDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100)
		sleep(10)
		src.DeleteMsgScreen()
		src.CloneIam:PPAtk1Used -= 1
		if(src.CloneIam:Atk1Special == "Poison")
			if(src.OpPoison == 1)
				src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			else
				var/Poison = pick(1,2,3,4,5)
				if(Poison == 1)
					src.OpPoison = 1
					src.OpPoisonTime = pick(1,2,3,4,5)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!! Wild [src.OpName] was Poisoned!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk1Special == "40SetDmg")
			Dmg = 40
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk1Special == "Wait1")
			src.WaitedAtk = 1
			src.WaitedAtkIs = 1
			src.screenmessage = "[src.UName] is gathering energy!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk1Special == "HpGain")
			var/Gain = round(Dmg / 2)
			src.CloneIam:Hp1 += Gain
			src.UHp1 += Gain
			src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1]! Gained [Gain] Hp Points!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk1Special == "HPloss")
			var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * src.CloneIam:Atk1Pwr / src.UDef) / 50) + 2) * src.DmgWeakness * rand(85,100) / 100) / 5
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Recoil
			src.UHp1 -= Recoil
		if(src.CloneIam:Atk1Special == "")
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		src.OpHp1 -= Dmg
		src.UpdateMeeters()
		src.CheckOpDeath3()
	PreformDmgAtkUse2()
		src.CheckDmgWeakness()
		var/AtkType
		if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1)
			AtkType = src.USpAtk
		if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1)
			AtkType = src.UAtk
		var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk2Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
		sleep(10)
		src.DeleteMsgScreen()
		src.CloneIam:PPAtk2Used -= 1
		if(src.CloneIam:Atk2Special == "Poison")
			if(src.OpPoison == 1)
				src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			else
				var/Poison = pick(1,2,3,4,5)
				if(Poison == 1)
					src.OpPoison = 1
					src.OpPoisonTime = pick(1,2,3,4,5)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!! Wild [src.OpName] was Poisoned!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk2Special == "40SetDmg")
			Dmg = 40
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk2Special == "Wait1")
			src.WaitedAtk = 1
			src.screenmessage = "[src.UName] is gathering energy!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk2Special == "HpGain")
			var/Gain = round(Dmg / 2)
			src.CloneIam:Hp1 += Gain
			src.UHp1 += Gain
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage! [src.UName] Gained [Gain] Hp Points!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk2Special == "HPloss")
			var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * src.CloneIam:Atk2Pwr / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100) / 5
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Recoil
			src.UHp1 -= Recoil
			src.CheckUDeath()
		if(src.CloneIam:Atk2Special == "")
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		src.OpHp1 -= Dmg
		src.UpdateMeeters()
		src.CheckOpDeath3()
	PreformDmgAtkUse3()
		src.CheckDmgWeakness()
		var/AtkType
		if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1)
			AtkType = src.USpAtk
		if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1)
			AtkType = src.UAtk
		var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk3Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
		sleep(10)
		src.DeleteMsgScreen()
		src.CloneIam:PPAtk3Used -= 1
		if(src.CloneIam:Atk3Special == "Poison")
			if(src.OpPoison == 1)
				src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			else
				var/Poison = pick(1,2,3,4,5)
				if(Poison == 1)
					src.OpPoison = 1
					src.OpPoisonTime = pick(1,2,3,4,5)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!! Wild [src.OpName] was Poisoned!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk3Special == "40SetDmg")
			Dmg = 40
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk3Special == "Wait1")
			src.WaitedAtk = 1
			src.screenmessage = "[src.UName] is gathering energy!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk3Special == "HpGain")
			var/Gain = round(Dmg / 2)
			src.CloneIam:Hp1 += Gain
			src.UHp1 += Gain
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage! [src.UName] Gained [Gain] Hp Points!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk3Special == "HPloss")
			var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * src.CloneIam:Atk3Pwr / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100) / 5
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Recoil
			src.UHp1 -= Recoil
			src.CheckUDeath()
		if(src.CloneIam:Atk3Special == "")
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		src.OpHp1 -= Dmg
		src.UpdateMeeters()
		src.CheckOpDeath3()
	PreformDmgAtkUse4()
		src.CheckDmgWeakness()
		var/AtkType
		if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1)
			AtkType = src.USpAtk
		if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1)
			AtkType = src.UAtk
		var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk4Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
		sleep(10)
		src.DeleteMsgScreen()
		src.CloneIam:PPAtk4Used -= 1
		if(src.CloneIam:Atk4Special == "Poison")
			if(src.OpPoison == 1)
				src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			else
				var/Poison = pick(1,2,3,4,5)
				if(Poison == 1)
					src.OpPoison = 1
					src.OpPoisonTime = pick(1,2,3,4,5)
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!! Wild [src.OpName] was Poisoned!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				else
					src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk4Special == "40SetDmg")
			Dmg = 40
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk4Special == "Wait1")
			src.WaitedAtk = 1
			src.screenmessage = "[src.UName] is gathering energy!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk4Special == "HpGain")
			var/Gain = round(Dmg / 2)
			src.CloneIam:Hp1 += Gain
			src.UHp1 += Gain
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage! [src.UName] Gained [Gain] Hp Points!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		if(src.CloneIam:Atk4Special == "HPloss")
			var/Recoil = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * src.UAtk * src.CloneIam:Atk4Pwr / src.UDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100) / 5
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage! [src.UName] took [Recoil] Recoil Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CloneIam:Hp1 -= Recoil
			src.UHp1 -= Recoil
			src.CheckUDeath()
		if(src.CloneIam:Atk4Special == "")
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
		src.OpHp1 -= Dmg
		src.UpdateMeeters()
		src.CheckOpDeath3()