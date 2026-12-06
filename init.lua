
local modname = minetest.get_current_modname()
local path = minetest.get_modpath(modname) .. "/"
local S = minetest.get_translator(modname)

animalworld = {sounds = {}}

-- Check for custom mob spawn file

local input = io.open(path .. "spawn.lua", "r")

if input then
	mobs.custom_spawn_animalworld = true
	input:close()
	input = nil
end

-- Sounds

if minetest.get_modpath("default") then animalworld.sounds = default end
if minetest.get_modpath("mcl_sounds") then animalworld.sounds = mcl_sounds end

-- multiple texture helper by Poikilos

animalworld.multiply_texture = function(texture, mesh_count)
	-- mesh_count -- This must be the # of meshes in model.
	-- texture -- Provide a single texture or variants to use randomly.
	--
	--     If texture is not a table, it will be assumed to be a
	--     string, and table of length mesh_count will be returned so
	--     you don't have to type something like:
	--     { textures, textures, textures, ...}
	--     (The same texture will be applied to multiple body parts.)
	--
	--     If texture is a table, it will be assumed to be a list of
	--     variants (for mobs that get a random texture), and a nested
	--     table will be returned where each element is of length
	--     mesh_count so you don't have to type something like
	--     {
	--         {texturemonkey.png, texturemonkey.png, texturemonkey.png, ...},
	--         {texturemonkey2.png, texturemonkey2.png, texturemonkey2.png, ...},
	--         {texturemonkey3.png, texturemonkey3.png, texturemonkey3.png, ...},
	--     }
	--     (The same variant will be applied to multiple body
	--     parts, but a variant is still selected at random by
	--     register_mob.)
	if not texture then
		error("You must provide a texture string or table of variants.")
	end
	if not mesh_count then
		error(
			"You must provide a mesh_count" ..
			" (The number of meshes in the model file)." ..
			" See the traceback below for what file called" ..
			" multiply_texture incorrectly."
		)
	end
	local multi_mesh_texture = {}
	if type(texture) == "table" then
		-- It is a list-like table of variant texture filenames.
		local texture_filename = nil
		for variant_i = 1,#texture,1 do
			multi_mesh_texture[variant_i] = {}
			texture_filename = texture[variant_i]
			if type(texture_filename) == "table" then
				texture_filename = texture_filename[1]
				-- ^ In case the mobs-style nested table was passed,
				--   copy the single texture for each variant.
			end
			for multimesh_texture_i = 1,mesh_count,1 do
				multi_mesh_texture[variant_i][multimesh_texture_i] = texture_filename
			end
		end
	else
		-- It is a single texture filename string.
		for multimesh_texture_i = 1,mesh_count,1 do
			multi_mesh_texture[multimesh_texture_i] = texture
		end
	end
	return multi_mesh_texture
end

-- Keep flying animals clear of walls, used as do_custom (or called from one).
-- Their 3D models are much wider than their collision box (0.1 to 0.3): a bird
-- pressed against the glass of an aviary shows its wings, tail or body on the
-- other side, as if it went through. Mobs Redo does not steer fliers away from
-- walls, so they spend most of their time against them. Keep the centre at
-- least the model's half-width (measured in the .b3d files, rest pose) from
-- any solid node, turning back towards open space. Birds that walk and glide
-- ignore fences and walls here: respect_fences handles those, and being turned
-- away from them all the time in a pen makes them hop more and fly over.

animalworld.model_reach = {
	["animalworld:bat"] = 0.53, ["animalworld:owl"] = 0.57,
	["animalworld:parrotflying"] = 1.0, -- model 1.41, capped
	["animalworld:stellerseagle"] = 0.91, ["animalworld:vulture"] = 0.9,
	["animalworld:puffin"] = 0.41, ["animalworld:dragonfly"] = 0.36,
	["animalworld:wasp"] = 0.21,
	-- birds that walk and glide (fall_speed -1)
	["animalworld:blackbird"] = 0.56, ["animalworld:blackgrouse"] = 0.56,
	["animalworld:parrot"] = 1.0, -- model 1.41, capped
	["animalworld:roadrunner"] = 0.71, ["animalworld:robin"] = 0.29,
	["animalworld:toucan"] = 0.62,
}

