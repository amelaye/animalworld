
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:monitor", {
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	do_custom = animalworld.respect_fences, -- no landing on fences after a jump
	type = animalworld.dangerous_type, -- "monster", or "animal" with animalworld.dangerous_animals
	follow = animalworld.diet("meat"), -- "animal" only: tamed with this food
	on_rightclick = animalworld.tame, -- "animal" only
	passive = false,
	attack_type = "dogfight",
	attack_animals = true,
	reach = 2,
	damage = 8,
	hp_min = 20,
	hp_max = 55,
	armor = 100,
	collisionbox = {-0.5, -0.01, -0.5, 0.5, 0.95, 0.5},
	visual = "mesh",
	mesh = "Monitor.b3d",
	visual_size = {x = 1.0, y = 1.0},
	textures = animalworld.multiply_texture("texturemonitor.png", 15),
	sounds = {
		random = "animalworld_monitor",
		attack = "animalworld_monitor",
	},
	makes_footstep_sound = true,
	walk_velocity = 1.5,
	run_velocity = 2.5,
	runaway = false,
	jump_height = 4, -- hops up 1-node steps (stepheight is only 0.6)
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	drops = {
		{name = "mobs:meat_raw", chance = 1, min = 1, max = 1},
		{name = "animalworld:monitorcorpse", chance = 7, min = 1, max = 1},
	},
	water_damage = 0,
	lava_damage = 4,
	light_damage = 0,
	fear_height = 2,
	animation = {
		speed_normal = 75,
		stand_start = 0,
		stand_end = 100,
		walk_start = 100,
		walk_end = 200,
		fly_start = 350, -- swim animation
		fly_end = 450,
		punch_start = 200,
		punch_end = 300,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	fly_in = {
		"default:water_source", "default:river_water_source", "default:water_flowing",
		"default:river_water_flowing",
	},
	floats = 0,
	view_range = 8,
})


if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:monitor",
		nodes = {
			"default:desert_sand",
			"default:desert_sandstone",
			"ethereal:dry_dirt", "ethereal:fiery_dirt"
		},
		neighbors = {
			"default:dry_shrub",
			"default:cactus"
		},
		min_light = 0,
		interval = 60,
		chance = 500,
		min_height = 20,
		max_height = 45,
		day_toggle = true,
	})
end


mobs:register_egg("animalworld:monitor", S("Monitor Lizard"), "amonitor.png")
