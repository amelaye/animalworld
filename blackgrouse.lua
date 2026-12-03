
local S = minetest.get_translator("animalworld")

mobs:register_mob("animalworld:blackgrouse", {
	stepheight = 0.6, -- higher lets the engine lift it over fences (1 node high)
	type = "animal",
	passive = true,
	attack_type = "dogfight",
	group_attack = false,
	owner_loyal = true,
	attack_npcs = false,
	reach = 2,
	damage = 1,
	hp_min = 10,
	hp_max = 25,
	armor = 100,
	collisionbox = {-0.4, -0.01, -0.3, 0.4, 0.8, 0.4},
	visual = "mesh",
	mesh = "Blackgrouse.b3d",
	textures = animalworld.multiply_texture({
		{"textureblackgrouse.png"}, 
		{"textureblackgrouse2.png"}, 
	}, 20),
	child_texture = {
		{"textureblackgrousechick.png"},
	},
	makes_footstep_sound = true,
	sounds = {
		random = "animalworld_blackgrouse3",
		damage = "animalworld_blackgrouse2",
		death = "animalworld_blackgrouse",
	},
	walk_velocity = 1,
	run_velocity = 3,
	jumps = true,
	jump_height = 3,
	fall_speed = -1,
	fall_damage = 0,
	runaway = true,
	runaway_from = {
		"animalworld:bear", "animalworld:crocodile", "animalworld:tiger",
		"animalworld:spider", "animalworld:spidermale", "animalworld:shark",
		"animalworld:hyena", "animalworld:kobra", "animalworld:monitor",
		"animalworld:snowleopard", "animalworld:volverine",
		"animalworld:divingbeetle", "animalworld:scorpion", "animalworld:wolf",
		"animalworld:panda", "animalworld:stingray",
	},
	drops = {
		{name = "animalworld:chicken_raw", chance = 1, min = 1, max = 1},
		{name = "animalworld:chicken_feather", chance = 1, min = 1, max = 1},
	},
	water_damage = 1,
	lava_damage = 5,
	light_damage = 0,
	fear_height = 3,
	stay_near = {
		{
			"default:fern_1", "default:fern_2", "default:fern_3", "default:grass_3",
			"farming:blueberry_4"
		}, 5
	},
	animation = {
		speed_normal = 75,
		stand_speed = 40,
		stand_start = 0,
		stand_end = 100,
		stand1_start = 100,
		stand1_end = 200,
		stand2_start = 200,
		stand2_end = 300,
		jump_start = 400,
		jump_end = 500,
		walk_start = 300,
		walk_end = 400,
		die_start = 400,
		die_end = 500,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	follow = {
		"default:pine_sapling",
	},
	view_range = 10,

	on_rightclick = function(self, clicker)

		if mobs:feed_tame(self, clicker, 8, true, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 15, 25, 0, false, nil) then return end
	end,

	do_custom = function(self, dtime)
		animalworld.respect_fences(self)

		self.egg_timer = (self.egg_timer or 0) + dtime
		if self.egg_timer < 10 then return end
		self.egg_timer = 0

		if self.child or math.random(1, 100) > 1 then return end

		local pos = self.object:get_pos()

		-- a bird egg (nandu.lua) that hatches a black grouse when thrown
		-- (mobs:egg only exists with mobs_animal)
		local egg = ItemStack("animalworld:egg")
		local meta = egg:get_meta()

		meta:set_string("hatch", "animalworld:blackgrouse")
		meta:set_string("description", S("Bird Egg") .. " (" .. S("Black Grouse") .. ")")

		minetest.add_item(pos, egg)

		minetest.sound_play("default_place_node_hard",
				{pos = pos, max_hear_distance = 5}, true)
	end,
})


if not mobs.custom_spawn_animalworld then
	mobs:spawn({
		name = "animalworld:blackgrouse",
		nodes = {
			"default:dirt_with_coniferous_litter"
		}, 
		neighbors = {
			"default:fern_1", "default:fern_2", "default:fern_3"
		},
		min_light = 0,
		interval = 60,
		chance = 2000,
		active_object_count = 2,
		min_height = 5,
		max_height = 60,
		day_toggle = true,
	})
end


mobs:register_egg("animalworld:blackgrouse", S("Black Grouse"), "ablackgrouse.png")