local function is_barrier(pos)
	local name = minetest.get_node(pos).name
	return minetest.get_item_group(name, "fence") > 0
		or minetest.get_item_group(name, "wall") > 0
end

local function is_solid(pos)
	local def = minetest.registered_nodes[minetest.get_node(pos).name]
	return def and def.walkable ~= false
end

animalworld.keep_clear = function(self)

	local reach = animalworld.model_reach[self.name]

	if not reach or self.health <= 0 or self.state == "die" then return end

	local pos = self.object:get_pos() ; if not pos then return end
	local cb = self.prop.collisionbox
	local y = pos.y + (cb[2] + cb[5]) / 2 -- body height
	local away_x, away_z = 0, 0

	for _, d in ipairs({{1, 0}, {-1, 0}, {0, 1}, {0, -1}}) do

		local p = {x = pos.x + d[1] * reach, y = y, z = pos.z + d[2] * reach}

		if is_solid(p) and (self.fly or not is_barrier(p)) then
			away_x, away_z = away_x - d[1], away_z - d[2]
		end
	end

	if away_x == 0 and away_z == 0 then return end

	local vel = self.object:get_velocity()

	if vel and vel.x * away_x + vel.z * away_z > 0 then return end -- leaving already

	self.delay = 0
	self:set_yaw(minetest.dir_to_yaw({x = away_x, y = 0, z = away_z})
			- (self.rotate or 0) + math.random() - 0.5, 0)
	self.state = "walk"
	self:set_velocity(self.walk_velocity)
end

-- Walking animals pass through each other (see respect_fences), so keep them
-- apart softly instead: an animal that overlaps another mob (its collision box,
-- seen from above, at the same height) slides sideways away from it. Only
-- horizontal: they never stand on each other's backs again. The push is added
-- each time Mobs Redo sets the velocity, and kept up to date between those.

local mob_set_velocity = mobs.mob_class.set_velocity
local MAX_PUSH = 1.5

local function separation(self)

	local pos = self.object:get_pos() ; if not pos then return 0, 0 end
	local cb = self.prop.collisionbox
	local half = (cb[4] - cb[1]) / 2
	local push_x, push_z = 0, 0

	for _, obj in ipairs(minetest.get_objects_inside_radius(pos, half + 1.5)) do

		local ent = obj:get_luaentity()
		local ocb = ent and ent ~= self and ent._cmi_is_mob and ent.prop
				and ent.prop.collisionbox
		local p = ocb and (ent.health or 0) > 0 and not obj:get_attach()
				and obj:get_pos()

		if p and pos.y + cb[2] < p.y + ocb[5] and p.y + ocb[2] < pos.y + cb[5] then

			local reach = half + (ocb[4] - ocb[1]) / 2
			local dx, dz = pos.x - p.x, pos.z - p.z
			local dist_sq = dx * dx + dz * dz

			if dist_sq < reach * reach then

				local dist = math.sqrt(dist_sq)

				if dist < 0.01 then -- right on top of each other
					local a = math.random() * math.pi * 2
					dx, dz, dist = math.cos(a), math.sin(a), 1
				end

				local force = (reach - math.min(dist, reach)) * 4 / dist

				push_x = push_x + dx * force
				push_z = push_z + dz * force
			end
		end
	end

	local len = math.sqrt(push_x * push_x + push_z * push_z)

	if len > MAX_PUSH then
		push_x, push_z = push_x * MAX_PUSH / len, push_z * MAX_PUSH / len
	end

	return push_x, push_z
end

-- replaces Mobs Redo's set_velocity on each walking animal (not saved: a function)
local function set_velocity(self, v)

	mob_set_velocity(self, v)

	local push_x, push_z = separation(self)

	self.temp.aw_push_x, self.temp.aw_push_z = push_x, push_z

	if push_x ~= 0 or push_z ~= 0 then

		local vel = self.object:get_velocity()

		if vel then
			vel.x, vel.z = vel.x + push_x, vel.z + push_z
			self.object:set_velocity(vel)
		end
	end
end

