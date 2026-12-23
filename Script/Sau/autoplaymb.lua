local Players = game:GetService("Players")
local plr = Players.LocalPlayer or Players.PlayerAdded:Wait()

local function characterAlive(ch)
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	return hum and hrp and hum.Health > 0
end

repeat
	task.wait()
	plr = Players.LocalPlayer or plr
	local ch = plr and plr.Character
	if not ch and plr then
		pcall(function() plr.CharacterAdded:Wait() end)
	end
until characterAlive(plr and plr.Character)

if not game:IsLoaded() then
	pcall(function() game.Loaded:Wait() end)
end

do
	local t0 = os.clock()
	while true do
		task.wait()
		local ls = game:GetService("Lighting"):FindFirstChild("LoadingScreen", true)
		local blocking = false
		if ls then
			if ls:IsA("ScreenGui") then
				blocking = ls.Enabled == true
			elseif ls:IsA("GuiObject") then
				blocking = ls.Visible == true
			end
		end
		if not blocking then break end
		if (os.clock() - t0) > 15 then break end
	end
end

task.wait(3)
repeat
	task.wait()
	plr = Players.LocalPlayer or plr
	local ch = plr and plr.Character
	if not ch and plr then
		pcall(function() plr.CharacterAdded:Wait() end)
	end
until characterAlive(plr and plr.Character)
task.wait(3)

print("loading now sirangel_autogame")
pcall(function() plr:WaitForChild("PlayerGui", 10) end)

local _G = (function()
	local ok, env = pcall(function() return getgenv and getgenv() end)
	if ok and type(env) == "table" then return env end
	return _G
end)()

local RunService        = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PathfindingService = game:GetService("PathfindingService")

local LP = plr

local CAN_SWITCH_IDENTITY = type(setthreadidentity) == "function"
	and type(getthreadidentity) == "function"
local gameCall
if CAN_SWITCH_IDENTITY then
	gameCall = function(fn, ...)
		local old = getthreadidentity()
		if old ~= 2 then pcall(setthreadidentity, 2) end
		local ok, a, b, c = pcall(fn, ...)
		if old ~= 2 then pcall(setthreadidentity, old) end
		return ok, a, b, c
	end
else

	local setIdentity = setidentity or set_thread_identity
	local getIdentity = getidentity or getthreadidentity
	if type(setIdentity) == "function" and type(getIdentity) == "function" then
		gameCall = function(fn, ...)
			local old = getIdentity()
			if old ~= 2 then pcall(setIdentity, 2) end
			local ok, a, b, c = pcall(fn, ...)
			if old ~= 2 then pcall(setIdentity, old) end
			return ok, a, b, c
		end
	else
		gameCall = function(fn, ...)
			return pcall(fn, ...)
		end
	end
end

local PS = LP:WaitForChild("PlayerScripts")
local Controllers = PS:WaitForChild("Controllers")
local RSModules = ReplicatedStorage:WaitForChild("Modules")

local Mechanics          = require(Controllers:WaitForChild("MechanicsController"))
local FighterController  = require(Controllers:WaitForChild("FighterController"))
local CameraController   = require(Controllers:WaitForChild("CameraController"))
local GameplayUtility    = require(RSModules:WaitForChild("GameplayUtility"))
local DuelController     = require(Controllers:WaitForChild("DuelController"))
local MatchmakingController
pcall(function()
	MatchmakingController = require(Controllers:WaitForChild("MatchmakingController"))
end)
local EmoteController
pcall(function()
	EmoteController = require(Controllers:WaitForChild("EmoteController"))
end)
local SpectateController
pcall(function()
	SpectateController = require(Controllers:WaitForChild("SpectateController"))
end)
local SettingsController
local PlayerDataController
pcall(function()
	SettingsController = require(Controllers:WaitForChild("SettingsController"))
	PlayerDataController = require(Controllers:WaitForChild("PlayerDataController"))
end)

local QUICK_ATTACK_SETTINGS = { "Keep Quick Attack Enabled", "Easy Quick Attack" }
local function disableQuickAttackSettings()
	if not SettingsController or not PlayerDataController then return end
	for _, key in ipairs(QUICK_ATTACK_SETTINGS) do
		local ok, value = pcall(function() return PlayerDataController:GetSetting(key) end)
		if ok and value == true then
			pcall(function() SettingsController:ChangeSetting(key, false) end)
			pcall(function() SettingsController:ChangeSetting(key, false, true) end)
		end
	end
end
pcall(disableQuickAttackSettings)
task.delay(2, function() pcall(disableQuickAttackSettings) end)

local VIM = game:GetService("VirtualInputManager")

local PlayerModule   = PS:WaitForChild("PlayerModule")
local ControlModule  = require(PlayerModule:WaitForChild("ControlModule"))
local KeyboardModule = require(PlayerModule:WaitForChild("ControlModule"):WaitForChild("Keyboard"))

local IL_OK, ItemLibrary = pcall(function() return require(RSModules:WaitForChild("ItemLibrary")) end)
local function itemStat(name, key)
	if not IL_OK then return nil end
	local items = ItemLibrary.Items
	local it = items and items[name]
	if type(it) == "table" then
		local v = it[key]
		if type(v) == "number" then return v end
	end
	return nil
end

_G.SIRANGEL_TOKEN = (_G.SIRANGEL_TOKEN or 0) + 1
local TOKEN = _G.SIRANGEL_TOKEN
_G.SIRANGEL_STOP = false
local STATUS = {
	state = "starting", target = "-", shots = 0, kills = "-",
	weapon = "-", mode = "primary", visible = "-",
	hazards = 0, lowhp = "-", dome = "none",
	action = "starting", tactic = "none", log = {},
}
_G.SIRANGEL_STATUS = STATUS

local function say(tactic, action)
	if tactic and STATUS.tactic ~= tactic then
		STATUS.tactic = tactic
	end
	if action and STATUS.action ~= action then
		STATUS.action = action
		_G.SIRANGEL_ACTION = action
		local log = STATUS.log
		table.insert(log, 1, action)
		while #log > 8 do
			table.remove(log)
		end
	end
end
say("idle", "starting")

local function running()
	return _G.SIRANGEL_TOKEN == TOKEN and not _G.SIRANGEL_STOP
end

local CFG = {
	AIM_SPEED         = 12.5,
	AIM_CONE_AUTO     = 0.2,
	AIM_CONE_AUTO_OFF = 0.35,
	AIM_CONE_SEMI     = 0.15,
	SHOOT_INTERVAL    = 0.05,
	SCAN_INTERVAL     = 0.3,
	SWITCH_MARGIN     = 0.6,
	LOSE_TARGET_TIME  = 6,
	BLACKLIST_TIME    = 10,
	WALL_DIST         = 6,
	CLEARANCE_PROBE   = 9,
	STRAFE_MIN        = 1.2,
	STRAFE_MAX        = 2.8,
	SLIDE_HOP_DELAY   = 0.13,
	SLIDE_COOLDOWN    = 0.65,
	STUCK_RADIUS      = 0.9,
	STUCK_PERIOD      = 0.9,
	MAX_ENGAGE        = 2000,
	THROW_COOLDOWN_MIN = 25,
	THROW_COOLDOWN_MAX = 40,
	THROW_MIN_RANGE   = 18,
	THROW_MAX_RANGE   = 75,
	CALM_TIME_FOR_THROW = 4,
	QUICK_MELEE_DIST  = 9,

	HAZARD_SCAN       = 0.4,
	LOW_HP_FRAC       = 0.75,
	THROWER_KEEP_RANGE = 26,

	DOME_SCAN         = 0.25,
	DOME_MELEE_DIST   = 16,
	DOME_MELEE_CD_MIN = 0.75,
	DOME_MELEE_CD_MAX = 1.6,
}

local WEAPONS = {
	["Assault Rifle"]  = { min = 8,  max = 48, aimBoost = 1.4 },
	["Handgun"]        = { min = 6,  max = 38 },
	["Revolver"]       = { min = 10, max = 45 },
	["Minigun"]        = { min = 15, max = 60 },
	["Flamethrower"]   = { min = 3,  max = 16, hold = true },
	["Shotgun"]        = { min = 2,  max = 16 },
	["Paintball Gun"]  = { min = 10, max = 40 },
	["Sniper"]         = { min = 45, max = 220, alwaysAim = true, scopeTime = 1.75 },
	["Wildcat"]        = { min = 10, max = 50, mostlyAim = true },
	["Spray"]          = { min = 8,  max = 40, penetrates = true },
	["Bow"]            = { min = 25, max = 140, lead = 2.2 },
	["Energy Pistols"] = { min = 8,  max = 38 },
	["Energy Rifle"]   = { min = 14, max = 55 },
	["Exogun"]         = { min = 18, max = 70, lead = 1.5 },
	["Grenade Launcher"] = { min = 15, max = 60, lead = 2 },
	["Freeze Ray"]     = { min = 10, max = 40 },
	["Gunblade"]       = { min = 6,  max = 35 },
	["Scepter"]        = { min = 10, max = 40 },
	["Permafrost"]     = { min = 10, max = 40 },
	["Distortion"]     = { min = 12, max = 45 },
	["Glass Cannon"]   = { min = 12, max = 45 },
	["Grenade"]        = { throwable = "arc" },
	["Molotov"]        = { throwable = "arc" },
	["Flashbang"]      = { throwable = "pop" },
	["Subspace Tripmine"] = { throwable = nil },
	["Satchel"]        = { throwable = nil },
	["War Horn"]       = {},
	["Jump Pad"]       = {},
	["Riot Shield"]    = {},
	["Medkit"]         = {},
	["Trowel"]         = { throwable = nil },
	["Grappler"]       = { min = 15, max = 60 },
	["Warper"]         = { min = 12, max = 45 },
	["RNG Dice"]       = { min = 12, max = 45 },
	["Glast Shard"]    = { min = 10, max = 40 },
}

local function weaponProfile(item)
	if not item or not item.Info then return {} end
	local p = WEAPONS[item.Name]
	if not p then
		p = {}
		local info = item.Info
		if info.ThrowMaxChargeTime then
			p.throwable = item.Name == "Flashbang" and "pop" or "arc"
		elseif info.MaxAmmo then
			p.min, p.max = 8, 45
		end
	end
	return p
end

local function weaponStyle(item)
	if not item or not item.Info then return "none" end
	local p = weaponProfile(item)
	if p.throwable then return "throw" end
	local spam = item.Info.InputSpammingEnabled
	if p.hold or (spam and spam.StartShooting) then return "auto" end
	return "semi"
end

local function engageRange(item)
	local p = weaponProfile(item)
	if p.min then return p.min, p.max end
	if p.throwable then return CFG.THROW_MIN_RANGE, CFG.THROW_MAX_RANGE end
	return 12, 45
end

local function aimPointFor(item, target)
	return target.root.Position + Vector3.new(0, 1.1, 0)
end

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local kbCache = nil
local function kb()
	if kbCache and type(kbCache) == "table" then return kbCache end
	local active = ControlModule and ControlModule.activeController
	if active and (active.forwardValue ~= nil or active.moveVector ~= nil) then
		kbCache = active
		return kbCache
	end
	for mod, ctrl in pairs((ControlModule and ControlModule.controllers) or {}) do
		if mod == KeyboardModule then
			kbCache = ctrl
			return ctrl
		end
	end
	for _, ctrl in pairs((ControlModule and ControlModule.controllers) or {}) do
		if type(ctrl) == "table" and (ctrl.forwardValue ~= nil or ctrl.moveVector ~= nil) then
			kbCache = ctrl
			return ctrl
		end
	end
end

local function releaseKeys()
	local k = kb()
	if not k then return end
	k.forwardValue, k.backwardValue, k.leftValue, k.rightValue = 0, 0, 0, 0
	pcall(function() k.moveVector = Vector3.zero end)
	pcall(function() k:UpdateMovement(Enum.UserInputState.End) end)
end

local function giveBackKeys()
	local k = kb()
	if not k then return end
	local w = UserInputService:IsKeyDown(Enum.KeyCode.W)
	local s = UserInputService:IsKeyDown(Enum.KeyCode.S)
	local a = UserInputService:IsKeyDown(Enum.KeyCode.A)
	local d = UserInputService:IsKeyDown(Enum.KeyCode.D)
	k.forwardValue  = w and 1 or 0
	k.backwardValue = s and 1 or 0
	k.leftValue     = a and 1 or 0
	k.rightValue    = d and 1 or 0
	pcall(function() k:UpdateMovement(Enum.UserInputState.Begin) end)
end

local function applyMove(dir)
	local k = kb()
	if not k then return end
	local flatLook = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1)
	flatLook = flatLook.Magnitude > 0.01 and flatLook.Unit or Vector3.zAxis
	local right = flatLook:Cross(Vector3.yAxis)
	local fwd  = dir:Dot(flatLook)
	local side = dir:Dot(right)
	k.forwardValue  = fwd  > 0 and -fwd  or 0
	k.backwardValue = fwd  < 0 and -fwd  or 0
	k.rightValue    = side > 0 and  side or 0
	k.leftValue     = side < 0 and  side or 0
	pcall(k.UpdateMovement, k, Enum.UserInputState.Begin)
end

local function userHoldingMove()
	if UserInputService:IsKeyDown(Enum.KeyCode.W)
		or UserInputService:IsKeyDown(Enum.KeyCode.A)
		or UserInputService:IsKeyDown(Enum.KeyCode.S)
		or UserInputService:IsKeyDown(Enum.KeyCode.D)
		or UserInputService:IsKeyDown(Enum.KeyCode.Space) then
		return true
	end
	local k = kb()
	if k and k.moveVector then
		local mv = k.moveVector
		if typeof(mv) == "Vector3" and Vector3.new(mv.X, 0, mv.Z).Magnitude > 0.15 then
			local f = k.forwardValue or 0
			local b = k.backwardValue or 0
			local l = k.leftValue or 0
			local r = k.rightValue or 0
			if f == 0 and b == 0 and l == 0 and r == 0 then
				return true
			end
		end
	end
	local t = UserInputService.TouchEnabled
	local kbEnabled = UserInputService.KeyboardEnabled
	if t and not kbEnabled then
		return false
	end
	return false
end

local XZ = Vector3.new(1, 0, 1)

local function wrapAngle(a)
	return (a + math.pi) % (2 * math.pi) - math.pi
end

local function rootPart(fighter)
	local e = fighter and fighter.Entity
	local m = e and e.Model
	if not (m and m.Parent) then return nil, nil end
	return m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart"), m
end

local embedParams = OverlapParams.new()
embedParams.FilterType = Enum.RaycastFilterType.Exclude
local function isEmbedded(fighter)
	local root, model = rootPart(fighter)
	if not root then return true end
	local excluded = {}
	if LP.Character then table.insert(excluded, LP.Character) end
	local vm = workspace:FindFirstChild("ViewModels")
	if vm then table.insert(excluded, vm) end
	embedParams.FilterDescendantsInstances = excluded
	local parts = workspace:GetPartBoundsInBox(
		CFrame.new(root.Position), Vector3.new(0.7, 1.1, 0.7), embedParams)
	for _, part in ipairs(parts) do
		if part:IsA("BasePart") and part.CanCollide and part.Transparency < 1
			and not (model and part:IsDescendantOf(model))
			and not (LP.Character and part:IsDescendantOf(LP.Character)) then
			return true
		end
	end
	return false
end

local function isSpectatingOther()
	if not SpectateController then return false end
	local ok, subject = pcall(function() return SpectateController.CurrentSubject end)
	if not ok or type(subject) ~= "table" then return false end
	local p = subject.Player or (subject.Entity and subject.Entity.Player)
	if p == nil or p == LP then return false end
	local okV, valid = pcall(function() return SpectateController:IsThereValidSubject() end)
	return okV and valid == true
end

local teamCache = { at = 0, active = false, untilAt = 0, myKey = nil, inMatch = false }

local MAX_TARGET_DIST = 500

local function fighterPlayer(f)
	local p = f and (f.Player or (f.Entity and f.Entity.Player))
	if typeof(p) == "Instance" and p:IsA("Player") then return p end
	local m = f and f.Entity and f.Entity.Model
	if m then
		local ok, found = pcall(Players.GetPlayerFromCharacter, Players, m)
		if ok and found then return found end
	end
	return nil
end

local function composeTeamKey(env, team)
	if env == nil or team == nil then return nil end
	return tostring(env) .. "\0" .. tostring(team)
end

local function readTeam(f)
	local d = f.Data
	if type(d) == "table" and d.EnvironmentID ~= nil and d.TeamID ~= nil then
		return d.EnvironmentID, d.TeamID
	end
	local e = f.Entity
	local ed = e and e.Data
	if type(ed) == "table" and ed.EnvironmentID ~= nil and ed.TeamID ~= nil then
		return ed.EnvironmentID, ed.TeamID
	end
	local p = fighterPlayer(f)
	if p then
		local env, team = p:GetAttribute("EnvironmentID"), p:GetAttribute("TeamID")
		if env ~= nil and team ~= nil then return env, team end
	end
	return nil, nil
end

local function fallbackTeamKey(f)
	for _, name in ipairs({ "TeamId", "TeamIndex", "TeamName", "Team" }) do
		local ok, v = pcall(function() return f[name] end)
		if ok and v ~= nil and type(v) ~= "function" then return "f:" .. tostring(v) end
	end
	local getTeam = f.GetTeam
	if type(getTeam) == "function" then
		local ok, v = pcall(getTeam, f)
		if ok and v ~= nil then return "fg:" .. tostring(v) end
	end
	if type(f.Get) == "function" then
		for _, name in ipairs({ "TeamId", "TeamID", "TeamIndex", "TeamName", "Team" }) do
			local ok, v = pcall(f.Get, f, name)
			if ok and v ~= nil then return "fget:" .. tostring(v) end
		end
	end
	local e = f.Entity
	if e then
		for _, name in ipairs({ "TeamId", "TeamID", "TeamIndex", "TeamName", "Team" }) do
			local ok, v = pcall(function() return e[name] end)
			if ok and v ~= nil and type(v) ~= "function" then return "e:" .. tostring(v) end
		end
		local eGet = e.Get
		if type(eGet) == "function" then
			for _, name in ipairs({ "TeamId", "TeamID", "TeamIndex", "TeamName", "Team" }) do
				local ok, v = pcall(eGet, e, name)
				if ok and v ~= nil then return "eget:" .. tostring(v) end
			end
		end
	end
	local p = fighterPlayer(f)
	if p then
		if p.Team then return "t:" .. p.Team.Name end
		for _, name in ipairs({ "TeamId", "TeamID", "TeamIndex", "TeamName", "Team" }) do
			local ok, v = pcall(function() return p:GetAttribute(name) end)
			if ok and v ~= nil then return "a:" .. tostring(v) end
		end
	end
	return nil
end

local function teamInfo(f)
	local env, team = readTeam(f)
	if env ~= nil and team ~= nil then
		return composeTeamKey(env, team), env, team
	end
	return fallbackTeamKey(f), nil, nil
end

local function rawTeamKey(f)
	return (teamInfo(f))
end

local function refreshTeams(now)
	if now - teamCache.at < 0.5 then return end
	teamCache.at = now

	local me = Mechanics.LocalFighter
	local myKey, myEnv, myTeam = nil, nil, nil
	local myTk, inMatch = nil, false
	if me then
		myKey, myEnv, myTeam = teamInfo(me)
		local d = me.Data
		myTk = d and d.TeamkillEnabled

		if isSpectatingOther() then
			inMatch = false
		elseif type(d) == "table" and d.IsInDuel == true then
			inMatch = true
		elseif type(d) == "table" and d.IsSpectating == true then
			inMatch = false
		elseif type(d) == "table" and d.EnvironmentID ~= nil then
			inMatch = true
		else
			local okD, duel = pcall(function() return DuelController:GetDuel(LP) end)
			inMatch = okD and duel ~= nil
		end
	end
	teamCache.inMatch = inMatch

	if myEnv ~= nil and teamCache.myEnv ~= nil and myEnv ~= teamCache.myEnv then
		teamCache.active = false
	end
	if not inMatch then teamCache.active = false end
	teamCache.myKey, teamCache.myEnv, teamCache.myTeam = myKey, myEnv, myTeam

	local counts, distinct = {}, 0
	local shared, envEnemy = false, false
	for _, f in pairs(FighterController.Objects) do
		if f ~= me and not f.IsLocalPlayer and f:IsAlive() then
			local k, env, team = teamInfo(f)
			if k then
				if not counts[k] then distinct = distinct + 1 end
				counts[k] = (counts[k] or 0) + 1
				if k == myKey then shared = true end
				if myEnv ~= nil and env == myEnv and team ~= myTeam then envEnemy = true end
			end
		end
	end

	local looksTeam
	if myEnv ~= nil then

		looksTeam = shared and (envEnemy or myTk ~= true)
	else
		looksTeam = shared and distinct >= 2
	end
	if looksTeam then
		teamCache.active = true
		teamCache.untilAt = now + 300
	elseif teamCache.active and now > teamCache.untilAt then
		teamCache.active = false
	end

	_G.SIRANGEL_DEBUG = {
		inMatch = inMatch,
		active = teamCache.active,
		myKey = myKey and tostring(myKey) or nil,
		myEnv = myEnv and tostring(myEnv) or nil,
		shared = shared,
		envEnemy = envEnemy,
		distinct = distinct,
	}
end

local function isTeammate(f)
	if not teamCache.active or f == nil then return false end
	local k = rawTeamKey(f)
	return k ~= nil and k == teamCache.myKey
end

local function sameArena(f)
	local myEnv = teamCache.myEnv
	if not myEnv then return true end
	local env = readTeam(f)
	return env == myEnv
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true

local domeExclude = {}

local function setFilter(extra)
	local list = { LP.Character }
	local vm = workspace:FindFirstChild("ViewModels")
	if vm then table.insert(list, vm) end
	if extra then
		if typeof(extra) == "Instance" then
			table.insert(list, extra)
		else
			for _, e in pairs(extra) do table.insert(list, e) end
		end
	end
	for _, p in ipairs(domeExclude) do table.insert(list, p) end
	rayParams.FilterDescendantsInstances = list
end

local function getExposure(from, model, root)
	setFilter(model)

	local pts = {
		root.Position + Vector3.new(0, 1.2, 0),
		root.Position + Vector3.new(0, 0.6, 0),
		root.Position - Vector3.new(0, 0.8, 0),
		root.Position + Vector3.new(0, 1.9, 0),
	}
	for _, pt in pts do
		local delta = pt - from
		local hit = workspace:Raycast(from, delta, rayParams)
		if (not hit) or ((hit.Position - pt).Magnitude < 3.5) then
			if GameplayUtility.GetSmokeCloudBetweenPoints
				and GameplayUtility:GetSmokeCloudBetweenPoints(from, pt) then
				continue
			end
			return true, pt
		end
	end

	local hit = workspace:Raycast(from, root.Position - from, rayParams)
	if hit then
		if GameplayUtility.GetSmokeCloudBetweenPoints
			and GameplayUtility:GetSmokeCloudBetweenPoints(from, root.Position) then
			return false, hit.Position
		end
	end
	return false, hit and hit.Position or root.Position
end

local persona = {
	skill     = 0.9 + math.random() * 0.25,
	wobbleAmp = 0.003 + math.random() * 0.003,
	p1 = math.random() * 6.28, p2 = math.random() * 6.28,
	f1 = 0.9 + math.random() * 0.8, f2 = 1.3 + math.random() * 0.9,
	reactUntil = 0,
}
local nextPersonaRoll = 0

local CFG_BASE = {}
for key, value in pairs(CFG) do
	if type(value) == "number" then CFG_BASE[key] = value end
end

local PERSONA_WOBBLE_BASE = persona.wobbleAmp
local MODE_ORDER = { "Low", "Normal", "Advanced", "Aggressive" }
local MODE_PROFILES = {
	Low = {
		aimSpeed = 0.70, cone = 1.55, scan = 1.55, switch = 1.45,
		skill = 0.72, wobble = 2.6, reactBase = 0.22, reactRand = 0.15,
		slideChance = 0.30, slideCooldown = 1.25, lose = 1.25,
	},
	Normal = {
		aimSpeed = 1.00, cone = 1.00, scan = 1.00, switch = 1.00,
		skill = 1.00, wobble = 1.0, reactBase = 0.03, reactRand = 0.07,
		slideChance = 1.00, slideCooldown = 1.00, lose = 1.00,
	},
	Advanced = {
		aimSpeed = 1.55, cone = 0.62, scan = 0.62, switch = 0.70,
		skill = 1.25, wobble = 0.35, reactBase = 0.02, reactRand = 0.04,
		slideChance = 1.00, slideCooldown = 0.70, lose = 0.85,
	},
	Aggressive = {
		aimSpeed = 2.40, cone = 0.32, scan = 0.40, switch = 0.45,
		skill = 1.50, wobble = 0.00, reactBase = 0.00, reactRand = 0.01,
		slideChance = 1.00, slideCooldown = 0.55, lose = 0.70,
	},
}

_G.SIRANGEL_STYLE_GUIDE =
	"Low = slower reactions and more mistakes\n"
	.. "Normal = standard balanced gameplay\n"
	.. "Advanced = faster thinking, stronger aim, stronger pushes\n"
	.. "Aggressive = instant aim lock, relentless pressure\n"
	.. "Random = rotates one of the four every 60s"

local ACTIVE_PROFILE = MODE_PROFILES.Normal
local nextRandomModeAt = 0

local function applyModeProfile(profileName)
	local p = MODE_PROFILES[profileName] or MODE_PROFILES.Normal
	CFG.AIM_SPEED         = CFG_BASE.AIM_SPEED * p.aimSpeed
	CFG.AIM_CONE_AUTO     = CFG_BASE.AIM_CONE_AUTO * p.cone
	CFG.AIM_CONE_AUTO_OFF = CFG_BASE.AIM_CONE_AUTO_OFF * p.cone
	CFG.AIM_CONE_SEMI     = CFG_BASE.AIM_CONE_SEMI * p.cone
	CFG.SCAN_INTERVAL     = CFG_BASE.SCAN_INTERVAL * p.scan
	CFG.SWITCH_MARGIN     = CFG_BASE.SWITCH_MARGIN * p.switch
	CFG.LOSE_TARGET_TIME  = CFG_BASE.LOSE_TARGET_TIME * p.lose
	CFG.SLIDE_COOLDOWN    = CFG_BASE.SLIDE_COOLDOWN * p.slideCooldown
	CFG.REACT_BASE        = p.reactBase
	CFG.REACT_RAND        = p.reactRand
	persona.skill = p.skill * (0.97 + math.random() * 0.06)
	persona.wobbleAmp = PERSONA_WOBBLE_BASE * p.wobble
	ACTIVE_PROFILE = p
	_G.SIRANGEL_PROFILE = profileName
	nextPersonaRoll = 0
end

