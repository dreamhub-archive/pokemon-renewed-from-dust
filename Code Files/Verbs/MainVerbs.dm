//Basic Player Verbs
mob/var
	Saying = 0
	Worlding = 0
	EmoteW = 0
	EmoteS = 0
	MusicOn = 1

var
	ButtonText = "World:"


mob/verb
	InfoButton()
		set hidden = 1
		usr.GameInfoP()
	MusicButton()
		set hidden = 1
		if(usr.MusicOn == 1)
			usr << sound(null)
			usr.MusicOn = 0
			alert(usr, "Music Off")
			return
		if(usr.MusicOn == 0 )
			usr.MusicOn = 1
			alert(usr, "Music On")
			return
	Toggle_Music()
		set category = "Game Options"
		set name = "Music (On/Off)"
		switch(input("Would you like music to be On or Off?","Music Options") in list ("On","Off"))
			if("On")
				usr.MusicOn = 1
				alert(usr, "Music is now On")
				return
			if("Off")
				usr.MusicOn = 0
				usr << sound(null)
				alert(usr, "Music is now Off")
				return
	Information()
		set name ="~Game Information~"
		set category = "Game Options"
		usr.GameInfoP()
	InputTalk(msg as text)
		set hidden = 1
		if(msg == "")
			return
		if(src.Saying == 1)
			if(usr.Mute == 1)
				usr<<"You tried to open your mouth, but officer Jenny magically apperared and glued your mouth shut! Aww.."
			if(usr.Mute == 0)
				WorldLog += "<font size = 2><font size=1 color=\"[usr.NameColor]\">[usr] <font color=\"[usr.FontColor]\">Say: [msg] -- <font color=red>[Time]</font><br>"
				msg = AddEmotes(msg)
				view(4) << "<font size=1 color=\"[usr.NameColor]\">\icon[usr] [usr] <font color=\"[usr.FontColor]\">says: [msg]"
		if(src.Worlding == 1)
			if(usr.Mute == 1)
				usr<<"You tried to open your mouth, but officer Jenny magically apperared and glued your mouth shut! Aww.."
			if(usr.Mute == 0)
				WorldLog += "<font size = 2><font size=1 color=\"[usr.NameColor]\">[usr] <font color=\"[usr.FontColor]\">World: [msg] -- <font color=red>[Time]</font><br>"
				msg = AddEmotes(msg)
				world << "<b><font size=1 color=\"[usr.NameColor]\">\icon[usr] [usr] <font color=\"[usr.FontColor]\">World: [msg]</b>"
		if(src.EmoteW == 1)
			if(usr.Mute == 1)
				usr<<"You tried to open your mouth, but officer Jenny magically apperared and glued your mouth shut! Aww.."
			if(usr.Mute == 0)
				WorldLog += "<font size = 2><font size=1 color=\"[usr.NameColor]\">[usr] <font color=\"[usr.FontColor]\">EmoteW: [msg] -- <font color=red>[Time]</font><br>"
				msg = AddEmotes(msg)
				world << "<B><font size=1 color=\"[usr.NameColor]\">\icon[usr] [usr]<font color=\"[usr.FontColor]\"> *[msg]* </B>"
		if(src.EmoteS == 1)
			if(usr.Mute == 1)
				usr<<"You tried to open your mouth, but officer Jenny magically apperared and glued your mouth shut! Aww.."
			if(usr.Mute == 0)
				WorldLog += "<font size = 2><font size=1 color=\"[usr.NameColor]\">[usr] <font color=\"[usr.FontColor]\">EmoteS: [msg] -- <font color=red>[Time]</font><br>"
				msg = AddEmotes(msg)
				view(4) << "<font size=1 color=\"[usr.NameColor]\">\icon[usr] [usr]<font color=\"[usr.FontColor]\"> *[msg]*"
	InputSwitch()
		set hidden = 1
		if(src.Saying == 1)
			src.Saying = 0
			src.Worlding = 1
			winset(src, "default.TalkButton", "text=World")
			return
		if(src.Worlding == 1)
			src.Worlding = 0
			src.EmoteW = 1
			winset(src, "default.TalkButton", "text=EmoteW")
			return
		if(src.EmoteW == 1)
			src.EmoteW = 0
			src.EmoteS = 1
			winset(src, "default.TalkButton", "text=EmoteS")
			return
		if(src.EmoteS == 1)
			src.EmoteS = 0
			src.Saying = 1
			winset(src, "default.TalkButton", "text=Say")
			return
	Whisper()
		set category = "Chat"
		var/playerCount = 0
		for(var/mob/M in world)
			if(M.client)
				++playerCount
		var/mob/players[playerCount]
		var/i = 1
		for(var/mob/M in world)
			if(M.client&&M != usr)
				players[i] = M
				++i
		var/mob/choice = input("Choose a player to whisper to.") in players + "Cancel"
		if(choice == "Cancel")
			return
		var/msg = input("What would you like to whisper?") as text
		if(msg == "")
			return
		else
			WorldLog += "<font color=white><font size = 2>[usr] whispers to [choice]: [msg] -- [Time]</font><br>"
			msg = AddEmotes(msg)
			choice << "\icon[usr][usr.name]: [msg]"
			usr << "\icon[usr][usr.name]: [msg]"
	Who()
		set name ="Who"
		set category = "Game Options"
		usr << "<font color = white><b>Players:</b></font>"
		for(var/mob/A in world)
			if(A.client)
				usr << "\icon[A] <font color=green>[A] ([A:key])</font>"
	Players()
		set hidden = 1
		usr << "<font color = white><b>Players:</b></font>"
		for(var/mob/A in world)
			if(A.client)
				usr << "\icon[A] <font color=green>[A] ([A:key])</font>"
	FC()
		set hidden = 1
		var/varColor
		switch(input("What Color do you want your font to be?","Font Color",varColor) in list ("Blue","White","Red","Grey","Purple","Green","Yellow", "Orange","Pink","Brown","Cancel"))
			if("Blue")
				usr.FontColor = "#33CCFF"
				alert(usr,"Font Color is Blue")
				return
			if("White")
				usr.FontColor = "#FFFFFF"
				alert(usr,"Font Color is White")
				return
			if("Red")
				usr.FontColor = "#CC0000"
				alert(usr,"Font Color is Red")
				return
			if("Grey")
				usr.FontColor = "#CCCCCC"
				alert(usr,"Font Color is Grey")
				return
			if("Purple")
				usr.FontColor = "#990099"
				alert(usr,"Font Color is Purple")
				return
			if("Green")
				usr.FontColor = "#66FF33"
				alert(usr,"Font Color is Green")
				return
			if("Yellow")
				usr.FontColor = "#FFFF00"
				alert(usr,"Font Color is Yellow")
				return
			if("Orange")
				usr.FontColor = "#FF9900"
				alert(usr,"Font Color is Orange")
				return
			if("Pink")
				usr.FontColor = "#FF3399"
				alert(usr,"Font Color is Pink")
				return
			if("Brown")
				usr.FontColor = "#CC9900"
				alert(usr,"Font Color is Brown")
				return
			if("Cancel")
				alert(usr,"Canceled")
				return
	FontColor()
		set name = "Font Color"
		set category = "Game Options"
		var/varColor
		switch(input("What Color do you want your font to be?","Font Color",varColor) in list ("Blue","White","Red","Grey","Purple","Green","Yellow", "Orange","Pink","Brown","Cancel"))
			if("Blue")
				usr.FontColor = "#33CCFF"
				alert(usr,"Font Color is Blue")
				return
			if("White")
				usr.FontColor = "#FFFFFF"
				alert(usr,"Font Color is White")
				return
			if("Red")
				usr.FontColor = "#CC0000"
				alert(usr,"Font Color is Red")
				return
			if("Grey")
				usr.FontColor = "#CCCCCC"
				alert(usr,"Font Color is Grey")
				return
			if("Purple")
				usr.FontColor = "#990099"
				alert(usr,"Font Color is Purple")
				return
			if("Green")
				usr.FontColor = "#66FF33"
				alert(usr,"Font Color is Green")
				return
			if("Yellow")
				usr.FontColor = "#FFFF00"
				alert(usr,"Font Color is Yellow")
				return
			if("Orange")
				usr.FontColor = "#FF9900"
				alert(usr,"Font Color is Orange")
				return
			if("Pink")
				usr.FontColor = "#FF3399"
				alert(usr,"Font Color is Pink")
				return
			if("Brown")
				usr.FontColor = "#CC9900"
				alert(usr,"Font Color is Brown")
				return
			if("Cancel")
				alert(usr,"Canceled")
				return
	NameColor()
		set name = "Name Color"
		set category = "Game Options"
		var/varColor
		switch(input("What Color do you want your name to be?","Name Color",varColor) in list ("Blue","White","Red","Grey","Purple","Green","Yellow","Orange","Pink","Brown","Cancel"))
			if("Blue")
				usr.NameColor = "#33CCFF"
				alert(usr,"Name Color is Blue")
				return
			if("White")
				usr.NameColor = "#FFFFFF"
				alert(usr,"Name Color is White")
				return
			if("Red")
				usr.NameColor = "#CC0000"
				alert(usr,"Name Color is Red")
				return
			if("Grey")
				usr.NameColor = "#CCCCCC"
				alert(usr,"Name Color is Grey")
				return
			if("Purple")
				usr.NameColor = "#990099"
				alert(usr,"Name Color is Purple")
				return
			if("Green")
				usr.NameColor = "#66FF33"
				alert(usr,"Name Color is Green")
				return
			if("Yellow")
				usr.NameColor = "#FFFF00"
				alert(usr,"Name Color is Yellow")
				return
			if("Orange")
				usr.NameColor = "#FF9900"
				alert(usr,"Name Color is Orange")
				return
			if("Pink")
				usr.NameColor = "#FF3399"
				alert(usr,"Name Color is Pink")
				return
			if("Brown")
				usr.NameColor = "#CC9900"
				alert(usr,"Name Color is Brown")
				return

			if("Cancel")
				alert(usr,"Canceled")
				return
	NC()
		set hidden = 1
		var/varColor
		switch(input("What Color do you want your name to be?","Name Color",varColor) in list ("Blue","White","Red","Grey","Purple","Green","Yellow","Orange","Pink","Brown","Cancel"))
			if("Blue")
				usr.NameColor = "#33CCFF"
				alert(usr,"Name Color is Blue")
				return
			if("White")
				usr.NameColor = "#FFFFFF"
				alert(usr,"Name Color is White")
				return
			if("Red")
				usr.NameColor = "#CC0000"
				alert(usr,"Name Color is Red")
				return
			if("Grey")
				usr.NameColor = "#CCCCCC"
				alert(usr,"Name Color is Grey")
				return
			if("Purple")
				usr.NameColor = "#990099"
				alert(usr,"Name Color is Purple")
				return
			if("Green")
				usr.NameColor = "#66FF33"
				alert(usr,"Name Color is Green")
				return
			if("Yellow")
				usr.NameColor = "#FFFF00"
				alert(usr,"Name Color is Yellow")
				return
			if("Orange")
				usr.NameColor = "#FF9900"
				alert(usr,"Name Color is Orange")
				return
			if("Pink")
				usr.NameColor = "#FF3399"
				alert(usr,"Name Color is Pink")
				return
			if("Brown")
				usr.NameColor = "#CC9900"
				alert(usr,"Name Color is Brown")
				return

			if("Cancel")
				alert(usr,"Canceled")
				return
	Say(msg as text)
		set category = "Chat"
		set desc = "Type what you want to say to the people around you."
		if(msg == "")
			return
		if(usr.Mute == 1)
			usr<<"You tried to open your mouth, but officer Jenny magically apperared and glued your mouth shut! Aww.."
		if(usr.Mute == 0)
			WorldLog += "<font size = 2><font size=1 color=\"[usr.NameColor]\">[usr] <font color=\"[usr.FontColor]\">Say: [msg] -- <font color=red>[Time]</font><br>"
			msg = AddEmotes(msg)
			view(4) << "<font size=1 color=\"[usr.NameColor]\">\icon[usr] [usr] <font color=\"[usr.FontColor]\">says: [msg]"
	World_Say(msg as text)
		set category = "Chat"
		set desc = "Type what you want to say to the world."
		if(msg == "")
			return
		if(usr.Mute == 1)
			usr<<"You tried to open your mouth, but officer Jenny magically apperared and glued your mouth shut! Aww.."
		if(usr.Mute == 0)
			WorldLog += "<font size = 2><font size=1 color=\"[usr.NameColor]\">[usr] <font color=\"[usr.FontColor]\">World: [msg] -- <font color=red>[Time]</font><br>"
			msg = AddEmotes(msg)
			world << "<b><font size=1 color=\"[usr.NameColor]\">\icon[usr] [usr] <font color=\"[usr.FontColor]\">World: [msg]</b>"
	World_Emote(msg as text)
		set category = "Chat"
		set desc = "Type what you want to emote to the world."
		if(msg == "")
			return
		if(usr.Mute == 1)
			usr<<"You tried to open your mouth, but officer Jenny magically apperared and glued your mouth shut! Aww.."
		if(usr.Mute == 0)
			WorldLog += "<font size = 2><font size=1 color=\"[usr.NameColor]\">[usr] <font color=\"[usr.FontColor]\">EmoteW: [msg] -- <font color=red>[Time]</font><br>"
			msg = AddEmotes(msg)
			world << "<B><font size=1 color=\"[usr.NameColor]\">\icon[usr] [usr]<font color=\"[usr.FontColor]\"> *[msg]* </B>"
	Emote(msg as text)
		set category = "Chat"
		set desc = "Type what you want to emote to the people around you."
		if(msg == "")
			return
		if(usr.Mute == 1)
			usr<<"You tried to open your mouth, but officer Jenny magically apperared and glued your mouth shut! Aww.."
		if(usr.Mute == 0)
			WorldLog += "<font size = 2><font size=1 color=\"[usr.NameColor]\">[usr] <font color=\"[usr.FontColor]\">EmoteS: [msg] -- <font color=red>[Time]</font><br>"
			msg = AddEmotes(msg)
			view(4) << "<font size=1 color=\"[usr.NameColor]\">\icon[usr] [usr]<font color=\"[usr.FontColor]\"> *[msg]*"