-- between two set_velocity calls (up to 1 second), every other step
local function keep_apart(self)

	local t = self.temp

	t.aw_sep_step = (t.aw_sep_step or 0) + 1

	if t.aw_sep_step < 2 then return end

	t.aw_sep_step = 0

	local push_x, push_z = separation(self)
	local old_x, old_z = t.aw_push_x or 0, t.aw_push_z or 0

	if push_x == old_x and push_z == old_z then return end

	local vel = self.object:get_velocity() ; if not vel then return end

	vel.x, vel.z = vel.x + push_x - old_x, vel.z + push_z - old_z
	self.object:set_velocity(vel)
	t.aw_push_x, t.aw_push_z = push_x, push_z
end

-- Keep walking animals inside fences, used as do_custom (or called from one).
-- Fences, gates and walls are only 1 node high for collisions (unless the game
-- enables tall fences), so an animal that is in the air next to one (after a
-- jump, or gliding down for birds) lands on top with its stepheight and walks
-- off on the other side. While airborne, turn back before a fence, gate or wall
-- ahead of it or below it (turning, not braking: Mobs Redo sets the speed again
-- along the yaw right after do_custom). Walking on the ground is untouched:
-- Mobs Redo never jumps towards a fence, and stepheight 0.6 cannot climb it.

animalworld.respect_fences = function(self)

	if self.fly or self.health <= 0 or self.state == "die" then return end

	-- Mobs Redo leaves objects solid to each other: animals in a pen climb onto
	-- each other's backs, and from there onto the fence. Make them pass through
	-- each other instead (Mobs Redo still pushes them aside from players), and
	-- push them softly apart so they do not show inside each other. Set once
	-- per activation: self.temp is never saved with the mob.
	if not self.temp.aw_solo then
		self.object:set_properties({collide_with_objects = false})
		self.set_velocity = set_velocity
		self.temp.aw_solo = true
	end

	keep_apart(self)

	-- birds that glide (fall_speed -1): their model must not show through walls
	if self.fall_speed > -2 then
		animalworld.keep_clear(self)
	end

	local vel = self.object:get_velocity()

	if not vel or vel.y == 0 then return end -- on the ground

	local speed = math.sqrt(vel.x * vel.x + vel.z * vel.z)

	if speed < 0.05 then return end

	local pos = self.object:get_pos() ; if not pos then return end
	local cb = self.prop.collisionbox
	local feet = pos.y + cb[2]
	local d = (cb[4] + 0.5) / speed

	-- a fence from the feet down to 4 nodes below (high jumpers like the
	-- kangaroo, and birds gliding down with a low fall_speed, pass above it)
	local function barrier_below(x, z)

		for dy = 0.1, -3.9, -1 do

			if is_barrier({x = x, y = feet + dy, z = z}) then return true end
		end
	end

	if barrier_below(pos.x, pos.z)
	or barrier_below(pos.x + vel.x * d, pos.z + vel.z * d) then

		self.delay = 0
		self:set_yaw(math.atan2(vel.x, -vel.z) - (self.rotate or 0), 0)
		vel.x, vel.z = -vel.x, -vel.z
		self.object:set_velocity(vel)
	end
end

-- Keep small insects (ant, termite, locust, mosquito, wasp, dragonfly) out of
-- water, used as do_custom.
-- Mobs Redo only steers clear of water for mobs with water_damage, and its probe
-- (collisionbox + 0.5 ahead) misses such tiny mobs anyway. Every step, turn back
-- before water ahead; a flier also climbs away from water just below it. One that
-- still ends up in water heads for the nearest bank.

local function is_water(pos)
	return minetest.get_item_group(minetest.get_node(pos).name, "water") > 0
end

