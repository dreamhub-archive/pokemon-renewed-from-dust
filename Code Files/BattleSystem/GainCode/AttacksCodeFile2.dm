mob/proc
	AttackGain2(mob/M)
		if(M.PkmIis == "NidoranF")
			if(M.Clonelevel >= 7 && M.HasTailWhip == 0)
				M.HasTailWhip = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Tail Whip. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Tail Whip?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Tail Whip","Attacks")
										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Tail Whip!","Attacks")
								M.HasAtk1 = "Tail Whip"
								M.PPAtk1Used = 30
								M.PPAtk1Const = 30
								M.Atk1Pwr = 0
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 0
								M.Atk1Special = "Def"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Tail Whip!","Attacks")
								M.HasAtk2 = "Tail Whip"
								M.PPAtk2Used = 30
								M.PPAtk2Const = 30
								M.Atk2Pwr = 0
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 0
								M.Atk2Special = "Def"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Tail Whip!","Attacks")
								M.HasAtk3 = "Tail Whip"
								M.PPAtk3Used = 30
								M.PPAtk3Const = 30
								M.Atk3Pwr = 0
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 0
								M.Atk3Special = "Def"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Tail Whip!","Attacks")
								M.HasAtk4 = "Tail Whip"
								M.PPAtk4Used = 30
								M.PPAtk4Const = 30
								M.Atk4Pwr = 0
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 0
								M.Atk4Special = "Def"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Tail Whip!","Attacks")
					M.HasAtk4 = "Tail Whip"
					M.PPAtk4Used = 30
					M.PPAtk4Const = 30
					M.Atk4Pwr = 0
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 0
					M.Atk4Special = "Def"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Tail Whip!","Attacks")
					M.HasAtk3 = "Tail Whip"
					M.PPAtk3Used = 30
					M.PPAtk3Const = 30
					M.Atk3Pwr = 0
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 0
					M.Atk3Special = "Def"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Tail Whip!","Attacks")
					M.HasAtk2 = "Tail Whip"
					M.PPAtk2Used = 30
					M.PPAtk2Const = 30
					M.Atk2Pwr = 0
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 0
					M.Atk2Special = "Def"

					return
			if(M.Clonelevel >= 9 && M.HasDoubleKick == 0)
				M.HasDoubleKick = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Double Kick. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Double Kick?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Double Kick","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Double Kick!","Attacks")
								M.HasAtk1 = "Double Kick"
								M.PPAtk1Used = 30
								M.PPAtk1Const = 30
								M.Atk1Pwr = 60
								M.Atk1Typ = "Fight"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Double Kick!","Attacks")
								M.HasAtk2 = "Double Kick"
								M.PPAtk2Used = 30
								M.PPAtk2Const = 30
								M.Atk2Pwr = 60
								M.Atk2Typ = "Fight"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Double Kick!","Attacks")
								M.HasAtk3 = "Double Kick"
								M.PPAtk3Used = 30
								M.PPAtk3Const = 30
								M.Atk3Pwr = 60
								M.Atk3Typ = "Fight"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Double Kick!","Attacks")
								M.HasAtk4 = "Double Kick"
								M.PPAtk4Used = 30
								M.PPAtk4Const = 30
								M.Atk4Pwr = 60
								M.Atk4Typ = "Fight"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Double Kick!","Attacks")
					M.HasAtk4 = "Double Kick"
					M.PPAtk4Used = 30
					M.PPAtk4Const = 30
					M.Atk4Pwr = 60
					M.Atk4Typ = "Fight"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Double Kick!","Attacks")
					M.HasAtk3 = "Double Kick"
					M.PPAtk3Used = 30
					M.PPAtk3Const = 30
					M.Atk3Pwr = 60
					M.Atk3Typ = "Fight"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Double Kick!","Attacks")
					M.HasAtk2 = "Double Kick"
					M.PPAtk2Used = 30
					M.PPAtk2Const = 30
					M.Atk2Pwr = 60
					M.Atk2Typ = "Fight"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 13 && M.HasPoisonSting == 0)
				M.HasPoisonSting = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Poison Sting. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Poison Sting?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Poison Sting","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Poison Sting!","Attacks")
								M.HasAtk1 = "Poison Sting"
								M.PPAtk1Used = 35
								M.PPAtk1Const = 35
								M.Atk1Pwr = 15
								M.Atk1Typ = "Poison"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Poison Sting!","Attacks")
								M.HasAtk2 = "Poison Sting"
								M.PPAtk2Used = 35
								M.PPAtk2Const = 35
								M.Atk2Pwr = 1
								M.Atk2Typ = "Poison"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Poison Sting!","Attacks")
								M.HasAtk3 = "Poison Sting"
								M.PPAtk3Used = 35
								M.PPAtk3Const = 35
								M.Atk3Pwr = 1
								M.Atk3Typ = "Poison"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Poison Sting!","Attacks")
								M.HasAtk4 = "Poison Sting"
								M.PPAtk4Used = 35
								M.PPAtk4Const = 35
								M.Atk4Pwr = 1
								M.Atk4Typ = "Poison"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Poison Sting!","Attacks")
					M.HasAtk4 = "Poison Sting"
					M.PPAtk4Used = 35
					M.PPAtk4Const = 35
					M.Atk4Pwr = 1
					M.Atk4Typ = "Poison"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Poison Sting!","Attacks")
					M.HasAtk3 = "Poison Sting"
					M.PPAtk3Used = 35
					M.PPAtk3Const = 35
					M.Atk3Pwr = 1
					M.Atk3Typ = "Poison"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Poison Sting!","Attacks")
					M.HasAtk2 = "Poison Sting"
					M.PPAtk2Used = 35
					M.PPAtk2Const = 35
					M.Atk2Pwr = 1
					M.Atk2Typ = "Poison"
					M.Atk2hurt = 1

					return

			else

				return
		if(M.PkmIis == "Nidorina")
			if(M.Clonelevel >= 20 && M.HasFurySwipes == 0)
				M.HasFurySwipes = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Fury Swipes. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Fury Swipes?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Furry Swipes","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Fury Swipes!","Attacks")
								M.HasAtk1 = "Fury Swipes"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 18
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Fury Swipes!","Attacks")
								M.HasAtk2 = "Fury Swipes"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 18
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Fury Swipes!","Attacks")
								M.HasAtk3 = "Furry Swipes"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 18
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Fury Swipes!","Attacks")
								M.HasAtk4 = "Furry Swipes"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 18
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Fury Swipes!","Attacks")
					M.HasAtk4 = "Fury Swipes"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 18
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Fury Swipes!","Attacks")
					M.HasAtk3 = "Fury Swipes"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 18
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Fury Swipes!","Attacks")
					M.HasAtk2 = "Fury Swipes"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 18
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
					return
			if(M.Clonelevel >= 23 && M.HasBite == 0)
				M.HasBite = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Bite. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Bite?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Bite","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Bite!","Attacks")
								M.HasAtk1 = "Bite"
								M.PPAtk1Used = 25
								M.PPAtk1Const = 25
								M.Atk1Pwr = 60
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Bite!","Attacks")
								M.HasAtk2 = "Bite"
								M.PPAtk2Used = 25
								M.PPAtk2Const = 25
								M.Atk2Pwr = 60
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Bite!","Attacks")
								M.HasAtk3 = "Bite"
								M.PPAtk3Used = 25
								M.PPAtk3Const = 25
								M.Atk3Pwr = 60
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Bite!","Attacks")
								M.HasAtk4 = "Bite"
								M.PPAtk4Used = 25
								M.PPAtk4Const = 25
								M.Atk4Pwr = 60
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Bite!","Attacks")
					M.HasAtk4 = "Bite"
					M.PPAtk4Used = 25
					M.PPAtk4Const = 25
					M.Atk4Pwr = 60
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Bite!","Attacks")
					M.HasAtk3 = "Bite"
					M.PPAtk3Used = 25
					M.PPAtk3Const = 25
					M.Atk3Pwr = 60
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Bite!","Attacks")
					M.HasAtk2 = "Bite"
					M.PPAtk2Used = 25
					M.PPAtk2Const = 25
					M.Atk2Pwr = 60
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 43 && M.HasCrunch == 0)
				M.HasCrunch = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Crunch. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Crunch?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Crunch","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Crunch!","Attacks")
								M.HasAtk1 = "Crunch"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 80
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Crunch!","Attacks")
								M.HasAtk2 = "Crunch"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 80
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Crunch!","Attacks")
								M.HasAtk3 = "Crunch"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 80
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Crunch!","Attacks")
								M.HasAtk4 = "Crunch"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 80
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Crunch!","Attacks")
					M.HasAtk4 = "Crunch"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 80
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Crunch!","Attacks")
					M.HasAtk3 = "Crunch"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 80
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Crunch!","Attacks")
					M.HasAtk2 = "Crunch"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 80
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 58 && M.HasPoisonFang == 0)
				M.HasPoisonFang = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Poison Fang. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Poison Fang?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Poison Fang","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Poison Fang!","Attacks")
								M.HasAtk1 = "Poison Fang"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 50
								M.Atk1Typ = "Poison"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Poison Fang!","Attacks")
								M.HasAtk2 = "Poison Fang"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 50
								M.Atk2Typ = "Poison"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Poison Fang!","Attacks")
								M.HasAtk3 = "Poison Fang"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 50
								M.Atk3Typ = "Poison"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Poison Fang!","Attacks")
								M.HasAtk4 = "Poison Fang"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 50
								M.Atk4Typ = "Poison"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Poison Fang!","Attacks")
					M.HasAtk4 = "Poison Fang"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 50
					M.Atk4Typ = "Poison"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Poison Fang!","Attacks")
					M.HasAtk3 = "Poison Fang"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 50
					M.Atk3Typ = "Poison"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Poison Fang!","Attacks")
					M.HasAtk2 = "Poison Fang"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 50
					M.Atk2Typ = "Poison"
					M.Atk2hurt = 1

					return
			else
				return
		if(M.PkmIis == "Nidoqueen")
			if(M.Clonelevel >= 23 && M.HasBodySlam == 0)
				M.HasBodySlam = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Body Slam. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Body Slam?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Body Slam","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Body Slam!","Attacks")
								M.HasAtk1 = "Body Slam"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 85
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Body Slam!","Attacks")
								M.HasAtk2 = "Body Slam"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 85
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Body Slam!","Attacks")
								M.HasAtk3 = "Body Slam"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 85
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Body Slam!","Attacks")
								M.HasAtk4 = "Body Slam"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 85
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Body Slam!","Attacks")
					M.HasAtk4 = "Body Slam"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 85
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Body Slam!","Attacks")
					M.HasAtk3 = "Body Slam"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 85
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Body Slam!","Attacks")
					M.HasAtk2 = "Body Slam"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 85
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
					return
			if(M.Clonelevel >= 43 && M.HasEarthPower == 0)
				M.HasEarthPower = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Earth Power. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Earth Power?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Earth Power","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Earth Power!","Attacks")
								M.HasAtk1 = "Earth Power"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 90
								M.Atk1Typ = "Ground"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Earth Power!","Attacks")
								M.HasAtk2 = "Earth Power"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 90
								M.Atk2Typ = "Ground"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Earth Power!","Attacks")
								M.HasAtk3 = "Earth Power"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 90
								M.Atk3Typ = "Ground"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Earth Power!","Attacks")
								M.HasAtk4 = "Earth Power"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 90
								M.Atk4Typ = "Ground"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Earth Power!","Attacks")
					M.HasAtk4 = "Earth Power"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 90
					M.Atk4Typ = "Ground"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Earth Power!","Attacks")
					M.HasAtk3 = "Earth Power"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 90
					M.Atk3Typ = "Ground"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Earth Power!","Attacks")
					M.HasAtk2 = "Earth Power"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 90
					M.Atk2Typ = "Ground"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 58 && M.HasSuperpower == 0)
				M.HasSuperpower = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Superpower. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Superpower?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Superpower","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Superpower!","Attacks")
								M.HasAtk1 = "Superpower"
								M.PPAtk1Used = 5
								M.PPAtk1Const = 5
								M.Atk1Pwr = 120
								M.Atk1Typ = "Fight"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Superpower!","Attacks")
								M.HasAtk2 = "Superpower"
								M.PPAtk2Used = 5
								M.PPAtk2Const = 5
								M.Atk2Pwr = 120
								M.Atk2Typ = "Fight"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Superpower!","Attacks")
								M.HasAtk3 = "Superpower"
								M.PPAtk3Used = 5
								M.PPAtk3Const = 5
								M.Atk3Pwr = 120
								M.Atk3Typ = "Fight"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Superpower!","Attacks")
								M.HasAtk4 = "Superpower"
								M.PPAtk4Used = 5
								M.PPAtk4Const = 5
								M.Atk4Pwr = 120
								M.Atk4Typ = "Fight"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Superpower!","Attacks")
					M.HasAtk4 = "Superpower"
					M.PPAtk4Used = 5
					M.PPAtk4Const = 5
					M.Atk4Pwr = 120
					M.Atk4Typ = "Fight"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Superpower!","Attacks")
					M.HasAtk3 = "Superpower"
					M.PPAtk3Used = 5
					M.PPAtk3Const = 5
					M.Atk3Pwr = 120
					M.Atk3Typ = "Fight"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Superpower!","Attacks")
					M.HasAtk2 = "Superpower"
					M.PPAtk2Used = 5
					M.PPAtk2Const = 5
					M.Atk2Pwr = 120
					M.Atk2Typ = "Fight"
					M.Atk2hurt = 1

					return
			else
				return

		else
			return