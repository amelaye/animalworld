-- Les animaux d'une même famille s'attaquent-ils ? Un enclos fermé par famille, 2 individus de chaque
-- espèce. Le lièvre (dans l'enclos des canidés) est un témoin : le loup doit rester son prédateur.
local SIM = ...
local DURATION = SIM.setting("duration", 90)
local FAMILIES = {
	{"ours", {"bear", "polarbear", "panda"}},
	{"félins", {"tiger", "snowleopard"}},
	{"canidés", {"wolf", "fox"}},
	{"arachnides", {"spider", "spidermale", "scorpion"}},
	{"serpents", {"kobra", "viper"}},
	{"phoques", {"leopardseal", "seal"}},
	{"mustélidés", {"volverine", "otter"}},
}
local STEP = 20
local P1 = vector.new(-8, -2, -8)
local P2 = vector.new(-8 + STEP * #FAMILIES, 8, 8)

core.after(1, function()
	SIM.prepare(P1, P2, function()
		SIM.build(P1, P2, function(x, y, z)
			if y < 0 then return "default:dirt" end
			if y == 0 then return "default:dirt_with_grass" end
			local lx = (x + 8) % STEP - 8
			local inside = lx >= -6 and lx <= 6 and math.abs(z) <= 6
			if x > -8 + STEP * (#FAMILIES - 1) + 8 then return "air" end
			if inside and (math.abs(lx) == 6 or math.abs(z) == 6) and y <= 6 then return "default:glass" end
			if inside and y == 7 then return "default:glass" end
			return "air"
		end)
		local all, pens = {}, {}
		for f, fam in ipairs(FAMILIES) do
			local cx = (f - 1) * STEP
			local members, n = {}, 0
			local total = #fam[2] * 2 + (fam[1] == "canidés" and 1 or 0)
			local function put(short, label)
				n = n + 1
				local a = (n / total) * math.pi * 2
				local t = SIM.spawn("animalworld:" .. short, vector.new(cx + math.cos(a) * 2.5, 1, math.sin(a) * 2.5))
				t.short, t.fam = label or short, fam[1]
				members[#members + 1] = t
				all[#all + 1] = t
				return t
			end
			for _, s in ipairs(fam[2]) do put(s) ; put(s) end
			local hare = fam[1] == "canidés" and put("hare", "hare (témoin)") or nil
			pens[#pens + 1] = {name = fam[1], members = members, hare = hare}
		end
		SIM.watch(all, DURATION, nil, function()
			local bad = 0
			for _, pen in ipairs(pens) do
				local lines = {}
				for _, t in ipairs(pen.members) do
					local d = t.maxhp and t.minhp and (t.maxhp - t.minhp) or 0
					if t ~= pen.hare then
						if d > 0 or t.dead then bad = bad + 1 end
					end
					local c = {}
					for k, v in pairs(t.causes) do c[#c + 1] = ("%s=%d"):format(k, v) end
					lines[#lines + 1] = ("%s -%d%s%s"):format(t.short, d, t.dead and " MORT" or "",
						#c > 0 and (" [" .. table.concat(c, " ") .. "]") or "")
				end
				SIM.log("%-11s %s", pen.name, table.concat(lines, " | "))
			end
			SIM.check(bad == 0, "%d animal(aux) blessé(s) par un congénère de sa famille", bad)
			SIM.finish(("bilan : blessés=%d"):format(bad))
		end)
	end)
end)
