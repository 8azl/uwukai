local Env = getgenv and getgenv() or {}
local Run = { Connections = {}, Loops = {}, Seen = {}, Bad = {}, Alive = true }
do
	local old = Env.UwukaiBF
	if type(old) == "table" and type(old.Stop) == "function" then
		pcall(old.Stop)
	end
	Env.UwukaiBF = Run
	Env.UwukaiBFBoot = os.clock()
end

local Library
for attempt = 1, 20 do
	local ok, result = pcall(function()
		return loadstring(game:HttpGet("https://raw.githubusercontent.com/8azl/uwukai/refs/heads/main/ui/Uwukai.luau"))()
	end)
	if ok and type(result) == "table" then
		Library = result
		break
	end
	task.wait(math.min(attempt * 2, 15))
end
if not Library then
	return
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CollectionService = game:GetService("CollectionService")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer
while not (LocalPlayer and game:IsLoaded()) do
	task.wait()
	LocalPlayer = Players.LocalPlayer
end

local Flags = Library.Flags
local SetFlags = Library.SetFlags
local LOADER = 'local e = getgenv and getgenv() or {} local t0 = os.clock() for i = 1, 12 do if (e.UwukaiBFBoot or -1) >= t0 then break end pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/8azl/uwukai/refs/heads/main/Uwukz"))() end) for _ = 1, 30 do if (e.UwukaiBFBoot or -1) >= t0 then break end task.wait(1) end end'
local SETTINGS = "uwukai/BloxFruits.json"

local G = {}
local U = {}
local Move = {}
local Combat = {}
local Farm = {}
local Boss = {}
local Chest = {}
local Haki = {}
local Stats = {}
local Fruit = {}
local Raid = {}
local Misc = {}

local HINTS = {
	["Pirate Millionaire"] = Vector3.new(-713, 99, 5712),
	["Pistol Billionaire"] = Vector3.new(-723, 147, 5932),
	["Dragon Crew Warrior"] = Vector3.new(7022, 56, -730),
	["Dragon Crew Archer"] = Vector3.new(6625, 378, 244),
	["Female Islander"] = Vector3.new(4693, 798, 859),
	["Venomous Assailant"] = Vector3.new(4902, 670, 39),
	["Marine Commodore"] = Vector3.new(2401, 123, -7589),
	["Marine Rear Admiral"] = Vector3.new(3588, 229, -7085),
	["Fishman Raider"] = Vector3.new(-10941, 332, -8760),
	["Fishman Captain"] = Vector3.new(-11035, 332, -9087),
	["Forest Pirate"] = Vector3.new(-13446, 413, -7760),
	["Mythological Pirate"] = Vector3.new(-13510, 584, -6987),
	["Jungle Pirate"] = Vector3.new(-11778, 426, -10592),
	["Musketeer Pirate"] = Vector3.new(-13282, 496, -9565),
	["Reborn Skeleton"] = Vector3.new(-8764, 142, 5963),
	["Living Zombie"] = Vector3.new(-10227, 421, 6161),
	["Demonic Soul"] = Vector3.new(-9579, 6, 6194),
	["Posessed Mummy"] = Vector3.new(-9579, 6, 6194),
	["Peanut Scout"] = Vector3.new(-1993, 187, -10103),
	["Peanut President"] = Vector3.new(-2215, 159, -10474),
	["Ice Cream Chef"] = Vector3.new(-877, 118, -11032),
	["Ice Cream Commander"] = Vector3.new(-877, 118, -11032),
	["Cookie Crafter"] = Vector3.new(-2021, 38, -12028),
	["Cake Guard"] = Vector3.new(-2024, 38, -12026),
	["Baking Staff"] = Vector3.new(-1932, 38, -12848),
	["Head Baker"] = Vector3.new(-1932, 38, -12848),
	["Cocoa Warrior"] = Vector3.new(95, 73, -12309),
	["Chocolate Bar Battler"] = Vector3.new(647, 42, -12401),
	["Sweet Thief"] = Vector3.new(116, 36, -12478),
	["Candy Rebel"] = Vector3.new(47, 61, -12889),
	Ghost = Vector3.new(5251, 5, 1111)
}

local CODES = { "EASTEREXP", "SUB2GAMERROBOT_EXP1", "Sub2CaptainMaui", "Axiore", "kittgaming", "Magicbus", "JCWK", "Bluxxy", "TheGreatAce", "TantaiGaming", "StrawHatMaine", "Sub2Daigrock", "Sub2NoobMaster123", "Starcodeheo", "Fudd10", "Bignews", "Enyu_is_Pro", "Sub2OfficialNoobie", "fudd10_v2" }
local HITPARTS = { "Head", "UpperTorso", "LowerTorso", "ModelHitbox", "RightUpperArm", "LeftUpperArm" }
local WEAPONS = { Melee = "Melee", Sword = "Sword", Fruit = "Demon Fruit" }
local STATKEYS = { Melee = "Melee", Defense = "Defense", Sword = "Sword", Gun = "Gun", Fruit = "Demon Fruit" }
local RACETOOLS = { "Last Resort", "Agility", "Water Body", "Heavenly Blood", "Heightened Senses", "Energy Core", "Primordial Reign" }

