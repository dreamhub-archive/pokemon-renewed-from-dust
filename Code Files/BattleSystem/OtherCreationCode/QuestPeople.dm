/*
mob/Quest1Ask
	icon
	icon state
	density = 1

	if(usr.CloneIam:BtlSceneMe == "Pika" && usr.Quest1Complete == 0)
		asks if you with to do quest

		if(yes)
			world << "[usr] accepted the Pikachu Thunder Quest!"
			*locate*
			src.loc=locate(x,y,z)
			*change to quest music*
			usr << sound('PC.mid',1, channel = 1)
			usr.QuestBattle = 1
			usr.MusicIs = "Quest1"
			if(usr.MusicOn == 1)
				usr << sound('Quest1.mid',1, channel = 1)

mob/Quest1Finish
	icon
	icon state
	density = 1

	verb
		complete()
			world << "[usr] completed the Pikachu Thunder Quest!"
			*locate*
			src.loc=locate(x,y,z)
			*change to town music*
			usr << sound('PC.mid',1, channel = 1)
			usr.QuestBattle = 0
			Quest1Complete = 1
			*add medal*
			usr.GrantMedal("Pikachu Thunder Quest")
			alert(usr,"You recived the Pikachu Thunder Quest Medal!")





*/