animalworld.avoid_water = function(self, dtime)

	if self.health <= 0 or self.state == "die" then return end

	animalworld.respect_fences(self) -- ant, termite and locust walk
	animalworld.keep_clear(self) -- wasp and dragonfly fly

	local pos = self.object:get_pos()
	local vel = self.object:get_velocity()

	if not pos or not vel then return end

	if is_water(pos) then

		if self.fly and vel.y < 1 then
			vel.y = 1 ; self.object:set_velocity(vel)
		end

		-- look for the bank once per second
		self.water_timer = (self.water_timer or 0) + dtime
		if self.water_timer < 1 then return end
		self.water_timer = 0

		local land = minetest.find_nodes_in_area_under_air(
				vector.offset(pos, -5, -2, -5), vector.offset(pos, 5, 1, 5),
				{"group:crumbly", "group:cracky", "group:choppy"})
		local best, best_d

		for _, p in ipairs(land or {}) do

			local d = vector.distance(pos, p)

			if not best_d or d < best_d then best, best_d = p, d end
		end

		if best then
			self.delay = 0
			self:yaw_to_pos(best, 0, 0)
			self.state = "walk"
			self:set_animation("walk")
			self:set_velocity(self.walk_velocity)
		end

		return
	end

	-- water ahead (or one node down ahead, for walkers): turn back
	local speed = math.sqrt(vel.x * vel.x + vel.z * vel.z)

	if speed > 0.05 then

		local ahead = vector.offset(pos, vel.x / speed * 0.6, 0, vel.z / speed * 0.6)

		if is_water(ahead)
		or (not self.fly and is_water(vector.offset(ahead, 0, -1, 0))) then

			self.delay = 0
			self:set_yaw(math.atan2(vel.x, -vel.z) - (self.rotate or 0)
					+ math.random() - 0.5, 0)
			self:set_velocity(speed)
			return
		end
	end

	-- flier skimming the surface: climb
	if self.fly and vel.y <= 0 and is_water(vector.offset(pos, 0, -0.75, 0)) then
		vel.y = 1 ; self.object:set_velocity(vel)
	end
end

-- Keep aquatic animals inside their water, used as do_custom.
-- Mobs Redo keeps the vertical speed a swimmer was given (often towards a random
-- water node above) and never stops it at the surface, nor at the edge of its
-- water: they break the surface or leave a tank or a beach, then lose air_damage
-- every second, and lost health never comes back. Every step, stop rising before
-- the body leaves the water, and turn back before swimming (or walking, for the
-- lobster) out of it. Swimmers also need stepheight = 0, otherwise the engine
-- lifts them onto a tank rim or up a beach, one node at a time.

animalworld.keep_in_water = function(self, dtime)

	if self.health <= 0 or self.state == "die" then return end

	local pos = self.object:get_pos()
	local vel = self.object:get_velocity()

	if not pos or not vel then return end

	local cb = self.prop.collisionbox
	local feet = pos.y + cb[2] + 0.1 -- where Mobs Redo looks for standing_in

	-- already out of the water: Mobs Redo handles it (flight correction, air damage)
	if not is_water({x = pos.x, y = feet, z = pos.z}) then return end

	local changed = false

	-- vertical (swimmers only): keep the whole body under the surface
	if self.fly and vel.y > 0
	and not is_water({x = pos.x, y = pos.y + cb[5] + 0.3, z = pos.z}) then
		vel.y = 0 ; changed = true
	end

	-- horizontal: look just past the body in the direction of travel
	local speed = math.sqrt(vel.x * vel.x + vel.z * vel.z)

	if speed > 0.05 then

		local d = (cb[4] + 0.5) / speed

		if not is_water({x = pos.x + vel.x * d, y = feet, z = pos.z + vel.z * d}) then

			-- turn back (set_velocity moves along yaw + rotate), keeping the vertical fix
			self.delay = 0
			self:set_yaw(math.atan2(vel.x, -vel.z) - (self.rotate or 0)
					+ math.random() - 0.5, 0)
			self.object:set_velocity(vel)
			self:set_velocity(speed)
			return
		end
	end

	if changed then self.object:set_velocity(vel) end
end

-- Dangerous animals (wolf, bear, shark...): "monster" by default, as upstream (cannot be tamed,
-- removed with only_peaceful_mobs), or "animal" with animalworld.dangerous_animals = animal:
-- tamed like the other animals, with food that matches their diet

animalworld.dangerous_type = minetest.settings:get("animalworld.dangerous_animals") == "animal"
	and "animal" or "monster"

