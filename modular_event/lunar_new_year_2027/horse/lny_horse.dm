// Lunar New Year HORSE //

/mob/living/basic/pony/lunar_new_year
	desc = "Oh, it's... it's an actual horse. This one seems to bring good luck."
	icon = 'modular_event/lunar_new_year_2027/icons/horse.dmi'
	icon_state = "lny_horse"
	icon_living = "lny_horse"
	icon_dead = "horse_dead"
	health = 100
	maxHealth = 100
	greyscale_config = null
	greyscale_colors = null // or do I override this in initialize?
	ponycolors = null // see above
	pressure_resistance = 200
	habitable_atmos = null
	minimum_survivable_temperature = 0
	maximum_survivable_temperature = 1500 // don't kill your party horse

/mob/living/basic/pony/lunar_new_year/Initialize(mapload)
	. = ..()
	name = pick(
		"Red Hare",
		"Shadowless",
		"Night-Shining Jade Lion",
		"Thousand-League",
		"Hex Mark",
		"Storm Runner",
		"Onyx",
		"Ground-Defying",
		"Overturning Feathers",
		"Sun Overtaker",
		"Brilliant Radiance",
		"Transcending Light",
		"Mist-Soarer",
		"Cloud Rider",
		"Shadow Chaser",
		"Winged",
		"Night Runner",
		"Autumn Dew Purple",
		"Whirlwind Victory",
		"Shadow Runner",
		"Curly-Haired Yellow",
		"White-Hoofed Crow",
		"Red Steed of the Commander",
		"Telebiao",
		"Qingzhui",
		"White Crane",
		"Flying Sand",
		"Dust-Kicker",
		"Startled Sail",
		"Black Cloud Treading Snow",
		"Swift Voyage",
		"Prairie Fire",
		"Yulong",
		"Baiyi",
		"Mountain Child",
		"Yulun",
		"Quhuang",
		"Hualiu",
		"Luer",
		"Daoli"
		)
	var/static/list/food_types = list(/obj/item/food/grown/apple)
	AddComponent(/datum/component/tameable, food_types = food_types, tame_chance = 100, bonus_tame_chance = 15, unique = unique_tamer)

// LNY Horse Box //

/obj/item/storage/box/syndicate/horse_box/lunar_new_year
	name = "A horse box"
	desc = "A special Lunar New Year gift for you!"
	icon_state = "hugbox"
	illustration = "heart"

/obj/item/storage/box/syndicate/horse_box/lunar_new_year/PopulateContents()
	new /obj/item/food/monkeycube/lny_horse(src)
	new /obj/item/food/grown/apple(src)
	new /obj/item/food/grown/apple(src)
	new /obj/item/reagent_containers/spray/water(src)

/obj/item/food/monkeycube/lny_horse
	name = "a horse cube"
	desc = "A special friend for you. Just add water."
	bite_consumption = 10
	food_reagents = list(
		/datum/reagent/toxin = 15,
		/datum/reagent/medicine/strange_reagent = 1,
	)
	tastes = list("the Year of the Horse" = 1, "good luck" = 1)
	spawned_mob = /mob/living/basic/pony/lunar_new_year

/obj/item/reagent_containers/spray/water
	desc = "A spray bottle filled with plain water."
	amount_per_transfer_from_this = 1
	has_variable_transfer_amount = FALSE
	can_toggle_range = FALSE
	volume = 10
	list_reagents = list(/datum/reagent/water = 10)
