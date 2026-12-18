
mob/proc
	NonDmg1()
		if(src.CloneIam:Atk1Special == "DefUp")
			if(src.UDefUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk1Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.DefUpProc()
				src.CloneIam:PPAtk1Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1]! Defence Increased!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
		if(src.CloneIam:Atk1Special == "HpGain")
			src.CloneIam:PPAtk1Used -= 1
			var/Div = pick(5,6,7,8)
			var/Gain = round(src.CloneIam:Hp2 / Div)
			src.CloneIam:Hp1 += Gain
			src.UHp1 += Gain
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1]! Gained [Gain] Hp Points!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.UpdateMeeters()
			src.CheckOpDeath3()
		if(src.CloneIam:Atk1Special == "SpAtkUp")
			if(src.USpAtkUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk1Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.SpAtkUpProc()
				src.CloneIam:PPAtk1Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1]! Special Attack Increased!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
		if(src.CloneIam:Atk1Special == "Poison")
			if(src.OpPoison == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk1Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				var/Poison = pick(1,2,3)
				if(Poison == 1)
					src.CloneIam:PPAtk1Used -= 1
					src.OpPoison = 1
					src.OpPoisonTime = pick(1,2,3,4,5)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
				else
					src.CloneIam:PPAtk1Used -= 1
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but missed!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
		if(src.CloneIam:Atk1Special == "Sleep")
			if(src.OpSleep == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk1Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				var/Sleep = pick(1,2,3)
				if(Sleep == 1)
					src.CloneIam:PPAtk1Used -= 1
					src.OpSleep = 1
					src.OpSleepTime = pick(1,2,3,4,5)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
				else
					src.CloneIam:PPAtk1Used -= 1
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but missed!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
		if(src.CloneIam:Atk1Special == "Atk")
			if(src.OpAtkDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk1Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk1Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AtkDwnProc()
				src.CheckOpDeath3()
		if(src.CloneIam:Atk1Special == "Def")
			if(src.OpDefDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk1Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk1Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DefDwnProc()
				src.CheckOpDeath3()
		if(src.CloneIam:Atk1Special == "Spd")
			if(src.OpSpdDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk1Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk1Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk1] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.SpdDwnProc()
				src.CheckOpDeath3()
	NonDmg2()
		if(src.CloneIam:Atk2Special == "DefUp")
			if(src.UDefUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk2Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.DefUpProc()
				src.CloneIam:PPAtk2Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2]! Defence Increased!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
		if(src.CloneIam:Atk2Special == "HpGain")
			src.CloneIam:PPAtk2Used -= 1
			var/Div = pick(5,6,7,8)
			var/Gain = round(src.CloneIam:Hp2 / Div)
			src.CloneIam:Hp1 += Gain
			src.UHp1 += Gain
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2]! Gained [Gain] Hp Points!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.UpdateMeeters()
			src.CheckOpDeath3()
		if(src.CloneIam:Atk2Special == "SpAtkUp")
			if(src.USpAtkUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk2Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.SpAtkUpProc()
				src.CloneIam:PPAtk2Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2]! Special Attack Increased!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
		if(src.CloneIam:Atk2Special == "Poison")
			if(src.OpPoison == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk2Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				var/Poison = pick(1,2,3)
				if(Poison == 1)
					src.CloneIam:PPAtk2Used -= 1
					src.OpPoison = 1
					src.OpPoisonTime = pick(1,2,3,4,5)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
				else
					src.CloneIam:PPAtk2Used -= 1
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but missed!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
		if(src.CloneIam:Atk2Special == "Sleep")
			if(src.OpSleep == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk2Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				var/Sleep = pick(1,2,3)
				if(Sleep == 1)
					src.CloneIam:PPAtk2Used -= 1
					src.OpSleep = 1
					src.OpSleepTime = pick(1,2,3,4,5)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
				else
					src.CloneIam:PPAtk2Used -= 1
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but missed!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
		if(src.CloneIam:Atk2Special == "Atk")
			if(src.OpAtkDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk2Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk2Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AtkDwnProc()
				src.CheckOpDeath3()
		if(src.CloneIam:Atk2Special == "Def")
			if(src.OpDefDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk2Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk2Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DefDwnProc()
				src.CheckOpDeath3()
		if(src.CloneIam:Atk2Special == "Spd")
			if(src.OpSpdDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk2Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk2Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk2] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.SpdDwnProc()
				src.CheckOpDeath3()
	NonDmg3()
		if(src.CloneIam:Atk3Special == "DefUp")
			if(src.UDefUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk3Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.DefUpProc()
				src.CloneIam:PPAtk3Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3]! Defence Increased!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
		if(src.CloneIam:Atk3Special == "HpGain")
			src.CloneIam:PPAtk3Used -= 1
			var/Div = pick(5,6,7,8)
			var/Gain = round(src.CloneIam:Hp2 / Div)
			src.CloneIam:Hp1 += Gain
			src.UHp1 += Gain
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3]! Gained [Gain] Hp Points!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.UpdateMeeters()
			src.CheckOpDeath3()
		if(src.CloneIam:Atk3Special == "SpAtkUp")
			if(src.USpAtkUpLvl == 6)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk3Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.SpAtkUpProc()
				src.CloneIam:PPAtk3Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3]! Special Attack Increased!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
		if(src.CloneIam:Atk3Special == "Poison")
			if(src.OpPoison == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk3Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				var/Poison = pick(1,2,3)
				if(Poison == 1)
					src.CloneIam:PPAtk3Used -= 1
					src.OpPoison = 1
					src.OpPoisonTime = pick(1,2,3,4,5)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
				else
					src.CloneIam:PPAtk3Used -= 1
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but missed!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
		if(src.CloneIam:Atk3Special == "Sleep")
			if(src.OpSleep == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk3Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				var/Sleep = pick(1,2,3)
				if(Sleep == 1)
					src.CloneIam:PPAtk3Used -= 1
					src.OpSleep = 1
					src.OpSleepTime = pick(1,2,3,4,5)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
				else
					src.CloneIam:PPAtk3Used -= 1
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but missed!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
		if(src.CloneIam:Atk3Special == "Atk")
			if(src.OpAtkDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk3Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk3Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AtkDwnProc()
				src.CheckOpDeath3()
		if(src.CloneIam:Atk3Special == "Def")
			if(src.OpDefDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk3Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk3Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DefDwnProc()
				src.CheckOpDeath3()
		if(src.CloneIam:Atk3Special == "Spd")
			if(src.OpSpdDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk3Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk3Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk3] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.SpdDwnProc()
				src.CheckOpDeath3()
	NonDmg4()
		if(src.CloneIam:Atk4Special == "DefUp")
			if(src.UDefUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk4Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.DefUpProc()
				src.CloneIam:PPAtk4Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4]! Defence Increased!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
		if(src.CloneIam:Atk4Special == "HpGain")
			src.CloneIam:PPAtk4Used -= 1
			var/Div = pick(5,6,7,8)
			var/Gain = round(src.CloneIam:Hp2 / Div)
			src.CloneIam:Hp1 += Gain
			src.UHp1 += Gain
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4]! Gained [Gain] Hp Points!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.UpdateMeeters()
			src.CheckOpDeath3()
		if(src.CloneIam:Atk4Special == "SpAtkUp")
			if(src.USpAtkUpLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk4Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.SpAtkUpProc()
				src.CloneIam:PPAtk4Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4]! Special Attack Increased!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
		if(src.CloneIam:Atk4Special == "Poison")
			if(src.OpPoison == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk4Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				var/Poison = pick(1,2,3)
				if(Poison == 1)
					src.CloneIam:PPAtk4Used -= 1
					src.OpPoison = 1
					src.OpPoisonTime = pick(1,2,3,4,5)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName] was Poisoned!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
				else
					src.CloneIam:PPAtk4Used -= 1
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but missed!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
		if(src.CloneIam:Atk4Special == "Sleep")
			if(src.OpSleep == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk4Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				var/Sleep = pick(1,2,3)
				if(Sleep == 1)
					src.CloneIam:PPAtk4Used -= 1
					src.OpSleep = 1
					src.OpSleepTime = pick(1,2,3,4,5)
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName] went to Sleep!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
				else
					src.CloneIam:PPAtk4Used -= 1
					sleep(10)
					src.DeleteMsgScreen()
					src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but missed!"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.CheckOpDeath3()
		if(src.CloneIam:Atk4Special == "Atk")
			if(src.OpAtkDwnLvl == 6)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk4Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk4Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AtkDwnProc()
				src.CheckOpDeath3()
		if(src.CloneIam:Atk4Special == "Def")
			if(src.OpDefDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk4Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk4Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DefDwnProc()
				src.CheckOpDeath3()
		if(src.CloneIam:Atk4Special == "Spd")
			if(src.OpSpdDwnLvl == 6)
				sleep(10)
				src.DeleteMsgScreen()
				src.CloneIam:PPAtk4Used -= 1
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName], but no effect!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.CheckOpDeath3()
			else
				src.CloneIam:PPAtk4Used -= 1
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.UName] used [src.CloneIam:HasAtk4] on Wild [src.OpName]! Wild [src.OpName]'s Attack went down!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.SpdDwnProc()
				src.CheckOpDeath3()