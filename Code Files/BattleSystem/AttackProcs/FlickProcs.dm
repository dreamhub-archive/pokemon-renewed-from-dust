
mob/proc
	UBattleFlick()
		for(var/obj/PkmBacks/A in src.client.screen)
			flick('BlankFlick.dmi', A)
	OpBattleFlick()
		for(var/obj/PkmFronts/A in src.client.screen)
			flick('BlankFlick.dmi', A)