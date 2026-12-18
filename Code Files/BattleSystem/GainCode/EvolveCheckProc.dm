
mob/proc
	EvolveCheck2(mob/M)
		if(M.PkmIis == "Bulbasaur" && M.Clonelevel >= 16)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Ivysaur!"
			src.some1Evolved = 1
			M.icon_state = "ivy"
			M.BtlSceneMe = "Ivy"
			M.PkmIis = "Ivysaur"
			M.name = "Ivysaur ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneIam == M && src.CloneATM == 1)
				src.icon_state = "ivy"

			//Set correct Base Stats
			M.HpBase = 60
			M.AtkBase = 62
			M.DefBase = 63
			M.SpAtkBase = 80
			M.SpDefBase = 80
			M.SpdBase = 60

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 1
			M.SpDefEP = 1
			M.SpdEP = 0
			M.HpEP = 0

		if(M.PkmIis == "Ivysaur" && M.Clonelevel >= 32)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Venusaur!"
			M.icon_state = "Venasaur"
			M.BtlSceneMe = "Venu"
			M.PkmIis = "Venusaur"
			M.name = "Venusaur ([src.name])"
			src.some1Evolved = 1

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "Venasaur"

			//Set correct Base Stats
			M.HpBase = 80
			M.AtkBase = 82
			M.DefBase = 83
			M.SpAtkBase = 100
			M.SpDefBase = 100
			M.SpdBase = 80

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 2
			M.SpDefEP = 1
			M.SpdEP = 0
			M.HpEP = 0

		if(M.PkmIis == "Charmander" && M.Clonelevel >= 16)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Charmeleon!"
			src.some1Evolved = 1
			M.icon_state = "meleon"
			M.BtlSceneMe = "Meleon"
			M.PkmIis = "Charmeleon"
			M.name = "Charmeleon ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "meleon"

			//Set correct Base Stats
			M.HpBase = 58
			M.CloneIam:AtkBase = 64
			M.CloneIam:DefBase = 58
			M.CloneIam:SpAtkBase = 80
			M.CloneIam:SpDefBase = 65
			M.CloneIam:SpdBase = 80

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 1
			M.SpDefEP = 0
			M.SpdEP = 1
			M.HpEP = 0

		if(M.PkmIis == "Charmeleon" && M.Clonelevel >= 36)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Charizard!"
			src.some1Evolved = 1
			M.icon_state = "zard"
			M.BtlSceneMe = "Zard"
			M.PkmIis = "Charizard"
			M.name = "Charizard ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "zard"

			//Set correct Base Stats
			M.HpBase = 78
			M.AtkBase = 84
			M.DefBase = 78
			M.SpAtkBase = 109
			M.SpDefBase = 85
			M.SpdBase = 100

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 3
			M.SpDefEP = 0
			M.SpdEP = 0
			M.HpEP = 0
		if(M.PkmIis == "Squirtle" && M.Clonelevel >= 16)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Wartortle!"
			src.some1Evolved = 1
			M.icon_state = "war"
			M.BtlSceneMe = "Wartor"
			M.PkmIis = "Wartortle"
			M.name = "Wartortle ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "war"

			//Set correct Base Stats
			M.HpBase = 59
			M.AtkBase = 63
			M.DefBase = 80
			M.SpAtkBase = 65
			M.SpDefBase = 80
			M.SpdBase = 58

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 1
			M.SpAtkEP = 0
			M.SpDefEP = 1
			M.SpdEP = 0
			M.HpEP = 0

		if(M.PkmIis == "Wartortle" && M.Clonelevel >= 36)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Blastoise!"
			src.some1Evolved = 1
			M.icon_state = "blas"
			M.BtlSceneMe = "Blast"
			M.PkmIis = "Blastoise"
			M.name = "Blastoise ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "blas"

			//Set correct Base Stats
			M.HpBase = 79
			M.AtkBase = 83
			M.DefBase = 100
			M.SpAtkBase = 85
			M.SpDefBase = 105
			M.SpdBase = 78

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 0
			M.SpDefEP = 3
			M.SpdEP = 0
			M.HpEP = 0

		if(M.PkmIis == "Caterpie" && M.Clonelevel >= 7)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Metapod!"
			src.some1Evolved = 1
			M.icon_state = "meta"
			M.BtlSceneMe = "Meta"
			M.PkmIis = "Metapod"
			M.name = "Metapod ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1)
				src.icon_state = "meta"

			//Set correct Base Stats
			src.CloneIam:HpBase = 50
			src.CloneIam:AtkBase = 20
			src.CloneIam:DefBase = 55
			src.CloneIam:SpAtkBase = 25
			src.CloneIam:SpDefBase = 25
			src.CloneIam:SpdBase = 30

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			src.CloneIam:AtkEP = 0
			src.CloneIam:DefEP = 2
			src.CloneIam:SpAtkEP = 0
			src.CloneIam:SpDefEP = 0
			src.CloneIam:SpdEP = 0
			src.CloneIam:HpEP = 0
		if(M.PkmIis == "Metapod" && M.Clonelevel >= 10)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Butterfree!"
			src.some1Evolved = 1
			M.icon_state = "free"
			M.BtlSceneMe = "Butter"
			M.PkmIis = "Butterfree"
			M.name = "Butterfree ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "free"

			//Set correct Base Stats
			M.HpBase = 60
			M.AtkBase = 45
			M.DefBase = 50
			M.SpAtkBase = 80
			M.SpDefBase = 80
			M.SpdBase = 70

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 2
			M.SpDefEP = 0
			M.SpdEP = 1
			M.HpEP = 0
		if(M.PkmIis == "Kakuna" && M.Clonelevel >= 10)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Beedrill!"
			src.some1Evolved = 1
			M.icon_state = "bee"
			M.BtlSceneMe = "Bee"
			M.PkmIis = "Beedrill"
			M.name = "Beedrill ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "bee"

			//Set correct Base Stats
			M.HpBase = 65
			M.AtkBase = 80
			M.DefBase = 40
			M.SpAtkBase = 45
			M.SpDefBase = 80
			M.SpdBase = 75

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 2
			M.DefEP = 0
			M.SpAtkEP = 0
			M.SpDefEP = 1
			M.SpdEP = 0
			M.HpEP = 0
		if(M.PkmIis == "Weedle" && M.Clonelevel >= 7)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Kakuna!"
			src.some1Evolved = 1
			M.icon_state = "kaku"
			M.BtlSceneMe = "Kaku"
			M.PkmIis = "Kakuna"
			M.name = "Kakuna ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "kaku"

			//Set correct Base Stats
			M.HpBase = 45
			M.AtkBase = 25
			M.DefBase = 50
			M.SpAtkBase = 25
			M.SpDefBase = 25
			M.SpdBase = 35

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 2
			M.SpAtkEP = 0
			M.SpDefEP = 0
			M.SpdEP = 0
			M.HpEP = 0
		if(M.PkmIis == "Pidgey" && M.Clonelevel >= 18)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Pidgeotto!"
			src.some1Evolved = 1
			M.icon_state = "pidgeotto"
			M.BtlSceneMe = "Pidgeotto"
			M.PkmIis = "Pidgeotto"
			M.name = "Pidgeotto ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "pidgeotto"

			//Set correct Base Stats
			M.HpBase = 63
			M.AtkBase = 60
			M.DefBase = 55
			M.SpAtkBase = 50
			M.SpDefBase = 50
			M.SpdBase = 71

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 0
			M.SpDefEP = 0
			M.SpdEP = 2
			M.HpEP = 0
		if(M.PkmIis == "Pidgeotto" && M.Clonelevel >= 36)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Pidgeot!"
			src.some1Evolved = 1
			M.icon_state = "pidgeot"
			M.BtlSceneMe = "Pidgeot"
			M.PkmIis = "Pidgeot"
			M.name = "Pidgeot ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "pidgeot"

			//Set correct Base Stats
			M.HpBase = 83
			M.AtkBase = 80
			M.DefBase = 75
			M.SpAtkBase = 70
			M.SpDefBase = 70
			M.SpdBase = 91

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 0
			M.SpDefEP = 0
			M.SpdEP = 3
			M.HpEP = 0
		if(M.PkmIis == "Rattata" && M.Clonelevel >= 20)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Raticate!"
			src.some1Evolved = 1
			M.icon_state = "raticate"
			M.BtlSceneMe = "Cate"
			M.PkmIis = "Raticate"
			M.name = "Raticate ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "raticate"

			//Set correct Base Stats
			M.HpBase = 55
			M.AtkBase = 81
			M.DefBase = 60
			M.SpAtkBase = 50
			M.SpDefBase = 70
			M.SpdBase = 97

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 0
			M.SpDefEP = 0
			M.SpdEP = 2
			M.HpEP = 0
		if(M.PkmIis == "Spearow" && M.Clonelevel >= 20)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Fearow!"
			src.some1Evolved = 1
			M.icon_state = "fearow"
			M.BtlSceneMe = "Fear"
			M.PkmIis = "Fearow"
			M.name = "Fearow ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "fearow"

			//Set correct Base Stats
			M.HpBase = 65
			M.AtkBase = 90
			M.DefBase = 65
			M.SpAtkBase = 61
			M.SpDefBase = 61
			M.SpdBase = 100

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 0
			M.SpAtkEP = 0
			M.SpDefEP = 0
			M.SpdEP = 2
			M.HpEP = 0
		if(M.PkmIis == "Ekans" && M.Clonelevel >= 22)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Arbok!"
			src.some1Evolved = 1
			M.icon_state = "arbok"
			M.BtlSceneMe = "Arb"
			M.PkmIis = "Arbok"
			M.name = "Arbok ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "arbok"

			//Set correct Base Stats
			M.HpBase = 60
			M.AtkBase = 85
			M.DefBase = 69
			M.SpAtkBase = 65
			M.SpDefBase = 79
			M.SpdBase = 80

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 2
			M.DefEP = 0
			M.SpAtkEP = 0
			M.SpDefEP = 0
			M.SpdEP = 0
			M.HpEP = 0
		if(M.PkmIis == "Sandshrew" && M.Clonelevel >= 22)
			src.PkmLvd["Evolve"] += "[M.PkmIis] Evolved into Sandslash!"
			src.some1Evolved = 1
			M.icon_state = "sandslash"
			M.BtlSceneMe = "Slash"
			M.PkmIis = "Sandslash"
			M.name = "Sandslash ([src.name])"

			//Changes current icon if CloneATM
			if(src.CloneATM == 1 && src.CloneIam == M)
				src.icon_state = "sandslash"

			//Set correct Base Stats
			M.HpBase = 75
			M.AtkBase = 100
			M.DefBase = 110
			M.SpAtkBase = 45
			M.SpDefBase = 55
			M.SpdBase = 65

			//Proc CalculateIVsStats Sets M's Values
			src.CalculateIVsStats(M)

			//Set EP given if Op faints Player
			M.AtkEP = 0
			M.DefEP = 2
			M.SpAtkEP = 0
			M.SpDefEP = 0
			M.SpdEP = 0
			M.HpEP = 0


