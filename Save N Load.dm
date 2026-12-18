mob/player/client/var/hash

proc
	hashme(var/mob/player/client/p)
		var/hashed_var = md5("gkhphimko,bh55427[p.name]jjl;i^ewjoe&sg457672[VersionS]g92^%&$&*%3@^45443541[p.maxitems]237%#%$&**tryer[p.chest_capacity]#$")
		for(var/obj/Pickup/Guns/G in p.item_save)
			hashed_var += md5("*^%&^$%)^56[G.name]fdgh56*^%e3^_%$3421*^#%gjl071230[G.mclip]012379074$0%&*^*^&**^76448412[G.firerate]4784%46#&&#)7844[G.fire_power]6696*&*%)(&(%69821p6[G.reload_time]45612@W$^)^^%&#%^[G.clip_level_cost]#$^%*@#%!%%^#%$W#6[G.clip_level_cost]&^%^*$#%@!$^^%&657005[G.firerate_level_cost]69&^%*$6058966%^#*&%&$#$%@#20971[G.gunpower_level_cost]r909thryue%@%^%&$%&%uio$&$%4757[G.reloadtime_level_cost]slk%*#^&Q#@dsg%#ddd%$#$")
		for(var/obj/Pickup/Guns/G in p.chest)
			hashed_var += md5("*^%&^$%)^fj[G.name]fdh*65^%&^$&^_%$34tykti21*^#%gjl64874674[G.mclip]841367%&#$*^*^&**^764[G.firerate]478%#&&#)-338474[G.fire_power]585&*%_&_&^6673221[G.reload_time]43653^%(^(^_+*&&#%^[G.clip_level_cost]#$^%*@#%!%%%^$W#6[G.clip_level_cost]&^%^*$#%@!$^%^%&%658[G.firerate_level_cost]&58^$#%^#*&%&$#44$%@#21[G.gunpower_level_cost]rthryue%@%^%&$%4757[G.reloadtime_level_cost]slk%*dge%#ddd%$#$")
		hashed_var += md5("*&%4224&%&)*75567653[p.cash]slk%*d#57337^)*%_)[length(p.item_save)]_$^_%#%)52&(%@_$##@$#ddsg[length(p.chest)](*)&(4562")
		return hashed_var
	autosave()
		world<<"<b><font color=[FIRSTCOLOR]>* Auto-Saving..."
		for(var/mob/player/client/p in world)
			if(!p||!p.client)continue
			spawn(){p.save_game(1);p<<"<b><font color=[FIRSTCOLOR]>* ...Game Saved"}


