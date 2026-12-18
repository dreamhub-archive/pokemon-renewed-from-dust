obj
	letters
		icon='BattleScreenText.dmi'
		layer=MOB_LAYER+101
	Displayletters
		icon='BattleScreenText.dmi'
		layer=MOB_LAYER+101
	Text2
		icon = 'Text2.dmi'
		layer = MOB_LAYER+101
	Text1
		icon = 'Text2.dmi'
		layer = MOB_LAYER+101
	Text3
		icon = 'Text2.dmi'
		layer = MOB_LAYER+101
	Text4
		icon = 'Text2.dmi'
		layer = MOB_LAYER+101
	Text5
		icon = 'Text2.dmi'
		layer = MOB_LAYER+101
	Text6
		icon = 'Text2.dmi'
		layer = MOB_LAYER+101

mob

	var
		tmp
			screenmessage=""
			screenmessage2=""
			OpName = ""
			UName = ""
			OpLevelT = ""
			ULevelT = ""
	proc
		DisplayScreenMessage(Text,PY,Red,Green,Blue)
			var
				CX=1  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=3  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text1/O = new()  //Make a new obj called letters.
				//O.icon='BattleScreenText.dmi'
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=235)  //Just some code.
					PY-=12
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayUHp(Text,PY,Red,Green,Blue)
			var
				CX=23  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=9  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text5/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=100)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayUHpMAX(Text,PY,Red,Green,Blue)
			var
				CX=22  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=10  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text6/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=100)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayOpScreenName(Text,PY,Red,Green,Blue)
			var
				CX=22  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=1  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text4/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=33)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayOpLevel(Text,PY,Red,Green,Blue)
			var
				CX=10  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=4  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text4/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=33)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayUScreenName(Text,PY,Red,Green,Blue)
			var
				CX=1  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=8  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text3/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=33)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayULevel(Text,PY,Red,Green,Blue)
			var
				CX=1  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=11  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text3/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=33)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayUAtk1(Text,PY,Red,Green,Blue)
			var
				CX=25  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=2  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text3/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=33)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayUAtk2(Text,PY,Red,Green,Blue)
			var
				CX=25  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=4  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text3/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=33)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayUAtk3(Text,PY,Red,Green,Blue)
			var
				CX=25  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=6  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text3/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=33)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.
		DisplayUAtk4(Text,PY,Red,Green,Blue)
			var
				CX=25  //The pixel X. Like as in a x,y,z coordinate.
				letters=list()  //The list of letters.
				XLoc=8  //The X coordinate on screen.
			for(var/a=1, a<lentext(Text)+1, a++)
				letters+=copytext(Text,a,a+1)  //Add all of the letters to the letters list.
			for(var/X in letters)  //For all of the characters in letters;
				var/obj/Text3/O = new()  //Make a new obj called letters.
				O.icon='Text2.dmi'  //Make it have the correct icon.
				O.icon_state=X  //Set its icon_state to the character.
				if(CX>=33)  //Just some code.
					XLoc+=1
					CX=1
				O.screen_loc="[XLoc]:[CX],1:[PY]"  //Set its screen loc. This is where it will appear on the screen.
				O.icon = O.icon - rgb(Red,Green,Blue)  //Remove and color you wish to. Putting O.icon = O.icon - rgb(0,255,255)
				//will remove all of the green, and blue making the letter red for example.
				O.layer=MOB_LAYER+101  //Set its layer to be high.
				CX+=5  //Increase the pixel x variable so they all won't be in the same place.
				src.client.screen+=O  //Add it to the player's screen.