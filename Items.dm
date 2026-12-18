obj/Special
	Item
		Detonator
			var/clicked=0
			icon = 'icons/Weapon.dmi'
			icon_state="Detonator"
			DblClick()
				var/mob/player/client/p=usr
				if(!p.gamein||GameOver||clicked)return
				src.clicked=1;spawn(20)if(src)src.clicked=0
				for(var/obj/Pickup/Items/C4/C in world)
					if(GameOver)break
					if(C.armed&&C.owner==p.key)
						C.BlowUp(2,675,p)
						sleep(10)

obj/Pickup
	tmp
		icon
		icon_state
	var/tmp
		cost = 100
	Guns
		var
			clip_level = 0
			firerate_level = 0
			gunpower_level = 0
			reloadtime_level = 0
			clip_level_cost = 100
			firerate_level_cost = 100
			gunpower_level_cost = 100
			reloadtime_level_cost = 100
			firerate = 10
			reload_time = 0
			fire_power = 0
			mclip = 0
			tmp
				//*****************************************
				clip = 0
				ammo = 0					//dont mess with this.
				maxammo = 0				//dont mess with this.
				//the above is not to be messed with
				//*****************************************
				can_upgrade_fr = 1 			//can we upgrade the guns fire-rate?         0 - No ** 1 - Yes
				can_upgrade_rs = 1			//can we upgrade the guns reload speed?      0 - No ** 1 - Yes
				can_upgrade_fp = 1			//can we upgrade the guns fire power?        0 - No ** 1 - Yes
				can_upgrade_cc = 1			//can we upgrade the guns clip capacity?     0 - No ** 1 - Yes
				overlay_add = null			//the weapon icon to add over our character.
				flicker = null				//the flick state for when we fore the gun.(ex: he moves a little bit when he fires a gun)
				reload_sound = null			//what does the gun sound liek when we reload it?
				shell_reload_sound = null			//what does the gun sound liek when we reload it?
				fire_sound = null			//what does the gun sound liek when we fire it?
				ammo_type = null			//what type of ammo does this gun use?
				sound_wav = 60				//how loud should it be?
				//*****************************************
				at = null/* what is the weapons ammo type?
					1 - 9mm Parabellum Rounds
					2 - .357 Magnum Rounds
					3 - 12 Gauge Shells
					4 - .45 ACP Rounds
					5 - 5.56mm NatO Rounds*/
				//*****************************************
				stype = 3/*what shooting type is the weapon?
					1 - single fire
					2 - 3 - burst fire
					3 - full-auto
					4 - shotgun blast*/
				//*****************************************
				fshoot = 0					//no description.
				duableg = 0					//can we dualwield this gun?                    0 - No ** 1 - Yes
				spread = 0					//does it spread and hit more than 1 target?    0 - No ** 1 - Yes
				ammo_path = null			//ammo it uses again but more defind.
				range = 16
				sniper = 0
				projectile = null
				grenade_launcher = null
				is_discard = 0
				list
					upgrade_fp=list(1=12,2=14,3=16,4=18,5=20)
					upgrade_rs=list(1=12,2=14,3=16,4=18,5=20)
					upgrade_mc=list(1=12,2=14,3=16,4=18,5=20)
					upgrade_fr=list(1=12,2=14,3=16,4=18,5=20)
		proc
			identify_ammo(var/mob/player/client/M, rload_type)
				if(!rload_type)
					if(src.grenade_launcher)
						switch(src.projectile)
							if(/obj/projectiles/acid)
								src.clip = M.otherammo["Acid"]
								src.ammo = M.ammo["Acid Rounds"]
							if(/obj/projectiles/flame)
								src.clip = M.otherammo["Flame"]
								src.ammo = M.ammo["Flame Rounds"]
							if(/obj/projectiles/freeze)
								src.clip = M.otherammo["Freeze"]
								src.ammo = M.ammo["Freeze Rounds"]
							if(/obj/projectiles/explosive)
								src.clip = M.otherammo["Explosive"]
								src.ammo = M.ammo["Explosive Rounds"]
					else
						if(src.sniper)
							M.sniper_range = src.range
						src.ammo = M.ammo["[src.ammo_type]"]
				else
					if(src.grenade_launcher)
						switch(src.projectile)
							if(/obj/projectiles/acid)
								M.otherammo["Acid"] = src.clip
								M.ammo["Acid Rounds"] = src.ammo
							if(/obj/projectiles/flame)
								M.otherammo["Flame"] = src.clip
								M.ammo["Flame Rounds"] = src.ammo
							if(/obj/projectiles/freeze)
								M.otherammo["Freeze"] = src.clip
								M.ammo["Freeze Rounds"] = src.ammo
							if(/obj/projectiles/explosive)
								M.otherammo["Explosive"] = src.clip
								M.ammo["Explosive Rounds"] = src.ammo
					else
						if(src.sniper)
							if(M.sniper_mode)
								M.sniper_range=16
								M.sniper_mode=0
								M.client.eye=M
								M.eye_x=10
								M.eye_y=10
								M.eye_z=1
						M.ammo["[src.ammo_type]"] = src.ammo
			/*	switch(src.at)
					if(1)
						if(!rload_type){src.ammo = M.ammo["9mm Parabellum Rounds"];src.maxammo = MAXLHAMMO}
						else M.ammo["9mm Parabellum Rounds"] = src.ammo
					if(2)
						if(!rload_type){src.ammo = M.ammo[".357 Magnum Rounds"];src.maxammo = MAXHHAMMO}
						else M.ammo[".357 Magnum Rounds"] = src.ammo
					if(3)
						if(!rload_type){src.ammo = M.ammo["12 Gauge Shells"];src.maxammo = MAXSGAMMO}
						else M.ammo["12 Gauge Shells"] = src.ammo
					if(4)
						if(!rload_type){src.ammo = M.ammo[".45 ACP Rounds"];src.maxammo = MAXACPAMMO}
						else M.ammo[".45 ACP Rounds"] = src.ammo
					if(5)
						if(!rload_type){src.ammo = M.ammo["5.56mm NatO Rounds"];src.maxammo = MAXNATOAMMO}
						else M.ammo["5.56mm NatO Rounds"] = src.ammo
					if(6)
						if(!rload_type){src.ammo = M.ammo["7.62x54mmR Rounds"];src.maxammo = MAXMMRAMMO}
						else M.ammo["7.62x54mmR Rounds"] = src.ammo
					if(7)
						if(!rload_type){src.ammo = M.ammo["Rockets"];src.maxammo = MAXROCKETAMMO}
						else M.ammo["Rockets"] = src.ammo*/
			check_upgrades()
				//if(src.can_upgrade_fr)
				if(src.firerate<src.upgrade_fr[length(src.upgrade_fr)])return 1
				//if(src.can_upgrade_rs)
				if(src.reload_time<src.upgrade_rs[length(src.upgrade_rs)])return 1
				//if(src.can_upgrade_fp)
				if(src.fire_power>src.upgrade_fp[length(src.upgrade_fp)])return 1
				//if(src.can_upgrade_cc)
				if(src.mclip>src.upgrade_mc[length(src.upgrade_mc)])return 1
				if(src.clip>(src.mclip+1))return 1
			check_reset()
				if(src.reload_time!=initial(src.reload_time)||src.mclip!=initial(src.mclip)||src.firerate!=initial(src.firerate)||src.fire_power!=initial(src.fire_power)||src.clip!=initial(src.clip))
					src.clip_level=initial(src.clip_level)
					src.firerate_level=initial(src.firerate_level)
					src.gunpower_level=initial(src.gunpower_level)
					src.reloadtime_level=initial(src.reloadtime_level)
					src.clip_level_cost=initial(src.clip_level_cost)
					src.firerate_level_cost=initial(src.firerate_level_cost)
					src.gunpower_level_cost=initial(src.gunpower_level_cost)
					src.reloadtime_level_cost=initial(src.reloadtime_level_cost)
					src.firerate=initial(src.firerate)
					src.reload_time=initial(src.reload_time)
					src.fire_power=initial(src.fire_power)
					src.mclip=initial(src.mclip)
					if(src.clip>src.mclip)src.clip=src.mclip
					return 1
			Equip_Proc(var/mob/player/client/M)
				if(!M||!M.client)return
				if(!M.weapon&&!M.weapon2)
					src.identify_ammo(M)
					src.suffix="[src.clip]/[src.mclip]"
					M.overlays+=src.overlay_add
					M.weapon=src
					M.lastclipn=10000
					M.hideunhide_hud(1,2,"Clip")
					if(M.inventory)M.updateihud(1,1)
					M<<sound(SOUND_CLICK,0,0,0,volume=(40-master_vol))
				else if(M.weapon&&!M.weapon2)
					if(src==M.weapon)
						src.identify_ammo(M,1)
						src.suffix=null
						M.overlays-=src.overlay_add
						M.weapon=null
						M.lastclipn=10000
						M.hideunhide_hud(2,2,"Clip")
						M.reset_shud("Clip")
						if(M.inventory)M.updateihud(1,1)
						M<<sound(SOUND_CLICK,0,0,0,volume=(40-master_vol))
					else if(src.type==M.weapon.type&&src.duableg)
						src.suffix="[src.clip]/[src.mclip]"
						M.overlays+=src.overlay_add
						M.weapon2=src
						M.lastclipn2=10000
						M.hideunhide_hud(1,2,"Clip2")
						if(M.inventory)M.updateihud(1,1)
						M<<sound(SOUND_CLICK,0,0,0,volume=(40-master_vol))
					else
						M.weapon.identify_ammo(M,1)
						M.weapon.suffix=null
						M.overlays-=M.weapon.overlay_add
						M.weapon=null
						src.identify_ammo(M)
						src.suffix="[src.clip]/[src.mclip]"
						M.overlays+=src.overlay_add
						M.weapon=src
						M.lastclipn=10000
						if(M.inventory)M.updateihud(1,1)
						M<<sound(SOUND_CLICK,0,0,0,volume=(40-master_vol))
				else if(M.weapon&&M.weapon2)
					if(src==M.weapon)
						src.identify_ammo(M,1)
						src.suffix=null
						M.overlays-=src.overlay_add
						M.weapon=null
						for(var/obj/Pickup/Guns/G in M.contents)
							if(G==M.weapon2){M.weapon2=null;M.weapon=G;break}
						M.weapon.identify_ammo(M)
						M.lastclipn=10000
						M.lastclipn2=10000
						M.hideunhide_hud(2,2,"Clip2")
						M.reset_shud("Clip2")
						if(M.inventory)M.updateihud(1,1)
						M<<sound(SOUND_CLICK,0,0,0,volume=(40-master_vol))
					else if(src==M.weapon2)
						src.suffix=null
						M.overlays-=src.overlay_add
						M.weapon2=null
						M.lastclipn2=10000
						M.hideunhide_hud(2,2,"Clip2")
						M.reset_shud("Clip2")
						if(M.inventory)M.updateihud(1,1)
						M<<sound(SOUND_CLICK,0,0,0,volume=(40-master_vol))
					else if(src.type!=M.weapon.type)
						M.weapon.identify_ammo(M,1)
						M.weapon.suffix=null
						M.overlays-=M.weapon.overlay_add
						M.weapon=null
						if(M.weapon2){M.weapon2.suffix=null;M.overlays-=M.weapon2.overlay_add;M.weapon2=null;M.hideunhide_hud(2,2,"Clip2");M.lastclipn2=10000;M.reset_shud("Clip2")}
						src.identify_ammo(M)
						src.suffix="[src.clip]/[src.mclip]"
						M.overlays+=src.overlay_add
						M.weapon=src
						M.lastclipn=10000
						if(M.inventory)M.updateihud(1,1)
						M<<sound(SOUND_CLICK,0,0,0,volume=(40-master_vol))
					else M<<"Unequip your current weapons."
		Glock_18
			name = "Glock 18"
			icon_state = "Glock 18"
			icon = 'icons/Weapon.dmi'
			clip=15
			mclip=15
			maxammo = MAXLHAMMO
			firerate=8
			fire_power=27
			reload_time=18
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_GLOCK18_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Weapon/Glock18.dmi'
			sound_wav=65
			duableg=1
			at=1
			cost=2220
			clip_level_cost=300
			upgrade_mc=list(1=17,2=19,3=31,4=33)
			upgrade_fr=list(1=7.5,2=7,3=6.5,4=6,5=5)
			upgrade_fp=list(1=28,2=29,3=30,4=31,5=32,6=33,7=34)
			upgrade_rs=list(1=17,2=16,3=15.5,4=14,5=10)
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				if(src.mclip<=30){M<<"You need a extended clip of '30'.";return}
				var/list/firel=list("Single Shot"=3,"3-Burst Shot"=2)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer)return
				if(!(src in M))return
				src.stype=answer
		M92F_Custom_Handgun
			name = "M92F Custom Handgun"
			icon = 'icons/Weapon.dmi'
			icon_state = "M92F Custom Handgun"
			clip=8
			mclip=8
			maxammo = MAXLHAMMO
			firerate=7.50
			fire_power=30
			reload_time=13
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_M92F_CUSTOM_HANDGUN_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Weapon/CustomH.dmi'
			sound_wav=60
			duableg=1
			at=1
			cost=1845
			upgrade_mc=list(1=10,2=12,3=14,4=16)
			upgrade_fr=list(1=7,2=6.5,3=6,4=5.5,5=4.6)
			upgrade_fp=list(1=31,2=32,3=33,4=34,5=35,6=36)
			upgrade_rs=list(1=11,2=9.5,3=8.5,4=7)
		VP07
			name = "VP07"
			icon = 'icons/Weapon.dmi'
			icon_state = "VP07"
			clip=10
			mclip=10
			maxammo = MAXLHAMMO
			firerate=9.50
			fire_power=28
			reload_time=14
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_M92F_CUSTOM_HANDGUN_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Weapon/VP07.dmi'
			sound_wav=60
			duableg=1
			at=1
			cost=1858
			upgrade_mc=list(1=12,2=14,3=16,4=18,5=20)
			upgrade_fr=list(1=8,2=7.5,3=7,4=6.5,5=6)
			upgrade_fp=list(1=29,2=30,3=31,4=32,5=33,6=34)
			upgrade_rs=list(1=13,2=12,3=11.5,4=10,5=8)
		Magnum
			name = "Desert Eagle 5.0AE"
			icon = 'icons/Weapon.dmi'
			icon_state = "Mag"
			clip=7
			mclip=7
			maxammo = MAXHHAMMO
			clip_level=1
			gunpower_level_cost=200
			firerate=14
			fire_power=175
			reload_time=34
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_DESERT_EAGLE
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Handgun
			ammo_type=".357 Magnum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Weapon/DEagle.dmi'
			sound_wav=50
			at=2
			stype=3
			cost=2653
			upgrade_mc=list(1=7)
			upgrade_fr=list(1=13,2=12,3=11,4=10,5=8)
			upgrade_fp=list(1=185,2=190,3=200,4=210,5=220)
			upgrade_rs=list(1=32,2=26,3=24,4=20,5=18)
			can_upgrade_cc = 0
		Spaz_12
			name = "Spaz 12 Gauge"
			icon = 'icons/Weapon.dmi'
			icon_state = "Spaz_12"
			clip=8
			mclip=8
			maxammo = MAXSGAMMO
			firerate=14
			fire_power=12
			reload_time=30
			reload_sound=SOUND_SHOTGUN_RELOAD
			shell_reload_sound=SOUND_SPAZ_12_RELOAD
			fire_sound=SOUND_SPAZ_12_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Weapon/Spaz12.dmi'
			sound_wav=70
			at=3
			cost=2640
			upgrade_mc=list(1=9,2=10,3=11,4=12,5=14)
			upgrade_fr=list(1=12,2=11,3=10,4=9,5=8)
			upgrade_fp=list(1=13,2=14,3=15,4=16)
			upgrade_rs=list(1=26,2=24,3=23,4=22,5=18)
			firerate_level_cost=200
			gunpower_level_cost=200
			stype = 4
			spread = 1
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single-Action"=4,"Double-Action"=5)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer
		Pump_Shotgun
			name = "Pump Shotgun"
			icon = 'icons/Weapon.dmi'
			icon_state = "PumpShotgun"
			clip=6
			mclip=6
			maxammo = MAXSGAMMO
			firerate=14
			fire_power=14
			reload_time=28
			reload_sound=SOUND_PUMP_1
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_M3
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Weapon/PumpShotgun.dmi'
			sound_wav=60
			at=3
			cost=2663
			gunpower_level_cost=200
			reloadtime_level_cost=200
			upgrade_mc=list(1=8,2=10,3=12)
			upgrade_fr=list(1=13,2=12.5,3=11,4=10)
			upgrade_fp=list(1=15,2=16,3=17,4=18)
			upgrade_rs=list(1=24,2=22,3=20,4=18,5=16)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			stype = 4
			spread = 1
		Sawnoff
			name = "Sawnoff"
			icon = 'icons/Weapon.dmi'
			icon_state = "Sawnoff"
			clip=2
			mclip=2
			maxammo=MAXSGAMMO
			firerate=11
			fire_power=12
			reload_time=20
			reload_sound=SOUND_SAWNOFF_RELOAD
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_SAWNOFF_FIRE
			ammo_type="12 Gauge Shells"
			flicker="ShootingHandgun"
			overlay_add='Weapon/Sawnoff.dmi'
			sound_wav=60
			at=3
			cost=2560
			gunpower_level_cost=200
			reloadtime_level_cost=200
			firerate_level_cost=200
			can_upgrade_cc=0
			clip_level=1
			upgrade_mc=list(1=2)
			upgrade_fr=list(1=10,2=9.5,3=8)
			upgrade_fp=list(1=13,2=14,3=15,4=16,5=17)
			upgrade_rs=list(1=18,2=17,3=16,4=14,5=12)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			duableg=1
			stype = 4
			spread = 1
		MAC11_SubMachine_Gun
			name = "MAC11 Sub-Machine Gun"
			icon = 'icons/Weapon.dmi'
			icon_state = "7"
			clip=30
			mclip=30
			maxammo = MAXACPAMMO
			firerate=1
			fire_power=24
			reload_time=26
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_SUB_MAC
			ammo_type=".45 ACP Rounds"
			flicker="ShootingMachineL"
			overlay_add='Weapon/Mac_Sub.dmi'
			sound_wav=55
			at=4
			cost=2270
			clip_level_cost=220
			firerate_level=1
			upgrade_mc=list(1=34,2=36,3=40)
			upgrade_fp=list(1=25,2=26,3=27,4=28,5=29,6=30)
			upgrade_rs=list(1=24,2=22,3=20,4=18,5=14)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			ammo_path=/obj/Pickup/Items/Ammo_Light_Machinegun
		MP5
			name = "MP5"
			icon = 'icons/Weapon.dmi'
			icon_state = "machineg"
			clip=25
			mclip=25
			maxammo = MAXACPAMMO
			firerate=1
			fire_power=22
			reload_time=22
			reload_sound=SOUND_COCKGUN
			fire_sound=SOUND_MATILDA
			ammo_type=".45 ACP Rounds"
			flicker="ShootingMachineL"
			overlay_add='Weapon/MP5.dmi'
			sound_wav=50
			duableg=1
			fshoot=1
			at=4
			cost=2200
			clip_level_cost=180
			firerate_level=1
			upgrade_mc=list(1=27,2=29,3=32,4=36)
			upgrade_fp=list(1=23,2=24,3=25,4=26,5=27,6=28)
			upgrade_rs=list(1=20,2=18,3=16,4=14,5=12)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			ammo_path=/obj/Pickup/Items/Ammo_Light_Machinegun
		UMP45
			name = "UMP45"
			icon = 'icons/Weapon.dmi'
			icon_state = "UMP45"
			clip=26
			mclip=26
			maxammo = MAXACPAMMO
			firerate=1
			fire_power=22
			reload_time=20
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_UMP45_1
			ammo_type=".45 ACP Rounds"
			flicker="ShootingMachineL"
			overlay_add='Weapon/UMP45.dmi'
			sound_wav=50
			duableg=1
			fshoot=1
			at=4
			cost=2205
			clip_level_cost=200
			upgrade_mc=list(1=28,2=30,3=32,4=34)
			upgrade_fp=list(1=23,2=24,3=25,4=26,5=27,6=28)
			upgrade_rs=list(1=18,2=16,3=14,4=12,5=10)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Light_Machinegun
		Uzi
			name = "Uzi"
			icon = 'icons/Weapon.dmi'
			icon_state = "Uzi"
			clip = 42
			mclip = 42
			maxammo = MAXACPAMMO
			firerate = 1
			fire_power = 20
			reload_time = 28
			reload_sound = SOUND_UMP45_BOLTPULL
			fire_sound = SOUND_UZI
			ammo_type = ".45 ACP Rounds"
			flicker = "ShootingHandgun"
			overlay_add = 'Weapon/Uzi.dmi'
			sound_wav = 50
			duableg = 1
			fshoot = 1
			at = 4
			cost = 2200
			clip_level_cost = 500
			firerate_level = 1
			upgrade_mc=list(1=52)
			upgrade_fp=list(1=21,2=22,3=23,4=24,5=25,6=26,7=27)
			upgrade_rs=list(1=26,2=24,3=22,4=20,5=18)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			ammo_path=/obj/Pickup/Items/Ammo_Light_Machinegun
		AK_47
			name = "AK-47"
			icon = 'icons/Weapon.dmi'
			icon_state = "AKA"
			clip=28
			mclip=28
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=27
			reload_time=24
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M16_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineL"
			overlay_add='Weapon/AK-47.dmi'
			sound_wav=50
			at=5
			cost=2310
			clip_level_cost=280
			upgrade_mc=list(1=30,2=32,3=36)
			upgrade_fp=list(1=26.5,2=27,3=27.5,4=28,5=29,6=30)
			upgrade_rs=list(1=22,2=20,3=18,4=16,5=14)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
		Assualt_Rifle
			name = "Assault Rifle"
			icon = 'icons/Weapon.dmi'
			icon_state = "Assault Rifle"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=26
			reload_time=28
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_ASSULT_RIFLE_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/AssualtRifle.dmi'
			sound_wav=75
			at=5
			cost=2320
			clip_level_cost=280
			upgrade_mc=list(1=34,2=36,3=38)
			upgrade_fp=list(1=25.5,2=26,3=26.5,4=27,5=28,6=29,7=30,8=31)
			upgrade_rs=list(1=26,2=25,3=23,4=21,5=18)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer
		M4_Carbine
			name = "M4 Carbine"
			icon = 'icons/Weapon.dmi'
			icon_state = "M4A1 Carbine"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=26
			reload_time=26
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/M4A1Carbine.dmi'
			sound_wav=55
			at=5
			cost=2315
			clip_level_cost=260
			upgrade_mc=list(1=32,2=34,3=36)
			upgrade_fp=list(1=26.5,2=27,3=27.5,4=28,5=29,6=31)
			upgrade_rs=list(1=24,2=23,3=21,4=20,5=16)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer
		M16
			name = "M16"
			icon = 'icons/Weapon.dmi'
			icon_state = "M16"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=27
			reload_time=28
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M4
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/M16.dmi'
			sound_wav=50
			at=5
			cost=2305
			clip_level_cost=250
			upgrade_mc=list(1=34,2=36)
			upgrade_fp=list(1=27.5,2=28,3=28.5,4=29,5=30,6=31)
			upgrade_rs=list(1=26,2=25,3=23,4=21,5=17)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
		AUG
			name ="AUG"
			icon = 'icons/Weapon.dmi'
			icon_state = "AUG"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=26
			reload_time=24
			reload_sound=SOUND_M3_PUMP
			fire_sound=SOUND_AUG_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/AUG.dmi'
			sound_wav=55
			at=5
			cost=2314
			clip_level_cost=300
			upgrade_mc=list(1=36,2=42)
			upgrade_fp=list(1=26.5,2=27,3=27.5,4=29,5=30)
			upgrade_rs=list(1=22,2=20,3=18,4=17,5=14)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
		G3SG1
			name = "G3SG1"
			icon = 'icons/Weapon.dmi'
			icon_state = "G3SG1"
			clip=20
			mclip=20
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=28
			reload_time=28
			reload_sound=SOUND_BOLT_REL
			fire_sound=SOUND_G3SG1_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/G3SG1.dmi'
			sound_wav=70
			at=5
			cost=2318
			clip_level_cost=300
			upgrade_mc=list(1=26)
			upgrade_fp=list(1=28.5,2=29,3=30,4=31,5=32,6=34)
			upgrade_rs=list(1=26,2=24,3=22,4=20,5=17)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
		Ultimax_100_MK4_LMG
			name = "Ultimax 100 MK4 LMG/SAW"
			icon = 'icons/Weapon.dmi'
			icon_state = "Ultimax_100"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=23
			reload_time=34
			reload_sound=SOUND_RELOADING_3
			fire_sound=SOUND_AK47
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/Ultimax100.dmi'
			sound_wav=50
			at=5
			cost=2620
			clip_level_cost=800
			gunpower_level_cost=200
			upgrade_mc=list(1=100)
			upgrade_fp=list(1=24.5,2=25,3=26,4=27,5=28)
			upgrade_rs=list(1=32,2=30,3=26,4=23,5=20)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
		M249
			name = "M-249"
			icon = 'icons/Weapon.dmi'
			icon_state = "M249"
			clip=50
			mclip=50
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=21
			reload_time=36
			reload_sound=SOUND_BOLT_REL
			fire_sound=SOUND_M249_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/M249.dmi'
			sound_wav=50
			at=5
			cost=2680
			clip_level_cost=500
			gunpower_level_cost=200
			upgrade_mc=list(1=100,2=140,3=200)
			upgrade_fp=list(1=22,2=23,3=24.5,4=25,5=26)
			upgrade_rs=list(1=34,2=32,3=28,4=26,5=22)
			upgrade_fr=list(1=1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
		FiftyCaliber
			name = "M107 .50 Caliber"
			icon = 'icons/Weapon.dmi'
			icon_state = "50Caliber"
			clip=1
			mclip=1
			maxammo=MAX50CCAMMO
			firerate=28
			fire_power=200
			reload_time=48
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_MOSIN_FIRE
			ammo_type=".50 CC Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/50Caliber.dmi'
			sniper=1
			sound_wav=70
			at=6
			cost=3800
			range = 32
			clip_level_cost=400
			firerate_level_cost=200
			gunpower_level_cost=200
			upgrade_mc=list(1=4,2=8,3=10)
			upgrade_fp=list(1=210,2=220,3=230,4=240,5=250,6=260)
			upgrade_rs=list(1=46,2=40,3=36,4=32,5=30,6=26)
			upgrade_fr=list(1=24,2=22,3=20,4=18)
			ammo_path=/obj/Pickup/Items/Ammo_Sniper2
			verb
				Sniper_Mode()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver||M.sniper_mode)return
					if(M.weapon == src)
						var/turf/T = M.loc
						if(!T)return
						M.sniper_mode = 1
						M.eye_x=T.x
						M.eye_y=T.y
						M.eye_z=T.z
						M.client.eye=locate(M.eye_x, M.eye_y, M.eye_z)
		MosinNagant
			name = "Mosin-Nagant"
			icon = 'icons/Weapon.dmi'
			icon_state = "Mosin-Nagant"
			clip=1
			mclip=1
			maxammo=MAXMMRAMMO
			firerate=12
			fire_power=76
			reload_time=42
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_MOSIN_FIRE
			ammo_type="7.62x54mmR Rounds"
			flicker="ShootingMachineH"
			overlay_add='Weapon/Mosin-Nagant.dmi'
			sniper=1
			sound_wav=70
			at=6
			cost=2718
			clip_level_cost=400
			firerate_level_cost=300
			upgrade_mc=list(1=5)
			upgrade_fp=list(1=80,2=84,3=88,4=90,5=94,6=100)
			upgrade_rs=list(1=40,2=36,3=32,4=28,5=24,6=20)
			upgrade_fr=list(1=11,2=10,3=9,4=8)
			ammo_path=/obj/Pickup/Items/Ammo_Sniper
			verb
				Sniper_Mode()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver||M.sniper_mode)return
					if(M.weapon == src)
						var/turf/T = M.loc
						if(!T)return
						M.sniper_mode = 1
						M.eye_x=T.x
						M.eye_y=T.y
						M.eye_z=T.z
						M.client.eye=locate(M.eye_x, M.eye_y, M.eye_z)
		Rocket_Launcher
			name = "Rocket Launcher"
			icon_state = "RL"
			icon = 'icons/Weapon.dmi'
			clip = 2
			mclip = 2
			maxammo = MAXROCKETAMMO
			firerate = 12
			fire_power = 0
			reload_time = 38
			reload_sound = SOUND_RELOADING_2
			fire_sound = SOUND_ROCKET
			ammo_path = null
			ammo_type = "Rockets"
			flicker = "ShootingHandgun"
			overlay_add = 'Weapon/RocketLauncher.dmi'
			sound_wav = 65
			at = 7
			cost = 5900
			is_discard = 1
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			can_upgrade_fp = 0
			can_upgrade_cc = 0
			clip_level = 1
			firerate_level = 1
			gunpower_level = 1
			reloadtime_level = 1
			upgrade_mc = list(1=2)
			upgrade_fr = list(1=12)
			upgrade_fp = list(1=0)
			upgrade_rs = list(1=38)
			projectile = /obj/projectiles/rocket
		Grenade_Launcher
			name = "Grenade Launcher"
			icon_state = "Grenade Launcher"
			icon = 'icons/Weapon.dmi'
			clip = 2
			mclip = 6
			maxammo = MAXNADEAMMO
			firerate = 16
			fire_power = 0
			reload_time = 28
			reload_sound = SOUND_RELOADING_2
			fire_sound = SOUND_GLAUNCHER
			ammo_path = null
			ammo_type = "Explosive/Acid/Flame/Freeze Rounds"
			flicker = "ShootingShotgun"
			overlay_add = 'Weapon/GrenadeLauncher.dmi'
			sound_wav = 65
			at = 7
			cost = 5200
			is_discard = 1
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			can_upgrade_fp = 0
			can_upgrade_cc = 0
			clip_level = 1
			firerate_level = 1
			gunpower_level = 1
			reloadtime_level = 1
			upgrade_mc = list(1=6)
			upgrade_fr = list(1=16)
			upgrade_fp = list(1=0)
			upgrade_rs = list(1=28)
			projectile = /obj/projectiles/explosive
			grenade_launcher = 1
			verb
				Change_Ammo()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					src.identify_ammo(M,1)
					var/list/sammo = list("Flame\[[M.ammo["Flame Rounds"]]]" = /obj/projectiles/flame, "Acid\[[M.ammo["Acid Rounds"]]]" = /obj/projectiles/acid, "Freeze\[[M.ammo["Freeze Rounds"]]]" = /obj/projectiles/freeze, "Explosive\[[M.ammo["Explosive Rounds"]]]" = /obj/projectiles/explosive)
					var/answer = sammo[input(M,"Change ammo type to?","Change Ammo")as null|anything in sammo]
					if(!answer||!(src in M))return
					src.projectile = answer
					src.identify_ammo(M)
					if(M.weapon && M.weapon == src)
						src.suffix="[src.clip]/[src.mclip]"
		Click()
			var/mob/player/client/M=usr
			if(!M.gamein||GameOver)return
			if(length(M.contents)&&M.contents.Find(src))src.Equip_Proc(M)
		verb
			Drop()
				set category = "Commands"
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(!src.suffix)
					src.check_reset()
					src.layer=initial(src.layer)
					src.loc=M.loc
					M.update_items()
					if(src.is_discard)del(src)
				else
					if(M.weapon&&M.weapon==src)
						if(M.weapon2)
							src.identify_ammo(M,1)
							src.suffix=null
							M.overlays-=src.overlay_add
							M.weapon=null
							for(var/obj/Pickup/Guns/G2 in M.contents)
								if(G2==M.weapon2){M.weapon2=null;M.weapon=G2;break}
							M.weapon.identify_ammo(M)
							M.lastclipn=10000
							M.lastclipn2=10000
							M.hideunhide_hud(2,2,"Clip2")
							M.reset_shud("Clip2")
						else
							src.identify_ammo(M,1)
							src.suffix=null
							M.overlays-=src.overlay_add
							M.weapon=null
							M.lastclipn=10000
							M.hideunhide_hud(2,2,"Clip")
							M.reset_shud("Clip")
					else if(M.weapon2&&M.weapon2==src)
						src.suffix=null
						M.overlays-=src.overlay_add
						M.weapon2=null
						M.lastclipn=10000
						M.hideunhide_hud(2,2,"Clip2")
						M.reset_shud("Clip2")
					src.check_reset()
					src.layer=initial(src.layer)
					src.loc=M.loc
					M.update_items()
					if(src.is_discard)del(src)
			Get()
				set src in oview(1)
				set category = null
				var/mob/player/client/M=usr
				if(!(src in oview(1)))return
				if(!M.gamein||GameOver)return
				if(M.check_items())
					M.contents+=src
					M.update_items()
			Check()
				set category = "Commands"
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/html={"
					<html>
					<head><title>Hack Check</title></head>
					<body>
					<style type="text/css">
						body{background-color: #000000; color: silver; scrollbar-face-color: #303030; scrollbar-highlight-color: #7A7A7A; scrollbar-3dlight-color: #555555; scrollbar-darkshadow-color: #3D3D3D; scrollbar-shadow-color: #171717; scrollbar-arrow-color: #F7F7F7; scrollbar-track-color: #1C1C1C}
					</style>
					<table cellpadding="11" cellspacing="0" border="1" width="100%">
					<td>
					"}
				html+="<b><u><font size=5>[src.name]</font size=5></u></b>"
				html+="<br>"
				html+="<br>"
				html+="<br>"
				html+="<br>"
				html+="<br>"
				html+="<br>"
				html+="<br>"
				if(src.at!=3)html+="Lv.([src.clip_level]) <b>Magizine Capacity</b>: [src.mclip]"
				else html+="Lv.([src.clip_level]) <b>Chamber Capacity</b>: [src.mclip]"
				html+="<br>"
				html+="Lv.([src.firerate_level]) <b>Firing Speed</b>: [src.firerate]"
				html+="<br>"
				html+="Lv.([src.gunpower_level]) <b>FirePower</b>: [src.fire_power]"
				html+="<br>"
				html+="Lv.([src.reloadtime_level]) <b>Reload Speed</b>: [src.reload_time]"
				html+="</td></table>"
				M<<browse(html,"window=Information;size=370x340")
	Items
		var
			tmp
				ammotogive
				max_grouped_item=2
			ammount=1
		Ammo_Light_Handgun
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo"
			name="9mm Parabellum Rounds"
			ammotogive=18
			max_grouped_item=3
			cost=80
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["9mm Parabellum Rounds"] = M.weapon.ammo
					if(M.ammo["9mm Parabellum Rounds"] >= MAXLHAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["9mm Parabellum Rounds"] += src.ammotogive
					if(M.ammo["9mm Parabellum Rounds"] >= MAXLHAMMO)
						M.ammo["9mm Parabellum Rounds"] = MAXLHAMMO
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["9mm Parabellum Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Heavy_Handgun
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo4"
			name=".357 Magnum Rounds"
			ammotogive=5
			max_grouped_item=1
			cost=220
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo[".357 Magnum Rounds"] = M.weapon.ammo
					if(M.ammo[".357 Magnum Rounds"] >= MAXHHAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo[".357 Magnum Rounds"] += src.ammotogive
					if(M.ammo[".357 Magnum Rounds"] >= MAXHHAMMO)
						M.ammo[".357 Magnum Rounds"] = MAXHHAMMO
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo[".357 Magnum Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Shotgun
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo2"
			name="12 Gauge Shells"
			ammotogive=6
			max_grouped_item=2
			cost=170
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["12 Gauge Shells"] = M.weapon.ammo
					if(M.ammo["12 Gauge Shells"] >= MAXSGAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["12 Gauge Shells"] += src.ammotogive
					if(M.ammo["12 Gauge Shells"] >= MAXSGAMMO)
						M.ammo["12 Gauge Shells"] = MAXSGAMMO
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["12 Gauge Shells"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Light_Machinegun
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo3"
			name=".45 ACP Rounds"
			ammotogive=50
			max_grouped_item=2
			cost=148
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo[".45 ACP Rounds"] = M.weapon.ammo
					if(M.ammo[".45 ACP Rounds"] >= MAXACPAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo[".45 ACP Rounds"] += src.ammotogive
					if(M.ammo[".45 ACP Rounds"] >= MAXACPAMMO)
						M.ammo[".45 ACP Rounds"] = MAXACPAMMO
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo[".45 ACP Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Heavy_Machinegun
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo6"
			name="5.56mm NatO Rounds"
			ammotogive=60
			max_grouped_item=2
			cost=190
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["5.56mm NatO Rounds"] = M.weapon.ammo
					if(M.ammo["5.56mm NatO Rounds"] >= MAXNATOAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["5.56mm NatO Rounds"] += src.ammotogive
					if(M.ammo["5.56mm NatO Rounds"] >= MAXNATOAMMO)
						M.ammo["5.56mm NatO Rounds"] = MAXNATOAMMO
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["5.56mm NatO Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Sniper
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo5"
			name="7.62x54mmR Rounds"
			ammotogive=4
			max_grouped_item=2
			cost=440
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["7.62x54mmR Rounds"] = M.weapon.ammo
					if(M.ammo["7.62x54mmR Rounds"] >= MAXMMRAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["7.62x54mmR Rounds"] += src.ammotogive
					if(M.ammo["7.62x54mmR Rounds"] >= MAXMMRAMMO)
						M.ammo["7.62x54mmR Rounds"] = MAXMMRAMMO
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["7.62x54mmR Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Sniper2
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo7"
			name=".50 CC Rounds"
			ammotogive=3
			max_grouped_item=2
			cost=660
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo[".50 CC Rounds"] = M.weapon.ammo
					if(M.ammo[".50 CC Rounds"] >= MAX50CCAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo[".50 CC Rounds"] += src.ammotogive
					if(M.ammo[".50 CC Rounds"] >= MAX50CCAMMO)
						M.ammo[".50 CC Rounds"] = MAX50CCAMMO
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo[".50 CC Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Flame
			icon = 'icons/Ammo.dmi'
			icon_state = "flame"
			name="Flame Rounds"
			ammotogive=2
			max_grouped_item=2
			cost=320
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/flame)
								M.ammo["Flame Rounds"] = M.weapon.ammo
					if(M.ammo["Flame Rounds"] >= MAXNADEAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Flame Rounds"] += src.ammotogive
					if(M.ammo["Flame Rounds"] >= MAXNADEAMMO)
						M.ammo["Flame Rounds"] = MAXNADEAMMO
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/flame)
								M.weapon.ammo = M.ammo["Flame Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp
		Ammo_Acid
			icon = 'icons/Ammo.dmi'
			icon_state = "acid"
			name="Acid Rounds"
			ammotogive=2
			max_grouped_item=2
			cost=320
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/acid)
								M.ammo["Acid Rounds"] = M.weapon.ammo
					if(M.ammo["Acid Rounds"] >= MAXNADEAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Acid Rounds"] += src.ammotogive
					if(M.ammo["Acid Rounds"] >= MAXNADEAMMO)
						M.ammo["Acid Rounds"] = MAXNADEAMMO
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/acid)
								M.weapon.ammo = M.ammo["Acid Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp
		Ammo_Freeze
			icon = 'icons/Ammo.dmi'
			icon_state = "freeze"
			name="Freeze Rounds"
			ammotogive=2
			max_grouped_item=2
			cost=320
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/freeze)
								M.ammo["Freeze Rounds"] = M.weapon.ammo
					if(M.ammo["Freeze Rounds"] >= MAXNADEAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Freeze Rounds"] += src.ammotogive
					if(M.ammo["Freeze Rounds"] >= MAXNADEAMMO)
						M.ammo["Freeze Rounds"] = MAXNADEAMMO
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/freeze)
								M.weapon.ammo = M.ammo["Freeze Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp
		Ammo_Explosive
			icon = 'icons/Ammo.dmi'
			icon_state = "explosive"
			name="Explosive Rounds"
			ammotogive=2
			max_grouped_item=2
			cost=320
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/explosive)
								M.ammo["Explosive Rounds"] = M.weapon.ammo
					if(M.ammo["Explosive Rounds"] >= MAXNADEAMMO)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Explosive Rounds"] += src.ammotogive
					if(M.ammo["Explosive Rounds"] >= MAXNADEAMMO)
						M.ammo["Explosive Rounds"] = MAXNADEAMMO
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/explosive)
								M.weapon.ammo = M.ammo["Explosive Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp
		Spray
			icon = 'icons/Ammo.dmi'
			icon_state = "spray"
			mouse_drag_pointer = "spray"
			name="Spray"
			max_grouped_item=1
			cost=200
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.health<M.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						M.health=M.maxhealth
						M.healthbar()
						M<<"Your healed"
						if(!src.suffix)M.contents-=src
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
			MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
					if(p.health < p.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						p.health=p.maxhealth
						p.healthbar()
						if(p != M)
							p<<"[M] healed you."
							M<<"You've healed [p]."
						else M<<"You've been healed."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
		TCure
			icon = 'icons/Ammo.dmi'
			icon_state = "t-cure"
			name="T-Cure"
			mouse_drag_pointer = "t-cure"
			max_grouped_item=1
			cost=300
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.infected)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						M.infected=0
						M.infection=0
						M<<"You've been cured."
						if(!src.suffix)M.contents-=src
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
			MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
					if(p.infected)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						p.infected=0
						p.infection=0
						if(p != M)
							p<<"[M] cured you."
							M<<"You've cured [p]."
						else M<<"You've been cured."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
		Grenade
			icon = 'icons/Ammo.dmi'
			icon_state = "grenade"
			density=0
			name="Grenade"
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,8)
				var/y=rand(1,2)
				var/yp=rand(1,8)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp
		Land_Mine
			var
				armed=0
				owner=null
			icon = 'icons/weapon.dmi'
			icon_state = "mine"
			name="Land Mine"
			Trigger(var/mob/M)
				if(!src.armed||src.owner == M)return
				src.BlowUp(2,575,src.owner)
		C4
			var
				armed=0
				owner=0
			icon = 'icons/weapon.dmi'
			icon_state = "C4"
			name="C4"
			max_grouped_item=3
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					src.ammount--
					if(src.ammount<=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					if(src.ammount<=0)
						src.armed=1
						src.owner=M.key
						src.icon_state="C4_Set"
						src.loc=M.loc
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						M.update_items()
					else
						var/obj/Pickup/Items/C4/O=new src.type(M.loc)
						O.armed=1
						O.owner=M.key
						O.icon_state="C4_Set"
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
		TripWire
			var
				isSet=0
				armed=0
				mob/owner=0
				list/lparts=new/list()
			icon = 'icons/weapon.dmi'
			icon_state = "tripwire(off)"
			name="Trip Wire"
			max_grouped_item=3
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(!setTW(M))return
					src.ammount--
					if(src.ammount<=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					if(src.ammount<=0)
						src.armed=1
						src.owner=M
						src.dir=turn(M.dir,190)
						src.icon_state="tripwire(on)"
						src.loc=M.loc
						src.createline()
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
					else
						var/obj/Pickup/Items/TripWire/O=new src.type(M.loc)
						O.armed=1
						O.owner=M
						O.dir=turn(M.dir,190)
						O.icon_state="tripwire(on)"
						O.createline()
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
			proc
				setTW(mob/M)
					if(!M||M.dir==NORTHEAST||M.dir==NORTHWEST||M.dir==SOUTHEAST||M.dir==SOUTHWEST)return 0
					var/turf/TT=get_step(M,M.dir)
					if(!TT||!TT.density)return 0
					var/turf/T=M.loc
					if(!locate(/obj/Pickup/Items/TripWire) in T)
						var/obj/O = locate(/obj/effects/Laser_Wire) in T
						if(!O)return 1
						else if(O.dir!=src.dir)
							return 1
					return 0
				createline()
					var/obj/effects/LaserLead/L=new /obj/effects/LaserLead
					L.owner=src
					L.dir=src.dir
					L.loc=src.loc
					spawn()L.Run()
			Trigger()
				if(!src.isSet||!length(src.lparts))return
				for(var/obj/O in src.lparts)
					if(!O)continue
					del(O)
				src.BlowUp(2,575,src.owner)
		verb/Drop()
			set category = "Commands"
			set src in usr
			set category = null
			var/mob/player/client/M=usr
			if(!(src in M))return
			if(!M.gamein||GameOver)return
			src.ammount--
			if(src.ammount<=1)src.suffix=null
			else src.suffix="x[src.ammount]"
			var/O= src.type
			new O(M.loc)
			if(src.ammount<=0)M.contents-=src
			M.update_items()
			if(src.ammount<=0)del(src)
		verb/Get()
			set category = "Commands"
			set src in oview(1)
			set category = null
			var/mob/player/client/M=usr
			if(!(src in oview(1))) return
			if(!M.gamein||GameOver)return
			if(!M.ammolimits["[src.name]"])
				if(prob(40))src<<"You cant carry that item."
				return
			switch(src.type)
				if(/obj/Pickup/Items/TripWire)
					var/obj/Pickup/Items/TripWire/C=src
					if(C.armed)return
					var/obj/Pickup/Items/O=locate(src.type) in M.contents
					if(O)
						if(O.ammount>=M.ammolimits["[src.name]"]){M<<"Cant carry anymore [src.name].";return}
						else{O.ammount++;O.suffix="x[O.ammount]";M.update_items();del(src)}
					else
						if(!M.check_items()){M<<"Cant carry anymore items";return}
						M.contents+=src
						M.update_items()
				if(/obj/Pickup/Items/C4)
					var/obj/Pickup/Items/C4/C=src
					if(C.armed&&C.owner!=M.key){M<<"This bomb is armed. only [C.owner] can pick it up.";return}
					var/obj/Pickup/Items/O=locate(src.type) in M.contents
					if(O)
						if(O.ammount>=M.ammolimits["[src.name]"]){M<<"Cant carry anymore [src.name].";return}
						else{O.ammount++;O.suffix="x[O.ammount]";M.update_items();del(src)}
					else
						if(!M.check_items()){M<<"Cant carry anymore items";return}
						C.armed=0
						C.owner=0
						C.icon_state="C4"
						M.contents+=src
						M.update_items()
				if(/obj/Pickup/Items/TCure)
					var/obj/Pickup/Items/TCure/C=locate(src.type) in M.contents
					if(C)
						if(C.ammount>=M.ammolimits["[src.name]"]){M<<"Cant carry anymore [src.name].";return}
						else{C.ammount++;C.suffix="x[C.ammount]";M.update_items();del(src)}
					if(!M.check_items()){M<<"Cant carry anymore items";return}
					M.contents+=src
					M.update_items()
				if(/obj/Pickup/Items/Grenade)
					if(M.grenade>=M.ammolimits["[src.name]"]){M<<"Full";return}
					else {M.grenade++;del(src)}
				if(/obj/Pickup/Items/Land_Mine)
					var/obj/Pickup/Items/Land_Mine/C=src
					if(M.mine>=M.ammolimits["[src.name]"]){M<<"Full";return}
					else if(C.armed&&C.owner!=M){M<<"This mine is armed. only [C.owner] can pick it up.";return}
					else {M.mine++;del(src)}
				else
					for(var/obj/Pickup/Items/O in M.contents)
						if(O.type == src.type)
							if(O.ammount < M.ammolimits["[src.name]"])
								O.ammount++
								O.suffix="x[O.ammount]"
								M.update_items()
								del(src)
					if(!M.check_items()){M<<"Cant carry anymore items";return}
					M.contents+=src
					M.update_items()

obj/effects
	slash
		icon='icons/effects.dmi'
		icon_state="slash"
		layer=4
		New(loc,dir)
			src.dir=dir
			..()
			spawn(2)
				del(src)

