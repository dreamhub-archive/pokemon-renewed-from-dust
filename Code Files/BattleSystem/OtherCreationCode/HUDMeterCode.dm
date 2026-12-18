#define METER_LAYER 50

atom/movable/HUDmeter
	layer = METER_LAYER
	var
		atom/sdm_owner
		sdm_label
		sdm_size
		sdm_multimax = 0	// the total size of a multi-tile meter
		sdm_current_var
		sdm_size_var
		list/sdm_parts
	New(atom/M, Label, position, c_var, m_var, Icon, i_size = 30, Dir = EAST, \
		update = 1)
		/* create a new labeled meter
		ARGS:
			M			atom the meter is tracking
			Label		label for the meter
			position	screen_,loc for the meter
			c_var		var used for current value
			m_var		var used for max value
			Icon		icon for this meter
						if Icon is a list, then this is a multi-tile meter:
							Icon[icon] = N where icon is the icon for each
							piece and N is the m_max for that piece. if N
							is null then use the default m_max.
			i_size		number of icon states in Icon
			Dir			direction for multitile meter to expand
						Defaults to EAST
			update		if set, the meter autoupdates
			*/
		. = ..()
		if(!istype(M)) CRASH("Invalid owner.")
		sdm_owner = M
		sdm_label = Label
		name = Label
		screen_loc = position
		if(!M.vars.Find(c_var))
			CRASH("Invalid current_var: [c_var].")
		sdm_current_var = c_var
		if(!M.vars.Find(m_var))
			CRASH("Invalid max_var: [m_var].")
		sdm_size_var = m_var
		if(istype(Icon,/list))
			if(!length(Icon))
				CRASH("Empty HUDmeter icon list.")
			icon = Icon[1]

			sdm_size = i_size
			if(Dir)
				sdm_multimax = sdm_size

			/* a single icon in the list produces a single tile HUDmeter.
				The rest of this only applies to multitile meters. */
			if(length(Icon) > 1)
				sdm_parts = list(src)
				if(!isnull(Icon[Icon[1]]) && (Icon[Icon[1]] != i_size))
					sdm_parts[src] = Icon[Icon[1]]
					sdm_multimax = Icon[Icon[1]]
				var/p, px, py

				// parse the position string
				p = findtext(position,",")
				if(p)
					px = copytext(position,1,p)
					py = copytext(position,p+1)
				else
					if(findtext(position,"north"))
						py = "north"
					else py = "south"
					if(findtext(position,"east"))
						px = "east"
					else px = "west"


				for(var/index = 2 to length(Icon))
					var/atom/movable/H = new()
					H.name = Label
					switch(Dir)
						if(NORTH)
							H.screen_loc = "[px],[py]+[index-1]"
						if(SOUTH)
							H.screen_loc = "[px],[py]-[index-1]"
						if(WEST)
							H.screen_loc = "[px]-[index-1],[py]"
						else	// default to EAST
							H.screen_loc = "[px]+[index-1],[py]"
					H.icon = Icon[index]
					H.layer = METER_LAYER
					sdm_parts += H
					if(isnum(Icon[H.icon]))	// overrride default i_size
						sdm_parts[H] = Icon[H.icon]
						sdm_multimax += Icon[H.icon]
					else
						if(istext(Icon[H.icon]))
							H.screen_loc = Icon[H.icon]
						if(Dir)
							sdm_multimax += i_size

		else
			icon = Icon
			sdm_size = i_size
		loc = null	// does not belong on the map or in an atom
		Display(M)
		if(update) Update()

	proc/Display(mob/M)
		// display this meter to M. M must be a client or mob with a client.
		var/client/C = M
		if(ismob(M))
			C = M.client
		if(!istype(C)) return
		if(sdm_parts)	// multitile
			for(var/atom/movable/H in sdm_parts)
				C.screen += H
		else	// single tile
			C.screen += src

	proc/RemoveDisplay(mob/M)
		/* Remove this meter from M's display. M must be a client or mob
			with a client. */
		var/client/C = M
		if(ismob(M))
			C = M.client
		if(!istype(C)) return
		if(sdm_parts)	// multitile
			for(var/atom/movable/H in sdm_parts)
				C.screen -= H
		else	// single tile
			C.screen -= src
	proc/Update()
		// call this whenever c_var or m_var have changed
		if(sdm_multimax && sdm_parts)	// linear multitile meter
			var/size = min(sdm_multimax,max(0,\
				round(sdm_multimax * sdm_owner.vars[sdm_current_var] / \
				sdm_owner.vars[sdm_size_var])))
			for(var/atom/movable/H in sdm_parts)
				H.name = "[sdm_label]: [sdm_owner.vars[sdm_current_var]]/\
					[sdm_owner.vars[sdm_size_var]]"
				var/width = sdm_parts[H]
				if(!isnum(width)) width = sdm_size
				if(size > width)
					H.icon_state = "[width]"
					size -= width
				else
					H.icon_state = "[size]"
					size = 0

		else	// single tile meter or non-linear multi
			icon_state = "[min(sdm_size,max(0,\
				round(sdm_size * sdm_owner.vars[sdm_current_var] / \
				sdm_owner.vars[sdm_size_var])))]"
			name = "[sdm_label]: [sdm_owner.vars[sdm_current_var]]/\
				[sdm_owner.vars[sdm_size_var]]"

			if(sdm_parts)	// non-linear multi tile meter
				for(var/atom/movable/H in sdm_parts - src)
					H.name = name
					H.icon_state = icon_state