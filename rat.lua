
local S = minetest.get_translator("animalworld")

-- mobs_animal adds the rat: animalworld only keeps its cooked rat (see init.lua)
if animalworld.in_mobs_animal("rat") then
	mobs:alias_mob("animalworld:rat", "mobs_animal:rat")
else

mobs:register_mob("animalworld:rat", {
	type = "animal",
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	do_custom = animalworld.respect_fences, -- no landing on fences after a jump
	passive = false,
	attack_type = "dogfight",
	attack_npcs = false,
	group_attack = true,
	reach = 2,
	damage = 3,
	hp_min = 5,
	hp_max = 35,
	armor = 100,
	collisionbox = {-0.4, -0.01, -0.4, 0.4, 0.6, 0.4},
	visual = "mesh",
	mesh = "Rat.b3d",
	textures = animalworld.multiply_texture("texturerat.png", 15),
	makes_footstep_sound = true,
	sounds = {
		random = "animalworld_rat",
		attack = "animalworld_rat",
	},
	walk_velocity = 2,
	run_velocity = 3,
	jump = true,
	jump_height = 6,
	pushable = true,
	drops = {
		{name = "mobs:meat_raw", chance = 1, min = 1, max = 3},
	},
	water_damage = 0,
	lava_damage = 5,
	light_damage = 0,
	fear_height = 6,
	animation = {
		stand_start = 0,
		stand_end = 100,
		stand_speed = 50,
		walk_start = 100,
		walk_end = 200,
		walk_speed = 130,
		punch_start = 250,
		punch_end = 350,
		punch_speed = 125,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	follow = {
		"farming:wheat", "farming:beans", "farming:barley", "farming:oat", "farming:rye",
		"mobs:cheese", "farming:bread", "ethereal:banana_bread", "animalworld:cockroach",
		"farming:baked_potato", "farming:sunflower_bread", "farming:pumpkin_bread",
		"farming:garlic_bread", "farming:tomato_soup", "pie:brpd_0", "farming:bread",
		"farming:bread_multigrain", "farming:spanish_potatoes", "farming:beetroot_soup",
		"farming:blueberry_pie", "farming:porridge", "farming:bibimbap", "farming:burger",
		"farming:paella", "farming:mac_and_cheese",
		"farming:spaghetti", "animalworld:escargots", "farming:rhubarb_pie",
		"farming:potato_omelet", "farming:potato_salad", "farming:corn_cob",
		"farming:seed_hemp", "farming:seed_barley", "farming:seed_oat",
		"farming:seed_cotton", "farming:seed_sunflower", "farming:seed_wheat",
		"farming:seed_rye",
		"farming:sunflower_seeds_toasted",
	},
	view_range = 10,
})


if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:rat",
		nodes = {
			"default:stone", "default:mossycobble", "default:dirt",
			"ethereal:dry_dirt"
		},
		min_light = 0,
		interval = 60,
		chance = 2000,
		active_object_count = 2,
		min_height = -100,
		max_height = 0,
	})
end


mobs:register_egg("animalworld:rat", S("Rat"), "arat.png")

end -- not in mobs_animal


-- cooked rat, yummy!
minetest.register_craftitem(":animalworld:rat_cooked", {
	description = S("Cooked Rodent Meat"),
	inventory_image = "animalworld_cooked_rat.png",
	on_use = minetest.item_eat(3),
	groups = {food_rat = 1, food_meat = 1, flammable = 2},
})

if not animalworld.in_mobs_animal("rat") then -- mobs_animal cooks its own rat
minetest.register_craft({
	type = "cooking",
	output = "animalworld:rat_cooked",
	recipe = "animalworld:rat",
	cooktime = 5,
})
end
