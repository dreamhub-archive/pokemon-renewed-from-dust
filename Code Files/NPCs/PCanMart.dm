#define PC_LAYER 2.2

turf/PC
	icon = 'PC.dmi'
	density = 1
	layer = PC_LAYER
	T
		icon_state = "2"
	B
		icon_state = "1"
		verb/AccessPC()
			set src in oview(1)
			switch(alert("[usr] Logged into the PC. What would you like to do?","Pokecenter PC","Withdraw Pokemon","Deposit Pokemon","Set Main Pokemon","Cancel"))
				if("Cancel")
					alert("[usr] logged off!")
					return
				if("Deposit Pokemon")
					var/Ding = list()
					for(var/mob/Clones/A in usr)
						if(usr.Slot1 == A)
							Ding += A
						if(usr.Slot2 == A)
							Ding += A
						if(usr.Slot3 == A)
							Ding += A
						if(usr.Slot4 == A)
							Ding += A
						if(usr.Slot5 == A)
							Ding += A
						if(usr.Slot6 == A)
							Ding += A
					var/D = input("What Pokemon Would you like to Deposit?","Pokecanter PC") in Ding + list("Cancel")
					if(D == "Cancel")
						alert("[usr] logged off!")
						return
					if(D == usr.Slot1)
						if(usr.Slot2 == 0)
							alert("You cannot deposit your last pokemon!")
							return
						else
							usr.Slot1 = usr.Slot2
							alert("[usr] deposited [D]")
							if(usr.Slot3 == 0)
								usr.Slot2 = 0
								return
							else
								usr.Slot2 = usr.Slot3
								if(usr.Slot4 == 0)
									usr.Slot3 = 0
									return
								else
									usr.Slot3 = usr.Slot4
									if(usr.Slot5 == 0)
										usr.Slot4 = 0
										return
									else
										usr.Slot4 = usr.Slot5
										if(usr.Slot6 == 0)
											usr.Slot5 = 0
											return
										else
											usr.Slot5 = usr.Slot6
											usr.Slot6 = 0
											return
					if(D == usr.Slot2)
						alert("[usr] deposited [D]")
						usr.Slot2 = 0
						if(usr.Slot3 == 0)
							return
						else
							usr.Slot2 = usr.Slot3
							if(usr.Slot4 == 0)
								usr.Slot3 = 0
								return
							else
								usr.Slot3 = usr.Slot4
								if(usr.Slot5 == 0)
									usr.Slot4 = 0
									return
								else
									usr.Slot4 = usr.Slot5
									if(usr.Slot6 == 0)
										usr.Slot5 = 0
										return
									else
										usr.Slot5 = usr.Slot6
										usr.Slot6 = 0
										return
					if(D == usr.Slot3)
						alert("[usr] deposited [D]")
						usr.Slot3 = 0
						if(usr.Slot4 == 0)
							return
						else
							usr.Slot3 = usr.Slot4
							if(usr.Slot5 == 0)
								usr.Slot4 = 0
								return
							else
								usr.Slot4 = usr.Slot5
								if(usr.Slot6 == 0)
									usr.Slot5 = 0
									return
								else
									usr.Slot5 = usr.Slot6
									usr.Slot6 = 0
									return
					if(D == usr.Slot4)
						alert("[usr] deposited [D]")
						usr.Slot4 = 0
						if(usr.Slot5 == 0)
							return
						else
							usr.Slot4 = usr.Slot5
							if(usr.Slot6 == 0)
								usr.Slot5 = 0
								return
							else
								usr.Slot5 = usr.Slot6
								usr.Slot6 = 0
								return
					if(D == usr.Slot5)
						alert("[usr] deposited [D]")
						usr.Slot5 = 0
						if(usr.Slot6 == 0)
							return
						else
							usr.Slot5 = usr.Slot6
							usr.Slot6 = 0
							return
					if(D == usr.Slot5)
						alert("[usr] deposited [D]")
						usr.Slot6 = 0
						return
				if("Withdraw Pokemon")
					var/WithdWho = list()
					for(var/mob/Clones/A in usr)
						if(usr.PlayerSlot != A && usr.Slot1 != A && usr.Slot2 != A && usr.Slot3 != A && usr.Slot4 != A && usr.Slot5 != A && usr.Slot6 != A)
							WithdWho += A
					var/Out = input("What Pokemon Would you like to Withdraw?","Pokecanter PC") in WithdWho + list("Cancel")
					if(Out == "Cancel")
						alert("[usr] logged off!")
						return
					else
						if(usr.Slot2 == 0)
							usr.Slot2 = Out
							alert(usr, "Withdrew [Out]")
							return
						else
							if(usr.Slot3 == 0)
								usr.Slot3 = Out
								alert(usr, "Withdrew [Out]")
								return
							else
								if(usr.Slot4 == 0)
									usr.Slot4 = Out
									alert(usr, "Withdrew [Out]")
									return
								else
									if(usr.Slot5 == 0)
										usr.Slot5 = Out
										alert(usr, "Withdrew [Out]")
										return
									else
										if(usr.Slot6 == 0)
											usr.Slot6 = Out
											alert(usr, "Withdrew [Out]")
											return
										else
											alert(usr, "Please Deposit a Pokemon in order to Withdraw another!","Pokecenter PC")
											return
				if("Set Main Pokemon")
					var/Ding = list()
					for(var/mob/Clones/A in usr)
						if(usr.Slot1 == A)
							Ding += A
						if(usr.Slot2 == A)
							Ding += A
						if(usr.Slot3 == A)
							Ding += A
						if(usr.Slot4 == A)
							Ding += A
						if(usr.Slot5 == A)
							Ding += A
						if(usr.Slot6 == A)
							Ding += A
					var/st = input("What Pokemon Would you like to have in Slot 1?","Pokecanter PC") in Ding + list("Cancel")
					if(st == "Cancel")
						alert("[usr] logged off!")
						return
					if(st == usr.Slot1)
						alert("This pokemon is already first in your party!")
						return
					if(st == usr.Slot2)
						var/TempSlot
						TempSlot = usr.Slot1
						usr.Slot1 = st
						usr.Slot2 = TempSlot
						alert("[st] is now set as first in your party.")
						return
					if(st == usr.Slot3)
						var/TempSlot
						TempSlot = usr.Slot1
						usr.Slot1 = st
						usr.Slot3 = TempSlot
						alert("[st] is now set as first in your party.")
						return
					if(st == usr.Slot4)
						var/TempSlot
						TempSlot = usr.Slot1
						usr.Slot1 = st
						usr.Slot4 = TempSlot
						alert("[st] is now set as first in your party.")
						return
					if(st == usr.Slot5)
						var/TempSlot
						TempSlot = usr.Slot1
						usr.Slot1 = st
						usr.Slot5 = TempSlot
						alert("[st] is now set as first in your party.")
						return
					if(st == usr.Slot6)
						var/TempSlot
						TempSlot = usr.Slot1
						usr.Slot1 = st
						usr.Slot6 = TempSlot
						alert("[st] is now set as first in your party.")
						return

