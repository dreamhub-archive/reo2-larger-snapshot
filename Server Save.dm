//This will be the code for all the servers for the game.(Not the one with the savefiles).

var/const/CENTRAL_SERVER_ADDRESS="byond://142.161.196.20:11115"
var/const/SAVE_FOLDER="save"
var/const/PASSWORD="ILYCAITLYN44"
/*
mob/verb
	Encrypted_Password(password as text)
		world<<"PASSWORD=[password]"
		world<<"ENCRYPTED_PASSWORD=[md5(password)]"
*/
proc
	Delete_Savefile(key)
		var/list/topic = list("password"="[md5(PASSWORD)]", "action" = "delete", "save_folder" = "[SAVE_FOLDER]", "key" = "[key]")
		var/rc = world.Export("[CENTRAL_SERVER_ADDRESS]?[list2params(topic)]")
		if(rc)return 1
mob/player/client/proc
	save_game(var/ms)
		if(src.isSaving)return
		src.isSaving=1
		var/savefile/F = new
		src.item_save = new/list()
		for(var/obj/Pickup/Guns/G in src.contents)
			src.item_save += G
		F["#^&&^#"]<<src.cash
		F["DEDEEDE"]<<src.chest
		F["!!!!!!!"]<<src.item_save
		F["KKLLKK"]<<src.maxitems
		F["NNNNFFFFNNNN"]<<src.chest_capacity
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
		var/list/topic = list("password"="[md5(PASSWORD)]", "action" = "save", "save_folder" = "[SAVE_FOLDER]", "key" = "[src.key]", "player_src"="\ref[src]")
		var/sc = world.Export("[CENTRAL_SERVER_ADDRESS]?[list2params(topic)]",F)
		if(sc && !ms) src<<"* Saved."
		else
			if(!ms)src<<"* Error while trying to save your game. Contact the owner of the game."
		src.isSaving = 0
	load_game(savefile/F)
		if(F)
			F["#^&&^#"]>>src.cash
			F["DEDEEDE"]>>src.chest
			F["!!!!!!!"]>>src.item_save
			F["KKLLKK"]>>src.maxitems
			F["NNNNFFFFNNNN"]>>src.chest_capacity
			F["*(())*"]>>src.hash
			if(!src.hash||src.hash!=hashme(src))
				Delete_Savefile(src.ckey)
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
		else
			var/list/topic = list("password"="[md5(PASSWORD)]", "action" = "load", "save_folder" = "[SAVE_FOLDER]", "key" = "[src.key]", "player_src"="\ref[src]")
			var/sc = world.Export("[CENTRAL_SERVER_ADDRESS]?[list2params(topic)]")
			if(!sc)
				src.pick_character()
				src.music=1
				src.cash=1500
				src.maxitems=6
				if(src.gender=="female")src.contents+=new/obj/Pickup/Guns/M92F_Custom_Handgun
				else src.contents+=new/obj/Pickup/Guns/VP07
				src.save_game()

world/Topic(href,address)
	var/T[] = params2list(href)
	switch(T["action"])
		if("send")
			var/savefile/F=new(Import())
			var/mob/player/client/M=locate(T["player_src"])
			if(M)M.load_game(F)
	return ..()

