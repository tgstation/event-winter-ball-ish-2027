#define ANIM_TAG_LEAP "leap"

// Lunar New Year HORSE //

/mob/living/basic/pony/lunar_new_year
	desc = "Oh, it's... it's an actual horse. This one seems to bring good luck."
	icon = 'modular_event/lunar_new_year_2027/icons/horse.dmi'
	icon_state = "lny_horse"
	icon_living = "lny_horse"
	icon_dead = "horse_dead" // "censored" sprite; won't appear as long as there's horse ascension tho
	health = 100
	maxHealth = 100
	var/strength = 50 // clears jumps of all heights
	greyscale_config = null
	greyscale_colors = null
	ponycolors = null
	pressure_resistance = 200
	habitable_atmos = null
	minimum_survivable_temperature = 0
	maximum_survivable_temperature = 1500 // don't cook your party horse

/mob/living/basic/pony/lunar_new_year/Initialize(mapload)
	. = ..()
	name = pick(
		"Autumn Dew Purple",
		"Baiyi",
		"Black Cloud Treading Snow",
		"Brilliant Radiance",
		"Cloud Rider",
		"Curly-Haired Yellow",
		"Daoli",
		"Dust-Kicker",
		"Faster Than Birds",
		"Flying Sand",
		"Ground-Defying",
		"Groundless Gallop",
		"Hex Mark",
		"Hualiu",
		"Jueying",
		"Luer",
		"Mist-Soarer",
		"Melancholy Dew Purple",
		"Mountain Child",
		"Night-Shining Jade Lion",
		"Night Runner",
		"Onyx",
		"Overturning Feathers",
		"Prairie Fire",
		"Qingzhui",
		"Quhuang",
		"Red Hare",
		"Red Steed of the Commander",
		"Shadowless",
		"Shadow Chaser",
		"Shadow Runner",
		"Startled Sail",
		"Stolen Pure Black",
		"Storm Runner",
		"Sun Overtaker",
		"Swift Voyage",
		"Telebiao",
		"Thousand-League",
		"Transcending Light",
		"Whirlwind Victory",
		"White-Hoofed Crow",
		"White Crane",
		"Winged",
		"Yellow-Clawed Flying Lightning",
		"Yulong",
		"Yulun",
		)
	var/static/list/food_types = list(/obj/item/food/grown/apple)
	AddComponent(/datum/component/tameable, food_types = food_types, tame_chance = 100, bonus_tame_chance = 15, unique = unique_tamer)

// Horse leaping; ported from horsetest

/mob/living/basic/pony/lunar_new_year/proc/leap(height = 12)
	animate(src, flags = ANIMATION_END_NOW, tag = ANIM_TAG_LEAP)
	animate(src, pixel_y = height, time = 0.21 SECONDS, flags = ANIMATION_RELATIVE, easing = CUBIC_EASING|EASE_OUT, tag = ANIM_TAG_LEAP)
	animate(pixel_y = -height, time = 0.21 SECONDS, flags = ANIMATION_RELATIVE, easing = CUBIC_EASING|EASE_IN)
	for(var/mob/living/rider in src.buckled_mobs)
		animate(rider, flags = ANIMATION_END_NOW)
		animate(rider, pixel_y = height, time = 0.21 SECONDS, flags = ANIMATION_RELATIVE, easing = CUBIC_EASING|EASE_OUT, tag = ANIM_TAG_LEAP)
		animate(pixel_y = -height, time = 0.21 SECONDS, flags = ANIMATION_RELATIVE, easing = CUBIC_EASING|EASE_IN)

// Reposition the rider because this horse is bigger than the tg pony

/datum/component/riding/creature/pony/lunar_new_year/get_rider_offsets_and_layers(pass_index, mob/offsetter)
	return list(
		TEXT_NORTH = list(0, 14),
		TEXT_SOUTH = list(0, 14),
		TEXT_EAST =  list(0, 14),
		TEXT_WEST =  list(8, 14),
	)

/mob/living/basic/pony/lunar_new_year/tamed(mob/living/tamer, atom/food)
	. = ..()
	RemoveElement(/datum/element/ridable, /datum/component/riding/creature/pony)
	AddElement(/datum/element/ridable, /datum/component/riding/creature/pony/lunar_new_year)

// LNY Horse Box //

/obj/item/storage/box/syndicate/horse_box/lunar_new_year
	name = "a Lunar horse box"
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

#undef ANIM_TAG_LEAP
