
mob/proc
	CheckNewAttacks2(mob/M)
		if(M.PkmIis == "Bulbasaur")
			if(M.Clonelevel >= 7 && M.HasLeechSeed == 0)
				M.HasLeechSeed = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("Bulbasaur is trying to learn Leech Seed. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Leech Seed?", "Attacks", "Yes","No"))
									if("Yes")
										alert("Bulbasaur didnt learn Leech Seed","Attacks")
										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("Bulbasaur forgot [M.HasAtk1] and learned Leech Seed!","Attacks")
								M.HasAtk1 = "Leech Seed"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 0
								M.Atk1Typ = "Grass"
								M.Atk1hurt = 0
								M.Atk1Special = "HPGain"

								return
							if(deleting == "[M.HasAtk2]")
								alert("Bulbasaur forgot [M.HasAtk2] and learned Leech Seed!","Attacks")
								M.HasAtk2 = "Leech Seed"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 0
								M.Atk2Typ = "Grass"
								M.Atk2hurt = 0
								M.Atk2Special = "HPGain"

								return
							if(deleting == "[M.HasAtk3]")
								alert("Bulbasaur forgot [M.HasAtk3] and learned Leech Seed!","Attacks")
								M.HasAtk3 = "Leech Seed"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 0
								M.Atk3Typ = "Grass"
								M.Atk3hurt = 0
								M.Atk3Special = "HPGain"

								return
							if(deleting == "[M.HasAtk4]")
								alert("Bulbasaur forgot [M.HasAtk4] and learned Leech Seed!","Attacks")
								M.HasAtk4 = "Leech Seed"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 0
								M.Atk4Typ = "Grass"
								M.Atk4hurt = 0
								M.Atk4Special = "HPGain"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("Bulbasaur learned Leech Seed!","Attacks")
					M.HasAtk4 = "Leech Seed"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 0
					M.Atk4Typ = "Grass"
					M.Atk4hurt = 0
					M.Atk4Special = "HPGain"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("Bulbasaur learned Leech Seed!","Attacks")
					M.HasAtk3 = "Leech Seed"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 0
					M.Atk3Typ = "Grass"
					M.Atk3hurt = 0
					M.Atk3Special = "HPGain"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("Bulbasaur learned Leech Seed!","Attacks")
					M.HasAtk2 = "Leech Seed"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 0
					M.Atk2Typ = "Grass"
					M.Atk2hurt = 0
					M.Atk2Special = "HPGain"

					return
			if(M.Clonelevel >= 9 && M.HasVineWhip == 0)
				M.HasVineWhip = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("Bulbasaur is trying to learn Vine Whip. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Vine Whip?", "Attacks", "Yes","No"))
									if("Yes")
										alert("Bulbasaur didnt learn Vine Whip","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("Bulbasaur forgot [M.HasAtk1] and learned Vine Whip!","Attacks")
								M.HasAtk1 = "Vine Whip"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 35
								M.Atk1Typ = "Grass"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("Bulbasaur forgot [M.HasAtk2] and learned Vine Whip!","Attacks")
								M.HasAtk2 = "Vine Whip"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 35
								M.Atk2Typ = "Grass"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("Bulbasaur forgot [M.HasAtk3] and learned Vine Whip!","Attacks")
								M.HasAtk3 = "Vine Whip"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 35
								M.Atk3Typ = "Grass"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("Bulbasaur forgot [M.HasAtk4] and learned Vine Whip!","Attacks")
								M.HasAtk4 = "Leech Seed"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 35
								M.Atk4Typ = "Grass"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("Bulbasaur learned Vine Whip!","Attacks")
					M.HasAtk4 = "VIne Whip"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 35
					M.Atk4Typ = "Grass"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("Bulbasaur learned Vine Whip!","Attacks")
					M.HasAtk3 = "Vine Whip"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 35
					M.Atk3Typ = "Grass"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("Bulbasaur learned Vine Whip!","Attacks")
					M.HasAtk2 = "Vine Whip"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 35
					M.Atk2Typ = "Grass"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 13 && M.HasPoisonpowder == 0)
				M.HasPoisonpowder = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("Bulbasaur is trying to learn Poisonpowder. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Poisonpowder?", "Attacks", "Yes","No"))
									if("Yes")
										alert("Bulbasaur didnt learn Poisonpowder","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("Bulbasaur forgot [M.HasAtk1] and learned Poisonpowder!","Attacks")
								M.HasAtk1 = "Poisonpowder"
								M.PPAtk1Used = 35
								M.PPAtk1Const = 35
								M.Atk1Pwr = 0
								M.Atk1Typ = "Poison"
								M.Atk1hurt = 0
								M.Atk1Special = "Poison"

								return
							if(deleting == "[M.HasAtk2]")
								alert("Bulbasaur forgot [M.HasAtk2] and learned Poisonpowder!","Attacks")
								M.HasAtk2 = "Poisonpowder"
								M.PPAtk2Used = 35
								M.PPAtk2Const = 35
								M.Atk2Pwr = 0
								M.Atk2Typ = "Poison"
								M.Atk2hurt = 0
								M.Atk2Special = "Poison"

								return
							if(deleting == "[M.HasAtk3]")
								alert("Bulbasaur forgot [M.HasAtk3] and learned Poisonpowder!","Attacks")
								M.HasAtk3 = "Poisonpowder"
								M.PPAtk3Used = 35
								M.PPAtk3Const = 35
								M.Atk3Pwr = 0
								M.Atk3Typ = "Poison"
								M.Atk3hurt = 0
								M.Atk3Special = "Poison"

								return
							if(deleting == "[M.HasAtk4]")
								alert("Bulbasaur forgot [M.HasAtk4] and learned Poisonpowder!","Attacks")
								M.HasAtk4 = "Poisonpowder"
								M.PPAtk4Used = 35
								M.PPAtk4Const = 35
								M.Atk4Pwr = 0
								M.Atk4Typ = "Poison"
								M.Atk4hurt = 0
								M.Atk4Special = "Poison"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("Bulbasaur learned Poisonpowder!","Attacks")
					M.HasAtk4 = "Poisonpowder"
					M.PPAtk4Used = 35
					M.PPAtk4Const = 35
					M.Atk4Pwr = 0
					M.Atk4Typ = "Poison"
					M.Atk4hurt = 0
					M.Atk4Special = "Poison"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("Bulbasaur learned Poisonpowder!","Attacks")
					M.HasAtk3 = "Poisonpowder"
					M.PPAtk3Used = 35
					M.PPAtk3Const = 35
					M.Atk3Pwr = 0
					M.Atk3Typ = "Poison"
					M.Atk3hurt = 0
					M.Atk3Special = "Poison"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("Bulbasaur learned Poisonpowder!","Attacks")
					M.HasAtk2 = "Poisonpowder"
					M.PPAtk2Used = 35
					M.PPAtk2Const = 35
					M.Atk2Pwr = 0
					M.Atk2Typ = "Poison"
					M.Atk2hurt = 0
					M.Atk2Special = "Poison"

					return
			if(M.Clonelevel >= 14 && M.HasSleepPowder == 0)
				M.HasSleepPowder = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("Bulbasaur is trying to learn Sleep Powder. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Sleep Powder?", "Attacks", "Yes","No"))
									if("Yes")
										alert("Bulbasaur didnt learn Sleep Powder","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("Bulbasaur forgot [M.HasAtk1] and learned Sleep Powder!","Attacks")
								M.HasAtk1 = "Sleep Powder"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 0
								M.Atk1Typ = "Grass"
								M.Atk1hurt = 0
								M.Atk1Special = "Sleep"

								return
							if(deleting == "[M.HasAtk2]")
								alert("Bulbasaur forgot [M.HasAtk2] and learned Sleep Powder!","Attacks")
								M.HasAtk2 = "Sleep Powder"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 0
								M.Atk2Typ = "Grass"
								M.Atk2hurt = 0
								M.Atk2Special = "Sleep"

								return
							if(deleting == "[M.HasAtk3]")
								alert("Bulbasaur forgot [M.HasAtk3] and learned Sleep Powder!","Attacks")
								M.HasAtk3 = "Sleep Powder"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 0
								M.Atk3Typ = "Grass"
								M.Atk3hurt = 0
								M.Atk3Special = "Sleep"

								return
							if(deleting == "[M.HasAtk4]")
								alert("Bulbasaur forgot [M.HasAtk4] and learned Sleep Powder!","Attacks")
								M.HasAtk4 = "Sleep Powder"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 0
								M.Atk4Typ = "Grass"
								M.Atk4hurt = 0
								M.Atk4Special = "Sleep"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("Bulbasaur learned Sleep Powder!","Attacks")
					M.HasAtk4 = "Sleep Powder"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 0
					M.Atk4Typ = "Grass"
					M.Atk4hurt = 0
					M.Atk4Special = "Sleep"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("Bulbasaur learned Sleep Powder!","Attacks")
					M.HasAtk3 = "Sleep Powder"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 0
					M.Atk3Typ = "Grass"
					M.Atk3hurt = 0
					M.Atk3Special = "Sleep"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("Bulbasaur learned Sleep Powder!","Attacks")
					M.HasAtk2 = "Sleep Powder"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 0
					M.Atk2Typ = "Grass"
					M.Atk2hurt = 0
					M.Atk2Special = "Sleep"

					return
			if(M.Clonelevel >= 15 && M.HasTakeDown == 0)
				M.HasTakeDown = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("Bulbasaur is trying to learn Take Down. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gvie up learning Take Down?", "Attacks", "Yes","No"))
									if("Yes")
										alert("Bulbasaur didnt learn Take Down","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("Bulbasaur forgot [M.HasAtk1] and learned Take Down!","Attacks")
								M.HasAtk1 = "Take Down"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 90
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1
								M.Atk1Special = "HPloss"

								return
							if(deleting == "[M.HasAtk2]")
								alert("Bulbasaur forgot [M.HasAtk2] and learned Take Down!","Attacks")
								M.HasAtk2 = "Take Down"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 90
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1
								M.Atk2Special = "HPloss"

								return
							if(deleting == "[M.HasAtk3]")
								alert("Bulbasaur forgot [M.HasAtk3] and learned Take Down!","Attacks")
								M.HasAtk3 = "Take Down"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 90
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1
								M.Atk3Special = "HPloss"

								return
							if(deleting == "[M.HasAtk4]")
								alert("Bulbasaur forgot [M.HasAtk4] and learned Take Down!","Attacks")
								M.HasAtk4 = "Take Down"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 90
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								M.Atk4Special = "HPloss"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("Bulbasaur learned Take Down!","Attacks")
					M.HasAtk4 = "Take Down"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 90
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1
					M.Atk4Special = "HPloss"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("Bulbasaur learned Take Down!","Attacks")
					M.HasAtk3 = "Take Down"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 90
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1
					M.Atk3Special = "HPloss"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("Bulbasaur learned Take Down!","Attacks")
					M.HasAtk2 = "Take Down"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 90
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
					M.Atk2Special = "HPloss"

					return
			else

				return
		if(M.PkmIis == "Ivysaur")
			if(M.Clonelevel >= 20 && M.HasRazorLeaf == 0)
				M.HasRazorLeaf = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Razor Leaf. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Razor Leaf?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Razor Leaf","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Razor Leaf!","Attacks")
								M.HasAtk1 = "Razor Leaf"
								M.PPAtk1Used = 25
								M.PPAtk1Const = 25
								M.Atk1Pwr = 55
								M.Atk1Typ = "Grass"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Razor Leaf!","Attacks")
								M.HasAtk2 = "Razor Leaf"
								M.PPAtk2Used = 25
								M.PPAtk2Const = 25
								M.Atk2Pwr = 55
								M.Atk2Typ = "Grass"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Razor Leaf!","Attacks")
								M.HasAtk3 = "Razor Leaf"
								M.PPAtk3Used = 25
								M.PPAtk3Const = 25
								M.Atk3Pwr = 55
								M.Atk3Typ = "Grass"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Razor Leaf!","Attacks")
								M.HasAtk4 = "Razor Leaf"
								M.PPAtk4Used = 25
								M.PPAtk4Const = 25
								M.Atk4Pwr = 55
								M.Atk4Typ = "Grass"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Razor Leaf!","Attacks")
					M.HasAtk4 = "Razor Leaf"
					M.PPAtk4Used = 25
					M.PPAtk4Const = 25
					M.Atk4Pwr = 55
					M.Atk4Typ = "Grass"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Razor Leaf!","Attacks")
					M.HasAtk3 = "Razor Leaf"
					M.PPAtk3Used = 25
					M.PPAtk3Const = 25
					M.Atk3Pwr = 55
					M.Atk3Typ = "Grass"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Razor Leaf!","Attacks")
					M.HasAtk2 = "Razor Leaf"
					M.PPAtk2Used = 25
					M.PPAtk2Const = 25
					M.Atk2Pwr = 55
					M.Atk2Typ = "Grass"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 28 && M.HasGrowth == 0)
				M.HasGrowth = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Growth. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Growth?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Growth","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Growth!","Attacks")
								M.HasAtk1 = "Growth"
								M.PPAtk1Used = 40
								M.PPAtk1Const = 40
								M.Atk1Pwr = 0
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 0
								M.Atk1Special = "SpAtkUp"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Growth!","Attacks")
								M.HasAtk2 = "Growth"
								M.PPAtk2Used = 40
								M.PPAtk2Const = 40
								M.Atk2Pwr = 0
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 0
								M.Atk2Special = "SpAtkUp"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Growth!","Attacks")
								M.HasAtk3 = "Growth"
								M.PPAtk3Used = 40
								M.PPAtk3Const = 40
								M.Atk3Pwr = 0
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 0
								M.Atk3Special = "SpAtkUp"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Growth!","Attacks")
								M.HasAtk4 = "Growth"
								M.PPAtk4Used = 40
								M.PPAtk4Const = 40
								M.Atk4Pwr = 0
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 0
								M.Atk4Special = "SpAtkUp"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Growth!","Attacks")
					M.HasAtk4 = "Growth"
					M.PPAtk4Used = 40
					M.PPAtk4Const = 40
					M.Atk4Pwr = 0
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 0
					M.Atk4Special = "SpAtkUp"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Growth!","Attacks")
					M.HasAtk3 = "Growth"
					M.PPAtk3Used = 40
					M.PPAtk3Const = 40
					M.Atk3Pwr = 0
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 0
					M.Atk3Special = "SpAtkUp"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Growth!","Attacks")
					M.HasAtk2 = "Growth"
					M.PPAtk2Used = 40
					M.PPAtk2Const = 40
					M.Atk2Pwr = 0
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 0
					M.Atk2Special = "SpAtkUp"

					return
			if(M.Clonelevel >= 31 && M.HasDoubleEdge == 0)
				M.HasDoubleEdge = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Double-edge. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Double-edge?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Double-edge","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Double-edge","Attacks")
								M.HasAtk1 = "Double-edge"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 120
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1
								M.Atk1Special = "HPloss"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Double-edge!","Attacks")
								M.HasAtk2 = "Double-edge"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 120
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1
								M.Atk2Special = "HPloss"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Double-edge!","Attacks")
								M.HasAtk3 = "Double-edge"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 120
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1
								M.Atk3Special = "HPloss"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Double-edge!","Attacks")
								M.HasAtk4 = "Double-edge"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 120
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								M.Atk4Special = "HPloss"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Double-edge!","Attacks")
					M.HasAtk4 = "Double-edge"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 120
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1
					M.Atk4Special = "HPloss"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Double-edge!","Attacks")
					M.HasAtk3 = "Double-edge"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 120
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1
					M.Atk3Special = "HPloss"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Double-edge!","Attacks")
					M.HasAtk2 = "Double-edge"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 120
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
					M.Atk2Special = "HPloss"

					return
			else

				return
		if(M.PkmIis == "Venusaur")
			if(M.Clonelevel >= 32 && M.HasPetalDance == 0)
				M.HasPetalDance = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Petal Dance. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Petal Dance?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Petal Dance","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Petal Dance!","Attacks")
								M.HasAtk1 = "Petal Dance"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 90
								M.Atk1Typ = "Grass"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.HasAtk1] forgot [M.HasAtk2] and learned Petal Dance!","Attacks")
								M.HasAtk2 = "Petal Dance"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 90
								M.Atk2Typ = "Grass"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Petal Dance!","Attacks")
								M.HasAtk3 = "Petal Dance"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 90
								M.Atk3Typ = "Grass"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Petal Dance!","Attacks")
								M.HasAtk4 = "Petal Dance"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 90
								M.Atk4Typ = "Grass"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Petal Dance!","Attacks")
					M.HasAtk4 = "Petal Dance"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 90
					M.Atk4Typ = "Grass"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Petal Dance!","Attacks")
					M.HasAtk3 = "Petal Dance"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 90
					M.Atk3Typ = "Grass"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Petal Dance!","Attacks")
					M.HasAtk2 = "Petal Dance"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 90
					M.Atk2Typ = "Grass"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 45 && M.HasSynthesis == 0)
				M.HasSynthesis = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Synthesis. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Synthesis?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Synthesis","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Synthesis!","Attacks")
								M.HasAtk1 = "Synthesis"
								M.PPAtk1Used = 5
								M.PPAtk1Const = 5
								M.Atk1Pwr = 0
								M.Atk1Typ = "Grass"
								M.Atk1hurt = 0
								M.Atk1Special = "HPGain"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.HasAtk1] forgot [M.HasAtk2] and learned Synthesis!","Attacks")
								M.HasAtk2 = "Synthesis"
								M.PPAtk2Used = 5
								M.PPAtk2Const = 5
								M.Atk2Pwr = 0
								M.Atk2Typ = "Grass"
								M.Atk2hurt = 0
								M.Atk2Special = "HPGain"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Synthesis!","Attacks")
								M.HasAtk3 = "Synthesis"
								M.PPAtk3Used = 5
								M.PPAtk3Const = 5
								M.Atk3Pwr = 0
								M.Atk3Typ = "Grass"
								M.Atk3hurt = 0
								M.Atk3Special = "HPGain"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Synthesis!","Attacks")
								M.HasAtk4 = "Synthesis"
								M.PPAtk4Used = 5
								M.PPAtk4Const = 5
								M.Atk4Pwr = 0
								M.Atk4Typ = "Grass"
								M.Atk4hurt = 0
								M.Atk4Special = "HPGain"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Synthesis!","Attacks")
					M.HasAtk4 = "Synthesis"
					M.PPAtk4Used = 5
					M.PPAtk4Const = 5
					M.Atk4Pwr = 0
					M.Atk4Typ = "Grass"
					M.Atk4hurt = 0
					M.Atk4Special = "HPGain"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Synthesis!","Attacks")
					M.HasAtk3 = "Synthesis"
					M.PPAtk3Used = 5
					M.PPAtk3Const = 5
					M.Atk3Pwr = 0
					M.Atk3Typ = "Grass"
					M.Atk3hurt = 0
					M.Atk3Special = "HPGain"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Synthesis!","Attacks")
					M.HasAtk2 = "PSythesis"
					M.PPAtk2Used = 5
					M.PPAtk2Const = 5
					M.Atk2Pwr = 0
					M.Atk2Typ = "Grass"
					M.Atk2hurt = 0
					M.Atk2Special = "HPGain"

					return
			if(M.Clonelevel >= 53 && M.HasSolarBeam == 0)
				M.HasSolarBeam = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Solar Beam. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Solar Beam?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Solar Beam","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Solar Beam!","Attacks")
								M.HasAtk1 = "Solar Beam"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 120
								M.Atk1Typ = "Grass"
								M.Atk1hurt = 1
								M.Atk1Special = "Wait1"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.HasAtk1] forgot [M.HasAtk2] and learned Solar Beam!","Attacks")
								M.HasAtk2 = "Solar Beam"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 120
								M.Atk2Typ = "Grass"
								M.Atk2hurt = 1
								M.Atk2Special = "Wait1"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Solar Beam!","Attacks")
								M.HasAtk3 = "Solar Beam"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 120
								M.Atk3Typ = "Grass"
								M.Atk3hurt = 1
								M.Atk3Special = "Wait1"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Solar Beam!","Attacks")
								M.HasAtk4 = "Solar Beam"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 120
								M.Atk4Typ = "Grass"
								M.Atk4hurt = 1
								M.Atk4Special = "Wait1"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Solar Beam!","Attacks")
					M.HasAtk4 = "Solar Beam"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 120
					M.Atk4Typ = "Grass"
					M.Atk4hurt = 1
					M.Atk4Special = "Wait1"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Solar Beam!","Attacks")
					M.HasAtk3 = "Solar Beam"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 120
					M.Atk3Typ = "Grass"
					M.Atk3hurt = 1
					M.Atk3Special = "Wait1"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Solar Beam!","Attacks")
					M.HasAtk2 = "Solar Beam"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 120
					M.Atk2Typ = "Grass"
					M.Atk2hurt = 1
					M.Atk2Special = "Wait1"

					return
			else

				return
		if(M.PkmIis == "Charmander")
			if(M.Clonelevel >= 7 && M.HasEmber == 0)
				M.HasEmber = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Ember. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Ember?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Ember","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Ember!","Attacks")
								M.HasAtk1 = "Ember"
								M.PPAtk1Used = 25
								M.PPAtk1Const = 25
								M.Atk1Pwr = 40
								M.Atk1Typ = "Fire"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Ember!","Attacks")
								M.HasAtk2 = "Ember"
								M.PPAtk2Used = 25
								M.PPAtk2Const = 25
								M.Atk2Pwr = 40
								M.Atk2Typ = "Fire"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Ember!","Attacks")
								M.HasAtk3 = "Ember"
								M.PPAtk3Used = 25
								M.PPAtk3Const = 25
								M.Atk3Pwr = 40
								M.Atk3Typ = "Fire"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Ember!","Attacks")
								M.HasAtk4 = "Ember"
								M.PPAtk4Used = 25
								M.PPAtk4Const = 25
								M.Atk4Pwr = 40
								M.Atk4Typ = "Fire"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Ember!","Attacks")
					M.HasAtk4 = "Ember"
					M.PPAtk4Used = 25
					M.PPAtk4Const = 25
					M.Atk4Pwr = 40
					M.Atk4Typ = "Fire"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Ember!","Attacks")
					M.HasAtk3 = "Ember"
					M.PPAtk3Used = 25
					M.PPAtk3Const = 25
					M.Atk3Pwr = 40
					M.Atk3Typ = "Fire"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Ember!","Attacks")
					M.HasAtk2 = "Ember"
					M.PPAtk2Used = 25
					M.PPAtk2Const = 25
					M.Atk2Pwr = 40
					M.Atk2Typ = "Fire"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 15 && M.HasDragonRage == 0)
				M.HasDragonRage = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Dragon Rage. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Dragon Rage?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Dragon Rage","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Dragon Rage!","Attacks")
								M.HasAtk1 = "Dragon Rage"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 0
								M.Atk1Typ = "Dragon"
								M.Atk1hurt = 1
								M.Atk1Special = "40SetDmg"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Dragon Rage!","Attacks")
								M.HasAtk2 = "Dragon Rage"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 0
								M.Atk2Typ = "Dragon"
								M.Atk2hurt = 1
								M.Atk2Special = "40SetDmg"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Dragon Rage!","Attacks")
								M.HasAtk3 = "Dragon Rage"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 0
								M.Atk3Typ = "Dragon"
								M.Atk3hurt = 1
								M.Atk3Special = "40SetDmg"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Dragon Rage!","Attacks")
								M.HasAtk4 = "Dragon Rage"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 0
								M.Atk4Typ = "Dragon"
								M.Atk4hurt = 1
								M.Atk4Special = "40SetDmg"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Dragon Rage!","Attacks")
					M.HasAtk4 = "Dragon Rage"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 0
					M.Atk4Typ = "Dragon"
					M.Atk4hurt = 1
					M.Atk4Special = "40SetDmg"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Dragon Rage!","Attacks")
					M.HasAtk3 = "Dragon Rage"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 0
					M.Atk3Typ = "Dragon"
					M.Atk3hurt = 1
					M.Atk3Special = "40SetDmg"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Dragon Rage!","Attacks")
					M.HasAtk2 = "Dragon Rage"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 0
					M.Atk2Typ = "Dragon"
					M.Atk2hurt = 1
					M.Atk2Special = "40SetDmg"

					return
			else

				return
		if(M.PkmIis == "Charmeleon")
			if(M.Clonelevel >= 21 && M.HasScaryFace == 0)
				M.HasScaryFace = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Scary Face. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Scary Face?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Scary Face","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Scary Face!","Attacks")
								M.HasAtk1 = "Scary Face"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 0
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 0
								M.Atk1Special = "Spd"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Scary Face!","Attacks")
								M.HasAtk2 = "Scary Face"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 0
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 0
								M.Atk2Special = "Spd"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Scary Face!","Attacks")
								M.HasAtk3 = "Dragon Rage"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 0
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 0
								M.Atk3Special = "Spd"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Scary Face!","Attacks")
								M.HasAtk4 = "Dragon Rage"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 0
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 0
								M.Atk4Special = "Spd"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Scary Face!","Attacks")
					M.HasAtk4 = "Scary Face"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 0
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 0
					M.Atk4Special = "Spd"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Scary Face!","Attacks")
					M.HasAtk3 = "Scary Face"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 0
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 0
					M.Atk3Special = "Spd"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Scary Face!","Attacks")
					M.HasAtk2 = "Scary Face"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 0
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 0
					M.Atk2Special = "Spd"

					return
			if(M.Clonelevel >= 28 && M.HasFireFang == 0)
				M.HasFireFang = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Fire Fang. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Fire Fang?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Fire Fang","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Fire Fang!","Attacks")
								M.HasAtk1 = "Fire Fang"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 55
								M.Atk1Typ = "Fire"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Fire Fang!","Attacks")
								M.HasAtk2 = "Fire Fang"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 55
								M.Atk2Typ = "Fire"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Fire Fang!","Attacks")
								M.HasAtk3 = "Fire Fang"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 55
								M.Atk3Typ = "Fire"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Fire Fang!","Attacks")
								M.HasAtk4 = "Fire Fang"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 55
								M.Atk4Typ = "Fire"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Fire Fang!","Attacks")
					M.HasAtk4 = "Fire Fang"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 55
					M.Atk4Typ = "Fire"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Fire Fang!","Attacks")
					M.HasAtk3 = "Fire Fang"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 55
					M.Atk3Typ = "Fire"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Fire Fang!","Attacks")
					M.HasAtk2 = "Fire Fang"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 55
					M.Atk2Typ = "Fire"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 32 && M.HasSlash == 0)
				M.HasSlash = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Slash. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Slash?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Slash","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Slash!","Attacks")
								M.HasAtk1 = "Slash"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 70
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Slash!","Attacks")
								M.HasAtk2 = "Slash"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 70
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Slash!","Attacks")
								M.HasAtk3 = "Slash"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 70
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Slash!","Attacks")
								M.HasAtk4 = "Slash"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 70
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Slash!","Attacks")
					M.HasAtk4 = "Slash"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 70
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Slash!","Attacks")
					M.HasAtk3 = "Slash"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 70
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Slash!","Attacks")
					M.HasAtk2 = "Slash"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 70
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1

					return
			else

				return
		if(M.PkmIis == "Charizard")
			if(M.Clonelevel >= 37 && M.HasWingAttack == 0)
				M.HasWingAttack = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Wing Attack. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Wing Attack?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Wing Attack","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Wing Attack!","Attacks")
								M.HasAtk1 = "Wing Attack"
								M.PPAtk1Used = 35
								M.PPAtk1Const = 35
								M.Atk1Pwr = 60
								M.Atk1Typ = "Flying"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Wing Attack!","Attacks")
								M.HasAtk2 = "Wing Attack"
								M.PPAtk2Used = 35
								M.PPAtk2Const = 35
								M.Atk2Pwr = 60
								M.Atk2Typ = "Flying"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Wing Attack!","Attacks")
								M.HasAtk3 = "Wing Attack"
								M.PPAtk3Used = 35
								M.PPAtk3Const = 35
								M.Atk3Pwr = 60
								M.Atk3Typ = "Flying"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Wing Attack!","Attacks")
								M.HasAtk4 = "Wing Attack"
								M.PPAtk4Used = 35
								M.PPAtk4Const = 35
								M.Atk4Pwr = 60
								M.Atk4Typ = "Flying"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Wing Attack!","Attacks")
					M.HasAtk4 = "Wing Attack"
					M.PPAtk4Used = 35
					M.PPAtk4Const = 35
					M.Atk4Pwr = 60
					M.Atk4Typ = "Flying"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Wing Attack!","Attacks")
					M.HasAtk3 = "Wing Attack"
					M.PPAtk3Used = 35
					M.PPAtk3Const = 35
					M.Atk3Pwr = 60
					M.Atk3Typ = "Flying"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Wing Attack!","Attacks")
					M.HasAtk2 = "Wing Attack"
					M.PPAtk2Used = 35
					M.PPAtk2Const = 35
					M.Atk2Pwr = 60
					M.Atk2Typ = "Flying"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 42 && M.HasFlamethrower == 0)
				M.HasFlamethrower = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Flamethrower. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Flamethrower?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Flamethrower","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Flamethrower!","Attacks")
								M.HasAtk1 = "Flamethrower"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 95
								M.Atk1Typ = "Fire"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Flamethrower!","Attacks")
								M.HasAtk2 = "Flamethrower"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 95
								M.Atk2Typ = "Fire"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Flamethrower!","Attacks")
								M.HasAtk3 = "Flamethrower"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 95
								M.Atk3Typ = "Fire"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Flamethrower!","Attacks")
								M.HasAtk4 = "Flamethrower"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 95
								M.Atk4Typ = "Fire"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Flamerthrower!","Attacks")
					M.HasAtk4 = "Flamethrower"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 95
					M.Atk4Typ = "Fire"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Flamethrower!","Attacks")
					M.HasAtk3 = "Flamethrower"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 95
					M.Atk3Typ = "Fire"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Flamethrower!","Attacks")
					M.HasAtk2 = "Flamethrower"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 95
					M.Atk2Typ = "Fire"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 59 && M.HasHeatWave == 0)
				M.HasHeatWave = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Heat Wave. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Heat Wave?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Heat Wave","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Heat Wave!","Attacks")
								M.HasAtk1 = "Heat Wave"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 100
								M.Atk1Typ = "Fire"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Heat Wave!","Attacks")
								M.HasAtk2 = "Heat Wave"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 100
								M.Atk2Typ = "Fire"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Heat Wave!","Attacks")
								M.HasAtk3 = "Heat Wave"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 100
								M.Atk3Typ = "Fire"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Heat Wave!","Attacks")
								M.HasAtk4 = "Heat Wave"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 100
								M.Atk4Typ = "Fire"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Heat Wave!","Attacks")
					M.HasAtk4 = "Heat Wave"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 100
					M.Atk4Typ = "Fire"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Heat Wave!","Attacks")
					M.HasAtk3 = "Heat Wave"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 100
					M.Atk3Typ = "Fire"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Heat Wave!","Attacks")
					M.HasAtk2 = "Heat Wave"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 100
					M.Atk2Typ = "Fire"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 66 && M.HasFlareBlitz == 0)
				M.HasFlareBlitz = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Flare Blitz. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Flare Blitz?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Flare Blitz","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Flare Blitz!","Attacks")
								M.HasAtk1 = "Flare Blitz"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 120
								M.Atk1Typ = "Fire"
								M.Atk1hurt = 1
								M.Atk1Special = "HPloss"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Flare Blitz!","Attacks")
								M.HasAtk2 = "Flare Blitz"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 120
								M.Atk2Typ = "Fire"
								M.Atk2hurt = 1
								M.Atk2Special = "HPloss"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Flare Blitz!","Attacks")
								M.HasAtk3 = "Flare Blitz"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 120
								M.Atk3Typ = "Fire"
								M.Atk3hurt = 1
								M.Atk3Special = "HPloss"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Flare Blitz!","Attacks")
								M.HasAtk4 = "Flare Blitz"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 120
								M.Atk4Typ = "Fire"
								M.Atk4Special = "HPloss"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Flare Blitz!","Attacks")
					M.HasAtk4 = "Flare Blitz"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 120
					M.Atk4Typ = "Fire"
					M.Atk4hurt = 1
					M.Atk4Special = "HPloss"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Flare Blitz!","Attacks")
					M.HasAtk3 = "Flare Blitz"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 120
					M.Atk3Typ = "Fire"
					M.Atk3hurt = 1
					M.Atk3Special = "HPloss"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Flare Blitz!","Attacks")
					M.HasAtk2 = "Flare Blitz"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 120
					M.Atk2Typ = "Fire"
					M.Atk2hurt = 1
					M.Atk2Special = "HPloss"

					return
			else

				return
		if(M.PkmIis == "Squirtle")
			if(M.Clonelevel >= 10 && M.HasWithdraw == 0)
				M.HasWithdraw = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Withdraw. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Withdraw?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Withdraw","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Withdraw!","Attacks")
								M.HasAtk1 = "Withdraw"
								M.PPAtk1Used = 40
								M.PPAtk1Const = 40
								M.Atk1Pwr = 0
								M.Atk1Typ = "Water"
								M.Atk1hurt = 0
								M.Atk1Special = "DefUp"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.HasAtk1] forgot [M.HasAtk2] and learned Withdraw!","Attacks")
								M.HasAtk2 = "Withdraw"
								M.PPAtk2Used = 40
								M.PPAtk2Const = 40
								M.Atk2Pwr = 0
								M.Atk2Typ = "Water"
								M.Atk2hurt = 0
								M.Atk2Special = "DefUp"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Withdraw!","Attacks")
								M.HasAtk3 = "Withdraw"
								M.PPAtk3Used = 40
								M.PPAtk3Const = 40
								M.Atk3Pwr = 0
								M.Atk3Typ = "Water"
								M.Atk3hurt = 0
								M.Atk3Special = "DefUp"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Withdraw!","Attacks")
								M.HasAtk4 = "Withdraw"
								M.PPAtk4Used = 40
								M.PPAtk4Const = 40
								M.Atk4Pwr = 0
								M.Atk4Typ = "Water"
								M.Atk4hurt = 0
								M.Atk4Special = "DefUp"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Withdraw!","Attacks")
					M.HasAtk4 = "Withdraw"
					M.PPAtk4Used = 40
					M.PPAtk4Const = 40
					M.Atk4Pwr = 0
					M.Atk4Typ = "Water"
					M.Atk4hurt = 0
					M.Atk4Special = "DefUp"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Withdraw!","Attacks")
					M.HasAtk3 = "Withdraw"
					M.PPAtk3Used = 40
					M.PPAtk3Const = 40
					M.Atk3Pwr = 0
					M.Atk3Typ = "Water"
					M.Atk3hurt = 0
					M.Atk3Special = "DefUp"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Withdraw!","Attacks")
					M.HasAtk2 = "Withdraw"
					M.PPAtk2Used = 40
					M.PPAtk2Const = 40
					M.Atk2Pwr = 0
					M.Atk2Typ = "Water"
					M.Atk2hurt = 0
					M.Atk2Special = "DefUp"

					return
			if(M.Clonelevel >= 13 && M.HasWaterGun == 0)
				M.HasWaterGun = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Water Gun. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Water Gun?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Water Gun","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Water Gun!","Attacks")
								M.HasAtk1 = "Water Gun"
								M.PPAtk1Used = 25
								M.PPAtk1Const = 25
								M.Atk1Pwr = 40
								M.Atk1Typ = "Water"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Water Gun!","Attacks")
								M.HasAtk2 = "Water Gun"
								M.PPAtk2Used = 25
								M.PPAtk2Const = 25
								M.Atk2Pwr = 40
								M.Atk2Typ = "Water"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Water Gun!","Attacks")
								M.HasAtk3 = "Water Gun"
								M.PPAtk3Used = 25
								M.PPAtk3Const = 25
								M.Atk3Pwr = 40
								M.Atk3Typ = "Water"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Water Gun!","Attacks")
								M.HasAtk4 = "Water Gun"
								M.PPAtk4Used = 25
								M.PPAtk4Const = 25
								M.Atk4Pwr = 40
								M.Atk4Typ = "Water"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Water Gun!","Attacks")
					M.HasAtk4 = "Water Gun"
					M.PPAtk4Used = 25
					M.PPAtk4Const = 25
					M.Atk4Pwr = 40
					M.Atk4Typ = "Water"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Water Gun!","Attacks")
					M.HasAtk3 = "Water Gun"
					M.PPAtk3Used = 25
					M.PPAtk3Const = 25
					M.Atk3Pwr = 40
					M.Atk3Typ = "Water"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Water Gun!","Attacks")
					M.HasAtk2 = "Water Gun"
					M.PPAtk2Used = 25
					M.PPAtk2Const = 25
					M.Atk2Pwr = 40
					M.Atk2Typ = "Water"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 15 && M.HasBite == 0)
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
			else

				return
		if(M.PkmIis == "Wartortle")
			if(M.Clonelevel >= 20 && M.HasRapidSpin == 0)
				M.HasRapidSpin = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Rapid Spin. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Rapid Spin?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Rapid Spin","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Rapid Spin!","Attacks")
								M.HasAtk1 = "Rapid Spin"
								M.PPAtk1Used = 40
								M.PPAtk1Const = 40
								M.Atk1Pwr = 20
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Rapid Spin!","Attacks")
								M.HasAtk2 = "Rapid Spin"
								M.PPAtk2Used = 40
								M.PPAtk2Const = 40
								M.Atk2Pwr = 20
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Rapid Spin!","Attacks")
								M.HasAtk3 = "Rapid Spin"
								M.PPAtk3Used = 40
								M.PPAtk3Const = 40
								M.Atk3Pwr = 20
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Rapid Spin!","Attacks")
								M.HasAtk4 = "Rapid Spin"
								M.PPAtk4Used = 40
								M.PPAtk4Const = 40
								M.Atk4Pwr = 20
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Rapid Spin!","Attacks")
					M.HasAtk4 = "Rapid Spin"
					M.PPAtk4Used = 40
					M.PPAtk4Const = 40
					M.Atk4Pwr = 20
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Rapid Spin!","Attacks")
					M.HasAtk3 = "Rapid Spin"
					M.PPAtk3Used = 40
					M.PPAtk3Const = 40
					M.Atk3Pwr = 20
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Rapid Spin!","Attacks")
					M.HasAtk2 = "Rapid Spin"
					M.PPAtk2Used = 40
					M.PPAtk2Const = 40
					M.Atk2Pwr = 20
					M.Atk2Typ = "Noraml"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 28 && M.HasWaterPulse == 0)
				M.HasWaterPulse = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Water Pulse. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Water Pulse?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Water Pulse","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Water Pulse!","Attacks")
								M.HasAtk1 = "Water Pulse"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 60
								M.Atk1Typ = "Water"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Water Pulse!","Attacks")
								M.HasAtk2 = "Water Pulse"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 60
								M.Atk2Typ = "Water"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Water Pulse!","Attacks")
								M.HasAtk3 = "Water Pulse"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 60
								M.Atk3Typ = "Water"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Water Pulse!","Attacks")
								M.HasAtk4 = "Water Pulse"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 60
								M.Atk4Typ = "Water"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Water Pulse!","Attacks")
					M.HasAtk4 = "Water Gun"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 60
					M.Atk4Typ = "Water"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Water Pulse!","Attacks")
					M.HasAtk3 = "Water Pulse"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 60
					M.Atk3Typ = "Water"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Water Pulse!","Attacks")
					M.HasAtk2 = "Water Pulse"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 60
					M.Atk2Typ = "Water"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 32 && M.HasAquaTail == 0)
				M.HasAquaTail = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Aqua Tail. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Aqua Tail?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Aqua Tail","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Aqua Tail!","Attacks")
								M.HasAtk1 = "Aqua Tail"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 90
								M.Atk1Typ = "Water"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Aqua Tail!","Attacks")
								M.HasAtk2 = "Aqua Tail"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 90
								M.Atk2Typ = "Water"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Aqua Tail!","Attacks")
								M.HasAtk3 = "Aqua Tail"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 90
								M.Atk3Typ = "Water"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Aqua Tail!","Attacks")
								M.HasAtk4 = "Aqua Tail"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 90
								M.Atk4Typ = "Water"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Aqua Tail!","Attacks")
					M.HasAtk4 = "Aqua Tail"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 90
					M.Atk4Typ = "Water"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Aqua Tail!","Attacks")
					M.HasAtk3 = "Aqua Tail"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 90
					M.Atk3Typ = "Water"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Aqua Tail!","Attacks")
					M.HasAtk2 = "Aqual Tail"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 90
					M.Atk2Typ = "Water"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 35 && M.HasSkullBash == 0)
				M.HasSkullBash = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Skull Bash. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Skull Bash?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Skull Bash","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Skull Bash!","Attacks")
								M.HasAtk1 = "Skull Bash"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 100
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Skull Bash!","Attacks")
								M.HasAtk2 = "Skull Bash"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 100
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Skull Bash!","Attacks")
								M.HasAtk3 = "Skull Bash"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 100
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Skull Bash!","Attacks")
								M.HasAtk4 = "Skull Bash"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 100
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Skull Bash!","Attacks")
					M.HasAtk4 = "Skull Bash"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 100
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Skull Bash!","Attacks")
					M.HasAtk3 = "Skull Bash"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 100
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Skull Bash!","Attacks")
					M.HasAtk2 = "Skull Bash"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 100
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1

					return
			else

				return
		if(M.PkmIis == "Blastoise")
			if(M.Clonelevel >= 50 && M.HasHydoPump == 0)
				M.HasHydoPump = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Hydo Pump. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Hydro Pump?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Hydro Pump","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Hydro Pump!","Attacks")
								M.HasAtk1 = "Hydro Pump"
								M.PPAtk1Used = 5
								M.PPAtk1Const = 5
								M.Atk1Pwr = 120
								M.Atk1Typ = "Water"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Hydro Pump!","Attacks")
								M.HasAtk2 = "Hydro Pump"
								M.PPAtk2Used = 5
								M.PPAtk2Const = 5
								M.Atk2Pwr = 120
								M.Atk2Typ = "Water"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Hydro Pump!","Attacks")
								M.HasAtk3 = "Hydro Pump"
								M.PPAtk3Used = 5
								M.PPAtk3Const = 5
								M.Atk3Pwr = 120
								M.Atk3Typ = "Water"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Hydro Pump!","Attacks")
								M.HasAtk4 = "Hydro Pump"
								M.PPAtk4Used = 5
								M.PPAtk4Const = 5
								M.Atk4Pwr = 120
								M.Atk4Typ = "Water"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Hydro Pump!","Attacks")
					M.HasAtk4 = "Hydro Pump"
					M.PPAtk4Used = 5
					M.PPAtk4Const = 5
					M.Atk4Pwr = 120
					M.Atk4Typ = "Water"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Hydro Pump!","Attacks")
					M.HasAtk3 = "Hydro Pump"
					M.PPAtk3Used = 5
					M.PPAtk3Const = 5
					M.Atk3Pwr = 120
					M.Atk3Typ = "Water"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Hydro Pump!","Attacks")
					M.HasAtk2 = "Hydro Pump"
					M.PPAtk2Used = 5
					M.PPAtk2Const = 5
					M.Atk2Pwr = 120
					M.Atk2Typ = "Water"
					M.Atk2hurt = 1

					return
			else

				return
		if(M.PkmIis == "Metapod")
			if(M.Clonelevel >= 8 && M.HasHarden == 0)
				M.HasHarden = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Harden. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Harden?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Harden","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Harden!","Attacks")
								M.HasAtk1 = "Harden"
								M.PPAtk1Used = 30
								M.PPAtk1Const = 30
								M.Atk1Pwr = 0
								//Bug
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 0
								M.Atk1Special = "DefUp"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.HasAtk1] forgot [M.HasAtk2] and learned Harden!","Attacks")
								M.HasAtk2 = "Harden"
								M.PPAtk2Used = 30
								M.PPAtk2Const = 30
								M.Atk2Pwr = 0
								//Bug
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 0
								M.Atk2Special = "DefUp"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Harden!","Attacks")
								M.HasAtk3 = "Harden"
								M.PPAtk3Used = 30
								M.PPAtk3Const = 30
								M.Atk3Pwr = 0
								//Bug
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 0
								M.Atk3Special = "DefUp"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Harden!","Attacks")
								M.HasAtk4 = "Harden"
								M.PPAtk4Used = 30
								M.PPAtk4Const = 30
								M.Atk4Pwr = 0
								//Bug
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 0
								M.Atk4Special = "DefUp"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Harden!","Attacks")
					M.HasAtk4 = "Harden"
					M.PPAtk4Used = 30
					M.PPAtk4Const = 30
					M.Atk4Pwr = 0
					//Bug
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 0
					M.Atk4Special = "DefUp"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Harden!","Attacks")
					M.HasAtk3 = "Harden"
					M.PPAtk3Used = 30
					M.PPAtk3Const = 30
					M.Atk3Pwr = 0
					//Bug
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 0
					M.Atk3Special = "DefUp"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Harden!","Attacks")
					M.HasAtk2 = "Harden"
					M.PPAtk2Used = 30
					M.PPAtk2Const = 30
					M.Atk2Pwr = 0
					//Bug
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 0
					M.Atk2Special = "DefUp"

					return
			else

				return
		if(M.PkmIis == "Butterfree")
			if(M.Clonelevel >= 11 && M.HasConfusionAtk == 0)
				M.HasConfusionAtk = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Confusion. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Confusion?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Confusion","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Confusion!","Attacks")
								M.HasAtk1 = "Confusion"
								M.PPAtk1Used = 25
								M.PPAtk1Const = 25
								M.Atk1Pwr = 50
								M.Atk1Typ = "Psychc"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Confusion!","Attacks")
								M.HasAtk2 = "Confusion"
								M.PPAtk2Used = 25
								M.PPAtk2Const = 25
								M.Atk2Pwr = 50
								M.Atk2Typ = "Psychc"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Confusion!","Attacks")
								M.HasAtk3 = "Confusion"
								M.PPAtk3Used = 25
								M.PPAtk3Const = 25
								M.Atk3Pwr = 50
								M.Atk3Typ = "Psychc"
								M.Atk3hurt = 1

							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Confusion!","Attacks")
								M.HasAtk4 = "Confusion"
								M.PPAtk4Used = 25
								M.PPAtk4Const = 25
								M.Atk4Pwr = 50
								M.Atk4Typ = "Psychc"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Confusion!","Attacks")
					M.HasAtk4 = "Confusion"
					M.PPAtk4Used = 25
					M.PPAtk4Const = 25
					M.Atk4Pwr = 50
					M.Atk4Typ = "Psychc"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Confusion!","Attacks")
					M.HasAtk3 = "Confusion"
					M.PPAtk3Used = 25
					M.PPAtk3Const = 25
					M.Atk3Pwr = 50
					M.Atk3Typ = "Psychc"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Confusion!","Attacks")
					M.HasAtk2 = "Confusion"
					M.PPAtk2Used = 25
					M.PPAtk2Const = 25
					M.Atk2Pwr = 50
					M.Atk2Typ = "Psychc"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 12 && M.HasPoisonpowder == 0)
				M.HasPoisonpowder = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Poisonpowder. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Poisonpowder?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Poisonpowder","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Poisonpowder!","Attacks")
								M.HasAtk1 = "Poisonpowder"
								M.PPAtk1Used = 35
								M.PPAtk1Const = 35
								M.Atk1Pwr = 0
								//Poison
								M.Atk1Typ = "Poison"
								M.Atk1hurt = 0
								M.Atk1Special = "Poison"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Poisonpowder!","Attacks")
								M.HasAtk2 = "Poisonpowder"
								M.PPAtk2Used = 35
								M.PPAtk2Const = 35
								M.Atk2Pwr = 0
								//Poison
								M.Atk2Typ = "Poison"
								M.Atk2hurt = 0
								M.Atk2Special = "Poison"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Poisonpowder!","Attacks")
								M.HasAtk3 = "Poisonpowder"
								M.PPAtk3Used = 35
								M.PPAtk3Const = 35
								M.Atk3Pwr = 0
								//Poison
								M.Atk3Typ = "Poison"
								M.Atk3hurt = 0
								M.Atk3Special = "Poison"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Poisonpowder!","Attacks")
								M.HasAtk4 = "Poisonpowder"
								M.PPAtk4Used = 35
								M.PPAtk4Const = 35
								M.Atk4Pwr = 0
								//Poison
								M.Atk4Typ = "Poison"
								M.Atk4hurt = 0
								M.Atk4Special = "Poison"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Poisonpowder!","Attacks")
					M.HasAtk4 = "Poisonpowder"
					M.PPAtk4Used = 35
					M.PPAtk4Const = 35
					M.Atk4Pwr = 0
					//Poison
					M.Atk4Typ = "Poison"
					M.Atk4hurt = 0
					M.Atk4Special = "Poison"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Poisonpowder!","Attacks")
					M.HasAtk3 = "Poisonpowder"
					M.PPAtk3Used = 35
					M.PPAtk3Const = 35
					M.Atk3Pwr = 0
					//Poison
					M.Atk3Typ = "Poison"
					M.Atk3hurt = 0
					M.Atk3Special = "Poison"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Poisonpowder!","Attacks")
					M.HasAtk2 = "Poisonpowder"
					M.PPAtk2Used = 35
					M.PPAtk2Const = 35
					M.Atk2Pwr = 0
					//Poison
					M.Atk2Typ = "Poison"
					M.Atk2hurt = 0
					M.Atk2Special = "Poison"

					return
			if(M.Clonelevel >= 13 && M.HasSleepPowder == 0)
				M.HasSleepPowder = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Sleep Powder. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Sleep Powder?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Sleep Powder","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Sleep Powder!","Attacks")
								M.HasAtk1 = "Sleep Powder"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 0
								M.Atk1Typ = "Grass"
								M.Atk1hurt = 0
								M.Atk1Special = "Sleep"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Sleep Powder!","Attacks")
								M.HasAtk2 = "Sleep Powder"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 0
								M.Atk2Typ = "Grass"
								M.Atk2hurt = 0
								M.Atk2Special = "Sleep"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Sleep Powder!","Attacks")
								M.HasAtk3 = "Sleep Powder"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 0
								M.Atk3Typ = "Grass"
								M.Atk3hurt = 0
								M.Atk3Special = "Sleep"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Sleep Powder!","Attacks")
								M.HasAtk4 = "Sleep Powder"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 0
								M.Atk4Typ = "Grass"
								M.Atk4hurt = 0
								M.Atk4Special = "Sleep"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Sleep Powder!","Attacks")
					M.HasAtk4 = "Sleep Powder"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 0
					M.Atk4Typ = "Grass"
					M.Atk4hurt = 0
					M.Atk4Special = "Sleep"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Sleep Powder!","Attacks")
					M.HasAtk3 = "Sleep Powder"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 0
					M.Atk3Typ = "Grass"
					M.Atk3hurt = 0
					M.Atk3Special = "Sleep"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Sleep Powder!","Attacks")
					M.HasAtk2 = "Sleep Powder"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 0
					M.Atk2Typ = "Grass"
					M.Atk2hurt = 0
					M.Atk2Special = "Sleep"

					return
			if(M.Clonelevel >= 16 && M.HasGust == 0)
				M.HasGust = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Gust. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Gust?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Gust","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Gust!","Attacks")
								M.HasAtk1 = "Gust"
								M.PPAtk1Used = 35
								M.PPAtk1Const = 35
								M.Atk1Pwr = 40
								M.Atk1Typ = "Flying"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Gust!","Attacks")
								M.HasAtk2 = "Gust"
								M.PPAtk2Used = 35
								M.PPAtk2Const = 35
								M.Atk2Pwr = 40
								M.Atk2Typ = "Flying"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Gust!","Attacks")
								M.HasAtk3 = "Gust"
								M.PPAtk3Used = 35
								M.PPAtk3Const = 35
								M.Atk3Pwr = 40
								M.Atk3Typ = "Flying"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Gust!","Attacks")
								M.HasAtk4 = "Gust"
								M.PPAtk4Used = 35
								M.PPAtk4Const = 35
								M.Atk4Pwr = 40
								M.Atk4Typ = "Flying"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Gust!","Attacks")
					M.HasAtk4 = "Gust"
					M.PPAtk4Used = 35
					M.PPAtk4Const = 35
					M.Atk4Pwr = 40
					M.Atk4Typ = "Flying"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Gust!","Attacks")
					M.HasAtk3 = "Gust"
					M.PPAtk3Used = 35
					M.PPAtk3Const = 35
					M.Atk3Pwr = 40
					M.Atk3Typ = "Flying"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Gust!","Attacks")
					M.HasAtk2 = "Gust"
					M.PPAtk2Used = 35
					M.PPAtk2Const = 35
					M.Atk2Pwr = 40
					M.Atk2Typ = "Flying"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 24 && M.HasPsybeam == 0)
				M.HasPsybeam = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Psybeam. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Psybeam?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Psybeam","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Psybeam!","Attacks")
								M.HasAtk1 = "Psybeam"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 65
								M.Atk1Typ = "Psychc"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Psybeam!","Attacks")
								M.HasAtk2 = "Psybeam"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 65
								M.Atk2Typ = "Psychc"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Psybeam!","Attacks")
								M.HasAtk3 = "Psybeam"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 65
								M.Atk3Typ = "Psychc"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Psybeam!","Attacks")
								M.HasAtk4 = "Psybeam"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 65
								M.Atk4Typ = "Psychc"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Psybeam!","Attacks")
					M.HasAtk4 = "Psybeam"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 65
					M.Atk4Typ = "Psychc"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Psybeam!","Attacks")
					M.HasAtk3 = "Psybeam"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 65
					M.Atk3Typ = "Psychc"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Psybeam!","Attacks")
					M.HasAtk2 = "Psybeam"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 65
					M.Atk2Typ = "Psychc"
					M.Atk2hurt = 1
			if(M.Clonelevel >= 40 && M.HasBugBuzz == 0)
				M.HasBugBuzz = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Bug Buzz. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Bug Buzz?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Bug Buzz","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Bug Buzz!","Attacks")
								M.HasAtk1 = "Bug Buzz"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 90
								M.Atk1Typ = "Bug"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Bug Buzz!","Attacks")
								M.HasAtk2 = "Bug Buzz"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 90
								M.Atk2Typ = "Bug"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Bug Buzz!","Attacks")
								M.HasAtk3 = "Bug Buzz"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 90
								M.Atk3Typ = "Bug"
								M.Atk3hurt = 1

							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Bug Buzz!","Attacks")
								M.HasAtk4 = "Bug Buzz"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 90
								M.Atk4Typ = "Bug"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Bug Buzz!","Attacks")
					M.HasAtk4 = "Bug Buzz"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 90
					M.Atk4Typ = "Bug Buzz"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Bug Buzz!","Attacks")
					M.HasAtk3 = "Bug Buzz"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 90
					M.Atk3Typ = "Bug"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Bug Buzz!","Attacks")
					M.HasAtk2 = "Bug Buzz"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 90
					M.Atk2Typ = "Bug"
					M.Atk2hurt = 1

					return
		if(M.PkmIis == "Kakuna")
			if(M.Clonelevel >= 8 && M.HasHarden == 0)
				M.HasHarden = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Harden. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Harden?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Harden","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Harden!","Attacks")
								M.HasAtk1 = "Harden"
								M.PPAtk1Used = 30
								M.PPAtk1Const = 30
								M.Atk1Pwr = 0
								//Bug
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 0
								M.Atk1Special = "DefUp"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.HasAtk1] forgot [M.HasAtk2] and learned Harden!","Attacks")
								M.HasAtk2 = "Harden"
								M.PPAtk2Used = 30
								M.PPAtk2Const = 30
								M.Atk2Pwr = 0
								//Bug
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 0
								M.Atk2Special = "DefUp"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Harden!","Attacks")
								M.HasAtk3 = "Harden"
								M.PPAtk3Used = 30
								M.PPAtk3Const = 30
								M.Atk3Pwr = 0
								//Bug
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 0
								M.Atk3Special = "DefUp"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Harden!","Attacks")
								M.HasAtk4 = "Harden"
								M.PPAtk4Used = 30
								M.PPAtk4Const = 30
								M.Atk4Pwr = 0
								//Bug
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 0
								M.Atk4Special = "DefUp"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Harden!","Attacks")
					M.HasAtk4 = "Harden"
					M.PPAtk4Used = 30
					M.PPAtk4Const = 30
					M.Atk4Pwr = 0
					//Bug
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 0
					M.Atk4Special = "DefUp"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Harden!","Attacks")
					M.HasAtk3 = "Harden"
					M.PPAtk3Used = 30
					M.PPAtk3Const = 30
					M.Atk3Pwr = 0
					//Bug
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 0
					M.Atk3Special = "DefUp"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Harden!","Attacks")
					M.HasAtk2 = "Harden"
					M.PPAtk2Used = 30
					M.PPAtk2Const = 30
					M.Atk2Pwr = 0
					//Bug
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 0
					M.Atk2Special = "DefUp"

					return
			else

				return
		if(M.PkmIis == "Beedrill")
			if(M.Clonelevel >= 16 && M.HasTwineedle == 0)
				M.HasTwineedle = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Twineedle. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Twineedle?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Twineedle","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Twineedle!","Attacks")
								M.HasAtk1 = "Twineedle"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 25
								M.Atk1Typ = "Bug"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Twineedle!","Attacks")
								M.HasAtk2 = "Twineedle"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 25
								M.Atk2Typ = "Bug"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Twineedle!","Attacks")
								M.HasAtk3 = "Twineedle"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 25
								M.Atk3Typ = "Bug"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Twineedle!","Attacks")
								M.HasAtk4 = "Twineedle"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 25
								M.Atk4Typ = "Bug"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Twineedle!","Attacks")
					M.HasAtk4 = "Twineedle"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 25
					M.Atk4Typ = "Bug"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Twineedle!","Attacks")
					M.HasAtk3 = "Twineedle"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 25
					M.Atk3Typ = "Bug"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Twineedle!","Attacks")
					M.HasAtk2 = "Twineedle"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 25
					M.Atk2Typ = "Bug"
					M.Atk2hurt = 1
			if(M.Clonelevel >= 19 && M.HasRage == 0)
				M.HasRage = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Rage. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Rage?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Rage","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Rage!","Attacks")
								M.HasAtk1 = "Rage"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 20
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Rage!","Attacks")
								M.HasAtk2 = "Rage"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 20
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Rage!","Attacks")
								M.HasAtk3 = "Rage"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 20
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Rage!","Attacks")
								M.HasAtk4 = "Rage"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 20
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Rage!","Attacks")
					M.HasAtk4 = "Rage"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 20
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Rage!","Attacks")
					M.HasAtk3 = "Rage"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 20
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Rage!","Attacks")
					M.HasAtk2 = "Rage"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 20
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 22 && M.HasPursuit == 0)
				M.HasPursuit = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Pursuit. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Pursuit?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Pursuit","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Pursuit!","Attacks")
								M.HasAtk1 = "Pursuit"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 40
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Pursuit!","Attacks")
								M.HasAtk2 = "Pursuit"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 40
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Pursuit!","Attacks")
								M.HasAtk3 = "Pursuit"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 40
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Pursuit!","Attacks")
								M.HasAtk4 = "Pursuit"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 40
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk4 = "Pursuit"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 40
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk3 = "Pursuit"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 40
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk2 = "Pursuit"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 40
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 28 && M.HasPinMissle == 0)
				M.HasPinMissle = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Pin Missle. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Pin Missle?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Pin Missle","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Pin Missle!","Attacks")
								M.HasAtk1 = "Pin Missle"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 50
								M.Atk1Typ = "Bug"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Pin Missle!","Attacks")
								M.HasAtk2 = "Pin Missle"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 50
								M.Atk2Typ = "Bug"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Pin Missle!","Attacks")
								M.HasAtk3 = "Pin Missle"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 50
								M.Atk3Typ = "Bug"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Pin Missle!","Attacks")
								M.HasAtk4 = "Pin Missle"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 50
								M.Atk4Typ = "Bug"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Pin Missle!","Attacks")
					M.HasAtk4 = "Pin Missle"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 50
					M.Atk4Typ = "Bug"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Pin Missle!","Attacks")
					M.HasAtk3 = "Pin Missle"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 50
					M.Atk3Typ = "Bug"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Pin Missle!","Attacks")
					M.HasAtk2 = "Pin Missle"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 50
					M.Atk2Typ = "Bug"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 34 && M.HasAssurance == 0)
				M.HasAssurance = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Assurance. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Assurance?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Assurance","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Assurance!","Attacks")
								M.HasAtk1 = "Assurance"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 50
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Assurance!","Attacks")
								M.HasAtk2 = "Assurance"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 50
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Assurance!","Attacks")
								M.HasAtk3 = "Assurance"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 50
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Assurance!","Attacks")
								M.HasAtk4 = "Assurance"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 50
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk4 = "Assurance"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 50
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk3 = "Assurance"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 50
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk2 = "Assurance"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 50
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 37 && M.HasPoisonJab == 0)
				M.HasPoisonJab = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Poison Jab. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Poison Jab?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Poison Jab","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Poison Jab!","Attacks")
								M.HasAtk1 = "Poison Jab"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 80
								M.Atk1Typ = "Poison"
								M.Atk1Special = "Poison"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Poison Jab!","Attacks")
								M.HasAtk2 = "Poison Jab"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 80
								M.Atk2Typ = "Poison"
								M.Atk2Special = "Poison"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Poison Jab!","Attacks")
								M.HasAtk3 = "Poison Jab"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 80
								M.Atk3Typ = "Poison"
								M.Atk3Special = "Poison"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Poison Jab!","Attacks")
								M.HasAtk4 = "Poison Jab"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 80
								M.Atk4Typ = "Poison"
								M.Atk4Special = "Poison"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Poison Jab!","Attacks")
					M.HasAtk4 = "Poison Jab"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 80
					M.Atk4Typ = "Poison"
					M.Atk4Special = "Poison"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Poison Jab!","Attacks")
					M.HasAtk3 = "Poison Jab"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 80
					M.Atk3Typ = "Poison"
					M.Atk3Special = "Poison"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Poison Jab!","Attacks")
					M.HasAtk2 = "Poison Jab"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 80
					M.Atk2Typ = "Poison"
					M.Atk2Special = "Poison"
					M.Atk2hurt = 1

					return
		if(M.PkmIis == "Pidgey")
			if(M.Clonelevel >= 11 && M.HasGust == 0)
				M.HasGust = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Gust. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Gust?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Gust","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Gust!","Attacks")
								M.HasAtk1 = "Gust"
								M.PPAtk1Used = 35
								M.PPAtk1Const = 35
								M.Atk1Pwr = 40
								M.Atk1Typ = "Flying"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Gust!","Attacks")
								M.HasAtk2 = "Gust"
								M.PPAtk2Used = 35
								M.PPAtk2Const = 35
								M.Atk2Pwr = 40
								M.Atk2Typ = "Flying"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Gust!","Attacks")
								M.HasAtk3 = "Gust"
								M.PPAtk3Used = 35
								M.PPAtk3Const = 35
								M.Atk3Pwr = 40
								M.Atk3Typ = "Flying"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Gust!","Attacks")
								M.HasAtk4 = "Gust"
								M.PPAtk4Used = 35
								M.PPAtk4Const = 35
								M.Atk4Pwr = 40
								M.Atk4Typ = "Flying"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Gust!","Attacks")
					M.HasAtk4 = "Gust"
					M.PPAtk4Used = 35
					M.PPAtk4Const = 35
					M.Atk4Pwr = 40
					M.Atk4Typ = "Flying"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Gust!","Attacks")
					M.HasAtk3 = "Gust"
					M.PPAtk3Used = 35
					M.PPAtk3Const = 35
					M.Atk3Pwr = 40
					M.Atk3Typ = "Flying"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Gust!","Attacks")
					M.HasAtk2 = "Gust"
					M.PPAtk2Used = 35
					M.PPAtk2Const = 35
					M.Atk2Pwr = 40
					M.Atk2Typ = "Flying"
					M.Atk2hurt = 1
			if(M.Clonelevel >= 13 && M.HasQuickAttack == 0)
				M.HasQuickAttack = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Quick Attack. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Quick Attack?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Quick Attack","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Quick Attack!","Attacks")
								M.HasAtk1 = "Quick Attack"
								M.PPAtk1Used = 30
								M.PPAtk1Const = 30
								M.Atk1Pwr = 40
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Quick Attack!","Attacks")
								M.HasAtk2 = "Quick Attack"
								M.PPAtk2Used = 30
								M.PPAtk2Const = 30
								M.Atk2Pwr = 40
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Quick Attack!","Attacks")
								M.HasAtk3 = "Quick Attack"
								M.PPAtk3Used = 30
								M.PPAtk3Const = 30
								M.Atk3Pwr = 40
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Quick Attack!","Attacks")
								M.HasAtk4 = "Quick Attack"
								M.PPAtk4Used = 30
								M.PPAtk4Const = 30
								M.Atk4Pwr = 40
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk4 = "Quick Attack"
					M.PPAtk4Used = 30
					M.PPAtk4Const = 30
					M.Atk4Pwr = 40
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk3 = "Quick Attack"
					M.PPAtk3Used = 30
					M.PPAtk3Const = 30
					M.Atk3Pwr = 40
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk2 = "Quick Attack"
					M.PPAtk2Used = 30
					M.PPAtk2Const = 30
					M.Atk2Pwr = 40
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
		if(M.PkmIis == "Pidgeotto")
			if(M.Clonelevel >= 22 && M.HasTwister == 0)
				M.HasTwister = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Twister. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Twister?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Twister","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Twister!","Attacks")
								M.HasAtk1 = "Twister"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 40
								M.Atk1Typ = "Dragon"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Twister!","Attacks")
								M.HasAtk2 = "Twister"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 40
								M.Atk2Typ = "Dragon"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Twister!","Attacks")
								M.HasAtk3 = "Twister"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 40
								M.Atk3Typ = "Dragon"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Twister!","Attacks")
								M.HasAtk4 = "Twister"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 40
								M.Atk4Typ = "Dragon"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Twister!","Attacks")
					M.HasAtk4 = "Twister"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 40
					M.Atk4Typ = "Dragon"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Twister!","Attacks")
					M.HasAtk3 = "Twister"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 40
					M.Atk3Typ = "Dragon"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Twister!","Attacks")
					M.HasAtk2 = "Twister"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 40
					M.Atk2Typ = "Dragon"
					M.Atk2hurt = 1
			if(M.Clonelevel >= 35 && M.HasWingAttack == 0)
				M.HasWingAttack = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Wing Attack. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Wing Attack?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Wing Attack","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Wing Attack!","Attacks")
								M.HasAtk1 = "Wing Attack"
								M.PPAtk1Used = 35
								M.PPAtk1Const = 35
								M.Atk1Pwr = 60
								M.Atk1Typ = "Flying"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Wing Attack!","Attacks")
								M.HasAtk2 = "Wing Attack"
								M.PPAtk2Used = 35
								M.PPAtk2Const = 35
								M.Atk2Pwr = 60
								M.Atk2Typ = "Flying"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Wing Attack!","Attacks")
								M.HasAtk3 = "Wing Attack"
								M.PPAtk3Used = 35
								M.PPAtk3Const = 35
								M.Atk3Pwr = 60
								M.Atk3Typ = "Flying"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Wing Attack!","Attacks")
								M.HasAtk4 = "Wing Attack"
								M.PPAtk4Used = 35
								M.PPAtk4Const = 35
								M.Atk4Pwr = 60
								M.Atk4Typ = "Flying"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Wing Attack!","Attacks")
					M.HasAtk4 = "Wing Attack"
					M.PPAtk4Used = 35
					M.PPAtk4Const = 35
					M.Atk4Pwr = 60
					M.Atk4Typ = "Flying"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Wing Attack!","Attacks")
					M.HasAtk3 = "Wing Attack"
					M.PPAtk3Used = 35
					M.PPAtk3Const = 35
					M.Atk3Pwr = 60
					M.Atk3Typ = "Flying"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Wing Attack!","Attacks")
					M.HasAtk2 = "Wing Attack"
					M.PPAtk2Used = 35
					M.PPAtk2Const = 35
					M.Atk2Pwr = 60
					M.Atk2Typ = "Flying"
					M.Atk2hurt = 1

		if(M.PkmIis == "Pidgeot")
			if(M.Clonelevel >= 50 && M.HasAirSlash == 0)
				M.HasAirSlash = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Air Slash. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Air Slash?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Air Slash","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Air Slash!","Attacks")
								M.HasAtk1 = "Air Slash"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 75
								M.Atk1Typ = "Flying"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Air Slash!","Attacks")
								M.HasAtk2 = "Air Slash"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 75
								M.Atk2Typ = "Flying"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Air Slash!","Attacks")
								M.HasAtk3 = "Air Slash"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 75
								M.Atk3Typ = "Flying"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Air Slash!","Attacks")
								M.HasAtk4 = "Air Slash"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 75
								M.Atk4Typ = "Flying"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Air Slash!","Attacks")
					M.HasAtk4 = "Air Slash"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 75
					M.Atk4Typ = "Flying"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Air Slash!","Attacks")
					M.HasAtk3 = "Air Slash"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 75
					M.Atk3Typ = "Flying"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Air Slash!","Attacks")
					M.HasAtk2 = "Air Slash"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 75
					M.Atk2Typ = "Flying"
					M.Atk2hurt = 1

		if(M.PkmIis == "Rattata")
			if(M.Clonelevel >= 6 && M.HasQuickAttack == 0)
				M.HasQuickAttack = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Quick Attack. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Quick Attack?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Quick Attack","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Quick Attack!","Attacks")
								M.HasAtk1 = "Quick Attack"
								M.PPAtk1Used = 30
								M.PPAtk1Const = 30
								M.Atk1Pwr = 40
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Quick Attack!","Attacks")
								M.HasAtk2 = "Quick Attack"
								M.PPAtk2Used = 30
								M.PPAtk2Const = 30
								M.Atk2Pwr = 40
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Quick Attack!","Attacks")
								M.HasAtk3 = "Quick Attack"
								M.PPAtk3Used = 30
								M.PPAtk3Const = 30
								M.Atk3Pwr = 40
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Quick Attack!","Attacks")
								M.HasAtk4 = "Quick Attack"
								M.PPAtk4Used = 30
								M.PPAtk4Const = 30
								M.Atk4Pwr = 40
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk4 = "Quick Attack"
					M.PPAtk4Used = 30
					M.PPAtk4Const = 30
					M.Atk4Pwr = 40
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk3 = "Quick Attack"
					M.PPAtk3Used = 30
					M.PPAtk3Const = 30
					M.Atk3Pwr = 40
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk2 = "Quick Attack"
					M.PPAtk2Used = 30
					M.PPAtk2Const = 30
					M.Atk2Pwr = 40
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
			if(M.Clonelevel >= 10 && M.HasBite == 0)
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
			if(M.Clonelevel >= 13 && M.HasPursuit == 0)
				M.HasPursuit = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Pursuit. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Pursuit?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Pursuit","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Pursuit!","Attacks")
								M.HasAtk1 = "Pursuit"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 40
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Pursuit!","Attacks")
								M.HasAtk2 = "Pursuit"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 40
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Pursuit!","Attacks")
								M.HasAtk3 = "Pursuit"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 40
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Pursuit!","Attacks")
								M.HasAtk4 = "Pursuit"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 40
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk4 = "Pursuit"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 40
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk3 = "Pursuit"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 40
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk2 = "Pursuit"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 40
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 16 && M.HasHyperFang == 0)
				M.HasHyperFang = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Hyper Fang. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Hyper Fang?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Hyper Fang","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Hyper Fang!","Attacks")
								M.HasAtk1 = "Hyper Fang"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 80
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Hyper Fang!","Attacks")
								M.HasAtk2 = "Hyper Fang"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 80
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Hyper Fang!","Attacks")
								M.HasAtk3 = "Hyper Fang"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 80
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Hyper Fang!","Attacks")
								M.HasAtk4 = "Hyper Fang"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 80
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Hyper Fang!","Attacks")
					M.HasAtk4 = "Hyper Fang"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 80
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Hyper Fang!","Attacks")
					M.HasAtk3 = "Hyper Fang"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 80
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Hyper Fang!","Attacks")
					M.HasAtk2 = "Hyper Fang"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 80
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
			if(M.Clonelevel >= 19 && M.HasSuckerPunch == 0)
				M.HasSuckerPunch = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Sucker Punch. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Sucker Punch?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Sucker Punch","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Sucker Punch!","Attacks")
								M.HasAtk1 = "Sucker Punch"
								M.PPAtk1Used = 5
								M.PPAtk1Const = 5
								M.Atk1Pwr = 80
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Sucker Punch!","Attacks")
								M.HasAtk2 = "Sucker Punch"
								M.PPAtk2Used = 5
								M.PPAtk2Const = 5
								M.Atk2Pwr = 80
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Sucker Punch!","Attacks")
								M.HasAtk3 = "Sucker Punch"
								M.PPAtk3Used = 5
								M.PPAtk3Const = 5
								M.Atk3Pwr = 80
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Sucker Punch!","Attacks")
								M.HasAtk4 = "Sucker Punch"
								M.PPAtk4Used = 5
								M.PPAtk4Const = 5
								M.Atk4Pwr = 80
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Sucker Punch!","Attacks")
					M.HasAtk4 = "Sucker Punch"
					M.PPAtk4Used = 5
					M.PPAtk4Const = 5
					M.Atk4Pwr = 80
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Sucker Punch!","Attacks")
					M.HasAtk3 = "Sucker Punch"
					M.PPAtk3Used = 5
					M.PPAtk3Const = 5
					M.Atk3Pwr = 80
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Sucker Punch!","Attacks")
					M.HasAtk2 = "Sucker Punch"
					M.PPAtk2Used = 5
					M.PPAtk2Const = 5
					M.Atk2Pwr = 80
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
		if(M.PkmIis == "Raticate")
			if(M.Clonelevel >= 24 && M.HasCrunch == 0)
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
			if(M.Clonelevel >= 29 && M.HasAssurance == 0)
				M.HasAssurance = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Assurance. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Assurance?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Assurance","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Assurance!","Attacks")
								M.HasAtk1 = "Assurance"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 50
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Assurance!","Attacks")
								M.HasAtk2 = "Assurance"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 50
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Assurance!","Attacks")
								M.HasAtk3 = "Assurance"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 50
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Assurance!","Attacks")
								M.HasAtk4 = "Assurance"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 50
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk4 = "Assurance"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 50
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk3 = "Assurance"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 50
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk2 = "Assurance"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 50
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 16 && M.HasSuperFang == 0)
				M.HasSuperFang = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Super Fang. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Super Fang?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Super Fang","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Super Fang!","Attacks")
								M.HasAtk1 = "Super Fang"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 90
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Super Fang!","Attacks")
								M.HasAtk2 = "Super Fang"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 90
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Super Fang!","Attacks")
								M.HasAtk3 = "Super Fang"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 90
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Hyper Fang!","Attacks")
								M.HasAtk4 = "Hyper Fang"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 80
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Super Fang!","Attacks")
					M.HasAtk4 = "Super Fang"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 90
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Super Fang!","Attacks")
					M.HasAtk3 = "Super Fang"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 90
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Super Fang!","Attacks")
					M.HasAtk2 = "Super Fang"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 90
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
			if(M.Clonelevel >= 39 && M.HasDoubleEdge == 0)
				M.HasDoubleEdge = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Double-edge. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Double-edge?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Double-edge","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Double-edge","Attacks")
								M.HasAtk1 = "Double-edge"
								M.PPAtk1Used = 15
								M.PPAtk1Const = 15
								M.Atk1Pwr = 120
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1
								M.Atk1Special = "HPloss"

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Double-edge!","Attacks")
								M.HasAtk2 = "Double-edge"
								M.PPAtk2Used = 15
								M.PPAtk2Const = 15
								M.Atk2Pwr = 120
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1
								M.Atk2Special = "HPloss"

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Double-edge!","Attacks")
								M.HasAtk3 = "Double-edge"
								M.PPAtk3Used = 15
								M.PPAtk3Const = 15
								M.Atk3Pwr = 120
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1
								M.Atk3Special = "HPloss"

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Double-edge!","Attacks")
								M.HasAtk4 = "Double-edge"
								M.PPAtk4Used = 15
								M.PPAtk4Const = 15
								M.Atk4Pwr = 120
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								M.Atk4Special = "HPloss"

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Double-edge!","Attacks")
					M.HasAtk4 = "Double-edge"
					M.PPAtk4Used = 15
					M.PPAtk4Const = 15
					M.Atk4Pwr = 120
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1
					M.Atk4Special = "HPloss"

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Double-edge!","Attacks")
					M.HasAtk3 = "Double-edge"
					M.PPAtk3Used = 15
					M.PPAtk3Const = 15
					M.Atk3Pwr = 120
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1
					M.Atk3Special = "HPloss"

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Double-edge!","Attacks")
					M.HasAtk2 = "Double-edge"
					M.PPAtk2Used = 15
					M.PPAtk2Const = 15
					M.Atk2Pwr = 120
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
					M.Atk2Special = "HPloss"

					return


		if(M.PkmIis == "Spearow")
			if(M.Clonelevel >= 9 && M.HasFuryAttack == 0)
				M.HasFuryAttack = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Fury Attack. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Fury Attack?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Furry Attack","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Fury Attack!","Attacks")
								M.HasAtk1 = "Fury Attack"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 15
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Fury Attack!","Attacks")
								M.HasAtk2 = "Fury Attack"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 15
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Fury Attack!","Attacks")
								M.HasAtk3 = "Furry Attack"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 15
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Fury Attack!","Attacks")
								M.HasAtk4 = "Furry Attack"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 15
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Fury Attack!","Attacks")
					M.HasAtk4 = "Fury Attack"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 15
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Fury Attack!","Attacks")
					M.HasAtk3 = "Fury Attack"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 15
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Fury Attack!","Attacks")
					M.HasAtk2 = "Fury Attack"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 15
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
			if(M.Clonelevel >= 13 && M.HasPursuit == 0)
				M.HasPursuit = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Pursuit. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Pursuit?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Pursuit","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Pursuit!","Attacks")
								M.HasAtk1 = "Pursuit"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 40
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Pursuit!","Attacks")
								M.HasAtk2 = "Pursuit"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 40
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Pursuit!","Attacks")
								M.HasAtk3 = "Pursuit"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 40
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Pursuit!","Attacks")
								M.HasAtk4 = "Pursuit"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 40
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk4 = "Pursuit"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 40
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk3 = "Pursuit"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 40
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Pursuit!","Attacks")
					M.HasAtk2 = "Pursuit"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 40
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 17 && M.HasAerialAce == 0)
				M.HasAerialAce = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Aerial Ace. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Aerial Ace?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Aerial Ace","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Aerial Ace!","Attacks")
								M.HasAtk1 = "Aerial Ace"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 60
								M.Atk1Typ = "Flying"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Aerial Ace!","Attacks")
								M.HasAtk2 = "Aerial Ace"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 60
								M.Atk2Typ = "Flying"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Aerial Ace!","Attacks")
								M.HasAtk3 = "Aerial Ace"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 60
								M.Atk3Typ = "Flying"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Aerial Ace!","Attacks")
								M.HasAtk4 = "Aerial Ace"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 60
								M.Atk4Typ = "Flying"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Aerial Ace!","Attacks")
					M.HasAtk4 = "Aerial Ace"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 60
					M.Atk4Typ = "Flying"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Aerial Ace!","Attacks")
					M.HasAtk3 = "Aerial Ace"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 60
					M.Atk3Typ = "Flying"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Aerial Ace!","Attacks")
					M.HasAtk2 = "Aerial Ace"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 60
					M.Atk2Typ = "Flying"
					M.Atk2hurt = 1
					return
		if(M.PkmIis == "Fearow")
			if(M.Clonelevel >= 30 && M.HasAssurance == 0)
				M.HasAssurance = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Assurance. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Assurance?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Assurance","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Assurance!","Attacks")
								M.HasAtk1 = "Assurance"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 50
								M.Atk1Typ = "Dark"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Assurance!","Attacks")
								M.HasAtk2 = "Assurance"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 50
								M.Atk2Typ = "Dark"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Assurance!","Attacks")
								M.HasAtk3 = "Assurance"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 50
								M.Atk3Typ = "Dark"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Assurance!","Attacks")
								M.HasAtk4 = "Assurance"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 50
								M.Atk4Typ = "Dark"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk4 = "Assurance"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 50
					M.Atk4Typ = "Dark"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk3 = "Assurance"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 50
					M.Atk3Typ = "Dark"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Assurance!","Attacks")
					M.HasAtk2 = "Assurance"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 50
					M.Atk2Typ = "Dark"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 47 && M.HasDrillPeck == 0)
				M.HasDrillPeck = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Drill Peck. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Drill Peck?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Drill Peck","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Drill Peck!","Attacks")
								M.HasAtk1 = "Drill Peck"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 80
								M.Atk1Typ = "Flying"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Drill Peck!","Attacks")
								M.HasAtk2 = "Drill Peck"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 80
								M.Atk2Typ = "Flying"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Drill Peck!","Attacks")
								M.HasAtk3 = "Drill Peck"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 80
								M.Atk3Typ = "Flying"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Drill Peck!","Attacks")
								M.HasAtk4 = "Drill Peck"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 80
								M.Atk4Typ = "Flying"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Drill Peck!","Attacks")
					M.HasAtk4 = "Drill Peck"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 80
					M.Atk4Typ = "Flying"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Drill Peck!","Attacks")
					M.HasAtk3 = "Drill Peck"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 80
					M.Atk3Typ = "Flying"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Drill Peck!","Attacks")
					M.HasAtk2 = "Drill Peck"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 80
					M.Atk2Typ = "Flying"
					M.Atk2hurt = 1
			else

				return
		if(M.PkmIis == "Ekans")
			if(M.Clonelevel >= 9 && M.HasBite == 0)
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
			if(M.Clonelevel >= 20 && M.HasAcid == 0)
				M.HasAcid = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Acid. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Acid?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Acid","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Acid!","Attacks")
								M.HasAtk1 = "Acid"
								M.PPAtk1Used = 30
								M.PPAtk1Const = 30
								M.Atk1Pwr = 40
								M.Atk1Typ = "Poison"
								M.Atk1Special = "Poison"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Acid!","Attacks")
								M.HasAtk2 = "Acid"
								M.PPAtk2Used = 30
								M.PPAtk2Const = 30
								M.Atk2Pwr = 40
								M.Atk2Typ = "Poison"
								M.Atk2Special = "Poison"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Acid!","Attacks")
								M.HasAtk3 = "Acid"
								M.PPAtk3Used = 30
								M.PPAtk3Const = 30
								M.Atk3Pwr = 40
								M.Atk3Typ = "Poison"
								M.Atk3Special = "Poison"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Acid!","Attacks")
								M.HasAtk4 = "Acid"
								M.PPAtk4Used = 30
								M.PPAtk4Const = 30
								M.Atk4Pwr = 40
								M.Atk4Typ = "Poison"
								M.Atk4Special = "Poison"
								M.Atk4hurt = 1

								return
			else

				return

		if(M.PkmIis == "Arbok")
			if(M.Clonelevel >= 23 && M.HasCrunch == 0)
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
			if(M.Clonelevel >= 34 && M.HasMudBomb == 0)
				M.HasMudBomb = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Mud Bomb. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Mud Bomb?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Mud Bomb","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Mud Bomb!","Attacks")
								M.HasAtk1 = "Mud Bomb"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 65
								M.Atk1Typ = "Ground"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Mud Bomb!","Attacks")
								M.HasAtk2 = "Mud Bomb"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 65
								M.Atk2Typ = "Ground"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Mud Bomb!","Attacks")
								M.HasAtk3 = "Mud Bomb"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 65
								M.Atk3Typ = "Ground"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Mud Bomb!","Attacks")
								M.HasAtk4 = "Crunch"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 65
								M.Atk4Typ = "Ground"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Mud Bomb!","Attacks")
					M.HasAtk4 = "Mud Bomb"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 65
					M.Atk4Typ = "Ground"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Mud Bomb!","Attacks")
					M.HasAtk3 = "Mud Bomb"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 65
					M.Atk3Typ = "Ground"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Mud Bomb!","Attacks")
					M.HasAtk2 = "Mud Bomb"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 65
					M.Atk2Typ = "Ground"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 56 && M.HasGunkShot == 0)
				M.HasGunkShot = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Gunk Shot. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Gunk Shot?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Gunk Shot","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Gunk Shot!","Attacks")
								M.HasAtk1 = "Gunk Shot"
								M.PPAtk1Used = 5
								M.PPAtk1Const = 5
								M.Atk1Pwr = 120
								M.Atk1Typ = "Poison"
								M.Atk1Special = "Poison"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Gunk Shot!","Attacks")
								M.HasAtk2 = "Gunk Shot"
								M.PPAtk2Used = 5
								M.PPAtk2Const = 5
								M.Atk2Pwr = 120
								M.Atk2Typ = "Poison"
								M.Atk2Special = "Poison"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Gunk Shot!","Attacks")
								M.HasAtk3 = "Gunk Shot"
								M.PPAtk3Used = 5
								M.PPAtk3Const = 5
								M.Atk3Pwr = 120
								M.Atk3Typ = "Poison"
								M.Atk3Special = "Poison"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Gunk Shot!","Attacks")
								M.HasAtk4 = "Gunk Shot"
								M.PPAtk4Used = 5
								M.PPAtk4Const = 5
								M.Atk4Pwr = 120
								M.Atk4Typ = "Poison"
								M.Atk4Special = "Poison"
								M.Atk4hurt = 1

								return
			else

				return
		if(M.PkmIis == "Pikachu")
			if(M.Clonelevel >= 13 && M.HasQuickAttack == 0)
				M.HasQuickAttack = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Quick Attack. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Quick Attack?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Quick Attack","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Quick Attack!","Attacks")
								M.HasAtk1 = "Quick Attack"
								M.PPAtk1Used = 30
								M.PPAtk1Const = 30
								M.Atk1Pwr = 40
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Quick Attack!","Attacks")
								M.HasAtk2 = "Quick Attack"
								M.PPAtk2Used = 30
								M.PPAtk2Const = 30
								M.Atk2Pwr = 40
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Quick Attack!","Attacks")
								M.HasAtk3 = "Quick Attack"
								M.PPAtk3Used = 30
								M.PPAtk3Const = 30
								M.Atk3Pwr = 40
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Quick Attack!","Attacks")
								M.HasAtk4 = "Quick Attack"
								M.PPAtk4Used = 30
								M.PPAtk4Const = 30
								M.Atk4Pwr = 40
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk4 = "Quick Attack"
					M.PPAtk4Used = 30
					M.PPAtk4Const = 30
					M.Atk4Pwr = 40
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk3 = "Quick Attack"
					M.PPAtk3Used = 30
					M.PPAtk3Const = 30
					M.Atk3Pwr = 40
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Quick Attack!","Attacks")
					M.HasAtk2 = "Quick Attack"
					M.PPAtk2Used = 30
					M.PPAtk2Const = 30
					M.Atk2Pwr = 40
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
					return
		if(M.Clonelevel >= 21 && M.HasSlam == 0)
			M.HasSlam = 1
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
				switch(alert("[M.PkmIis] is trying to learn Slam. Replace it with another attack?","Attacks","Yes","No"))
					if("Yes")
						Learn
						var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
						if(deleting == "Cancel")
							switch(alert("Give up learning Slam?", "Attacks", "Yes","No"))
								if("Yes")
									alert("[M.PkmIis] didnt learn Slam","Attacks")
									return
								if("No")
									goto Learn
						if(deleting == "[M.HasAtk1]")
							alert("[M.PkmIis] forgot [M.HasAtk1] and learned Slam!","Attacks")
							M.HasAtk1 = "Slam"
							M.PPAtk1Used = 20
							M.PPAtk1Const = 20
							M.Atk1Pwr = 80
							M.Atk1Typ = "Normal"
							M.Atk1hurt = 1

							return
						if(deleting == "[M.HasAtk2]")
							alert("[M.PkmIis] forgot [M.HasAtk2] and learned Slam!","Attacks")
							M.HasAtk2 = "Slam"
							M.PPAtk2Used = 20
							M.PPAtk2Const = 20
							M.Atk2Pwr = 80
							M.Atk2Typ = "Normal"
							M.Atk2hurt = 1

							return
						if(deleting == "[M.HasAtk3]")
							alert("[M.PkmIis] forgot [M.HasAtk3] and learned Slam!","Attacks")
							M.HasAtk3 = "Slam"
							M.PPAtk3Used = 20
							M.PPAtk3Const = 20
							M.Atk3Pwr = 80
							M.Atk3Typ = "Normal"
							M.Atk3hurt = 1

							return
						if(deleting == "[M.HasAtk4]")
							alert("[M.PkmIis] forgot [M.HasAtk4] and learned Slam!","Attacks")
							M.HasAtk4 = "Slam"
							M.PPAtk4Used = 20
							M.PPAtk4Const = 20
							M.Atk4Pwr = 80
							M.Atk4Typ = "Normal"
							M.Atk4hurt = 1
							return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Slam!","Attacks")
					M.HasAtk4 = "Slam"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 80
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Slam!","Attacks")
					M.HasAtk3 = "Slam"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 80
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Slam!","Attacks")
					M.HasAtk2 = "Slam"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 80
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
					return
		if(M.Clonelevel >= 26 && M.HasThunderbolt == 0)
			M.HasThunderbolt = 1
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
				switch(alert("[M.PkmIis] is trying to learn Thunderbolt. Replace it with another attack?","Attacks","Yes","No"))
					if("Yes")
						Learn
						var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
						if(deleting == "Cancel")
							switch(alert("Give up learning Thunderbolt?", "Attacks", "Yes","No"))
								if("Yes")
									alert("[M.PkmIis] didnt learn Thunderbolt","Attacks")

									return
								if("No")
									goto Learn
						if(deleting == "[M.HasAtk1]")
							alert("[M.PkmIis] forgot [M.HasAtk1] and learned Thunderbolt!","Attacks")
							M.HasAtk1 = "Thunderbolt"
							M.PPAtk1Used = 15
							M.PPAtk1Const = 15
							M.Atk1Pwr = 95
							M.Atk1Typ = "Electr"
							M.Atk1hurt = 1

							return
						if(deleting == "[M.HasAtk2]")
							alert("[M.PkmIis] forgot [M.HasAtk2] and learned Thunderbolt!","Attacks")
							M.HasAtk2 = "Thunderbolt"
							M.PPAtk2Used = 15
							M.PPAtk2Const = 15
							M.Atk2Pwr = 95
							M.Atk2Typ = "Electr"
							M.Atk2hurt = 1

							return
						if(deleting == "[M.HasAtk3]")
							alert("[M.PkmIis] forgot [M.HasAtk3] and learned Thunderbolt!","Attacks")
							M.HasAtk3 = "Thunderbolt"
							M.PPAtk3Used = 15
							M.PPAtk3Const = 15
							M.Atk3Pwr = 95
							M.Atk3Typ = "Electr"
							M.Atk3hurt = 1

							return
						if(deleting == "[M.HasAtk4]")
							alert("[M.PkmIis] forgot [M.HasAtk4] and learned Thunderbolt!","Attacks")
							M.HasAtk4 = "Thunderbolt"
							M.PPAtk4Used = 15
							M.PPAtk4Const = 15
							M.Atk4Pwr = 95
							M.Atk4Typ = "Electr"
							M.Atk4hurt = 1
							return
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
				alert("[M.PkmIis] learned Thunderbolt!","Attacks")
				M.HasAtk4 = "Thunderbolt"
				M.PPAtk4Used = 15
				M.PPAtk4Const = 15
				M.Atk4Pwr = 95
				M.Atk4Typ = "Electr"
				M.Atk4hurt = 1

				return
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
				alert("[M.PkmIis] learned Thunderbolt!","Attacks")
				M.HasAtk3 = "Thunderbolt"
				M.PPAtk3Used = 15
				M.PPAtk3Const = 15
				M.Atk3Pwr = 95
				M.Atk3Typ = "Electr"
				M.Atk3hurt = 1

				return
			if(M.HasAtk1 && M.HasAtk2 == 0)
				alert("[M.PkmIis] learned Thunderbolt!","Attacks")
				M.HasAtk2 = "Thunderbolt"
				M.PPAtk2Used = 15
				M.PPAtk2Const = 15
				M.Atk2Pwr = 95
				M.Atk2Typ = "Electr"
				M.Atk2hurt = 1
				return
		if(M.Clonelevel >= 29 && M.HasFeint == 0)
			M.HasFeint = 1
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
				switch(alert("[M.PkmIis] is trying to learn Feint. Replace it with another attack?","Attacks","Yes","No"))
					if("Yes")
						Learn
						var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
						if(deleting == "Cancel")
							switch(alert("Give up learning Feint?", "Attacks", "Yes","No"))
								if("Yes")
									alert("[M.PkmIis] didnt learn Feint","Attacks")
									return
								if("No")
									goto Learn
						if(deleting == "[M.HasAtk1]")
							alert("[M.PkmIis] forgot [M.HasAtk1] and learned Feint!","Attacks")
							M.HasAtk1 = "Feint"
							M.PPAtk1Used = 10
							M.PPAtk1Const = 10
							M.Atk1Pwr = 50
							M.Atk1Typ = "Normal"
							M.Atk1hurt = 1

							return
						if(deleting == "[M.HasAtk2]")
							alert("[M.PkmIis] forgot [M.HasAtk2] and learned Feint!","Attacks")
							M.HasAtk2 = "Feint"
							M.PPAtk2Used = 10
							M.PPAtk2Const = 10
							M.Atk2Pwr = 50
							M.Atk2Typ = "Normal"
							M.Atk2hurt = 1

							return
						if(deleting == "[M.HasAtk3]")
							alert("[M.PkmIis] forgot [M.HasAtk3] and learned Feint!","Attacks")
							M.HasAtk3 = "Feint"
							M.PPAtk3Used = 10
							M.PPAtk3Const = 10
							M.Atk3Pwr = 50
							M.Atk3Typ = "Normal"
							M.Atk3hurt = 1

							return
						if(deleting == "[M.HasAtk4]")
							alert("[M.PkmIis] forgot [M.HasAtk4] and learned Feint!","Attacks")
							M.HasAtk4 = "Feint"
							M.PPAtk4Used = 10
							M.PPAtk4Const = 10
							M.Atk4Pwr = 50
							M.Atk4Typ = "Normal"
							M.Atk4hurt = 1
							return
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
				alert("[M.PkmIis] learned Feint!","Attacks")
				M.HasAtk4 = "Feint"
				M.PPAtk4Used = 10
				M.PPAtk4Const = 10
				M.Atk4Pwr = 50
				M.Atk4Typ = "Normal"
				M.Atk4hurt = 1

				return
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
				alert("[M.PkmIis] learned Feint!","Attacks")
				M.HasAtk3 = "Feint"
				M.PPAtk3Used = 10
				M.PPAtk3Const = 10
				M.Atk3Pwr = 50
				M.Atk3Typ = "Normal"
				M.Atk3hurt = 1

				return
			if(M.HasAtk1 && M.HasAtk2 == 0)
				alert("[M.PkmIis] learned Feint!","Attacks")
				M.HasAtk2 = "Feint"
				M.PPAtk2Used = 10
				M.PPAtk2Const = 10
				M.Atk2Pwr = 50
				M.Atk2Typ = "Normal"
				M.Atk2hurt = 1
				return
		if(M.Clonelevel >= 37 && M.HasDischarge == 0)
			M.HasDischarge = 1
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
				switch(alert("[M.PkmIis] is trying to learn Discharge. Replace it with another attack?","Attacks","Yes","No"))
					if("Yes")
						Learn
						var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
						if(deleting == "Cancel")
							switch(alert("Give up learning Discharge?", "Attacks", "Yes","No"))
								if("Yes")
									alert("[M.PkmIis] didnt learn Discharge","Attacks")
									return
								if("No")
									goto Learn
						if(deleting == "[M.HasAtk1]")
							alert("[M.PkmIis] forgot [M.HasAtk1] and learned Discharge!","Attacks")
							M.HasAtk1 = "Discharge"
							M.PPAtk1Used = 15
							M.PPAtk1Const = 15
							M.Atk1Pwr = 80
							M.Atk1Typ = "Electr"
							M.Atk1hurt = 1

							return
						if(deleting == "[M.HasAtk2]")
							alert("[M.PkmIis] forgot [M.HasAtk2] and learned Discharge!","Attacks")
							M.HasAtk2 = "Discharge"
							M.PPAtk2Used = 15
							M.PPAtk2Const = 15
							M.Atk2Pwr = 80
							M.Atk2Typ = "Electr"
							M.Atk2hurt = 1

							return
						if(deleting == "[M.HasAtk3]")
							alert("[M.PkmIis] forgot [M.HasAtk3] and learned Discharge!","Attacks")
							M.HasAtk3 = "Discharge"
							M.PPAtk3Used = 15
							M.PPAtk3Const = 15
							M.Atk3Pwr = 80
							M.Atk3Typ = "Electr"
							M.Atk3hurt = 1

							return
						if(deleting == "[M.HasAtk4]")
							alert("[M.PkmIis] forgot [M.HasAtk4] and learned Discharge!","Attacks")
							M.HasAtk4 = "Discharge"
							M.PPAtk4Used = 15
							M.PPAtk4Const = 15
							M.Atk4Pwr = 80
							M.Atk4Typ = "Electr"
							M.Atk4hurt = 1
							return
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
				alert("[M.PkmIis] learned Discharge!","Attacks")
				M.HasAtk4 = "Discharge"
				M.PPAtk4Used = 15
				M.PPAtk4Const = 15
				M.Atk4Pwr = 80
				M.Atk4Typ = "Electr"
				M.Atk4hurt = 1

				return
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
				alert("[M.PkmIis] learned Discharge!","Attacks")
				M.HasAtk3 = "Discharge"
				M.PPAtk3Used = 15
				M.PPAtk3Const = 15
				M.Atk3Pwr = 80
				M.Atk3Typ = "Electr"
				M.Atk3hurt = 1

				return
			if(M.HasAtk1 && M.HasAtk2 == 0)
				alert("[M.PkmIis] learned Discharge!","Attacks")
				M.HasAtk2 = "Discharge"
				M.PPAtk2Used = 15
				M.PPAtk2Const = 15
				M.Atk2Pwr = 80
				M.Atk2Typ = "Electr"
				M.Atk2hurt = 1
				return
		if(M.Clonelevel >= 45 && M.HasThunder == 0)
			M.HasThunder = 1
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
				switch(alert("[M.PkmIis] is trying to learn Thunder. Replace it with another attack?","Attacks","Yes","No"))
					if("Yes")
						Learn
						var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
						if(deleting == "Cancel")
							switch(alert("Give up learning Thunder?", "Attacks", "Yes","No"))
								if("Yes")
									alert("[M.PkmIis] didnt learn Thunder","Attacks")

									return
								if("No")
									goto Learn
						if(deleting == "[M.HasAtk1]")
							alert("[M.PkmIis] forgot [M.HasAtk1] and learned Thunder!","Attacks")
							M.HasAtk1 = "Thunder"
							M.PPAtk1Used = 10
							M.PPAtk1Const = 10
							M.Atk1Pwr = 120
							M.Atk1Typ = "Electr"
							M.Atk1hurt = 1

							return
						if(deleting == "[M.HasAtk2]")
							alert("[M.PkmIis] forgot [M.HasAtk2] and learned Thunder!","Attacks")
							M.HasAtk2 = "Discharge"
							M.PPAtk2Used = 10
							M.PPAtk2Const = 10
							M.Atk2Pwr = 120
							M.Atk2Typ = "Electr"
							M.Atk2hurt = 1

							return
						if(deleting == "[M.HasAtk3]")
							alert("[M.PkmIis] forgot [M.HasAtk3] and learned Thunder!","Attacks")
							M.HasAtk3 = "Discharge"
							M.PPAtk3Used = 10
							M.PPAtk3Const = 10
							M.Atk3Pwr = 120
							M.Atk3Typ = "Electr"
							M.Atk3hurt = 1

							return
						if(deleting == "[M.HasAtk4]")
							alert("[M.PkmIis] forgot [M.HasAtk4] and learned Thunder!","Attacks")
							M.HasAtk4 = "Thunder"
							M.PPAtk4Used = 10
							M.PPAtk4Const = 10
							M.Atk4Pwr = 120
							M.Atk4Typ = "Electr"
							M.Atk4hurt = 1
							return
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
				alert("[M.PkmIis] learned Thunder!","Attacks")
				M.HasAtk4 = "Thunder"
				M.PPAtk4Used = 10
				M.PPAtk4Const = 10
				M.Atk4Pwr = 120
				M.Atk4Typ = "Electr"
				M.Atk4hurt = 1

				return
			if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
				alert("[M.PkmIis] learned Thunder!","Attacks")
				M.HasAtk3 = "Thunder"
				M.PPAtk3Used = 10
				M.PPAtk3Const = 10
				M.Atk3Pwr = 120
				M.Atk3Typ = "Electr"
				M.Atk3hurt = 1

				return
			if(M.HasAtk1 && M.HasAtk2 == 0)
				alert("[M.PkmIis] learned Thunder!","Attacks")
				M.HasAtk2 = "thunder"
				M.PPAtk2Used = 10
				M.PPAtk2Const = 10
				M.Atk2Pwr = 120
				M.Atk2Typ = "Electr"
				M.Atk2hurt = 1
				return
		if(M.PkmIis == "Sandshrew")
			if(M.Clonelevel >= 13 && M.HasRapidSpin == 0)
				M.HasRapidSpin = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Rapid Spin. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Rapid Spin?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Rapid Spin","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Rapid Spin!","Attacks")
								M.HasAtk1 = "Rapid Spin"
								M.PPAtk1Used = 40
								M.PPAtk1Const = 40
								M.Atk1Pwr = 20
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Rapid Spin!","Attacks")
								M.HasAtk2 = "Rapid Spin"
								M.PPAtk2Used = 40
								M.PPAtk2Const = 40
								M.Atk2Pwr = 20
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Rapid Spin!","Attacks")
								M.HasAtk3 = "Rapid Spin"
								M.PPAtk3Used = 40
								M.PPAtk3Const = 40
								M.Atk3Pwr = 20
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Rapid Spin!","Attacks")
								M.HasAtk4 = "Rapid Spin"
								M.PPAtk4Used = 40
								M.PPAtk4Const = 40
								M.Atk4Pwr = 20
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Rapid Spin!","Attacks")
					M.HasAtk4 = "Rapid Spin"
					M.PPAtk4Used = 40
					M.PPAtk4Const = 40
					M.Atk4Pwr = 20
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Rapid Spin!","Attacks")
					M.HasAtk3 = "Rapid Spin"
					M.PPAtk3Used = 40
					M.PPAtk3Const = 40
					M.Atk3Pwr = 20
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Rapid Spin!","Attacks")
					M.HasAtk2 = "Rapid Spin"
					M.PPAtk2Used = 40
					M.PPAtk2Const = 40
					M.Atk2Pwr = 20
					M.Atk2Typ = "Noraml"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 15 && M.HasSwift == 0)
				M.HasSwift = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Swift. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Swift?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Swift","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Swift!","Attacks")
								M.HasAtk1 = "Swift"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 60
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Swift!","Attacks")
								M.HasAtk2 = "Swift"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 60
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Swift!","Attacks")
								M.HasAtk3 = "Swift"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 60
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Swift!","Attacks")
								M.HasAtk4 = "Swift"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 60
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Swift!","Attacks")
					M.HasAtk4 = "Swift"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 60
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Swift!","Attacks")
					M.HasAtk3 = "Swift"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 60
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Swift!","Attacks")
					M.HasAtk2 = "Swift"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 60
					M.Atk2Typ = "Noraml"
					M.Atk2hurt = 1

					return
			if(M.Clonelevel >= 19 && M.HasFurySwipes == 0)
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
			if(M.Clonelevel >= 21 && M.HasRollout == 0)
				M.HasRollout = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Rollout. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Rollout?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Rollout","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Rollout!","Attacks")
								M.HasAtk1 = "Rollout"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 30
								M.Atk1Typ = "Rock"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Rollout!","Attacks")
								M.HasAtk2 = "Rollout"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 30
								M.Atk2Typ = "Rock"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Rollout!","Attacks")
								M.HasAtk3 = "Rollout"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 30
								M.Atk3Typ = "Rock"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Rollout!","Attacks")
								M.HasAtk4 = "Rollout"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 30
								M.Atk4Typ = "Rock"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Rollout!","Attacks")
					M.HasAtk4 = "Rollout"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 30
					M.Atk4Typ = "Rock"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Rollout!","Attacks")
					M.HasAtk3 = "Rollout"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 30
					M.Atk3Typ = "Rock"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Rollout!","Attacks")
					M.HasAtk2 = "Rollout"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 30
					M.Atk2Typ = "Rock"
					M.Atk2hurt = 1
					return
			else
				return
		if(M.PkmIis == "Sandslash")
			if(M.Clonelevel >= 23 && M.HasCrushClaw == 0)
				M.HasCrushClaw = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Crush Claw. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Give up learning Crush Claw?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Crush Claw","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Crush Claw!","Attacks")
								M.HasAtk1 = "Crush Claw"
								M.PPAtk1Used = 10
								M.PPAtk1Const = 10
								M.Atk1Pwr = 75
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Crush Claw!","Attacks")
								M.HasAtk2 = "Crush Claw"
								M.PPAtk2Used = 10
								M.PPAtk2Const = 10
								M.Atk2Pwr = 75
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Crush Claw!","Attacks")
								M.HasAtk3 = "Crush Claw"
								M.PPAtk3Used = 10
								M.PPAtk3Const = 10
								M.Atk3Pwr = 75
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Crush Claw!","Attacks")
								M.HasAtk4 = "Crush Claw"
								M.PPAtk4Used = 10
								M.PPAtk4Const = 10
								M.Atk4Pwr = 75
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1
								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Crush Claw!","Attacks")
					M.HasAtk4 = "Crush Claw"
					M.PPAtk4Used = 10
					M.PPAtk4Const = 10
					M.Atk4Pwr = 75
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Crush Claw!","Attacks")
					M.HasAtk3 = "Crush Claw"
					M.PPAtk3Used = 10
					M.PPAtk3Const = 10
					M.Atk3Pwr = 75
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Crush Claw!","Attacks")
					M.HasAtk2 = "Crush Claw"
					M.PPAtk2Used = 10
					M.PPAtk2Const = 10
					M.Atk2Pwr = 75
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1
					return

			if(M.Clonelevel >= 23 && M.HasSlash== 0)
				M.HasSlash = 1
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4)
					switch(alert("[M.PkmIis] is trying to learn Slash. Replace it with another attack?","Attacks","Yes","No"))
						if("Yes")
							Learn
							var/deleting = input ("Replace witch attack?","Attacks") in list ("[M.HasAtk1]","[M.HasAtk2]","[M.HasAtk3]","[M.HasAtk4]","Cancel")
							if(deleting == "Cancel")
								switch(alert("Gve up learning Slash?", "Attacks", "Yes","No"))
									if("Yes")
										alert("[M.PkmIis] didnt learn Slash","Attacks")

										return
									if("No")
										goto Learn
							if(deleting == "[M.HasAtk1]")
								alert("[M.PkmIis] forgot [M.HasAtk1] and learned Slash!","Attacks")
								M.HasAtk1 = "Slash"
								M.PPAtk1Used = 20
								M.PPAtk1Const = 20
								M.Atk1Pwr = 70
								M.Atk1Typ = "Normal"
								M.Atk1hurt = 1

								return
							if(deleting == "[M.HasAtk2]")
								alert("[M.PkmIis] forgot [M.HasAtk2] and learned Slash!","Attacks")
								M.HasAtk2 = "Slash"
								M.PPAtk2Used = 20
								M.PPAtk2Const = 20
								M.Atk2Pwr = 70
								M.Atk2Typ = "Normal"
								M.Atk2hurt = 1

								return
							if(deleting == "[M.HasAtk3]")
								alert("[M.PkmIis] forgot [M.HasAtk3] and learned Slash!","Attacks")
								M.HasAtk3 = "Slash"
								M.PPAtk3Used = 20
								M.PPAtk3Const = 20
								M.Atk3Pwr = 70
								M.Atk3Typ = "Normal"
								M.Atk3hurt = 1

								return
							if(deleting == "[M.HasAtk4]")
								alert("[M.PkmIis] forgot [M.HasAtk4] and learned Slash!","Attacks")
								M.HasAtk4 = "Slash"
								M.PPAtk4Used = 20
								M.PPAtk4Const = 20
								M.Atk4Pwr = 70
								M.Atk4Typ = "Normal"
								M.Atk4hurt = 1

								return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 && M.HasAtk4 == 0)
					alert("[M.PkmIis] learned Slash!","Attacks")
					M.HasAtk4 = "Slash"
					M.PPAtk4Used = 20
					M.PPAtk4Const = 20
					M.Atk4Pwr = 70
					M.Atk4Typ = "Normal"
					M.Atk4hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 && M.HasAtk3 == 0)
					alert("[M.PkmIis] learned Slash!","Attacks")
					M.HasAtk3 = "Slash"
					M.PPAtk3Used = 20
					M.PPAtk3Const = 20
					M.Atk3Pwr = 70
					M.Atk3Typ = "Normal"
					M.Atk3hurt = 1

					return
				if(M.HasAtk1 && M.HasAtk2 == 0)
					alert("[M.PkmIis] learned Slash!","Attacks")
					M.HasAtk2 = "Slash"
					M.PPAtk2Used = 20
					M.PPAtk2Const = 20
					M.Atk2Pwr = 70
					M.Atk2Typ = "Normal"
					M.Atk2hurt = 1

					return
			else
				return




		else

			return