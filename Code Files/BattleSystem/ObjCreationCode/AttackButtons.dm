
obj
	SwitchButton
		icon = 'Buttons.dmi'
		layer = MOB_LAYER+90
		L
			icon_state = "S1"
			New(client/c)
				screen_loc="11,2"
				c.screen+=src
			Click()
				if(usr.CanPreform == 1)
					usr.CanPreform = 0
					usr.SwitchPkm()
				else
					return

		R
			icon_state = "S2"
			New(client/c)
				screen_loc="12,2"
				c.screen+=src
			Click()
				if(usr.CanPreform == 1)
					usr.CanPreform = 0
					usr.SwitchPkm()
				else
					return
	RunButton
		icon = 'Buttons.dmi'
		layer = MOB_LAYER+90
		L
			icon_state = "R1"
			New(client/c)
				screen_loc="11,1"
				c.screen+=src
			Click()
				if(usr.CanPreform == 1)
					usr.CanPreform = 0
					usr.RunAway()
				else
					return
		R
			icon_state = "R2"
			New(client/c)
				screen_loc="12,1"
				c.screen+=src
			Click()
				if(usr.CanPreform == 1)
					usr.CanPreform = 0
					usr.RunAway()
				else
					return
	AttackButtons
		AtkB1
			icon= 'Buttons.dmi'
			layer = MOB_LAYER+90
			L
				icon_state = "1a"
				New(client/c)
					screen_loc="3,3"
					c.screen+=src
				Click()
					if(usr.CanPreform == 1)
						usr.CanPreform = 0
						usr.Button1 = 1
						usr.PreCheckAttack()
					else
						return
			R
				icon_state = "2a"
				New(client/c)
					screen_loc="4,3"
					c.screen+=src
				Click()
					if(usr.CanPreform == 1)
						usr.CanPreform = 0
						usr.Button1 = 1
						usr.PreCheckAttack()
					else
						return
		AtkB2
			icon= 'Buttons.dmi'
			layer = MOB_LAYER+90
			L
				icon_state = "1a"
				New(client/c)
					screen_loc="5,3"
					c.screen+=src
				Click()
					if(usr.CanPreform == 1)
						usr.CanPreform = 0
						usr.Button2 = 1
						usr.PreCheckAttack()
					else
						return
			R
				icon_state = "2a"
				New(client/c)
					screen_loc="6,3"
					c.screen+=src
				Click()
					if(usr.CanPreform == 1)
						usr.CanPreform = 0
						usr.Button2 = 1
						usr.PreCheckAttack()
					else
						return
		AtkB3
			icon= 'Buttons.dmi'
			layer = MOB_LAYER+90
			L
				icon_state = "1a"
				New(client/c)
					screen_loc="7,3"
					c.screen+=src
				Click()
					if(usr.CanPreform == 1)
						usr.CanPreform = 0
						usr.Button3 = 1
						usr.PreCheckAttack()
					else
						return
			R
				icon_state = "2a"
				New(client/c)
					screen_loc="8,3"
					c.screen+=src
				Click()
					if(usr.CanPreform == 1)
						usr.CanPreform = 0
						usr.Button3 = 1
						usr.PreCheckAttack()
					else
						return
		AtkB4
			icon= 'Buttons.dmi'
			layer = MOB_LAYER+90
			L
				icon_state = "1a"
				New(client/c)
					screen_loc="9,3"
					c.screen+=src
				Click()
					if(usr.CanPreform == 1)
						usr.CanPreform = 0
						usr.Button4 = 1
						usr.PreCheckAttack()
					else
						return
			R
				icon_state = "2a"
				New(client/c)
					screen_loc="10,3"
					c.screen+=src
				Click()
					if(usr.CanPreform == 1)
						usr.CanPreform = 0
						usr.Button4 = 1
						usr.PreCheckAttack()
					else
						return
mob/var/TriedRun = 0

mob/proc
	RunAway()
		var/RunAway = pick(1,2,3)
		if(src.PVPing == 1 || src.TrainerBattle == 1)
			alert("Cant Run!")
			src.CanPreform = 1
		if(RunAway == 1 && src.PVPing == 0 && src.TrainerBattle == 0)
			src.DeleteMsgScreen()
			src.screenmessage = "You Ran Away!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			sleep(10)
			src.EndDeleteBattleHUD()
		if(RunAway != 1 && src.PVPing == 0 && src.TrainerBattle == 0)
			src.DeleteMsgScreen()
			src.screenmessage = "You Tried to Run Away and Failed!"
			src.DisplayScreenMessage(copytext(src.screenmessage,1),35)
			src.TriedRun = 1
			src.CheckOpDeath()
