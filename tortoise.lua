
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:tortoise", {
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	do_custom = animalworld.respect_fences, -- no landing on fences after a jump
	type = "animal",
	passive = false,
	reach = 1,
	attack_npcs = true,
	owner_loyal = true,
	reach = 2,
	damage = 0,
	hp_min = 45,
	hp_max = 250,
	armor = 100,
	collisionbox = {-0.3, -0.01, -0.3,  0.3, 0.4, 0.3},
	visual = "mesh",
	mesh = "Tortoise.b3d",
	drawtype = "front",
	textures = animalworld.multiply_texture("texturetortoise.png", 18),
	sounds = {},
	makes_footstep_sound = false,
	walk_velocity = 0.2,
	run_velocity = 0.3,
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
	jump_height = 4, -- hops up 1-node steps (stepheight is only 0.6)
	stay_near = {
		{
			"default:marram_grass_1",
			"default:marram_grass_2", "default:marram_grass_3",
			"default:dry_shrub",
		}, 6
	},
	drops = {
		{name = "mobs:meat_raw", chance = 1, min = 1, max = 1},
	},
	water_damage = 0,
	lava_damage = 4,
	light_damage = 0,
	fear_height = 2,
	animation = {
		speed_normal = 30,
		stand_start = 1,
		stand_end = 100,
		stand1_start = 100,
		stand1_end = 200,
		walk_start = 200,
		walk_end = 300,
		punch_start = 300,
		punch_end = 400,
		die_start = 300,
		die_end = 400,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	follow = {
		"farming:carrot", "farming_plus:carrot_item", "default:marram_grass_2",
		"farming:tomato", "farming:lettuce", "farming:cucumber", "farming:cabbage"
	},
	view_range = 4,
	replace_rate = 10,
	replace_what = {
		"farming:carrot_7", "farming:carrot_8",
		"farming_plus:carrot", "farming:tomato", "farming:lettuce", "farming:cucumber",
		"farming:cabbage",
	},
	replace_with = "air",

	on_rightclick = function(self, clicker)

		if mobs:feed_tame(self, clicker, 8, true, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 55, 75, 0, false, nil) then return end
	end,
})


if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:tortoise",
		nodes = {
			"default:sand",
			"ethereal:prairie_dirt"
		},
		neighbors = {
			"default:dry_shrub",
			"default:cactus",
			"group:grass",
			"group:normal_grass"
		},
		min_light = 0,
		interval = 60,
		chance = 2000,
		min_height = 5,
		max_height = 70,
		day_toggle = true,
	})
end


mobs:register_egg("animalworld:tortoise", S("Tortoise"), "atortoise.png", 0)