do
	local Paths = {
		Net = "Modules/Net",
		CombatUtil = "Modules/CombatUtil",
		Quests = "Quests",
		Guide = "GuideModule",
		GuideData = "GuideModule/GuideData",
		Realm = "Util/Realm",
		Global = "Global",
		Gacha = "Controllers/GachaClient",
		Raids = "Raids"
	}
	local Keys = {
		Net = { "RemoteEvent", "RemoteFunction" },
		CombatUtil = { "CanAttack", "RunHitDetection", "GetWeaponData" },
		Quests = { "BanditQuest1", "MarineQuest" },
		Guide = { "AppendNPCData", "GetBestQuestLevel" },
		GuideData = { "abandonQuest", "HandleUpdate" },
		Realm = { "safeGetCurrentSeaAsync" },
		Gacha = { "CheckGachaAsync", "PurchaseGachaAsync" },
		Raids = { "raids", "advancedRaids" }
	}
	local Plain = { Quests = true, Raids = true, Global = true }
	local cache, raw, failed, logged = {}, {}, {}, {}
	local setId = setthreadidentity or set_thread_identity or setidentity or (syn and syn.set_thread_identity)
	local getId = getthreadidentity or get_thread_identity or getidentity or (syn and syn.get_thread_identity)

	function U.game(fn, ...)
		if not setId then
			return pcall(fn, ...)
		end
		local okId, old = pcall(function()
			return getId and getId() or 8
		end)
		old = okId and old or 8
		pcall(setId, 2)
		local res = table.pack(pcall(fn, ...))
		pcall(setId, old)
		return table.unpack(res, 1, res.n)
	end

	local function wrap(mod)
		local proxy = {}
		return setmetatable(proxy, {
			__index = function(_, k)
				local v = mod[k]
				if type(v) ~= "function" then
					return v
				end
				return function(self, ...)
					if self == proxy then
						self = mod
					end
					local res = table.pack(U.game(v, self, ...))
					if not res[1] then
						error(res[2], 0)
					end
					return table.unpack(res, 2, res.n)
				end
			end
		})
	end

	local function matches(t, keys)
		for _, k in keys do
			if rawget(t, k) == nil then
				return false
			end
		end
		return true
	end

	local function scan(key, node)
		local keys = Keys[key]
		if not (keys and getgc) then
			return nil
		end
		if getloadedmodules and node then
			local ok, list = pcall(getloadedmodules)
			if ok and type(list) == "table" and not table.find(list, node) then
				return nil
			end
		end
		local ok, objects = pcall(getgc, true)
		if not ok then
			return nil
		end
		for _, v in objects do
			if type(v) == "table" and matches(v, keys) then
				return v
			end
		end
		return nil
	end

	local function resolve(key)
		if key == "Global" and getrenv then
			local ok, env = pcall(getrenv)
			if ok and type(env) == "table" and type(env._G) == "table" then
				return env._G, "getrenv"
			end
		end
		local node = ReplicatedStorage
		for part in string.gmatch(Paths[key], "[^/]+") do
			node = node and node:FindFirstChild(part)
		end
		local err
		if node then
			local ok, mod = U.game(require, node)
			if ok and mod ~= nil then
				return mod, "require@2"
			end
			err = mod
		end
		local found = scan(key, node)
		if found then
			return found, "getgc"
		end
		return nil, err or "not found"
	end

	function U.raw(key)
		local _ = G[key]
		return raw[key]
	end

	setmetatable(G, {
		__index = function(_, key)
			if cache[key] ~= nil then
				return cache[key]
			end
			if not Paths[key] or os.clock() - (failed[key] or -1e9) < 30 then
				return nil
			end
			local mod, how = resolve(key)
			if mod == nil then
				failed[key] = os.clock()
				if not logged[key] then
					logged[key] = true
					warn("[uwukai] could not load " .. key .. ": " .. tostring(how))
				end
				return nil
			end
			raw[key] = mod
			Run.How = Run.How or {}
			Run.How[key] = how
			cache[key] = (type(mod) == "table" and not Plain[key]) and wrap(mod) or mod
			return cache[key]
		end
	})

	function U.remote(name)
		local folder = ReplicatedStorage:FindFirstChild("Remotes")
		return folder and folder:FindFirstChild(name)
	end

	function U.invoke(...)
		local remote = U.remote("CommF_")
		if not remote then
			return nil
		end
		local args = table.pack(...)
		local ok, a, b = pcall(function()
			return remote:InvokeServer(table.unpack(args, 1, args.n))
		end)
		if ok then
			return a, b
		end
		return nil
	end

	function U.fire(...)
		local remote = U.remote("CommE")
		if remote then
			local args = table.pack(...)
			pcall(function()
				remote:FireServer(table.unpack(args, 1, args.n))
			end)
		end
	end

	function U.net(kind, name)
		local Net = G.Net
		if Net then
			local ok, remote = pcall(Net[kind], Net, name)
			if ok and remote then
				return remote
			end
		end
		local folder = ReplicatedStorage:FindFirstChild("Modules")
		folder = folder and folder:FindFirstChild("Net")
		local remote = folder and folder:FindFirstChild((kind == "RemoteEvent" and "RE/" or "RF/") .. name)
		if remote and not remote:GetAttribute("Virtual") then
			return remote
		end
		return nil
	end

	function U.notify(text)
		pcall(function()
			Library:Notification({
				Name = "uwukai",
				Description = tostring(text),
				Duration = 4
			})
		end)
	end

	function U.char()
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if hum and root and hum.Health > 0 then
			return char, hum, root
		end
		return nil
	end

	function U.data(name)
		local folder = LocalPlayer:FindFirstChild("Data")
		local value = folder and folder:FindFirstChild(name)
		return value and value.Value
	end

	function U.level()
		return tonumber(U.data("Level")) or 1
	end

	function U.alive(model)
		if not (model and model.Parent) then
			return false
		end
		local hum = model:FindFirstChildOfClass("Humanoid")
		local root = model:FindFirstChild("HumanoidRootPart")
		return hum ~= nil and root ~= nil and hum.Health > 0
	end

	function U.dist(a)
		local _, _, root = U.char()
		if not root then
			return math.huge
		end
		return (root.Position - a).Magnitude
	end

	function U.combat()
		local char = LocalPlayer.Character
		if char and char:GetAttribute("InCombat") then
			return true
		end
		local Global = G.Global
		return type(Global) == "table" and Global.InCombat == true
	end

	function U.sea()
		if Run.Sea then
			return Run.Sea
		end
		local Realm = G.Realm
		if Realm then
			local ok, sea = pcall(Realm.safeGetCurrentSeaAsync)
			if ok and type(sea) == "string" then
				Run.Sea = sea
				return sea
			end
		end
		return "Sea1"
	end

	function U.seen(key, ttl)
		local at = Run.Seen[key]
		return at ~= nil and os.clock() - at < (ttl or 60)
	end

	function U.mark(key)
		Run.Seen[key] = os.clock()
	end

	function Run.Stop()
		Run.Alive = false
		Move.release()
		Combat.release()
		for _, connection in Run.Connections do
			pcall(function()
				connection:Disconnect()
			end)
		end
		table.clear(Run.Connections)
	end

	local function step(rec)
		local thread = coroutine.running()
		local finished, waiting, ok, delay, timer = false, false, nil, nil, nil
		local worker
		worker = task.spawn(function()
			local a, b = pcall(rec.fn)
			if not finished then
				finished, ok, delay = true, a, b
				if timer then
					task.cancel(timer)
				end
				if waiting then
					task.spawn(thread)
				end
			end
		end)
		if not finished then
			waiting = true
			timer = task.delay(rec.limit, function()
				if not finished then
					finished, ok, delay = true, false, "hung"
					task.cancel(worker)
					task.spawn(thread)
				end
			end)
			coroutine.yield()
		end
		return ok, delay
	end

	function U.loop(fn, limit)
		local rec = { fn = fn, limit = limit or 60, beat = os.clock(), errors = 0, hangs = 0, runs = 0 }
		table.insert(Run.Loops, rec)
		Library:Thread(function()
			local streak = 0
			while Run.Alive do
				local ok, delay = step(rec)
				rec.beat = os.clock()
				rec.runs += 1
				if not ok then
					streak += 1
					if delay == "hung" then
						rec.hangs += 1
					else
						rec.errors += 1
					end
					rec.said = rec.said or {}
					if not rec.said[tostring(delay)] then
						rec.said[tostring(delay)] = true
						warn("[uwukai] " .. tostring(delay))
					end
					delay = math.min(1 + streak, 10)
				else
					streak = 0
				end
				task.wait(math.max(tonumber(delay) or 1, 0.03))
			end
		end)
		return rec
	end