mob/player/client/proc
	savenload_icon(var/i)
		if(i)
			var/savefile/F = new("save/[copytext(src.ckey, 1, 2)]/[src.ckey].save")
			F["Ini_Icon"]<<src.ini_icon
			F["Ini_HIcon"]<<src.ini_hicon
			F["4$###$4"]<<src.save_check
			F["SS@#CC#@SS"]<<src.scommand
		else
			var/N=copytext(src.ckey, 1, 2)
			if(fexists("save/[N]/[src.ckey].save"))
				var/savefile/F = new("save/[N]/[src.ckey].save")
				F["Ini_Icon"]>>src.ini_icon
				F["Ini_HIcon"]>>src.ini_hicon
				F["4$###$4"]>>src.save_check
				F["SS@#CC#@SS"]>>src.scommand
				if(!length(src.scommand))src.scommand = list("F1" = "Zombies!","F2" = "Run!","F3" = "I need ammo!","F4" = "I need healing!","F5" = "","F6" = "","F7" = "","F8" = "")
				if(src.ini_icon)return 1
	reset_game()
		if(!src||!src.client)return
		var/savefile/F = new()
		F["Reset"]<<1
		src.client.Export(F)
		/*if(src.gamein||src.alignment)
			src<<"* You have to be at the title screen to reset your game."
			return
		var/rc = Delete_Savefile(src.key)
		if(rc)
			src.contents=new/list()
			src.chest=new/list()
			src.pick_character()
			src.music=1
			src.cash=0
			src.maxitems=6
			src.chest_capacity=4
			if(src.gender=="female")src.contents+=new/obj/Pickup/Guns/M92F_Custom_Handgun
			else src.contents+=new/obj/Pickup/Guns/VP07
			src.save_game(1)
			src<<"* Save reseted."
		else src<<"* No save to reset."
	*/
	save_game()
		if(!src||!src.client||src.isSaving)return
		src.isSaving=1
		var/savefile/F = new()
		src.item_save = new/list()
		for(var/obj/Pickup/Guns/G in src.contents)
			src.item_save += G
		F["#^&&^#"]<<src.cash
		F["DEDEEDE"]<<src.chest
		F["!!!!!!!"]<<src.item_save
		F["KKLLKK"]<<src.maxitems
		F["NNNNFFFFNNNN"]<<src.chest_capacity
		//if(src.class)F["NNFFFFNN"]<<src.class
		src.hash = hashme(src)
		F["*(())*"]<<src.hash
		F["MM**MM"]<<src.music
		F["***&&***"]<<src.chat_color
		F["&*&*&*&*"]<<src.name_color
		F["PREFIX"]<<src.prefix
		F["PREFIXC"]<<src.prefix_color
		F["SG*&*&*GS"]<<src.statgamep
		F["KKLOLOLKK"]<<src.statitem
		F["$$!$$"]<<src.bold
		src.client.Export(F)
		src.isSaving=0
	load_game()
		if(!src||!src.client)return
		var/client_file = src.client.Import()
		if(client_file)
			var/savefile/F = new(client_file)
			if(!F["Reset"])
				F["#^&&^#"]>>src.cash
				F["DEDEEDE"]>>src.chest
				F["!!!!!!!"]>>src.item_save
				F["KKLLKK"]>>src.maxitems
				F["NNNNFFFFNNNN"]>>src.chest_capacity
				//if(F["NNFFFFNN"])F["NNFFFFNN"]>>src.class
				F["*(())*"]>>src.hash
				if(!src.hash||src.hash!=hashme(src)||src.schecker() == 1)
					src.reset_game()
					src<<"<b><font color=red>Error!.... Relog again..."
					del(src)
				F["$$!$$"]>>src.bold
				F["MM**MM"]>>src.music
				F["***&&***"]>>src.chat_color
				F["PREFIX"]>>src.prefix
				F["PREFIXC"]>>src.prefix_color
				F["&*&*&*&*"]>>src.name_color
				F["SG*&*&*GS"]>>src.statgamep
				F["KKLOLOLKK"]>>src.statitem
				if(length(src.prefix)>5)src.prefix=copytext(src.prefix,1,6)
				if(!src.savenload_icon(null))src.pick_character(1)
				src.contents += src.item_save
				return
	//	src.pick_character_stats()
		src.pick_character()
		src.music=1
		src.cash=1500
		src.maxitems=6
		if(src.gender=="female")src.contents+=new/obj/Pickup/Guns/M92F_Custom_Handgun
		else src.contents+=new/obj/Pickup/Guns/VP07
		src.save_game()


mob/player/client/proc/pick_character()
	switch(alert(src,"Pick a character from the RE series or play as a custom character?","Pick","RE series","Custom"))
		if("RE series")
			var/confrim = input(src,"Pick a charcter you would like to play as.","Choose")as null|anything in character_list
			if(confrim)
				src.ini_hicon = null
				src.ini_icon = character_list[confrim]
				src.savenload_icon(1)
				return 1
		if("Custom")
			var/list/body_icon = list("Body 1" = 'icons/body2.dmi',"Body 2" = 'icons/body3.dmi',"Body 3" = 'icons/body4.dmi',"Body 4" = 'icons/body5.dmi',"Body 5" = 'icons/body6.dmi')
			var/confrim = input(src,"Choose a body for your character.","Choose")as null|anything in body_icon
			var/list/head_icon = list("Head 1" = 'icons/head2.dmi',"Head 2" = 'icons/head3.dmi',"Head 3" = 'icons/head4.dmi',"Head 4" = 'icons/head5.dmi',"Head 5" = 'icons/head6.dmi',"Head 6" = 'icons/head7.dmi',"Head 7" = 'icons/head8.dmi')
			var/confrim2 = input(src,"Choose a head for your character.","Choose")as null|anything in head_icon
			if(confrim && confrim2)
				src.ini_icon = body_icon[confrim]
				src.ini_hicon = head_icon[confrim2]
				src.savenload_icon(1)
				return 1

