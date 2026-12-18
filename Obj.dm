obj
	//dantum
	//	var
	//		counter = 0
	proc/Trigger()
	Zombie_Spawn
		mouse_opacity=0
		icon='icons/B_Obj.dmi'
		icon_state="corpse"
		New()
			src.dir=pick(NORTH,EAST,WEST,SOUTH)
			spawn_zone+=src.loc
			..()
			spawn(10)if(!src.icon_state)del(src)
	Door
		attackable = 1
		mouse_opacity=0
		icon='icons/B_Obj.dmi'
		var
			broken=0
		health=50
		maxhealth=50
		density=1
		opacity=1
		Door1
			Vertical
				icon_state="door_Closed"
				name="door"
			Horizontal
				icon_state="door2_Closed"
				name="door2"
		Door2
			icon_state="door3_Closed"
			name="door3"
		Death()
			src.density=0
			src.opacity=0
			src.icon_state="[src.name]_Open"
			src.loc.overlays+=src
			src.loc=null
	Secured_Stuff
		icon='icons/B_Obj.dmi'
		Big_Doors
			attackable = 1
			mouse_opacity=0
			var
				broken=0
				switch_number=0
				locked = 0
			layer=5
			Secured_Door
				health=160
				maxhealth=160
				density=1
				opacity=1
				name="Secured_Door2"
				icon_state="Secured_Door2Closed"
			Secured_Door2
				health=160
				maxhealth=160
				density=1
				opacity=0
				name="Secured_Door3"
				icon_state="Secured_Door3Closed"
			Death()
				src.density=0
				src.opacity=0
				src.icon_state="[src.name]Open"
				src.loc.overlays+=src
				src.loc=null
		Switch
			name="Control Pad"
			var
				switch_number=0
				switched=0
			icon_state="Switch down"
			verb/Press()
				set src in oview(1)
				set category=null
				var/mob/player/client/M=usr
				if(src.switched||GameOver||!M.gamein)return
				src.switched=1;spawn(20)if(src)src.switched=0
				for(var/obj/Secured_Stuff/Big_Doors/D in world)
					if(D.broken||D.locked)continue
					if(D.switch_number&&!D.broken)
						if(D.switch_number==src.switch_number)
							if(D.density)
								D.icon_state="[D.name]Open"
								flick("[D.name]Opening",D)
								spawn(8)
									D.density=0
									D.opacity = 0
							else
								D.icon_state="[D.name]Closed"
								flick("[D.name]Closing",D)
								spawn(8)
									D.density=initial(D.density)
									D.opacity=initial(D.opacity)
	Windows
		attackable = 1
		mouse_opacity=0
		opacity=0
		density=1
		health=10
		maxhealth=10
		Window
			name="window"
			icon_state="window"
			icon='icons/B_Obj.dmi'
		Window3
			name="window3"
			icon='icons/B_Obj.dmi'
			icon_state="window3"
		Death()
			orange(src,7)<<sound(SOUND_WINDOW_BREAK,0,volume=(50-master_vol))
			src.density=0
			src.icon_state="[src.name]broken"
			src.loc.overlays+=src
			src.loc=null
	effects
		Grenade
			icon='icons/Ammo.dmi'
			icon_state="grenade"
			density=1
			New(loc,dir,th,mob/p)
				src.dir=dir
				src.loc=loc
				..()
				if(th)spawn()src.Toss(p)
			proc/Toss(var/mob/p)
				walk(src,src.dir,2)
				sleep(10)
				src.density=0
				walk(src,0,0)
				sleep(5)
				src.BlowUp(2,675,p)
			Bump(atom/A)
				if(!A)return ..()
				if(istype(A,/mob))
					var/mob/player/p=A
					if(p.alignment)
						src.density=0
						walk(src,0,0)
					else src.loc=p.loc
				else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
					var/obj/O=A
					src.loc=O.loc
				else if(istype(A,/obj/Pushable_Obj))
					var/obj/O=A
					src.loc=O.loc
				else {src.density=0;walk(src,0,0)}
				..()
		LaserLead
			var
				obj/Pickup/Items/TripWire/owner
			proc/Run()
				if(!src||!src.owner)return
				while(!GameOver&&src.owner)
					var/obj/effects/Laser_Wire/L = new /obj/effects/Laser_Wire(src.loc)
					src.owner.lparts+=L
					L.owner=src.owner
					L.dir=src.dir
					if(src.x<=1||src.x>=world.maxx||src.y<=1||src.y>=world.maxy){src.owner.isSet=1;break}
					step(src,src.dir)
					sleep(1)
				del(src)
			density=1
			Bump(atom/a)
				..()
				if(ismob(a))
					src.loc = a.loc
				else
					src.owner.isSet=1
					del(src)
		Laser_Wire
			var
				obj/Pickup/Items/TripWire/owner
			icon='icons/effects.dmi'
			icon_state="laser"
			mouse_opacity=0
			New()
				..()
			Trigger(var/mob/M)
				if(src.owner && src.owner.owner != M)
					if(src.owner.isSet)
						src.owner.Trigger()
		Target
			icon='icons/target.dmi'
			mouse_opacity=0
			icon_state="tar_green"
			layer=5
		Bit
			icon='icons/effects.dmi'
			mouse_opacity=0
			New()
				..()
				flick("bit",src)
				spawn(10)del(src)
		Hazards
			Flame
				layer=3
				icon='icons/effects.dmi'
				icon_state="flame"
				mouse_opacity=0
				luminosity=1
				New()
					..()
					spawn(rand(62,80))del(src)
			S_Flame
				layer=2.99
				icon='icons/effects.dmi'
				icon_state="s-flame"
				mouse_opacity=0
				luminosity=1
				New()
					var/x=rand(1,10)
					var/y=rand(1,9)
					var/i=rand(1,4)
					switch(i)
						if(1){src.pixel_x-=x;src.pixel_y+=y}
						if(2){src.pixel_x+=x;src.pixel_y+=y}
						if(3){src.pixel_x-=x;src.pixel_y-=y}
						if(4){src.pixel_x+=x;src.pixel_y-=y}
					..()
					spawn(rand(40,70))del(src)
		bullet_hole
			mouse_opacity=0
			icon='icons/effects.dmi'
			icon_state="bullet_hole"
			layer=TURF_LAYER+1.5
			New(loc,px,py)
				if(!px&&!py)
					var/x=rand(1,7)
					var/y=rand(1,7)
					var/i=rand(1,4)
					switch(i)
						if(1){src.pixel_x-=x;src.pixel_y+=y}
						if(2){src.pixel_x+=x;src.pixel_y+=y}
						if(3){src.pixel_x-=x;src.pixel_y-=y}
						if(4){src.pixel_x+=x;src.pixel_y-=y}
				else
					src.pixel_x=(px-16)
					src.pixel_y=(py-17)
				..()
				flick("bullet_holeflick",src)
				spawn(rand(100,200))del(src)
		spurt_acid
			icon = 'icons/spatters.dmi'
			New(loc,dirs)
				spawn()
					src.dir = dirs
					src.loc = get_step(loc,dir)
					flick("spray2",src)
					sleep(6)
					del(src)
		spray_freeze
			icon = 'icons/spatters.dmi'
			New(loc,dirs)
				spawn()
					src.dir = dirs
					src.loc = get_step(loc,dir)
					flick("spray3",src)
					sleep(6)
					del(src)
	Pushable_Obj
		attackable = 1
		New()
			for(var/obj/Pushable_Obj/P in src.loc)
				if(P==src)continue
				del(P)
			..()
			src.health=initial(src.health)
		var/pulled=0
		mouse_opacity=0
		Destroyable
			DeskChair
				icon='icons/B_Turfs.dmi'
				icon_state="desk_s"
				health=45
				maxhealth=45
				density=1
				NORTH
					icon_state="desk_n"
				WEST
					icon_state="desk_w"
				EAST
					icon_state="desk_e"
				Death()
					src.density=0
					src.icon_state="desk_gone"
					src.loc.overlays+=src
					src.loc=null
			Barricade
				icon='icons/Obj.dmi'
				icon_state="Barricade(1)"
				density=1
				health=50
				maxhealth=50
				Death()
					src.density=0
					src.icon_state="Barricade(1)_gone"
					src.loc.overlays+=src
					src.loc=null
			Barricade2
				icon='icons/Obj.dmi'
				icon_state="Barricade(2)"
				density=1
				health=50
				maxhealth=50
				Death()
					src.density=0
					src.icon_state="Barricade(2)_gone"
					src.loc.overlays+=src
					src.loc=null
		Pushable
			health=60
			maxhealth=60
			GarbageBox
				icon='icons/turfs.dmi'
				icon_state="GarbageBox"
				name = "GarbageBox"
				density=1
			GarbageBox2
				icon='icons/turfs.dmi'
				icon_state="GarbageBox2"
				name = "GarbageBox2"
				density=1
			Death()
				src.density=0
				src.icon_state="[src.name]dest"
				src.loc.overlays+=src
				src.loc=null
		verb
			Pull()
				set category=null
				set src in oview(1)
				var/mob/player/client/M=usr
				if(!(src in oview(1,M)))return
				if(GameOver||nomounting||M.incar||M.driver||!M.gamein||!src.density||src.pulled)return
				var/PO = locate(/obj/Pushable_Obj) in M.loc
				if(PO)return
				PO = locate(/obj/Destructable_Obj) in M.loc
				if(PO)return
				if(M.loc.loc.tag == "/area/Block_Blockades")return
				src.pulled = 1
				spawn(5) src.pulled = 0
				src.loc = M.loc
			Jump_On()
				set category=null
				set src in oview(1)
				var/mob/player/client/M=usr
				if(!(src in oview(1,M)))return
				if(GameOver||nomounting||M.incar||M.driver||!M.gamein||!src.density||src.pulled)return
				M.loc=src.loc
	Destructable_Obj
		attackable = 1
		Chainlink_Fence
			density=1
			health=60
			icon='icons/B_Turfs.dmi'
			icon_state="fence1"
			NORTH
				icon_state="fence1"
			SOUTHWEST
				icon_state="fence2"
			WEST
				icon_state="fence3"
			EAST
				icon_state="fence4"
			SOUTHEAST
				icon_state="fence5"
			Death()
				src.density=0
				src.icon_state="fence_down"
				src.loc.overlays+=src
				src.loc=null
			verb/Jump_Over()
				set category=null
				set src in oview(1)
				var/mob/player/client/M=usr
				if(!(src in oview(1,M)))return
				if(GameOver||nomounting||M.incar||M.driver||!M.gamein||!src.density)return
				M.loc=src.loc
	blood_effects
		corpse
			mouse_opacity=0
			New(turf/loc,icon/I)
				..()
				src.loc=loc
				src.dir=pick(NORTH,EAST,WEST,SOUTH)
				src.icon=I
				src.icon_state="corpse"
				spawn(rand(240,360))del(src)
		chunks
			mouse_opacity=0
			icon='icons/chunks.dmi'
			New(loc)
				..()
				spawn()
					src.icon_state = "c([rand(1,5)])"
					src.dir = pick(list(EAST,NORTH,SOUTH,WEST,NORTHWEST,NORTHEAST,SOUTHEAST,SOUTHWEST))
					var/count = rand(2,4)
					while(count--)
						var/turf/T = get_step(src,src.dir)
						if(!T||T.density)break
						step_towards(src,T)
						sleep(1)
					spawn(rand(300,400))del(src)
		blood
			icon = 'icons/blooded.dmi'
			layer = TURF_LAYER+1
			New()
				src.pixel_x=rand(-4,4)
				src.pixel_y=rand(-4,4)
				src.icon_state = pick("ul","u","ur","l","c","r","dl","d","dr")
				..()
				spawn()
					spawn(rand(120,200)) del(src)
	/*	splatter
			icon = 'icons/spatters.dmi'
			layer = 4
			New()
				src.pixel_x=rand(-3,3)
				src.pixel_y=rand(-3,3)
				..()
				spawn()
					flick("splat",src)
					sleep(4)
					del(src)*/
	name
		icon='icons/text.dmi'
		icon_state=""
		density=0
		layer=MOB_LAYER+99998
		pixel_y=-13
	healthbar
		icon='icons/hparamater.dmi'
		icon_state="Fine"
		density=0
		layer=MOB_LAYER+99997
		pixel_y=-2
	projectiles
		var
			mob/player/client/owner = null
			isblow = 0
			speed = 0
			atom/target = null
		density = 1
		rocket
			icon='icons/projectiles.dmi'
			icon_state="rocket"
			speed = 1
			Bump(atom/A)
				..()
				var/blow = 0
				if(istype(A,/mob/player))
					var/mob/player/p=A
					if(!p.gamein)blow = 1
					else src.loc=p.loc
				else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
					var/obj/O=A
					src.loc=O.loc
				else if(istype(A,/obj/Pushable_Obj))
					var/obj/O=A
					src.loc=O.loc
				else blow = 1
				if(blow && !src.isblow)
					src.isblow = 1
					src.density = 0
					src.BlowUp(3,2000,src.owner)
		flame
			icon='icons/projectiles.dmi'
			icon_state="flame"
			speed = 1
			Bump(atom/A)
				..()
				var/blow = 0
				if(istype(A,/mob/player))
					var/mob/player/p=A
					if(!p.gamein)blow = 1
					else src.loc=p.loc
				else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
					var/obj/O=A
					src.loc=O.loc
				else if(istype(A,/obj/Pushable_Obj))
					var/obj/O=A
					src.loc=O.loc
				else blow = 1
				if(blow && !src.isblow)
					src.isblow = 1
					src.density = 0
					src.icon_state=null
					var/team
					if(src.owner.team)
						team = src.owner.team
					flick("explosive-e",src)
					src.CreateFire()
					if(istype(A,/mob))
						var/mob/M = A
						if(M.alignment)
							var/dmg = (500-M.resistance["fire"])
							if(dmg<0)dmg=0
							M.health-=dmg
							if(M.health<=0)
								if(src.owner)src.owner.kills++
								new/obj/effects/Hazards/Flame(M.loc)
								death_zombie(team,M)
							else spawn()A.on_fire(4, 40,src.owner)
					if(istype(A,/obj/Windows))
						A.Death()
					sleep(12)
					del(src)
		freeze
			icon='icons/projectiles.dmi'
			icon_state="freeze"
			speed = 1
			Bump(atom/A)
				..()
				var/blow = 0
				if(istype(A,/mob/player))
					var/mob/player/p=A
					if(!p.gamein)blow = 1
					else src.loc=p.loc
				else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
					var/obj/O=A
					src.loc=O.loc
				else if(istype(A,/obj/Pushable_Obj))
					var/obj/O=A
					src.loc=O.loc
				else blow = 1
				if(blow && !src.isblow)
					src.isblow = 1
					src.density = 0
					src.icon_state = null
					flick("freeze-e",src)
					var/dir2 = turn(src.dir,45)
					var/dir3 = turn(src.dir,-45)
					new/obj/effects/spray_freeze(src.loc,src.dir)
					new/obj/effects/spray_freeze(src.loc,dir2)
					new/obj/effects/spray_freeze(src.loc,dir3)
					for(var/atom/movable/N in oview(1,src))
						if(!N||!N.density)continue
						if(get_dir(src,N) == src.dir||get_dir(src,N) == dir2||get_dir(src,N) == dir3)
							if(istype(N,/mob))
								var/mob/M = N
								if(M.alignment)
									M.is_frozen(160)
					sleep(12)
					del(src)
		acid
			icon='icons/projectiles.dmi'
			icon_state="acid"
			speed = 1
			Bump(atom/A)
				..()
				var/blow = 0
				if(istype(A,/mob/player))
					var/mob/player/p=A
					if(!p.gamein)blow = 1
					else src.loc=p.loc
				else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
					var/obj/O=A
					src.loc=O.loc
				else if(istype(A,/obj/Pushable_Obj))
					var/obj/O=A
					src.loc=O.loc
				else blow = 1
				if(blow && !src.isblow)
					src.isblow = 1
					src.density = 0
					src.icon_state=null
					var/team
					if(src.owner.team)
						team = src.owner.team
					flick("acid-e",src)
					var/dir2 = turn(src.dir,45)
					var/dir3 = turn(src.dir,-45)
					new/obj/effects/spurt_acid(src.loc,src.dir)
					new/obj/effects/spurt_acid(src.loc,dir2)
					new/obj/effects/spurt_acid(src.loc,dir3)
					for(var/atom/movable/N in oview(1,src))
						if(!N||!N.density)continue
						if(get_dir(src,N) == src.dir||get_dir(src,N) == dir2||get_dir(src,N) == dir3)
							if(istype(N,/mob))
								var/mob/M = N
								if(M.alignment)
									var/dmg = (500-M.resistance["acid"])
									if(dmg<0)dmg=0
									M.health-=dmg
									if(M.health<=0)
										if(src.owner)src.owner.kills++
										death_zombie(team,M)
							if(istype(N,/obj/Windows))
								N.Death()
					sleep(12)
					del(src)
		explosive
			icon='icons/projectiles.dmi'
			icon_state="explosive"
			speed = 1
			Bump(atom/A)
				..()
				var/blow = 0
				if(istype(A,/mob/player))
					var/mob/player/p=A
					if(!p.gamein)blow = 1
					else src.loc=p.loc
				else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
					var/obj/O=A
					src.loc=O.loc
				else if(istype(A,/obj/Pushable_Obj))
					var/obj/O=A
					src.loc=O.loc
				else blow = 1
				if(blow && !src.isblow)
					src.isblow = 1
					src.density = 0
					src.BlowUp(2,675,src.owner)
		New(loc)
			..()
		proc/projectile_loop()
			while(!src.isblow)
				if(src.x<=1||src.x>=world.maxx||src.y<=1||src.y>=world.maxy)del(src)
				else {step(src,src.dir);sleep(src.speed)}
	obj_spawners
		item
			New()
				..()
				var/spawn_num = rand(1,2)
				while(spawn_num--)
					var/rand_chance = rand(1,136)
					switch(rand_chance)
						if(1 to 30)
							for(var/i=1,i<=4,i++)
								new/obj/Pickup/Items/Ammo_Light_Handgun(src.loc)
						if(31 to 38)
							for(var/i=1,i<=4,i++)
								new/obj/Pickup/Items/Ammo_Heavy_Handgun(src.loc)
						if(39 to 58)
							for(var/i=1,i<=3,i++)
								new/obj/Pickup/Items/Ammo_Shotgun(src.loc)
						if(59 to 76)
							for(var/i=1,i<=4,i++)
								new/obj/Pickup/Items/Ammo_Light_Machinegun(src.loc)
						if(77 to 92)
							for(var/i=1,i<=4,i++)
								new/obj/Pickup/Items/Ammo_Heavy_Machinegun(src.loc)
						if(93 to 99)
							for(var/i=1,i<=2,i++)
								new/obj/Pickup/Items/Ammo_Sniper(src.loc)
						if(100 to 104)
							for(var/i=1,i<=2,i++)
								new/obj/Pickup/Items/Ammo_Sniper2(src.loc)
						if(105 to 110)
							for(var/i=1,i<=2,i++)
								new/obj/Pickup/Items/Ammo_Flame(src.loc)
						if(111 to 106)
							for(var/i=1,i<=2,i++)
								new/obj/Pickup/Items/Ammo_Acid(src.loc)
						if(107 to 122)
							for(var/i=1,i<=2,i++)
								new/obj/Pickup/Items/Ammo_Freeze(src.loc)
						if(123 to 127)
							for(var/i=1,i<=2,i++)
								new/obj/Pickup/Items/Ammo_Explosive(src.loc)
						if(128 to 131)
							for(var/i=1,i<=2,i++)
								new/obj/Pickup/Items/Spray(src.loc)
						if(132 to 136)
							for(var/i=1,i<=4,i++)
								new/obj/Pickup/Items/C4(src.loc)
		weapon
			New()
				..()
				var/rand_chance = rand(1,64)
				switch(rand_chance)
					if(1 to 20)
						switch(rand(1,2))
							if(1)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/M92F_Custom_Handgun(src.loc)
							if(2)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/VP07(src.loc)
					if(21 to 23)
						new/obj/Pickup/Guns/Magnum(src.loc)
					if(24 to 34)
						switch(rand(1,3))
							if(1)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/Spaz_12(src.loc)
							if(2)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/Pump_Shotgun(src.loc)
							if(3)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/Sawnoff(src.loc)
					if(35 to 45)
						switch(rand(1,4))
							if(1)
								for(var/i=1,i<=3,i++)
									new/obj/Pickup/Guns/MAC11_SubMachine_Gun(src.loc)
							if(2)
								for(var/i=1,i<=3,i++)
									new/obj/Pickup/Guns/MP5(src.loc)
							if(3)
								for(var/i=1,i<=3,i++)
									new/obj/Pickup/Guns/UMP45(src.loc)
							if(4)
								for(var/i=1,i<=3,i++)
									new/obj/Pickup/Guns/Uzi(src.loc)
					if(46 to 56)
						switch(rand(1,6))
							if(1)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/Assualt_Rifle(src.loc)
							if(2)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/M4_Carbine(src.loc)
							if(3)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/M16(src.loc)
							if(4)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/AK_47(src.loc)
							if(5)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/AUG(src.loc)
							if(6)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/G3SG1(src.loc)
					if(57 to 60)
						switch(rand(1,2))
							if(1)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/Ultimax_100_MK4_LMG(src.loc)
							if(2)
								for(var/i=1,i<=2,i++)
									new/obj/Pickup/Guns/M249(src.loc)
					if(61 to 64)
						for(var/i=1,i<=2,i++)
							new/obj/Pickup/Guns/MosinNagant(src.loc)
