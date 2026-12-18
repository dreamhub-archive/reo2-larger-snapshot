mob/player/client/proc/load_character_stats()
	switch("[src.class]")
		if("Default")
			//Default Class
			src.ammolimits = list("Spray" = 1,\
							  "T-Cure" = 1,\
							  "C4" = 3,\
							  "Trip Wire" = 3,\
							  "Land Mine"=4,\
							  "Grenade"=6,\
							  "9mm Parabellum Rounds" = 3,\
							  ".357 Magnum Rounds" = 1,\
							  "12 Gauge Shells" = 2,\
							  ".45 ACP Rounds" = 2,\
							  "5.56mm NatO Rounds" = 2,\
							  "7.62x54mmR Rounds" = 2,\
							  ".50 CC Rounds" = 2,\
							  "Flame Rounds" = 2,\
							  "Freeze Rounds" = 2,\
							  "Acid Rounds" = 2,\
							  "Explosive Rounds" = 2)
		if("Medic")
			//Medic Class
			src.ammolimits = list("Spray" = 3,\
							  "T-Cure" = 2,\
							  "C4" = 1,\
							  "Trip Wire" = 0,\
							  "Land Mine"=3,\
							  "Grenade"=3,\
							  "9mm Parabellum Rounds" = 5,\
							  ".357 Magnum Rounds" = 3,\
							  "12 Gauge Shells" = 0,\
							  ".45 ACP Rounds" = 2,\
							  "5.56mm NatO Rounds" = 1,\
							  "7.62x54mmR Rounds" = 1,\
							  ".50 CC Rounds" = 0,\
							  "Flame Rounds" = 0,\
							  "Freeze Rounds" = 3,\
							  "Acid Rounds" = 3,\
							  "Explosive Rounds" = 0)
		if("Heavy Weapons")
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
		if("Demolitions")
			//Demolitions Class
			src.ammolimits = list("Spray" = 1,\
							  "T-Cure" = 1,\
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