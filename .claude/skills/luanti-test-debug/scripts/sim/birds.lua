-- Les rapaces (hibou, pygargue) attaquent-ils les autres oiseaux ? Volière fermée, 2 de chaque rapace
-- et des oiseaux « victimes » ; un lièvre sert de témoin (il doit rester une proie).
local SIM = ...
local DURATION = SIM.setting("duration", 90)
local P1, P2 = vector.new(-8, -2, -8), vector.new(8, 8, 8)
local BIRDS = {"parrot", "parrotflying", "cockatoo", "toucan", "robin", "blackbird", "goose", "puffin", "vulture",
	"roadrunner", "blackgrouse", "nandu"}
local PREDATORS = {"owl", "stellerseagle"}

core.after(1, function()
	SIM.prepare(P1, P2, function()
		SIM.build(P1, P2, function(x, y, z)
			if y < 0 then return "default:dirt" end
			if y == 0 then return "default:dirt_with_grass" end
			local wall = math.abs(x) == 6 or math.abs(z) == 6
			if wall and y <= 6 then return "default:glass" end
			if y == 7 and math.abs(x) <= 6 and math.abs(z) <= 6 then return "default:glass" end
			return "air"
		end)
		local preds, victims = {}, {}
		local function put(short, list, i, n, y)
			local a = (i / n) * math.pi * 2
			local pos = vector.new(math.cos(a) * 2.5, y, math.sin(a) * 2.5)
			local t = SIM.spawn("animalworld:" .. short, pos)
			t.short = short
			list[#list + 1] = t
			return t
		end
		for _, s in ipairs(PREDATORS) do for i = 1, 2 do put(s, preds, i, 2, 2) end end
		for i, s in ipairs(BIRDS) do put(s, victims, i, #BIRDS, 1.5) end
		local hare = SIM.spawn("animalworld:hare", vector.new(1, 1, 1)) ; hare.short = "hare (témoin)"
		victims[#victims + 1] = hare
		local all = {}
		for _, t in ipairs(preds) do all[#all + 1] = t end
		for _, t in ipairs(victims) do all[#all + 1] = t end
		SIM.watch(all, DURATION, nil, function()
			local hurt, lost = 0, 0
			for _, t in ipairs(victims) do
				local d = t.maxhp and t.minhp and (t.maxhp - t.minhp) or 0
				local status = t.dead and "MORT" or t.gone and "disparu" or "vivant"
				local causes = {}
				for k, v in pairs(t.causes) do causes[#causes + 1] = ("%s=%d"):format(k, v) end
				SIM.log("%-16s PV %s → %s (perdus %d) %s %s", t.short, tostring(t.maxhp), tostring(t.minhp), d, status,
					table.concat(causes, " "))
				if t.short ~= "hare (témoin)" and (d > 0 or t.dead) then hurt = hurt + 1 end
			end
			local h = victims[#victims]
			SIM.log("témoin lièvre : %s", (h.dead or (h.maxhp - h.minhp) > 0) and "attaqué (normal)" or "intact")
			SIM.check(hurt == 0, "%d oiseau(x) blessé(s) par les rapaces", hurt)
			SIM.finish(("bilan : oiseaux blessés=%d"):format(hurt))
		end)
	end)
end)