mob/NurseJoy
	icon = 'NPCs.dmi'
	icon_state = "Joy"
	verb/Talk()
		set src in oview(2)
		switch(alert("Welcome! Would you like to be healed?","Pokecenter","Yes","No"))
			if("Yes")
				var/Al
				if(usr.Slot1)
					Al += 1
				if(usr.Slot2)
					Al += 1
				if(usr.Slot3)
					Al += 1
				if(usr.Slot4)
					Al += 1
				if(usr.Slot5)
					Al += 1
				if(usr.Slot6)
					Al += 1
				usr.AlivePkm = Al
				for(var/mob/Clones/A in usr)
					if(A:CloneOwner == usr && usr:Slot1 == A)
						A:Hp1 = A:Hp2
						A:PPAtk1Used = A:PPAtk1Const
						A:PPAtk2Used = A:PPAtk2Const
						A:PPAtk3Used = A:PPAtk3Const
						A:PPAtk4Used = A:PPAtk4Const
					if(A:CloneOwner == usr && usr:Slot2 == A)
						A:Hp1 = A:Hp2
						A:PPAtk1Used = A:PPAtk1Const
						A:PPAtk2Used = A:PPAtk2Const
						A:PPAtk3Used = A:PPAtk3Const
						A:PPAtk4Used = A:PPAtk4Const
					if(A:CloneOwner == usr && usr:Slot3 == A)
						A:Hp1 = A:Hp2
						A:PPAtk1Used = A:PPAtk1Const
						A:PPAtk2Used = A:PPAtk2Const
						A:PPAtk3Used = A:PPAtk3Const
						A:PPAtk4Used = A:PPAtk4Const
					if(A:CloneOwner == usr && usr:Slot4 == A)
						A:Hp1 = A:Hp2
						A:PPAtk1Used = A:PPAtk1Const
						A:PPAtk2Used = A:PPAtk2Const
						A:PPAtk3Used = A:PPAtk3Const
						A:PPAtk4Used = A:PPAtk4Const
					if(A:CloneOwner == usr && usr:Slot5 == A)
						A:Hp1 = A:Hp2
						A:PPAtk1Used = A:PPAtk1Const
						A:PPAtk2Used = A:PPAtk2Const
						A:PPAtk3Used = A:PPAtk3Const
						A:PPAtk4Used = A:PPAtk4Const
					if(A:CloneOwner == usr && usr:Slot6 == A)
						A:Hp1 = A:Hp2
						A:PPAtk1Used = A:PPAtk1Const
						A:PPAtk2Used = A:PPAtk2Const
						A:PPAtk3Used = A:PPAtk3Const
						A:PPAtk4Used = A:PPAtk4Const
				alert("You have been healed, please come agian!")
				return
			if("No")
				alert("Thanks for stopping by, please come again!")
				return

mob/MartMan
	icon = 'NPCs.dmi'
	icon_state = "Mart"
	verb/Talk()
		set src in oview(2)
		switch(alert("Welcome! What would you like to do?","Mart","Buy","Sell","Cancel"))
			if("Buy")
				switch(input("What would you like to buy?") in list("Potion: 100","Cancel"))
					if("Potion: 100")
						if(usr.Money >= 100)
							usr.Money -= 100
							new/obj/Objects/Potion(usr)
							alert("Potion has been added to your inventory")
							return
						else
							alert("Sorry, you dont have enough money to buy this")
							return
					if("Cancel")
						alert("Thanks for stopping by, please come again!")
						return
			if("Sell")
				var/CanSell = list()
				for(var/obj/Objects/O in usr.contents)
					CanSell += O
				var/IsSelling = input("What would you like to Sell?","Sell") in CanSell + list("Cancel")
				if(IsSelling == "Cancel")
					alert("Thanks for stopping by, please come again!")
					return
				else
					switch(alert("Sell [IsSelling] for [IsSelling:SellAmmount]?", "Sell", "Yes","No"))
						if("Yes")
							usr.Money += IsSelling:SellAmmount
							alert("Sold [IsSelling] for [IsSelling:SellAmmount]")
							del IsSelling
							return
						if("No")
							alert("Thanks for stopping by, please come again!")
							return
			if("Cancel")
				alert("Thanks for stopping by, please come again!")
				return