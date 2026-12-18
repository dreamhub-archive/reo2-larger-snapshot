//ZOMBIE AI
mob/Monster/Zombie
	icon_state="normal"
	see_in_dark=5
	attack=2
	isHS=1
	New()
		tzombies++
		..()
		var/randomer=rand(1,5)
		switch(randomer)
			if(1){src.icon='icons/Zombies/Set 1/Zombie.dmi';src.icon_state="normal[rand(1,2)]"}
			if(2){src.icon='icons/Zombies/Set 1/Zombie_1.dmi';src.icon_state="normal[rand(1,2)]"}
			if(3){src.icon='icons/Zombies/Set 1/Zombie_2.dmi';src.icon_state="normal[rand(1,2)]"}
			if(4){src.icon='icons/Zombies/Set 1/Zombie_3.dmi';src.icon_state="normal[rand(1,2)]"}
			if(5){src.icon='icons/Zombies/Set 1/Zombie_4.dmi';src.icon_state="normal"}
		switch(Difficulty)
			if("Easy")
				src.maxhealth=rand(160,210)
				if(prob(10))src.attack+=1
				src.Get_Target()
				src.health=src.maxhealth
				spawn()src.Walk()
			if("Medium")
				src.maxhealth=rand(210,285)
				src.health=src.maxhealth
				if(prob(25))src.attack+=1
				src.Get_Target()
				spawn()src.Walk()
			if("Hard")
				src.maxhealth=rand(460,610)
				src.health=src.maxhealth
				src.isHS=rand(0,1)
				if(prob(50))src.attack+=rand(1,2)
				src.Get_Target()
				spawn()src.Walk()
			if("Extreme")
				src.isHS=0
				src.maxhealth=rand(720,945)
				src.health=src.maxhealth
				src.attack+=2
				src.Get_Target()
				spawn()src.Walk()
	Bump(atom/movable/A)
		..()
		if(!A)return
		if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
			//A.pixel_x=rand(-2,2)
			//spawn(2)A.pixel_x=0
			flick("[src.icon_state]_attack",src)
			range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
			A.health-=rand(round(src.attack/2),src.attack)
			if(A.health<=0)A.Death()
		else if(istype(A,/mob))
			if(istype(A,/mob/player))
				var/mob/player/p=A
				if(p.gamein)
					if(istype(A,/mob/player/NPC))
						var/mob/player/NPC/N = A
						N.target = src
					else
						spawn()p.infection()
					var/moan=pick(list(SOUND_ZBITE,SOUND_ZBITE2))
					p<<moan
					new/obj/effects/Bit(p.loc)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					p.health-=rand(round(src.attack/2),src.attack)
					if(p.health<=0)
						p.Death()
				else src.loc=p.loc
			else {if(!step_rand(src))src.sleeper=1}
		else if(istype(A,/obj/Vehicle))
			var/obj/Vehicle/V=A
			if(prob(80)&&V.main.health>0)
				flick("[src.icon_state]_attack",src)
				oview(3,src)<<sound(SOUND_ZATTACK,0,volume=(80-master_vol))
				V.main.health-=rand(0,6)
				if(V.main.health<=0){V.main.Death()}
		else if(istype(A,/obj/Windows))
			if(A.density)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/2),src.attack)
				if(A.health<=0)A.Death()
				else if(A.health<=3)A.icon_state="[A.name]broke"
				else if(A.health<=6)A.icon_state="[A.name]brok"
				else if(A.health<=8)A.icon_state="[A.name]bro"
		else if(istype(A,/obj/Door)||istype(A,/obj/Secured_Stuff/Big_Doors))
			if(A.density)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/2),src.attack)
				if(A.health<=0)A.Death()
				orange(A,3)<<sound(SOUND_DOOR,0,volume=70)
		else if(istype(A,/obj/Pushable_Obj/Pushable))
			flick("[src.icon_state]_attack",src)
			range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
			A.health-=rand(round(src.attack/2),src.attack)
			if(A.health<=0)
				A.Death()
		else if(istype(A,/obj/Pushable_Obj/Destroyable))
			if(!A)return..()
			oview(2,A)<<sound(SOUND_DOOR_CLOSE,0)
			flick("[src.icon_state]_attack",src)
			range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
			A.health-=rand(round(src.attack/2),src.attack)
			if(A.health<=0)A.Death()
	Walk()
		if(GameOver)return
		if(src.sleeper)
			sleep(rand(50,70))
			src.sleeper = 0
		else if(src.frozen)
			spawn(rand(15,20))src.Walk()
			return
		var/time = Speed2
		if(!src.target||!src.target.gamein)
			src.Get_Target()
			time += rand(2,6)
		else
			if(!turn)
				if(checks>=maxchecks)
					turn = 1
					checks = 0
				else checks++
			else if(prob(60) && turn)
				turn=0
				for(var/mob/player/P in oview(rand(4,6),src))
					if(!P||!P.gamein)continue
					soundmoan(P)
					if(!src.target||get_dist(src,P)<get_dist(src,src.target))
						src.target = P
			if(get_dist(src,src.target) <= 1)
				step_towards(src,src.target)
				sleep(rand(2,4))
			else
				var/a = 0
				for(var/obj/O in get_step(src,get_dir(src,src.target)))
					if(!O||!O.density||!O.attackable)continue
					src.Bump(O)
					a = 1
					break
				if(!a)
					if(!step_to(src,src.target))
						var/turf/T=get_step(src,get_dir(src,src.target))
						if(T && !T.density)step_towards(src,src.target)
						else
							if(!step_rand(src))
								src.sleeper=1
		spawn(rand(Speed1,time))src.Walk()



