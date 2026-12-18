world
	hub = "Swift_falcon240.PokemonRFD"
	map_format = TOPDOWN_MAP
	name="Pokemon Renewed From Dust"
	view = 6
	version=2
	hub_password = "PokemonRFDLive"
	status = "<b><font color=green>~Pokemon RFD Main Server~</font></b>"


mob
	proc
		ClonedPkmScore()
			var/params = list("Cloned Pokemon"="[src.CloneNum]")
			world.SetScores("[src]",list2params(params))//gives the scores