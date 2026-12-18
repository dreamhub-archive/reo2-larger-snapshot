proc/death_zombie(var/t,var/mob/M,var/corpse)
	if(!M)return
	if(!t)killed++
	else if(t == "Red")redkills++
	else if(t == "Blue")bluekills++
	if(prob(80))
		var/moan=pick(list(SOUND_DEATH_1,SOUND_DEATH_2,SOUND_DEATH_3,SOUND_DEATH_4))
		range(3,src)<<sound(moan,0,volume=(rand(40,50))-master_vol)
	if(!corpse)
		if(!locate(/obj/blood_effects/corpse) in M.loc)
			var/icon/I = M.icon
			if(M.frozen) I = M.inis_icon
			new/obj/blood_effects/corpse(M.loc,I)
	if(prob(40) && !locate(/obj/Pickup/Items) in M.loc)
		switch(rand(1,12))
			if(1)if(prob(50))new/obj/Pickup/Items/Ammo_Light_Handgun(M.loc)
			if(2)if(prob(35))new/obj/Pickup/Items/Ammo_Shotgun(M.loc)
			if(3)if(prob(45))new/obj/Pickup/Items/Ammo_Light_Machinegun(M.loc)
			if(4)if(prob(25))new/obj/Pickup/Items/Ammo_Heavy_Machinegun(M.loc)
			if(5)if(prob(6))new/obj/Pickup/Items/Spray(M.loc)
			if(6)if(prob(12))new/obj/Pickup/Items/Ammo_Heavy_Handgun(M.loc)
			if(7)if(prob(10))new/obj/Pickup/Items/Ammo_Sniper(M.loc)
			if(8)if(prob(8))new/obj/Pickup/Items/Ammo_Sniper2(M.loc)
			if(9)if(prob(8))new/obj/Pickup/Items/Ammo_Flame(M.loc)
			if(10)if(prob(8))new/obj/Pickup/Items/Ammo_Acid(M.loc)
			if(11)if(prob(8))new/obj/Pickup/Items/Ammo_Freeze(M.loc)
			if(12)if(prob(8))new/obj/Pickup/Items/Ammo_Explosive(M.loc)
	spawn()check_killr()
	if(M.isBoss)
		if(M.client)
			M.isBoss=0
			M.isHS=1
			if(Difficulty=="Easy")M.maxhealth=rand(175,225)
			else if(Difficulty=="Medium")M.maxhealth=rand(250,300)
			else if(Difficulty=="Hard")M.maxhealth=rand(275,375)
			else if(Difficulty=="Extreme"){M.maxhealth=rand(475,575);M.isHS=0}
			var/randomer=rand(1,5)
			switch(randomer)
				if(1){M.icon='icons/Zombies/Set 1/Zombie.dmi';M.icon_state="normal[rand(1,2)]"}
				if(2){M.icon='icons/Zombies/Set 1/Zombie_1.dmi';M.icon_state="normal[rand(1,2)]"}
				if(3){M.icon='icons/Zombies/Set 1/Zombie_2.dmi';M.icon_state="normal[rand(1,2)]"}
				if(4){M.icon='icons/Zombies/Set 1/Zombie_3.dmi';M.icon_state="normal[rand(1,2)]"}
				if(5){M.icon='icons/Zombies/Set 1/Zombie_4.dmi';M.icon_state="normal"}
	if(M.frozen)
		M.frozen = 0
		M.icon = M.inis_icon
		M.inis_icon = null
	M.on_fire = 0
	M.loc=pick(spawn_zone)
	M.health=M.maxhealth
	//else del(src)


obj/effects
	bullet
		density=0
		New()
			..()
		proc/bulletime(atom/T,var/list/L)
			var/counter=get_dist(src,T)
			while(counter--)
				step_towards(src,T)
				L+=src.loc
				for(var/mob/A in src.loc)L+=A
			del(src)
/*	bullet_hole
		mouse_opacity=0
		icon='icons/effects.dmi'
		icon_state="bullet_hole"
		layer=TURF_LAYER+1.5
		New()
			var/x=rand(1,14)
			var/y=rand(1,14)
			var/i=rand(1,4)
			switch(i)
				if(1){src.pixel_x-=x;src.pixel_y+=y}
				if(2){src.pixel_x+=x;src.pixel_y+=y}
				if(3){src.pixel_x-=x;src.pixel_y-=y}
				if(4){src.pixel_x+=x;src.pixel_y-=y}
			..()
			spawn(rand(100,200))if(src)del(src)
*/
