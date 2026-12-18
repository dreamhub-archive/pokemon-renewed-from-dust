mob/proc
	GrantMedal(var/Medal)
		if(!world.GetMedal(Medal, src))
			world.SetMedal(Medal, src)
			WorldLog += "<font size = 2><font color=#FF9933>[usr] received [Medal] Medal! -- <font color=red>[Time]</font><br>"
/*
mob
	Login()
		..()
		GrantMedal("name")

mob
	Staff/verb
		Take_Medal(var/mob/m in world)
			set category = "Staff"
			var/medal = input("What medal would u like to Take?","Medal") in list("name")
			if(medal=="name")
				world.ClearMedal("name",m)

		Give_Medal(var/mob/m in world)
			set category = "Staff"
			var/medal = input("What medal would u like to give?","Medal") in list("name")
			if(medal=="name")
				m.GrantMedal("name")

*/