//LOAD THEM INTO GAME!!!
mob/player/client/proc/load()
	if(!src||!src.client)return
	src.verbs-=/mob/Ogame/verb/Observe
	if(!locate(/obj/Special/Item/Detonator) in src.contents)src.contents+=new/obj/Special/Item/Detonator
	for(var/obj/Pickup/Guns/G in src.contents)
		G.clip=G.mclip
		G.suffix=null
	//src.load_character_stats()
	//src.load_character_start_items()
	if(GameOn == 1 && (length(src.contents)-1)<=(src.maxitems-1))
		for(var/obj/Pickup/Guns/G in src.contents)
			if(src.items>=src.maxitems)break
			if(G.ammo_path)
				var/obj/Pickup/Items/A = new G.ammo_path
				if(src.ammolimits["[A.name]"]<=0){del(A);continue}
				A.ammount=src.ammolimits["[A.name]"]
				A.suffix="x[A.ammount]"
				src.contents+=A
				src.update_items(1)
	src.maxhealth=14
	src.health=src.maxhealth
	src.overlays += src.hpbar
	src.client.eye = src
	src.watch = 0
	src.see_in_dark=4
	src.sight=null
	if(src.ini_hicon)
		var/obj/O = new
		O.icon = src.ini_hicon
		O.layer = FLOAT_LAYER-1
		src.overlays += O
	src.icon = src.ini_icon
	src.icon_state = "normal"
	if(src.AV_Icon)src.AV_Icon.icon = src.ini_icon
	if(src.LS_Icon)src.LS_Icon.icon = 'icons/lifespan(1).dmi'
	src.hideunhide_hud(1,1,null)
	src.hideunhide_hud(2,2,"Clip")
	src.hideunhide_hud(2,2,"Clip2")
	src.addname("[src.key]")
	src.update_items(1)
	world<<"<b><font color=[SECCOLOR]>([src]) has joined the game"
	src.invisibility=0
	src.density=1

