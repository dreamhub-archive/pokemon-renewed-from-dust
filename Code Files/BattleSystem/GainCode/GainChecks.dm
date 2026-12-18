mob/var/GainEach = 0

mob/proc
	GainCheck()
		if(src.TrainerBattle == 1)
			src.TrainerPkmOps -= 1
			if(src.TrainerPkmOps == 0 && src.TrainerBattle == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.OpName] Fainted! [src] defeated [src.TrainerOpName]!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				sleep(5)
				src.MultiGainEnd2()
				return
			if(src.TrainerPkmOps >= 1 && src.TrainerBattle == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.OpName] Fainted!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				sleep(5)
				src.DeleteLastPkm()
				src.DeleteLastPkmTxt()
				src.DeleteMsgScreen()
				sleep(5)
				src.CheckNextPkm()
		if(src.PVPing == 0 && src.TrainerBattle == 0)
			src.screenmessage = "Wild [src.OpName] Fainted!"
			sleep(10)
			src.DeleteMsgScreen()
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.WildBtl = 1
			sleep(5)
			src.MultiGainEnd2()
	MultiGainEnd2()
		if(src.WildBtl == 1)
			var/Gain2 = 0
			Gain2 = round((64 * src.OpLevel) / 7)
			src.TotalEXPGain += Gain2
		if(src.TrainerBattle == 1)
			var/Gain = 0
			Gain = round(((64 * src.OpLevel) / 7) * 1.5)
			src.TotalEXPGain += Gain
		if(src.PkmThatBattled >= 2)
			var/GainEach = 0
			GainEach = round(src.TotalEXPGain / src.PkmThatBattled)
			for(var/mob/Clones/A in src)
				if(A.WasInBattle == 1)
					A.Exp += GainEach
					src.LevelCheck2(A)
					src.EvolveCheck2(A)
					src.Btd["Pkm"] += "[A.PkmIis] "

			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.Btd["Pkm"]] Each Gained [GainEach] EXP!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.MultiGainEnder2()
		if(src.PkmThatBattled == 1)
			for(var/mob/Clones/C in src)
				if(C.WasInBattle == 1)
					C.Exp += src.TotalEXPGain
					src.LevelCheck2(C)
					src.EvolveCheck2(C)
					src.Btd["Pkm"] += "[C.PkmIis] "

			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.Btd["Pkm"]] Gained [src.TotalEXPGain] EXP!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.MultiGainEnder2()
	MultiGainEnder2()
		var/MoneyGain
		if(src.WildBtl == 1)
			MoneyGain = 100
		if(src.TrainerBattle == 1)
			MoneyGain = src.TrainerMoneyGain
		if(src.some1lvd == 1)
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.PkmLvd["PkmLvd"]]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			sleep(10)
			if(src.some1Evolved == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.PkmLvd["Evolve"]]"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.PkmBtldData["Pokemon"]]! Picked up $[MoneyGain]"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.Money += MoneyGain
				sleep(10)
				for(var/mob/Clones/A in src)
					src.CheckNewAttacks2(A)
				src.EndDeleteBattleHUD()
			else
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src.PkmBtldData["Pokemon"]]! Picked up $[MoneyGain]"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.Money += MoneyGain
				sleep(10)
				for(var/mob/Clones/A in src)
					src.CheckNewAttacks2(A)
				src.EndDeleteBattleHUD()
		else
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.PkmBtldData["Pokemon"]]! Picked up $[MoneyGain]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.Money += MoneyGain
			sleep(10)
			for(var/mob/Clones/A in src)
				src.CheckNewAttacks2(A)
			src.EndDeleteBattleHUD()

	MultiGainEnd()
		var/MoneyGain
		if(src.PVPOp:Money <= 299)
			MoneyGain = 1000
		else
			MoneyGain = round(src.PVPOp:Money / 3)
		var/Gain1 = round((64 * src.PVPOp:CloneIam:Clonelevel) / 7)
		src.TotalEXPGain += Gain1
		var/Gain2 = round(src.TotalEXPGain / src.PkmThatBattled)
		for(var/mob/Clones/A in src)
			if(A.WasInBattle == 1 && A != src.PlayerSlot)
				src.Btd["Pkm"] += "[A] "
				A.Exp += Gain2
				src.LevelCheck2(A)
				src.EvolveCheck2(A)
		if(src.PkmThatBattled >= 2)
			sleep(10)
			src.DeleteMsgScreen()
			src.PVPOp:DeleteMsgScreen()
			src.screenmessage = "[src]'s [src.Btd["Pkm"]] Each Gained [Gain2] EXP!"
			src.PVPOp:screenmessage = "[src]'s [src.Btd["Pkm"]] Each Gained [Gain2] EXP!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
		if(src.PkmThatBattled == 1)
			sleep(10)
			src.DeleteMsgScreen()
			src.PVPOp:DeleteMsgScreen()
			src.screenmessage = "[src]'s [src.Btd["Pkm"]] Gained [Gain2] EXP!"
			src.PVPOp:screenmessage = "[src]'s [src.Btd["Pkm"]] Gained [Gain2] EXP!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
		src.Money += MoneyGain
		if(src.PVPOp:Money >= 300)
			src.PVPOp:Money -= MoneyGain
			src.PVP_Handed_Over = 1
		src.c_exp += Gain2
		src.PVP_Money_Gain = MoneyGain
		src.UpdateMeeters()
		src.PVPOp:UpdateMeeters()
		src.MultiGainPVPEnder2()
	MultiGainPVPEnder2()
		if(src.some1lvd == 1)
			sleep(10)
			src.DeleteMsgScreen()
			src.PVPOp:DeleteMsgScreen()
			src.screenmessage = "[src]'s [src.PkmLvd["PkmLvd"]]"
			src.PVPOp:screenmessage = "[src]'s [src.PkmLvd["PkmLvd"]]"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
			sleep(10)
			if(src.some1Evolved == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s [src.PkmLvd["Evolve"]]"
				src.PVPOp:screenmessage = "[src]'s [src.PkmLvd["Evolve"]]"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
				if(src.PVP_Handed_Over == 1)
					sleep(10)
					src.DeleteMsgScreen()
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src.PVPOp] Handed Over $[src.PVP_Money_Gain] to [src]"
					src.PVPOp:screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src.PVPOp] Handed Over $[src.PVP_Money_Gain] to [src]"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
				if(src.PVP_Handed_Over == 0)
					sleep(10)
					src.DeleteMsgScreen()
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src] Picked up $[src.PVP_Money_Gain]"
					src.PVPOp:screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src] Picked up $[src.PVP_Money_Gain]"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
				sleep(10)
				src.PVPOp:EndDeleteBattleHUD()
				for(var/mob/Clones/A in src)
					src.CheckNewAttacks2(A)
				src.EndDeleteBattleHUD()

			else
				if(src.PVP_Handed_Over == 1)
					sleep(10)
					src.DeleteMsgScreen()
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src.PVPOp] Handed Over $[src.PVP_Money_Gain] to [src]"
					src.PVPOp:screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src.PVPOp] Handed Over $[src.PVP_Money_Gain] to [src]"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
				if(src.PVP_Handed_Over == 0)
					sleep(10)
					src.DeleteMsgScreen()
					src.PVPOp:DeleteMsgScreen()
					src.screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src] Picked up $[src.PVP_Money_Gain]"
					src.PVPOp:screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src] Picked up $[src.PVP_Money_Gain]"
					src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
					src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
				sleep(10)
				src.PVPOp:EndDeleteBattleHUD()
				for(var/mob/Clones/A in src)
					src.CheckNewAttacks2(A)
				src.EndDeleteBattleHUD()

		else
			if(src.PVP_Handed_Over == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src.PVPOp] Handed Over $[src.PVP_Money_Gain] to [src]"
				src.PVPOp:screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src.PVPOp] Handed Over $[src.PVP_Money_Gain] to [src]"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
			if(src.PVP_Handed_Over == 0)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src] Picked up $[src.PVP_Money_Gain]"
				src.PVPOp:screenmessage = "[src]'s Data: [src.PkmBtldData["Pokemon"]]! [src] Picked up $[src.PVP_Money_Gain]"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.PVPOp:screenmessage,1),35)
			sleep(10)
			src.PVPOp:EndDeleteBattleHUD()
			for(var/mob/Clones/A in src)
				src.CheckNewAttacks2(A)
			src.EndDeleteBattleHUD()

