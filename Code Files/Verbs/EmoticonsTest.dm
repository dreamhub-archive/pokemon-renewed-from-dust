Emotes
	Smile
		text = ":)"
		icon = 'Emotes.dmi'
		icon_state = "smile"
	Wink
		text = ";)"
		icon = 'Emotes.dmi'
		icon_state = "wink"
	Sad
		text = ":("
		icon = 'Emotes.dmi'
		icon_state = "sad"
	T
		text = ":P"
		icon = 'Emotes.dmi'
		icon_state = "T"
	Oh
		text = ":O"
		icon = 'Emotes.dmi'
		icon_state = "oh"
	Hehe
		text = ":D"
		icon = 'Emotes.dmi'
		icon_state = "hehe"
	Arg
		text = ":/"
		icon = 'Emotes.dmi'
		icon_state = "arg"

var/global/Emotes[0]

world
	New()
		. = ..()
		spawn(1)
			for(var/t in typesof(/Emotes)-/Emotes)
				global.Emotes += new t ()

Emotes
	var
		text
		icon
		icon_state
	New()
		. = ..()
		src.icon = new /icon (src.icon, src.icon_state)

proc
	AddEmotes(var/txt)
		for(var/Emotes/E in global.Emotes)
			var/n = findtext(txt, E.text)
			while(n)
				var/part_one = copytext(txt, 1, n)
				var/part_two = copytext(txt, n+length(E.text), 0)
				txt = "[part_one]\icon[E.icon][part_two]"
				n = findtext(txt, E.text)
		return txt