mob/player/client/proc/load_character_stats()
/*	switch(src.class)
		if("Default")
			src.ammolimits = list("Spray" = 1,"T-Cure" = 1,"C4" = 3,"Trip Wire" = 3,"Land Mine"=4,"Grenade"=6,"9mm Parabellum Rounds" = 3,".357 Magnum Rounds" = 1,"12 Gauge Shells" = 2,".45 ACP Rounds" = 2, "5.56mm NatO Rounds" = 2, "7.62x54mmR Rounds" = 2, ".50 CC Rounds" = 2, "Flame Rounds" = 2, "Freeze Rounds" = 2, "Acid Rounds" = 2, "Explosive Rounds" = 2)
			src.walkdelay=2
			src.maxhealth=14
		if("Medic")
			//Medic Class
			src.ammolimits = list("Spray" = 3,"T-Cure" = 2,"C4" = 1,"Trip Wire" = 0,"Land Mine"=3,"Grenade"=3,"9mm Parabellum Rounds" = 5,".357 Magnum Rounds" = 3,"12 Gauge Shells" = 0,".45 ACP Rounds" = 2,"5.56mm NatO Rounds" = 1,"7.62x54mmR Rounds" = 1,".50 CC Rounds" = 0,"Flame Rounds" = 0,"Freeze Rounds" = 3,"Acid Rounds" = 3,"Explosive Rounds" = 0)
			src.walkdelay=2
			src.maxhealth=10
		if("Arms Specialist")
			//Heavy Weapons Class
			src.ammolimits = list("Spray" = 0,\
							  "T-Cure" = 1,\
							  "C4" = 0,\
							  "Trip Wire" = 2,\
							  "Land Mine"=3,\
							  "Grenade"=6,\
							  "9mm Parabellum Rounds" = 0,\
							  ".357 Magnum Rounds" = 1,\
							  "12 Gauge Shells" = 4,\
							  ".45 ACP Rounds" = 2,\
							  "5.56mm NatO Rounds" = 4,\
							  "7.62x54mmR Rounds" = 0,\
							  ".50 CC Rounds" = 0,\
							  "Flame Rounds" = 3,\
							  "Freeze Rounds" = 2,\
							  "Acid Rounds" = 2,\
							  "Explosive Rounds" = 3)
			src.walkdelay=3
			src.maxhealth=18
		if("Demolitions")
			//Demolitions Class
			src.ammolimits = list("Spray" = 0,\
							  "T-Cure" = 0,\
							  "C4" = 5,\
							  "Trip Wire" = 5,\
							  "Land Mine"=8,\
							  "Grenade"=8,\
							  "9mm Parabellum Rounds" = 0,\
							  ".357 Magnum Rounds" = 2,\
							  "12 Gauge Shells" = 6,\
							  ".45 ACP Rounds" = 0,\
							  "5.56mm NatO Rounds" = 0,\
							  "7.62x54mmR Rounds" = 0,\
							  ".50 CC Rounds" = 0,\
							  "Flame Rounds" = 3,\
							  "Freeze Rounds" = 3,\
							  "Acid Rounds" = 3,\
							  "Explosive Rounds" = 3)
			src.walkdelay=3
			src.maxhealth=22
		if("Infiltrator")
			//Infiltrator Class
			src.ammolimits = list("Spray" = 1,\
							  "T-Cure" = 0,\
							  "C4" = 0,\
							  "Trip Wire" = 3,\
							  "Land Mine"=2,\
							  "Grenade"=2,\
							  "9mm Parabellum Rounds" = 4,\
							  ".357 Magnum Rounds" = 1,\
							  "12 Gauge Shells" = 0,\
							  ".45 ACP Rounds" = 2,\
							  "5.56mm NatO Rounds" = 0,\
							  "7.62x54mmR Rounds" = 3,\
							  ".50 CC Rounds" = 4,\
							  "Flame Rounds" = 0,\
							  "Freeze Rounds" = 3,\
							  "Acid Rounds" = 3,\
							  "Explosive Rounds" = 0)
			src.walkdelay=1
			src.maxhealth=12
	if(src.grenade >= src.ammolimits["Grenade"])
		src.grenade = src.ammolimits["Grenade"]
	if(src.mine >= src.ammolimits["Land Mine"])
		src.mine = src.ammolimits["Land Mine"]

mob/player/client/proc/load_character_start_items()
	if((length(src.contents)-1)>=(src.maxitems)||GameOn != 1)return
	switch(src.class)
		if("Default")
			for(var/obj/Pickup/Guns/G in src.contents)
				if(src.items>=src.maxitems)break
				if(G.ammo_path)
					var/obj/Pickup/Items/A = new G.ammo_path
					if(src.ammolimits["[A.name]"]<=0){del(A);continue}
					A.ammount=src.ammolimits["[A.name]"]
					A.suffix="x[A.ammount]"
					src.contents+=A
					src.update_items(1)
		if("Medic")
			//Medic Class
			var/obj/Pickup/Items/S = new/obj/Pickup/Items/Spray
			S.ammount = 2
			S.suffix="x[S.ammount]"
			src.contents+=S
			src.update_items(1)
			if((length(src.contents)-1)<=(src.maxitems-1))
				src.contents+=new/obj/Pickup/Items/TCure
				src.update_items(1)
		if("Arms Specialist")
			for(var/obj/Pickup/Guns/G in src.contents)
				if(src.items>=src.maxitems)break
				if(G.ammo_path)
					var/obj/Pickup/Items/A = new G.ammo_path
					if(src.ammolimits["[A.name]"]<=0){del(A);continue}
					A.ammount=src.ammolimits["[A.name]"]
					A.suffix="x[A.ammount]"
					src.contents+=A
					src.update_items(1)
		if("Demolitions")
			var/obj/Pickup/Items/C = new/obj/Pickup/Items/C4
			C.ammount = 2
			C.suffix="x[C.ammount]"
			src.contents+=C
			src.update_items(1)
			if((length(src.contents)-1)<=(src.maxitems-1))
				var/obj/Pickup/Items/T = new/obj/Pickup/Items/TripWire
				T.ammount = 2
				T.suffix="x[T.ammount]"
				src.contents+=T
				src.update_items(1)
			src.grenade=5
			src.mine=5
		if("Infiltrator")
			src.contents+= new/obj/Pickup/Items/Spray
			src.update_items(1)
			if((length(src.contents)-1)<=(src.maxitems-1))
				src.contents+=new/obj/Pickup/Items/TripWire
				src.update_items(1)

mob/player/client/proc/pick_character_stats()
	again
	switch(input(src,"Which class would you like to specialze in?","Select!")as null|anything in list("Default","Medic","Arms Specialist","Demolitions","Infiltrator"))
		if("Default")
			var/descri={"
Default
------------------------
Health: **
Speed: **
Items per slot:
	----Heal----
	- Spray: 1
	- T-cure: 1
	----Ammo----
	- 9mm Parabellum: 3
	- .357 Magnum: 1
	- 12 Gauge Shells: 2
	- .45 ACP: 2
	- 5.56mm NatO: 2
	- .50 CC: 0
	- (Flame/Explosive): 2
	- (Acid/Freeze): 2
	----Explosive----
	- Grenades: 6
	- Mines: 4
	- C4: 3
	- Trip-Wire: 3
Start Items:
	* Extra Ammo
-------------------------
Description:
The Default is a well balanced class making him/she useful.
-------------------------

Would you like to choose this class?
							"}
			var/anwser=input(src,"[descri]","Choose")as anything in list("Yes","No")
			if(anwser=="No")goto again
			src.class="Default"
			src<<"Your class will be changed to 'Default' class the next time you join."



		if("Medic")
			var/descri={"
Medic
------------------------
Health: *
Speed: **
Items per slot:
	----Heal----
	- Spray: 3
	- T-cure: 2
	----Ammo----
	- 9mm Parabellum: 5
	- .357 Magnum: 3
	- 12 Gauge Shells: 0
	- .45 ACP: 2
	- 5.56mm NatO: 1
	- .50 CC: 2
	- (Flame/Explosive): 2
	- (Acid/Freeze): 2
	----Explosive----
	- Grenades: 3
	- Mines: 3
	- C4: 0
	- Trip-Wire: 0
Start Items:
	* Spray x2
	* T-cure
-------------------------
Description:
The Medic is able to resist infections better than others and always starts with 2 sprays and 1 T-cure.
-------------------------

Would you like to choose this class?
							"}
			var/anwser=input(src,"[descri]","Choose")as anything in list("Yes","No")
			if(anwser=="No")goto again
			src.class="Medic"
			src<<"Your class will be changed to 'Medic' class the next time you join."


		if("Arms Specialist")
			var/descri={"
Arms Specialist
------------------------
Health: ***
Speed: *
Items per slot:
	----Heal----
	- Spray: 0
	- T-cure: 1
	----Ammo----
	- 9mm Parabellum: 0
	- .357 Magnum: 1
	- 12 Gauge Shells: 4
	- .45 ACP: 2
	- 5.56mm NatO: 4
	- .50 CC: 0
	- (Flame/Explosive): 3
	- (Acid/Freeze): 2
	----Explosive----
	- Grenades: 6
	- Mines: 3
	- C4: 0
	- Trip-Wire: 2
Start Items:
	* Extra Ammo
-------------------------
Description:
The Arms Specialist lacks in speed but has high health and can carry more heavy ammo than others..
-------------------------

Would you like to choose this class?
							"}
			var/anwser=input(src,"[descri]","Choose")as anything in list("Yes","No")
			if(anwser=="No")goto again
			src.class="Arms Specialist"
			src<<"Your class will be changed to 'Arms Specialist' class the next time you join."


		if("Demolitions")
			var/descri={"
Demolitions
------------------------
Health: ****
Speed: *
Items per slot:
	----Heal----
	- Spray: 0
	- T-cure: 0
	----Ammo----
	- 9mm Parabellum: 0
	- .357 Magnum: 2
	- 12 Gauge Shells: 6
	- .45 ACP: 0
	- 5.56mm NatO: 0
	- .50 CC: 0
	- (Flame/Explosive): 3
	- (Acid/Freeze): 3
	----Explosive----
	- Grenades: 8
	- Mines: 8
	- C4: 5
	- Trip-Wire: 5
Start Items:
	* Trip-Wire 2x
	* C4 2x
-------------------------
Description:
The Demolitions lacks in speed but has more health and can hold more explosives than others.
-------------------------

Would you like to choose this class?
							"}
			var/anwser=input(src,"[descri]","Choose")as anything in list("Yes","No")
			if(anwser=="No")goto again
			src.class="Demolitions"
			src<<"Your class will be changed to 'Demolitions' class the next time you join."


		if("Infiltrator")
			var/descri={"
Infiltrator
------------------------
Health: *
Speed: ***
Items per slot:
	----Heal----
	- Spray: 1
	- T-cure: 0
	----Ammo----
	- 9mm Parabellum: 4
	- .357 Magnum: 1
	- 12 Gauge Shells: 0
	- .45 ACP: 2
	- 5.56mm NatO: 0
	- .50 CC: 4
	- (Flame/Explosive): 0
	- (Acid/Freeze): 3
	----Explosive----
	- Grenades: 2
	- Mines: 2
	- C4: 0
	- Trip-Wire: 3
Start Items:
	* Spray
	* Trip-Wire
-------------------------
Description:
The Infiltrator is very fast in endurance and has a better chance at pulling off a headshot.
-------------------------

Would you like to choose this character?
							"}
			var/anwser=input(src,"[descri]","Choose")as anything in list("Yes","No")
			if(anwser=="No")goto again
			src.class="Infiltrator"
			src<<"Your class will be changed to 'Infiltrator' class the next time you join."
*/