
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:moose", {
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	do_custom = animalworld.respect_fences, -- no landing on fences after a jump
	type = "animal",
	passive = false,
	attack_type = "dogfight",
	group_attack = true,
	owner_loyal = true,
	attack_npcs = false,
	reach = 2,
	damage = 7,
	knock_back = false,
	hp_min = 25,
	hp_max = 60,
	armor = 100,
	collisionbox = {-0.5, -0.01, -0.5, 0.5, 1.7, 0.5},
	visual = "mesh",
	mesh = "Moose.b3d",
	textures = animalworld.multiply_texture("texturemoose.png", 20),
	makes_footstep_sound = true,
	sounds = {
		random = "animalworld_moose",
		attack = "animalworld_moose",
	},
	walk_velocity = 1,
	run_velocity = 3,
	runaway = true,
	runaway_from = {
		"animalworld:bear", "animalworld:crocodile", "animalworld:tiger",
		"animalworld:spider", "animalworld:spidermale", "animalworld:shark",
		"animalworld:hyena", "animalworld:kobra", "animalworld:monitor",
		"animalworld:snowleopard", "animalworld:volverine",
		"animalworld:divingbeetle", "animalworld:scorpion", "animalworld:polarbear",
		"animalworld:leopardseal", "animalworld:stellerseagle", "animalworld:wolf",
		"animalworld:panda", "animalworld:stingray",
	},
	jump_height = 3,
	pushable = true,
	stay_near = {
		{
			"default:tree",
			"default:fern_1", "default:fern_2",
			"default:leaves"
		}, 6
	},
	follow = {
		"default:apple",
		"farming:potato",
		"farming:melon_slice", "farming:cucumber", "farming:cabbage", "farming:lettuce",
		"farming:bread", "default:dry_grass_1", "default:dry_grass_2",
		"default:dry_grass_3", "default:grass_1", "default:grass_2", "default:grass_3",
		"default:grass_4", "default:grass_5", "default:marram_grass_1",
		"default:marram_grass_2", "default:marram_grass_3", "default:coldsteppe_grass_1",
		"default:coldsteppe_grass_2", "default:coldsteppe_grass_3",
		"default:coldsteppe_grass_4", "default:coldsteppe_grass_5",
		"default:coldsteppe_grass_6",
		"group:grass", "group:normal_grass"
	},
	view_range = 10,
	drops = {
		{name = "mobs:meat_raw", chance = 1, min = 1, max = 1},
		{name = "mobs:leather", chance = 1, min = 0, max = 2},
		{name = "animalworld:moosecorpse", chance = 7, min = 1, max = 1},
	},
	water_damage = 0,
	lava_damage = 5,
	light_damage = 0,
	fear_height = 2,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
		stand1_start = 300,
		stand1_end = 400,
		walk_start = 100,
		walk_end = 200,
		jump_start = 400,
		jump_end = 500,
		punch_start = 200,
		punch_end = 300,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},

	on_rightclick = function(self, clicker)

		if mobs:feed_tame(self, clicker, 8, true, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 0, 0, 25, false, nil) then return end
	end,
})


if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:moose",
		nodes = {
			"default:dirt_with_grass",
			"default:dirt_with_coniferous_litter",
		},
		neighbors = {
			"group:grass", "group:normal_grass", "default:fern_1", "default:fern_2",
		}, 
		min_light = 0,
		interval = 60,
		chance = 2000,
		min_height = 0,
		max_height = 120,
		day_toggle = true,
	})
end


mobs:register_egg("animalworld:moose", S("Moose"), "amoose.png")