//Licker AI
mob/Monster/Licker
	icon='icons/Licker.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=1
	isHS=0
	New()
		tlickers++
		..()
		if(Difficulty=="Easy")
			src.maxhealth=rand(285,495)
			src.Get_Target()
			src.health=src.maxhealth
			spawn()src.Walk()
		else if(Difficulty=="Medium")
			src.maxhealth=rand(360,485)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Hard")
			src.maxhealth=rand(485,535)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Extreme")
			src.isHS=0
			src.maxhealth=rand(485,635)
			src.health=src.maxhealth
			src.attack+=1
			src.Get_Target()
			spawn()src.Walk()
	Bump(atom/movable/A)
		if(!A)return..()
		if(istype(A,/mob))
			if(istype(A,/mob/player))
				var/mob/player/p=A
				if(p.gamein)
					if(p.client)spawn()p.infection()
					var/moan=pick(list(SOUND_ZBITE,SOUND_ZBITE2))
					p<<moan
					new/obj/effects/Bit(p.loc)
					flick("[src.icon_state]_attack",src)
					//range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					p.health-=rand(round(src.attack/1.25),(src.attack*3))
					if(p.health<=0)p.Death()
				else src.loc=p.loc
		else if(istype(A,/obj/Vehicle))
			var/obj/Vehicle/V=A
			if(prob(80)&&V.main.health>0)
				oview(3,src)<<sound(SOUND_ZATTACK,0,volume=(80-master_vol))
				V.main.health-=rand(0,6)
				if(V.main.health<=0){V.main.Death()}
		else if(istype(A,/obj/Windows))
			if(A.density)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
				else if(A.health<=3)A.icon_state="[A.name]broke"
				else if(A.health<=6)A.icon_state="[A.name]brok"
				else if(A.health<=8)A.icon_state="[A.name]bro"
		else if(istype(A,/obj/Door)||istype(A,/obj/Secured_Stuff/Big_Doors))
			if(A.density)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
				orange(A,3)<<sound(SOUND_DOOR,0)
		else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
			A.pixel_x=rand(-2,2)
			spawn(2)A.pixel_x=0
			flick("[src.icon_state]_attack",src)
			range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
			A.health-=rand(round(src.attack/1.25),(src.attack*3))
			if(A.health<=0)A.Death()
		else if(istype(A,/obj/Pushable_Obj))
			if(istype(A,/obj/Pushable_Obj/Pushable))
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)
					A.Death()
			else if(istype(A,/obj/Pushable_Obj/Destroyable))
				if(A.health>0&&A.density)
					oview(2,A)<<sound(SOUND_DOOR_CLOSE,0)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					A.health-=rand(round(src.attack/1.25),(src.attack*3))
					if(A.health<=0)A.Death()
		..()
	Walk()
		while(1)
			if(GameOver)break
			if(!src.target||!src.target.gamein)
				src.Get_Target()
			else
				if(src.frozen)
					sleep(rand(15,20))
					continue
				if(prob(40)&&turn)
					turn=0
					spawn(40) turn = 1
					for(var/mob/player/P in oview(src))
						if(!P||!P.gamein)continue
						src.target=P
						break
				var/turf/T=get_step(src,get_dir(src,src.target))
				if(!T.density)step_towards(src,src.target)
				else if(prob(60))step_rand(src)
			sleep(rand(2,10))


