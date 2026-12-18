
mob/proc
	GameInfoP()
		winshow(src,"gameinfo",1)
		src << browse(info,"window=gameinfo")
		return
	GameStaffP()
		winshow(src,"gameinfo",1)
		src << browse(staff,"window=gameinfo")
		return
	GameFAQP()
		winshow(src,"gameinfo",1)
		src << browse(faq,"window=gameinfo")
		return
	GameUpdatesP()
		winshow(src,"gameinfo",1)
		src << browse(updates,"window=gameinfo")
		return
	GameForumP()
		winshow(src,"gameinfo",1)
		src << link("http://z15.invisionfree.com/PokemonRFD/index.php")
		return
	GameWebsiteP()
		winshow(src,"gameinfo",1)
		src << link("http://airesdragon.angelfire.com")
		return
mob/verb
	GameInfo()
		set hidden = 1
		usr.GameInfoP()
	GameStaff()
		set hidden = 1
		usr.GameStaffP()
	GameFAQ()
		set hidden = 1
		usr.GameFAQP()
	GameUpdates()
		set hidden = 1
		usr.GameUpdatesP()
	GameForum()
		set hidden = 1
		usr.GameForumP()
	GameWebsite()
		set hidden = 1
		usr.GameWebsiteP()
//Browser HTML

var/const/staff = {"
<html>
<head>
<title>Pokemon Renewed From Dust</title>
</head>
<body>
<STYLE>BODY {background: black; color: white; font: arial}</STYLE>
<BR>
<center>
<font size = 5> ~Game Staff~ </font>
<br>
<br>
</center>
<font color=red>Game Creator / Owner :</font>
<br>
Swift_falcon240
<br>
<br>
<font color=red>Admin:<br></font>
Mikelspencr
<br><br>
<font color=red>GMs:</font><br>
Icesword553344
<br>
<br>
</body>
"}

var/const/updates = {"
<html>
<head>
<title>Pokemon Renewed From Dust</title>
</head>
<body>
<STYLE>BODY {background: black; color: white; font: arial}</STYLE>
<BR>
<center>
<font size = 5> ~Updates~ </font>
<br>
<br>
<font color=red>Game was Last Updated 05/02/2011</font>
</center>
<br>
<br>
I have now decided to come back to Pokemon RFD Once again and try to do more for the game.
I am currently working on adding more pokemon and then I will work on the map, gyms,
and adding more quests. Including a few dungeons. I now also have someone who will be
helping me (mikel) do some of the game, so hopefully this time I won't get bored doing it
alone. :P
<br>
~Swift_falcon240~
<br>
<br>
</center>
</body>
"}

var/const/info = {"
<html>
<head>
<title>Pokemon Renewed From Dust</title>
</head>
<body>
<STYLE>BODY {background: black; color: white; font: arial}</STYLE>
<BR>
<center>
<font size = 5> ~Game Information~ </font>
<br>
<br>
Welcome to Pokemon RFD!!
<br>
<br>
Pokemon Renewed From Dust is a Pokemon Game Were you work for Mewtwo Gaining Pokemon Clone Data..
<br>
The Data you collect will allow you to transform into the Pokemon you have collected the data for.
<br>
The point of the game, is to gain data on each pokemon you encounter and learn new Pokemon trasformations.
<br>
Eventually, these transformations will be needed to compleate specific Quests*..
<br>
You also will be able to challenge Gym Leaders and Other Online Players*...
<br>
<br>
<hr>
<br>
* Gyms and the PVP System are still being worked on and Quests are Still being created as well
<br>
<br>
</center>
</body>
"}

var/const/faq = {"
<html>
<head>
<title>Pokemon Renewed From Dust</title>
</head>
<body>
<STYLE>BODY {background: black; color: white; font: arial}</STYLE>
<BR>
<center>
<font size = 5> ~FAQ~ </font>
</center>
<br>
<br>
<font color=red>Q. How do you get More Pokemon?</font>
<br>
<br>
<p>A. This game does NOT use Pokeballs! To get More Pokemon, you have to battle a certain number of Trainer or Wild
 Pokemon, until you get 100% Data on that Specific Pokemon. Once You Have 100% Talk to Mewtwo and he will give you
 a Copy /Clone of the Pokemon you have collected 100% on. NOTE: You can only Clone a Pokemon ONCE unless you have Mewtwo Take the Clone Off your device.
 (This will make you start back at 0% however)
<br>
<br>
<font color=red>Q. Can I Evolve?</font>
<br>
<br>
<p>A. Yes, if your Pokemon has an Evolution it will evolve at the same level as in the Pokemon DS games.
<br>
<br>
<font color=red>Q. How Do I Become the Pokemon?</font>
<br>
<br>
<p>A. In the Clones Tab if you click your Clone Pokemon you can become the Pokemon Clone.
 You will somtimes need to become a clone for quests and for other things to be put into the game later.
<br>
<br>
<font color=red>Q. How can I heal myself?</font>
<br>
<br>
<p>A. In order to heal your clone Pokemon, you need to visit a Pokemon Center or use a Potion.
<br>
<br>
<font color=red>Q. Were Can I find Potions?</font>
<br>
<br>
<p>A. Potions are found for sale in the Poke Mart. They sell for $100 each.
<br>
<br>
<font color=red>Q. How do I Train and Battle?</font>
<br>
<br>
<p> A. To Battle Wild Pokemon, Simply walk through the Cave or through certain Grass areas
 and a Wild Pokemon will Apear. Click on your attack buttons to attack the Oponent Pokemon..
 To Battle NPC Trainers, Walk infront of them and they will send you into a Battle.
 NOTE: So far Trainers can only be defeated Once
<br>
<br>
<font color=red>Q. What do I do if I get stuck in a Battle?</font>
<br>
<br>
<p>A. If you get stuck in a battle, you can re-log and you will be placed
in the same location as you were Before the Battle. NOTE: If you are Battling an NPC Trainer and log out,
 you may have to battle the NPC again.
<br>
<br>
<font color=red>Q. What Can I do if I find a Bug on the Game or need more help?</font>
<br>
<br>
<p>A. You can either Talk to an Admin or GM in-game if its a Question regarding your specific File,
or if you find Bugs that affect the entire game, you can post a topic on the games forums
<a href=http://z15.invisionfree.com/PokemonRFD/index.php> Here </a>
<br>
<br>
</body>
"}

/*
Things to Include in Info File

-How to get Pokemon
-How to Heal
-How to Battle
-How to Change Into a Clone
-Link to Forums (How to report Bugs)
-GM list

*/