local diets = {
	plants = { -- farming food
		"farming:wheat", "farming:barley", "farming:corn", "farming:carrot", "farming:potato",
		"farming:cabbage", "farming:lettuce", "farming:beetroot", "farming:cucumber",
		"farming:melon_slice", "farming:pumpkin_slice", "farming:blueberries",
		"farming:raspberries", "farming:blackberry", "farming:grapes", "farming:sugar",
		"farming:bread",
	},
	meat = { -- raw meat
		"mobs:meat_raw", "mobs:pork_raw", "mobs:mutton_raw", "mobs:chicken_raw", "mobs:rabbit_raw",
		"animalworld:pork_raw", "animalworld:rabbit_raw", "animalworld:chicken_raw",
		"animalworld:raw_athropod",
	},
	fish = { -- raw fish and seafood (group: every ethereal fish)
		"group:food_fish_raw", "animalworld:rawfish", "animalworld:rawmollusk",
		"animalworld:whalemeat_raw", "xocean:fish_edible",
	}
}

-- follow list of a dangerous animal from its diets ("plants", "meat", "fish"), nil for a monster
animalworld.diet = function(...)

	if animalworld.dangerous_type ~= "animal" then return end

	local list = {}

	for _, diet in ipairs({...}) do
		for _, item in ipairs(diets[diet]) do list[#list + 1] = item end
	end

	return list
end

-- right-click of a dangerous animal: fed 4 times it is tamed, then protect or capture (nil for a monster)
if animalworld.dangerous_type == "animal" then

	animalworld.tame = function(self, clicker)

		if mobs:feed_tame(self, clicker, 4, false, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 0, 25, 25, false, nil) then return end
	end
end

-- Animals that mobs_animal also adds (panda, rat): when its own is enabled, animalworld leaves them out and
-- turns the existing ones (and their eggs) into the mobs_animal ones

animalworld.in_mobs_animal = function(mob)
	return minetest.get_modpath("mobs_animal") ~= nil
		and minetest.settings:get_bool("mobs_animal." .. mob) ~= false
end

-- Families: the animals of a family do not attack each other (attack_ignore, used by the predators of
-- each family), they attack the other animals only. Also lists the mobs_animal relatives (panda, kitten...)

animalworld.families = {
	birds = {
		"animalworld:blackbird", "animalworld:blackgrouse", "animalworld:cockatoo", "animalworld:goose",
		"animalworld:nandu", "animalworld:owl", "animalworld:parrot", "animalworld:parrotflying",
		"animalworld:puffin", "animalworld:roadrunner", "animalworld:robin", "animalworld:stellerseagle",
		"animalworld:toucan", "animalworld:vulture", "mobs_animal:chicken", "mobs_animal:penguin",
	},
	bears = {"animalworld:bear", "animalworld:polarbear", "animalworld:panda", "mobs_animal:panda"},
	cats = {"animalworld:tiger", "animalworld:snowleopard", "mobs_animal:kitten"},
	canids = {"animalworld:wolf", "animalworld:fox"},
	arachnids = {"animalworld:spider", "animalworld:spidermale", "animalworld:scorpion"},
	snakes = {"animalworld:kobra", "animalworld:viper"},
	seals = {"animalworld:leopardseal", "animalworld:seal"},
	mustelids = {"animalworld:volverine", "animalworld:otter"},
}

-- Spawn rules of each animal, kept for the animal book (bestiary.lua)

animalworld.spawn_rules = {}

local mobs_spawn = mobs.spawn

mobs.spawn = function(self, def)

	if type(def) == "table" and def.name then

		local rules = animalworld.spawn_rules[def.name] or {}

		rules[#rules + 1] = def
		animalworld.spawn_rules[def.name] = rules
	end

	return mobs_spawn(self, def)
end

-- Animals

dofile(path .. "seal.lua")
dofile(path .. "hare.lua")
dofile(path .. "moose.lua")
dofile(path .. "crocodile.lua")
dofile(path .. "manatee.lua")
dofile(path .. "tiger.lua")
dofile(path .. "camel.lua")
dofile(path .. "elephant.lua")
dofile(path .. "carp.lua")
dofile(path .. "trout.lua")
dofile(path .. "blackbird.lua")
dofile(path .. "bear.lua") 
dofile(path .. "boar.lua")
dofile(path .. "kangaroo.lua")
dofile(path .. "tortoise.lua")
dofile(path .. "hippo.lua")
dofile(path .. "shark.lua")
dofile(path .. "nandu.lua")
dofile(path .. "yak.lua")
dofile(path .. "spider.lua")
dofile(path .. "spidermale.lua")
dofile(path .. "crab.lua")
dofile(path .. "reindeer.lua")
dofile(path .. "volverine.lua")
dofile(path .. "owl.lua")
dofile(path .. "frog.lua")
dofile(path .. "monitor.lua")
dofile(path .. "gnu.lua")
dofile(path .. "puffin.lua")
dofile(path .. "anteater.lua")
dofile(path .. "hyena.lua")
dofile(path .. "rat.lua")
dofile(path .. "vulture.lua")
dofile(path .. "toucan.lua")
dofile(path .. "snowleopard.lua")
dofile(path .. "lobster.lua")
dofile(path .. "squid.lua")
dofile(path .. "kobra.lua")
dofile(path .. "bat.lua")
dofile(path .. "ant.lua")
dofile(path .. "termite.lua")
dofile(path .. "wasp.lua")
dofile(path .. "snail.lua")
dofile(path .. "locust.lua")
dofile(path .. "dragonfly.lua")
dofile(path .. "nymph.lua")
dofile(path .. "divingbeetle.lua")
dofile(path .. "olm.lua")
dofile(path .. "goldenmole.lua")
dofile(path .. "scorpion.lua")
dofile(path .. "goby.lua")
dofile(path .. "treelobster.lua")
dofile(path .. "notoptera.lua")
dofile(path .. "seahorse.lua")
dofile(path .. "polarbear.lua")
dofile(path .. "muskox.lua")
dofile(path .. "fox.lua")
dofile(path .. "beluga.lua")
dofile(path .. "leopardseal.lua")
dofile(path .. "stellerseagle.lua")
dofile(path .. "otter.lua")
dofile(path .. "monkey.lua")
dofile(path .. "zebra.lua")
dofile(path .. "indianrhino.lua")
dofile(path .. "giraffe.lua")
dofile(path .. "koala.lua")
dofile(path .. "clamydosaurus.lua")
dofile(path .. "echidna.lua")
dofile(path .. "mosquito.lua")
dofile(path .. "beaver.lua")
dofile(path .. "goose.lua")
dofile(path .. "ibex.lua")
dofile(path .. "marmot.lua")
dofile(path .. "wolf.lua")
if animalworld.in_mobs_animal("panda") then
	mobs:alias_mob("animalworld:panda", "mobs_animal:panda")
else
	dofile(path .. "panda.lua")
end
dofile(path .. "hermitcrab.lua")
dofile(path .. "cockatoo.lua")
dofile(path .. "parrot.lua")
dofile(path .. "parrotflying.lua")
dofile(path .. "stingray.lua")
dofile(path .. "blackgrouse.lua")
dofile(path .. "viper.lua")
dofile(path .. "wildboar.lua")
dofile(path .. "tapir.lua")
dofile(path .. "iguana.lua")
dofile(path .. "oryx.lua")
dofile(path .. "roadrunner.lua")
dofile(path .. "cockroach.lua")
dofile(path .. "robin.lua")
dofile(path .. "orangutan.lua")

-- Load tundravegetation

if minetest.settings:get_bool("animalworld.tundravegetation") ~= false then
	dofile(path .. "tundravegetation.lua")
end

-- Load trophies

if minetest.settings:get_bool("animalworld.trophies") ~= false then
	dofile(path .. "trophies.lua")
end

-- Load hunger

if minetest.get_modpath("hunger_ng") then
	dofile(path .. "hunger.lua")
end

-- Load concretecrafting

if minetest.get_modpath("default") then
	dofile(path .. "concretecrafting.lua")
end

-- Load custom spawning

if mobs.custom_spawn_animalworld then
	dofile(path .. "spawn.lua")
end

mobs.spawn = mobs_spawn

-- Load the animal book

dofile(path .. "bestiary.lua")


print ("[MOD] Wilhelmines Animal World loaded")