//HUNTER AI
mob/Monster/Hunter
	icon='icons/Hunter.dmi'
	icon_state="normal"
	see_in_dark=10
	resistance = list("fire" = 240, "acid" = 320)
	attack=2
	isHS=0
	New()
		thunters++
		..()
		if(Difficulty=="Easy")
			src.maxhealth=rand(500,550)
			src.Get_Target()
			src.health=src.maxhealth
			spawn()src.Walk()
		else if(Difficulty=="Medium")
			src.maxhealth=rand(575,650)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Hard")
			src.maxhealth=rand(675,775)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Extreme")
			src.maxhealth=rand(700,850)
			src.health=src.maxhealth
			src.attack+=1
			src.Get_Target()
			spawn()src.Walk()
	Bump(atom/movable/A)
		if(!A)return..()
		if(istype(A,/mob))
			if(istype(A,/mob/player))
				var/mob/player/p=A
				if(p.gamein)
					if(p.client)spawn()p.infection()
					new/obj/effects/Bit(p.loc)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_HATTACK,volume=(60-master_vol))
					p.health-=rand(round(src.attack/1.25),(src.attack*3))
					if(p.health<=0)p.Death()
				else src.loc=p.loc
			else if(istype(A,/mob/Monster))src.loc=A.loc
		else if(istype(A,/obj/Vehicle))
			var/obj/Vehicle/V=A
			if(prob(80)&&V.main.health>0)
				oview(3,src)<<sound(SOUND_HATTACK,0,volume=(80-master_vol))
				V.main.health-=rand(0,6)
				if(V.main.health<=0){V.main.Death()}
		else if(istype(A,/obj/Windows))
			if(A.density)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_HATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
				else if(A.health<=3)A.icon_state="[A.name]broke"
				else if(A.health<=6)A.icon_state="[A.name]brok"
				else if(A.health<=8)A.icon_state="[A.name]bro"
		else if(istype(A,/obj/Door)||istype(A,/obj/Secured_Stuff/Big_Doors))
			if(A.density)
				orange(A,3)<<sound(SOUND_DOOR,0,volume=70)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_HATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
		else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
			A.pixel_x=rand(-2,2)
			spawn(2)A.pixel_x=0
			flick("[src.icon_state]_attack",src)
			range(3,src)<<sound(SOUND_HATTACK,volume=(60-master_vol))
			A.health-=rand(round(src.attack/1.25),(src.attack*3))
			if(A.health<=0)A.Death()
		else if(istype(A,/obj/Pushable_Obj))
			if(istype(A,/obj/Pushable_Obj/Pushable))
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_HATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)
					A.Death()
			else if(istype(A,/obj/Pushable_Obj/Destroyable))
				if(A.health>0&&A.density)
					oview(2,A)<<sound(SOUND_DOOR_CLOSE,0)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_HATTACK,volume=(60-master_vol))
					A.health-=rand(round(src.attack/1.25),(src.attack*3))
					if(A.health<=0)A.Death()
		..()
	Walk()
		while(1)
			if(GameOver)break
			if(!src.target||!src.target.gamein)
				src.Get_Target()
			else
				if(src.frozen)
					sleep(rand(15,20))
					continue
				if(prob(50) && turn)
					turn=0
					spawn(60) turn = 1
					for(var/mob/player/P in oview(src))
						if(!P||!P.gamein)continue
						src.target=P
						break
				var/turf/T=get_step(src,get_dir(src,src.target))
				if(!T.density)step_towards(src,src.target)
				else step_rand(src)
			sleep(rand(5,14))