local function pickRandomMode()
	return MODE_ORDER[math.random(1, #MODE_ORDER)]
end

local function setMode(name)
	name = tostring(name or "")
	if name ~= "Random" and not MODE_PROFILES[name] then
		return false, "unknown style"
	end
	_G.SIRANGEL_MODE = name
	if name == "Random" then
		applyModeProfile(pickRandomMode())
		nextRandomModeAt = tick() + 60
	else
		applyModeProfile(name)
	end
	return true
end

_G.SIRANGEL_SET_MODE = setMode
_G.SIRANGEL_GET_MODE = function()
	return _G.SIRANGEL_MODE or "Normal", _G.SIRANGEL_PROFILE or "Normal"
end

if not setMode(_G.SIRANGEL_MODE or "Normal") then
	_G.SIRANGEL_MODE = "Normal"
	setMode("Normal")
end

local currentTarget = nil
local lastHealth = nil
local underFireUntil = 0
local nextScanAt = 0
local chaseBlacklist = {}

local function abandonChase(fighter)
	if fighter then
		chaseBlacklist[fighter] = tick() + CFG.BLACKLIST_TIME
	end
	currentTarget = nil
end

local function candidateScore(f, dist, visible)
	local hpOk, hp = pcall(f.GetHealth, f)
	hp = hpOk and hp or 100
	local hpFactor = 0.55 + 0.45 * math.clamp(hp / 100, 0, 1)
	local score
	if visible then
		score = dist * 0.7
		if tick() < underFireUntil and dist < 50 then
			score = dist * 0.25
		end
	else
		score = dist * 2.5
	end
	return score * hpFactor
end

local function scanTargets()
	local me = Mechanics.LocalFighter
	local camPos = workspace.CurrentCamera.CFrame.Position
	local best, bestScore
	local now = tick()

	local honorBlacklist = now >= underFireUntil
	refreshTeams(now)
	if not teamCache.inMatch then return nil end
	for _, f in pairs(FighterController.Objects) do
		if f ~= me and not f.IsLocalPlayer and f:IsAlive() and not isTeammate(f) and sameArena(f) then
			local root, model = rootPart(f)
			if root and not isEmbedded(f) then
				local invincible = false
				if f.Entity and f.Entity.Get then
					local ok, v = pcall(f.Entity.Get, f.Entity, "IsInvincible")
					invincible = ok and v == true
				end

				local dead = false
				if f.Entity and f.Entity.Humanoid then
					dead = f.Entity.Humanoid.Health <= 0
				end
				if not dead then
					local hpOk, hp = pcall(f.GetHealth, f)
					dead = hpOk and hp ~= nil and hp <= 0
				end
				if not invincible and not dead then
					local d = (root.Position - camPos).Magnitude
					if d <= MAX_TARGET_DIST then
						local vis, pt = getExposure(camPos, model, root)
						local blacklisted = honorBlacklist and chaseBlacklist[f] and now < chaseBlacklist[f]
						if not (blacklisted and not vis) then
							local s = candidateScore(f, d, vis)
							if not bestScore or s < bestScore then
								best = { fighter = f, root = root, model = model,
									dist = d, visible = vis, aimPt = pt,
									adsRoll = math.random() < 0.45,
									lastSeen = vis and tick() or 0,
									lastKnown = root.Position }
								bestScore = s
							end
						end
					end
				end
			end
		end
	end
	if _G.SIRANGEL_DEBUG then
		_G.SIRANGEL_DEBUG.scanAt = now
		_G.SIRANGEL_DEBUG.best = best and best.model.Name or nil
	end
	return best
end

local function updateTarget()
	local now = tick()
	refreshTeams(now)
	if not teamCache.inMatch then
		currentTarget = nil
		if _G.SIRANGEL_DEBUG then _G.SIRANGEL_DEBUG.early = "notInMatch" end
		return
	end
	if currentTarget and (isTeammate(currentTarget.fighter)
		or not sameArena(currentTarget.fighter) or isEmbedded(currentTarget.fighter)) then
		abandonChase(currentTarget.fighter)
	end
	if currentTarget then
		local t = currentTarget
		local deadNow = false
		local hpOk, hp = pcall(t.fighter.GetHealth, t.fighter)
		deadNow = (not t.fighter:IsAlive()) or (not t.root.Parent)
			or (hpOk and hp ~= nil and hp <= 0)
			or (t.fighter.Entity and t.fighter.Entity.Humanoid
				and t.fighter.Entity.Humanoid.Health <= 0)
		if deadNow then
			currentTarget = nil
			nextScanAt = 0
		else
			local camPos = workspace.CurrentCamera.CFrame.Position
			t.dist = (t.root.Position - camPos).Magnitude
			if t.dist > MAX_TARGET_DIST then
				currentTarget = nil
				nextScanAt = 0
			else
				local wasVisible = t.visible
				local vis, pt = getExposure(camPos, t.model, t.root)
				t.visible = vis
				t.aimPt = pt
				if t.visible then
					if not wasVisible then

						persona.reactUntil = now + CFG.REACT_BASE + math.random() * CFG.REACT_RAND
					end
					t.lastSeen = now
					t.lastKnown = t.root.Position
				end
				if now - t.lastSeen > CFG.LOSE_TARGET_TIME then

					abandonChase(t.fighter)
				end
			end
		end
	end

	if now < nextScanAt then return end
	nextScanAt = now + CFG.SCAN_INTERVAL

	local candidate = scanTargets()
	if not candidate then currentTarget = nil return end
	if not currentTarget then
		currentTarget = candidate
		if candidate.visible then
			persona.reactUntil = now + CFG.REACT_BASE + math.random() * CFG.REACT_RAND
		end
		return
	end

	local curScore = candidateScore(currentTarget.fighter, currentTarget.dist, currentTarget.visible)
	local newScore = candidateScore(candidate.fighter, candidate.dist, candidate.visible)

	if (candidate.visible and not currentTarget.visible)
		or newScore < curScore * CFG.SWITCH_MARGIN then
		currentTarget = candidate
		if currentTarget.visible then
			persona.reactUntil = now + CFG.REACT_BASE + math.random() * CFG.REACT_RAND
		end
	end
end

local hotZone, nearestEnemy, nextHotZoneAt = nil, nil, 0

local function updateHotZone(now, fromPos)
	if now < nextHotZoneAt then return end
	nextHotZoneAt = now + 2
	local positions = {}
	nearestEnemy = nil
	refreshTeams(now)
	if not teamCache.inMatch then
		hotZone = nil
		return
	end
	for _, f in pairs(FighterController.Objects) do
		if not f.IsLocalPlayer and f:IsAlive() and not isTeammate(f) and sameArena(f) then
			local r = rootPart(f)
			if r and not isEmbedded(f) then
				local d = (r.Position - fromPos).Magnitude
				if d <= MAX_TARGET_DIST then
					table.insert(positions, r.Position)
					if not nearestEnemy or d < nearestEnemy.dist then
						nearestEnemy = { pos = r.Position, dist = d }
					end
				end
			end
		end
	end

	local bestPos, bestCount = nil, 0
	for _, pos in positions do
		local c = 0
		for _, other in positions do
			if (pos - other).Magnitude < 60 then c += 1 end
		end
		if c > bestCount then bestPos, bestCount = pos, c end
	end
	hotZone = (bestCount >= 3) and bestPos or nil
end

local pickups, nextPickupAt = {}, 0

local function updatePickups(now)
	if now < nextPickupAt then return end
	nextPickupAt = now + 1
	pickups = {}
	for _, d in workspace:GetChildren() do
		if d.Name == "_drop" and d:IsA("BasePart") and d.Parent then
			local kind
			for _, c in d:GetChildren() do
				if c:IsA("Model") then
					if c.Name:sub(1, 6) == "Health" then
						kind = "health"
					elseif c.Name:sub(1, 4) == "Ammo" then
						kind = "ammo"
					end
				end
			end
			if kind then
				table.insert(pickups, { part = d, kind = kind })
			end
		end
	end
end

local hazards = {}
local hazardByInst = {}
local hazardCarcasses = {}
local projAge = {}
local pendingNested = {}
local nextHazardScan = 0
local fireSuppressUntil = 0
local lastFilterKey = ""
local HAZARD_RANGE = 140
local MAX_HAZARDS = 24
local FIRE_RADIUS = itemStat("Molotov", "FireRadius") or 16

local KIND_INFO = {
	mine        = { severity = "high", margin = 13, stat = { "Subspace Tripmine", "ExplosionRadius" }, fallback = 12 },
	satchel     = { severity = "high", margin = 13, stat = { "Satchel", "ExplosionRadius" },           fallback = 12 },
	vortex      = { severity = "high", margin = 12, stat = { "Distortion", "VortexRadius" },           fallback = 12 },
	grenade     = { severity = "high", margin = 6,  stat = { "Grenade", "ExplosionRadius" },           fallback = 16 },
	molotovProj = { severity = "high", margin = 6,  stat = { "Molotov", "FireRadius" },                fallback = 16 },
	rocket      = { severity = "high", margin = 6,  stat = { "RPG", "ExplosionRadius" },               fallback = 14 },
	elixir      = { severity = "high", margin = 6,  stat = { "Elixir", "SplashRadius" },               fallback = 16 },
	flash       = { severity = "high", margin = 5,  fallback = 14 },
	fire        = { severity = "low",  margin = 4,  fallback = 16 },
	generic     = { severity = "high", margin = 6,  fallback = 12 },
}
for _, info in pairs(KIND_INFO) do
	if info.stat then
		local v = itemStat(info.stat[1], info.stat[2])
		info.radius = (type(v) == "number") and v or info.fallback
	else
		info.radius = info.fallback
	end
end

local hazParams = RaycastParams.new()
hazParams.FilterType = Enum.RaycastFilterType.Exclude
hazParams.IgnoreWater = true

local function hazardAllowed(inst)
	local p = inst.Parent
	while p and p ~= workspace do
		if p:IsA("Model") and p:FindFirstChildOfClass("Humanoid") then return false end
		local pn = p.Name
		if pn == "ViewModels" or pn == "Camera" or pn == "HurtEffect"
			or pn == "LooseWeaponDisplay" then
			return false
		end
		p = p.Parent
	end
	return true
end

local THROWN_SKIP = {
	["Jump Pad"] = true, ["Trowel"] = true,
	["War Horn"] = true, ["Medkit"] = true,
}

local function classifyTop(inst)
	if not (inst:IsA("BasePart") or inst:IsA("Model")) then return nil end
	local n = inst.Name
	local low = n:lower()
	if low:find("molotovanchor") then return "firezone" end
	if low:find("tripmine") then return "mine" end
	if low:find("satchel") then return "satchel" end
	if low:find("vortex") then return "vortex" end
	if n:sub(1, 11) == "Throwable -" then
		local item = n:sub(13)
		if THROWN_SKIP[item] then return nil end
		if item == "Grenade" then return "grenade" end
		if item == "Molotov" then return "molotovProj" end
		if item == "Elixir" then return "elixir" end
		if item == "Flashbang" then return "flash" end
		if item == "Smoke Grenade" then return "smoke" end
		return "generic"
	end
	if n == "RPG" or low:find("rocket") or low:find("distort")
		or low:find("projectile") then
		return "rocket"
	end
	return nil
end

local function classifyNested(inst)
	if not (inst:IsA("BasePart") or inst:IsA("Model")) then return nil end
	local low = inst.Name:lower()
	if low:find("molotovhitbox") then return nil end
	if low:find("molotov") or low:find("fire")
		or low:find("flame") or low:find("burn") then
		return "firezone"
	end
	if low:find("tripmine") then return "mine" end
	if low:find("satchel") then return "satchel" end
	if low:find("vortex") then return "vortex" end
	return nil
end

local function instPosition(inst)
	if inst:IsA("BasePart") then return inst.Position end
	local ok, cf = pcall(inst.GetBoundingBox, inst)
	if ok and cf then return cf.Position end
	local p = inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true)
	return p and p.Position or nil
end

local function predictLanding(pos, vel, grav)
	if grav <= 0 then grav = 1 end
	local down = workspace:Raycast(pos, Vector3.new(0, -220, 0), hazParams)
	if not down then return nil end
	local gy = down.Position.Y
	local h = math.max(pos.Y - gy, 0)
	local vy = vel.Y
	local disc = vy * vy + 2 * grav * h
	local t
	if disc > 0 then
		t = (vy + math.sqrt(disc)) / grav
	else
		t = 0.1
	end
	t = math.clamp(t, 0, 5)
	local flat = vel * XZ
	local land = Vector3.new(pos.X + flat.X * t, gy, pos.Z + flat.Z * t)
	local down2 = workspace:Raycast(land + Vector3.new(0, 40, 0), Vector3.new(0, -260, 0), hazParams)
	if down2 then
		land = Vector3.new(land.X, down2.Position.Y, land.Z)
	end
	return land
end

local function makeHazard(inst, kind, now)
	local info = KIND_INFO[kind] or KIND_INFO.generic
	local hz = { kind = kind, inst = inst, firstSeen = now }

	if inst:IsA("BasePart") then
		hz._part = inst
	else
		hz._part = inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true)
		local ok, cf = pcall(inst.GetBoundingBox, inst)
		if ok and cf then hz.pos = cf.Position end
	end
	if hz._part and not hz.pos then
		hz.pos = hz._part.Position
	end
	if not hz.pos then return nil end

	local n = inst.Name
	local itemName
	if n:sub(1, 11) == "Throwable -" then itemName = n:sub(13) end
	if itemName then
		hz.radius = itemStat(itemName, "ExplosionRadius")
			or itemStat(itemName, "FireRadius")
			or itemStat(itemName, "SplashRadius")
			or itemStat(itemName, "SmokeRadius")
			or info.radius
		hz.throwGrav = itemStat(itemName, "ThrowGravity") or 0.375
	else
		hz.radius = info.radius
	end
	if kind == "rocket" then
		hz.projGrav = (itemName and itemStat(itemName, "ProjectileGravity")) or 0.4
	end

	local flying = kind == "grenade" or kind == "molotovProj" or kind == "rocket"
		or kind == "elixir" or kind == "flash" or kind == "generic"
	if flying then
		hz.proj = true
		hz.firstSeen = projAge[inst] or now
		projAge[inst] = hz.firstSeen
		hz.lastPos = hz._part and hz._part.Position or nil
	end

	if kind == "smoke" then
		hz.expiresAt = now + (itemStat("Smoke Grenade", "SmokeDuration") or 15) + 1
	elseif kind == "vortex" then
		hz.expiresAt = now + (itemStat("Distortion", "VortexLifetime") or 4) + 0.75
	end
	return hz
end

local function refreshFireZone(pos, now)
	for _, hz in ipairs(hazards) do
		if hz.zone and ((hz.pos - pos) * XZ).Magnitude < 14 then
			hz.pos = hz.pos + (pos - hz.pos) * 0.15
			hz.expiresAt = now + 3
			return
		end
	end
	if #hazards >= MAX_HAZARDS then return end
	table.insert(hazards, {
		zone = true, kind = "fire", pos = pos, radius = FIRE_RADIUS,
		spread = 0, expiresAt = now + 3,
	})
end

local function registerHazard(inst, kind, now, myPos)
	if hazardByInst[inst] then return end
	if not hazardAllowed(inst) then return end
	local hz = makeHazard(inst, kind, now)
	if not hz or not hz.pos then return end
	if (hz.pos - myPos).Magnitude > HAZARD_RANGE then return end

	for _, m in ipairs(hazards) do
		if m.kind == kind and m.pos
			and ((m.pos - hz.pos) * XZ).Magnitude < 8 then
			return
		end
	end
	if kind == "rocket" then
		hz.expiresAt = now + 6
	end
	hazardByInst[inst] = hz
	table.insert(hazards, hz)
end

local function scanHazards(now, myPos)

	for k in pairs(projAge) do
		if not k.Parent then projAge[k] = nil end
	end

	for i = #hazards, 1, -1 do
		local hz = hazards[i]
		local dead = false
		if hz.carcass then
			dead = true
		elseif hz.expiresAt and now > hz.expiresAt then
			dead = true
		elseif hz.inst then
			dead = (not hz.inst.Parent) or (not hz.pos)
				or ((hz.pos - myPos).Magnitude > HAZARD_RANGE)
		else
			dead = (not hz.pos)
		end
		if dead then
			if hz.inst then hazardByInst[hz.inst] = nil end
			table.remove(hazards, i)
		end
	end

	for _, inst in ipairs(workspace:GetChildren()) do
		local kind = classifyTop(inst)
		if kind then
			if kind == "firezone" then
				local pos = instPosition(inst)
				if pos and (pos - myPos).Magnitude < HAZARD_RANGE then
					refreshFireZone(pos, now)
				end
			else
				registerHazard(inst, kind, now, myPos)
			end
		end
	end

	local fireSeen = 0
	for i = #pendingNested, 1, -1 do
		local c = table.remove(pendingNested, i)
		local inst = c.inst
		if inst and inst.Parent then
			local pos = instPosition(inst)
			if pos and (pos - myPos).Magnitude < HAZARD_RANGE then
				if c.kind == "firezone" then
					fireSeen += 1
					if fireSeen <= 16 and now >= fireSuppressUntil then
						refreshFireZone(pos, now)
					end
				else
					registerHazard(inst, c.kind, now, myPos)
				end
			end
		end
	end
	if fireSeen > 16 then
		fireSuppressUntil = now + 3
	end

	for _, carc in ipairs(hazardCarcasses) do
		table.insert(hazards, carc)
	end

	while #hazards > MAX_HAZARDS do
		local farI, farD = nil, -1
		for i, hz in ipairs(hazards) do
			if hz.pos and not hz.proj then
				local d = (hz.pos - myPos).Magnitude
				if d > farD then farI, farD = i, d end
			end
		end
		if not farI then break end
		local rm = table.remove(hazards, farI)
		if rm.inst then hazardByInst[rm.inst] = nil end
	end
end

local function updateHazards(now, myPos)
	if now < nextHazardScan then return end
	nextHazardScan = now + CFG.HAZARD_SCAN
	scanHazards(now, myPos)
end

local function pruneCarcasses(now)
	for i = #hazardCarcasses, 1, -1 do
		if now > (hazardCarcasses[i].expiresAt or 0) then
			table.remove(hazardCarcasses, i)
		end
	end
end

local function updateProjectileHazards(now, dt)
	local anyProj = false
	for _, hz in ipairs(hazards) do
		if hz.proj and hz.inst and hz.inst.Parent then
			if not hz._part or not hz._part.Parent then
				hz._part = hz.inst:IsA("BasePart") and hz.inst
					or hz.inst.PrimaryPart
					or hz.inst:FindFirstChildWhichIsA("BasePart", true)
			end
			if hz._part then anyProj = true end
		else

			if hz.proj and not hz.carcassDone and hz.pos then
				hz.carcassDone = true
				table.insert(hazardCarcasses, {
					kind = hz.kind, pos = hz.pos, radius = hz.radius,
					spread = 0, expiresAt = now + 1.0,
				})
			end
		end
	end
	if not anyProj then return end

	local sig = {}
	for _, hz in ipairs(hazards) do
		if hz.proj and hz.inst and hz.inst.Parent and hz._part then
			sig[#sig + 1] = hz._part.Name
		end
	end
	table.insert(sig, "#")
	local fsig = table.concat(sig, "|")
	if fsig ~= lastFilterKey then
		local list = { LP.Character }
		local vm = workspace:FindFirstChild("ViewModels")
		if vm then table.insert(list, vm) end
		for _, hz in ipairs(hazards) do
			if hz.proj and hz.inst and hz.inst.Parent and hz._part then
				table.insert(list, hz._part)
			end
		end
		hazParams.FilterDescendantsInstances = list
		lastFilterKey = fsig
	end

	for _, hz in ipairs(hazards) do
		if hz.proj and hz.inst and hz.inst.Parent and hz._part then
			local p = hz._part
			local vel = p.AssemblyLinearVelocity
			if vel.Magnitude < 5 and hz.lastPos and dt > 0 then

				vel = (p.Position - hz.lastPos) / dt
			end
			hz.lastPos = p.Position
			hz.age = now - (hz.firstSeen or now)
			if hz.kind == "grenade" and hz.age > 1.4 then

				hz.pos = p.Position
			else
				local grav = workspace.Gravity * 0.5 * (hz.throwGrav or 0.375)
				if hz.kind == "rocket" then
					grav = workspace.Gravity * (hz.projGrav or 0.4)
				end
				local land = predictLanding(p.Position, vel, grav)
				if land then hz.pos = land end
			end
		end
	end
end

local function hazardNearPos(pos, dist)
	for _, hz in ipairs(hazards) do
		if hz.pos and ((hz.pos - pos) * XZ).Magnitude < dist then
			return true
		end
	end
	return false
end

local function hazardEscapeDir(pos)
	local bestD = math.huge
	local bestDir = nil
	for _, hz in ipairs(hazards) do
		if hz.pos then
			local info = KIND_INFO[hz.kind] or KIND_INFO.generic
			local R = (hz.radius or info.radius) + (hz.spread or 0)
			local flat = (pos - hz.pos) * XZ
			local d = flat.Magnitude
			local inside
			if info.severity == "high" then
				inside = d < R + 2.5
			else
				inside = d < R * 0.55
			end
			if inside and d < bestD then
				bestD = d
				bestDir = d > 0.05 and flat.Unit or Vector3.new(0, 0, 1)
			end
		end
	end
	return bestDir
end

local connHaz = workspace.DescendantAdded:Connect(function(d)
	local cls = d.ClassName
	if cls ~= "Part" and cls ~= "MeshPart" and cls ~= "UnionOperation"
		and cls ~= "Model" then
		return
	end
	local kind = classifyNested(d)
	if kind then
		if #pendingNested > 200 then table.clear(pendingNested) end
		table.insert(pendingNested, { inst = d, kind = kind })
	end
end)

local domes = {}
local pendingDome = {}
local nextDomeScan = 0
local HOLO_RADIUS = itemStat("Holodome", "HolodomeRadius") or 16
local MAX_DOMES = 8
local domeFight = false
local domeInside = false
local domeAnnounced = 0

local function domePartsOf(inst)
	local parts = {}
	if inst:IsA("BasePart") then
		parts[inst] = true
	else
		for _, d in ipairs(inst:GetDescendants()) do
			if d:IsA("BasePart") then parts[d] = true end
		end
	end
	return parts
end

local function domeGeometry(inst)
	local center, radius

	local mesh = inst:IsA("Model") and inst:FindFirstChild("Holodome", true)
		or (inst:IsA("BasePart") and inst.Name:lower() == "holodome" and inst or nil)
	if mesh and mesh:IsA("BasePart") then
		center = mesh.Position
		radius = mesh.Size.X
	end
	if not center then
		local pp = inst:IsA("BasePart") and inst
			or inst:IsA("Model") and (inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true))
		if pp then
			center = pp.Position
			radius = pp:IsA("BasePart") and pp.Size.X or nil
		end
	end
	if not center then
		local ok, cf = pcall(function() return inst:GetPivot() end)
		if ok and cf then center = cf.Position end
	end
	if type(radius) ~= "number" or radius < 2 then radius = HOLO_RADIUS end
	return center, radius
end

local function isDomeName(name)
	local l = name:lower()
	return l:find("holodome") ~= nil
end

local function isDomeInstance(inst)
	if not (inst:IsA("Model") or inst:IsA("BasePart")) then return false end
	if not isDomeName(inst.Name) then return false end

	local p = inst.Parent
	while p and p ~= workspace do
		local pn = p.Name
		if pn == "Lobby" or pn == "ViewModels" or pn == "Assets"
			or pn == "LooseWeaponDisplay" then
			return false
		end
		p = p.Parent
	end
	return true
end

local connDome = workspace.DescendantAdded:Connect(function(d)
	if (d:IsA("Model") or d:IsA("BasePart")) and isDomeName(d.Name) then
		if #pendingDome > 50 then table.clear(pendingDome) end
		table.insert(pendingDome, d)
	end
end)

local function rebuildDomeExclude()
	table.clear(domeExclude)
	for _, d in ipairs(domes) do
		for p in pairs(d.parts) do
			if p.Parent then table.insert(domeExclude, p) end
		end
	end
end

