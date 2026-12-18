mob/var/OnQuest = 0
mob/var/QuestIs = 0
mob/var/Quest1Compleate = 0


mob
	Larry
		icon = 'NPCs.dmi'
		icon_state = "Quest1"
		NPC = 1
		New()
			..()
			spawn() src.NPCgo()
		verb/Talk()
			set src in oview(1)
			if(usr.OnQuest == 1 && usr.QuestIs == 1 && usr.Quest1Compleate == 0)
				if(usr.CloneATM == 1 && usr.CloneIam:PkmIis == "Butterfree")
					alert("WOW!! Its a Butterfree!")
					alert("Here is somthing for your trouble!")
					usr.OnQuest = 0
					usr.QuestIs = 0
					usr.Quest1Compleate = 1
					usr.GrantMedal("Quest 1")
					alert("Received TM 39: Swift")
					alert("Received A Medal!")
					new/obj/Objects/TM39(usr)
					return
				else
					alert("Did you find me a Butterfree yet? (Change into a butterfree clone and show Larry to Compleate Quest)")
					return
			if(usr.OnQuest == 0 && usr.QuestIs == 0 && usr.Quest1Compleate == 0)
				alert("Hey there! Ive got a request.. I want to see a beautiful Butterfree so I can take a picture of it.")
				switch(alert("Can you bring me a Butterfee?","Quest", "Take Quest", "Deny Quest"))
					if("Take Quest")
						alert("Thanks a bunch! Dont worry, Ill give you somthing for you trouble!")
						alert("To Compleate this quest get a clone of Butterfree and talk to Larry as Butterfree")
						usr.OnQuest = 1
						usr.QuestIs = 1
						return
					if("Deny Quest")
						alert("Aww.. ok.. Come back later if you want to fufill my request")
						return
			if(usr.Quest1Compleate == 1)
				alert("Hey thanks for showing me your Butterfree earlier. Im going to frame the picture I took and send it to my mother.")
				return
	proc
		NPCgo()
			step_rand(src)
			spawn(30) src.NPCgo()