//NEMISES AI
mob/Monster/Nemises
	icon='icons/Nemises.dmi'
	icon_state="normal"
	resistance = list("fire" = 240, "acid" = -670)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.maxhealth=12000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()
	Bump(atom/A)
		if(!A)return..()
		if(istype(A,/mob))
			if(istype(A,/mob/player))
				var/mob/player/p=A
				if(p.gamein)
					if(p.client)spawn()p.infection()
					var/moan=pick(list(SOUND_ZBITE,SOUND_ZBITE2))
					p<<sound(moan,0,volume=(60-master_vol))
					new/obj/effects/Bit(p.loc)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					A.health-=rand(round(src.attack/1.25),(src.attack*2))
					if(A.health<=0)A.Death()
				else src.loc=p.loc
			else if(istype(A,/mob/Monster))src.loc=A.loc
		else if(istype(A,/obj/Vehicle))
			var/obj/Vehicle/V=A
			if(prob(80)&&V.main.health>0)
				oview(3,src)<<sound(SOUND_ZATTACK,0,volume=(80-master_vol))
				V.main.health-=rand(6,10)
				if(V.main.health<=0){V.main.Death()}
		else if(istype(A,/obj/Windows))
			if(A.density)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
				else if(A.health<=3)A.icon_state="[A.name]broke"
				else if(A.health<=6)A.icon_state="[A.name]brok"
				else if(A.health<=8)A.icon_state="[A.name]bro"
		else if(istype(A,/obj/Door)||istype(A,/obj/Secured_Stuff/Big_Doors))
			if(A.density)
				orange(A,3)<<sound(SOUND_DOOR,0,volume=70)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
		else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
			A.pixel_x=rand(-2,2)
			spawn(2)A.pixel_x=0
			flick("[src.icon_state]_attack",src)
			range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
			A.health-=rand(round(src.attack/1.25),(src.attack*3))
			if(A.health<=0)A.Death()
		else if(istype(A,/obj/Pushable_Obj))
			if(istype(A,/obj/Pushable_Obj/Pushable))
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*4))
				if(A.health<=0)
					A.Death()
			else if(istype(A,/obj/Pushable_Obj/Destroyable))
				if(A.density)
					oview(2,A)<<sound(SOUND_DOOR_CLOSE,0)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					A.health-=rand(round(src.attack/1.25),(src.attack*4))
					if(A.health<=0)A.Death()
		..()
	Walk()
		while(1)
			if(GameOver)break
			if(!src.target||!src.target.gamein)
				src.Get_Target()
			else
				if(src.frozen)
					sleep(rand(15,20))
					continue
				if(prob(20)&&turn)
					turn=0
					spawn(60) turn = 1
					for(var/mob/player/P in oview(src))
						if(!P||!P.gamein)continue
						src.target=P
						break
				var/turf/T=get_step(src,get_dir(src,src.target))
				if(!T.density)step_towards(src,src.target)
				else
					flick("[src.icon_state]_attack",src)
					T.health-=rand(3,6)
					if(T.health<=0)T.Death()
					step_rand(src)
			sleep(rand(4,8))


//MRX AI
mob/Monster/MR_X
	icon='icons/MR.X.dmi'
	icon_state="normal"
	resistance = list("fire" = -670, "acid" = 320)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.maxhealth=14000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()
	Bump(atom/A)
		if(!A)return..()
		if(istype(A,/mob))
			if(istype(A,/mob/player))
				var/mob/player/p=A
				if(p.gamein)
					if(p.client)spawn()p.infection()
					var/moan=pick(list(SOUND_ZBITE,SOUND_ZBITE2))
					p<<sound(moan,0,volume=(60-master_vol))
					new/obj/effects/Bit(p.loc)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					A.health-=rand(round(src.attack/1.25),(src.attack*2))
					if(A.health<=0)A.Death()
				else src.loc=p.loc
			else if(istype(A,/mob/Monster))src.loc=A.loc
		else if(istype(A,/obj/Vehicle))
			var/obj/Vehicle/V=A
			if(prob(80)&&V.main.health>0)
				oview(3,src)<<sound(SOUND_ZATTACK,0,volume=(80-master_vol))
				V.main.health-=rand(6,10)
				if(V.main.health<=0){V.main.Death()}
		else if(istype(A,/obj/Windows))
			if(A.density)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
				else if(A.health<=3)A.icon_state="[A.name]broke"
				else if(A.health<=6)A.icon_state="[A.name]brok"
				else if(A.health<=8)A.icon_state="[A.name]bro"
		else if(istype(A,/obj/Door)||istype(A,/obj/Secured_Stuff/Big_Doors))
			if(A.density)
				orange(A,3)<<sound(SOUND_DOOR,0,volume=70)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
		else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
			A.pixel_x=rand(-2,2)
			spawn(2)A.pixel_x=0
			flick("[src.icon_state]_attack",src)
			range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
			A.health-=rand(round(src.attack/1.25),(src.attack*3))
			if(A.health<=0)A.Death()
		else if(istype(A,/obj/Pushable_Obj))
			if(istype(A,/obj/Pushable_Obj/Pushable))
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*4))
				if(A.health<=0)
					A.Death()
			else if(istype(A,/obj/Pushable_Obj/Destroyable))
				if(A.density)
					oview(2,A)<<sound(SOUND_DOOR_CLOSE,0)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					A.health-=rand(round(src.attack/1.25),(src.attack*4))
					if(A.health<=0)A.Death()
		..()
	Walk()
		while(1)
			if(GameOver)break
			if(!src.target||!src.target.gamein)
				src.Get_Target()
			else
				if(src.frozen)
					sleep(rand(15,20))
					continue
				if(prob(20)&&turn)
					turn=0
					spawn(60) turn = 1
					for(var/mob/player/P in oview(src))
						if(!P||!P.gamein)continue
						src.target=P
						break
				var/turf/T=get_step(src,get_dir(src,src.target))
				if(!T.density)
					step_towards(src,src.target)
				else
					flick("[src.icon_state]_attack",src)
					T.health-=rand(3,6)
					if(T.health<=0)T.Death()
					step_rand(src)
			sleep(rand(6,12))

