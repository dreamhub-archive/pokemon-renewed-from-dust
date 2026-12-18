mob/proc
	DeleteLastPkm()
		for(var/obj/PkmFronts/A in src.client.screen)
			del A
	DeleteLastPkmTxt()
		for(var/var/obj/Text4/O in src.client.screen)
			del O
	CheckNextPkm()
		var/Gain = round(((64 * src.OpLevel) / 7) * 1.5)
		src.TotalEXPGain += Gain
		if(src.TrainerPkmOutis == 3)
			src.TrainerPkmOutis = 4
			if(src.TrainerPkm4is == "Pidgey10")
				src.CreateGymPidgey10()
		if(src.TrainerPkmOutis == 2)
			src.TrainerPkmOutis = 3
			if(src.TrainerPkm3is == "Spearow12")
				src.CreateGymSpearow12()
		if(src.TrainerPkmOutis == 1)
			src.TrainerPkmOutis = 2
			if(src.TrainerPkm2is == "Charmander3")
				src.CreateTrainerCharmander3()
			if(src.TrainerPkm2is == "Sandshrew9")
				src.CreateGymSandshrew9()


