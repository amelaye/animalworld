-- The Animals of Minerland: an illustrated book of the animals, opened from an item or with /animaux.
-- Most facts are read from the registered mobs (follow, drops, health, attack...) and from the spawn
-- rules recorded in init.lua (animalworld.spawn_rules); only what the engine cannot tell (scientific
-- name, class, breeding) is written in the table below.

local S = minetest.get_translator("animalworld")
local FORMNAME = "animalworld:bestiary"

-- {mob, name, scientific name, class, breeding}
--   breeding: feed = number of foods, breed / tame = what feeding does (mobs:feed_tame), or
--   dangerous = true (animalworld.tame: tamed with 4 foods when animalworld.dangerous_animals = animal)
-- in plate order: class, then French name
local ANIMALS = {
	{"animalworld:ibex", S("Ibex"), "Capra ibex", "mammals", feed = 4, breed = false, tame = true},
	{"animalworld:beluga", S("Beluga Whale"), "Delphinapterus leucas", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:muskox", S("Musk Ox"), "Ovibos moschatus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:volverine", S("Wolverine"), "Gulo gulo", "mammals", dangerous = true},
	{"animalworld:beaver", S("Beaver"), "Castor fiber", "mammals", dangerous = true},
	{"animalworld:camel", S("Camel"), "Camelus bactrianus", "mammals", feed = 8, breed = true, tame = true},
	{"mobs_animal:kitten", nil, "Felis catus", "mammals", feed = 4, breed = true, tame = true},
	{"animalworld:bat", S("Bat"), "Chiroptera", "mammals", feed = 4, breed = false, tame = true},
	{"animalworld:boar", S("Boar"), "Sus scrofa domesticus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:anteater", S("Anteater"), "Myrmecophaga tridactyla", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:giraffe", S("Giraffe"), "Giraffa camelopardalis", "mammals", feed = 4, breed = false, tame = true},
	{"animalworld:gnu", S("Gnu"), "Connochaetes taurinus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:hippo", S("Hippo"), "Hippopotamus amphibius", "mammals", dangerous = true},
	{"animalworld:hyena", S("Hyena"), "Crocuta crocuta", "mammals", dangerous = true},
	{"animalworld:kangaroo", S("Kangaroo"), "Macropus rufus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:koala", S("Koala"), "Phascolarctos cinereus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:manatee", S("Manatee"), "Trichechus manatus", "mammals", feed = 4, breed = false, tame = true},
	{"mobs_animal:bunny", nil, "Oryctolagus cuniculus", "mammals", feed = 4, breed = true, tame = true},
	{"animalworld:hare", S("Hare"), "Lepus europaeus", "mammals", feed = 4, breed = true, tame = true},
	{"animalworld:wolf", S("Wolf"), "Canis lupus", "mammals", dangerous = true},
	{"animalworld:otter", S("Otter"), "Lutra lutra", "mammals", feed = 4, breed = false, tame = true},
	{"animalworld:leopardseal", S("Leopard Seal"), "Hydrurga leptonyx", "mammals", dangerous = true},
	{"animalworld:marmot", S("Marmot"), "Marmota marmota", "mammals", feed = 8, breed = true, tame = true},
	{"mobs_animal:sheep_white", nil, "Ovis aries", "mammals", feed = 8, breed = true, tame = true, sheep = true},
	{"animalworld:orangutan", S("Orang Utan"), "Pongo pygmaeus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:oryx", S("Oryx"), "Oryx gazella", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:bear", S("Bear"), "Ursus arctos", "mammals", dangerous = true},
	{"animalworld:polarbear", S("Polar Bear"), "Ursus maritimus", "mammals", dangerous = true},
	{"mobs_animal:panda", nil, "Ailuropoda melanoleuca", "mammals", feed = 20, breed = true, tame = true},
	{"animalworld:panda", S("Panda"), "Ailuropoda melanoleuca", "mammals", dangerous = true},
	{"animalworld:snowleopard", S("Snow Leopard"), "Panthera uncia", "mammals", dangerous = true},
	{"mobs_animal:pumba", nil, "Phacochoerus africanus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:seal", S("Seal"), "Phoca vitulina", "mammals", feed = 4, breed = false, tame = true},
	{"animalworld:rat", S("Rat"), "Rattus norvegicus", "mammals", feed = 0},
	{"mobs_animal:rat", nil, "Rattus norvegicus", "mammals", feed = 4, breed = true, tame = true},
	{"animalworld:fox", S("Fox"), "Vulpes vulpes", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:reindeer", S("Reindeer"), "Rangifer tarandus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:indianrhino", S("Indian Rhino"), "Rhinoceros unicornis", "mammals", feed = 4, breed = false, tame = true},
	{"animalworld:wildboar", S("Wild Boar"), "Sus scrofa", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:monkey", S("Monkey"), "Macaca", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:tapir", S("Tapir"), "Tapirus terrestris", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:goldenmole", S("Golden Mole"), "Chrysochloridae", "mammals", feed = 0},
	{"animalworld:tiger", S("Tiger"), "Panthera tigris", "mammals", dangerous = true},
	{"mobs_animal:cow", nil, "Bos taurus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:yak", S("Yak"), "Bos grunniens", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:zebra", S("Zebra"), "Equus quagga", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:echidna", S("Echidna"), "Tachyglossus aculeatus", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:moose", S("Moose"), "Alces alces", "mammals", feed = 8, breed = true, tame = true},
	{"animalworld:elephant", S("Elephant"), "Loxodonta africana", "mammals", dangerous = true},
	{"animalworld:cockatoo", S("Cockatoo"), "Cacatua galerita", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:owl", S("Owl"), "Strix aluco", "birds", dangerous = true},
	{"animalworld:roadrunner", S("Roadrunner"), "Geococcyx californianus", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:puffin", S("Puffin"), "Fratercula arctica", "birds", feed = 4, breed = false, tame = true},
	{"mobs_animal:penguin", nil, "Spheniscidae", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:blackbird", S("Blackbird"), "Turdus merula", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:nandu", S("Nandu"), "Rhea americana", "birds", feed = 8, breed = true, tame = true, eggs = 100},
	{"animalworld:goose", S("Goose"), "Anser anser", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:parrot", S("Parrot"), "Ara macao", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:parrotflying", S("Flying Parrot"), "Ara macao", "birds", feed = 4, breed = false, tame = true},
	{"mobs_animal:chicken", nil, "Gallus gallus domesticus", "birds", feed = 8, breed = true, tame = true, eggs = 200},
	{"animalworld:stellerseagle", S("Stellers Sea Eagle"), "Haliaeetus pelagicus", "birds", dangerous = true},
	{"animalworld:robin", S("Robin"), "Erithacus rubecula", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:toucan", S("Toucan"), "Ramphastos toco", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:blackgrouse", S("Black Grouse"), "Lyrurus tetrix", "birds", feed = 8, breed = true, tame = true, eggs = 100},
	{"animalworld:vulture", S("Vulture"), "Gyps fulvus", "birds", feed = 4, breed = false, tame = true},
	{"animalworld:kobra", S("Cobra"), "Naja naja", "reptiles", dangerous = true},
	{"animalworld:crocodile", S("Crocodile"), "Crocodylus niloticus", "reptiles", dangerous = true},
	{"animalworld:frog", S("Frog"), "Rana temporaria", "reptiles", feed = 8, breed = true, tame = true},
	{"animalworld:iguana", S("Iguana"), "Iguana iguana", "reptiles", feed = 8, breed = true, tame = true},
	{"animalworld:clamydosaurus", S("Clamydosaurus"), "Chlamydosaurus kingii", "reptiles", feed = 8, breed = true, tame = true},
	{"animalworld:olm", S("Olm"), "Proteus anguinus", "reptiles", feed = 4, breed = false, tame = true},
	{"animalworld:tortoise", S("Tortoise"), "Testudinidae", "reptiles", feed = 8, breed = true, tame = true},
	{"animalworld:monitor", S("Monitor Lizard"), "Varanus", "reptiles", dangerous = true},
	{"animalworld:viper", S("Viper"), "Vipera berus", "reptiles", dangerous = true},
	{"animalworld:carp", S("Carp"), "Cyprinus carpio", "fish", feed = 4, breed = false, tame = true},
	{"animalworld:goby", S("Goby"), "Gobiidae", "fish", feed = 4, breed = false, tame = true},
	{"animalworld:seahorse", S("Seahorse"), "Hippocampus", "fish", feed = 4, breed = false, tame = true},
	{"animalworld:stingray", S("Stingray"), "Dasyatis pastinaca", "fish", dangerous = true},
	{"animalworld:shark", S("Shark"), "Carcharodon carcharias", "fish", dangerous = true},
	{"animalworld:trout", S("Trout"), "Salmo trutta", "fish", feed = 4, breed = false, tame = true},
	{"mobs_animal:bee", nil, "Apis mellifera", "invertebrates", feed = 0, hive = true},
	{"animalworld:spider", S("Spider"), "Araneae", "invertebrates", dangerous = true},
	{"animalworld:spidermale", S("Spider Male"), "Araneae", "invertebrates", dangerous = true},
	{"animalworld:hermitcrab", S("Hermit Crab"), "Paguroidea", "invertebrates", feed = 8, breed = true, tame = true},
	{"animalworld:cockroach", S("Cockroach"), "Blattodea", "invertebrates", feed = 8, breed = true, tame = true},
	{"animalworld:squid", S("Squid"), "Teuthida", "invertebrates", feed = 4, breed = false, tame = true},
	{"animalworld:crab", S("Crab"), "Brachyura", "invertebrates", feed = 8, breed = true, tame = true},
	{"animalworld:locust", S("Locust"), "Locusta migratoria", "invertebrates", feed = 4, breed = false, tame = true},
	{"animalworld:divingbeetle", S("Diving Beetle"), "Dytiscus marginalis", "invertebrates", dangerous = true},
	{"animalworld:snail", S("Snail"), "Helix pomatia", "invertebrates", feed = 8, breed = true, tame = true},
	{"animalworld:ant", S("Ant"), "Formica rufa", "invertebrates", dangerous = true},
	{"animalworld:notoptera", S("Notoptera"), "Notoptera", "invertebrates", feed = 8, breed = true, tame = true},
	{"animalworld:wasp", S("Wasp"), "Vespula vulgaris", "invertebrates", dangerous = true},
	{"animalworld:lobster", S("Lobster"), "Homarus gammarus", "invertebrates", feed = 8, breed = true, tame = true},
	{"animalworld:nymph", S("Dragonfly Nymph"), "Anisoptera (larva)", "invertebrates", feed = 8, breed = true, tame = true},
	{"animalworld:dragonfly", S("Dragonfly"), "Anisoptera", "invertebrates", feed = 4, breed = false, tame = true},
	{"animalworld:mosquito", S("Mosquito"), "Culicidae", "invertebrates", dangerous = true},
	{"animalworld:treelobster", S("Tree Lobster"), "Dryococelus australis", "invertebrates", feed = 8, breed = true, tame = true},
	{"animalworld:scorpion", S("Scorpion"), "Scorpiones", "invertebrates", dangerous = true},
	{"animalworld:termite", S("Termite"), "Isoptera", "invertebrates", dangerous = true},
}

-- mobs_animal may register its spawn rules before animalworld records them: nodes and neighbours are read
-- from its ABM, the rest (hidden by Mobs Redo) is copied here from mobs_animal
local MOBS_ANIMAL_SPAWN = { -- {min_height, max_height, day_toggle, min_light, max_light, active_object_count}
	["mobs_animal:bee"] = {3, 200, true, 14, 15, 1}, ["mobs_animal:bunny"] = {5, 200, true, 14, 15, 1},
	["mobs_animal:chicken"] = {5, 200, true, 14, 15, 1}, ["mobs_animal:cow"] = {5, 200, true, 14, 15, 1},
	["mobs_animal:kitten"] = {5, 50, true, 14, 15, 1}, ["mobs_animal:panda"] = {10, 80, true, 14, 15, 1},
	["mobs_animal:penguin"] = {0, 200, true, 14, 15, 1}, ["mobs_animal:pumba"] = {0, 200, true, 14, 15, 1},
	["mobs_animal:rat"] = {-31000, 0, nil, 3, 9, 1}, ["mobs_animal:sheep_white"] = {0, 400, true, 14, 15, 3},
}

-- only the animals registered on this server (mobs_animal may be missing; animalworld leaves out its panda
-- and rat when mobs_animal adds them, see init.lua)
minetest.register_on_mods_loaded(function()
	for i = #ANIMALS, 1, -1 do
		local def = minetest.registered_entities[ANIMALS[i][1]]
		if not (def and def._cmi_is_mob) then table.remove(ANIMALS, i) end
	end
end)

local CLASS = {
	mammals = S("Mammals"), birds = S("Birds"), reptiles = S("Reptiles and amphibians"),
	fish = S("Fish"), invertebrates = S("Invertebrates"),
}

-- habitat words from the spawn nodes
local MILIEU = {
	["default:dry_dirt_with_dry_grass"] = S("Savanna"), ["default:dirt_with_dry_grass"] = S("Savanna"),
	["default:acacia_leaves"] = S("Savanna"),
	["default:dirt_with_rainforest_litter"] = S("Jungle"), ["default:jungleleaves"] = S("Jungle"),
	["default:water_source"] = S("Sea and lakes"), ["default:water_flowing"] = S("Sea and lakes"),
	["default:river_water_source"] = S("Rivers"), ["default:river_water_flowing"] = S("Rivers"),
	["default:papyrus"] = S("Rivers"),
	["default:dirt_with_grass"] = S("Grasslands and forests"), ["default:dirt"] = S("Grasslands and forests"),
	["ethereal:green_dirt"] = S("Grasslands and forests"),
	["ethereal:grove_dirt"] = S("Groves"), ["ethereal:prairie_dirt"] = S("Flower prairie"),
	["group:flower"] = S("Flower prairie"),
	["default:dirt_with_coniferous_litter"] = S("Coniferous forest"),
	["default:pine_needles"] = S("Coniferous forest"),
	["ethereal:bamboo_dirt"] = S("Bamboo forest"),
	["default:desert_sand"] = S("Desert"), ["default:desert_sandstone"] = S("Desert"),
	["default:desert_stone"] = S("Desert"), ["default:sandstone"] = S("Desert"),
	["ethereal:dry_dirt"] = S("Arid lands"),
	["default:permafrost"] = S("Tundra"), ["default:permafrost_with_moss"] = S("Tundra"),
	["default:permafrost_with_stones"] = S("Tundra"),
	["default:snowblock"] = S("Snow and ice"), ["default:dirt_with_snow"] = S("Snow and ice"),
	["default:snow"] = S("Snow and ice"), ["default:ice"] = S("Snow and ice"),
	["default:sand"] = S("Beaches"),
	["ethereal:mushroom_dirt"] = S("Mushroom forest"), ["ethereal:gray_dirt"] = S("Grey lands"),
	["ethereal:fiery_dirt"] = S("Volcanic lands"), ["ethereal:crystal_dirt"] = S("Crystal plains"),
	["ethereal:tawny_dirt"] = S("Tawny hills"), ["ethereal:mud"] = S("Marsh"),
	["animalworld:anthill"] = S("Anthills"), ["animalworld:waspnest"] = S("Wasp nests"),
	["animalworld:termitemould"] = S("Termite mounds"), ["air"] = S("In the air"),
	["default:mossycobble"] = S("Ruins"),
}

local GROUPS = {
	grass = S("Grasses"), normal_grass = S("Grasses"), flora = S("Flowering plants"), flower = S("Flowers"),
	food_banana = S("All bananas"), food_fish_raw = S("All raw fish"),
}

-- colours on the parchment
local INK, MOSS, MUTED, LIGHT = "#2f2412", "#2e6a4c", "#6b5a40", "#f6efda"

local function hesc(s) -- hypertext escape
	return (tostring(s or ""):gsub("\\", "\\\\"):gsub("<", "\\<"):gsub(">", "\\>"))
end

local function color(c, s)
	return "<style color=" .. c .. ">" .. s .. "</style>"
end

local function list_of(v)
	if v == nil then return {} end
	return type(v) == "table" and v or {v}
end

local function item_name(name)
	return ItemStack(name):get_short_description()
end

-- an existing item (or group) of a list: {item = name to draw, text = label}, nil if unknown
local function known_item(name)
	local group = name:match("^group:(.+)$")
	if group then
		for iname, def in pairs(minetest.registered_items) do
			if (def.groups or {})[group] then
				return {item = iname, text = GROUPS[group] or S("Group @1", group)}
			end
		end
		return nil
	end
	name = minetest.registered_aliases[name] or name
	if name == "air" or not minetest.registered_items[name] then return nil end
	return {item = name, text = item_name(name)}
end

local function items_line(list)
	local out, seen = {}, {}
	for _, n in ipairs(list) do
		local k = known_item(n)
		if k and not seen[k.text] then
			seen[k.text] = true
			out[#out + 1] = "<item name=" .. k.item .. " width=26 height=26> " .. hesc(k.text)
		end
	end
	return out
end

-- -------------------------------------------------------------------------------- page sections

local function spawn_rules(mob)
	local rules = animalworld.spawn_rules and animalworld.spawn_rules[mob]
	if rules then return rules end
	local extra = MOBS_ANIMAL_SPAWN[mob]
	rules = {}
	for _, abm in ipairs(minetest.registered_abms) do
		if abm.label == mob .. " spawning" then
			local r = {nodes = abm.nodenames, neighbors = abm.neighbors}
			if extra then
				r.min_height, r.max_height, r.day_toggle = extra[1], extra[2], extra[3]
				r.min_light, r.max_light, r.active_object_count = extra[4], extra[5], extra[6]
			end
			rules[#rules + 1] = r
		end
	end
	return rules
end

local function habitat(mob)
	local rules = spawn_rules(mob)
	if #rules == 0 then
		return hesc(S("It does not spawn on its own in the wild."))
	end
	local milieux, seen_m, nodes, neighbors, heights, times, aoc = {}, {}, {}, {}, {}, {}, 0
	local underground = true
	for _, r in ipairs(rules) do
		if (r.max_height or 31000) >= 0 then underground = false end
	end
	for _, r in ipairs(rules) do
		for _, n in ipairs(list_of(r.nodes)) do
			nodes[#nodes + 1] = n
			local m = MILIEU[n]
			if n == "default:stone" then m = underground and S("Caves") or S("Rocky mountains") end
			if m and known_item(n) ~= nil or n == "air" then
				if m and not seen_m[m] then seen_m[m] = true ; milieux[#milieux + 1] = m end
			end
		end
		for _, n in ipairs(list_of(r.neighbors)) do neighbors[#neighbors + 1] = n end
		local lo, hi = r.min_height or -31000, r.max_height or 31000
		local h
		if lo <= -30000 and hi >= 30000 then h = S("all altitudes")
		elseif lo <= -30000 then h = S("up to y = @1", hi)
		elseif hi >= 30000 then h = S("from y = @1", lo)
		else h = S("between y = @1 and y = @2", lo, hi) end
		heights[h] = true
		local t = r.day_toggle == true and S("by day") or r.day_toggle == false and S("at night") or S("day and night")
		if (r.max_light or 15) <= 7 then t = t .. ", " .. S("in the dark")
		elseif (r.min_light or 0) >= 10 then t = t .. ", " .. S("in bright light") end
		times[t] = true
		aoc = math.max(aoc, r.active_object_count or 0)
	end
	if underground and not seen_m[S("Caves")] then milieux[#milieux + 1] = S("Underground") end
	local function keys(t)
		local o = {}
		for k in pairs(t) do o[#o + 1] = k end
		table.sort(o)
		return o
	end
	local out = {}
	if #milieux > 0 then
		out[#out + 1] = "<b><bigger>" .. hesc(table.concat(milieux, "  ·  ")) .. "</bigger></b>"
	end
	out[#out + 1] = color(MUTED, hesc(S("Spawns on:"))) .. " " .. table.concat(items_line(nodes), "   ")
	local nb = items_line(neighbors)
	if #nb > 0 then
		out[#out + 1] = color(MUTED, hesc(S("Near:"))) .. " " .. table.concat(nb, "   ")
	end
	out[#out + 1] = color(MUTED, hesc(S("Altitude:"))) .. " " .. hesc(table.concat(keys(heights), " / "))
	local when = hesc(table.concat(keys(times), " / "))
	if aoc > 0 then when = when .. ",  " .. hesc(S("at most @1 nearby", aoc)) end
	out[#out + 1] = color(MUTED, hesc(S("Spawns:"))) .. " " .. when
	return table.concat(out, "\n")
end

-- danger when the animal is attacked: label, colour, filled blocks (0 to 4), explanation and details
local function hostility(def)
	local dmg = def.damage or 0
	local h = {lines = {}}
	local icon = function(tex)
		return "<img name=" .. tex .. " width=20 height=20>  "
	end
	if def.passive or not def.attack_type or dmg == 0 then
		h.filled = 0
		if def.runaway then
			h.label, h.color, h.text = S("Shy"), "#2f6f8a", S("It runs away when hit and never attacks.")
		else
			h.label, h.color, h.text = S("Harmless"), "#2e7a46", S("It does not react when hit and never attacks.")
		end
	else
		local levels = { -- by damage per hit (2 = one heart)
			{3, S("Defends itself"), "#9a7414"},
			{7, S("Combative"), "#b0621a"},
			{11, S("Dangerous"), "#b0451c"},
			{math.huge, S("Formidable"), "#a02e1e"},
		}
		for i, l in ipairs(levels) do
			if dmg <= l[1] then
				h.filled, h.label, h.color = i, l[2], l[3]
				break
			end
		end
		h.text = S("It fights back when hit.")
		local hearts = ""
		for _ = 1, math.min(10, math.floor(dmg / 2)) do
			hearts = hearts .. "<img name=heart.png width=17 height=17>"
		end
		if dmg % 2 == 1 and dmg < 20 then
			hearts = hearts .. "<img name=heart.png^[sheet:2x1:0,0 width=9 height=17>"
		end
		local n = tostring(dmg / 2):gsub("%.", ",")
		h.lines[#h.lines + 1] = icon("animalworld_book_claw.png") .. hearts .. "  " .. hesc(S("@1 hearts per hit", n))
		if def.attack_type == "shoot" or def.attack_type == "dogshoot" then
			h.lines[#h.lines + 1] = icon("animalworld_book_claw.png") .. hesc(S("It also shoots projectiles."))
		end
		-- attack on sight: never with enable_peaceful_player (Mobs Redo spares every player)
		if not minetest.settings:get_bool("enable_peaceful_player") and def.attack_players ~= false
		and (not def.specific_attack or table.indexof(def.specific_attack, "player") > 0) then
			local t = S("It also attacks players who come within @1 blocks, unprovoked.", def.view_range or 0)
			if def.docile_by_day then t = t .. " " .. S("Only at night.") end
			h.lines[#h.lines + 1] = icon("animalworld_book_eye.png") .. hesc(t)
		end
		local prey = {}
		for _, target in ipairs(def.specific_attack or {}) do
			if target ~= "player" and minetest.registered_items[target] then prey[#prey + 1] = item_name(target) end
		end
		if #prey > 0 then
			h.lines[#h.lines + 1] = icon("animalworld_book_paw.png") .. hesc(S("It hunts: @1", table.concat(prey, ", ")))
		elseif def.attack_animals then
			-- attack_ignore: its family (animalworld.families) is spared
			local t = def.attack_ignore and S("It hunts other animals, but spares its own family.")
				or S("It hunts other animals.")
			h.lines[#h.lines + 1] = icon("animalworld_book_paw.png") .. hesc(t)
		end
		if def.group_attack then
			h.lines[#h.lines + 1] = icon("animalworld_book_paw.png") .. hesc(S("Its group comes to help."))
		end
	end
	local hp_min, hp_max = def.hp_min or 0, def.hp_max or def.hp_min or 0
	if def.initial_properties and def.initial_properties.hp_max then hp_max = def.initial_properties.hp_max end
	local hp = hp_min == hp_max and tostring(hp_min) or S("@1 to @2", hp_min, hp_max)
	h.lines[#h.lines + 1] = icon("heart.png") .. hesc(S("@1 health points", hp))
	return h
end

local function food(def)
	local list = items_line(list_of(def.follow))
	if #list == 0 then return hesc(S("It eats nothing you can give it.")) end
	return table.concat(list, "     ") .. "\n" .. color(MUTED, hesc(S("Hold one of these foods: it follows you.")))
end

local function breeding(entry, def)
	local feed, breed, tame = entry.feed or 0, entry.breed, entry.tame
	if entry.dangerous then
		if def.on_rightclick and def.on_rightclick == animalworld.tame then
			feed, breed, tame = 4, false, true
		else
			feed, breed, tame = 0, false, false
		end
	end
	local out = {}
	if breed and feed > 0 then
		out[#out + 1] = "<b><big>" .. hesc(S("Breeds")) .. "</big></b>"
		out[#out + 1] = hesc(S("1. Feed it @1 times with one of its foods (right-click, food in hand).", feed))
			.. (tame and " " .. hesc(S("It also becomes your animal.")) or "")
		out[#out + 1] = hesc(S("2. It looks for a mate for 30 seconds: feed a second one right next to it."))
		out[#out + 1] = hesc(S("3. A baby is born. It grows up in 20 minutes; each food you give it removes 10 % of the remaining time."))
		out[#out + 1] = hesc(S("4. The parents can breed again after 5 minutes."))
	elseif entry.eggs then
		out[#out + 1] = "<b><big>" .. hesc(S("Lays eggs")) .. "</big></b>"
	elseif entry.hive then
		out[#out + 1] = "<b><big>" .. hesc(S("Born in beehives")) .. "</big></b>"
		out[#out + 1] = hesc(S("Placing a beehive has 1 chance in 4 to release a bee."))
	else
		out[#out + 1] = "<b><big>" .. hesc(S("Does not breed")) .. "</big></b>"
		out[#out + 1] = hesc(S("It only lives in the wild: it spawns in its natural habitat but has no young."))
	end
	if entry.eggs then
		out[#out + 1] = hesc(S("It lays an egg now and then (1 chance in @1 every 10 seconds). Thrown, the egg has 1 chance in 10 to hatch a chick.", entry.eggs))
	end
	if entry.sheep then out[#out + 1] = hesc(S("Right-click it with a dye to colour its wool.")) end
	if tame and not breed and feed > 0 then
		out[#out + 1] = color(MUTED, hesc(S("Taming:"))) .. " "
			.. hesc(S("Feed it @1 times (right-click with the food in hand). Once tamed, it only attacks you if you hit it.", feed))
	elseif not tame then
		out[#out + 1] = color(MUTED, hesc(S("Taming:"))) .. " " .. hesc(S("Cannot be tamed."))
	end
	return table.concat(out, "\n")
end

local function drops(def)
	local out = {}
	for _, d in ipairs(def.drops or {}) do
		local k = known_item(d.name)
		if k then
			local mn, mx = d.min or 1, d.max or 1
			local q = mn == mx and tostring(mn) or S("@1 to @2", mn, mx)
			local ch = d.chance or 1
			local pct = ch <= 1 and "100" or (string.format("%.1f", 100 / ch):gsub("%.0$", ""):gsub("%.", ","))
			out[#out + 1] = "<item name=" .. k.item .. " width=26 height=26> <b>" .. hesc(k.text) .. "</b>   "
				.. color(MUTED, hesc(S("Quantity: @1", q))) .. "   " .. color(MUTED, hesc(S("Chance: @1 %", pct)))
		end
	end
	if #out == 0 then return hesc(S("It drops nothing.")) end
	out[#out + 1] = color(MUTED, hesc(S("A baby drops nothing. Killed by fire or lava, its meat drops already cooked.")))
	return table.concat(out, "\n")
end

-- -------------------------------------------------------------------------------- formspec

local function fnum(v)
	return (string.format("%.2f", v):gsub("0+$", ""):gsub("%.$", ""))
end

local function model(def, x, y, w, h)
	local props = def.initial_properties or def
	local tex = def.texture_list or props.textures or {}
	if type(tex[1]) == "table" then tex = tex[1] end
	local list = {}
	for i, t in ipairs(tex) do list[i] = minetest.formspec_escape(t) end
	local anim = def.animation or {}
	local frames = (anim.stand_start or 0) .. "," .. (anim.stand_end or 0)
	return ("model[%s,%s;%s,%s;awb_model;%s;%s;-12,200;false;true;%s;%s]"):format(fnum(x), fnum(y), fnum(w),
		fnum(h), minetest.formspec_escape(props.mesh or def.mesh or ""), table.concat(list, ","), frames,
		anim.speed_normal or 15)
end

local function hostility_card(def, x, y, w, h)
	local d = hostility(def)
	local esc = minetest.formspec_escape
	local out = {
		("background9[%s,%s;%s,%s;animalworld_book_card.png;false;6]"):format(fnum(x), fnum(y), fnum(w), fnum(h)),
		("background9[%s,%s;%s,1.05;%s;false;4]"):format(fnum(x + 0.2), fnum(y + 0.2), fnum(w - 0.4),
			esc("animalworld_book_band.png^[multiply:" .. d.color)),
		("hypertext[%s,%s;%s,1.05;awb_level;%s]"):format(fnum(x + 0.4), fnum(y + 0.2), fnum(w - 3), esc(
			"<global valign=middle margin=0 color=" .. LIGHT .. " size=13>" .. hesc(S("If attacked")) .. "\n"
			.. "<style size=24><b>" .. hesc(d.label) .. "</b></style>")),
	}
	for i = 1, 4 do -- gauge: one block per level of danger
		local tex = "animalworld_book_block.png^[multiply:" .. (i <= d.filled and LIGHT or "#000000^[opacity:70")
		out[#out + 1] = ("image[%s,%s;0.46,0.46;%s]"):format(fnum(x + w - 2.55 + (i - 1) * 0.56), fnum(y + 0.49),
			esc(tex))
	end
	local text = "<global valign=top margin=2 color=" .. INK .. " size=16>" .. hesc(d.text) .. "\n"
		.. table.concat(d.lines, "\n")
	out[#out + 1] = ("hypertext[%s,%s;%s,%s;awb_danger;%s]"):format(fnum(x + 0.25), fnum(y + 1.35), fnum(w - 0.5),
		fnum(h - 1.45), esc(text))
	return table.concat(out)
end

local W, H = 20, 12.6
local CLASS_ORDER = {"mammals", "birds", "reptiles", "fish", "invertebrates"}
local CLASS_SHORT = {
	mammals = S("Mammals"), birds = S("Birds"), reptiles = S("Reptiles"), fish = S("Fish"),
	invertebrates = S("Invertebrates"),
}
local state = {} -- [player] = {view = "home" or plate number, cls = class filter, q = search, scroll = 0}

local function animal_name(entry)
	return entry[2] or item_name(entry[1])
end

local function frame()
	return table.concat({
		"formspec_version[6]",
		("size[%s,%s]"):format(W, H),
		"no_prepend[]",
		"bgcolor[#00000088;true]",
		("background9[0,0;%s,%s;animalworld_book_bg.png;false;24]"):format(W, H),
		"box[9.95,0.7;0.1,11.2;#5a4a2a30]",
		("style_type[button;bgcolor=%s;textcolor=#f3ead0]"):format(MOSS),
		("button_exit[%s,0.2;1.6,0.6;awb_close;%s]"):format(fnum(W - 2.4), minetest.formspec_escape(S("Close"))),
	})
end

local function page(index)
	local entry = ANIMALS[index]
	local def = minetest.registered_entities[entry[1]]
	local section = function(title)
		return "<h><b>" .. hesc(title) .. "</b></h>"
	end
	local text = table.concat({
		"<global margin=8 valign=top color=" .. INK .. " size=17><tag name=h color=" .. MOSS .. " size=15>",
		section(S("Habitat")), "\n", habitat(entry[1]), "\n\n",
		section(S("Food")), "\n", food(def), "\n\n",
		section(S("Breeding")), "\n", breeding(entry, def), "\n\n",
		section(S("Drops on death")), "\n", drops(def),
	})
	local chips = {"<i>" .. hesc(entry[3]) .. "</i>"}
	if def.fly and list_of(def.fly_in)[1] ~= "air" then chips[#chips + 1] = hesc(S("Aquatic")) end
	if def.fly and list_of(def.fly_in)[1] == "air" then chips[#chips + 1] = hesc(S("Flies")) end
	chips[#chips + 1] = hesc(entry[1]:match("^([^:]+)"))
	local title = table.concat({
		"<global margin=2 valign=top color=" .. INK .. " size=16>",
		color(MOSS, "<b>" .. hesc(CLASS[entry[4]]) .. "  ·  " .. hesc(S("Plate @1", index)) .. "</b>"), "\n",
		"<style size=36><b>", hesc(animal_name(entry)), "</b></style>\n",
		color(MUTED, table.concat(chips, "  ·  ")),
	})
	local esc = minetest.formspec_escape
	local nav = {("button[0.9,0.2;2.2,0.6;awb_home;%s]"):format(esc(S("Contents")))}
	if ANIMALS[index - 1] then
		nav[#nav + 1] = ("button[3.3,0.2;3.6,0.6;awb_prev;%s]"):format(esc("< " .. animal_name(ANIMALS[index - 1])))
	end
	if ANIMALS[index + 1] then
		nav[#nav + 1] = ("button[13.0,0.2;3.6,0.6;awb_next;%s]"):format(esc(animal_name(ANIMALS[index + 1]) .. " >"))
	end
	return table.concat({
		frame(), table.concat(nav),
		"background9[0.9,0.9;8.6,5.3;animalworld_book_plate.png;false;6]",
		model(def, 1.05, 1.0, 8.3, 5.1),
		"hypertext[0.95,6.3;8.5,1.95;awb_title;" .. esc(title) .. "]",
		hostility_card(def, 0.9, 8.3, 8.6, 3.5),
		"hypertext[10.45,0.8;8.75,11.1;awb_text;" .. esc(text) .. "]",
	})
end

-- search without case nor accents (French, German)
local FOLD = {["é"] = "e", ["è"] = "e", ["ê"] = "e", ["ë"] = "e", ["à"] = "a", ["â"] = "a", ["ä"] = "a",
	["î"] = "i", ["ï"] = "i", ["ô"] = "o", ["ö"] = "o", ["ù"] = "u", ["û"] = "u", ["ü"] = "u", ["ç"] = "c",
	["É"] = "e", ["È"] = "e", ["Ê"] = "e", ["À"] = "a", ["Ç"] = "c", ["Œ"] = "oe", ["œ"] = "oe", ["ß"] = "ss"}

local function fold(s)
	s = tostring(s or ""):gsub("[\xC3\xC5][\x80-\xBF]", function(c) return FOLD[c] or c end)
	return s:lower()
end

local function matches(entry, q, lang)
	if q == "" then return true end
	local name = animal_name(entry)
	for _, s in ipairs({minetest.get_translated_string(lang, name), minetest.get_translated_string("en", name),
			entry[3]}) do
		if fold(s):find(q, 1, true) then return true end
	end
	return false
end

local function home(player_name)
	local st = state[player_name]
	local esc = minetest.formspec_escape
	local info = minetest.get_player_information(player_name) or {}
	local lang = info.lang_code
	if not lang or lang == "" then lang = "en" end
	local q = fold(st.q)
	local fs = {frame(),
		"image[1.36,0.95;7.68,9.6;animalworld_book_cover.png]",
		"hypertext[0.9,10.75;8.6,1.1;awb_intro;" .. esc("<global halign=center color=" .. MUTED .. " size=15>"
			.. hesc(S("@1 animals. Click on an animal to open its plate.", #ANIMALS))) .. "]",
		"hypertext[10.45,0.75;8.75,0.9;awb_toc;" .. esc("<global color=" .. INK .. " size=26><b>"
			.. hesc(S("Contents")) .. "</b>") .. "]",
		"style_type[button;font_size=*0.85]",
	}
	-- class filter
	local tabs, x = {{"all", S("All"), 1.15}}, 10.45
	for _, k in ipairs(CLASS_ORDER) do
		tabs[#tabs + 1] = {k, CLASS_SHORT[k], k == "invertebrates" and 1.85 or k == "mammals" and 1.6 or 1.3}
	end
	for _, t in ipairs(tabs) do
		local on = st.cls == t[1]
		fs[#fs + 1] = ("style[awb_cls_%s;bgcolor=%s;textcolor=%s]"):format(t[1], on and MOSS or "#d8ccaa",
			on and "#f3ead0" or INK)
		fs[#fs + 1] = ("button[%s,1.7;%s,0.6;awb_cls_%s;%s]"):format(fnum(x), fnum(t[3]), t[1], esc(t[2]))
		x = x + t[3] + 0.08
	end
	fs[#fs + 1] = ("field[10.45,2.5;6.5,0.65;awb_q;;%s]"):format(esc(st.q))
	fs[#fs + 1] = "field_close_on_enter[awb_q;false]"
	fs[#fs + 1] = ("button[17.05,2.5;2.15,0.65;awb_go;%s]"):format(esc(S("Search")))
	-- list of the animals, in two columns, under a title per class
	local list, y, col, shown = {}, 0, 0, 0
	for _, k in ipairs(CLASS_ORDER) do
		if st.cls == "all" or st.cls == k then
			local first = true
			for i, entry in ipairs(ANIMALS) do
				if entry[4] == k and matches(entry, q, lang) then
					if first then
						if col == 1 then y, col = y + 1.05, 0 end
						list[#list + 1] = ("hypertext[0,%s;8.2,0.6;awb_h_%s;%s]"):format(fnum(y), k,
							esc("<global color=" .. MOSS .. " size=16><b>" .. hesc(CLASS[k]) .. "</b>"))
						y, first = y + 0.6, false
					end
					local cx = col * 4.15
					local egg = minetest.registered_items[entry[1]] and entry[1] or "animalworld:bestiary"
					list[#list + 1] = ("item_image_button[%s,%s;0.9,0.9;%s;awb_open_%d;]"):format(fnum(cx), fnum(y),
						egg, i)
					list[#list + 1] = ("hypertext[%s,%s;3.15,0.95;awb_n_%d;%s]"):format(fnum(cx + 0.98), fnum(y), i,
						esc("<global valign=middle color=" .. INK .. " size=15><b>" .. hesc(animal_name(entry))
							.. "</b>\n" .. color(MUTED, "<style size=13>" .. hesc(S("Plate @1", i)) .. "</style>")))
					shown = shown + 1
					col = 1 - col
					if col == 0 then y = y + 1.05 end
				end
			end
		end
	end
	if col == 1 then y = y + 1.05 end
	if shown == 0 then
		list[#list + 1] = "hypertext[0,0;8.2,1;awb_none;" .. esc("<global color=" .. MUTED .. " size=16>"
			.. hesc(S("No animal matches your search."))) .. "]"
	end
	local view_h = 8.6
	local max = math.max(0, math.ceil((y - view_h) * 10))
	fs[#fs + 1] = ("scrollbaroptions[max=%d;smallstep=10;largestep=60;arrows=hide]"):format(max)
	fs[#fs + 1] = ("scrollbar[18.95,3.3;0.25,%s;vertical;awb_scroll;%d]"):format(fnum(view_h),
		math.min(st.scroll or 0, max))
	fs[#fs + 1] = ("scroll_container[10.45,3.3;8.4,%s;awb_scroll;vertical;0.1]"):format(fnum(view_h))
	fs[#fs + 1] = table.concat(list)
	fs[#fs + 1] = "scroll_container_end[]"
	return table.concat(fs)
end

local function show(name)
	if not minetest.get_player_by_name(name) then return end
	local st = state[name] or {view = "home", cls = "all", q = "", scroll = 0}
	state[name] = st
	minetest.show_formspec(name, FORMNAME, st.view == "home" and home(name) or page(st.view))
end

minetest.register_on_player_receive_fields(function(player, formname, fields)
	if formname ~= FORMNAME then return false end
	local name = player:get_player_name()
	local st = state[name]
	if not st or fields.quit or fields.awb_close then return true end
	if fields.awb_scroll then
		local v = minetest.explode_scrollbar_event(fields.awb_scroll)
		if v.type == "CHG" then st.scroll = v.value end
	end
	local redraw = false
	for field in pairs(fields) do -- the fields only navigate: every number is checked against the table
		local n = tonumber(field:match("^awb_open_(%d+)$"))
		local cls = field:match("^awb_cls_(%a+)$")
		if n and ANIMALS[n] then
			st.view, redraw = n, true
		elseif cls and (cls == "all" or CLASS[cls]) then
			st.cls, st.scroll, st.view, redraw = cls, 0, "home", true
		end
	end
	if fields.awb_go or fields.key_enter_field == "awb_q" then
		st.q, st.scroll, redraw = tostring(fields.awb_q or ""):sub(1, 40), 0, true
	end
	if fields.awb_home then st.view, redraw = "home", true end
	if type(st.view) == "number" then
		if fields.awb_prev and ANIMALS[st.view - 1] then st.view, redraw = st.view - 1, true end
		if fields.awb_next and ANIMALS[st.view + 1] then st.view, redraw = st.view + 1, true end
	end
	if redraw then show(name) end
	return true
end)

minetest.register_on_leaveplayer(function(player)
	state[player:get_player_name()] = nil
end)

-- -------------------------------------------------------------------------------- item, recipe, command

local function open_book(itemstack, user)
	if user and user:is_player() then show(user:get_player_name()) end
	return itemstack
end

minetest.register_craftitem("animalworld:bestiary", {
	description = S("The Animals of Minerland") .. "\n" .. minetest.colorize("#e8b84a", S("Click to open.")),
	short_description = S("The Animals of Minerland"),
	inventory_image = "animalworld_book.png",
	wield_image = "animalworld_book.png",
	stack_max = 1,
	groups = {book = 1, flammable = 3},
	on_use = open_book,
	on_secondary_use = open_book,
	on_place = function(itemstack, placer, pointed_thing)
		-- keep the right-click of chests, doors... working
		if pointed_thing and pointed_thing.type == "node" then
			local node = minetest.get_node(pointed_thing.under)
			local ndef = minetest.registered_nodes[node.name]
			if ndef and ndef.on_rightclick and placer and not placer:get_player_control().sneak then
				return ndef.on_rightclick(pointed_thing.under, node, placer, itemstack, pointed_thing) or itemstack
			end
		end
		return open_book(itemstack, placer)
	end,
})

if minetest.get_modpath("default") then
	minetest.register_craft({
		type = "shapeless",
		output = "animalworld:bestiary",
		recipe = {"default:book", "animalworld:chicken_feather"},
	})
end

minetest.register_chatcommand("animaux", {
	description = S("Open the book of animals"),
	func = function(name)
		show(name)
		return true
	end,
})

-- button in Unified Inventory
local ui = minetest.get_modpath("unified_inventory") and rawget(_G, "unified_inventory")
if ui then
	ui.register_button("animalworld_bestiary", {
		type = "image",
		image = "animalworld_book.png",
		tooltip = S("The Animals of Minerland"),
		action = function(player) show(player:get_player_name()) end,
	})
end

animalworld.bestiary = {page = page, home = home, show = show, animals = ANIMALS, state = state}