//TYRANT AI
mob/Monster/Tyrant
	icon='icons/Tyrant.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=3
	resistance = list("fire" = 100, "acid" = 100)
	isHS=0
	New()
		..()
		src.maxhealth=10000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()
	Bump(atom/A)
		if(!A)return..()
		if(istype(A,/mob))
			if(istype(A,/mob/player))
				var/mob/player/p=A
				if(p.gamein)
					if(p.client)spawn()p.infection()
					var/moan=pick(list(SOUND_ZBITE,SOUND_ZBITE2))
					p<<sound(moan,0,volume=(60-master_vol))
					new/obj/effects/Bit(p.loc)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					A.health-=rand(round(src.attack/1.25),(src.attack*2))
					if(A.health<=0)A.Death()
				else src.loc=p.loc
			else if(istype(A,/mob/Monster))src.loc=A.loc
		else if(istype(A,/obj/Vehicle))
			var/obj/Vehicle/V=A
			if(prob(80)&&V.main.health>0)
				oview(3,src)<<sound(SOUND_ZATTACK,0,volume=(80-master_vol))
				V.main.health-=rand(6,10)
				if(V.main.health<=0){V.main.Death()}
		else if(istype(A,/obj/Windows))
			if(A.density)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
				else if(A.health<=3)A.icon_state="[A.name]broke"
				else if(A.health<=6)A.icon_state="[A.name]brok"
				else if(A.health<=8)A.icon_state="[A.name]bro"
		else if(istype(A,/obj/Door)||istype(A,/obj/Secured_Stuff/Big_Doors))
			if(A.density)
				orange(A,3)<<sound(SOUND_DOOR,0,volume=70)
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*3))
				if(A.health<=0)A.Death()
		else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
			A.pixel_x=rand(-2,2)
			spawn(2)A.pixel_x=0
			flick("[src.icon_state]_attack",src)
			range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
			A.health-=rand(round(src.attack/1.25),(src.attack*3))
			if(A.health<=0)A.Death()
		else if(istype(A,/obj/Pushable_Obj))
			if(istype(A,/obj/Pushable_Obj/Pushable))
				flick("[src.icon_state]_attack",src)
				range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
				A.health-=rand(round(src.attack/1.25),(src.attack*4))
				if(A.health<=0)
					A.Death()
			else if(istype(A,/obj/Pushable_Obj/Destroyable))
				if(A.density)
					oview(2,A)<<sound(SOUND_DOOR_CLOSE,0)
					flick("[src.icon_state]_attack",src)
					range(3,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
					A.health-=rand(round(src.attack/1.25),(src.attack*4))
					if(A.health<=0)A.Death()
		..()
	Walk()
		while(1)
			if(GameOver)break
			if(!src.target||!src.target.gamein)
				src.Get_Target()
			else
				if(src.frozen)
					sleep(rand(15,20))
					continue
				if(prob(20)&&turn)
					turn=0
					spawn(60) turn = 1
					for(var/mob/player/P in oview(src))
						if(!P||!P.gamein)continue
						src.target=P
						break
				var/turf/T=get_step(src,get_dir(src,src.target))
				if(!T.density)step_towards(src,src.target)
				else
					flick("[src.icon_state]_attack",src)
					T.health-=rand(3,6)
					if(T.health<=0)T.Death()
					step_rand(src)
			sleep(rand(5,10))