end
do
	Move.goal = nil
	Move.look = nil
	Move.center = nil
	Move.angle = 0
	Move.vel = Vector3.zero
	Move.at = -1e9
	Move.parts = {}
	Move.partsAt = -10
	Move.radius = 6
	Move.spin = 2

	function Move.to(pos, look)
		Move.goal = pos
		Move.look = look
		Move.center = nil
		Move.at = os.clock()
		return U.dist(pos) <= 6
	end

	function Move.release()
		Move.goal = nil
		Move.look = nil
		Move.center = nil
		Move.vel = Vector3.zero
	end

	function Move.busy()
		return (Move.goal ~= nil or Move.center ~= nil) and os.clock() - Move.at < 1.5
	end

	function Move.beat(dt)
		if not (Move.goal or Move.center) then
			return
		end
		if os.clock() - Move.at >= 1.5 then
			Move.release()
			return
		end
		local _, hum, root = U.char()
		if not root then
			Move.vel = Vector3.zero
			return
		end
		local goal = Move.goal
		if Move.center then
			Move.angle = (Move.angle + Move.spin * dt) % (math.pi * 2)
			local r = Flags.Orbit == false and 0 or Move.radius
			goal = Move.center + Vector3.new(math.cos(Move.angle) * r, 0, math.sin(Move.angle) * r)
		end
		local cur = root.Position
		local delta = goal - cur
		local d = delta.Magnitude
		local top = math.max(tonumber(Flags.Speed) or 300, 50)
		local want = d > 0.05 and delta.Unit * math.min(top, d * 8) or Vector3.zero
		Move.vel = Move.vel:Lerp(want, 1 - math.exp(-dt * 14))
		local step = Move.vel * dt
		local nextPos
		if d <= 0.15 or step.Magnitude >= d then
			nextPos = goal
			Move.vel = Vector3.zero
		else
			nextPos = cur + step
		end
		local look = Move.look
		if look and (look - nextPos).Magnitude > 0.5 then
			root.CFrame = CFrame.lookAt(nextPos, look)
		else
			root.CFrame = CFrame.new(nextPos) * (root.CFrame - root.CFrame.Position)
		end
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		if hum.Sit then
			hum.Sit = false
		end
	end

	function Move.clip()
		if not Move.busy() then
			return
		end
		local char = LocalPlayer.Character
		if not char then
			return
		end
		if os.clock() - Move.partsAt > 2 or Move.owner ~= char then
			Move.owner = char
			Move.partsAt = os.clock()
			table.clear(Move.parts)
			for _, part in char:GetDescendants() do
				if part:IsA("BasePart") then
					table.insert(Move.parts, part)
				end
			end
		end
		for _, part in Move.parts do
			if part.CanCollide then
				part.CanCollide = false
			end
		end
		local root = char:FindFirstChild("HumanoidRootPart")
		if root then
			root.AssemblyLinearVelocity = Vector3.zero
		end
	end

	function Move.over(model, height, at)
		local root = model and model:FindFirstChild("HumanoidRootPart")
		if not root then
			return false
		end
		local up = Vector3.new(0, height or tonumber(Flags.Height) or 8, 0)
		if Move.goal then
			Move.angle = 0
		end
		Move.goal = nil
		at = at or root.Position
		Move.center = at + up
		Move.look = at
		Move.at = os.clock()
		return U.dist(Move.center) <= Move.radius + 6
	end
end

