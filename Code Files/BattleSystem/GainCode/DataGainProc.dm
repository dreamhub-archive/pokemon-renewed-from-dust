
mob/proc
	DataGain()
		//If in a PVP battle Just adds the pokemon fought and the current data percent to a list
		//The list is for later when the battle ends
		if(src.PVPing == 1)
			if(src.OpName == "Bulbasaur")
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Bulba_1/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Ivysaur")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:SpAtkEV += 1
				for(var/mob/PKMAvaliable/Ivy_2/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Venusaur")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:SpAtkEV += 2
				for(var/mob/PKMAvaliable/Venu_3/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Squirtle")
				src.CloneIam:DefEV += 1
				for(var/mob/PKMAvaliable/Squirt_7/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Wartortle")
				src.CloneIam:DefEV += 1
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Wartor_8/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Blastoise")
				src.CloneIam:SpDefEV += 3
				for(var/mob/PKMAvaliable/Blast_9/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charmander")
				src.CloneIam:AtkEV += 1
				for(var/mob/PKMAvaliable/Char_4/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charmeleon")
				src.CloneIam:SpAtkEV += 1
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Meleon_5/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charizard")
				src.CloneIam:SpAtkEV += 3
				for(var/mob/PKMAvaliable/Zard_6/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Caterpie")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Cater_10/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Metapod")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Meta_11/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Butterfree")
				src.CloneIam:SpAtkEV += 2
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Butter_12/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Weedle")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Weed_13/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Kakuna")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Kaku_14/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Beedrill")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:AtkEV += 2
				for(var/mob/PKMAvaliable/Bee_15/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgey")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Pidgey_16/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgeotto")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Pidgeotto_17/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgeot")
				src.CloneIam:SpdEV += 3
				for(var/mob/PKMAvaliable/Pidgeot_18/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Rattata")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Rattata_19/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Raticate")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Raticate_20/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Spearow")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Spear_21/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Fearow")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Fear_22/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Ekans")
				src.CloneIam:AtkEV += 1
				for(var/mob/PKMAvaliable/Ek_23/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Arbok")
				src.CloneIam:AtkEV += 2
				for(var/mob/PKMAvaliable/Arb_24/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pikachu")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Pika_25/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Raichu")
				src.CloneIam:SpdEV += 3
				for(var/mob/PKMAvaliable/Rai_26/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Sandshrew")
				src.CloneIam:DefEV += 1
				for(var/mob/PKMAvaliable/Sand_27/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Sandslash")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Slash_28/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
		//If its a wild pokemon battle
		if(src.PVPing == 0 && src.TrainerBattle == 0)
			if(src.OpName == "Bulbasaur")
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Bulba_1/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Ivysaur")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:SpAtkEV += 1
				for(var/mob/PKMAvaliable/Ivy_2/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Venusaur")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:SpAtkEV += 2
				for(var/mob/PKMAvaliable/Venu_3/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Squirtle")
				src.CloneIam:DefEV += 1
				for(var/mob/PKMAvaliable/Squirt_7/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Wartortle")
				src.CloneIam:DefEV += 1
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Wartor_8/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Blastoise")
				src.CloneIam:SpDefEV += 3
				for(var/mob/PKMAvaliable/Blast_9/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charmander")
				src.CloneIam:AtkEV += 1
				for(var/mob/PKMAvaliable/Char_4/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charmeleon")
				src.CloneIam:SpAtkEV += 1
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Meleon_5/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charizard")
				src.CloneIam:SpAtkEV += 3
				for(var/mob/PKMAvaliable/Zard_6/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Caterpie")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Cater_10/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Metapod")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Meta_11/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Butterfree")
				src.CloneIam:SpAtkEV += 2
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Butter_12/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Weedle")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Weed_13/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Kakuna")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Kaku_14/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Beedrill")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:AtkEV += 2
				for(var/mob/PKMAvaliable/Bee_15/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgey")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Pidgey_16/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgeotto")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Pidgeotto_17/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgeot")
				src.CloneIam:SpdEV += 3
				for(var/mob/PKMAvaliable/Pidgeot_18/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Rattata")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Rattata_19/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Raticate")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Raticate_20/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Spearow")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Spear_21/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Fearow")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Fear_22/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Ekans")
				src.CloneIam:AtkEV += 1
				for(var/mob/PKMAvaliable/Ek_23/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Arbok")
				src.CloneIam:AtkEV += 2
				for(var/mob/PKMAvaliable/Arb_24/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pikachu")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Pika_25/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Raichu")
				src.CloneIam:SpdEV += 3
				for(var/mob/PKMAvaliable/Rai_26/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Sandshrew")
				src.CloneIam:DefEV += 1
				for(var/mob/PKMAvaliable/Sand_27/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Sandslash")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Slash_28/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			src.GainCheck()
		//If It was a Trainer Battle
		if(src.TrainerBattle == 1)
			if(src.OpName == "Bulbasaur")
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Bulba_1/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Ivysaur")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:SpAtkEV += 1
				for(var/mob/PKMAvaliable/Ivy_2/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Venusaur")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:SpAtkEV += 2
				for(var/mob/PKMAvaliable/Venu_3/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Squirtle")
				src.CloneIam:DefEV += 1
				for(var/mob/PKMAvaliable/Squirt_7/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Wartortle")
				src.CloneIam:DefEV += 1
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Wartor_8/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Blastoise")
				src.CloneIam:SpDefEV += 3
				for(var/mob/PKMAvaliable/Blast_9/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charmander")
				src.CloneIam:AtkEV += 1
				for(var/mob/PKMAvaliable/Char_4/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charmeleon")
				src.CloneIam:SpAtkEV += 1
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Meleon_5/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Charizard")
				src.CloneIam:SpAtkEV += 3
				for(var/mob/PKMAvaliable/Zard_6/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Caterpie")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Cater_10/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Metapod")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Meta_11/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Butterfree")
				src.CloneIam:SpAtkEV += 2
				src.CloneIam:SpDefEV += 1
				for(var/mob/PKMAvaliable/Butter_12/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Weedle")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Weed_13/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Kakuna")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Kaku_14/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Beedrill")
				src.CloneIam:SpDefEV += 1
				src.CloneIam:AtkEV += 2
				for(var/mob/PKMAvaliable/Bee_15/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgey")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Pidgey_16/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgeotto")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Pidgeotto_17/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pidgeot")
				src.CloneIam:SpdEV += 3
				for(var/mob/PKMAvaliable/Pidgeot_18/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Rattata")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Rattata_19/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Raticate")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Raticate_20/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Spearow")
				src.CloneIam:SpdEV += 1
				for(var/mob/PKMAvaliable/Spear_21/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Fearow")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Fear_22/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Ekans")
				src.CloneIam:AtkEV += 1
				for(var/mob/PKMAvaliable/Ek_23/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Arbok")
				src.CloneIam:AtkEV += 2
				for(var/mob/PKMAvaliable/Arb_24/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Pikachu")
				src.CloneIam:SpdEV += 2
				for(var/mob/PKMAvaliable/Pika_25/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Raichu")
				src.CloneIam:SpdEV += 3
				for(var/mob/PKMAvaliable/Rai_26/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Sandshrew")
				src.CloneIam:DefEV += 1
				for(var/mob/PKMAvaliable/Sand_27/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			if(src.OpName == "Sandslash")
				src.CloneIam:DefEV += 2
				for(var/mob/PKMAvaliable/Slash_28/D in src.contents)
					if(D.DataPer <= 99)
						D.DataPer += 10
						if(D.DataPer >= 100)
							D.DataPer = 100
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
					if(D.DataPer >= 100)
						src.PkmBtldData["Pokemon"] += "[src.OpName]- [D.DataPer]%"
			src.GainCheck()