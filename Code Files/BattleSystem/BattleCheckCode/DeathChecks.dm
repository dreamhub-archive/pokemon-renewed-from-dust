mob/proc
	CheckPVPDeath()
		if(src.UHp1 <= 0 && src.PVPing == 1)
			src.UHp1 = 0
			src.PkmCanBtlnum -= 1
			if(src.PkmCanBtlnum <= 0)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src] Lost.."
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:MultiGainEnd()
			else
				src.DeathSwitch()
		else
			src.CanPreform = 0
			src.PVPOp:CanPreform = 1
	CheckPVPOpDeath()
		src.DeleteUHP1()
		src.DisplayUHp(copytext("[src.UHp1]",1),152)
		src.PVPOp:DeleteUHP1()
		src.PVPOp:DisplayUHp(copytext("[src.PVPOp:UHp1]",1),152)
		if(src.PVPOp:UHp1 <= 0)
			src.PVPOp:DeleteUHP1()
			src.PVPOp:DisplayUHp(copytext("[src.PVPOp:UHp1]",1),152)
			src.OpHp1 = 0
			src.PVPOp:UHp1 =0
			src.PVPOp:AlivePkm -= 1
			src.PVPOp:PkmCanBtlnum -= 1
			if(src.PVPOp:PkmCanBtlnum <= 0)
				src.DataGain()
				src.PVPOp:UFainted = 1
				src.MultiGainEnd()
				return
			else
				src.PVPOp:DeathSwitch()
				return
		if(src.UHp1 <= 0)
			src.DeleteUHP1()
			src.DisplayUHp(copytext("[src.PVPOp:UHp1]",1),152)
			src.PVPOp:OpHp1 = 0
			src.UHp1 = 0
			src.AlivePkm -= 1
			src.PkmCanBtlnum -= 1
			if(src.PkmCanBtlnum <= 0)
				src.PVPOp:DataGain()
				usr.UFainted = 1
				src.PVPOp:MultiGainEnd()
				return
			else
				src.DeathSwitch()
				return
		else
			src.CheckPVPStatuses()
	CheckOpDeath()
		if(src.OpHp1 <= 0 && src.PVPing == 0)
			src.OpHp1 = 0
			src.DataGain()
			return
		if(src.OpHp1 <= 0 && src.PVPing == 1)
			src.OpHp1 = 0
			src.PVPOp:AlivePkm -= 1
			src.PVPOp:PkmCanBtlnum -= 1
			if(src.PVPOp:PkmCanBtlnum <= 0)
				src.MultiGainEnd()
				return
			else
				src.PVPOp:DeathSwitch()
				return
		else
			if(src.PVPing == 0)
				src.CheckStatuses()
			if(src.PVPing == 1)
				src.CheckPVPStatuses()
	CheckOpDeath2()
		if(src.OpHp1 <= 0)
			src.OpHp1 = 0
			src.DataGain()
			return
		else
			src.CanPreform = 1
	CheckOpDeath3()
		if(src.OpHp1 <= 0)
			src.OpHp1 = 0
			src.DataGain()
			return
		if(src.OpHp1 >= 1)
			src.CheckLaterStatuses()
	CheckUPVPDeath()
		if(src.UHp1 <= 0)
			src.UHp1 = 0
			src.DeathSwitch()
		else
			src.CheckOpDeath()
	CheckUDeath()
		if(src.UHp1 <= 0)
			src.UHp1 = 0
			src.AlivePkm -= 1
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

		if(src.OpHp1 <= 0 && src.PVPing == 0)
			src.OpHp1 = 0
			src.DataGain()
			return
		if(src.OpHp1 <= 0 && src.PVPing == 1)
			src.PVPOp:DeathSwitch()
			return
		else
			src.CheckLaterStatuses()