do
	Combat.combo = 0
	Combat.target = nil
	Combat.at = -1e9
	Combat.last = 0
	Combat.hits = 0
	Combat.mode = nil
	Combat.pins = {}
	Combat.spot = nil
	Combat.spotName = nil

	function Combat.weaponType()
		return WEAPONS[Flags.Weapon or "Melee"] or "Melee"
	end

	function Combat.tool()
		local char, hum = U.char()
		if not char then
			return nil
		end
		local want = Combat.weaponType()
		local held = char:FindFirstChildOfClass("Tool")
		if held and held:GetAttribute("WeaponType") == want then
			return held
		end
		local backpack = LocalPlayer:FindFirstChild("Backpack")
		if not backpack then
			return nil
		end
		for _, tool in backpack:GetChildren() do
			if tool:IsA("Tool") and tool:GetAttribute("WeaponType") == want then
				pcall(hum.EquipTool, hum, tool)
				return nil
			end
		end
		return nil
	end

	function Combat.hitter()
		if Combat.register then
			return Combat.register
		end
		if os.clock() - (Combat.lookAt or -1e9) < 30 then
			return nil
		end
		Combat.lookAt = os.clock()
		local function isHit(v)
			if type(v) ~= "function" then
				return false
			end
			local ok, name = pcall(debug.info, v, "n")
			if ok and name == "registerHit" then
				return true
			end
			if getconstants then
				local okC, consts = pcall(getconstants, v)
				return okC and type(consts) == "table" and table.find(consts, "COMBAT_REMOTE_THREAD") ~= nil and table.find(consts, "ApplyDamageHighlight") ~= nil
			end
			return false
		end
		local CU = U.raw("CombatUtil")
		local run = type(CU) == "table" and CU.RunHitDetection
		local found
		if type(run) == "function" then
			for _, get in { debug and debug.getupvalues, getupvalues } do
				local ok, ups = pcall(get, run)
				if ok and type(ups) == "table" then
					for _, v in ups do
						if isHit(v) then
							found = v
							break
						end
					end
				end
				if found then
					break
				end
			end
		end
		if not found and getgc then
			local ok, objects = pcall(getgc)
			if ok and type(objects) == "table" then
				for _, v in objects do
					if type(v) == "function" and isHit(v) then
						local okS, src = pcall(debug.info, v, "s")
						if okS and string.find(tostring(src), "CombatUtil", 1, true) then
							found = v
							break
						end
					end
				end
			end
		end
		Combat.register = found
		Combat.mode = found and "registerHit" or "global"
		return found
	end

	function Combat.part(model)
		for _, name in HITPARTS do
			local part = model:FindFirstChild(name)
			if part and part:IsA("BasePart") then
				return part
			end
		end
		return nil
	end

	function Combat.cap(char)
		local CU = G.CombatUtil
		if CU and CU.CanCharacterMeleeAoe then
			local ok, n = pcall(CU.CanCharacterMeleeAoe, CU, char)
			if ok and tonumber(n) then
				return tonumber(n)
			end
		end
		return 1
	end

	function Combat.length(char, hum, name, combo)
		local CU = G.CombatUtil
		local len = 0.5
		pcall(function()
			local cache = CU:GetMovesetAnimCache(hum)
			local track = cache and cache[CU:GetPureWeaponName(name) .. "-basic" .. combo]
			if track then
				len = track.Length / (track:GetAttribute("SpeedMult") or 1)
			end
		end)
		if not (len and len > 0 and len < 5) then
			len = 0.5
		end
		return len
	end

	function Combat.swing()
		local char, hum, root = U.char()
		local target = Combat.target
		if not (char and U.alive(target)) then
			return nil
		end
		local troot = target:FindFirstChild("HumanoidRootPart")
		if (troot.Position - root.Position).Magnitude > (tonumber(Flags.AttackRange) or 60) then
			return nil
		end
		local tool = Combat.tool()
		local CU = G.CombatUtil
		if not (tool and CU) then
			return nil
		end
		local name = CU:GetWeaponName(tool)
		local data = CU:GetWeaponData(name)
		if not (data and data.Moveset and data.Moveset.Basic) then
			return nil
		end
		local okGate, can = pcall(CU.CanAttack, CU, char, data.WeaponType)
		if okGate and not can then
			return nil
		end
		local count = math.max(#data.Moveset.Basic, 1)
		Combat.combo = Combat.combo % count + 1
		local len = Combat.length(char, hum, name, Combat.combo)
		local attack = U.net("RemoteEvent", "RegisterAttack")
		if attack then
			attack:FireServer(len, Combat.combo)
		end
		local main = Combat.part(target)
		if not main then
			return len
		end
		local extras = {}
		local cap = Combat.cap(char)
		if cap > 1 then
			local enemies = workspace:FindFirstChild("Enemies")
			for _, mob in enemies and enemies:GetChildren() or {} do
				if #extras >= cap - 1 then
					break
				end
				if mob ~= target and U.alive(mob) and (mob.HumanoidRootPart.Position - troot.Position).Magnitude < 25 then
					local part = Combat.part(mob)
					if part then
						table.insert(extras, { mob, part })
					end
				end
			end
		end
		local register = Combat.hitter()
		if register then
			U.game(register, true, target, main, nil, extras)
		else
			local Global = G.Global
			if type(Global) == "table" and type(Global.SendHitsToServer) == "function" then
				U.game(Global.SendHitsToServer, main, extras)
			else
				local hit = U.net("RemoteEvent", "RegisterHit")
				if hit then
					hit:FireServer(main, extras)
				end
			end
		end
		Combat.hits += 1
		Combat.last = os.clock()
		return len
	end

	function Combat.engage(model)
		Combat.target = model
		Combat.at = os.clock()
	end

	function Combat.step()
		if not (Combat.target and os.clock() - Combat.at < 2) then
			return 0.1
		end
		local len = Combat.swing()
		if Flags.FastAttack then
			return math.max(tonumber(Flags.AttackRate) or 0.25, 0.15)
		end
		return len and math.max(len * 0.8, 0.15) or 0.2
	end

	function Combat.ground(pos)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		local skip = {}
		for _, name in { "Enemies", "Characters" } do
			local folder = workspace:FindFirstChild(name)
			if folder then
				table.insert(skip, folder)
			end
		end
		params.FilterDescendantsInstances = skip
		local hit = workspace:Raycast(pos + Vector3.new(0, 4, 0), Vector3.new(0, -400, 0), params)
		return hit and hit.Position.Y
	end

	function Combat.release()
		for mob in Combat.pins do
			local hum = mob:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.PlatformStand = false
			end
		end
		table.clear(Combat.pins)
		Combat.spot = nil
		Combat.spotName = nil
	end

	function Combat.gather(target)
		if not (Flags.BringMobs and isnetworkowner and U.alive(target)) then
			if next(Combat.pins) then
				Combat.release()
			end
			return
		end
		local troot = target.HumanoidRootPart
		local range = tonumber(Flags.BringRange) or 250
		if not (Combat.spot and Combat.spotName == target.Name and (Combat.spot - troot.Position).Magnitude <= range) then
			Combat.release()
			local hum = target:FindFirstChildOfClass("Humanoid")
			local ground = Combat.ground(troot.Position)
			local lift = troot.Size.Y / 2 + (hum and hum.HipHeight or 0)
			Combat.spot = Vector3.new(troot.Position.X, ground and ground + lift or troot.Position.Y, troot.Position.Z)
			Combat.spotName = target.Name
		end
		local enemies = workspace:FindFirstChild("Enemies")
		for _, mob in enemies and enemies:GetChildren() or {} do
			if mob.Name == target.Name and U.alive(mob) and not Combat.pins[mob] then
				local root = mob.HumanoidRootPart
				if (root.Position - Combat.spot).Magnitude <= range then
					local ok, owner = pcall(isnetworkowner, root)
					if ok and owner then
						Combat.pins[mob] = true
					end
				end
			end
		end
	end

	function Combat.pin()
		local spot = Combat.spot
		if not spot then
			return
		end
		for mob in Combat.pins do
			local hum = mob:FindFirstChildOfClass("Humanoid")
			local root = mob:FindFirstChild("HumanoidRootPart")
			if not (mob.Parent and hum and root and hum.Health > 0) then
				Combat.pins[mob] = nil
			else
				if not hum.PlatformStand then
					hum.PlatformStand = true
				end
				if (root.Position - spot).Magnitude > 0.75 then
					root.CFrame = CFrame.new(spot) * (root.CFrame - root.CFrame.Position)
				end
				root.AssemblyLinearVelocity = Vector3.zero
				root.AssemblyAngularVelocity = Vector3.zero
				if root.CanCollide then
					root.CanCollide = false
				end
			end
		end
	end

	function Combat.fight(model)
		if not U.alive(model) then
			return false
		end
		Combat.engage(model)
		Combat.gather(model)
		Move.over(model, nil, Combat.pins[model] and Combat.spot or nil)
		return true
	end
end
do
	function Farm.enemies()
		local folder = workspace:FindFirstChild("Enemies")
		return folder and folder:GetChildren() or {}
	end

	function Farm.find(names)
		local _, _, root = U.char()
		if not root then
			return nil
		end
		local best, bestDist = nil, math.huge
		for _, mob in Farm.enemies() do
			if names[mob.Name] and U.alive(mob) then
				local d = (mob.HumanoidRootPart.Position - root.Position).Magnitude
				if d < bestDist then
					best, bestDist = mob, d
				end
			end
		end
		return best
	end

	function Farm.pooled(name)
		local model = ReplicatedStorage:FindFirstChild(name)
		if model and model:IsA("Model") and U.alive(model) then
			return model
		end
		return nil
	end

	function Farm.present(name)
		return Farm.find({ [name] = true }) ~= nil or Farm.pooled(name) ~= nil
	end

	function Farm.spawnOf(name)
		local model = Farm.pooled(name)
		if model then
			return model.HumanoidRootPart.Position
		end
		local origin = workspace:FindFirstChild("_WorldOrigin")
		local spawns = origin and origin:FindFirstChild("EnemySpawns")
		if spawns then
			local prefix = name .. " [Lv."
			local sum, n = Vector3.zero, 0
			for _, part in spawns:GetChildren() do
				if part:IsA("BasePart") and string.sub(part.Name, 1, #prefix) == prefix then
					sum += part.Position
					n += 1
				end
			end
			if n > 0 then
				return sum / n
			end
		end
		return HINTS[name]
	end

	function Farm.bad(key)
		local at = Run.Bad[key]
		return at ~= nil and os.clock() - at < 300
	end

	function Farm.plan(level)
		local Guide, Quests = G.Guide, G.Quests
		if not (Guide and Guide.Data and Quests) then
			return nil
		end
		local _, _, root = U.char()
		local here = root and root.Position or Vector3.zero
		local options = {}
		for part, info in Guide.Data.NPCList do
			local id = type(info) == "table" and info.InternalQuestName
			local list = id and Quests[id]
			if typeof(part) == "Instance" and type(list) == "table" then
				for index, entry in list do
					if type(entry) == "table" and type(entry.Task) == "table" and next(entry.Task) and (tonumber(entry.LevelReq) or 0) <= level then
						table.insert(options, { id = id, index = index, entry = entry, part = part, req = tonumber(entry.LevelReq) or 0, dist = (part.Position - here).Magnitude })
					end
				end
			end
		end
		table.sort(options, function(a, b)
			if a.req ~= b.req then
				return a.req > b.req
			end
			return a.dist < b.dist
		end)
		for _, option in options do
			local key = option.id .. "#" .. option.index
			if not Farm.bad(key) then
				local mob, count = next(option.entry.Task)
				local boss = count == 1
				if not boss or (Flags.BossQuests and Farm.present(mob)) then
					option.mob = mob
					option.key = key
					return option
				end
			end
		end
		return nil
	end

	function Farm.quest()
		local GD = G.GuideData
		local data = GD and GD.Data and GD.Data.QuestData
		if type(data) == "table" and type(data.Info) == "table" and type(data.Info.Task) == "table" then
			return data
		end
		return nil
	end

	function Farm.left(data)
		local names = {}
		local any = false
		for mob, need in data.Info.Task do
			local amount = type(need) == "number" and need or (type(need) == "table" and need.Amount) or 1
			local have = data.Progress and data.Progress[mob]
			if have ~= true and (tonumber(have) or 0) < amount then
				names[mob] = true
				any = true
			end
		end
		return any and names or nil
	end

	function Farm.take(plan)
		if not Move.to(plan.part.Position + Vector3.new(0, 4, 0)) then
			return 0.05
		end
		local model = plan.part:FindFirstAncestorOfClass("Model")
		local talk = U.remote("OnTalkToNPC")
		if model and talk then
			pcall(talk.FireServer, talk, model)
		end
		local result = U.invoke("StartQuest", plan.id, plan.index)
		if result == 0 or result == 3 then
			Farm.started = (Farm.started or 0) + 1
		elseif result == 1 or result == 2 or type(result) == "number" then
			Run.Bad[plan.key] = os.clock()
		end
		return 0.6
	end

	function Farm.tick()
		local char = U.char()
		if not char then
			return 1
		end
		local level = U.level()
		local data = Farm.quest()
		local plan = Farm.plan(level)
		if data then
			local Quests = G.Quests
			local standard = Quests and Quests[data.InternalQuestName] ~= nil
			if plan and standard and Flags.BestQuest ~= false and (data.InternalQuestName ~= plan.id or data.Info.Name ~= plan.entry.Name) then
				local GD = G.GuideData
				if GD and GD.abandonQuest then
					pcall(GD.abandonQuest)
				else
					U.invoke("AbandonQuest")
				end
				return 0.6
			end
			local names = Farm.left(data)
			if not names then
				return 0.4
			end
			local mob = Farm.find(names)
			if mob then
				Combat.fight(mob)
				return 0.05
			end
			for name in names do
				local spot = Farm.spawnOf(name)
				if spot then
					Move.to(spot + Vector3.new(0, 30, 0))
					return 0.1
				end
			end
			return 0.5
		end
		if not plan then
			return 1
		end
		return Farm.take(plan)
	end
end

do
	function Boss.names()
		local Quests = G.Quests
		local out, seen = {}, {}
		local origin = workspace:FindFirstChild("_WorldOrigin")
		local spawns = origin and origin:FindFirstChild("EnemySpawns")
		local live = {}
		for _, part in spawns and spawns:GetChildren() or {} do
			local name = string.match(part.Name, "^(.-) %[Lv%.")
			if name then
				live[name] = true
			end
		end
		for _, list in type(Quests) == "table" and Quests or {} do
			for _, entry in type(list) == "table" and list or {} do
				if type(entry) == "table" and type(entry.Task) == "table" then
					local mob, count = next(entry.Task)
					if mob and count == 1 and next(entry.Task, mob) == nil and live[mob] and not seen[mob] then
						seen[mob] = true
						table.insert(out, mob)
					end
				end
			end
		end
		table.sort(out)
		return out
	end

	function Boss.wanted()
		local list = Flags.Bosses
		local set, any = {}, false
		if type(list) == "table" then
			for key, value in list do
				local name = type(key) == "number" and value or (value and key)
				if type(name) == "string" then
					set[name] = true
					any = true
				end
			end
		end
		return any and set or nil
	end

	function Boss.tick()
		local set = Boss.wanted()
		if not (set and U.char()) then
			return false
		end
		local mob = Farm.find(set)
		if mob then
			Combat.fight(mob)
			return true
		end
		for name in set do
			local model = Farm.pooled(name)
			if model then
				Move.to(model.HumanoidRootPart.Position + Vector3.new(0, 30, 0))
				return true
			end
		end
		if Flags.BossHop and os.clock() - (Run.HopAt or -1000) > 90 then
			Run.HopAt = os.clock()
			task.spawn(Misc.hop)
		end
		return false
	end
end

do
	function Chest.list()
		local out = {}
		for _, part in CollectionService:GetTagged("_ChestTagged") do
			if part:IsA("BasePart") and part:IsDescendantOf(workspace) and part:GetAttribute("IsDisabled") ~= true then
				table.insert(out, part)
			end
		end
		return out
	end

	function Chest.tick()
		local _, _, root = U.char()
		if not root then
			return false
		end
		local best, bestDist = nil, math.huge
		for _, part in Chest.list() do
			if not U.seen(part, 45) then
				local d = (part.Position - root.Position).Magnitude
				if d < bestDist then
					best, bestDist = part, d
				end
			end
		end
		if not best then
			return false
		end
		if Move.to(best.Position) then
			Chest.dwell = (Chest.dwell or 0) + 1
			if Chest.dwell >= 4 then
				Chest.dwell = 0
				U.mark(best)
				Chest.opened = (Chest.opened or 0) + 1
			end
		else
			Chest.dwell = 0
		end
		return true
	end
end

do
	function Misc.main()
		if not U.char() then
			return 1
		end
		if Flags.AutoBoss and Boss.tick() then
			return 0.05
		end
		if Flags.AutoFarm then
			local delay = Farm.tick()
			if delay < 1 or not Flags.AutoChest then
				return delay
			end
		end
		if Flags.AutoChest and Chest.tick() then
			return 0.1
		end
		return 0.5
	end
end
do
	Haki.busoAt = -10
	Haki.kenAt = -10
	Haki.raceAt = -1000

	function Haki.raceTool()
		local char = LocalPlayer.Character
		local backpack = LocalPlayer:FindFirstChild("Backpack")
		for _, name in RACETOOLS do
			if (backpack and backpack:FindFirstChild(name)) or (char and char:FindFirstChild(name)) then
				return name
			end
		end
		return nil
	end

	function Haki.tick()
		local char = U.char()
		if not char then
			return 1
		end
		local now = os.clock()
		if Flags.AutoBuso and char:HasTag("Buso") and not char:FindFirstChild("HasBuso") and now - Haki.busoAt > 3 then
			Haki.busoAt = now
			U.invoke("Buso")
		end
		if Flags.AutoKen and char:HasTag("Ken") and not char:FindFirstChild("KenDisabled") and now - Haki.kenAt > 2 then
			local Global = G.Global
			local OM = type(Global) == "table" and Global.OM
			if type(OM) == "table" and not OM.active and type(OM.setActive) == "function" then
				Haki.kenAt = now
				OM.radius = 0
				U.game(OM.setActive, OM, true)
				U.fire("Ken", true)
			end
		end
		if Flags.AutoRace and Haki.raceTool() and (U.combat() or os.clock() - Combat.at < 2) and now - Haki.raceAt > (tonumber(Flags.RaceEvery) or 30) then
			Haki.raceAt = now
			U.fire("ActivateAbility")
		end
		return 0.5
	end
end

do
	Stats.turn = 0

	function Stats.keys()
		local list = Flags.StatList
		local out = {}
		if type(list) == "table" then
			for key, value in list do
				local name = type(key) == "number" and value or (value and key)
				if type(name) == "string" and STATKEYS[name] then
					table.insert(out, STATKEYS[name])
				end
			end
		end
		table.sort(out)
		return out
	end

	function Stats.tick()
		if not Flags.AutoStats then
			return 1
		end
		local points = tonumber(U.data("Points")) or 0
		local keys = Stats.keys()
		if points <= 0 or #keys == 0 then
			return 2
		end
		Stats.turn = Stats.turn % #keys + 1
		local amount = math.min(points, math.max(math.floor(tonumber(Flags.StatStep) or 3), 1))
		U.invoke("AddPoint", keys[Stats.turn], amount)
		return 0.3
	end
end

do
	Fruit.stock = nil
	Fruit.stockAt = -1000

	function Fruit.fetch(force)
		if not force and Fruit.stock and os.clock() - Fruit.stockAt < 60 then
			return Fruit.stock
		end
		local result = U.invoke("GetFruits", false)
		if type(result) == "table" then
			local list = {}
			for key, info in result do
				if type(info) == "table" then
					local name = info.Name or (type(key) == "string" and key)
					if type(name) == "string" then
						list[name] = info
					end
				end
			end
			Fruit.stock = list
			Fruit.stockAt = os.clock()
		end
		return Fruit.stock
	end

	function Fruit.names()
		local out = {}
		for name in Fruit.fetch() or {} do
			table.insert(out, name)
		end
		table.sort(out)
		return out
	end

	function Fruit.onSale()
		local out = {}
		for name, info in Fruit.fetch(true) or {} do
			if info.OnSale then
				table.insert(out, name)
			end
		end
		table.sort(out)
		return out
	end

	function Fruit.picked()
		local set = {}
		local list = Flags.BuyList
		if type(list) == "table" then
			for key, value in list do
				local name = type(key) == "number" and value or (value and key)
				if type(name) == "string" then
					set[name] = true
				end
			end
		end
		return set
	end

	function Fruit.held()
		local out = {}
		local char = LocalPlayer.Character
		local backpack = LocalPlayer:FindFirstChild("Backpack")
		for _, holder in { char, backpack } do
			for _, tool in holder and holder:GetChildren() or {} do
				if tool:IsA("Tool") and tool:GetAttribute("OriginalName") and tool:FindFirstChild("EatRemote", true) then
					table.insert(out, tool)
				end
			end
		end
		return out
	end

	function Fruit.hold(tool)
		local char, hum = U.char()
		if not char then
			return false
		end
		if tool.Parent ~= char then
			pcall(hum.EquipTool, hum, tool)
			task.wait(0.4)
		end
		return tool.Parent == char
	end

	function Fruit.store()
		for _, tool in Fruit.held() do
			if not U.seen(tool, 30) and Fruit.hold(tool) then
				U.mark(tool)
				local result = U.invoke("StoreFruit", tool:GetAttribute("OriginalName"), tool)
				if type(result) == "number" then
					U.notify("Fruit storage full")
					return false
				end
			end
		end
		return true
	end

	function Fruit.eat()
		if tostring(U.data("DevilFruit") or "") ~= "" then
			return false
		end
		local tool = Fruit.held()[1]
		if not (tool and Fruit.hold(tool)) then
			return false
		end
		local remote = tool:FindFirstChild("EatRemote", true)
		if remote and remote:IsA("RemoteFunction") then
			local ok, result = pcall(remote.InvokeServer, remote)
			return ok and result ~= nil
		end
		return false
	end

	function Fruit.roll()
		local Gacha = G.Gacha
		if not Gacha then
			return nil
		end
		local okCheck, info = pcall(Gacha.CheckGachaAsync, "ZiolesGacha", "Blox Fruit Gacha")
		if not okCheck or type(info) ~= "table" then
			return nil
		end
		if type(info.Level) == "table" and info.Level.RequirementMet == false then
			return nil
		end
		local price = type(info.Price) == "table" and tonumber(info.Price.Value)
		if price and (tonumber(U.data("Beli")) or 0) < price then
			return nil
		end
		local ok, result = pcall(Gacha.PurchaseGachaAsync, "ZiolesGacha")
		return ok and result or nil
	end

	function Fruit.tick()
		if Flags.AutoBuy then
			local wanted = Fruit.picked()
			local beli = tonumber(U.data("Beli")) or 0
			for name, info in Fruit.fetch() or {} do
				if wanted[name] and info.OnSale and not U.seen("buy:" .. name, 120) and beli >= (tonumber(info.Price) or math.huge) then
					U.mark("buy:" .. name)
					U.invoke("PurchaseRawFruit", name, false)
				end
			end
		end
		if Flags.AutoRoll and os.clock() - (Fruit.rollAt or -10000) > 300 then
			Fruit.rollAt = os.clock()
			Fruit.roll()
		end
		if Flags.AutoStore then
			Fruit.store()
		end
		if Flags.AutoEat then
			Fruit.eat()
		end
		return 5
	end
end

do
	function Raid.chips()
		local Raids = G.Raids
		local out = {}
		if type(Raids) == "table" then
			for _, name in Raids.raids or {} do
				table.insert(out, name)
			end
			for _, name in Raids.advancedRaids or {} do
				table.insert(out, name)
			end
		end
		if #out == 0 then
			out = { "Flame", "Ice", "Quake", "Light", "Dark", "Spider", "Magma", "Buddha", "Sand", "Phoenix", "Dough" }
		end
		return out
	end

	function Raid.hasChip()
		local char = LocalPlayer.Character
		local backpack = LocalPlayer:FindFirstChild("Backpack")
		for _, holder in { char, backpack } do
			for _, tool in holder and holder:GetChildren() or {} do
				if tool:IsA("Tool") and string.find(tool.Name, "Microchip", 1, true) then
					return true
				end
			end
		end
		return false
	end

	function Raid.buy()
		local chip = Flags.Chip
		if type(chip) ~= "string" then
			return "pick a chip"
		end
		local check = U.invoke("RaidsNpc", "Check")
		if check == 0 then
			return "level 1100 needed"
		end
		local result = U.invoke("RaidsNpc", "Select", chip)
		if result == 1 then
			return "bought " .. chip
		end
		if result == 0 then
			return "level 1100 needed"
		end
		return type(result) == "string" and result or "not bought"
	end

	function Raid.tick()
		if Flags.AutoChip and U.level() >= 1100 and not Raid.hasChip() and os.clock() - (Raid.at or -10000) > 120 then
			Raid.at = os.clock()
			Raid.buy()
		end
		return 10
	end
end
do
	function Misc.redeem()
		local remote = U.remote("Redeem")
		if not remote then
			return 0, 0
		end
		local good, tried = 0, 0
		for _, code in CODES do
			if not Run.Alive then
				break
			end
			tried += 1
			local ok, result = pcall(remote.InvokeServer, remote, code)
			if ok and result == "SUCCESS!" then
				good += 1
			end
			task.wait(0.6)
		end
		return good, tried
	end

	function Misc.team()
		if LocalPlayer.Team then
			return true
		end
		local team = Flags.Team == "Marines" and "Marines" or "Pirates"
		U.invoke("SetTeam2", team)
		return LocalPlayer.Team ~= nil
	end

	function Misc.servers()
		local browser = ReplicatedStorage:FindFirstChild("__ServerBrowser")
		local out = {}
		if not browser then
			return out
		end
		local cap = Players.MaxPlayers
		for page = 1, 10 do
			local ok, result = pcall(browser.InvokeServer, browser, page)
			if ok and type(result) == "table" then
				for job, info in result do
					local count = type(info) == "table" and tonumber(info.Count)
					if type(job) == "string" and job ~= game.JobId and count and count < cap - 1 then
						table.insert(out, { job = job, count = count })
					end
				end
			end
			if #out >= 40 then
				break
			end
		end
		return out
	end

	function Misc.hop()
		if U.combat() then
			U.notify("In combat, hop later")
			return false
		end
		local list = Misc.servers()
		local browser = ReplicatedStorage:FindFirstChild("__ServerBrowser")
		if #list > 0 and browser then
			if Flags.HopMode == "Fewest" then
				table.sort(list, function(a, b)
					return a.count < b.count
				end)
			else
				local i = math.random(1, #list)
				list[1], list[i] = list[i], list[1]
			end
			pcall(browser.InvokeServer, browser, "teleport", list[1].job)
			return true
		end
		local ok, body = pcall(game.HttpGet, game, "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
		if ok then
			local okJson, data = pcall(HttpService.JSONDecode, HttpService, body)
			if okJson and type(data) == "table" and type(data.data) == "table" then
				for _, server in data.data do
					if server.id ~= game.JobId and (server.playing or 0) < (server.maxPlayers or 0) - 1 then
						pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, server.id, LocalPlayer)
						return true
					end
				end
			end
		end
		U.notify("No server found")
		return false
	end

	function Misc.travel(sea)
		if U.combat() then
			return "in combat"
		end
		if sea == 2 then
			local progress = U.invoke("DressrosaQuestProgress")
			local open = type(progress) == "table" and progress.TalkedDetective and progress.UsedKey and progress.KilledIceBoss
			if not open then
				return "sea 2 locked"
			end
			U.invoke("TravelDressrosa")
		elseif sea == 3 then
			if U.invoke("ZQuestProgress", "Check") ~= 1 then
				return "sea 3 locked"
			end
			U.invoke("TravelZou")
		else
			U.invoke("TravelMain")
		end
		return "traveling"
	end

	function Misc.ping()
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end

	function Misc.afk()
		Run.Muted = Run.Muted or {}
		local on = Flags.AntiAfk ~= false
		if getconnections then
			local ok, list = pcall(getconnections, LocalPlayer.Idled)
			if ok and type(list) == "table" then
				for _, connection in list do
					if on and not Run.Muted[connection] and not Run.Own[connection.Function or 0] then
						Run.Muted[connection] = true
						pcall(connection.Disable, connection)
					end
				end
			end
			if not on then
				for connection in Run.Muted do
					pcall(connection.Enable, connection)
					Run.Muted[connection] = nil
				end
			end
		end
	end

	function Misc.queue()
		local queue = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
		if not queue then
			return
		end
		table.insert(Run.Connections, LocalPlayer.OnTeleport:Connect(function(state)
			if Flags.AutoExecute ~= false and state == Enum.TeleportState.Started and not Run.Queued then
				Run.Queued = true
				pcall(queue, LOADER)
			end
		end))
	end

	function Misc.keep()
		local now = os.clock()
		for key, at in Run.Seen do
			if now - at > 600 then
				Run.Seen[key] = nil
			end
		end
		for key, at in Run.Bad do
			if now - at > 600 then
				Run.Bad[key] = nil
			end
		end
		if Combat.register == false and now - (Run.HookAt or 0) > 60 then
			Run.HookAt = now
			Combat.register = nil
		end
		pcall(Misc.afk)
		if Flags.AutoTeam and not LocalPlayer.Team then
			Misc.team()
		end
		return 3
	end

	function Misc.start()
		Run.Own = {}
		local idle = function()
			if Flags.AntiAfk ~= false then
				Misc.ping()
			end
		end
		Run.Own[idle] = true
		table.insert(Run.Connections, LocalPlayer.Idled:Connect(idle))
		table.insert(Run.Connections, RunService.Heartbeat:Connect(function(dt)
			Move.beat(dt)
			Combat.pin()
		end))
		table.insert(Run.Connections, RunService.Stepped:Connect(function()
			Move.clip()
		end))
		table.insert(Run.Connections, LocalPlayer.CharacterAdded:Connect(function()
			Move.release()
			Combat.release()
			Combat.target = nil
			Combat.combo = 0
		end))
		U.loop(Misc.main, 30)
		U.loop(Combat.step, 10)
		U.loop(Haki.tick, 20)
		U.loop(Stats.tick, 20)
		U.loop(Fruit.tick, 60)
		U.loop(Raid.tick, 30)
		U.loop(Misc.keep, 30)
		Misc.queue()
	end
end
local Window = Library:Window({
	Name = "uwukai"
})

local UIRefs = {}
do
	local bossNames = {}
	pcall(function()
		bossNames = Boss.names()
	end)
	local fruitNames = {}
	pcall(function()
		fruitNames = Fruit.names()
	end)

	local FarmTab = Window:Tab({ Name = "Farm", Icon = "sprout", Category = "Game" })
	local CombatTab = Window:Tab({ Name = "Combat", Icon = "swords", Category = "Game" })
	local StatsTab = Window:Tab({ Name = "Stats", Icon = "gauge", Category = "Progress" })
	local FruitTab = Window:Tab({ Name = "Fruits & Raids", Icon = "gem", Category = "Progress" })
	local MiscTab = Window:Tab({ Name = "Misc", Icon = "settings", Category = "Extra" })

	local Level = FarmTab:Section({ Name = "Level", Side = "Left" })
	local Movement = FarmTab:Section({ Name = "Movement", Side = "Left" })
	local Bosses = FarmTab:Section({ Name = "Bosses", Side = "Right" })
	local Chests = FarmTab:Section({ Name = "Chests", Side = "Right" })
	Level:Toggle({ Name = "Auto Farm", Flag = "AutoFarm", Default = false })
	Level:Toggle({ Name = "Best Quest", Flag = "BestQuest", Default = true })
	Level:Toggle({ Name = "Boss Quests", Flag = "BossQuests", Default = false })
	Movement:Slider({ Name = "Speed", Flag = "Speed", Min = 100, Max = 350, Default = 300 })
	Movement:Toggle({ Name = "Orbit", Flag = "Orbit", Default = true })
	Movement:Slider({ Name = "Height", Flag = "Height", Min = 0, Max = 25, Default = 8 })
	UIRefs.Bosses = Bosses:Dropdown({ Name = "Bosses", Flag = "Bosses", Options = bossNames, Default = {}, Multi = true })
	Bosses:Toggle({ Name = "Auto Boss", Flag = "AutoBoss", Default = false })
	Bosses:Toggle({ Name = "Hop If Missing", Flag = "BossHop", Default = false })
	Bosses:Button({
		Name = "Refresh",
		Callback = function()
			UIRefs.Bosses:Refresh(Boss.names())
		end
	})
	Chests:Toggle({ Name = "Auto Chest", Flag = "AutoChest", Default = false })
	Chests:Button({
		Name = "Count",
		Callback = function()
			U.notify(#Chest.list() .. " chests loaded, " .. tostring(Chest.opened or 0) .. " opened")
		end
	})

	local Attack = CombatTab:Section({ Name = "Attack", Side = "Left" })
	local Mobs = CombatTab:Section({ Name = "Mobs", Side = "Right" })
	local HakiSection = CombatTab:Section({ Name = "Haki", Side = "Right" })
	Attack:Dropdown({ Name = "Weapon", Flag = "Weapon", Options = { "Melee", "Sword", "Fruit" }, Default = "Melee" })
	Attack:Toggle({ Name = "Fast Attack", Flag = "FastAttack", Default = false })
	Attack:Slider({ Name = "Attack Rate", Flag = "AttackRate", Min = 0.15, Max = 1, Default = 0.25, Float = 0.05, Suffix = "s" })
	Attack:Slider({ Name = "Attack Range", Flag = "AttackRange", Min = 20, Max = 80, Default = 60 })
	Mobs:Toggle({ Name = "Bring Mobs", Flag = "BringMobs", Default = false })
	Mobs:Slider({ Name = "Bring Range", Flag = "BringRange", Min = 50, Max = 400, Default = 250 })
	HakiSection:Toggle({ Name = "Auto Buso", Flag = "AutoBuso", Default = true })
	HakiSection:Toggle({ Name = "Auto Ken", Flag = "AutoKen", Default = false })
	HakiSection:Toggle({ Name = "Auto V3", Flag = "AutoRace", Default = false })
	HakiSection:Slider({ Name = "V3 Every", Flag = "RaceEvery", Min = 10, Max = 120, Default = 30, Suffix = "s" })

	local Points = StatsTab:Section({ Name = "Points", Side = "Left" })
	Points:Toggle({ Name = "Auto Stats", Flag = "AutoStats", Default = false })
	Points:Dropdown({ Name = "Stats", Flag = "StatList", Options = { "Melee", "Defense", "Sword", "Gun", "Fruit" }, Default = {}, Multi = true })
	Points:Slider({ Name = "Per Step", Flag = "StatStep", Min = 1, Max = 100, Default = 3 })
	Points:Button({
		Name = "Show Points",
		Callback = function()
			U.notify(tostring(U.data("Points") or 0) .. " points free")
		end
	})

	local Shop = FruitTab:Section({ Name = "Shop", Side = "Left" })
	local Held = FruitTab:Section({ Name = "Fruit", Side = "Left" })
	local Raids = FruitTab:Section({ Name = "Raids", Side = "Right" })
	UIRefs.BuyList = Shop:Dropdown({ Name = "Buy List", Flag = "BuyList", Options = fruitNames, Default = {}, Multi = true })
	Shop:Toggle({ Name = "Auto Buy", Flag = "AutoBuy", Default = false })
	Shop:Button({
		Name = "Stock",
		Callback = function()
			local list = Fruit.onSale()
			U.notify(#list > 0 and table.concat(list, ", ") or "No stock data")
		end
	})
	Shop:Button({
		Name = "Refresh",
		Callback = function()
			Fruit.fetch(true)
			UIRefs.BuyList:Refresh(Fruit.names())
		end
	})
	Held:Toggle({ Name = "Auto Store", Flag = "AutoStore", Default = false })
	Held:Toggle({ Name = "Eat If Empty", Flag = "AutoEat", Default = false })
	Held:Toggle({ Name = "Random Fruit", Flag = "AutoRoll", Default = false })
	Raids:Dropdown({ Name = "Chip", Flag = "Chip", Options = Raid.chips(), Default = "Flame" })
	Raids:Toggle({ Name = "Auto Chip", Flag = "AutoChip", Default = false })
	Raids:Button({
		Name = "Buy Chip",
		Callback = function()
			U.notify(Raid.buy())
		end
	})

	local Server = MiscTab:Section({ Name = "Server", Side = "Left" })
	local Travel = MiscTab:Section({ Name = "Travel", Side = "Right" })
	local Client = MiscTab:Section({ Name = "Client", Side = "Right" })
	Server:Button({
		Name = "Redeem Codes",
		Callback = function()
			task.spawn(function()
				local good, tried = Misc.redeem()
				U.notify(good .. "/" .. tried .. " codes redeemed")
			end)
		end
	})
	Server:Dropdown({ Name = "Team", Flag = "Team", Options = { "Pirates", "Marines" }, Default = "Pirates" })
	Server:Toggle({ Name = "Auto Team", Flag = "AutoTeam", Default = true })
	Server:Dropdown({ Name = "Hop Mode", Flag = "HopMode", Options = { "Random", "Fewest" }, Default = "Random" })
	Server:Button({
		Name = "Server Hop",
		Callback = function()
			task.spawn(Misc.hop)
		end
	})
	Server:Button({
		Name = "Rejoin",
		Callback = function()
			pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, game.JobId, LocalPlayer)
		end
	})
	for sea = 1, 3 do
		Travel:Button({
			Name = "Sea " .. sea,
			Callback = function()
				task.spawn(function()
					U.notify(Misc.travel(sea))
				end)
			end
		})
	end
	Client:Toggle({ Name = "Anti AFK", Flag = "AntiAfk", Default = true })
	Client:Toggle({ Name = "Auto Execute", Flag = "AutoExecute", Default = true })
end

Misc.start()

do
	local BACKUP = SETTINGS .. ".bak"

	local function decode(path)
		local ok, result = pcall(function()
			if isfile(path) then
				return HttpService:JSONDecode(readfile(path))
			end
		end)
		return ok and type(result) == "table" and result or nil
	end

	local function readSettings()
		if not (isfile and readfile) then
			return nil
		end
		return decode(SETTINGS) or decode(BACKUP)
	end

	local function writeSettings(encoded)
		if not (writefile and makefolder) then
			return
		end
		pcall(function()
			if isfolder and not isfolder("uwukai") then
				makefolder("uwukai")
			end
			writefile(BACKUP, encoded)
			writefile(SETTINGS, encoded)
		end)
	end

	local function snapshotFlags()
		local snapshot = {}
		for key, value in Flags do
			local kind = type(value)
			if kind == "boolean" or kind == "number" or kind == "string" or kind == "table" then
				snapshot[key] = value
			end
		end
		local ok, encoded = pcall(HttpService.JSONEncode, HttpService, snapshot)
		return ok and encoded or nil
	end

	local saved = readSettings()
	if saved then
		for key, value in saved do
			if SetFlags[key] then
				pcall(SetFlags[key], value)
			end
		end
	end

	local last = snapshotFlags()
	Library:Thread(function()
		while Run.Alive do
			task.wait(3)
			if not Run.Alive then
				break
			end
			local encoded = snapshotFlags()
			if encoded and encoded ~= last then
				last = encoded
				writeSettings(encoded)
			end
		end
	end)
end

U.notify("Blox Fruits loaded")
