
mob/proc
	DeathSwitch()
		var/SwitchList = list()
		src.CloneIam:WasInBattle = 0
		if(src.QuestBattle == 1)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] Fainted! You Lost the Quest.."
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			sleep(10)
			src.UFaintedQuest = 1
			src.EndDeleteBattleHUD()
			return
		if(src.PVPing == 1)
			src.DataGain()
			var/Gain = round((64 * src.PVPOp:CloneIam:Clonelevel) / 7)
			src.TotalEXPGain += Gain
		if(src.Slot1Use == 1)
			if(src.Slot2 && src.Slot2:Hp1 >= 1)
				SwitchList += src.Slot2
			if(src.Slot3 && src.Slot3:Hp1 >= 1)
				SwitchList += src.Slot3
			if(src.Slot4 && src.Slot4:Hp1 >= 1)
				SwitchList += src.Slot4
			if(src.Slot5 && src.Slot5:Hp1 >= 1)
				SwitchList += src.Slot5
			if(src.Slot6 && src.Slot6:Hp1 >= 1)
				SwitchList += src.Slot6
		if(src.Slot2Use == 1)
			if(src.Slot1 && src.Slot1:Hp1 >= 1)
				SwitchList += src.Slot1
			if(src.Slot3 && src.Slot3:Hp1 >= 1)
				SwitchList += src.Slot3
			if(src.Slot4 && src.Slot4:Hp1 >= 1)
				SwitchList += src.Slot4
			if(src.Slot5 && src.Slot5:Hp1 >= 1)
				SwitchList += src.Slot5
			if(src.Slot6 && src.Slot6:Hp1 >= 1)
				SwitchList += src.Slot6
		if(src.Slot3Use == 1)
			if(src.Slot1 && src.Slot1:Hp1 >= 1)
				SwitchList += src.Slot1
			if(src.Slot2 && src.Slot2:Hp1 >= 1)
				SwitchList += src.Slot2
			if(src.Slot4 && src.Slot4:Hp1 >= 1)
				SwitchList += src.Slot4
			if(src.Slot5 && src.Slot5:Hp1 >= 1)
				SwitchList += src.Slot5
			if(src.Slot6 && src.Slot6:Hp1 >= 1)
				SwitchList += src.Slot6
		if(src.Slot4Use == 1)
			if(src.Slot1 && src.Slot1:Hp1 >= 1)
				SwitchList += src.Slot1
			if(src.Slot2 && src.Slot2:Hp1 >= 1)
				SwitchList += src.Slot2
			if(src.Slot3 && src.Slot3:Hp1 >= 1)
				SwitchList += src.Slot3
			if(src.Slot5 && src.Slot5:Hp1 >= 1)
				SwitchList += src.Slot5
			if(src.Slot6 && src.Slot6:Hp1 >= 1)
				SwitchList += src.Slot6
		if(src.Slot5Use == 1)
			if(src.Slot1 && src.Slot1:Hp1 >= 1)
				SwitchList += src.Slot1
			if(src.Slot2 && src.Slot2:Hp1 >= 1)
				SwitchList += src.Slot2
			if(src.Slot3 && src.Slot3:Hp1 >= 1)
				SwitchList += src.Slot3
			if(src.Slot4 && src.Slot4:Hp1 >= 1)
				SwitchList += src.Slot4
			if(src.Slot6 && src.Slot6:Hp1 >= 1)
				SwitchList += src.Slot6
		if(src.Slot6Use == 1)
			if(src.Slot1 && src.Slot1:Hp1 >= 1)
				SwitchList += src.Slot1
			if(src.Slot2 && src.Slot2:Hp1 >= 1)
				SwitchList += src.Slot2
			if(src.Slot3 && src.Slot3:Hp1 >= 1)
				SwitchList += src.Slot3
			if(src.Slot4 && src.Slot4:Hp1 >= 1)
				SwitchList += src.Slot4
			if(src.Slot5 && src.Slot5:Hp1 >= 1)
				SwitchList += src.Slot5
		if(src.PVPing == 0 && src.TrainerBattle == 0)
			SwitchList += "Run Away!"
		ReSwitch
		var/SwitchTo = input("Witch Pokemon would you like to Switch with?","Switch") in SwitchList
		if(SwitchTo == "Run Away!")
			var/RunAway = pick(1,2,3)
			if(RunAway == 1)
				src.DeleteMsgScreen()
				src.screenmessage = "You Ran Away!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				sleep(10)
				src.EndDeleteBattleHUD()
			else
				src.DeleteMsgScreen()
				src.screenmessage = "You Tried to Run Away and Failed!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				SwitchList -= "Run Away!"
				goto ReSwitch
		if(SwitchTo == src.Slot1)
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot1Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot1Use = 1
			if(src.Slot4Use == 1)
				usr.Slot4Use = 0
				usr.Slot1Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot1Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot1Use = 1
			src.CloneIam = src.Slot1
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
			if(src.PVPing == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s [src.UName] Fainted!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DeleteLastPkm()
				src.PVPOp:DeleteLastPkmTxt()
				src.AssignValues()
			if(src.PVPing == 0)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src] sent out [src.Slot1:PkmIis]!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AssignValues()
		if(SwitchTo == src.Slot2)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot2Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot2Use = 1
			if(src.Slot4Use == 1)
				usr.Slot4Use = 0
				usr.Slot2Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot2Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot2Use = 1
			src.CloneIam = src.Slot2
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
			if(src.PVPing == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s [src.UName] Fainted!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DeleteLastPkm()
				src.AssignValues()
			if(src.PVPing == 0)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src] sent out [src.Slot2:PkmIis]!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AssignValues()
		if(SwitchTo == src.Slot3)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot3Use = 1
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot3Use = 1
			if(src.Slot4Use == 1)
				usr.Slot4Use = 0
				usr.Slot3Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot3Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot3Use = 1
			src.CloneIam = src.Slot3
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
			if(src.PVPing == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s [src.UName] Fainted!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DeleteLastPkm()
				src.AssignValues()
			if(src.PVPing == 0)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src] sent out [src.Slot3:PkmIis]!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AssignValues()
		if(SwitchTo == src.Slot4)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot4Use = 1
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot4Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot4Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot4Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot4Use = 1
			src.CloneIam = src.Slot4
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
			if(src.PVPing == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s [src.UName] Fainted!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DeleteLastPkm()
				src.AssignValues()
			if(src.PVPing == 0)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src] sent out [src.Slot4:PkmIis]!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AssignValues()
		if(SwitchTo == src.Slot5)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot5Use = 1
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot5Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot5Use = 1
			if(src.Slot4Use == 1)
				usr.Slot4Use = 0
				usr.Slot5Use = 1
			if(src.Slot6Use == 1)
				src.Slot6Use = 0
				src.Slot5Use = 1
			src.CloneIam = src.Slot5
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
			if(src.PVPing == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s [src.UName] Fainted!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DeleteLastPkm()
				src.AssignValues()
			if(src.PVPing == 0)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src] sent out [src.Slot5:PkmIis]!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AssignValues()
		if(SwitchTo == src.Slot6)
			if(src.Slot1Use == 1)
				usr.Slot1Use = 0
				usr.Slot6Use = 1
			if(src.Slot2Use == 1)
				usr.Slot2Use = 0
				usr.Slot6Use = 1
			if(src.Slot3Use == 1)
				usr.Slot3Use = 0
				usr.Slot6Use = 1
			if(src.Slot5Use == 1)
				usr.Slot5Use = 0
				usr.Slot6Use = 1
			if(src.Slot4Use == 1)
				src.Slot4Use = 0
				src.Slot6Use = 1
			src.CloneIam = src.Slot6
			if(src.CloneIam:WasInBattle == 0)
				src.CloneIam:WasInBattle = 1
			if(src.PVPing == 1)
				sleep(10)
				src.DeleteMsgScreen()
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src]'s [src.UName] Fainted!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DeleteLastPkm()
				src.AssignValues()
			if(src.PVPing == 0)
				sleep(10)
				src.DeleteMsgScreen()
				src.screenmessage = "[src] sent out [src.Slot6:PkmIis]!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.AssignValues()