mob/proc
	CheckPVPStatuses()
		if(src.PVPOp:OpPoisonTime >= 1)
			src.PVPOp:OpPoisonTime -= 1
			var/PoisonDmg = round((((((2 * src.PVPOp:OpLevel / 5 + 2) * src.PVPOp:OpAtk * 35 / src.PVPOp:UDef) / 50) + 2) * rand(85,100) / 100) / 5)
			sleep(20)
			src.DeleteMsgScreen()
			src.PVPOp:DeleteMsgScreen()
			src.CloneIam:Hp1 -= PoisonDmg
			src.UHp1 -= PoisonDmg
			src.PVPOp:OpHp1 -= PoisonDmg
			src.screenmessage = "[src.UName] is hurt by Poison!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.PVPOp:DisplayScreenMessage(copytext(src.\screenmessage,1),35)
			src.UpdateMeeters()
			src.PVPOp:UpdateMeeters()
			src.CheckPVPDeath()
		if(src.PVPOp:OpPoisonTime <= 1 && src.PVPOp:OpPoison == 1)
			src.PVPOp:OpPoison = 0
			sleep(20)
			src.DeleteMsgScreen()
			src.PVPOp:DeleteMsgScreen()
			src.PVPOp:screenmessage = "[src.OpName] broke free of the Poison!"
			src.screenmessage = "[src.OpName] broke free of the Poison!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
			src.CheckPVPDeath()
		if(src.PVPOp:OpHPloss == 1)
			sleep(20)
			src.DeleteMsgScreen()
			src.PVPOp:DeleteMsgScreen()
			src.screenmessage = "[src.PVPOp:UName] Sapped [src]'s Health!"
			var/HpGain = round(src.OpHp2 / 15)
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.UHp1 -= HpGain
			src.CloneIam:Hp1 -= HpGain
			src.OpHp1 += round(HpGain / 2)
			src.PVPOp:CloneIam:Hp1 += round(HpGain / 2)
			if(src.OpHp1 >= src.OpHp2)
				src.OpHp1 = src.OpHp2
				src.PVPOp:CloneIam:Hp1 = src.PVPOp:CloneIam:Hp2
			src.UpdateMeeters()
			src.PVPOp:UpdateMeeters()
			src.CheckPVPDeath()
		if(src.OpSleepTime >= 1 && src.OpSleep == 1)
			src.OpSleepTime -= 1
			sleep(20)
			src.DeleteMsgScreen()
			src.PVPOp:DeleteMsgScreen()
			src.screenmessage = "[src.OpName] is asleep!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
			src.PVPOp:CanPreform = 0
		if(src.OpSleepTime <= 1 && src.OpSleep == 1)
			src.OpSleep = 0
			sleep(20)
			src.DeleteMsgScreen()
			src.PVPOp:DeleteMsgScreen()
			src.screenmessage = "[src.OpName] Woke up!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 0
			src.PVPOp:CanPreform = 1
		else
			src.CanPreform = 0
			src.PVPOp:CanPreform = 1
			alert(src.PVPOp, "Your Turn")
	CheckStatuses()
		if(src.TrainerBattle == 1 && src.OpSleepTime >= 1 && src.OpSleep == 1)
			src.OpSleepTime -= 1
			src.screenmessage = "[src.OpName] is asleep!"
			sleep(10)
			src.DeleteMsgScreen()
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.OpSleepTime >= 1 && src.OpSleep == 1 && src.TrainerBattle == 0)
			src.OpSleepTime -= 1
			src.screenmessage = "Wild [src.OpName] is asleep!"
			sleep(10)
			src.DeleteMsgScreen()
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.TrainerBattle == 1 && src.OpSleepTime <= 1 && src.OpSleep == 1)
			src.OpSleep = 0
			src.screenmessage = "[src.OpName] Woke up!"
			sleep(10)
			src.DeleteMsgScreen()
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CheckOponentAtk()
		if(src.OpSleepTime <= 1 && src.OpSleep == 1 && src.TrainerBattle == 0)
			src.OpSleep = 0
			src.screenmessage = "Wild [src.OpName] Woke up!"
			sleep(10)
			src.DeleteMsgScreen()
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CheckOponentAtk()
		else
			src.CheckOponentAtk()
	CheckLaterStatuses()
		if(src.OpPoisonTime >= 1 && src.OpPoison == 1)
			src.OpPoisonTime -= 1
			var/PoisonDmg = round((((((2 * src.OpLevel / 5 + 2) * src.OpAtk * 35 / src.UDef) / 50) + 2) * rand(85,100) / 100) / 5)
			src.OpHp1 -= PoisonDmg
			sleep(10)
			src.screenmessage = "Wild [src.OpName] is hurt by Poison!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CheckOpDeath2()
		if(src.OpPoisonTime <= 1 && src.OpPoison == 1)
			src.OpPoison = 0
			sleep(10)
			src.screenmessage = "Wild [src.OpName] broke free of the Poison!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.CanPreform = 1
		if(src.OpHPloss == 1)
			var/HpGain = round(src.OpHp2 / 15)
			sleep(10)
			src.screenmessage = "[src.UName] Sapped Wild [src.OpName] Health!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= HpGain
			src.CloneIam:Hp1 += round(HpGain / 2)
			src.UpdateMeeters()
			src.CheckOpDeath2()
		else
			src.CanPreform = 1