local function scanDomes(now, myPos)

	for i = #domes, 1, -1 do
		local d = domes[i]
		if not d.inst or not d.inst.Parent then
			table.remove(domes, i)
		end
	end

	local candidates = {}
	for _, inst in ipairs(workspace:GetChildren()) do
		candidates[#candidates + 1] = inst
	end
	for i = #pendingDome, 1, -1 do
		local inst = table.remove(pendingDome, i)
		if inst and inst.Parent then candidates[#candidates + 1] = inst end
	end

	local scanned = {}
	for _, inst in ipairs(candidates) do
		if not scanned[inst] and isDomeInstance(inst) and #domes < MAX_DOMES then
			scanned[inst] = true
			local center, radius = domeGeometry(inst)
			if center and (center - myPos).Magnitude < 400 then

				local merged = false
				for _, d in ipairs(domes) do
					if d.center and ((d.center - center) * XZ).Magnitude < radius then
						if d.inst ~= inst then
							for p in pairs(domePartsOf(inst)) do d.parts[p] = true end
						end
						if d.radius < radius then d.radius = radius end
						merged = true
						break
					end
				end
				if not merged then
					table.insert(domes, {
						inst = inst, center = center, radius = radius,
						parts = domePartsOf(inst),
					})
				end
			end
		end
	end

	for i = #domes, 1, -1 do
		local d = domes[i]
		if not d.inst.Parent then table.remove(domes, i) end
	end
	rebuildDomeExclude()
end

local function domeContains(d, pos)
	if not d.center then return false end
	local flat = (pos - d.center) * XZ
	if flat.Magnitude > d.radius * 0.95 then return false end
	return math.abs(pos.Y - d.center.Y) < d.radius * 1.6
end

local function updateDomes(now, myPos)
	if now < nextDomeScan then return end
	nextDomeScan = now + CFG.DOME_SCAN
	scanDomes(now, myPos)
end

local function domeFor(pos)
	local best, bestD = nil, math.huge
	for _, d in ipairs(domes) do
		if domeContains(d, pos) then
			local dd = (d.center - pos).Magnitude
			if dd < bestD then best, bestD = d, dd end
		end
	end
	return best
end

local routeSide = math.random() < 0.5 and 1 or -1
local blockedNow = false
local rerouteCooldown = 0

local strafeSign = math.random() < 0.5 and 1 or -1
local nextStrafeFlip = 0
local nextSlideAt, hopAt = 0, 0
local stuckAnchor, nextStuckAt = nil, 0
local airJumped, airStartAt = false, nil
local lastGrounded = true
local escapeDir, escapeUntil = nil, 0
local retreatDir, retreatUntil = nil, 0
local stuckStrikes = 0

local DEEP_FLOOR_PROBE = 520
local KILL_FLOOR_WORDS = {
	"lava", "magma", "acid", "void", "kill", "death", "deadly",
	"damage", "hazard", "toxic", "poison", "suffocat",
}

local function hasKillWord(text)
	if type(text) ~= "string" then return false end
	local low = text:lower()
	for _, word in ipairs(KILL_FLOOR_WORDS) do
		if low:find(word, 1, true) then return true end
	end
	return false
end

local function isLavaMaterial(mat)

	local ok, isLava = pcall(function()
		local lava = Enum.Material:FindFirstChild("Lava")
		local cracked = Enum.Material:FindFirstChild("CrackedLava")
		return (lava and mat == lava) or (cracked and mat == cracked) or false
	end)
	if ok and isLava then return true end

	local okName, name = pcall(function() return tostring(mat.Name or mat) end)
	if okName then
		local low = string.lower(name)
		if low:find("lava", 1, true) or low:find("crackedlava", 1, true) then return true end
	end
	return false
end

local function floorIsDeadly(part)
	if not part then return true end
	local okMat, mat = pcall(function() return part.Material end)
	if okMat and isLavaMaterial(mat) then
		return true
	end
	if hasKillWord(part.Name) then return true end
	local node = part.Parent
	for _ = 1, 3 do
		if not node or node == workspace then break end
		if hasKillWord(node.Name) then return true end
		node = node.Parent
	end
	for _, attr in ipairs({ "Damage", "Kills", "Kill", "Deadly", "Hazard" }) do
		local ok, value = pcall(function() return part:GetAttribute(attr) end)
		if ok and value ~= nil and value ~= false and value ~= 0 then
			return true
		end
	end
	return false
end

local function safeSurfaceUnder(from, flatDir)
	setFilter(nil)
	local probe = from + flatDir + Vector3.new(0, 0.5, 0)
	local hit = workspace:Raycast(probe, Vector3.new(0, -DEEP_FLOOR_PROBE, 0), rayParams)
	if not hit then return false end
	if floorIsDeadly(hit.Instance) then return false end
	if hazardNearPos(hit.Position, 6) then return false end
	return true
end

local function hasFloor(from, dir)

	setFilter(nil)
	for _, dist in ipairs({ 2, 4.5, 7, 9 }) do
		local hit = workspace:Raycast(from + dir * dist, Vector3.new(0, -20, 0), rayParams)
		if hit and floorIsDeadly(hit.Instance) then return false end
		if not hit and not safeSurfaceUnder(from, dir * dist) then return false end
	end
	return true
end

local function floorSafeDir(from, dir)
	if dir.Magnitude < 0.05 then return Vector3.zero end
	local flat = dir * XZ
	if flat.Magnitude < 0.05 then return Vector3.zero end
	flat = flat.Unit
	if hasFloor(from, flat) then return flat end
	local perp = Vector3.new(-flat.Z, 0, flat.X)
	local candidates = {
		perp, -perp,
		flat + perp, flat - perp,
		-flat + perp, -flat - perp,
		-flat,
	}
	for _, cand in ipairs(candidates) do
		if cand.Magnitude > 0.05 then
			cand = cand.Unit
			if hasFloor(from, cand) then return cand end
		end
	end
	return Vector3.zero
end

local function wallSteer(root, desired, toGoal, right)
	local origin = root.Position + Vector3.new(0, 0.4, 0)
	setFilter(nil)
	local best, bestScore
	for _, angDeg in { -80, -50, -25, 0, 25, 50, 80 } do
		local ang = math.rad(angDeg)
		local c, s = math.cos(ang), math.sin(ang)
		local dir = Vector3.new(
			desired.X * c - desired.Z * s, 0,
			desired.X * s + desired.Z * c
		)
		if dir.Magnitude > 0.05 then
			dir = dir.Unit
			local h = workspace:Raycast(origin, dir * CFG.CLEARANCE_PROBE, rayParams)
			local clear = h and h.Distance or CFG.CLEARANCE_PROBE
			local score = clear + dir:Dot(toGoal) * 4 + dir:Dot(desired) * 2
				+ dir:Dot(right) * routeSide * 2.5
			if not bestScore or score > bestScore then
				best, bestScore = dir, score
			end
		end
	end
	return best or desired
end

local function mostOpenDir(root)
	setFilter(nil)
	local o = root.Position + Vector3.new(0, 0.4, 0)
	local best, bestClear = nil, -1
	for i = 0, 7 do
		local ang = i * math.pi / 4
		local d = Vector3.new(math.cos(ang), 0, math.sin(ang))
		local h = workspace:Raycast(o, d * 12, rayParams)
		local c = (h and h.Distance or 12) + (math.random() - 0.5) * 0.4
		if c > bestClear then best, bestClear = d, c end
	end
	return best
end

local function computeMoveDir(root, goalPos, rmin, rmax, lowHP)
	local flat = (goalPos - root.Position) * XZ
	local dist = flat.Magnitude
	local toGoal = dist > 0.05 and flat.Unit or Vector3.zero
	local perp = Vector3.new(-toGoal.Z, 0, toGoal.X) * strafeSign
	local right = Vector3.new(-toGoal.Z, 0, toGoal.X)
	local now = tick()

	local pushIn, weave = 0.85, 0.5
	if lowHP then pushIn, weave = 0.5, 0.8 end

	local desired
	if dist > rmax then
		desired = toGoal * pushIn + perp * weave
	elseif dist < rmin then
		desired = -toGoal * 0.55 + perp * 0.7
	else
		desired = perp + toGoal * 0.1
	end
	desired = desired.Magnitude > 0.05 and desired.Unit or toGoal

	setFilter(nil)
	local origin = root.Position

	local function steepHit(dir, maxDist)
		local h = workspace:Raycast(origin + Vector3.new(0, 0.4, 0), dir * maxDist, rayParams)
		if h and h.Normal.Y < 0.55 then return h end
		return nil
	end

	local wall = steepHit(desired, CFG.WALL_DIST)
	if not wall then
		for _, a in { 25, -25 } do
			local c, s = math.cos(math.rad(a)), math.sin(math.rad(a))
			local d = Vector3.new(desired.X * c - desired.Z * s, 0, desired.X * s + desired.Z * c)
			if d.Magnitude > 0.05 then
				local h = steepHit(d.Unit, 3)
				if h then
					wall = h
					break
				end
			end
		end
	end
	if wall then

		if not blockedNow then
			blockedNow = true
			if math.random() < 0.75 then
				routeSide = math.random() < 0.5 and 1 or -1
			end
		end
		desired = wallSteer(root, desired, toGoal, right)

		local verify = steepHit(desired, 3.5)
		if verify then
			local esc = mostOpenDir(root)
			if esc then desired = esc end
		end
	else
		blockedNow = false

		local knee = workspace:Raycast(origin - Vector3.new(0, 1.4, 0), desired * CFG.WALL_DIST, rayParams)
		if knee and knee.Normal.Y < 0.55 then
			gameCall(Mechanics.Jump, Mechanics)
		end
	end

	desired = floorSafeDir(root.Position, desired)

	if #hazards > 0 and toGoal.Magnitude > 0.05 then
		local hazPush, hazWeight = Vector3.zero, 0
		local rerouted = false
		for _, hz in ipairs(hazards) do
			if hz.pos then
				local info = KIND_INFO[hz.kind] or KIND_INFO.generic
				local R = (hz.radius or info.radius) + (hz.spread or 0)
					+ info.margin + (lowHP and 2.5 or 0)
				local flat2 = (root.Position - hz.pos) * XZ
				local d = flat2.Magnitude
				if d < R then

					local away = d > 0.05 and flat2.Unit
						or Vector3.new(-toGoal.Z, 0, toGoal.X) * routeSide
					local w = (1 - d / R)
					w = w * w + 0.2
					if info.severity == "high" then w = w * 2.2 end
					hazPush += away * w
					hazWeight = math.max(hazWeight, w)
				elseif now >= rerouteCooldown and d < R + 30 then

					local toH = (hz.pos - root.Position) * XZ
					local dH = toH.Magnitude
					if dH > 0.05 then
						local dirH = toH.Unit
						local along = dirH:Dot(toGoal)
						local perpD = dH * math.abs(dirH.X * toGoal.Z - dirH.Z * toGoal.X)
						if along > 0.55 and perpD < R then

							rerouted = true
							local swing = info.severity == "high" and 1.4 or 0.55
							local side = Vector3.new(-toGoal.Z, 0, toGoal.X) * routeSide
							local nd = toGoal + side * swing
							if nd.Magnitude > 0.05 then
								desired = nd.Unit
							end
							break
						end
					end
				end
			end
		end
		if rerouted then
			rerouteCooldown = now + 2
			strafeSign = routeSide
		end
		if hazWeight > 0 then
			local blended = desired + hazPush.Unit * math.min(hazWeight * 1.5, 3)
			if blended.Magnitude > 0.05 then
				desired = blended.Unit
			end
		end
	end

	return desired
end

local isAiming = false
local firingHeld = false
local lastShotAt = 0
local lastReloadAt = 0
local mode = "primary"
local prevElims = nil
local nextQuickMelee = 0
local nextQuickUtility = 0
local nextThrowAt = tick() + 20
local calmSince = nil
local throwActivity = nil

local aimingSince = 0

local function setAiming(on)
	if on == isAiming then return end
	isAiming = on
	if on then aimingSince = tick() end
	gameCall(Mechanics.EquippedItemInput, Mechanics, on and "StartAiming" or "FinishAiming")
end

local function stopFiring()
	if firingHeld then
		firingHeld = false
		gameCall(Mechanics.EquippedItemInput, Mechanics, "FinishShooting")
	end
end

local nextSwitchAt = 0
local swappedToSecondaryAt = 0
local secondaryBlockedUntil = 0
local reloadState = nil
local counterKind = nil
local counterUntil = nil

local function switchTo(slot)
	local t = tick()
	if t < nextSwitchAt then return false end
	nextSwitchAt = t + 1.2
	stopFiring()
	setAiming(false)
	gameCall(Mechanics.LocalFighter.EquipItem, Mechanics.LocalFighter, slot)
	return true
end

local function solveThrow(item, dist)
	local info = item.Info
	local fmin = info.ThrowForceMin or 30
	local fmax = info.ThrowForceMax or 120
	local tmax = info.ThrowMaxChargeTime or 1
	local g = workspace.Gravity * 0.5 * (info.ThrowGravity or 1)
	local theta = dist < 35 and math.rad(32) or math.rad(45)
	local v = math.sqrt(math.max(dist * g / math.sin(2 * theta), 1))
	if v > fmax * 1.05 then return nil, theta end
	local frac = math.clamp((v - fmin) / math.max(fmax - fmin, 1), 0.06, 1)
	local charge = frac * tmax
	if info.CanCook and info.DetonateDelay then
		charge = math.min(charge, info.DetonateDelay - 0.25)
	end
	return math.max(charge, 0.08), theta
end

local function beginThrow(item, target)
	local charge, theta
	if weaponProfile(item).throwable == "pop" then
		charge, theta = 0.15, math.rad(70)
	else
		charge, theta = solveThrow(item, target.dist)
		if not charge then return false end
	end
	throwActivity = { phase = "equip", until_ = tick() + 0.45, startedAt = tick(),
		charge = charge, theta = theta, item = item }
	STATUS.mode = "utility"
	nextSwitchAt = 0
	switchTo(4)
	return true
end

local function stepThrow(target, now, dt)
	local t = throwActivity
	if not t then return end

	if t.phase ~= "recover" then

		local rushed = tick() < underFireUntil
			or (target and target.visible and target.dist < 30)
		if (not target or not target.root.Parent) or rushed then
			if t.phase == "charge" then
				firingHeld = false
				gameCall(Mechanics.EquippedItemInput, Mechanics, "FinishShooting")
			end
			throwActivity = nil
			STATUS.mode = mode
			nextSwitchAt = 0
			switchTo(mode == "primary" and 1 or 2)
			return
		end
	end

	if t.phase == "equip" then
		if now >= t.until_ then
			local f = Mechanics.LocalFighter
			if f and f.EquippedItem == t.item then

				if t.item._is_throwing then
					t.phase = "charge"
					t.until_ = tick() + t.charge
					firingHeld = true
				elseif now > t.startedAt + 2.5 then

					throwActivity = nil
					STATUS.mode = mode
					nextSwitchAt = 0
					switchTo(mode == "primary" and 1 or 2)
				else
					gameCall(Mechanics.EquippedItemInput, Mechanics, "StartShooting")
				end
			else
				throwActivity = nil
				STATUS.mode = mode
				switchTo(mode == "primary" and 1 or 2)
			end
		end
	elseif t.phase == "charge" then

		if target and target.root.Parent then
			local camPos = workspace.CurrentCamera.CFrame.Position
			local flat = (target.lastKnown - camPos) * Vector3.new(1, 0, 1)
			local yaw = flat.Magnitude > 0.05 and math.atan2(-flat.Unit.X, -flat.Unit.Z) or CameraController.Rotation.Y
			local cur = CameraController.Rotation
			local k = math.clamp(dt * 10, 0, 1)
			CameraController:SetRotation(Vector2.new(
				cur.X + (t.theta - cur.X) * k,
				cur.Y + wrapAngle(yaw - cur.Y) * k
			))
		end
		if not t.item._is_throwing then

			t.until_ = tick() + t.charge
			gameCall(Mechanics.EquippedItemInput, Mechanics, "StartShooting")
		elseif now >= t.until_ then
			firingHeld = false
			gameCall(Mechanics.EquippedItemInput, Mechanics, "FinishShooting")
			t.phase = "recover"
			t.until_ = now + 0.35
		end
	elseif t.phase == "recover" then
		if now >= t.until_ then
			throwActivity = nil
			STATUS.mode = mode
			nextSwitchAt = 0
			switchTo(mode == "primary" and 1 or 2)
			nextThrowAt = tick() + CFG.THROW_COOLDOWN_MIN
				+ math.random() * (CFG.THROW_COOLDOWN_MAX - CFG.THROW_COOLDOWN_MIN)
		end
	end
end

local function combatStep(dt, now, lowHP)
	local f = Mechanics.LocalFighter
	if not f then return end
	local item = f.EquippedItem

	local okD, duel = pcall(function() return DuelController:GetDuel(LP) end)
	local dl = okD and duel and duel.LocalDueler
	local elims = dl and dl.Data and dl.Data.Eliminations or nil
	if elims then
		STATUS.kills = elims
		if prevElims and elims > prevElims and mode ~= "primary" then
			mode = "primary"
			switchTo(1)
		end
		prevElims = elims
	end

	if now >= nextPersonaRoll then
		nextPersonaRoll = now + 8 + math.random() * 6
		persona.skill = ACTIVE_PROFILE.skill * (0.97 + math.random() * 0.06)
	end

	if throwActivity then
		stepThrow(currentTarget, now, dt)
		return
	end

	if not item then
		f:EquipItem(1)
		return
	end

	if mode ~= "utility" and weaponStyle(item) == "throw" and not throwActivity then
		nextSwitchAt = 0
		switchTo(mode == "primary" and 1 or 2)
		return
	end
	local style = weaponStyle(item)
	STATUS.weapon = item.Name .. " (" .. style .. ")"
	local rmin, rmax = engageRange(item)

	local okA, ammo = pcall(item.Get, item, "Ammo")
	ammo = okA and ammo or nil

	local eqItem = f.EquippedItem
	if eqItem and type(eqItem._reload_cooldown) == "number"
		and eqItem._reload_cooldown > now and not reloadState then
		reloadState = { item = eqItem, startedAt = now }
	end
	if reloadState then
		if f.EquippedItem ~= reloadState.item then
			reloadState = nil
		else
			local okR, ammoR = pcall(reloadState.item.Get, reloadState.item, "Ammo")
			local maxOk, maxAmmo = pcall(function() return reloadState.item.Info.MaxAmmo end)
			local segmented = maxOk and reloadState.item.Info
				and reloadState.item.Info.ReloadType == "Segmented"
			local magIn = okR and ammoR and (
				(not segmented and ammoR > 0)
				or (segmented and maxOk and ammoR >= (maxAmmo or 1)))
			if magIn then

				reloadState = nil
				local backSlot = (mode == "primary") and 1 or 2
				nextSwitchAt = 0
				pcall(f.EquipItem, f, 3)
				task.delay(0.1, function()
					if running() then
						local lf = Mechanics.LocalFighter
						if lf then
							pcall(lf.EquipItem, lf, backSlot)
						end
					end
				end)
			elseif now - reloadState.startedAt > 5 then
				reloadState = nil
			end
		end
	end

	local tgtItem = currentTarget and currentTarget.visible and currentTarget.fighter.EquippedItem
	local eIsShield = tgtItem and tgtItem.Name == "Riot Shield"
	local eIsKatana = tgtItem and tgtItem.Info and tgtItem.Info.DeflectDuration ~= nil
	local secItem = f.Items and f.Items[2]
	local secOk = secItem ~= nil
	local wantCounter = (eIsShield or eIsKatana) and secOk

	if wantCounter and mode ~= "counter" and now >= secondaryBlockedUntil
		and not throwActivity then
		nextSwitchAt = 0
		if switchTo(2) then
			mode = "counter"
			counterKind = eIsShield and "shield" or "katana"
			counterUntil = eIsKatana and (now + 1.5) or nil
			swappedToSecondaryAt = now
		end
	elseif mode == "counter" then
		local done = ammo == 0 or not currentTarget
			or (not currentTarget.visible and now - swappedToSecondaryAt > 2)
		if counterKind == "katana" and counterUntil and now >= counterUntil then
			done = true
		end
		if counterKind == "shield" and not eIsShield then
			done = true
		end
		if done then
			nextSwitchAt = 0
			if switchTo(1) then
				mode = "primary"
				secondaryBlockedUntil = now + 1.5
				lastReloadAt = 0
			end
			return
		end
	end

	if mode == "primary" then
		if ammo == 0 and now - lastReloadAt > 1 then
			local secUsable = false
			if secItem then
				local okS, secAmmo = pcall(secItem.Get, secItem, "Ammo")
				secUsable = (not okS) or ((secAmmo or 0) > 0)
			end

			if secUsable and now >= secondaryBlockedUntil
				and currentTarget and currentTarget.visible then
				if switchTo(2) then
					mode = "secondary"
					swappedToSecondaryAt = now
				end
				return
			end
			lastReloadAt = now
			gameCall(Mechanics.EquippedItemInput, Mechanics, "StartReloading")

		elseif ammo ~= nil and now - lastReloadAt > 2.0 then

			local reloading = eqItem and type(eqItem._reload_cooldown) == "number"
				and eqItem._reload_cooldown > now
			local calm = now >= underFireUntil
				and not (currentTarget and currentTarget.visible)
				and (not currentTarget or now - currentTarget.lastSeen > 3)
			if calm and not reloading then
				local maxOk, maxAmmo = pcall(function() return item.Info.MaxAmmo end)
				if maxOk and maxAmmo and ammo <= maxAmmo * 0.5 then
					lastReloadAt = now
					gameCall(Mechanics.EquippedItemInput, Mechanics, "StartReloading")
				end
			end
		end
	elseif mode == "secondary" then
		local secDry = ammo == 0
		local calm = (not currentTarget or not currentTarget.visible)
			and now - (currentTarget and currentTarget.lastSeen or 0) > 1.5
		local spentEnough = now - swappedToSecondaryAt > 2.5
		if secDry or (calm and spentEnough) or (f.Items and not f.Items[2]) then
			if switchTo(1) then
				mode = "primary"

				secondaryBlockedUntil = now + 3
				lastReloadAt = 0
			end
			return
		end
	end

	local target = currentTarget
	if not target or not target.root.Parent then
		stopFiring()
		setAiming(false)
		return
	end

	local utilItem = f.Items and f.Items[4]
	if utilItem and utilItem.Info and not utilItem.Info.ThrowMaxChargeTime
		and now >= nextQuickUtility then
		local hpOk, hp = pcall(f.GetHealth, f)
		local maxOk, maxHp = pcall(f.GetMaxHealth, f)
		if hpOk and maxOk and hp and maxHp and hp < maxHp - 5 then
			nextQuickUtility = now + 2

			pcall(f.QuickAttackDown, f, "Melee")
			task.delay(0.15, function()
				if running() then
					local lf = Mechanics.LocalFighter
					if lf then pcall(lf.QuickAttackUp, lf, "Melee") end
				end
			end)
		end
	end

	local camCF = workspace.CurrentCamera.CFrame
	local camPos = camCF.Position

	local situationCalm = tick() >= underFireUntil
		and not (target.visible and target.dist <= rmax + 25)
	if situationCalm then
		if not calmSince then calmSince = now end
	else
		calmSince = nil
	end
	if style ~= "throw" and now >= nextThrowAt and calmSince
		and now - calmSince >= CFG.CALM_TIME_FOR_THROW then
		local util = f.Items and f.Items[4]
		if util and weaponProfile(util).throwable then
			local okU, utilAmmo = pcall(util.Get, util, "Ammo")
			if (not okU) or (utilAmmo == nil) or utilAmmo > 0 then
				if beginThrow(util, target) then return end
			end
		end
		nextThrowAt = now + 6
	end

	if target.visible then

		local wProf = weaponProfile(item)
		local lockIn = (mode == "secondary" or mode == "counter")

		local leadMul = wProf.lead or (item.Info.IsRaycast == false and 2 or 1)
		local aimPos = (target.aimPt or aimPointFor(item, target))
			+ (target.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1))
				* math.clamp(target.dist / 900 * leadMul, 0, 0.6)
		local dir = aimPos - camPos

		local panYaw = math.sin(now * 0.55 + persona.p1 * 0.37) * 0.014
		local panPitch = math.sin(now * 0.38 + persona.p2 * 0.41) * 0.007
		local skill = persona.skill * (lockIn and 1.4 or 1) * (wProf.aimBoost or 1)
		local wobble = persona.wobbleAmp * (lockIn and 0.4 or 1)

		local ramp = math.clamp(0.45 + (now - persona.reactUntil) / 0.4, 0.45, 1)
		local t = math.clamp(dt * CFG.AIM_SPEED * skill * ramp, 0, 1)
		local wobY = math.sin(now * persona.f1 + persona.p1) * wobble
		local wobP = math.sin(now * persona.f2 + persona.p2) * wobble * 0.7
		local yawT = CameraController.Rotation.Y
		local pitchT = CameraController.Rotation.X
		if dir.Magnitude > 0.05 then
			dir = dir.Unit
			yawT = math.atan2(-dir.X, -dir.Z) + wobY + panYaw
			pitchT = math.asin(math.clamp(dir.Y, -1, 1)) + wobP + panPitch
		end
		local cur = CameraController.Rotation
		CameraController:SetRotation(Vector2.new(
			cur.X + wrapAngle(pitchT - cur.X) * t,
			cur.Y + wrapAngle(yawT - cur.Y) * t
		))

		local p = wProf
		local wantAim
		if p.alwaysAim then
			wantAim = true
		elseif p.mostlyAim then
			wantAim = target.dist >= 12
		else
			wantAim = target.dist >= 28 and target.dist <= rmax * 1.1
				and (target.adsRoll ~= false)
		end
		setAiming(wantAim)

		if domeFight and not domeInside then
			stopFiring()
			return
		end

		local aimDir = (aimPos - camPos)
		local angle = aimDir.Magnitude > 0.05
			and math.acos(math.clamp(camCF.LookVector:Dot(aimDir.Unit), -1, 1))
			or 0
		local inRange = target.dist <= CFG.MAX_ENGAGE
		local reacted = now >= persona.reactUntil

		local eItem = target.fighter.EquippedItem
		local deflectCapable = eItem and eItem.Info and eItem.Info.DeflectDuration ~= nil
		local penetratesNow = (item.Name == "Spray") or (wProf.penetrates == true)
		if deflectCapable and not penetratesNow then
			local okF, fov = pcall(eItem.Get, eItem, "FOVOffset")
			if okF and fov == 5 then
				target.katanaShootUntil = nil
				stopFiring()
				return
			end
			if not target.katanaShootUntil then
				target.katanaHoldUntil = now + 2.5
				target.katanaShootUntil = target.katanaHoldUntil + 4
			end
			if now < target.katanaHoldUntil then
				stopFiring()
				return
			end
		else
			target.katanaShootUntil = nil
		end

		if wProf.scopeTime and (not isAiming or now - aimingSince < wProf.scopeTime) then
			stopFiring()
			return
		end

		setFilter(target.model)
		local lane = workspace:Raycast(camPos, aimPos - camPos, rayParams)
		local laneClear = (not lane) or ((aimPos - lane.Position).Magnitude < 1.5)
		if not laneClear then
			stopFiring()
			return
		end

		local domeBrawl = domeFight and domeInside
		if style ~= "throw" and now >= nextQuickMelee
			and (target.dist < 14 or (domeBrawl and target.dist < CFG.DOME_MELEE_DIST))
			and (not lowHP or math.random() < 0.4 or domeBrawl) then
			nextQuickMelee = domeBrawl
				and now + CFG.DOME_MELEE_CD_MIN
					+ math.random() * (CFG.DOME_MELEE_CD_MAX - CFG.DOME_MELEE_CD_MIN)
				or now + 6 + math.random() * 6
			pcall(f.QuickAttackDown, f, "Melee")
			task.delay(0.12, function()
				if running() then
					local lf = Mechanics.LocalFighter
					if lf then pcall(lf.QuickAttackUp, lf, "Melee") end
				end
			end)
		end

		if style == "auto" then

			if inRange and reacted and angle < CFG.AIM_CONE_AUTO then
				if not firingHeld then
					firingHeld = true
					STATUS.shots += 1
				end
				if now >= lastShotAt + CFG.SHOOT_INTERVAL then
					lastShotAt = now
					gameCall(Mechanics.EquippedItemInput, Mechanics, "StartShooting")
				end
			elseif (not inRange) or angle > CFG.AIM_CONE_AUTO_OFF then
				stopFiring()
			end
		elseif style == "semi" then

			local cone = lockIn and 0.07 or CFG.AIM_CONE_SEMI
			if inRange and reacted and angle < cone
				and now >= lastShotAt + 0.06 then
				lastShotAt = now
				STATUS.shots += 1
				gameCall(Mechanics.EquippedItemInput, Mechanics, "StartShooting")
				task.delay(0.03, function()
					if running() then
						local cur = Mechanics.LocalFighter and Mechanics.LocalFighter.EquippedItem
						if cur == item then
							gameCall(Mechanics.EquippedItemInput, Mechanics, "FinishShooting")
						end
					end
				end)
			end
		end
	else

		stopFiring()
		if not weaponProfile(item).alwaysAim then
			setAiming(false)
		end
		setFilter(target.model)
		local toLK = target.lastKnown - camPos
		local hit = workspace:Raycast(camPos, toLK, rayParams)
		local aimPt
		if hit then
			local beyond = target.lastKnown - hit.Position
			local push = beyond.Magnitude > 0.05 and beyond.Unit or (-toLK.Unit)
			aimPt = hit.Position + push * 1.0
		else
			aimPt = target.lastKnown
		end
		local dir = aimPt - camPos
		if dir.Magnitude > 0.05 then
			dir = dir.Unit
			local cur = CameraController.Rotation
			local t = math.clamp(dt * CFG.AIM_SPEED * 0.75, 0, 1)
			CameraController:SetRotation(Vector2.new(
				cur.X + wrapAngle(math.asin(math.clamp(dir.Y, -1, 1)) - cur.X) * t,
				cur.Y + wrapAngle(math.atan2(-dir.X, -dir.Z) - cur.Y) * t
			))
		end
	end
end

STATUS.state = "running"
local wasReady = false
local nextRespawnTry = 0
local nextIdleAt = 0
local ownsKeys = false
local lobbyGoal, nextLobbyGoalAt, lobbyPauseUntil = nil, 0, 0
local lobbyPath, lobbyWaypointIdx = nil, 1
local lastShotsSeen, lastShotSayAt = STATUS.shots, 0
local lastLobbyPos, lastLobbyMoveAt = nil, 0

local conn
conn = RunService.RenderStepped:Connect(function(dt)

	if _G.SIRANGEL_TOKEN ~= TOKEN then
		conn:Disconnect()
		connHaz:Disconnect()
		connDome:Disconnect()
		if ownsKeys then giveBackKeys() end
		stopFiring()
		setAiming(false)
		STATUS.state = "stopped"
		say("idle", "shut down")
		return
	end

	if _G.SIRANGEL_STOP then
		if ownsKeys then giveBackKeys(); ownsKeys = false end
		stopFiring()
		setAiming(false)
		STATUS.state = "paused"
		say("idle", "paused")
		return
	end

	local f = Mechanics.LocalFighter
	local root = f and rootPart(f)
	local now = tick()

	if _G.SIRANGEL_MODE == "Random" and now >= nextRandomModeAt then
		applyModeProfile(pickRandomMode())
		nextRandomModeAt = now + 60
	end

	local hum = root and root.Parent and root.Parent:FindFirstChildOfClass("Humanoid")
	local watching = isSpectatingOther()
	local ready = f and root and f:IsAlive() and hum and hum.Health > 0 and not watching
	if not ready then
		if wasReady then
			wasReady = false
			if ownsKeys then giveBackKeys(); ownsKeys = false end
			stopFiring()
			setAiming(false)
			throwActivity = nil
			mode = "primary"
			counterKind, counterUntil = nil, nil
			reloadState = nil
			domeFight, domeInside = false, false
			escapeDir, escapeUntil = nil, 0
		end
		if now >= nextRespawnTry then
			nextRespawnTry = now + 0.5
			local okD, duel = pcall(function() return DuelController:GetDuel(LP) end)
			local btns = okD and duel and duel.DuelInterface and duel.DuelInterface.Buttons
			if btns and btns.IsRespawnNowVisible and btns:IsRespawnNowVisible() then
				btns:RespawnNowRequest()
				STATUS.state = "respawning"
			else
				STATUS.state = "waiting to spawn"
			end
		end
		STATUS.target = "-"
		STATUS.visible = "-"
		currentTarget = nil
		return
	end
	wasReady = true

	if lastHealth and hum.Health < lastHealth - 1 then
		underFireUntil = now + 2.5
		nextScanAt = 0
	end
	lastHealth = hum.Health

	updateTarget()
	updateHotZone(now, root.Position)
	updatePickups(now)
	updateHazards(now, root.Position)
	pruneCarcasses(now)
	updateProjectileHazards(now, dt)
	updateDomes(now, root.Position)
	STATUS.target = currentTarget and currentTarget.model.Name or "-"
	STATUS.visible = currentTarget and tostring(currentTarget.visible) or "-"
	STATUS.hazards = #hazards

	local maxOkH, maxHp = pcall(f.GetMaxHealth, f)
	local lowHP = false
	if maxOkH and maxHp and maxHp > 0 then
		lowHP = (hum.Health / maxHp) < CFG.LOW_HP_FRAC
	end
	STATUS.lowhp = lowHP and "yes" or "-"

	local item = f.EquippedItem
	local rmin, rmax = engageRange(item)
	local goalPos = nil
	local enemyCharging = false
	if currentTarget then
		goalPos = currentTarget.visible and currentTarget.root.Position or currentTarget.lastKnown

		local arrivedLost = not currentTarget.visible
			and (root.Position - currentTarget.lastKnown).Magnitude < 6

		local te = currentTarget.fighter.EquippedItem
		enemyCharging = currentTarget.visible and te ~= nil and te._is_throwing ~= nil
		if arrivedLost then
			abandonChase(currentTarget.fighter)
		end
	end

	local pickupGoal, pickupKind = nil, nil
	local needAmmo = item and item.Info and item.Info.MaxAmmo ~= nil
	local okPa, curAmmo = item and pcall(item.Get, item, "Ammo")
	needAmmo = needAmmo and okPa and curAmmo ~= nil and curAmmo <= 2
	local needHealth = hum.Health <= (lowHP and 70 or 40)
	if (needAmmo or needHealth)
		and not domeFight
		and (not currentTarget or not currentTarget.visible
			or currentTarget.dist > (lowHP and 40 or 30)) then
		local wanted = needAmmo and "ammo" or "health"
		local best, bestD = nil, (lowHP and 55 or 45)
		for _, pk in pickups do
			if pk.part.Parent and pk.kind == wanted then
				local d = (pk.part.Position - root.Position).Magnitude
				if d < bestD then
					best, bestD = pk, d
				end
			end
		end
		if best then
			pickupGoal = best.part.Position
			pickupKind = wanted
		end
	end

	local moveRmin, moveRmax = rmin, rmax
	if enemyCharging then
		moveRmin = math.max(moveRmin, CFG.THROWER_KEEP_RANGE)
		moveRmax = math.max(moveRmax, moveRmin + 8)
	end

	domeFight = false
	domeInside = false
	if currentTarget and currentTarget.root.Parent then
		local dome = domeFor(currentTarget.root.Position)
		if dome then
			domeFight = true
			domeInside = domeContains(dome, root.Position)
			goalPos = currentTarget.root.Position
			moveRmin, moveRmax = 1.5, (domeInside and 10 or 4)
			if now - domeAnnounced > 2 then
				domeAnnounced = now
end
		end
	end
	STATUS.dome = domeFight and (domeInside and "inside" or "outside") or "none"

	local inMatch = teamCache.inMatch
	local controlling = inMatch or ready
	local manualLobby = false
	local moveDir = Vector3.zero
	if not controlling then

		if ownsKeys then giveBackKeys(); ownsKeys = false end
	elseif not inMatch then

		if userHoldingMove() then
			manualLobby = true
			if ownsKeys then giveBackKeys(); ownsKeys = false end
			lobbyGoal = nil
			lobbyPath = nil
			lobbyWaypointIdx = 1
			nextLobbyGoalAt = math.max(nextLobbyGoalAt, now + 1.2)
			moveDir = Vector3.zero
		else
			setFilter(nil)
			local origin = root.Position + Vector3.new(0, 1.0, 0)
			local originLow = root.Position + Vector3.new(0, 0.25, 0)
			local function wallHit(dir, dist)
				local h = workspace:Raycast(origin, dir * dist, rayParams)
				if h and h.Normal.Y < 0.55 then return h end
				local h2 = workspace:Raycast(originLow, dir * math.max(2, dist - 2), rayParams)
				if h2 and h2.Normal.Y < 0.55 then return h2 end
				return nil
			end
			local function clearDist(dir)
				local h = wallHit(dir, 20)
				return h and h.Distance or 20
			end
			local curDir = (moveDir * XZ)
			curDir = curDir.Magnitude > 0.1 and curDir.Unit or (root.CFrame.LookVector * XZ)
			curDir = curDir.Magnitude > 0.1 and curDir.Unit or Vector3.new(1,0,0)

			local function projectOpen(dir)
				if dir.Magnitude < 0.1 then return dir end
				local d = dir.Unit
				if clearDist(d) >= 6 then return d end
				local bestDir, bestScore = d, clearDist(d)
				for i = 1, 32 do
					local a = ((i - 1) / 32) * math.pi * 2
					local cand = Vector3.new(math.cos(a), 0, math.sin(a))
					local c = clearDist(cand)
					local score = c + cand:Dot(d) * 3
					if c > 4.5 and score > bestScore then bestScore = score; bestDir = cand end
				end
				return bestDir
			end

			local nearestHit, nearestDist, nearestDir = nil, 99, nil
			for i = 1, 24 do
				local a = ((i - 1) / 24) * math.pi * 2
				local d = Vector3.new(math.cos(a), 0, math.sin(a))
				local h = wallHit(d, 5)
				if h and h.Distance < nearestDist then nearestDist = h.Distance; nearestHit = h; nearestDir = d end
			end

			if nearestHit and nearestDist < 3.0 then

				local bestDir, bestScore = nil, -math.huge
				for i = 1, 32 do
					local a = ((i - 1) / 32) * math.pi * 2
					local d = Vector3.new(math.cos(a), 0, math.sin(a))
					local c = clearDist(d)
					if c > bestScore then bestScore = c; bestDir = d end
				end
				bestDir = (bestDir and bestScore > 3.0) and bestDir or Vector3.new(1,0,0)
				bestDir = projectOpen(bestDir)
				moveDir = bestDir
				lobbyGoal = root.Position + bestDir * math.clamp(bestScore - 2, 4, 10)
				nextLobbyGoalAt = now + 0.5
				_G.SIRANGEL_DEBUG.wallEscape = true
			else
				_G.SIRANGEL_DEBUG.wallEscape = false
				local needNew = (not lobbyGoal) or now >= nextLobbyGoalAt
				if lobbyGoal then
					local toGoal = (lobbyGoal - root.Position) * XZ
					if toGoal.Magnitude < 3.5 then needNew = true end
					if not needNew and toGoal.Magnitude > 0.1 and clearDist(toGoal.Unit) < 4.5 then needNew = true end
				end
				if clearDist(curDir) < 4.0 then needNew = true end

				if needNew then
					nextLobbyGoalAt = now + 1.0 + math.random() * 1.2
					local bestDir, bestScore = nil, -math.huge
					for i = 1, 32 do
						local a = ((i - 1) / 32) * math.pi * 2
						local d = Vector3.new(math.cos(a), 0, math.sin(a))
						local c = clearDist(d)
						if c > 6 then
							local score = c * 2.0 + math.random() * 0.8
							if curDir then score = score + d:Dot(curDir) * 4.0 end
							if curDir and d:Dot(curDir) < -0.7 then score = score - 6 end
							if score > bestScore then bestScore = score; bestDir = d end
						end
					end
					if not bestDir then
						for i = 1, 32 do
							local a = ((i - 1) / 32) * math.pi * 2
							local d = Vector3.new(math.cos(a), 0, math.sin(a))
							local c = clearDist(d)
							if c > bestScore then bestScore = c; bestDir = d end
						end
					end
					local cBest = bestDir and clearDist(bestDir) or 0
					if bestDir and cBest > 4 then
						lobbyGoal = root.Position + bestDir * math.clamp(cBest - 3, 5, 14)
					else
						lobbyGoal = nil
					end
				end

				if lobbyGoal then

					moveDir = computeMoveDir(root, lobbyGoal, 0, 1, false)
					local movedTo = (lobbyGoal - root.Position) * XZ
					if moveDir.Magnitude > 0.1 and clearDist(moveDir.Unit) < 3.0 then

						local bestDir, bestScore = nil, -math.huge
						for i = 1, 32 do
							local a = ((i - 1) / 32) * math.pi * 2
							local d = Vector3.new(math.cos(a), 0, math.sin(a))
							local c = clearDist(d)
							local score = c * 3 + d:Dot(curDir) * 1.5
							if c < 3.5 then score = score - 20 end
							if score > bestScore then bestScore = score; bestDir = d end
						end
						moveDir = (bestDir and clearDist(bestDir) > 3.5) and bestDir or Vector3.zero
						lobbyGoal = nil
						nextLobbyGoalAt = 0
					elseif movedTo.Magnitude < 3 then
						lobbyGoal = nil
						nextLobbyGoalAt = 0
					end
				else
					moveDir = Vector3.zero
				end
			end

			if moveDir.Magnitude > 0.1 then
				moveDir = projectOpen(moveDir)
				local md = moveDir.Unit
				if clearDist(md) < 2.8 then
					local bestDir, bestScore = nil, -math.huge
					for i = 1, 32 do
						local a = ((i - 1) / 32) * math.pi * 2
						local d = Vector3.new(math.cos(a), 0, math.sin(a))
						local c = clearDist(d)
						local score = c * 3 + d:Dot(md) * 0.5
						if c < 3 then score = score - 20 end
						if score > bestScore then bestScore = score; bestDir = d end
					end
					moveDir = (bestDir and clearDist(bestDir) > 3.5) and bestDir or Vector3.zero
					lobbyGoal = nil
					nextLobbyGoalAt = 0
				end
			end
		end
		_G.SIRANGEL_DEBUG.lobbyGoal = lobbyGoal and { lobbyGoal.X, lobbyGoal.Y, lobbyGoal.Z } or nil
		_G.SIRANGEL_DEBUG.worldMoveDir = { moveDir.X, moveDir.Y, moveDir.Z }
	elseif pickupGoal then
		moveDir = computeMoveDir(root, pickupGoal, 0, 1, lowHP)
	elseif currentTarget then
		moveDir = computeMoveDir(root, goalPos, moveRmin, moveRmax, lowHP)
	elseif hotZone then

		moveDir = computeMoveDir(root, hotZone, 0, 1, lowHP)
	elseif nearestEnemy then

		moveDir = computeMoveDir(root, nearestEnemy.pos, 0, 1, lowHP)
	else
		local look = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1)
		moveDir = look.Magnitude > 0.05 and look.Unit or Vector3.zero
	end

	if now < retreatUntil and retreatDir then
		moveDir = retreatDir
	elseif now < escapeUntil and escapeDir then
		moveDir = escapeDir
	end

	if inMatch then
		local hazEsc = hazardEscapeDir(root.Position)
		if hazEsc then
			moveDir = hazEsc
			hopAt = 0
			say("evade", "escaping hazard")
		end
	end

	if controlling and not inMatch and not manualLobby then
		setFilter(nil)
		local o2 = root.Position + Vector3.new(0,1,0)
		local nearest,nd,nn = nil,99,nil
		for i=1,16 do
			local a=((i-1)/16)*math.pi*2
			local d=Vector3.new(math.cos(a),0,math.sin(a))
			local h=workspace:Raycast(o2,d*3.5,rayParams)
			if h and h.Normal.Y < 0.55 and h.Distance < nd then nearest=h; nd=h.Distance; nn=d end
		end
		if nearest and nd < 2.4 then
			local away = Vector3.new(nearest.Normal.X,0,nearest.Normal.Z)
			if away.Magnitude < 0.1 then away = -nn end
			away = away.Magnitude>0.1 and away.Unit or Vector3.new(1,0,0)
			local best,bs = away,-999
			for i=1,24 do
				local a=((i-1)/24)*math.pi*2
				local d=Vector3.new(math.cos(a),0,math.sin(a))
				local h=workspace:Raycast(o2,d*10,rayParams)
				local c = (h and h.Normal.Y < 0.55) and h.Distance or 10
				local s = c*3 + d:Dot(away)*5
				if c < 2.5 then s = s - 20 end
				if s>bs then bs=s; best=d end
			end
			moveDir = best
			lobbyGoal = root.Position + best * 10
			nextLobbyGoalAt = now + 0.7
		end
	end

	local function forceOpenDir(from)
		setFilter(nil)
		local o = from + Vector3.new(0,1,0)
		local best, bc = Vector3.new(1,0,0), 0
		for i=1,32 do
			local a=((i-1)/32)*math.pi*2
			local d=Vector3.new(math.cos(a),0,math.sin(a))
			local h=workspace:Raycast(o,d*18,rayParams)
			local c=(h and h.Normal.Y < 0.55) and h.Distance or 18
			if c > bc then bc=c; best=d end
		end
		return best, bc
	end
	if controlling and not inMatch and not manualLobby then
		local nowT = tick()
		local posNow = root.Position
		local travelled = lastLobbyPos and ((posNow - lastLobbyPos) * XZ).Magnitude or 99
		if travelled < 1.2 and nowT - lastLobbyMoveAt > 1.2 then
			local bestD, bestC = forceOpenDir(posNow)
			moveDir = bestD
			lobbyGoal = posNow + bestD * math.clamp(bestC - 2, 5, 14)
			nextLobbyGoalAt = nowT + 0.3
			_G.SIRANGEL_DEBUG.unstick = true
		else
			_G.SIRANGEL_DEBUG.unstick = false
		end
		if travelled >= 1.2 then
			lastLobbyPos = posNow
			lastLobbyMoveAt = nowT
		end
	end

	if controlling and not manualLobby then
		moveDir = floorSafeDir(root.Position, moveDir)
		applyMove(moveDir)
		ownsKeys = true
	else
		if ownsKeys then
			if inMatch then giveBackKeys() else releaseKeys() end
			ownsKeys = false
		end
		pcall(function()
			local hum2 = root and root.Parent and root.Parent:FindFirstChildOfClass("Humanoid")
			if hum2 and not inMatch then hum2:Move(Vector3.zero, false) end
		end)
	end



	if controlling and not manualLobby and moveDir.Magnitude > 0.5
		and not Mechanics.IsSliding and not Mechanics.IsSprinting then
		gameCall(Mechanics.SetSprinting, Mechanics, true)
	end

	if not currentTarget and not throwActivity and moveDir.Magnitude > 0.3 then
		local yawT = math.atan2(-moveDir.X, -moveDir.Z)
		local cur = CameraController.Rotation
		local k = math.clamp(dt * 3, 0, 1)
		CameraController:SetRotation(Vector2.new(
			cur.X + (math.rad(-6) - cur.X) * k,
			cur.Y + wrapAngle(yawT - cur.Y) * k
		))
	end

	local grounded = (hum and hum.FloorMaterial ~= Enum.Material.Air) or false

	local idle = grounded and not Mechanics.IsSliding
		and not currentTarget and not pickupGoal and not hotZone and not nearestEnemy
		and (inMatch or (hum and hum.MoveDirection.Magnitude < 0.1
			and now >= lobbyPauseUntil))
	if idle and now >= nextIdleAt then
		nextIdleAt = now + 7 + math.random() * 5
		local roll = math.random(1, 3)
		if roll == 1 and EmoteController then
			local emotes = { "Flex", "Take The L", "ROFL", "Facepalm", "Agree", "Think" }
			local name = emotes[math.random(1, #emotes)]
			gameCall(EmoteController.UseEmoteByName, EmoteController, name)
			say("idle", "emote " .. name)
		elseif roll == 2 then
			local item = f.EquippedItem
			local ammo, maxAmmo
			if item then
				if item.Info then maxAmmo = item.Info.MaxAmmo end
				local okA, value = pcall(item.Get, item, "Ammo")
				if okA then ammo = value end
			end
			if inMatch and item and maxAmmo and (ammo == nil or ammo < maxAmmo) then
				gameCall(Mechanics.EquippedItemInput, Mechanics, "StartReloading")
				say("idle", "reload")
			elseif inMatch then
				gameCall(Mechanics.Jump, Mechanics)
				say("idle", "jump")
			end
		elseif inMatch then
			gameCall(Mechanics.Jump, Mechanics)
			say("idle", "jump")
		end
	end

	if (inMatch or (not manualLobby)) and grounded and moveDir.Magnitude > 0.9 and not Mechanics.IsSliding and now >= nextSlideAt then
		local wantsSlide = inMatch and (ACTIVE_PROFILE.slideChance >= 1 or math.random() < ACTIVE_PROFILE.slideChance) or (math.random() < 0.75)
		if not wantsSlide then
			nextSlideAt = now + 0.45
		else
			setFilter(nil)
			local slideFloor = workspace:Raycast(root.Position + moveDir * 8, Vector3.new(0, -24, 0), rayParams)
			local slideWall = workspace:Raycast(root.Position + Vector3.new(0, 1, 0), moveDir * 7, rayParams)
			local wallBlocked = slideWall and slideWall.Normal.Y < 0.55 and slideWall.Distance < 5
			if slideFloor and (not wallBlocked) and not hazardNearPos(root.Position + moveDir * 8, 9) then
				gameCall(Mechanics.Slide, Mechanics)
				hopAt = now + CFG.SLIDE_HOP_DELAY
				nextSlideAt = now + (inMatch and (CFG.SLIDE_COOLDOWN * (0.8 + math.random() * 0.5)) or 0.55)
			else
				nextSlideAt = now + 0.6
			end
		end
	end
	if hopAt > 0 and now >= hopAt then
		hopAt = 0
		if Mechanics.IsSliding then
			gameCall(Mechanics.StopSliding, Mechanics, true)
			gameCall(Mechanics.Jump, Mechanics, nil, 1.25, true)
			say("mobility", "slide-jump")
		end
	end

	if Mechanics.IsSliding then
		setFilter(nil)
		local slideDir = root.CFrame.LookVector
		local wallAhead = workspace:Raycast(root.Position, slideDir * 3.5, rayParams)
		local gapAhead = not workspace:Raycast(root.Position + slideDir * 4.5, Vector3.new(0, -24, 0), rayParams)
		local hazAhead = hazardNearPos(root.Position + slideDir * 6, 7)
		if (wallAhead and wallAhead.Normal.Y < 0.55) or gapAhead or hazAhead then
			gameCall(Mechanics.StopSliding, Mechanics, true)
			gameCall(Mechanics.Jump, Mechanics, nil, 1.25, true)
			hopAt = 0
			say("mobility", "gap jump")
		end
	end

	if grounded then
		airJumped = false
		airStartAt = nil
	elseif not airStartAt then
		airStartAt = now
	end
	if controlling and not manualLobby and not grounded and not airJumped
		and airStartAt and now - airStartAt > 0.28 then
		airJumped = true
		gameCall(Mechanics.DoubleJumpRequest, Mechanics)
	end
	lastGrounded = grounded

	if now >= nextStuckAt then
		if stuckAnchor and moveDir.Magnitude > 0.9
			and (root.Position - stuckAnchor).Magnitude < CFG.STUCK_RADIUS then
			stuckStrikes += 1
			strafeSign = -strafeSign
			routeSide = math.random() < 0.5 and 1 or -1
			nextSlideAt = 0
			if not inMatch then

				lobbyGoal = nil
				lobbyPath = nil
				lobbyWaypointIdx = 1
				nextLobbyGoalAt = 0
				lobbyPauseUntil = now + 0.25
				escapeDir = nil
				escapeUntil = 0
				retreatDir = nil
				retreatUntil = 0
				say("unstuck", "repicking lobby path")
			else
				gameCall(Mechanics.Jump, Mechanics)
				say("unstuck", "unsticking wall")

				local esc = mostOpenDir(root)
				if esc then
					escapeDir = esc
					escapeUntil = now + 0.55
				end
				if stuckStrikes >= 2 then

					stuckStrikes = 0
					retreatDir = -moveDir
					retreatUntil = now + 1.0

					if currentTarget and not currentTarget.visible then
						abandonChase(currentTarget.fighter)
					end
				end
			end
		else
			stuckStrikes = 0
		end
		stuckAnchor = root.Position
		nextStuckAt = now + CFG.STUCK_PERIOD
	end
	if now >= nextStrafeFlip then
		local hold = CFG.STRAFE_MIN + math.random() * (CFG.STRAFE_MAX - CFG.STRAFE_MIN)
		if lowHP then hold = hold * 0.6 end
		nextStrafeFlip = now + hold
		if math.random() < 0.7 then strafeSign = -strafeSign end

		if math.random() < 0.15 and not blockedNow then
			routeSide = math.random() < 0.5 and 1 or -1
		end
	end

	combatStep(dt, now, lowHP)

	local reloadingNow = false
	do
		local eqi = f.EquippedItem
		if reloadState or (eqi and type(eqi._reload_cooldown) == "number"
			and eqi._reload_cooldown > now) then
			reloadingNow = true
		end
	end
	if STATUS.shots ~= lastShotsSeen then
		lastShotsSeen = STATUS.shots
		lastShotSayAt = now
	end

	if now - lastShotSayAt < 0.35 then
		say(mode == "counter" and "counter" or "engage", "shooting")
	elseif reloadingNow then
		say("reload", "reloading")
	elseif throwActivity then
		say("utility", "throwing utility")
	elseif hazEsc then
		say("evade", "escaping hazard")
	elseif now < retreatUntil or now < escapeUntil then
		say("unstuck", "unsticking wall")
	elseif domeFight and not domeInside then
		say("dome", "storming dome")
	elseif domeFight and domeInside then
		say("dome", "dome brawl")
	elseif pickupGoal then
		say("loot", "grabbing " .. tostring(pickupKind or "drop"))
	elseif Mechanics.IsSliding then
		say("mobility", "sliding")
	elseif currentTarget and currentTarget.visible then
		say(mode == "counter" and "counter" or "engage",
			isAiming and "aiming" or "tracking target")
	elseif currentTarget then
		say("chase", "pushing last known")
	elseif lowHP then
		say("survive", "backing off")
	else
		say("roam", "roaming")
	end

	STATUS.state = throwActivity and "throwing"
		or (domeFight and (domeInside and "dome brawl" or "storming dome"))
		or (pickupGoal and "grabbing " .. pickupKind)
		or (Mechanics.IsSliding and "sliding")
		or ((not inMatch) and (manualLobby and "lobby (manual)" or (moveDir.Magnitude > 0.3 and "lobby roaming" or "lobby idle")))
		or (grounded and "fighting" or "airborne")
	STATUS.mode = throwActivity and "utility" or mode
end)

local function buildUI()
	local LIBRARY_URL = "https://raw.githubusercontent.com/14273l/Vergil-poopy/refs/heads/main/Library"
	local okLib, Library = pcall(function()
		local src
		local ok, res = pcall(function() return game:HttpGet(LIBRARY_URL) end)
		if ok and type(res) == "string" and #res > 100 then src = res end
		if not src then
			local req = (syn and syn.request) or (http and http.request) or http_request or request
			if type(req) == "function" then
				local ok2, r = pcall(req, { Url = LIBRARY_URL, Method = "GET" })
				if ok2 and type(r) == "table" then
					local body = r.Body or r.body
					if type(body) == "string" and #body > 100 then src = body end
				end
			end
		end
		if not src then return nil end
		local loader = loadstring or load
		if type(loader) ~= "function" then return nil end
		return loader(src, "VergilLibrary")()
	end)
	if not okLib or type(Library) ~= "table" then
		return
	end
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VIM = game:GetService("VirtualInputManager")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer


	local HttpService = game:GetService("HttpService")
	local CONFIG_FOLDER = "ssirangel_autogame"
	local CONFIG_FILE = CONFIG_FOLDER .. "/config.json"
	local AUTOLOAD_FILE = CONFIG_FOLDER .. "/autoload.json"
	local CONFIG_SINGLE = "ssirangel_autogame.json"

	local function executorFn(name)
		local ok, fn = pcall(function() return _G[name] end)
		if ok and type(fn) == "function" then return fn end
		local okEnv, env = pcall(function() return getfenv(0) end)
		if okEnv and type(env) == "table" and type(env[name]) == "function" then
			return env[name]
		end
		return nil
	end

	local writefile = executorFn("writefile")
	local readfile = executorFn("readfile")
	local makefolder = executorFn("makefolder")
	local configFileApi = type(readfile) == "function" or type(writefile) == "function"

	local function readJsonFile(path)
		if type(readfile) ~= "function" then return nil end
		local ok, raw = pcall(readfile, path)
		if not ok or type(raw) ~= "string" or raw == "" then return nil end
		local okDecode, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if okDecode and type(data) == "table" then return data end
		return nil
	end

	local function writeJsonFile(path, data)
		if type(writefile) ~= "function" then return false end
		local okEncode, encoded = pcall(function() return HttpService:JSONEncode(data) end)
		if not okEncode then return false end
		if type(makefolder) == "function" then pcall(makefolder, CONFIG_FOLDER) end
		local ok = pcall(writefile, path, encoded)
		return ok
	end

	local CONFIG = {}
	local AUTOLOAD = { autoLoad = true, silentLoad = false }
	local loadedConfig = readJsonFile(CONFIG_FILE)
	if type(loadedConfig) == "table" then CONFIG = loadedConfig end
	local loadedAuto = readJsonFile(AUTOLOAD_FILE)
	if type(loadedAuto) == "table" then AUTOLOAD = loadedAuto end
	if next(CONFIG) == nil then
		local bundled = readJsonFile(CONFIG_SINGLE)
		if type(bundled) == "table" then
			if type(bundled.config) == "table" then CONFIG = bundled.config else CONFIG = bundled end
			if type(bundled.autoload) == "table" then AUTOLOAD = bundled.autoload end
		end
	end
	if AUTOLOAD.autoLoad == nil then AUTOLOAD.autoLoad = true end
	if AUTOLOAD.silentLoad == nil then AUTOLOAD.silentLoad = false end

	local autoLoadConfig = AUTOLOAD.autoLoad ~= false
	local silentLoad = AUTOLOAD.silentLoad == true
	local applyConfig = autoLoadConfig
	local function cfgGet(key)
		if not applyConfig then return nil end
		return CONFIG[key]
	end
	local saveConfigNow, applyConfigFromFileNow


	local EXTRAS = {}
	do
		local DEVICE_OPTIONS = { "off", "computer", "mobile", "controller", "vr" }
		EXTRAS.options = DEVICE_OPTIONS
		local deviceMode = "off"
		local savedDevice = cfgGet("deviceSpoof")
		if type(savedDevice) == "string" then
			local low = string.lower(savedDevice)
			for _, opt in ipairs(DEVICE_OPTIONS) do
				if opt == low then deviceMode = low break end
			end
		end
		EXTRAS.mode = deviceMode

		local DEVICE_STATE = _G.SIRANGEL_DEVICE_STATE
		if type(DEVICE_STATE) ~= "table" or DEVICE_STATE.version ~= 1 then
			DEVICE_STATE = {
				version = 1,
				mode = "off",
				installed = false,
				attempted = false,
				note = "",
			}
			_G.SIRANGEL_DEVICE_STATE = DEVICE_STATE
		end
		EXTRAS.state = DEVICE_STATE


		local function installDeviceHook()
			if DEVICE_STATE.attempted then return end
			DEVICE_STATE.attempted = true
			local getMeta = getrawmetatable
			local getNamecall = getnamecallmethod or get_namecall_method
			if type(getMeta) ~= "function" then
				DEVICE_STATE.note = "getrawmetatable unavailable"
				return
			end
			local okMeta, mt = pcall(getMeta, game)
			if not okMeta or type(mt) ~= "table" then
				DEVICE_STATE.note = "game metatable unavailable"
				return
			end
			local oldIndex = rawget(mt, "__index")
			local oldNamecall = rawget(mt, "__namecall")
			if type(oldIndex) ~= "function" then
				DEVICE_STATE.note = "__index hook unavailable"
				return
			end
			local function wrap(fn)
				if type(newcclosure) == "function" then
					local ok, wrapped = pcall(newcclosure, fn)
					if ok and type(wrapped) == "function" then return wrapped end
				end
				return fn
			end
			local function spoofOn()
				local m = DEVICE_STATE.mode
				return m ~= "off" and not DEVICE_STATE.suspend
			end
			local function indexHook(self, key)
				if spoofOn() and self == UIS then
					local m = DEVICE_STATE.mode
					if m == "computer" then
						if key == "TouchEnabled" or key == "TouchscreenEnabled"
							or key == "GamepadEnabled" or key == "VREnabled" then
							return false
						end
						if key == "KeyboardEnabled" or key == "MouseEnabled" then
							return true
						end
					elseif m == "mobile" then
						if key == "TouchEnabled" or key == "TouchscreenEnabled"
							or key == "AccelerometerEnabled" or key == "GyroEnabled" then
							return true
						end
						if key == "KeyboardEnabled" or key == "MouseEnabled"
							or key == "GamepadEnabled" or key == "VREnabled" then
							return false
						end
					elseif m == "controller" then
						if key == "GamepadEnabled" then return true end
						if key == "TouchEnabled" or key == "TouchscreenEnabled"
							or key == "VREnabled" then
							return false
						end
					elseif m == "vr" then
						if key == "VREnabled" or key == "GamepadEnabled" then return true end
						if key == "TouchEnabled" or key == "TouchscreenEnabled" then
							return false
						end
					end
				end
				return oldIndex(self, key)
			end
			local guiService = game:GetService("GuiService")
			local function namecallHook(self, ...)
				if spoofOn() then
					local m = DEVICE_STATE.mode
					local method = nil
					if type(getNamecall) == "function" then
						local ok, value = pcall(getNamecall)
						if ok then method = value end
					end
					if self == UIS and method == "GetLastInputType" then
						if m == "mobile" then return Enum.UserInputType.Touch end
						if m == "controller" or m == "vr" then return Enum.UserInputType.Gamepad1 end
						if m == "computer" then return Enum.UserInputType.MouseMovement end
					elseif self == UIS and method == "GetKeysPressed" and m == "mobile" then
						return {}
					elseif self == guiService and method == "IsTenFootInterface" and m == "controller" then
						return true
					end
				end
				if type(oldNamecall) ~= "function" then return nil end
				return oldNamecall(self, ...)
			end
			if type(setreadonly) == "function" then pcall(setreadonly, mt, false) end
			local okIndex = pcall(function() mt.__index = wrap(indexHook) end)
			local okName = true
			if type(oldNamecall) == "function" then
				okName = pcall(function() mt.__namecall = wrap(namecallHook) end)
			end
			if type(setreadonly) == "function" then pcall(setreadonly, mt, true) end
			DEVICE_STATE.installed = okIndex and okName
			if not DEVICE_STATE.installed then
				DEVICE_STATE.note = "hook rejected by executor"
			end
		end
		EXTRAS.installHook = installDeviceHook


		local DEVICE_TO_CONSTANT = {
			computer = "Desktop",
			mobile = "Mobile",
			controller = "Console",
			vr = "VR",
		}
		local DEVICE_TO_CONTROLS = {
			computer = "MouseKeyboard",
			mobile = "Touch",
			controller = "Gamepad",
			vr = "VR",
		}
		local originalDevice = DEVICE_STATE.originalDevice
		local originalControls = DEVICE_STATE.originalControls
		local originalSetControls = DEVICE_STATE.originalSetControls
		local controlsController

		local function getConstants()
			local ok, mod = pcall(function()
				local modules = ReplicatedStorage:FindFirstChild("Modules")
				return modules and require(modules:FindFirstChild("CONSTANTS"))
			end)
			if ok and type(mod) == "table" then return mod end
			return nil
		end

		local function getControlsController()
			if controlsController then return controlsController end
			local ok, mod = pcall(function()
				local controllers = LP.PlayerScripts:FindFirstChild("Controllers")
				return controllers and require(controllers:FindFirstChild("ControlsController"))
			end)
			if ok and type(mod) == "table" then
				controlsController = mod
				if not originalControls then
					originalControls = mod.CurrentControls
					DEVICE_STATE.originalControls = originalControls
				end
				if type(mod.SetControls) == "function" then

					if not originalSetControls or mod.SetControls ~= DEVICE_STATE.wrapper then
						originalSetControls = mod.SetControls
						DEVICE_STATE.originalSetControls = originalSetControls
					end
					local wrapper = function(self, controls)
						if DEVICE_STATE.mode ~= "off" then
							local desired = DEVICE_TO_CONTROLS[DEVICE_STATE.mode]
							if desired then
								if self.CurrentControls ~= desired then
									self.CurrentControls = desired
									local okFire = pcall(function() self.ControlsChanged:Fire() end)
									if not okFire then
										pcall(function() self.ControlsChanged.Fire(self.ControlsChanged) end)
									end
								end
								return
							end
						end
						return originalSetControls(self, controls)
					end
					DEVICE_STATE.wrapper = wrapper
					mod.SetControls = wrapper
				end
			end
			return controlsController
		end

		local function detectRealDevice()
			local previous = DEVICE_STATE.suspend
			DEVICE_STATE.suspend = true
			local touch, keyboard, gamepad, vr = false, false, false, false
			pcall(function() touch = UIS.TouchEnabled end)
			pcall(function() keyboard = UIS.KeyboardEnabled end)
			pcall(function() gamepad = UIS.GamepadEnabled end)
			pcall(function() vr = UIS.VREnabled end)
			DEVICE_STATE.suspend = previous
			if vr then return "VR", "VR" end
			if touch and not keyboard then return "Touch", "Mobile" end
			if gamepad and not keyboard and not touch then return "Gamepad", "Console" end
			return "MouseKeyboard", "Desktop"
		end
		EXTRAS.detectRealDevice = detectRealDevice

		local CONTROL_SCHEME_SETTING = {
			["Mouse & Keyboard"] = "MouseKeyboard",
			["Touch Buttons"] = "Touch",
			Controller = "Gamepad",
		}


		local fighterController
		local originalFighterControls = DEVICE_STATE.originalFighterControls
		local originalFighterSet = DEVICE_STATE.originalFighterSet
		local function getLocalFighter()
			if not fighterController then
				pcall(function()
					local controllers = LP.PlayerScripts:FindFirstChild("Controllers")
					fighterController = controllers and require(controllers:FindFirstChild("FighterController"))
				end)
			end
			if fighterController and type(fighterController.GetFighter) == "function" then
				local ok, fighter = pcall(function() return fighterController:GetFighter(LP) end)
				if ok then return fighter end
			end
			return nil
		end

		local function fireControlRemote(control)

			local ok, rem = pcall(function()
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")
				remotes = remotes and remotes:FindFirstChild("Replication")
				remotes = remotes and remotes:FindFirstChild("Fighter")
				return remotes and remotes:FindFirstChild("SetControls")
			end)
			if ok and rem and rem:IsA("RemoteEvent") and type(control) == "string" then
				pcall(function() rem:FireServer(control) end)
			end
		end

		local function applyFighterControls(desired, restore)
			local fighter = getLocalFighter()
			if not fighter or type(fighter.Get) ~= "function" or type(fighter.Set) ~= "function" then return end
			if not originalFighterControls then
				local ok, cur = pcall(function() return fighter:Get("Controls") end)
				if ok and type(cur) == "string" then
					originalFighterControls = cur
					DEVICE_STATE.originalFighterControls = cur
				end
			end
			if type(fighter.Set) == "function" and (not originalFighterSet or fighter.Set ~= DEVICE_STATE.fighterSetWrapper) then

				if not originalFighterSet then
					originalFighterSet = fighter.Set
					DEVICE_STATE.originalFighterSet = originalFighterSet
				end
				local wrapper = function(self, key, value, ...)
					local iconMode = DEVICE_STATE.iconMode
					if iconMode ~= nil and iconMode ~= "off" and key == "Controls" then
						local want = DEVICE_TO_CONTROLS[iconMode]
						if want then value = want end
					end
					return originalFighterSet(self, key, value, ...)
				end
				DEVICE_STATE.fighterSetWrapper = wrapper
				fighter.Set = wrapper
			end
			local target = desired
			if restore then
				target = originalFighterControls or desired
			end
			if target then
				pcall(function() fighter:Set("Controls", target) end)
				fireControlRemote(target)
			end
		end

		local function applyDeviceVisuals(mode)

			if mode == "off" then
				applyFighterControls(nil, true)
				return
			end
			local wantedControls = DEVICE_TO_CONTROLS[mode]
			if wantedControls then
				applyFighterControls(wantedControls, false)
			end
		end
		EXTRAS.applyDeviceVisuals = applyDeviceVisuals


		EXTRAS.catalog = function(extraWeapons, extraMaps)
			local weapons, maps = {}, {}
			local okItems, itemLib = pcall(function()
				local modules = ReplicatedStorage:FindFirstChild("Modules")
				return modules and require(modules:FindFirstChild("ItemLibrary"))
			end)
			if okItems and type(itemLib) == "table" and type(itemLib.Items) == "table" then
				for name in pairs(itemLib.Items) do
					if type(name) == "string" and name ~= "MISSING_WEAPON" then
						weapons[#weapons + 1] = name
					end
				end
			end
			table.sort(weapons)
			local okMaps, duelLib = pcall(function()
				local modules = ReplicatedStorage:FindFirstChild("Modules")
				return modules and require(modules:FindFirstChild("DuelLibrary"))
			end)
			if okMaps and type(duelLib) == "table" then
				local mapData = duelLib.Maps
				local seen = {}
				if type(duelLib.MapOrder) == "table" then
					for _, name in ipairs(duelLib.MapOrder) do
						if type(name) == "string" and (type(mapData) ~= "table" or mapData[name]) and not seen[name] then
							seen[name] = true
							maps[#maps + 1] = name
						end
					end
				end
				if type(mapData) == "table" then
					local rest = {}
					for name in pairs(mapData) do
						if type(name) == "string" and not seen[name] then rest[#rest + 1] = name end
					end
					table.sort(rest)
					for _, name in ipairs(rest) do maps[#maps + 1] = name end
				end
			end
			if #maps == 0 then
				local constants = getConstants()
				if constants and type(constants.DEFAULT_MAPS) == "table" then
					for _, name in ipairs(constants.DEFAULT_MAPS) do maps[#maps + 1] = name end
				end
			end
			if #weapons == 0 then
				weapons = { "Assault Rifle", "Handgun", "Sniper", "Shotgun", "Distortion" }
			end
			local function append(list, extra)
				local present = {}
				for _, name in ipairs(list) do present[name] = true end
				for _, name in ipairs(extra or {}) do
					if type(name) == "string" and name ~= "" and not present[name] then
						list[#list + 1] = name
						present[name] = true
					end
				end
			end
			append(weapons, extraWeapons)
			append(maps, extraMaps)
			return weapons, maps
		end

		local function cleanupLegacySpoof()

			DEVICE_STATE.mode = "off"
			DEVICE_STATE.suspend = true
			local realControls, realDevice = detectRealDevice()
			local constants = getConstants()
			if constants then
				local dev = originalDevice or DEVICE_STATE.originalDevice or realDevice
				if dev then constants.DEVICE = dev end
			end
			local controller = getControlsController()
			if controller then
				local target = originalControls or DEVICE_STATE.originalControls or realControls
				if controller._control_scheme_setting and CONTROL_SCHEME_SETTING[controller._control_scheme_setting] then
					target = CONTROL_SCHEME_SETTING[controller._control_scheme_setting]
				end
				if target and controller.CurrentControls ~= target then
					pcall(function()

						controller.CurrentControls = target
						controller.ControlsChanged:Fire()
					end)
				end
			end
		end

		EXTRAS.setMode = function(mode)
			local chosen = "off"
			if type(mode) == "string" then
				local low = string.lower(mode)
				for _, opt in ipairs(DEVICE_OPTIONS) do
					if opt == low then chosen = low break end
				end
			end
			EXTRAS.mode = chosen
			DEVICE_STATE.iconMode = chosen

			DEVICE_STATE.mode = "off"
			DEVICE_STATE.suspend = true
			_G.SIRANGEL_DEVICE_MODE = chosen
			pcall(cleanupLegacySpoof)

			pcall(applyDeviceVisuals, chosen)
			if chosen == "off" then
				_G.SIRANGEL_DEVICE_STATUS = "icon spoof off (controls untouched)"
			else
				local icon = tostring(DEVICE_TO_CONTROLS[chosen] or chosen)
				_G.SIRANGEL_DEVICE_STATUS = "icon only: " .. chosen .. " (" .. icon .. ") [controls untouched]"
			end
			return chosen
		end


		pcall(cleanupLegacySpoof)
	end

	_G.SIRANGEL_UI_TOKEN = (_G.SIRANGEL_UI_TOKEN or 0) + 1

	_G.SIRANGEL_EXTRAS = EXTRAS
	_G.SIRANGEL_DEVICE_SET = EXTRAS.setMode


	local function destroyOldUi(parent)
		if not parent then return end
		for _, g in ipairs(parent:GetChildren()) do
			if g:IsA("ScreenGui") then
				local isOurs = g == _G.SIRANGEL_UI_GUI
					or g.Name == "Vergil"
					or g.Name == "sirangel_autogame"
					or g:GetAttribute("sirangel_autogame") == true
				if not isOurs then

					local ok, hasMarker = pcall(function()
						return g:FindFirstChild("ssirangel_autogame", true) ~= nil
					end)
					isOurs = ok and hasMarker
				end
				if isOurs then pcall(function() g:Destroy() end) end
			end
		end
	end
	pcall(function()
		if _G.SIRANGEL_UI_GUI then _G.SIRANGEL_UI_GUI:Destroy() end
	end)
	pcall(function() destroyOldUi(game:GetService("CoreGui")) end)
	pcall(function() destroyOldUi(LP:FindFirstChildOfClass("PlayerGui")) end)
	pcall(function() destroyOldUi((gethui and gethui()) or nil) end)
	pcall(function()
		local hidden = game:FindFirstChildOfClass("HiddenUI")
		if hidden then destroyOldUi(hidden) end
	end)


	local CURSOR_BIND = "SIRANGEL_CursorFree"
	local savedMouseIconEnabled
	local cursorBound = false
	local wasOpen = false
	local function restoreCursor()

		if savedMouseIconEnabled ~= nil then
			pcall(function() UIS.MouseIconEnabled = savedMouseIconEnabled end)
		end
	end


	local baseExit = Library.Exit
	Library.Exit = function(self)
		if type(saveConfigNow) == "function" then pcall(saveConfigNow) end
		_G.SIRANGEL_UI_TOKEN = (_G.SIRANGEL_UI_TOKEN or 0) + 1
		pcall(function()
			if cursorBound then
				RunService:UnbindFromRenderStep(CURSOR_BIND)
				cursorBound = false
			end
		end)
		restoreCursor()
		return baseExit(self)
	end

	local UI_TOKEN = _G.SIRANGEL_UI_TOKEN
	local function uiRunning()
		return _G.SIRANGEL_UI_TOKEN == UI_TOKEN and not Library.Unloaded
	end


	local function setMode(name)
		local fn = _G.SIRANGEL_SET_MODE
		if type(fn) ~= "function" then return false, "game not ready" end
		local ok, err = pcall(fn, name)
		return ok, err
	end

	local function getMode()
		local fn = _G.SIRANGEL_GET_MODE
		if type(fn) ~= "function" then return nil, nil, "game not ready" end
		local ok, selected, profile = pcall(fn)
		if not ok then return nil, nil, tostring(selected) end
		return selected or "Normal", profile or selected or "Normal"
	end

	local function gameBridgeReady()
		return type(_G.SIRANGEL_SET_MODE) == "function"
			and type(_G.SIRANGEL_GET_MODE) == "function"
	end


	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local Items, SlotToClass
	pcall(function()
		local lib = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("ItemLibrary"))
		Items = lib.Items
		SlotToClass = lib.SlotToClass
	end)
	Items = Items or {}
	SlotToClass = SlotToClass or {}

	local function normalize(text)
		return (string.gsub(string.lower(tostring(text)), "[^%w]", ""))
	end

	local byClass, validNames = {}, {}
	for name, data in pairs(Items) do
		if type(data) == "table" and type(data.Class) == "string" then
			byClass[data.Class] = byClass[data.Class] or {}
			table.insert(byClass[data.Class], { name = name, norm = normalize(name) })
		end
	end

	local function classNameFor(slot)
		local sc = SlotToClass[slot]
		if type(sc) == "table" then return sc.Name end
		if type(sc) == "string" then return sc end
		return nil
	end

	for slot = 1, 4 do
		local class = classNameFor(slot)
		validNames[slot] = {}
		for _, entry in ipairs(byClass[class] or {}) do
			table.insert(validNames[slot], entry.name)
		end
		table.sort(validNames[slot])
	end

	local function resolve(input, className)
		if type(input) ~= "string" or input == "" then return nil end
		local target = normalize(input)
		if target == "" then return nil end
		local bucket = byClass[className]
		if not bucket then return nil end
		for _, entry in ipairs(bucket) do
			if entry.norm == target then return entry.name end
		end
		local best, bestLength
		for _, entry in ipairs(bucket) do
			local prefix = string.sub(entry.norm, 1, #target) == target
				or string.sub(target, 1, #entry.norm) == entry.norm
			if prefix and (not bestLength or #entry.norm < bestLength) then
				best, bestLength = entry.name, #entry.norm
			end
		end
		if best then return best end
		for _, entry in ipairs(bucket) do
			local sub = string.find(entry.norm, target, 1, true) ~= nil
				or string.find(target, entry.norm, 1, true) ~= nil
			if sub and (not bestLength or #entry.norm < bestLength) then
				best, bestLength = entry.name, #entry.norm
			end
		end
		return best
	end

	local function defaultForClass(className)
		for _, entry in ipairs(byClass[className] or {}) do
			return entry.name
		end
		return nil
	end

	local defaults = { "assault rifle", "spray", "spear", "grenade" }
	local SELECTED = {}
	for slot = 1, 4 do
		local class = classNameFor(slot)
		SELECTED[slot] = resolve(defaults[slot], class) or defaultForClass(class)
	end

	local function findRemote(...)
		local node = Remotes
		for _, name in ipairs({ ... }) do
			node = node and node:FindFirstChild(name)
		end
		return node
	end
	local pickWeapons = findRemote("Replication", "Fighter", "PickWeapons")
	local pickAhead = findRemote("Duels", "PickWeaponsAheadOfTime")
	local DuelController, FighterController
	pcall(function()
		DuelController = require(LP.PlayerScripts.Controllers.DuelController)
	end)
	pcall(function()
		FighterController = require(LP.PlayerScripts.Controllers.FighterController)
	end)
	local Matchmaking
	pcall(function()
		Matchmaking = require(LP.PlayerScripts.Controllers.MatchmakingController)
	end)


	local function fighterData()
		local fighter = FighterController and FighterController.LocalFighter
		return type(fighter) == "table" and fighter.Data or nil
	end

	local function canPickNow()
		local data = fighterData()
		if type(data) == "table" and data.CanPickWeapons == false then
			return false
		end
		return true
	end

	local function serverLoadout()
		local data = fighterData()
		local picked = type(data) == "table" and data.LastPickedWeapons or nil
		if type(picked) ~= "table" then return nil end
		local parts = {}
		for slot = 1, 4 do
			parts[slot] = tostring(picked[slot] or "")
		end
		return table.concat(parts, "|")
	end


	local applyLoadout, fireQueue, parseWords


	local initialMode, initialProfile = "Normal", "Normal"
	local savedStyle = cfgGet("style")
	if type(savedStyle) == "string" then
		initialMode, initialProfile = savedStyle, savedStyle
	end
	do
		local s, p = getMode()
		if s and type(savedStyle) ~= "string" then initialMode, initialProfile = s, p end
	end
	local styleToApply
	if type(savedStyle) == "string" then styleToApply = savedStyle end

	local Window = Library:Window({
		Name = "ssirangel_autogame",
		Rank = "user",
		Size = (function()
			local vp = workspace.CurrentCamera.ViewportSize
			return UDim2.fromOffset(
				math.min(460, vp.X - 20),
				math.min(420, vp.Y - 80))
		end)(),
	})
	_G.SIRANGEL_UI_GUI = Library.Holder
	_G.SIRANGEL_UI_LIBRARY = Library
	_G.SIRANGEL_UI_WINDOW = Window


	savedMouseIconEnabled = UIS.MouseIconEnabled
	local fixingMouse = false

	local function forceFreeMouse()
		if fixingMouse then return end
		fixingMouse = true
		pcall(function()
			if UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
				UIS.MouseBehavior = Enum.MouseBehavior.Default
			end
			if not UIS.MouseIconEnabled then
				UIS.MouseIconEnabled = true
			end
		end)
		fixingMouse = false
	end

	local function mouseShouldBeFree()
		return uiRunning() and Window.IsOpen == true
	end

	pcall(function()
		UIS:GetPropertyChangedSignal("MouseBehavior"):Connect(function()
			if mouseShouldBeFree() then forceFreeMouse() end
		end)
		UIS:GetPropertyChangedSignal("MouseIconEnabled"):Connect(function()
			if mouseShouldBeFree() then forceFreeMouse() end
		end)
	end)

	local baseSetOpen = Window.SetOpen
	Window.SetOpen = function(self, open)
		open = open and true or false
		if open == Window.IsOpen then return end
		if open then
			savedMouseIconEnabled = UIS.MouseIconEnabled
		end
		local result = baseSetOpen(self, open)
		if open then
			forceFreeMouse()
		else
			restoreCursor()
		end
		return result
	end

	forceFreeMouse()

	pcall(function() RunService:UnbindFromRenderStep(CURSOR_BIND) end)
	RunService:BindToRenderStep(CURSOR_BIND, Enum.RenderPriority.Last.Value, function()
		if not uiRunning() then
			if wasOpen then
				wasOpen = false
				restoreCursor()
			end
			return
		end
		local open = Window.IsOpen
		if open then
			forceFreeMouse()
		elseif wasOpen then
			restoreCursor()
		end
		wasOpen = open
	end)
	cursorBound = true

	Window:Watermark({ Name = "sirangel", SubName = "sirangel_autogame" })
	Window:KeybindList({ Name = "sirangel_autogame" })

	local gamePage = Window:Page({ Name = "game" })
	local loadoutPage = Window:Page({ Name = "loadout" })
	local queuePage = Window:Page({ Name = "queue" })
	local pickerPage = Window:Page({ Name = "picker" })

	local controlSec = gamePage:Section({ Name = "control", Side = 1 })
	local guideSec = gamePage:Section({ Name = "style guide", Side = 1 })
	local feedSec = gamePage:Section({ Name = "live action feed", Side = 2 })

	local STYLES = { "Low", "Normal", "Advanced", "Aggressive", "Random" }
	local STYLE_GUIDE = _G.SIRANGEL_STYLE_GUIDE or
		"Low = slower reactions and more mistakes\n"
		.. "Normal = standard balanced gameplay\n"
		.. "Advanced = faster thinking, stronger aim, stronger pushes\n"
		.. "Aggressive = instant aim lock, relentless pressure\n"
		.. "Random = rotates one of the four every 60s"

	local gameDefault = not _G.SIRANGEL_STOP
	local savedGameEnabled = cfgGet("gameEnabled") or cfgGet("aiEnabled")
	if savedGameEnabled ~= nil then gameDefault = savedGameEnabled == true end

	local gameToggle = controlSec:Toggle({
		Name = "game enabled",
		Flag = "sirangel_enabled",
		Default = gameDefault,
		Callback = function(value)

			_G.SIRANGEL_STOP = not value
			if not gameBridgeReady() then
				Library:Notification({
					Name = "game not ready yet",
					Time = 2,
				})
			end
		end,
	})

	local styleDropdown = controlSec:Dropdown({
		Name = "play style",
		Flag = "sirangel_style",
		Items = STYLES,
		Default = initialMode,
		Callback = function(value)
			local ok, err = setMode(value)
			if not ok then
				Library:Notification({
					Name = tostring(err or "game not ready"),
					Time = 3,
				})
			end
		end,
	})

	local styleInfo = guideSec:Label({ Name = "selected: " .. initialMode })
	guideSec:Label({ Name = "style guide" }):SetText(STYLE_GUIDE)

	local actionLabel = feedSec:Label({ Name = "DOING: -" })
	local recentLabel = feedSec:Label({ Name = "RECENT: -" })
	local stateLabel = feedSec:Label({ Name = "STATE: -" })


	local loadSec = loadoutPage:Section({ Name = "auto loadout", Side = 1 })
	local infoSec = loadoutPage:Section({ Name = "loadout state", Side = 2 })

	local slotNames = { "primary", "secondary", "melee", "utility" }
	local savedLoadout = cfgGet("loadout")
	if type(savedLoadout) == "table" then
		for slot = 1, 4 do
			local wanted = savedLoadout[slot]
			if type(wanted) == "string" then
				local resolved = resolve(wanted, classNameFor(slot))
				if resolved then SELECTED[slot] = resolved end
			end
		end
	end
	local slotDropdowns = {}
	for slot = 1, 4 do
		local class = classNameFor(slot)
		local names = validNames[slot]
		local items = #names > 0 and names or { "none" }
		slotDropdowns[slot] = loadSec:Dropdown({
			Name = slotNames[slot],
			Flag = "sirangel_loadout_" .. slot,
			Items = items,
			Default = SELECTED[slot] or items[1],
			Callback = function(value)
				SELECTED[slot] = value
			end,
		})
	end

	local autoLoadout = true
	local savedAutoLoadout = cfgGet("autoLoadout")
	if savedAutoLoadout ~= nil then autoLoadout = savedAutoLoadout == true end
	local loadoutAuto = loadSec:Toggle({
		Name = "auto apply",
		Flag = "sirangel_loadout_auto",
		Default = autoLoadout,
		Callback = function(value)
			autoLoadout = value
		end,
	})
	loadSec:Button({
		Name = "apply loadout",
		Callback = function()
			applyLoadout("manual")
		end,
	})
	local loadoutStatusText = "loadout: idle"
	local loadoutSummaryText = "chosen: -"
	local loStatus = loadSec:Label({ Name = loadoutStatusText })
	local loSummary = infoSec:Label({ Name = loadoutSummaryText })


	local queueSec = queuePage:Section({ Name = "auto queue", Side = 1 })
	local queueInfoSec = queuePage:Section({ Name = "queue state", Side = 2 })

	local QUEUE_MODES = {
		"1v1", "2v2", "3v3", "4v4", "5v5",
		"ranked_1v1", "ranked_2v2", "ranked_3v3",
		"2v2_beginner",
	}
	local function addQueueMode(mode)
		if type(mode) ~= "string" or mode == "" then return false end
		for _, existing in ipairs(QUEUE_MODES) do
			if existing == mode then return false end
		end
		table.insert(QUEUE_MODES, mode)
		return true
	end
	local savedQueueModes = cfgGet("queueModes")
	if type(savedQueueModes) == "table" then
		for _, mode in ipairs(savedQueueModes) do addQueueMode(mode) end
	end
	local SELECTED_QUEUE = QUEUE_MODES[1]
	local savedQueueMode = cfgGet("queueMode")
	if type(savedQueueMode) == "string" and savedQueueMode ~= "" then
		addQueueMode(savedQueueMode)
		SELECTED_QUEUE = savedQueueMode
	end

	local queueDropdown = queueSec:Dropdown({
		Name = "queue mode",
		Flag = "sirangel_queue_mode",
		Items = QUEUE_MODES,
		Default = SELECTED_QUEUE,
		Callback = function(value)
			SELECTED_QUEUE = value
		end,
	})

	local autoQueue = false
	local savedAutoQueue = cfgGet("autoQueue")
	if savedAutoQueue ~= nil then autoQueue = savedAutoQueue == true end
	local autoQueueToggle = queueSec:Toggle({
		Name = "auto queue",
		Flag = "sirangel_queue_auto",
		Default = autoQueue,
		Callback = function(value)
			autoQueue = value
		end,
	})
	local queueCustom = queueSec:Textbox({
		Name = "custom queue name",
		Flag = "sirangel_queue_custom",
		Placeholder = "e.g. 2v2_beginner",
		Finished = true,
	})
	queueSec:Button({
		Name = "add custom mode",
		Callback = function()
			local mode = tostring(queueCustom.Value or "")
			mode = mode:match("^%s*(.-)%s*$") or ""
			if mode == "" then
				Library:Notification({ Name = "enter a queue name first", Time = 2 })
				return
			end
			local exists = false
			for _, existing in ipairs(QUEUE_MODES) do
				if existing == mode then exists = true break end
			end
			if not exists then table.insert(QUEUE_MODES, mode) end
			queueDropdown:Refresh(QUEUE_MODES)
			queueDropdown:Set(mode)
			SELECTED_QUEUE = mode
			queueCustom:Set("")
			Library:Notification({ Name = "queue mode added: " .. mode, Time = 2 })
		end,
	})
	local qStatus = queueInfoSec:Label({ Name = "queue: " .. SELECTED_QUEUE })
	queueInfoSec:Label({
		Name = "Only queues in lobby or after results. Active matches are skipped.",
	})


	local pickSec = pickerPage:Section({ Name = "round-end picker", Side = 1 })
	local pickInfoSec = pickerPage:Section({ Name = "behavior", Side = 2 })

	local autoPicker = false
	local savedPickerEnabled = cfgGet("pickerEnabled")
	if savedPickerEnabled ~= nil then autoPicker = savedPickerEnabled == true end


	local detectorPage = Window:Page({ Name = "detector" })
	local modSec = detectorPage:Section({ Name = "moderator detector", Side = 1 })
	local statsSec = detectorPage:Section({ Name = "stats detector", Side = 2 })
	local hackerSec = detectorPage:Section({ Name = "hacker detector", Side = 2 })

	local TeleportService = game:GetService("TeleportService")
	local GroupService = game:GetService("GroupService")
	local HttpService = game:GetService("HttpService")

	local function toNum(v)
		local n = tonumber(v)
		if n then return n end
		local s = tostring(v or "")
		local digits = string.gsub(s, "[^%d%-]", "")
		return tonumber(digits) or 0
	end


	local function httpGetJson(url)
		local function decode(body)
			if type(body) ~= "string" or body == "" then return nil end
			local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
			if ok then return data end
			return nil
		end

		local ok, body = pcall(function()
			return game:HttpGet(url)
		end)
		local data = ok and decode(body) or nil
		if data ~= nil then return data end

		local req = (syn and syn.request) or (http and http.request) or http_request or request
		if type(req) == "function" then
			local ok2, res = pcall(req, { Url = url, Method = "GET" })
			if ok2 and type(res) == "table" then
				local b = res.Body or res.body
				data = decode(b)
				if data ~= nil then return data end
			end
		end
		return nil
	end

	local function getPlayerStats(plr)
		local stats = { Level = 0, Elo = 0, Winstreak = 0, Wins = 0, Name = plr and plr.Name or "?" }
		if not plr then return stats end
		local function scan(obj, depth)
			if not obj or depth > 3 then return end
			for _, child in ipairs(obj:GetChildren()) do
				if child:IsA("NumberValue") or child:IsA("IntValue") or child:IsA("StringValue") then
					local name = string.lower(child.Name or "")
					local val = toNum(child.Value)
					if name:find("level", 1, true) then stats.Level = math.max(stats.Level, val) end
					if name:find("elo", 1, true) or name:find("rank", 1, true) or name:find("rating", 1, true) then
						stats.Elo = math.max(stats.Elo, val)
					end
					if name:find("winstreak", 1, true) or (name:find("win", 1, true) and name:find("streak", 1, true)) then
						stats.Winstreak = math.max(stats.Winstreak, val)
					end
					if name == "wins" or (name:find("win", 1, true) and not name:find("streak", 1, true)) then
						stats.Wins = math.max(stats.Wins, val)
					end
				end
				if child:IsA("Folder") or child:IsA("Configuration") or child:IsA("Model") then
					scan(child, depth + 1)
				end
			end
		end
		scan(plr, 0)
		local pd = plr:FindFirstChild("PlayerData") or plr:FindFirstChild("Data")
		if pd then scan(pd, 0) end
		local ls = plr:FindFirstChild("leaderstats")
		if ls then scan(ls, 0) end
		return stats
	end

	local function leaveToHub()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")

		local function fireBack(node)
			if not node then return false end
			if node:IsA("RemoteEvent") then
				return pcall(function() node:FireServer() end)
			end
			if node:IsA("RemoteFunction") then
				local ok = pcall(function() node:InvokeServer() end)
				return ok
			end
			return false
		end

		local candidates = {}
		local function add(node)
			if node then candidates[#candidates + 1] = node end
		end
		if remotes then
			local mm = remotes:FindFirstChild("Matchmaking")
			add(mm and mm:FindFirstChild("BackToHub"))
			add(mm and mm:FindFirstChild("Leave"))
			add(remotes:FindFirstChild("BackToHub"))
			for _, d in ipairs(remotes:GetDescendants()) do
				if d.Name == "BackToHub" then add(d) end
			end
		end
		for _, node in ipairs(candidates) do
			if fireBack(node) then
				return "left to hub/lobby"
			end
		end

		local okController, controller = pcall(function()
			return require(LP.PlayerScripts.Controllers.DuelController)
		end)
		if okController and type(controller) == "table" then
			local okDuel, duel = pcall(function() return controller:GetDuel(LP) end)
			if okDuel and duel and duel.LocalDueler then
				for _, fnName in ipairs({ "Leave", "LeaveDuel", "Quit" }) do
					local fn = duel.LocalDueler[fnName]
					if type(fn) == "function" then
						local ok = pcall(fn, duel.LocalDueler)
						if ok then return "left duel to hub/lobby" end
					end
				end
			end
		end

		local okTp = pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
		if okTp then return "teleporting to place hub" end
		return "no hub action available"
	end

	local function serverHopSamePlace(reason)

		local placeId = game.PlaceId
		local currentJob = game.JobId
		local req = (syn and syn.request) or (http and http.request) or http_request or request
		local cursor = ""
		for _ = 1, 5 do
			local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100&cursor=%s", placeId, HttpService:UrlEncode(cursor))
			local data = nil
			local okGet, body = pcall(function() return game:HttpGet(url) end)
			if okGet and type(body) == "string" and body ~= "" then
				local okDecode, decoded = pcall(function() return HttpService:JSONDecode(body) end)
				if okDecode then data = decoded end
			end
			if not data and type(req) == "function" then
				local okReq, res = pcall(req, { Url = url, Method = "GET" })
				if okReq and type(res) == "table" then
					local b = res.Body or res.body
					if type(b) == "string" and b ~= "" then
						local okDecode, decoded = pcall(function() return HttpService:JSONDecode(b) end)
						if okDecode then data = decoded end
					end
				end
			end
			if type(data) == "table" and type(data.data) == "table" then
				local candidates = {}
				for _, srv in ipairs(data.data) do
					local id = srv and (srv.id or srv.serverId)
					local playing = tonumber(srv.playing or srv.playerCount or 0) or 0
					local maxPlayers = tonumber(srv.maxPlayers or 0) or 0
					if type(id) == "string" and id ~= "" and id ~= currentJob and (maxPlayers == 0 or playing < maxPlayers) then
						candidates[#candidates + 1] = { id = id, playing = playing }
					end
				end
				table.sort(candidates, function(a, b) return a.playing < b.playing end)
				local pick = candidates[1]
				if pick then
					local okTp = pcall(function()
						TeleportService:TeleportToPlaceInstance(placeId, pick.id, LP)
					end)
					if okTp then return "serverhopping (same place)..." end
				end
				if data.nextPageCursor and data.nextPageCursor ~= "" then
					cursor = tostring(data.nextPageCursor)
				else
					break
				end
			else
				break
			end
		end

		local okTpFallback = pcall(function() TeleportService:Teleport(placeId, LP) end)
		if okTpFallback then return "teleport fallback (same place)" end
		return "serverhop failed"
	end

	local function detectorAction(action, reason)
		local msg = "[detector] " .. tostring(reason)
		if action == "notify" then
			Library:Notification({ Name = msg, Time = 4 })
		elseif action == "kick" then
			Library:Notification({ Name = msg .. " (kicking)", Time = 3 })
			task.delay(0.4, function()
				pcall(function() LP:Kick("Detector: " .. tostring(reason)) end)
			end)
		elseif action == "serverhop" then
			Library:Notification({ Name = msg .. " (serverhop)", Time = 3 })
			task.spawn(function()
				local r = serverHopSamePlace(reason)
				Library:Notification({ Name = tostring(r), Time = 3 })
			end)
		elseif action == "go to hub" then
			Library:Notification({ Name = msg .. " (hub)", Time = 3 })
			task.spawn(function()
				local r = leaveToHub()
				Library:Notification({ Name = tostring(r), Time = 3 })
			end)
		end
end


	local MOD_GROUP_ID = 3461453
	local modDetectorEnabled = false
	local modDetectorAction = "notify"
	local modDetectorRoles = { "Team", "Developer", "Owner", "Contributor" }
	local modHandled = {}
	local modFriendDetectorEnabled = false
	local friendHandled = {}
	local staffUserIds = {}
	local staffFetchDone = false

	local savedModEnabled = cfgGet("modDetectorEnabled")
	if savedModEnabled ~= nil then modDetectorEnabled = savedModEnabled == true end
	local savedModAction = cfgGet("modDetectorAction")
	if type(savedModAction) == "string" and (savedModAction == "notify" or savedModAction == "kick" or savedModAction == "serverhop" or savedModAction == "go to hub") then
		modDetectorAction = savedModAction
	end
	local savedModRoles = cfgGet("modDetectorRoles")
	if type(savedModRoles) == "table" and #savedModRoles > 0 then
		modDetectorRoles = savedModRoles
	end
	local savedGroupId = cfgGet("modDetectorGroupId")
	if type(savedGroupId) == "number" and savedGroupId > 0 then MOD_GROUP_ID = savedGroupId end
	local savedFriendEnabled = cfgGet("modFriendDetectorEnabled")
	if savedFriendEnabled ~= nil then modFriendDetectorEnabled = savedFriendEnabled == true end

	local MOD_ROLE_OPTIONS = { "Team", "Developer", "Owner", "Contributor", "Super Fan", "Ultra Fan", "Mega Fan" }
	local function roleSelected(name)
		for _, v in ipairs(modDetectorRoles) do if v == name then return true end end
		return false
	end

	modSec:Label({ Name = "group: Nosniy Games (3461453)" })
	modSec:Label({ Name = "checks players for selected group roles and can also detect their friends in-server." })

	local modEnabledToggle = modSec:Toggle({
		Name = "moderator detector",
		Flag = "sirangel_mod_detector",
		Default = modDetectorEnabled,
		Callback = function(v) modDetectorEnabled = v end,
	})
	local modActionDrop = modSec:Dropdown({
		Name = "action",
		Flag = "sirangel_mod_action",
		Items = { "notify", "kick", "serverhop", "go to hub" },
		Default = modDetectorAction,
		Callback = function(v) modDetectorAction = v end,
	})
	local modRolesDrop = modSec:Dropdown({
		Name = "roles to detect",
		Flag = "sirangel_mod_roles",
		Items = MOD_ROLE_OPTIONS,
		Multi = true,
		Default = modDetectorRoles,
		Callback = function(v)
			if type(v) == "table" then modDetectorRoles = v end
		end,
	})
	local modFriendToggle = modSec:Toggle({
		Name = "detect moderator friends",
		Flag = "sirangel_mod_friend_detector",
		Default = modFriendDetectorEnabled,
		Callback = function(v) modFriendDetectorEnabled = v end,
	})
	local modStatus = modSec:Label({ Name = "status: idle" })
	local modFriendStatus = modSec:Label({ Name = "friends: waiting for staff list" })

	local function isWatchedRole(roleName)
		if type(modDetectorRoles) ~= "table" then return false end
		for _, wanted in ipairs(modDetectorRoles) do
			if tostring(wanted) == tostring(roleName) then return true end
		end
		return false
	end

	local function isStaffRoleName(roleName)
		local r = string.lower(tostring(roleName or ""))
		if r == "" then return false end

		return r:find("team", 1, true) ~= nil
			or r:find("staff", 1, true) ~= nil
			or r:find("mod", 1, true) ~= nil
			or r:find("admin", 1, true) ~= nil
			or r:find("developer", 1, true) ~= nil
			or r:find("owner", 1, true) ~= nil
			or r:find("contributor", 1, true) ~= nil
	end

	local function normalizeRoleName(roleName)
		return string.lower(tostring(roleName or ""))
	end

	local function addStaffUserId(userId)
		local n = tonumber(userId)
		if n and n > 0 then staffUserIds[n] = true end
	end

	local function loadCachedStaffIds()
		local path = CONFIG_FOLDER .. "/staff_" .. tostring(MOD_GROUP_ID) .. ".json"
		if type(isfile) ~= "function" or type(readfile) ~= "function" or not isfile(path) then return 0 end
		local ok, decoded = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
		if not ok or type(decoded) ~= "table" then return 0 end
		local n = 0
		for _, id in ipairs(decoded) do
			local uid = tonumber(id)
			if uid and not staffUserIds[uid] then staffUserIds[uid] = true n += 1 end
		end
		return n
	end

	local function saveCachedStaffIds()
		local path = CONFIG_FOLDER .. "/staff_" .. tostring(MOD_GROUP_ID) .. ".json"
		if type(writefile) ~= "function" then return false end
		local list = {}
		for uid, _ in pairs(staffUserIds) do list[#list + 1] = uid end
		table.sort(list)
		local ok = pcall(function() writefile(path, HttpService:JSONEncode(list)) end)
		return ok
	end

	local function fetchUsersInRole(groupId, roleId)
		local cursor = ""
		local count = 0
		while true do
			local url = string.format("https://groups.roproxy.com/v1/groups/%d/roles/%d/users?limit=100&cursor=%s", groupId, roleId, HttpService:UrlEncode(cursor))
			local data = httpGetJson(url)
			if type(data) ~= "table" then break end
			if type(data.data) == "table" then
				for _, user in ipairs(data.data) do
					if user and user.userId then
						addStaffUserId(user.userId)
						count += 1
					end
				end
			end
			if not data.nextPageCursor or data.nextPageCursor == "" then break end
			cursor = tostring(data.nextPageCursor)
		end
		return count
	end

	local function refreshStaffIdsFromGroup()
		local rolesData = httpGetJson(string.format("https://groups.roblox.com/v1/groups/%d/roles", MOD_GROUP_ID))
		if type(rolesData) ~= "table" or type(rolesData.roles) ~= "table" then
			if modFriendStatus then modFriendStatus:SetText("friends: failed to fetch group roles") end
			return false
		end
		local roleIds = {}
		for _, role in ipairs(rolesData.roles) do
			local name = tostring(role.name or "")
			local lname = normalizeRoleName(name)
			local shouldWatch = isStaffRoleName(name)

			for _, wanted in ipairs(modDetectorRoles or {}) do
				if normalizeRoleName(wanted) == lname then shouldWatch = true break end
			end
			if shouldWatch and tonumber(role.id) then
				roleIds[#roleIds + 1] = tonumber(role.id)
			end
		end
		if #roleIds == 0 then
			if modFriendStatus then modFriendStatus:SetText("friends: no watched roles found in group") end
			return false
		end
		local total = 0
		for _, roleId in ipairs(roleIds) do
			total += fetchUsersInRole(MOD_GROUP_ID, roleId)
		end
		staffFetchDone = true
		saveCachedStaffIds()
		local n = 0
		for _ in pairs(staffUserIds) do n += 1 end
		if modFriendStatus then modFriendStatus:SetText("friends: staff cache " .. tostring(n) .. " ids") end
		return true
	end

	local function checkPlayerForMod(plr)
		if not modDetectorEnabled or not plr or plr == LP then return end
		local key = tostring(plr.UserId) .. ":" .. tostring(modDetectorAction)
		if modHandled[key] then return end
		local ok, groups = pcall(function() return GroupService:GetGroupsAsync(plr.UserId) end)
		if not ok or type(groups) ~= "table" then return end
		for _, info in ipairs(groups) do
			if tonumber(info.Id) == tonumber(MOD_GROUP_ID) then

				if isStaffRoleName(info.Role) then addStaffUserId(plr.UserId) end
				if isWatchedRole(info.Role) then
					modHandled[key] = true
					if modStatus then modStatus:SetText("detected: " .. plr.Name .. " (" .. tostring(info.Role) .. ")") end
					detectorAction(modDetectorAction, "group role " .. tostring(info.Role) .. ": " .. plr.Name)
					return
				end
			end
		end
	end

	local function checkPlayerForStaffFriends(plr)
		if not modFriendDetectorEnabled or not plr or plr == LP then return end
		if not staffFetchDone then

			local hasAny = next(staffUserIds) ~= nil
			if not hasAny then return end
		end
		local key = tostring(plr.UserId) .. ":" .. tostring(modDetectorAction)
		if friendHandled[key] then return end
		local ok, pages = pcall(function()
			return Players:GetFriendsAsync(plr.UserId)
		end)
		if not ok or not pages then return end
		local matched = {}
		local guard = 0
		while true do
			guard += 1
			local okPage, page = pcall(function() return pages:GetCurrentPage() end)
			if okPage and type(page) == "table" then
				for _, friend in ipairs(page) do
					local fid = tonumber(friend.Id or friend.id or friend.UserId)
					if fid and staffUserIds[fid] then
						matched[#matched + 1] = tostring(friend.Username or friend.Name or fid)
						if #matched >= 4 then break end
					end
				end
			end
			if #matched > 0 then break end
			local finished = false
			pcall(function() finished = pages.IsFinished end)
			if finished or guard >= 10 then break end
			local okAdv = pcall(function() pages:AdvanceToNextPageAsync() end)
			if not okAdv then break end
		end
		if #matched > 0 then
			friendHandled[key] = true
			local names = table.concat(matched, ", ")
			if modFriendStatus then modFriendStatus:SetText("friend-staff: " .. plr.Name .. " -> " .. names) end
			detectorAction(modDetectorAction, "staff friend in server: " .. plr.Name .. " (friends: " .. names .. ")")
		end
	end


	local statsDetectorEnabled = false
	local statsDetectorAction = "notify"
	local statsMinLevel = 0
	local statsMinElo = 0
	local statsMinWinstreak = 0
	local statsMinWins = 0
	local statsHandled = {}


	local hackerDetectorEnabled = false
	local hackerDetectorAction = "notify"
	local hackerSpeedThreshold = 200
	local hackerSpeedDuration = 0.25
	local hackerPitchLimit = math.tau or (math.pi * 2)
	local hackerHandled = {}
	local hackerStates = {}
	local hackerTagged = {}

	local function cfgNum(name, default)
		local v = cfgGet(name)
		local n = tonumber(v)
		if n == nil then return default end
		return n
	end
	local savedStatsEnabled = cfgGet("statsDetectorEnabled")
	if savedStatsEnabled ~= nil then statsDetectorEnabled = savedStatsEnabled == true end
	local savedStatsAction = cfgGet("statsDetectorAction")
	if type(savedStatsAction) == "string" and (savedStatsAction == "notify" or savedStatsAction == "kick" or savedStatsAction == "serverhop" or savedStatsAction == "go to hub") then
		statsDetectorAction = savedStatsAction
	end
	statsMinLevel = cfgNum("statsMinLevel", 0)
	statsMinElo = cfgNum("statsMinElo", 0)
	statsMinWinstreak = cfgNum("statsMinWinstreak", 0)
	statsMinWins = cfgNum("statsMinWins", 0)

	local function statsNumberBox(name, flag, default, setter)
		return statsSec:Textbox({
			Name = name,
			Flag = flag,
			Default = tostring(default),
			Placeholder = "0 = off",
			Finished = true,
			Callback = function(v)
				local n = math.max(0, math.floor(toNum(v)))
				setter(n)
			end,
		})
	end

	local statsEnabledToggle = statsSec:Toggle({
		Name = "stats detector",
		Flag = "sirangel_stats_detector",
		Default = statsDetectorEnabled,
		Callback = function(v) statsDetectorEnabled = v end,
	})
	local statsActionDrop = statsSec:Dropdown({
		Name = "action",
		Flag = "sirangel_stats_action",
		Items = { "notify", "kick", "serverhop", "go to hub" },
		Default = statsDetectorAction,
		Callback = function(v) statsDetectorAction = v end,
	})
	local minLevelBox = statsNumberBox("min level", "sirangel_stats_level", statsMinLevel, function(n) statsMinLevel = n end)
	local minEloBox = statsNumberBox("min elo/rank", "sirangel_stats_elo", statsMinElo, function(n) statsMinElo = n end)
	local minStreakBox = statsNumberBox("min winstreak", "sirangel_stats_streak", statsMinWinstreak, function(n) statsMinWinstreak = n end)
	local minWinsBox = statsNumberBox("min wins", "sirangel_stats_wins", statsMinWins, function(n) statsMinWins = n end)
	local statsStatus = statsSec:Label({ Name = "status: idle" })
	statsSec:Label({ Name = "0 means ignore that stat. Triggers when any enabled threshold is met or exceeded." })


	local savedHackerEnabled = cfgGet("hackerDetectorEnabled")
	if savedHackerEnabled ~= nil then hackerDetectorEnabled = savedHackerEnabled == true end
	local savedHackerAction = cfgGet("hackerDetectorAction")
	if type(savedHackerAction) == "string" and (savedHackerAction == "notify" or savedHackerAction == "kick" or savedHackerAction == "serverhop" or savedHackerAction == "go to hub") then
		hackerDetectorAction = savedHackerAction
	end
	local savedHackerSpeed = cfgGet("hackerSpeedThreshold")
	if tonumber(savedHackerSpeed) then hackerSpeedThreshold = math.max(1, math.floor(tonumber(savedHackerSpeed))) end
	local savedHackerDur = cfgGet("hackerSpeedDuration")
	if tonumber(savedHackerDur) then hackerSpeedDuration = math.max(0.05, tonumber(savedHackerDur)) end

	local hackerEnabledToggle = hackerSec:Toggle({
		Name = "hacker detector",
		Flag = "sirangel_hacker_detector",
		Default = hackerDetectorEnabled,
		Callback = function(v) hackerDetectorEnabled = v end,
	})
	local hackerActionDrop = hackerSec:Dropdown({
		Name = "action",
		Flag = "sirangel_hacker_action",
		Items = { "notify", "kick", "serverhop", "go to hub" },
		Default = hackerDetectorAction,
		Callback = function(v) hackerDetectorAction = v end,
	})
	local hackerSpeedBox = hackerSec:Textbox({
		Name = "speed threshold",
		Flag = "sirangel_hacker_speed",
		Default = tostring(hackerSpeedThreshold),
		Placeholder = "200",
		Finished = true,
		Callback = function(v)
			local n = math.floor(toNum(v))
			if n < 1 then n = 1 end
			hackerSpeedThreshold = n
		end,
	})
	local hackerDurationBox = hackerSec:Textbox({
		Name = "speed duration (s)",
		Flag = "sirangel_hacker_duration",
		Default = tostring(hackerSpeedDuration),
		Placeholder = "0.25",
		Finished = true,
		Callback = function(v)
			local n = tonumber(v)
			if not n or n < 0.05 then n = 0.05 end
			hackerSpeedDuration = n
		end,
	})
	local hackerStatus = hackerSec:Label({ Name = "status: idle" })
	hackerSec:Label({ Name = "Flags abnormal speed and impossible camera pitch. Can go to hub on detect." })

	local function getHackerState(plr)
		local st = hackerStates[plr]
		if not st then
			st = {
				Player = plr,
				LastPos = nil,
				SpeedTime = 0,
				LastCheck = 0,
			}
			hackerStates[plr] = st
		end
		return st
	end

	local function getPitchFromFighter(fighterObj)
		local ok, rot = pcall(function()
			local data = rawget(fighterObj, "Data")
			return data and rawget(data, "CameraRotation")
		end)
		if ok and typeof(rot) == "Vector2" then return rot.X end
		return nil
	end

	local function findFighterForPlayer(plr)
		local fighterController = FighterController
		if type(fighterController) ~= "table" then return nil end
		local function ownerOf(fighterObj)
			local p = rawget(fighterObj, "Player")
			if p then return p end
			local entity = rawget(fighterObj, "Entity")
			local model = entity and rawget(entity, "Model")
			return model and Players:GetPlayerFromCharacter(model) or nil
		end
		local map = rawget(fighterController, "_player_to_fighter")
		if type(map) == "table" then
			for _, fighterObj in pairs(map) do
				if ownerOf(fighterObj) == plr then return fighterObj end
			end
		end
		local objects = rawget(fighterController, "Objects")
		if type(objects) == "table" then
			for _, fighterObj in pairs(objects) do
				if ownerOf(fighterObj) == plr then return fighterObj end
			end
		end
		return nil
	end

	local matchEnteredAt = 0
	local function isInMatchNow()
		if DuelController then
			local ok, duel = pcall(function() return DuelController:GetDuel(LP) end)
			if ok and duel then
				local okStatus, status = pcall(function() return duel:Get("Status") end)
				if not (okStatus and status == "GameOver") then return true end
			end
			local objects = rawget(DuelController, "Objects")
			if type(objects) == "table" then
				for _, obj in pairs(objects) do
					if rawget(obj, "LocalDueler") or rawget(obj, "LocalFighter") then
						local okStatus, status = pcall(function() return obj:Get("Status") end)
						if not (okStatus and status == "GameOver") then return true end
					end
				end
			end
		end
		return false
	end

	local function inMatchStable()
		if not isInMatchNow() then
			matchEnteredAt = 0
			return false
		end
		local now = os.clock()
		if matchEnteredAt == 0 then
			matchEnteredAt = now
		end
		return (now - matchEnteredAt) >= 5
	end

	local function markHacker(plr, reason)
		if not plr or plr == LP then return end
		local key = tostring(plr.UserId) .. ":" .. tostring(hackerDetectorAction)
		if hackerHandled[key] then return end
		hackerHandled[key] = true
		hackerTagged[plr.UserId] = true
		if hackerStatus then hackerStatus:SetText("detected: " .. plr.Name .. " (" .. reason .. ")") end
		detectorAction(hackerDetectorAction, "hacker " .. plr.Name .. " (" .. reason .. ")")
	end

	local function checkPlayerHacker(plr, dt)
		if not hackerDetectorEnabled or not plr or plr == LP then return end
		local st = getHackerState(plr)
		if not inMatchStable() then
			st.LastPos = nil
			st.SpeedTime = 0
			st.LastCheck = os.clock()
			return
		end
		st.LastCheck = os.clock()


		local fighterObj = findFighterForPlayer(plr)
		if fighterObj then
			local pitch = getPitchFromFighter(fighterObj)
			if typeof(pitch) == "number" and math.abs(pitch) > hackerPitchLimit then
				markHacker(plr, "invalid camera pitch")
				return
			end
		end


		local char = plr.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not root or not hum or hum.Health <= 0 then
			st.LastPos = nil
			st.SpeedTime = 0
			return
		end
		local pos = root.Position
		if st.LastPos and dt > 0 then
			local delta = pos - st.LastPos
			local moved = Vector3.new(delta.X, 0, delta.Z).Magnitude
			if moved > 40 then
				st.LastPos = pos
				st.SpeedTime = 0
				return
			end
			local speed = moved / dt
			local humanoidSpeed = hum.WalkSpeed or 16
			local threshold = math.max(hackerSpeedThreshold, humanoidSpeed * 8, 220)
			if speed > threshold and moved > 2 then
				st.SpeedTime += dt
				if st.SpeedTime >= math.max(hackerSpeedDuration, 0.75) then
					markHacker(plr, "speed " .. tostring(math.floor(speed)))
					st.SpeedTime = 0
				end
			else
				st.SpeedTime = 0
			end
		end
		st.LastPos = pos
	end

	local function checkPlayerStats(plr)
		if not statsDetectorEnabled or not plr or plr == LP then return end
		local st = getPlayerStats(plr)
		local reasons = {}
		if statsMinLevel > 0 and st.Level >= statsMinLevel then reasons[#reasons+1] = "level " .. st.Level end
		if statsMinElo > 0 and st.Elo >= statsMinElo then reasons[#reasons+1] = "elo " .. st.Elo end
		if statsMinWinstreak > 0 and st.Winstreak >= statsMinWinstreak then reasons[#reasons+1] = "streak " .. st.Winstreak end
		if statsMinWins > 0 and st.Wins >= statsMinWins then reasons[#reasons+1] = "wins " .. st.Wins end
		if #reasons == 0 then return end
		local sig = table.concat(reasons, ",")
		local key = tostring(plr.UserId) .. ":" .. sig .. ":" .. tostring(statsDetectorAction)
		if statsHandled[key] then return end
		statsHandled[key] = true
		local reason = plr.Name .. " matched " .. sig
		if statsStatus then statsStatus:SetText("matched: " .. reason) end
		detectorAction(statsDetectorAction, reason)
	end

	local PICKER_WORDS = { "skip", "leave" }
	local savedPickerWords = cfgGet("pickerWords")
	if type(savedPickerWords) == "table" then
		local words = {}
		for _, word in ipairs(savedPickerWords) do
			local norm = normalize(word)
			if norm ~= "" then words[#words + 1] = norm end
		end
		if #words > 0 then PICKER_WORDS = words end
	end
	local pickerDefaultText = table.concat(PICKER_WORDS, ", ")
	local pStatus

	parseWords = function(text)
		local out = {}
		for word in string.gmatch(tostring(text or ""), "[^,]+") do
			word = word:match("^%s*(.-)%s*$")
			word = normalize(word)
			if word ~= "" then table.insert(out, word) end
		end
		PICKER_WORDS = out
		if pStatus then
			pStatus:SetText("Tracking " .. #out .. " word(s): " .. table.concat(out, ", "))
		end
		return #out
	end

	local pickerWords = pickSec:Textbox({
		Name = "words",
		Flag = "sirangel_picker_words",
		Default = pickerDefaultText,
		Placeholder = "skip, leave, continue",
		Finished = true,
		Callback = function(value)
			parseWords(value)
		end,
	})
	local pickerToggle = pickSec:Toggle({
		Name = "picker enabled",
		Flag = "sirangel_picker_enabled",
		Default = autoPicker,
		Callback = function(value)
			autoPicker = value
		end,
	})
	pickSec:Button({
		Name = "apply words",
		Callback = function()
			local count = parseWords(pickerWords.Value)
			Library:Notification({ Name = "tracking " .. count .. " word(s)", Time = 2 })
		end,
	})
	pStatus = pickSec:Label({
		Name = "tracking " .. #PICKER_WORDS .. " word(s): " .. table.concat(PICKER_WORDS, ", "),
	})
	pickInfoSec:Label({
		Name = "Clicks visible result buttons whose text matches any tracked word.",
	})
	pickInfoSec:Label({
		Name = "Lower-listed words win when several buttons are visible.",
	})


	local mapSec = pickerPage:Section({ Name = "auto map picker", Side = 2 })

	local function safeRequire(module)
		if typeof(module) ~= "Instance" then return nil end
		local hadIdentity, previous = false, nil
		if type(setthreadidentity) == "function" and type(getthreadidentity) == "function" then
			local okId, id = pcall(getthreadidentity)
			if okId then
				hadIdentity = true
				previous = id
				pcall(setthreadidentity, 2)
			end
		end
		local ok, result = pcall(require, module)
		if hadIdentity then pcall(setthreadidentity, previous) end
		if ok then return result end
		return nil
	end

	local FALLBACK_MAPS = {
		"Arena", "Backrooms", "Big Backrooms", "Battleground", "Bridge",
		"Clash", "Construction", "Delta", "Docks", "Iceberg", "Legacy Docks",
		"Onyx", "Big Onyx", "Splash", "Studio", "Village", "Westown",
	}
	local MAP_NAMES, MAP_SET = {}, {}
	local mapDropdown

	local function addMapName(name)
		name = tostring(name or "")
		if name == "" or MAP_SET[name] then return false end
		MAP_SET[name] = true
		MAP_NAMES[#MAP_NAMES + 1] = name
		return true
	end

	local function discoverMaps()
		local added = 0
		local modules = ReplicatedStorage:FindFirstChild("Modules")
		local duelLibrary = modules and modules:FindFirstChild("DuelLibrary")
		local lib = safeRequire(duelLibrary)
		if type(lib) == "table" then

			local order = lib.MapOrder
			if type(order) ~= "table" and type(lib.GetReleasedMapOrder) == "function" then
				local okOrder, result = pcall(lib.GetReleasedMapOrder)
				if okOrder then order = result end
			end
			if type(order) == "table" then
				for _, name in ipairs(order) do
					if addMapName(name) then added += 1 end
				end
			end
			if type(lib.Maps) == "table" then
				local extra = {}
				for name in pairs(lib.Maps) do extra[#extra + 1] = tostring(name) end
				table.sort(extra)
				for _, name in ipairs(extra) do
					if addMapName(name) then added += 1 end
				end
			end
		end
		if #MAP_NAMES == 0 then
			for _, name in ipairs(FALLBACK_MAPS) do addMapName(name) end
		end
		return added
	end

	discoverMaps()
	local savedMaps = cfgGet("customMaps")
	if type(savedMaps) == "table" then
		for _, name in ipairs(savedMaps) do addMapName(name) end
	end

	local selectedMap
	local savedMap = cfgGet("map")
	if type(savedMap) == "string" and MAP_SET[savedMap] then
		selectedMap = savedMap
	elseif MAP_SET["Arena"] then
		selectedMap = "Arena"
	else
		selectedMap = MAP_NAMES[1]
	end
	local autoMap = false
	local savedAutoMap = cfgGet("autoMap")
	if savedAutoMap ~= nil then autoMap = savedAutoMap == true end
	local mapStatus
	mapDropdown = mapSec:Dropdown({
		Name = "map",
		Flag = "sirangel_map_choice",
		Items = MAP_NAMES,
		Default = selectedMap,
		Callback = function(value)
			selectedMap = value
			if mapStatus then mapStatus:SetText("map: " .. tostring(value)) end
		end,
	})
	local mapToggle = mapSec:Toggle({
		Name = "auto pick map",
		Flag = "sirangel_map_auto",
		Default = autoMap,
		Callback = function(value)
			autoMap = value
			if value and mapStatus then
				mapStatus:SetText("map: " .. tostring(selectedMap))
			end
		end,
	})
	local mapCustom = mapSec:Textbox({
		Name = "custom map name",
		Flag = "sirangel_map_custom",
		Placeholder = "e.g. Arena",
		Finished = true,
	})
	mapSec:Button({
		Name = "add custom map",
		Callback = function()
			local v = tostring(mapCustom.Value or ""):match("^%s*(.-)%s*$") or ""
			if v == "" then
				Library:Notification({ Name = "enter a map name first", Time = 2 })
				return
			end
			local exists = false
			for _, m in ipairs(MAP_NAMES) do
				if normalize(m) == normalize(v) then exists = true; v = m; break end
			end
			if not exists then addMapName(v) end
			mapDropdown:Refresh(MAP_NAMES)
			mapDropdown:Set(v)
			selectedMap = v
			mapCustom:Set("")
			if mapStatus then mapStatus:SetText("map: " .. v) end
			Library:Notification({ Name = "map added: " .. v, Time = 2 })
		end,
	})
	mapStatus = mapSec:Label({ Name = "map: " .. selectedMap .. " (" .. #MAP_NAMES .. " available)" })
	mapSec:Label({
		Name = "Reads the game's map list, so newly released maps appear here automatically.",
	})
	mapSec:Label({
		Name = "When the map vote opens, this clicks the map you chose.",
	})


	task.spawn(function()
		while uiRunning() do
			task.wait(20)
			if uiRunning() then
				local added = discoverMaps()
				if added > 0 and mapDropdown then
					mapDropdown:Refresh(MAP_NAMES)
					if MAP_SET[selectedMap] then mapDropdown:Set(selectedMap) end
					mapStatus:SetText("map: " .. tostring(selectedMap)
						.. " (" .. #MAP_NAMES .. " available)")
					Library:Notification({
						Name = added .. " new map(s) added to picker",
						Time = 3,
					})
				end
			end
		end
	end)


	do
	local buildExtras = function()
		local extrasPage = Window:Page({ Name = "extras" })
		local deviceSec = extrasPage:Section({ Name = "device spoofer", Side = 1 })
		local autoJoinSec = extrasPage:Section({ Name = "auto join", Side = 1 })
		local rankedSec = extrasPage:Section({ Name = "ranked auto ban", Side = 2 })

		local function priorityText(list)
			if type(list) ~= "table" or #list == 0 then return "none" end
			local shown = {}
			for index = 1, math.min(#list, 8) do shown[index] = list[index] end
			local text = table.concat(shown, " > ")
			if #list > 8 then
				text = text .. " > ... (+" .. (#list - 8) .. " more)"
			end
			return text
		end
		EXTRAS.priorityText = priorityText


		local deviceStatus = deviceSec:Label({ Name = _G.SIRANGEL_DEVICE_STATUS or "spoofer off" })
		local deviceDrop = deviceSec:Dropdown({
			Name = "spoof device",
			Flag = "sirangel_device_spoof",
			Items = EXTRAS.options,
			Default = EXTRAS.mode,
			Callback = function(value)
				EXTRAS.setMode(value)
				if deviceStatus then deviceStatus:SetText(_G.SIRANGEL_DEVICE_STATUS or "spoofer off") end
			end,
		})
		EXTRAS.deviceStatus = deviceStatus
		EXTRAS.deviceDrop = deviceDrop
		deviceSec:Button({
			Name = "apply spoof",
			Callback = function()
				EXTRAS.setMode(deviceDrop.Value or "off")
				if deviceStatus then deviceStatus:SetText(_G.SIRANGEL_DEVICE_STATUS or "icon spoof off") end
			end,
		})
		deviceSec:Button({
			Name = "restore device",
			Callback = function()
				EXTRAS.setMode("off")
				deviceDrop:Set("off")
				if deviceStatus then deviceStatus:SetText(_G.SIRANGEL_DEVICE_STATUS or "icon spoof off") end
			end,
		})
	deviceSec:Label({ Name = "changes only the player-list device icon (your Controls value). does NOT change real controls/input." })


		EXTRAS.autoJoin = cfgGet("autoJoinMatch") == true

		local RemotesRoot = ReplicatedStorage:FindFirstChild("Remotes")
		local ArcadeFolder = RemotesRoot and RemotesRoot:FindFirstChild("Arcade")
		local ArcadeJoin = ArcadeFolder and ArcadeFolder:FindFirstChild("Join")
		local ArenaConstants
		pcall(function()
			local modules = ReplicatedStorage:FindFirstChild("Modules")
			local constants = modules and modules:FindFirstChild("CONSTANTS")
			if constants then ArenaConstants = require(constants) end
		end)

		local function isArcadeServer()
			return type(ArenaConstants) == "table" and ArenaConstants.IS_ARCADE_SERVER == true
		end

		local function isInDuelNow()

			local function duelLive(duel)
				if not duel then return false end
				local okStatus, status = pcall(function() return duel:Get("Status") end)
				return not (okStatus and status == "GameOver")
			end
			if DuelController then
				local ok, duel = pcall(function() return DuelController:GetDuel(LP) end)
				if ok and duelLive(duel) then return true end
				local objects = rawget(DuelController, "Objects")
				if type(objects) == "table" then
					for _, obj in pairs(objects) do
						if (rawget(obj, "LocalDueler") or rawget(obj, "LocalFighter")) and duelLive(obj) then
							return true
						end
					end
				end
			end
			return false
		end

		local function fireArcadeJoin()
			if not (ArcadeJoin and ArcadeJoin:IsA("RemoteEvent")) then
				return false, "arcade join unavailable"
			end
			local ok = pcall(function() ArcadeJoin:FireServer() end)
			return ok, ok and "join sent" or "join failed"
		end
		EXTRAS.isArcade = isArcadeServer
		EXTRAS.inDuel = isInDuelNow
		EXTRAS.fireJoin = fireArcadeJoin

		local autoJoinStatus = autoJoinSec:Label({ Name = "autojoin: idle" })
		local autoJoinToggle = autoJoinSec:Toggle({
			Name = "auto join",
			Flag = "sirangel_auto_join",
			Default = EXTRAS.autoJoin,
			Callback = function(value) EXTRAS.autoJoin = value end,
		})
		EXTRAS.joinStatus = autoJoinStatus
		EXTRAS.joinToggle = autoJoinToggle
		autoJoinSec:Button({
			Name = "join now",
			Callback = function()
				local ok, msg = fireArcadeJoin()
				if autoJoinStatus then autoJoinStatus:SetText("autojoin: " .. tostring(msg)) end
				Library:Notification({ Name = tostring(msg), Time = 2 })
			end,
		})
		autoJoinSec:Label({ Name = "fires Remotes.Arcade.Join and rejoins when the current match ends." })


		EXTRAS.rankedOn = cfgGet("rankedAutoBan") == true
		local banWeapons = {}
		local savedRankedWeapons = cfgGet("rankedBanWeapons")
		if type(savedRankedWeapons) == "table" then
			for _, name in ipairs(savedRankedWeapons) do
				if type(name) == "string" and name ~= "" then banWeapons[#banWeapons + 1] = name end
			end
		end
		if #banWeapons == 0 then banWeapons = { "Sniper", "Distortion" } end
		EXTRAS.banWeapons = banWeapons
		local banMaps = {}
		local savedRankedMaps = cfgGet("rankedBanMaps")
		if type(savedRankedMaps) == "table" then
			for _, name in ipairs(savedRankedMaps) do
				if type(name) == "string" and name ~= "" then banMaps[#banMaps + 1] = name end
			end
		end
		EXTRAS.banMaps = banMaps

		local weaponList, mapList = EXTRAS.catalog(banWeapons, banMaps)

		local rankedStatus = rankedSec:Label({ Name = "ranked auto ban: idle" })
		local rankedToggle = rankedSec:Toggle({
			Name = "ranked auto ban",
			Flag = "sirangel_ranked_autoban",
			Default = EXTRAS.rankedOn,
			Callback = function(value) EXTRAS.rankedOn = value end,
		})
		EXTRAS.rankedStatus = rankedStatus
		EXTRAS.rankedToggle = rankedToggle

		local weaponStatus = rankedSec:Label({
			Name = "weapon priority: " .. priorityText(banWeapons),
		})
		local rankedWeaponDrop = rankedSec:Dropdown({
			Name = "weapons to ban (click in priority order)",
			Flag = "sirangel_ranked_weapons",
			Multi = true,
			Items = weaponList,
			Default = banWeapons,
			Callback = function(value)
				EXTRAS.banWeapons = value
				if weaponStatus then
					weaponStatus:SetText("weapon priority: " .. priorityText(value))
				end
			end,
		})
		EXTRAS.weaponBox = rankedWeaponDrop
		EXTRAS.weaponDrop = rankedWeaponDrop
		rankedSec:Button({
			Name = "clear weapon bans",
			Callback = function()
				rankedWeaponDrop:Set({})
				Library:Notification({ Name = "weapon bans cleared", Time = 2 })
			end,
		})

		local mapStatus = rankedSec:Label({
			Name = "map priority: " .. priorityText(banMaps),
		})
		local rankedMapDrop = rankedSec:Dropdown({
			Name = "maps to ban (click in priority order)",
			Flag = "sirangel_ranked_maps",
			Multi = true,
			Items = mapList,
			Default = banMaps,
			Callback = function(value)
				EXTRAS.banMaps = value
				if mapStatus then
					mapStatus:SetText("map priority: " .. priorityText(value))
				end
			end,
		})
		EXTRAS.mapBox = rankedMapDrop
		EXTRAS.mapDrop = rankedMapDrop
		rankedSec:Button({
			Name = "clear map bans",
			Callback = function()
				rankedMapDrop:Set({})
				Library:Notification({ Name = "map bans cleared", Time = 2 })
			end,
		})
		rankedSec:Label({
			Name = "picks every weapon/map from the game data. click the maps in the order you want them banned: the first one is banned first when several maps show up.",
		})


		task.spawn(function()
			while uiRunning() do
				task.wait(1)
				if uiRunning() and EXTRAS.deviceStatus then
					EXTRAS.deviceStatus:SetText(_G.SIRANGEL_DEVICE_STATUS or "spoofer off")
				end
			end
		end)
	end
	buildExtras()
	end


	local settingsPage = nil
	local configSec = nil

	local configStateLabel
	local autoLoadToggle, silentToggle

	local function collectConfig()
		local loadout = {}
		for slot = 1, 4 do loadout[slot] = SELECTED[slot] end
		return {
			version = 1,
			style = styleDropdown.Value,
			gameEnabled = not _G.SIRANGEL_STOP,
			autoLoadout = autoLoadout,
			loadout = loadout,
			customMaps = MAP_NAMES,
			map = selectedMap,
			autoMap = autoMap,
			queueMode = SELECTED_QUEUE,
			queueModes = QUEUE_MODES,
			autoQueue = autoQueue,
			pickerEnabled = autoPicker,
			pickerWords = PICKER_WORDS,
			modDetectorEnabled = modDetectorEnabled,
			modDetectorAction = modDetectorAction,
			modDetectorRoles = modDetectorRoles,
			modDetectorGroupId = MOD_GROUP_ID,
			modFriendDetectorEnabled = modFriendDetectorEnabled,
			statsDetectorEnabled = statsDetectorEnabled,
			statsDetectorAction = statsDetectorAction,
			statsMinLevel = statsMinLevel,
			statsMinElo = statsMinElo,
			statsMinWinstreak = statsMinWinstreak,
			statsMinWins = statsMinWins,
			hackerDetectorEnabled = hackerDetectorEnabled,
			hackerDetectorAction = hackerDetectorAction,
			hackerSpeedThreshold = hackerSpeedThreshold,
			hackerSpeedDuration = hackerSpeedDuration,
			deviceSpoof = EXTRAS.mode,
			autoJoinMatch = EXTRAS.autoJoin,
			rankedAutoBan = EXTRAS.rankedOn,
			rankedBanWeapons = EXTRAS.banWeapons,
			rankedBanMaps = EXTRAS.banMaps,
		}
	end

	local function autoloadData()
		return {
			autoLoad = autoLoadConfig,
			silentLoad = silentLoad,
			version = 1,
			savedAt = os.time(),
		}
	end

	local function configSignature(data)
		local function join(list)
			return type(list) == "table" and table.concat(list, "\1") or ""
		end
		return table.concat({
			tostring(data.style),
			tostring(data.gameEnabled ~= nil and data.gameEnabled or data.aiEnabled),
			tostring(data.autoLoadout),
			join(data.loadout),
			join(data.customMaps),
			tostring(data.map),
			tostring(data.autoMap),
			tostring(data.queueMode),
			join(data.queueModes),
			tostring(data.autoQueue),
			tostring(data.pickerEnabled),
			join(data.pickerWords),
			tostring(data.modDetectorEnabled),
			tostring(data.modDetectorAction),
			join(data.modDetectorRoles),
			tostring(data.modDetectorGroupId),
			tostring(data.modFriendDetectorEnabled),
			tostring(data.statsDetectorEnabled),
			tostring(data.statsDetectorAction),
			tostring(data.statsMinLevel),
			tostring(data.statsMinElo),
			tostring(data.statsMinWinstreak),
			tostring(data.statsMinWins),
			tostring(data.hackerDetectorEnabled),
			tostring(data.hackerDetectorAction),
			tostring(data.hackerSpeedThreshold),
			tostring(data.hackerSpeedDuration),
			tostring(data.deviceSpoof),
			tostring(data.autoJoinMatch),
			tostring(data.rankedAutoBan),
			join(data.rankedBanWeapons),
			join(data.rankedBanMaps),
		}, "\2")
	end

	saveConfigNow = function()
		if type(writefile) ~= "function" then
			if configStateLabel then configStateLabel:SetText("file API unavailable") end
			return false
		end
		local data = collectConfig()
		local auto = autoloadData()
		local okConfig = writeJsonFile(CONFIG_FILE, data)
		local okAuto = writeJsonFile(AUTOLOAD_FILE, auto)
		if not (okConfig and okAuto) then
			local okBundle = writeJsonFile(CONFIG_SINGLE, { config = data, autoload = auto })
			okConfig = okConfig or okBundle
			okAuto = okAuto or okBundle
		end
		if configStateLabel then
			configStateLabel:SetText((okConfig and okAuto and "saved " or "save failed ")
				.. os.date("%H:%M:%S") .. "\n" .. CONFIG_FOLDER)
		end
		return okConfig and okAuto
	end

	applyConfigFromFileNow = function(notify)
		local data = readJsonFile(CONFIG_FILE)
		local auto = readJsonFile(AUTOLOAD_FILE)
		if type(data) ~= "table" then
			local bundled = readJsonFile(CONFIG_SINGLE)
			if type(bundled) == "table" then
				data = type(bundled.config) == "table" and bundled.config or bundled
				if type(bundled.autoload) == "table" then auto = bundled.autoload end
			end
		end
		if type(auto) == "table" then
			autoLoadConfig = auto.autoLoad ~= false
			silentLoad = auto.silentLoad == true
			if autoLoadToggle then autoLoadToggle:Set(autoLoadConfig) end
			if silentToggle then silentToggle:Set(silentLoad) end
		end
		if type(data) ~= "table" then
			if notify then
				Library:Notification({ Name = "no saved config found", Time = 2 })
			end
			return false
		end

		if type(data.style) == "string" then styleDropdown:Set(data.style) end
		local en = data.gameEnabled; if en == nil then en = data.aiEnabled end
		if en ~= nil then gameToggle:Set(en == true) end
		if data.autoLoadout ~= nil then loadoutAuto:Set(data.autoLoadout == true) end
		if type(data.loadout) == "table" then
			for slot = 1, 4 do
				local wanted = data.loadout[slot]
				if type(wanted) == "string" then slotDropdowns[slot]:Set(wanted) end
			end
		end
		if type(data.customMaps) == "table" then
			for _, name in ipairs(data.customMaps) do addMapName(name) end
			mapDropdown:Refresh(MAP_NAMES)
		end
		if type(data.map) == "string" and MAP_SET[data.map] then
			mapDropdown:Set(data.map)
		end
		if data.autoMap ~= nil then mapToggle:Set(data.autoMap == true) end
		if type(data.queueModes) == "table" then
			for _, mode in ipairs(data.queueModes) do addQueueMode(mode) end
			queueDropdown:Refresh(QUEUE_MODES)
		end
		if type(data.queueMode) == "string" and data.queueMode ~= "" then
			addQueueMode(data.queueMode)
			queueDropdown:Refresh(QUEUE_MODES)
			queueDropdown:Set(data.queueMode)
		end
		if data.autoQueue ~= nil then autoQueueToggle:Set(data.autoQueue == true) end
		if type(data.pickerWords) == "table" then
			local words = {}
			for _, word in ipairs(data.pickerWords) do
				local norm = normalize(word)
				if norm ~= "" then words[#words + 1] = norm end
			end
			if #words > 0 then
				pickerWords:Set(table.concat(words, ", "))
			end
		end
		if data.pickerEnabled ~= nil then pickerToggle:Set(data.pickerEnabled == true) end

		if data.modDetectorEnabled ~= nil then modEnabledToggle:Set(data.modDetectorEnabled == true) end
		if type(data.modDetectorAction) == "string" then modActionDrop:Set(data.modDetectorAction) end
		if type(data.modDetectorRoles) == "table" then modRolesDrop:Set(data.modDetectorRoles) end
		if type(data.modDetectorGroupId) == "number" and data.modDetectorGroupId > 0 then MOD_GROUP_ID = data.modDetectorGroupId end
		if data.modFriendDetectorEnabled ~= nil then modFriendToggle:Set(data.modFriendDetectorEnabled == true) end

		if data.statsDetectorEnabled ~= nil then statsEnabledToggle:Set(data.statsDetectorEnabled == true) end
		if type(data.statsDetectorAction) == "string" then statsActionDrop:Set(data.statsDetectorAction) end
		if type(data.statsMinLevel) == "number" then minLevelBox:Set(tostring(math.floor(data.statsMinLevel))) end
		if type(data.statsMinElo) == "number" then minEloBox:Set(tostring(math.floor(data.statsMinElo))) end
		if type(data.statsMinWinstreak) == "number" then minStreakBox:Set(tostring(math.floor(data.statsMinWinstreak))) end
		if type(data.statsMinWins) == "number" then minWinsBox:Set(tostring(math.floor(data.statsMinWins))) end

		if data.hackerDetectorEnabled ~= nil then hackerEnabledToggle:Set(data.hackerDetectorEnabled == true) end
		if type(data.hackerDetectorAction) == "string" then hackerActionDrop:Set(data.hackerDetectorAction) end
		if type(data.hackerSpeedThreshold) == "number" then hackerSpeedBox:Set(tostring(math.floor(data.hackerSpeedThreshold))) end
		if type(data.hackerSpeedDuration) == "number" then hackerDurationBox:Set(tostring(data.hackerSpeedDuration)) end

		if type(data.deviceSpoof) == "string" then
			EXTRAS.deviceDrop:Set(data.deviceSpoof)
			EXTRAS.setMode(data.deviceSpoof)
		end
		if data.autoJoinMatch ~= nil then EXTRAS.joinToggle:Set(data.autoJoinMatch == true) end
		if data.rankedAutoBan ~= nil then EXTRAS.rankedToggle:Set(data.rankedAutoBan == true) end
		if type(data.rankedBanWeapons) == "table" then
			EXTRAS.weaponDrop:Set(data.rankedBanWeapons)
		end
		if type(data.rankedBanMaps) == "table" then
			EXTRAS.mapDrop:Set(data.rankedBanMaps)
		end

		if notify then
			Library:Notification({ Name = "config loaded", Time = 2 })
		end
		return true
	end

	local function buildConfigSection()
		configSec:Label({ Name = "workspace folder" }):SetText("workspace: " .. CONFIG_FOLDER)
		configSec:Label({ Name = "config.json stores style, loadout, auto loadout, map + auto map, queue + auto queue, picker words, detector settings." })
		configSec:Label({ Name = "autoload.json stores auto load config + silent load." })
	configSec:Button({
		Name = "save config now",
		Callback = function()
			local ok = saveConfigNow()
			Library:Notification({
				Name = ok and "config saved" or "config save failed",
				Time = 2,
			})
		end,
	})
	configSec:Button({
		Name = "load config now",
		Callback = function()
			applyConfigFromFileNow(true)
		end,
	})
	configStateLabel = configSec:Label({
		Name = configFileApi and "file API ready" or "file API unavailable - settings will not persist",
	})

	autoLoadToggle = configSec:Toggle({
		Name = "auto load config",
		Flag = "sirangel_autoload_config",
		Default = autoLoadConfig,
		Callback = function(value)
			autoLoadConfig = value
			applyConfig = value
		end,
	})
	silentToggle = configSec:Toggle({
		Name = "silent load",
		Flag = "sirangel_silent_load",
		Default = silentLoad,
		Callback = function(value)
			silentLoad = value
		end,
	})
	configSec:Label({ Name = "auto load config applies the saved file when the script starts." })
	configSec:Label({ Name = "silent load keeps the menu closed on start; RightShift opens it." })
		configSec:Label({ Name = "changes auto-save to the workspace folder; save config now writes instantly." })
	end


	task.spawn(function()
		local lastSignature
		while uiRunning() do
			task.wait(1.5)
			if uiRunning() then
				local data = collectConfig()
				local signature = configSignature(data)
				if signature ~= lastSignature then
					lastSignature = signature
					if type(writefile) == "function" then
						local okConfig = writeJsonFile(CONFIG_FILE, data)
						local okAuto = writeJsonFile(AUTOLOAD_FILE, autoloadData())
						if not (okConfig and okAuto) then
							writeJsonFile(CONFIG_SINGLE, {
								config = data,
								autoload = autoloadData(),
							})
						end
					end
				end
			end
		end
	end)


	local lastApply = 0
	local lastAutoWindow = false
	local autoAttempts = 0

	local function chosenLoadout()
		local chosen = {}
		for slot = 1, 4 do
			local class = classNameFor(slot)
			chosen[slot] = resolve(SELECTED[slot], class) or defaultForClass(class)
		end
		return chosen
	end

	local function aheadOfTime()
		if not (DuelController and pickAhead) then return false end
		local gotDuel, duel = pcall(function() return DuelController:GetDuel(LP) end)
		if not (gotDuel and duel and duel.LocalDueler) then return false end
		local gotTurn, turn = pcall(function() return duel.LocalDueler:GetStaggeredSpawnsTurn() end)
		return gotTurn and turn == true
	end

	applyLoadout = function(reason)
		local manual = reason == "manual"
		if not manual and not autoLoadout then return end
		if not uiRunning() then return end
		if os.clock() - lastApply < 0.35 then return end


		local data = fighterData()
		local window = type(data) == "table" and data.CanPickWeapons == true
		local ahead = aheadOfTime()
		if not manual and not window and not ahead then return end
		if not pickWeapons and not pickAhead then return end

		local chosen = chosenLoadout()
		local signature = table.concat(chosen, "|")


		if not manual and window and signature == serverLoadout() then return end

		local usedRemote = pickWeapons
		if ahead and not window and pickAhead then
			usedRemote = pickAhead
		end
		if not usedRemote then return end

		lastApply = os.clock()
		local ok = pcall(function() usedRemote:FireServer(chosen) end)
		local summary = table.concat(chosen, " | ")

		loadoutStatusText = (ok and "Applied " or "Failed ") .. tostring(reason) .. "\n" .. summary
		loadoutSummaryText = "chosen: " .. summary
		if manual and uiRunning() then
			Library:Notification({
				Name = ok and "loadout applied" or "loadout failed",
				Time = 2,
			})
		end
	end


	task.spawn(function()
		while uiRunning() do
			if autoLoadout then
				local data = fighterData()
				local window = type(data) == "table" and data.CanPickWeapons == true
				if window and not lastAutoWindow then autoAttempts = 0 end
				if window then
					local signature = table.concat(chosenLoadout(), "|")
					if autoAttempts < 4 and serverLoadout() ~= signature then
						autoAttempts += 1
						applyLoadout("auto")
					end
				end
				lastAutoWindow = window
			end
			task.wait(0.4)
		end
	end)

	loadoutAuto:Set(autoLoadout)

	local hooked = setmetatable({}, { __mode = "k" })
	local function hookFighter(fighter)
		if type(fighter) ~= "table" or type(fighter.Get) ~= "function" then return end
		if hooked[fighter] then return end
		hooked[fighter] = true
		pcall(function()
			fighter:GetDataChangedSignal("CanPickWeapons"):Connect(function(value)
				if value and uiRunning() then
					task.delay(0.1, function()
						if uiRunning() then applyLoadout("pick window") end
					end)
				end
			end)
		end)
		local ok, canPick = pcall(function() return fighter:Get("CanPickWeapons") end)
		if ok and canPick then applyLoadout("fighter ready") end
	end
	if FighterController and FighterController.ObjectAdded then
		FighterController.ObjectAdded:Connect(function(...)
			if not uiRunning() then return end
			for _, candidate in ipairs(table.pack(...)) do hookFighter(candidate) end
		end)
	end
	LP.CharacterAdded:Connect(function()
		if not uiRunning() then return end
		task.delay(0.5, function()
			if not uiRunning() then return end
			local fighter = FighterController and FighterController.LocalFighter
			if fighter then hookFighter(fighter) else applyLoadout("respawn") end
		end)
	end)
	if DuelController and DuelController.LocalPlayerJoinedDuel then
		DuelController.LocalPlayerJoinedDuel:Connect(function()
			if not uiRunning() then return end
			task.delay(0.5, function()
				if not uiRunning() then return end
				local fighter = FighterController and FighterController.LocalFighter
				if fighter then hookFighter(fighter) else applyLoadout("joined duel") end
			end)
		end)
	end
	task.delay(1, function()
		if not uiRunning() then return end
		local fighter = FighterController and FighterController.LocalFighter
		if fighter then hookFighter(fighter) else applyLoadout("startup") end
	end)


	local tracked, bound = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
	local activeSpamTarget = nil
	local camera = workspace.CurrentCamera

	local function isTrulyVisible(v)
		if not (v and v:IsDescendantOf(game) and v.Visible and v.TextTransparency < 1) then
			return false
		end
		local p, s = v.AbsolutePosition, v.AbsoluteSize
		local screenSize = camera.ViewportSize
		if s.X <= 10 or s.Y <= 10 then return false end
		if p.X < 0 or p.Y < 0 or p.X + s.X > screenSize.X or p.Y + s.Y > screenSize.Y then
			return false
		end
		local parent = v.Parent
		while parent and parent:IsA("GuiObject") do
			if not parent.Visible then return false end
			parent = parent.Parent
		end
		return true
	end

	local function matchedWord(v)
		local txt = normalize(v.Text)
		for i, word in ipairs(PICKER_WORDS) do
			if txt == word then return i end
		end
		return nil
	end

	local function spamClick(v)
		while uiRunning() and autoPicker and isTrulyVisible(v) and activeSpamTarget == v do
			local p, s = v.AbsolutePosition, v.AbsoluteSize
			local x, y = p.X + s.X / 2, p.Y + s.Y / 2 + 36
			VIM:SendMouseButtonEvent(x, y, 0, true, game, 1)
			VIM:SendMouseButtonEvent(x, y, 0, false, game, 1)
			task.wait(0.05)
		end
		if activeSpamTarget == v then activeSpamTarget = nil end
	end

	local function evaluatePicker()
		if not uiRunning() then return end
		local best, bestIndex = nil, 99
		for v, _ in pairs(tracked) do
			if isTrulyVisible(v) then
				local idx = matchedWord(v)
				if idx and idx < bestIndex then best, bestIndex = v, idx end
			end
		end
		if best and activeSpamTarget ~= best then
			activeSpamTarget = best
			task.spawn(spamClick, best)
		elseif not best and activeSpamTarget then
			activeSpamTarget = nil
		end
	end

	local function bindTracking(v)
		if not (v:IsA("TextLabel") or v:IsA("TextButton")) or bound[v] then return end
		bound[v] = true
		local function refresh()
			if not uiRunning() then return end
			if matchedWord(v) then tracked[v] = true else tracked[v] = nil end
			evaluatePicker()
		end
		v:GetPropertyChangedSignal("Text"):Connect(refresh)
		v:GetPropertyChangedSignal("Visible"):Connect(evaluatePicker)
		v:GetPropertyChangedSignal("AbsolutePosition"):Connect(evaluatePicker)
		refresh()
	end
	for _, desc in ipairs(LP.PlayerGui:GetDescendants()) do bindTracking(desc) end
	LP.PlayerGui.DescendantAdded:Connect(function(v)
		task.defer(function()
			if uiRunning() then bindTracking(v) end
		end)
	end)

	parseWords(pickerWords.Value)


	local function guiClick(gui)
		if not gui then return end
		local button = gui
		while button and not button:IsA("GuiButton") do
			button = button.Parent
		end
		if button then
			if type(firesignal) == "function" then
				pcall(function() firesignal(button.Activated) end)
				pcall(function() firesignal(button.MouseButton1Click) end)
			end
		end
		local target = button or gui
		local p, s = target.AbsolutePosition, target.AbsoluteSize
		if s.X > 2 and s.Y > 2 then
			local x, y = p.X + s.X / 2, p.Y + s.Y / 2
			VIM:SendMouseButtonEvent(x, y, 0, true, game, 1)
			VIM:SendMouseButtonEvent(x, y, 0, false, game, 1)
		end
	end

	local function mapVoteScope()
		local voting
		for _, v in ipairs(LP.PlayerGui:GetDescendants()) do
			if v.Name == "Voting" then voting = v; break end
		end
		if not voting then return nil end
		local maps = voting:FindFirstChild("Maps")
		if not maps then return nil end
		local list = maps:FindFirstChild("MapsList")
		local center = maps:FindFirstChild("MapsCenter")
		if (list and list.Visible) or (center and center.Visible) then
			return maps
		end
		return nil
	end

	local function clickMapIn(scope, wanted)
		local loose
		for _, v in ipairs(scope:GetDescendants()) do
			if (v:IsA("TextLabel") or v:IsA("TextButton")) and isTrulyVisible(v) then
				local ok, text = pcall(function() return v.Text end)
				if ok and type(text) == "string" then
					local norm = normalize(text)
					if norm == wanted then
						guiClick(v)
						return true
					elseif not loose and norm == "map" .. wanted then
						loose = v
					end
				end
			end
		end
		if loose then
			guiClick(loose)
			return true
		end
		return false
	end

	task.spawn(function()
		local lastMapClick = 0
		while uiRunning() do
			if autoMap then
				local now = os.clock()
				local scope = mapVoteScope()
				if scope and now - lastMapClick > 0.75 then
					local wanted = normalize(selectedMap)
					if wanted ~= "" and clickMapIn(scope, wanted) then
						lastMapClick = now
						if mapStatus then
							mapStatus:SetText("voted: " .. tostring(selectedMap))
						end
					end
				end
			end
			task.wait(0.35)
		end
	end)


	do
	local buildVoting = function()
	local function findVisibleVoting()
		for _, v in ipairs(LP.PlayerGui:GetDescendants()) do
			if v.Name == "Voting" and v:IsA("GuiObject") and v.Visible then
				local parent = v.Parent
				if not parent or not parent:IsA("GuiObject") or parent.Visible then
					return v
				end
			end
		end
		return nil
	end

	local function rankedCaption(inst)
		for _, d in ipairs(inst:GetDescendants()) do
			if d:IsA("TextLabel") and d.Text ~= "" and string.lower(d.Text) ~= "chance" then
				return d.Text
			end
		end
		return inst.Name
	end

	local function rankedMatches(caption, list)
		local cap = normalize(caption)
		if cap == "" then return false end
		for _, target in ipairs(list) do
			local wanted = normalize(target)
			if wanted ~= "" and string.find(cap, wanted, 1, true) ~= nil then
				return true
			end
		end
		return false
	end

	local function rankedIsBanned(slot)
		for _, d in ipairs(slot:GetDescendants()) do
			if (d.Name == "Banned" or d.Name == "BanIcon") and d:IsA("GuiObject") and d.Visible then
				return true
			end
		end
		return false
	end

	local function rankedRemaining(voting)
		local rb = voting:FindFirstChild("RemainingBans")
		local container = rb and rb:FindFirstChild("Container")
		if not container then return nil end
		local count = 0
		for _, child in ipairs(container:GetChildren()) do
			if child:IsA("GuiObject") and child.Visible then count += 1 end
		end
		return count
	end

	local function rankedWeaponSlots(voting)
		local weapons = voting:FindFirstChild("Weapons")
		if not (weapons and weapons:IsA("GuiObject") and weapons.Visible) then return {} end
		local container = weapons:FindFirstChild("Container") or weapons
		local list = container:FindFirstChild("List") or container
		local inner = list:FindFirstChild("Container") or list
		local slots = {}
		for _, child in ipairs(inner:GetChildren()) do
			if child:IsA("GuiObject") then slots[#slots + 1] = child end
		end
		return slots
	end

	local function rankedMapSlots(voting)
		local maps = voting:FindFirstChild("Maps")
		if not (maps and maps:IsA("GuiObject") and maps.Visible) then return {} end
		local list = maps:FindFirstChild("MapsList")
		local outer = list and (list:FindFirstChild("Container") or list)
		local slots = {}
		local function collect(node)
			if not node then return false end
			local added = false
			for _, child in ipairs(node:GetChildren()) do
				if child:IsA("GuiObject") then
					slots[#slots + 1] = child
					added = true
				end
			end
			return added
		end
		if outer then
			for _, name in ipairs({ "Maximized", "Minimized", "Centerer", "MapsCenter" }) do
				local inner = outer:FindFirstChild(name) or maps:FindFirstChild(name)
				if collect(inner) then return slots end
			end
			if collect(outer) then return slots end
		end
		collect(maps:FindFirstChild("MapsCenter"))
		return slots
	end

	local function rankedHasVoteChance(slots)
		for _, slot in ipairs(slots) do
			for _, d in ipairs(slot:GetDescendants()) do
				if d:IsA("TextLabel") and string.match(d.Text, "%d+%%") then
					return true
				end
			end
		end
		return false
	end

	local function rankedFireConnections(inst)
		if type(getconnections) ~= "function" then return 0 end
		local fired = 0
		for _, signalName in ipairs({ "MouseButton1Click", "MouseButton1Up", "Activated", "MouseButton2Click" }) do
			local signal = inst[signalName]
			if signal then
				pcall(function()
					for _, conn in ipairs(getconnections(signal)) do
						conn:Fire()
						fired += 1
					end
				end)
			end
		end
		return fired
	end

	local function rankedPress(slot)
		local fired = rankedFireConnections(slot)
		if fired == 0 then
			for _, d in ipairs(slot:GetDescendants()) do
				if d:IsA("GuiButton") then fired += rankedFireConnections(d) end
			end
		end
		if fired == 0 then
			local ok = pcall(guiClick, slot)
			if ok then return true end
		end
		return fired > 0
	end

	local function rankedPriority(list, caption)
		local cap = normalize(caption)
		if cap == "" then return #list + 1 end

		for index, target in ipairs(list) do
			if normalize(target) == cap then return index end
		end
		for index, target in ipairs(list) do
			local wanted = normalize(target)
			if wanted ~= "" and string.find(cap, wanted, 1, true) ~= nil then
				return index
			end
		end
		return #list + 1
	end

	local function rankedByPriority(slots, list)
		local entries = {}
		for index, slot in ipairs(slots) do
			local caption = rankedCaption(slot)
			local priority = rankedPriority(list, caption)
			entries[index] = {
				slot = slot,
				caption = caption,
				priority = priority,

				exact = priority <= #list and normalize(caption) == normalize(list[priority]),
			}
		end
		table.sort(entries, function(a, b)
			if a.priority ~= b.priority then return a.priority < b.priority end
			if a.exact ~= b.exact then return a.exact end
			return a.caption < b.caption
		end)
		local ordered = {}
		for index, entry in ipairs(entries) do ordered[index] = entry.slot end
		return ordered
	end


	EXTRAS.rankPriority = rankedPriority
	EXTRAS.rankMatch = rankedMatches

	local rankedAttempts = {}
	local function rankedBanList(voting, slots, list, label)
		if #list == 0 or #slots == 0 then return 0 end
		local remaining = rankedRemaining(voting)
		if remaining == 0 then return 0 end
		local pressed = 0
		for _, slot in ipairs(rankedByPriority(slots, list)) do

			if rankedRemaining(voting) == 0 then break end
			local caption = rankedCaption(slot)
			if rankedMatches(caption, list) and not rankedIsBanned(slot) then
				local key = normalize(caption)
				local tries = rankedAttempts[key] or 0
				if tries < 3 then
					rankedAttempts[key] = tries + 1
					if rankedPress(slot) then
						pressed += 1
						if EXTRAS.rankedStatus then
							EXTRAS.rankedStatus:SetText("banned " .. label .. ": " .. tostring(caption))
						end
						task.wait(0.35)
					else
						task.wait(0.2)
					end
				end
			end
		end
		return pressed
	end

	task.spawn(function()
		local votingSeen = false
		while uiRunning() do
			task.wait(0.45)
			if uiRunning() then
				local voting = findVisibleVoting()
				if EXTRAS.rankedOn and voting then
					votingSeen = true
					local weapons = rankedWeaponSlots(voting)
					if #weapons > 0 then
						rankedBanList(voting, weapons, EXTRAS.banWeapons, "weapon")
					else
						local maps = rankedMapSlots(voting)
						if #maps > 0 and not rankedHasVoteChance(maps) then
							rankedBanList(voting, maps, EXTRAS.banMaps, "map")
						end
					end
				elseif votingSeen and not voting then
					votingSeen = false
					rankedAttempts = {}
					if EXTRAS.rankedStatus then EXTRAS.rankedStatus:SetText("ranked auto ban: waiting for voting") end
				end
			end
		end
	end)


	task.spawn(function()
		local lastJoinAt = 0
		while uiRunning() do
			task.wait(0.5)
			if uiRunning() then
				if EXTRAS.autoJoin and EXTRAS.isArcade() then
					if EXTRAS.inDuel() then
						if EXTRAS.joinStatus then EXTRAS.joinStatus:SetText("autojoin: in match") end
					elseif os.clock() - lastJoinAt >= 3 then
						lastJoinAt = os.clock()
						local ok, msg = EXTRAS.fireJoin()
						if EXTRAS.joinStatus then
							EXTRAS.joinStatus:SetText("autojoin: " .. tostring(msg))
						end
					end
				elseif EXTRAS.joinStatus then
					EXTRAS.joinStatus:SetText(EXTRAS.autoJoin
						and "autojoin: waiting for arcade server"
						or "autojoin: off")
				end
			end
		end
	end)
	end
	buildVoting()
	end

	local function resultsVisible()
		for v, _ in pairs(tracked) do
			if isTrulyVisible(v) then return true end
		end
		return false
	end

	local function inLobby()
		if not canPickNow() then return false end
		if resultsVisible() then return false end
		if DuelController then
			local ok, duel = pcall(function() return DuelController:GetDuel(LP) end)
			if ok and duel and duel.LocalDueler then return false end
		end
		return true
	end

	fireQueue = function()
		if not Matchmaking then return false end
		local ok = pcall(function() Matchmaking:QueueInto(SELECTED_QUEUE) end)
		return ok
	end

	task.spawn(function()
		while uiRunning() do
			if autoQueue then
				pcall(fireQueue)
			end
			task.wait(3)
		end
	end)


	task.spawn(function()
		while uiRunning() do
			task.wait(5)
			if uiRunning() and modDetectorEnabled then
				for _, plr in ipairs(Players:GetPlayers()) do
					checkPlayerForMod(plr)
				end
			end
		end
	end)
	Players.PlayerAdded:Connect(function(plr)
		task.delay(2, function()
			if uiRunning() then checkPlayerForMod(plr) end
		end)
	end)


	task.spawn(function()
		local cached = loadCachedStaffIds()
		if cached > 0 and modFriendStatus then
			modFriendStatus:SetText("friends: loaded cached staff ids " .. tostring(cached))
		end
		refreshStaffIdsFromGroup()
	end)


	task.spawn(function()
		local last = os.clock()
		while uiRunning() do
			local now = os.clock()
			local dt = math.clamp(now - last, 0.05, 1)
			last = now
			if uiRunning() and hackerDetectorEnabled then
				for _, plr in ipairs(Players:GetPlayers()) do
					checkPlayerHacker(plr, dt)
				end
			end
			task.wait(0.35)
		end
	end)
	Players.PlayerRemoving:Connect(function(plr)
		hackerStates[plr] = nil
	end)
	task.spawn(function()
		while uiRunning() do
			task.wait(8)
			if uiRunning() and modFriendDetectorEnabled then
				for _, plr in ipairs(Players:GetPlayers()) do
					task.spawn(checkPlayerForStaffFriends, plr)
					task.wait(0.2)
				end
			end
		end
	end)
	Players.PlayerAdded:Connect(function(plr)
		task.delay(4, function()
			if uiRunning() then checkPlayerForStaffFriends(plr) end
		end)
	end)

	task.spawn(function()
		while uiRunning() do
			task.wait(4)
			if uiRunning() and statsDetectorEnabled then
				for _, plr in ipairs(Players:GetPlayers()) do
					checkPlayerStats(plr)
				end
			end
		end
	end)
	Players.PlayerAdded:Connect(function(plr)
		task.delay(3, function()
			if uiRunning() then checkPlayerStats(plr) end
		end)
	end)


	pcall(function() Window:InitWindow() end)

	pcall(function()
		if not UIS.TouchEnabled then return end

		local btn = Instance.new("TextButton")
		btn.Name = "sirangel_mobile_toggle"
		btn.AnchorPoint = Vector2.new(1, 0.5)
		btn.Position = UDim2.new(1, -10, 0.35, 0)
		btn.Size = UDim2.fromOffset(48, 48)
		btn.BackgroundColor3 = Color3.fromRGB(21, 21, 21)
		btn.BorderSizePixel = 0
		btn.TextColor3 = Color3.fromRGB(176, 188, 240)
		btn.Font = Enum.Font.Code
		btn.TextSize = 14
		btn.ZIndex = 1000
		btn.Text = "menu"

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 8)
		corner.Parent = btn

		btn.Activated:Connect(function()
			Window:SetOpen(not Window.IsOpen)
		end)

		btn.Parent = Library.Holder
	end)


	EXTRAS.setMode(EXTRAS.mode)


	pcall(function()
		local pages = (Window and Window.Pages) or {}
		local found = {}
		for _, p in ipairs(pages) do
			if p and tostring(p.Name):lower() == "settings" then
				found[#found + 1] = p
			end
		end

		local keep = found[1]
		for _, p in ipairs(found) do
			local builtin = false
			pcall(function()
				local root = p.Page or p.Container or p.Holder
				if root and typeof(root) == "Instance" then
					for _, d in ipairs(root:GetDescendants()) do
						if (d:IsA("TextLabel") or d:IsA("TextButton")) then
							local t = string.lower(tostring(d.Text or ""))
							if t == "menu" or t == "effects" or t == "theme" or t == "watermarks" then
								builtin = true
								break
							end
						end
					end
				end
			end)
			if builtin then keep = p break end
		end
		settingsPage = keep

		for _, p in ipairs(found) do
			if p ~= keep then
				for _, key in ipairs({"Tab","Container","Page","Holder","Button","Frame","ScrollingFrame","Left","Right"}) do
					pcall(function()
						local obj = p[key]
						if obj and typeof(obj) == "Instance" then obj:Destroy() end
					end)
				end
			end
		end
		local newPages = {}
		local kept = false
		for _, p in ipairs(pages) do
			if p and tostring(p.Name):lower() == "settings" then
				if (not kept) and p == keep then
					newPages[#newPages + 1] = p
					kept = true
				end
			else
				newPages[#newPages + 1] = p
			end
		end
		Window.Pages = newPages
	end)

	if settingsPage then
		local hasConfig = false
		pcall(function()
			if type(settingsPage.Sections) == "table" then
				for _, sec in ipairs(settingsPage.Sections) do
					if tostring(sec.Name or sec.Title or ""):lower() == "config" then hasConfig = true break end
				end
			end
		end)
		if not hasConfig then
			configSec = settingsPage:Section({ Name = "config", Side = 1 })
			pcall(buildConfigSection)
		end
	else
		settingsPage = Window:Page({ Name = "settings" })
		configSec = settingsPage:Section({ Name = "config", Side = 1 })
		pcall(buildConfigSection)
	end

	if styleToApply then
		task.spawn(function()
			for _ = 1, 120 do
				if not uiRunning() then return end
				if gameBridgeReady() then
					local current = getMode()
					if current ~= styleToApply then setMode(styleToApply) end
					return
				end
				task.wait(0.5)
			end
		end)
	end


	if silentLoad then
		pcall(function() Window:SetOpen(false) end)
	end

	if configStateLabel and configFileApi then
		configStateLabel:SetText((applyConfig and "loaded saved config" or "config load disabled")
			.. "\n" .. CONFIG_FOLDER)
	end

	_G.SIRANGEL_UI_ELEMENTS = {
		Window = Window,
		Enabled = gameToggle,
		Style = styleDropdown,
		Action = actionLabel,
		Recent = recentLabel,
		State = stateLabel,
		StyleInfo = styleInfo,
		LoadoutAuto = loadoutAuto,
		LoadoutSlots = slotDropdowns,
		LoadoutStatus = loStatus,
		QueueMode = queueDropdown,
		QueueCustom = queueCustom,
		QueueStatus = qStatus,
		PickerWords = pickerWords,
		PickerEnabled = pickerToggle,
		PickerStatus = pStatus,
		MapChoice = mapDropdown,
		MapStatus = mapStatus,
		Device = EXTRAS.deviceDrop,
		AutoJoinMatch = EXTRAS.joinToggle,
		RankedAutoBan = EXTRAS.rankedToggle,
		RankedWeapons = EXTRAS.weaponBox,
		RankedMaps = EXTRAS.mapBox,
	}


	_G.SIRANGEL_SAVE_CONFIG = function() return saveConfigNow() end
	_G.SIRANGEL_RELOAD_CONFIG = function(notify) return applyConfigFromFileNow(notify) end

	task.spawn(function()
		while uiRunning() do
			local bridgeReady = gameBridgeReady()
			local selected, profile = styleDropdown.Value or "Normal", "Normal"

			if bridgeReady then
				local s, p = getMode()
				if s then
					selected, profile = s, p
					if styleDropdown.Value ~= selected then
						styleDropdown:Set(selected)
					end
				end
			end

			if bridgeReady then
				styleInfo:SetText("Selected: " .. tostring(selected)
					.. (selected == "Random" and ("\nActive now: " .. tostring(profile)) or ""))
			else
				styleInfo:SetText("Selected: " .. tostring(selected)
					.. "\nMain game not ready")
			end

			local gameOn = not _G.SIRANGEL_STOP
			if gameToggle.Value ~= gameOn then gameToggle:Set(gameOn) end

			loStatus:SetText(loadoutStatusText)
			loSummary:SetText(loadoutSummaryText)

			qStatus:SetText("Queue: " .. tostring(SELECTED_QUEUE)
				.. "\n" .. (autoQueue and "Auto queue on (firing every 3s)" or "Auto queue off"))

			local status = _G.SIRANGEL_STATUS
			local action = status and status.action or "-"
			local recent = status and status.log or nil
			actionLabel:SetText("DOING: " .. tostring(action))
			recentLabel:SetText("RECENT: " .. (recent and #recent > 0 and table.concat(recent, " > ") or "-"))
			stateLabel:SetText("STATE: " .. tostring(status and status.state or "-")
				.. "  |  " .. tostring(status and status.tactic or "none")
				.. "  |  token " .. tostring(_G.SIRANGEL_TOKEN))
			task.wait(0.3)
		end
	end)



end

pcall(buildUI)