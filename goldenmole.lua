
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:goldenmole", {
	type = "animal",
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	do_custom = animalworld.respect_fences, -- no landing on fences after a jump
	passive = true,
	attack_type = "dogfight",
	attack_npcs = false,
	group_attack = true,
	reach = 1,
	damage = 0,
	hp_min = 35,
	hp_max = 135,
	armor = 100,
	collisionbox = {-0.3, -0.01, -0.3, 0.3, 0.3, 0.3},
	visual = "mesh",
	mesh = "Goldenmole.b3d",
	textures = animalworld.multiply_texture("texturegoldenmole.png", 12),
	makes_footstep_sound = true,
	sounds = {
		random = "animalworld_goldenmole",
	},
	walk_velocity = 1,
	run_velocity = 3,
	runaway_from = {
		"animalworld:bear", "animalworld:crocodile", "animalworld:tiger",
		"animalworld:spider", "animalworld:spidermale", "animalworld:shark",
		"animalworld:hyena", "animalworld:kobra", "animalworld:monitor",
		"animalworld:snowleopard", "animalworld:volverine",
		"animalworld:divingbeetle", "animalworld:divingbeetle", "animalworld:scorpion",
		"animalworld:polarbear", "animalworld:leopardseal", "animalworld:stellerseagle",
		"animalworld:wolf", "animalworld:panda", "animalworld:stingray",
	},
	jump_height = 6,
	stay_near = {
		{
			"default:dry_shrub",
		}, 5
	},
	pushable = true,
	drops = {
		{name = "mobs:meat_raw", chance = 1, min = 1, max = 3},
	},
	water_damage = 5,
	lava_damage = 5,
	light_damage = 0,
	fear_height = 2,
	animation = {
		stand_start = 100,
		stand_end = 300,
		stand_speed = 100,
		walk_start = 0,
		walk_end = 100,
		walk_speed = 300,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	follow = {
		"ethereal:worm", "animalworld:ant",
		"animalworld:termite", "animalworld:cockroach"
	},
	view_range = 10,
})



if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:goldenmole",
		nodes = {"default:desert_sand"},
		neighbors = {
			"default:dry_shrub",
			"default:cactus"
		},
		min_light = 14,
		interval = 60,
		chance = 2000,
		active_object_count = 2,
		min_height = 10,
		max_height = 55,
	})
end


mobs:register_egg("animalworld:goldenmole", S("Golden Mole"), "agoldenmole.png")
