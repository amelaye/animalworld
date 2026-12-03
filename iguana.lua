
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:iguana", {
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	do_custom = animalworld.respect_fences, -- no landing on fences after a jump
	type = "animal",
	passive = false,
	attack_type = "dogfight",
	group_attack = true,
	owner_loyal = true,
	attack_npcs = true,
	reach = 2,
	damage = 2,
	hp_min = 15,
	hp_max = 25,
	armor = 100,
	collisionbox = {-0.5, -0.01, -0.5, 0.5, 0.5, 0.5},
	visual = "mesh",
	mesh = "Iguana.b3d",
	textures = animalworld.multiply_texture({
		{"textureiguana.png"},
		{"textureiguana2.png"},
		{"textureiguana3.png"},
		{"textureiguana4.png"},
		{"textureiguana5.png"},
	}, 29),
	makes_footstep_sound = false,
	sounds = {
	},
	walk_velocity = 1,
	run_velocity = 2,
	jump_height = 4, -- hops up 1-node steps (stepheight is only 0.6)
	pushable = true,
	follow = {
		"ethereal:banana_single",
		"farming:corn_cob",
		"farming:cabbage", "default:apple", "farming:cabbage", "farming:carrot",
		"farming:cucumber", "farming:grapes", "farming:pineapple", "ethereal:orange",
		"ethereal:coconut", "ethereal:coconut_slice",
		"farming:melon_8", "farming:pumpkin_8",
		"ethereal:strawberry", "farming:blackberry",
		"farming:blueberries", "ethereal:orange",
		"ethereal:banana",
		"farming:melon_slice",
	},
	view_range = 10,
	replace_rate = 10,
	replace_what = {"farming:soil", "farming:soil_wet"},
	replace_with = "default:dirt",
	drops = {
		{name = "mobs:meat_raw", chance = 1, min = 1, max = 1},
		{name = "mobs:leather", chance = 1, min = 0, max = 2},
	},
	fly_in = {
		"default:water_source", "default:river_water_source", "default:water_flowing",
		"default:river_water_flowing",
	},
	floats = 0,
	water_damage = 0,
	lava_damage = 5,
	light_damage = 0,
	fear_height = 3,
	stay_near = {
		{
			"default:jungletree",
			"default:junglegrass",
		}, 5
	},
	animation = {
		speed_normal = 80,
		stand_speed = 30,
		stand1_speed = 30,
		stand_start = 0,
		stand_end = 100,
		stand1_start = 100,
		stand1_end = 200,
		walk_start = 220,
		walk_end = 320,
		punch_start = 320,
		punch_end = 420,
		fly_start = 440,
		fly_end = 540,
		die_start = 300,
		die_end = 400,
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
		name = "animalworld:iguana",
		nodes = {
			"default:dirt_with_coniferous_litter",
			"ethereal:bamboo_dirt"
		},
		neighbors = {
			"default:jungletree",
		},
		min_light = 0,
		interval = 60,
		chance = 2000,
		active_object_count = 2,
		min_height = 1,
		max_height = 31000,
		day_toggle = true,
	})
end


mobs:register_egg("animalworld:iguana", S("Iguana"), "aiguana.png")
