
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:crab", {
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	do_custom = animalworld.respect_fences, -- no landing on fences after a jump
	type = "animal",
	passive = true,
	reach = 1,
	attack_npcs = false,
	reach = 2,
	damage = 0,
	hp_min = 10,
	hp_max = 40,
	armor = 100,
	collisionbox = {-0.4, -0.01, -0.4,  0.4, 0.4, 0.4},
	visual = "mesh",
	mesh = "Crab.b3d",
	drawtype = "front",
	textures = animalworld.multiply_texture("texturecrab.png", 23),
	sounds = {
		random = "animalworld_crab",
		attack = "animalworld_crab",
	},
	makes_footstep_sound = false,
	walk_velocity = 0.7,
	run_velocity = 1,
	runaway = true,
	runaway_from = {
		"animalworld:bear", "animalworld:crocodile", "animalworld:tiger",
		"animalworld:spider", "animalworld:spidermale", "animalworld:shark",
		"animalworld:hyena", "animalworld:kobra", "animalworld:monitor",
		"animalworld:snowleopard", "animalworld:volverine",
		"animalworld:divingbeetle", "animalworld:divingbeetle", "animalworld:scorpion",
		"animalworld:polarbear", "animalworld:leopardseal", "animalworld:stellerseagle",
		"player", "animalworld:wolf", "animalworld:panda", "animalworld:stingray",
	},
	jump_height = 6,
	stay_near = {
		{
			"default:marram_grass_1", "default:marram_grass_2", "default:marram_grass_3",
			"default:dry_shrub",
		}, 5
	},
	drops = {
		{name = "animalworld:raw_athropod", chance = 1, min = 0, max = 2},
	},
	water_damage = 0,
	lava_damage = 4,
	light_damage = 0,
	fear_height = 2,
	animation = {
		speed_normal = 75,
		stand_start = 1,
		stand_end = 100,
		walk_start = 100,
		walk_end = 200,
		punch_start = 200,
		punch_end = 400,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	fly_in = {"default:water_source", "default:water_flowing"},
	floats = 0,
	follow = {
		"animalworld:rawfish",
		"default:marram_grass_2",
		"default:dry_grass_1", "default:dry_grass_2", "default:dry_grass_3",
		"default:grass_1", "default:grass_2", "default:grass_3", "default:grass_4",
		"default:grass_5", "default:marram_grass_1", "default:marram_grass_2",
		"default:marram_grass_3", "default:coldsteppe_grass_1",
		"default:coldsteppe_grass_2", "default:coldsteppe_grass_3",
		"default:coldsteppe_grass_4", "default:coldsteppe_grass_5",
		"default:coldsteppe_grass_6",
		"mobs:meatblock_raw", "animalworld:chicken_raw",
		"animalworld:raw_athropod", "animalworld:whalemeat_raw", "animalworld:rabbit_raw",
		"mobs:meat_raw", "animalworld:pork_raw",
		"animalworld:rawmollusk",
		"animalworld:rawfish",
		"xocean:fish_edible", "ethereal:fish_raw",
		"mobs:clownfish_raw",
		"animalworld:cockroach", "animalworld:fishfood",
		"animalworld:ant", "animalworld:termite", "animalworld:bugice",
		"animalworld:termitequeen", "animalworld:notoptera", "animalworld:anteggs_raw"
	},
	view_range = 5,
	replace_rate = 10,
	replace_what = {
		"default:marram_grass_2", "ethereal:fish_raw",
		"xocean:fish_edible", "mobs:clownfish_raw"
	},
	replace_with = "air",

	on_rightclick = function(self, clicker)

		if mobs:feed_tame(self, clicker, 8, true, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 15, 25, 0, false, nil) then return end
	end,
})


if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:crab",
		nodes = {"default:sand"},
		neighbors = {
			"group:grass", "group:normal_grass",
		},
		min_light = 0,
		interval = 60,
		chance = 500,
		active_object_count = 2,
		min_height = 0,
		max_height = 4,
	})
end


mobs:register_egg("animalworld:crab", S("Crab"), "acrab.png", 0)
