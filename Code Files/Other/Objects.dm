obj/var/SellAmmount = 0


obj/Objects
	TStone
		icon = 'Objects.dmi'
		icon_state = "TStone"
		name = "Thunder Stone"
		SellAmmount = 1000
		density = 0
		verb
			Pickup()
				set src in usr.loc
				view(4) << "<font size=1 color=green>[usr] picked up [src]</font>"
				src.loc = usr
		Click()
			set src in usr
			switch(input("What would you like to do with [src]?","Action") in list("Use","Drop","Throw Away","Cancel"))
				if("Use")
					if(usr.CloneATM == 1 && usr.BtlLogout == 0)
						if(usr.CloneIam:BtlSceneMe == "Pika")
							usr.CloneIam:icon_state = "raichu"
							usr.CloneIam:BtlSceneMe = "Rai"
							usr.CloneIam:PkmIis = "Raichu"
							usr.CloneIam:name = "Raichu ([src.name])"
							//Change current icon state
							usr.icon_state = "raichu"
							//Set correct Base Stats
							usr.CloneIam:HpBase = 60
							usr.CloneIam:AtkBase = 90
							usr.CloneIam:DefBase = 55
							usr.CloneIam:SpAtkBase = 90
							usr.CloneIam:SpDefBase = 80
							usr.CloneIam:SpdBase = 100
							//Proc CalculateIVsStats Sets M's Values
							usr.CalculateIVsStats(usr.CloneIam)

							//Set EP given if Op faints Player
							usr.CloneIam:AtkEP = 0
							usr.CloneIam:DefEP = 0
							usr.CloneIam:SpAtkEP = 0
							usr.CloneIam:SpDefEP = 0
							usr.CloneIam:SpdEP = 3
							usr.CloneIam:HpEP = 0
							del(src)
						else
							alert(usr, "[src] had no effect!")
							return
					if(usr.BtlLogout == 1)
						alert(usr, "[src] cannot be used at this time!")
						return
					if(usr.CloneATM == 0)
						alert("To use this, you must be transformed into a clone!")
						return
			if("Drop")
				switch(alert("Drop [src]?","Drop", "Yes", "No"))
					if("Yes")
						view(4) << "<font size=1 color=green>[usr] dropped [src]</font>"
						src.loc = usr.loc
					if("No")
						return
			if("Throw Away")
				switch(alert("Throw Away [src]?","Throw Away", "Yes", "No"))
					if("Yes")
						alert(usr,"Threw Away [src]","Throw Away")
						del(src)
					if("No")
						return
			if("Cancel")
				return

	Potion
		icon = 'Objects.dmi'
		icon_state = "Potion"
		SellAmmount = 25
		density = 0
		verb
			Pickup()
				set src in usr.loc
				view(4) << "<font size=1 color=green>[usr] picked up [src]</font>"
				src.loc = usr

		Click()
			set src in usr
			switch(input("What would you like to do with [src]?","Action") in list("Use","Drop","Throw Away","Cancel"))
				if("Use")
					if(usr.CloneATM == 1 && usr.BtlLogout == 0)
						switch(alert("Use [src]?","Use", "Yes", "No"))
							if("Yes")
								usr.CloneIam:Hp1 += 20
								if(usr.CloneIam:Hp1 >= usr.CloneIam:Hp2)
									usr.CloneIam:Hp1 = usr.CloneIam:Hp2
									alert("HP fully healed")
									del(src)
								else
									alert("Restored 20 HP")
									del(src)
							if("No")
								return

					if(usr.BtlLogout == 1)
						if(usr.CanPreform == 1)
							usr.CloneIam:Hp1 += 20
							usr.UHp1 += 20
							usr.DeleteMsgScreen()
							if(usr.UHp1 >= usr.UHp2)
								usr.UHp1 = usr.UHp2
								usr.CloneIam:Hp1 = usr.CloneIam:Hp2
								usr.screenmessage = "[usr.UName] Used Potion! [usr.UName] is at full health!"
								usr.DisplayScreenMessage(copytext(usr.screenmessage,1),35)
								usr.UpdateMeeters()
								usr.CheckOpDeath()
								del(src)
							else
								usr.screenmessage = "[usr.UName] Used Potion and recovered 20HP!"
								usr.DisplayScreenMessage(copytext(usr.screenmessage,1),35)
								usr.UpdateMeeters()
								usr.CheckOpDeath()
								del(src)
						else
							return
					if(usr.CloneATM == 0)
						alert("To use this, you must be transformed into a clone!")
						return
			if("Drop")
				switch(alert("Drop [src]?","Drop", "Yes", "No"))
					if("Yes")
						view(4) << "<font size=1 color=green>[usr] dropped [src]</font>"
						src.loc = usr.loc
					if("No")
						return
			if("Throw Away")
				switch(alert("Throw Away [src]?","Throw Away", "Yes", "No"))
					if("Yes")
						alert(usr,"Threw Away [src]","Throw Away")
						del(src)
					if("No")
						return
			if("Cancel")
				return
	TM39
		icon = 'Objects.dmi'
		icon_state = "NormalTM"
		name = "TM39: Swift"
		SellAmmount = 1000
		density = 0
		verb
			Pickup()
				set src in usr.loc
				view(4) << "<font size=1 color=green>[usr] picked up [src]</font>"
				src.loc = usr
		Click()
			set src in usr
			switch(input("What would you like to do with [src]?","Action") in list("Use","Drop","Throw Away","Cancel"))
				if("Use")
					if(usr.CloneATM == 0)
						alert("Please switch into the clone you wish to use this TM on")
						return
					if(usr.BtlLogout == 1)
						alert("You cant use this during a battle!")
						return
					switch(alert("Use TM39: Swift on current clone?","TM", "Yes", "No"))
						if("Yes")
							if(usr.CloneIam:HasAtk1 && usr.CloneIam:HasAtk2 && usr.CloneIam:HasAtk3 && usr.CloneIam:HasAtk4)
								var/Deleting = input("Replace Which Attack?") in list("[usr.CloneIam:HasAtk1]","[usr.CloneIam:HasAtk2]","[usr.CloneIam:HasAtk3]","[usr.CloneIam:HasAtk4]","Cancel")
								if(Deleting == "[usr.CloneIam:HasAtk1]")
									alert("[usr.CloneIam:PkmIis] forgot [usr.CloneIam:HasAtk1] and Learned Swift!")
									usr.CloneIam:HasAtk1 = "Swift"
									usr.CloneIam:PPAtk1Used = 20
									usr.CloneIam:PPAtk1Const = 20
									usr.CloneIam:Atk1Pwr = 60
									usr.CloneIam:Atk1Typ = "Normal"
									usr.CloneIam:Atk1hurt = 1
									del src
									return
								if(Deleting == "[usr.CloneIam:HasAtk2]")
									alert("[usr.CloneIam:PkmIis] forgot [usr.CloneIam:HasAtk2] and Learned Swift!")
									usr.CloneIam:HasAtk2 = "Swift"
									usr.CloneIam:PPAtk2Used = 20
									usr.CloneIam:PPAtk2Const = 20
									usr.CloneIam:Atk2Pwr = 60
									usr.CloneIam:Atk2Typ = "Normal"
									usr.CloneIam:Atk2hurt = 1
									del src
									return
								if(Deleting == "[usr.CloneIam:HasAtk3]")
									alert("[usr.CloneIam:PkmIis] forgot [usr.CloneIam:HasAtk3] and Learned Swift!")
									usr.CloneIam:HasAtk3 = "Swift"
									usr.CloneIam:PPAtk3Used = 20
									usr.CloneIam:PPAtk3Const = 20
									usr.CloneIam:Atk3Pwr = 60
									usr.CloneIam:Atk3Typ = "Normal"
									usr.CloneIam:Atk3hurt = 1
									del src
									return
								if(Deleting == "[usr.CloneIam:HasAtk4]")
									alert("[usr.CloneIam:PkmIis] forgot [usr.CloneIam:HasAtk4] and Learned Swift!")
									usr.CloneIam:HasAtk4 = "Swift"
									usr.CloneIam:PPAtk4Used = 20
									usr.CloneIam:PPAtk4Const = 20
									usr.CloneIam:Atk4Pwr = 60
									usr.CloneIam:Atk4Typ = "Normal"
									usr.CloneIam:Atk4hurt = 1
									del src
									return
								if(Deleting == "Cancel")
									alert("TM Use Canceled!")
									return
							if(usr.CloneIam:HasAtk1 && usr.CloneIam:HasAtk2 && usr.CloneIam:HasAtk3 && usr.CloneIam:HasAtk4 == 0)
								alert("[usr.CloneIam:PkmIis] Learned Swift!")
								usr.CloneIam:HasAtk4 = "Swift"
								usr.CloneIam:PPAtk4Used = 20
								usr.CloneIam:PPAtk4Const = 20
								usr.CloneIam:Atk4Pwr = 60
								usr.CloneIam:Atk4Typ = "Normal"
								usr.CloneIam:Atk4hurt = 1
								del src
								return
							if(usr.CloneIam:HasAtk1 && usr.CloneIam:HasAtk2 && usr.CloneIam:HasAtk3 == 0)
								alert("[usr.CloneIam:PkmIis] Learned Swift!")
								usr.CloneIam:HasAtk3 = "Swift"
								usr.CloneIam:PPAtk3Used = 20
								usr.CloneIam:PPAtk3Const = 20
								usr.CloneIam:Atk3Pwr = 60
								usr.CloneIam:Atk3Typ = "Normal"
								usr.CloneIam:Atk3hurt = 1
								del src
								return
							if(usr.CloneIam:HasAtk1 && usr.CloneIam:HasAtk2 == 0)
								alert("[usr.CloneIam:PkmIis] Learned Swift!")
								usr.CloneIam:HasAtk2 = "Swift"
								usr.CloneIam:PPAtk2Used = 20
								usr.CloneIam:PPAtk2Const = 20
								usr.CloneIam:Atk2Pwr = 60
								usr.CloneIam:Atk2Typ = "Normal"
								usr.CloneIam:Atk2hurt = 1
								del src
								return
						if("No")
							alert("TM use canceled!")
							return
			if("Drop")
				switch(alert("Drop [src]?","Drop", "Yes", "No"))
					if("Yes")
						view(4) << "<font size=1 color=green>[usr] dropped [src]</font>"
						src.loc = usr.loc
					if("No")
						return
			if("Throw Away")
				switch(alert("Throw Away [src]?","Throw Away", "Yes", "No"))
					if("Yes")
						alert(usr,"Threw Away [src]","Throw Away")
						del(src)
					if("No")
						return
			if("Cancel")
				return