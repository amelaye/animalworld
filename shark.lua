
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:shark", {
	stepheight = 0,
	type = animalworld.dangerous_type, -- "monster", or "animal" with animalworld.dangerous_animals
	follow = animalworld.diet("meat", "fish"), -- "animal" only: tamed with this food
	on_rightclick = animalworld.tame, -- "animal" only
	passive = false,
	attack_type = "dogfight",
	attack_animals = true,
	reach = 2,
	damage = 14,
	hp_min = 30,
	hp_max = 95,
	armor = 100,
	collisionbox = {-0.7, -0.01, -0.7, 0.7, 0.95, 0.7},
	visual = "mesh",
	mesh = "Shark.b3d",
	visual_size = {x = 1.0, y = 1.0},
	textures = animalworld.multiply_texture("textureshark.png", 13),
	sounds = {},
	makes_footstep_sound = false,
	sounds = {
		attack = "animalworld_shark",
	},
	walk_velocity = 2,
	run_velocity = 4,
	fly = true,
	fall_speed = 0,
	runaway = false,
	jump = false,
	stay_near = {
		{
			"default:sand_with_kelp",
			"flowers:waterlily_waving", "default:clay"
		}, 5
	},
	drops = {
		{name = "animalworld:rawfish", chance = 1, min = 1, max = 1},
		{name = "animalworld:sharkcorpse", chance = 7, min = 1, max = 1},
	},
	water_damage = 0,
	do_custom = animalworld.keep_in_water, -- no breaking the surface or leaving the water
	air_damage = 1,
	lava_damage = 4,
	light_damage = 0,
	fear_height = 2,
	animation = {
		speed_normal = 100,
		stand_start = 0,
		stand_end = 0,
		walk_start = 0,
		walk_end = 100,
		fly_start = 0, -- swim animation
		fly_end = 100,
		punch_start = 100,
		punch_end = 200,
		die_start = 100,
		die_end = 200,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	fly_in = {
		"default:water_source", "default:river_water_source", "default:water_flowing",
	},
	floats = 0,
	view_range = 15,
})


if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:shark",
		nodes = {
			"default:water_source",
		},
		neighbors = {
			"default:sand_with_kelp",
			"default:clay"
		},
		min_light = 0,
		interval = 60,
		chance = 1000,
		min_height = -40,
		max_height = 10,
		day_toggle = false,
	})
end


mobs:register_egg("animalworld:shark", S("Shark"), "ashark.png")
