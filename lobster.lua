
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:lobster", {
	stepheight = 1,
	type = "animal",
	passive = false,
	attack_type = "dogfight",
	group_attack = true,
	owner_loyal = true,
	attack_npcs = false,
	reach = 2,
	damage = 5,
	hp_min = 25,
	hp_max = 70,
	armor = 100,
	collisionbox = {-0.5, -0.01, -0.5, 0.5, 0.5, 0.5},
	visual = "mesh",
	mesh = "Lobster.b3d",
	textures = animalworld.multiply_texture("texturelobster.png", 27),
	makes_footstep_sound = true,
	sounds = {
	},
	walk_velocity = 0.5,
	run_velocity = 1,
	runaway = true,
	runaway_from = {
		"animalworld:bear", "animalworld:crocodile", "animalworld:tiger",
		"animalworld:spider", "animalworld:spidermale", "animalworld:shark",
		"animalworld:hyena", "animalworld:kobra", "animalworld:monitor",
		"animalworld:snowleopard", "animalworld:volverine",
		"animalworld:divingbeetle", "animalworld:scorpion", "animalworld:polarbear",
		"animalworld:leopardseal", "animalworld:stellerseagle", "player",
		"animalworld:wolf", "animalworld:panda", "animalworld:stingray",
	},
	jump_height = 3,
	pushable = true,
	stay_near = {
		{
			"default:sand_with_kelp",
			"flowers:waterlily_waving", "default:clay"
		}, 4
	},
	follow = {
		"animalworld:rawfish",
		"mobs:clownfish_raw", "mobs:bluefish_raw",
		"animalworld:rawmollusk",
		"animalworld:rawfish",
		"xocean:fish_edible", "ethereal:fish_raw", "mobs:clownfish_raw",
		"animalworld:cockroach"
	},
	view_range = 10,
	drops = {
		{name = "animalworld:raw_athropod", chance = 1, min = 0, max = 2},
	},
	fly_in = {
		"default:water_source", "default:river_water_source", "default:water_flowing",
		"default:river_water_flowing",
	},
	floats = 0,
	water_damage = 0,
	do_custom = animalworld.keep_in_water, -- no breaking the surface or leaving the water
	lava_damage = 5,
	air_damage = 1,
	light_damage = 0,
	fear_height = 2,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
		walk_start = 100,
		walk_end = 200,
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
		if mobs:capture_mob(self, clicker, 15, 25, 0, false, nil) then return end
	end,
})


if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:lobster",
		nodes = {
			"default:water_source",
		},
		neighbors = {
			"default:sand_with_kelp",
			"flowers:waterlily_waving", "default:clay"
		},
		min_light = 0,
		interval = 60,
		chance = 2000,
		active_object_count = 2,
		min_height = -30,
		max_height = 10,
		day_toggle = false,
	})
end


mobs:register_egg("animalworld:lobster", S("Lobster"), "alobster.png")
