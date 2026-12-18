mob/proc
	PreCheckAttack()
		if(src.Button1 == 1 && src.CloneIam:HasAtk1 == 0)
			src.CanPreform = 1
			src.Button1 = 0
			return
		if(src.Button2 == 1 && src.CloneIam:HasAtk2 == 0)
			src.CanPreform = 1
			src.Button2 = 0
			return
		if(src.Button3 == 1 && src.CloneIam:HasAtk3 == 0)
			src.CanPreform = 1
			src.Button3 = 0
			return
		if(src.Button4 == 1 && src.CloneIam:HasAtk4 == 0)
			src.CanPreform = 1
			src.Button4 = 0
			return
		if(src.Button1 == 1 && src.CloneIam:PPAtk1Used == 0)
			src.CanPreform = 1
			src.Button1 = 0
			alert("No PP left for this move!")
			return
		if(src.Button2 == 1 && src.CloneIam:PPAtk2Used == 0)
			src.CanPreform = 1
			src.Button2 = 0
			alert("No PP left for this move!")
			return
		if(src.Button3 == 1 && src.CloneIam:PPAtk3Used == 0)
			src.CanPreform = 1
			src.Button3 = 0
			alert("No PP left for this move!")
			return
		if(src.Button4 == 1 && src.CloneIam:PPAtk4Used == 0)
			src.CanPreform = 1
			src.Button4 = 0
			alert("No PP left for this move!")
			return
		else
			src.SpeedCheck()
	SpeedCheck()
		if(src.Button1 == 1 && src.USpd <= src.OpSpd && src.PVPing == 0)
			src.AtkUse = 1
			src.Button1 = 0
			src.CheckStatuses()
			return
		if(src.Button1 == 1 && src.USpd == src.OpSpd && src.PVPing == 0)
			src.AtkUse = 1
			src.Button1 = 0
			src.CheckStatuses()
			return
		if(src.Button2 == 1 && src.USpd <= src.OpSpd && src.PVPing == 0)
			src.AtkUse = 2
			src.Button2 = 0
			src.CheckStatuses()
			return
		if(src.Button2 == 1 && src.USpd == src.OpSpd && src.PVPing == 0)
			src.AtkUse = 2
			src.Button2 = 0
			src.CheckStatuses()
			return
		if(src.Button3 == 1 && src.USpd <= src.OpSpd && src.PVPing == 0)
			src.AtkUse = 3
			src.Button3 = 0
			src.CheckStatuses()
			return
		if(src.Button3 == 1 && src.USpd == src.OpSpd && src.PVPing == 0)
			src.AtkUse = 3
			src.Button3 = 0
			src.CheckStatuses()
			return
		if(src.Button4 == 1 && src.USpd <= src.OpSpd && src.PVPing == 0)
			src.AtkUse = 4
			src.Button4 = 0
			src.CheckStatuses()
			return
		if(src.Button4 == 1 && src.USpd == src.OpSpd && src.PVPing == 0)
			src.AtkUse = 4
			src.Button4 = 0
			src.CheckStatuses()
			return
		else
			src.CheckWaited()
	CheckWaited()
		if(src.WaitedAtk == 1 && src.WaitedAtkIs == 1)
			src.WaitedAtk = 0
			src.WaitedAtkIs = 0
			src.Button1 = 0
			src.Button2 = 0
			src.Button3 = 0
			src.Button4 = 0
			var/DmgWeakness
			if(src.CloneIam:Atk1Typ == "Psychc")
				if(src.OType1 == "Psychc" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Fight" || src.OType1 == "Poison")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Flying")
				if(src.OType1 == "Electr" || src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Fight" || src.OType1 == "Bug")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Dark")
				if(src.OType1 == "Fight" || src.OType1 == "Dark" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Psychc" || src.OType1 == "Ghost")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Normal")
				if(src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Fire")
				if(src.OType1 == "Fire" || src.OType1 == "Water" || src.OType1 == "Rock" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Bug" || src.OType1 == "Ice" || src.OType1 == "Steel")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Water")
				if(src.OType1 == "Dragon" || src.OType1 == "Water" || src.OType1 == "Grass")
					DmgWeakness = 0.5
				if(src.OType1 == "Fire" || src.OType1 == "Ground" || src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Electr")
				if(src.OType1 == "Electr" || src.OType1 == "Grass" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Flying")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Grass")
				if(src.OType1 == "Fire" || src.OType1 == "Grass" || src.OType1 == "Poison"|| src.OType1 == "Flying"|| src.OType1 == "Bug"|| src.OType1 == "Dragon"|| src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Ground"|| src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Dragon")
				if(src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Dragon")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			var/AtkType
			if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk1Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			src.DeleteMsgScreen()
			if(src.PVPing == 0)
				src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.OpHp1 -= Dmg
				src.UpdateMeeters()
				src.CheckOpDeath()
			if(src.PVPing == 1)
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.OpHp1 -= Dmg
				src.PVPOp:Hp1 -= Dmg
				src.UpdateMeeters()
				src.PVPOp:UpdateMeeters()
				src.CheckOpDeath()
		if(src.WaitedAtk == 1 && src.WaitedAtkIs == 2)
			src.WaitedAtk = 0
			src.WaitedAtkIs = 0
			src.Button1 = 0
			src.Button2 = 0
			src.Button3 = 0
			src.Button4 = 0
			var/DmgWeakness
			if(src.CloneIam:Atk2Typ == "Psychc")
				if(src.OType1 == "Psychc" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Fight" || src.OType1 == "Poison")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Flying")
				if(src.OType1 == "Electr" || src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Fight" || src.OType1 == "Bug")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Dark")
				if(src.OType1 == "Fight" || src.OType1 == "Dark" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Psychc" || src.OType1 == "Ghost")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Normal")
				if(src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Fire")
				if(src.OType1 == "Fire" || src.OType1 == "Water" || src.OType1 == "Rock" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Bug" || src.OType1 == "Ice" || src.OType1 == "Steel")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Water")
				if(src.OType1 == "Dragon" || src.OType1 == "Water" || src.OType1 == "Grass")
					DmgWeakness = 0.5
				if(src.OType1 == "Fire" || src.OType1 == "Ground" || src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Electr")
				if(src.OType1 == "Electr" || src.OType1 == "Grass" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Flying")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Grass")
				if(src.OType1 == "Fire" || src.OType1 == "Grass" || src.OType1 == "Poison"|| src.OType1 == "Flying"|| src.OType1 == "Bug"|| src.OType1 == "Dragon"|| src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Ground"|| src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Dragon")
				if(src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Dragon")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			var/AtkType
			if(src.CloneIam:Atk2Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk2Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk2Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			src.DeleteMsgScreen()
			if(src.PVPing == 0)
				src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.OpHp1 -= Dmg
				src.UpdateMeeters()
				src.CheckOpDeath()
			if(src.PVPing == 1)
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.OpHp1 -= Dmg
				src.PVPOp:Hp1 -= Dmg
				src.UpdateMeeters()
				src.PVPOp:UpdateMeeters()
				src.CheckOpDeath()
		if(src.WaitedAtk == 1 && src.WaitedAtkIs == 3)
			src.WaitedAtk = 0
			src.WaitedAtkIs = 0
			src.Button1 = 0
			src.Button2 = 0
			src.Button3 = 0
			src.Button4 = 0
			var/DmgWeakness
			if(src.CloneIam:Atk3Typ == "Psychc")
				if(src.OType1 == "Psychc" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Fight" || src.OType1 == "Poison")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Flying")
				if(src.OType1 == "Electr" || src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Fight" || src.OType1 == "Bug")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Dark")
				if(src.OType1 == "Fight" || src.OType1 == "Dark" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Psychc" || src.OType1 == "Ghost")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Normal")
				if(src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Fire")
				if(src.OType1 == "Fire" || src.OType1 == "Water" || src.OType1 == "Rock" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Bug" || src.OType1 == "Ice" || src.OType1 == "Steel")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Water")
				if(src.OType1 == "Dragon" || src.OType1 == "Water" || src.OType1 == "Grass")
					DmgWeakness = 0.5
				if(src.OType1 == "Fire" || src.OType1 == "Ground" || src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Electr")
				if(src.OType1 == "Electr" || src.OType1 == "Grass" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Flying")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Grass")
				if(src.OType1 == "Fire" || src.OType1 == "Grass" || src.OType1 == "Poison"|| src.OType1 == "Flying"|| src.OType1 == "Bug"|| src.OType1 == "Dragon"|| src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Ground"|| src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Dragon")
				if(src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Dragon")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			var/AtkType
			if(src.CloneIam:Atk3Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk3Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk3Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			src.DeleteMsgScreen()
			if(src.PVPing == 0)
				src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.OpHp1 -= Dmg
				src.UpdateMeeters()
				src.CheckOpDeath()
			if(src.PVPing == 1)
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.OpHp1 -= Dmg
				src.PVPOp:Hp1 -= Dmg
				src.UpdateMeeters()
				src.PVPOp:UpdateMeeters()
				src.CheckOpDeath()
		if(src.WaitedAtk == 1 && src.WaitedAtkIs == 4)
			src.WaitedAtk = 0
			src.WaitedAtkIs = 0
			src.Button1 = 0
			src.Button2 = 0
			src.Button3 = 0
			src.Button4 = 0
			var/DmgWeakness
			if(src.CloneIam:Atk4Typ == "Psychc")
				if(src.OType1 == "Psychc" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Fight" || src.OType1 == "Poison")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Flying")
				if(src.OType1 == "Electr" || src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Fight" || src.OType1 == "Bug")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Dark")
				if(src.OType1 == "Fight" || src.OType1 == "Dark" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Psychc" || src.OType1 == "Ghost")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Normal")
				if(src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Fire")
				if(src.OType1 == "Fire" || src.OType1 == "Water" || src.OType1 == "Rock" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Bug" || src.OType1 == "Ice" || src.OType1 == "Steel")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Water")
				if(src.OType1 == "Dragon" || src.OType1 == "Water" || src.OType1 == "Grass")
					DmgWeakness = 0.5
				if(src.OType1 == "Fire" || src.OType1 == "Ground" || src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Electr")
				if(src.OType1 == "Electr" || src.OType1 == "Grass" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Flying")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Grass")
				if(src.OType1 == "Fire" || src.OType1 == "Grass" || src.OType1 == "Poison"|| src.OType1 == "Flying"|| src.OType1 == "Bug"|| src.OType1 == "Dragon"|| src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Ground"|| src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Dragon")
				if(src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Dragon")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			var/AtkType
			if(src.CloneIam:Atk4Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk4Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk4Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			src.DeleteMsgScreen()
			if(src.PVPing == 0)
				src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.OpHp1 -= Dmg
				src.UpdateMeeters()
				src.CheckOpDeath()
			if(src.PVPing == 1)
				src.PVPOp:DeleteMsgScreen()
				src.screenmessage = "[src.UName] Attacked [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
				src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.PVPOp:DisplayScreenMessage(copytext(src.screenmessage,1),35)
				src.OpHp1 -= Dmg
				src.PVPOp:Hp1 -= Dmg
				src.UpdateMeeters()
				src.PVPOp:UpdateMeeters()
				src.CheckOpDeath()
		else
			src.PreformAttack()
	CheckWaited2()
		if(src.WaitedAtk == 1 && src.WaitedAtkIs == 1)
			src.WaitedAtk = 0
			src.WaitedAtkIs = 0
			src.Button1 = 0
			src.Button2 = 0
			src.Button3 = 0
			src.Button4 = 0
			var/DmgWeakness
			if(src.CloneIam:Atk1Typ == "Psychc")
				if(src.OType1 == "Psychc" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Fight" || src.OType1 == "Poison")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Flying")
				if(src.OType1 == "Electr" || src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Fight" || src.OType1 == "Bug")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Dark")
				if(src.OType1 == "Fight" || src.OType1 == "Dark" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Psychc" || src.OType1 == "Ghost")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Normal")
				if(src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Fire")
				if(src.OType1 == "Fire" || src.OType1 == "Water" || src.OType1 == "Rock" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Bug" || src.OType1 == "Ice" || src.OType1 == "Steel")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Water")
				if(src.OType1 == "Dragon" || src.OType1 == "Water" || src.OType1 == "Grass")
					DmgWeakness = 0.5
				if(src.OType1 == "Fire" || src.OType1 == "Ground" || src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Electr")
				if(src.OType1 == "Electr" || src.OType1 == "Grass" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Flying")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Grass")
				if(src.OType1 == "Fire" || src.OType1 == "Grass" || src.OType1 == "Poison"|| src.OType1 == "Flying"|| src.OType1 == "Bug"|| src.OType1 == "Dragon"|| src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Ground"|| src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk1Typ == "Dragon")
				if(src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Dragon")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			var/AtkType
			if(src.CloneIam:Atk1Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk1Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk1Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk1] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			src.CheckOpDeath3()
		if(src.WaitedAtk == 1 && src.WaitedAtkIs == 2)
			src.WaitedAtk = 0
			src.WaitedAtkIs = 0
			src.Button1 = 0
			src.Button2 = 0
			src.Button3 = 0
			src.Button4 = 0
			var/DmgWeakness
			if(src.CloneIam:Atk2Typ == "Psychc")
				if(src.OType1 == "Psychc" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Fight" || src.OType1 == "Poison")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Flying")
				if(src.OType1 == "Electr" || src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Fight" || src.OType1 == "Bug")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Dark")
				if(src.OType1 == "Fight" || src.OType1 == "Dark" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Psychc" || src.OType1 == "Ghost")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Normal")
				if(src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Fire")
				if(src.OType1 == "Fire" || src.OType1 == "Water" || src.OType1 == "Rock" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Bug" || src.OType1 == "Ice" || src.OType1 == "Steel")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Water")
				if(src.OType1 == "Dragon" || src.OType1 == "Water" || src.OType1 == "Grass")
					DmgWeakness = 0.5
				if(src.OType1 == "Fire" || src.OType1 == "Ground" || src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Electr")
				if(src.OType1 == "Electr" || src.OType1 == "Grass" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Flying")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Grass")
				if(src.OType1 == "Fire" || src.OType1 == "Grass" || src.OType1 == "Poison"|| src.OType1 == "Flying"|| src.OType1 == "Bug"|| src.OType1 == "Dragon"|| src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Ground"|| src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk2Typ == "Dragon")
				if(src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Dragon")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			var/AtkType
			if(src.CloneIam:Atk2Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk2Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk2Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk2] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			src.CheckOpDeath3()
		if(src.WaitedAtk == 1 && src.WaitedAtkIs == 3)
			src.WaitedAtk = 0
			src.WaitedAtkIs = 0
			src.Button1 = 0
			src.Button2 = 0
			src.Button3 = 0
			src.Button4 = 0
			var/DmgWeakness
			if(src.CloneIam:Atk3Typ == "Psychc")
				if(src.OType1 == "Psychc" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Fight" || src.OType1 == "Poison")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Flying")
				if(src.OType1 == "Electr" || src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Fight" || src.OType1 == "Bug")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Dark")
				if(src.OType1 == "Fight" || src.OType1 == "Dark" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Psychc" || src.OType1 == "Ghost")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Normal")
				if(src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Fire")
				if(src.OType1 == "Fire" || src.OType1 == "Water" || src.OType1 == "Rock" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Bug" || src.OType1 == "Ice" || src.OType1 == "Steel")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Water")
				if(src.OType1 == "Dragon" || src.OType1 == "Water" || src.OType1 == "Grass")
					DmgWeakness = 0.5
				if(src.OType1 == "Fire" || src.OType1 == "Ground" || src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Electr")
				if(src.OType1 == "Electr" || src.OType1 == "Grass" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Flying")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Grass")
				if(src.OType1 == "Fire" || src.OType1 == "Grass" || src.OType1 == "Poison"|| src.OType1 == "Flying"|| src.OType1 == "Bug"|| src.OType1 == "Dragon"|| src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Ground"|| src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk3Typ == "Dragon")
				if(src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Dragon")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			var/AtkType
			if(src.CloneIam:Atk3Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk3Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk3Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk3] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			src.CheckOpDeath3()
		if(src.WaitedAtk == 1 && src.WaitedAtkIs == 4)
			src.WaitedAtk = 0
			src.WaitedAtkIs = 0
			src.Button1 = 0
			src.Button2 = 0
			src.Button3 = 0
			src.Button4 = 0
			var/DmgWeakness
			if(src.CloneIam:Atk4Typ == "Psychc")
				if(src.OType1 == "Psychc" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Fight" || src.OType1 == "Poison")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Flying")
				if(src.OType1 == "Electr" || src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Fight" || src.OType1 == "Bug")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Dark")
				if(src.OType1 == "Fight" || src.OType1 == "Dark" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Psychc" || src.OType1 == "Ghost")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Normal")
				if(src.OType1 == "Rock" || src.OType1 == "Steel")
					DmgWeakness = 0.5
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Fire")
				if(src.OType1 == "Fire" || src.OType1 == "Water" || src.OType1 == "Rock" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Grass" || src.OType1 == "Bug" || src.OType1 == "Ice" || src.OType1 == "Steel")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Water")
				if(src.OType1 == "Dragon" || src.OType1 == "Water" || src.OType1 == "Grass")
					DmgWeakness = 0.5
				if(src.OType1 == "Fire" || src.OType1 == "Ground" || src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Electr")
				if(src.OType1 == "Electr" || src.OType1 == "Grass" || src.OType1 == "Dragon")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Flying")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Grass")
				if(src.OType1 == "Fire" || src.OType1 == "Grass" || src.OType1 == "Poison"|| src.OType1 == "Flying"|| src.OType1 == "Bug"|| src.OType1 == "Dragon"|| src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Water" || src.OType1 == "Ground"|| src.OType1 == "Rock")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			if(src.CloneIam:Atk4Typ == "Dragon")
				if(src.OType1 == "Steel")
					DmgWeakness = 0.5
				if(src.OType1 == "Dragon")
					DmgWeakness = 2
				else
					DmgWeakness = 1
			var/AtkType
			if(src.CloneIam:Atk4Typ == src.CloneIam:PkmType1)
				AtkType = src.USpAtk
			if(src.CloneIam:Atk4Typ != src.CloneIam:PkmType1)
				AtkType = src.UAtk
			var/Dmg = round(((((2 * src.CloneIam:Clonelevel / 5 + 2) * AtkType * src.CloneIam:Atk4Pwr / src.OpDef) / 50) + 2) * DmgWeakness * rand(85,100) / 100)
			sleep(10)
			src.DeleteMsgScreen()
			src.screenmessage = "[src.UName] Attacked Wild [src.OpName] with [src.CloneIam:HasAtk4] for [Dmg] Damage!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.OpHp1 -= Dmg
			src.UpdateMeeters()
			src.CheckOpDeath3()
		else
			src.PreformAttack2()
