-- Deobfuscated 99% luraph 15.2 by 4nza_ (Teddy hub Auto hop boss with api)

local M = {}

-- STAND-IN: the original checks that loadstring and other functions were not hooked, and stops the script if they were.
local function CheckSource()
	return true
end

-- STAND-IN: written after the original wrapper, which adds the check above and returns the compiled function or nil and a message.
local function CompileSource(source, chunkName)
	local compiled, message = loadstring(source, chunkName)
	if type(compiled) ~= "function" then
		return nil, message or "Compiler returned no function"
	end
	return compiled
end

-- STAND-IN: called once, without arguments, at the end of the unload code. What the original did is unknown.
local function FinishUnload() end

-- STAND-IN (original function 351): returns a usable tween speed. The limits 50 and 600 are those of the script's own
-- "Tween Speed" slider. The value used when the setting is missing (300) is a guess.
local function LimitTweenSpeed(value)
	value = tonumber(value)
	if not value or value ~= value then
		return 300
	end
	return math.clamp(value, 50, 600)
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end
M.Players = game:GetService("Players")
while true do
	if M.Players.LocalPlayer then
		assert(CheckSource(), "Source protection blocked execution")
		local getgenvResult = getgenv()
		getgenvResult.__TeddyHubSource = nil
		local tbl = {
			GetLocation = function()
				local __TeddyHubResumeUrl = getgenvResult.__TeddyHubResumeUrl
				local v1
				if __TeddyHubResumeUrl ~= nil then
					v1 = __TeddyHubResumeUrl
					if v1 == "" then
						v1 = "https://raw.githubusercontent.com/teddyhubdev/diepvy/refs/heads/main/HopBoss.lua"
					end
				else
					v1 = "https://raw.githubusercontent.com/teddyhubdev/diepvy/refs/heads/main/HopBoss.lua"
				end
				local flag = type(v1) == "string"
				local v2, matchResult
				if flag then
					v2 = v1
					matchResult = v2:match("^https://")
				else
					v2 = v1
					matchResult = flag
				end
				assert(matchResult, "Resume URL must be an HTTPS URL")
				return v2
			end,
			LoadRelease = function(arg)
				local httpGetResult = game:HttpGet(arg)
				local flag2 = type(httpGetResult) == "string"
				local v3, findResult
				if flag2 then
					v3 = httpGetResult
					findResult = v3:find("%S")
				else
					v3 = httpGetResult
					findResult = flag2
				end
				assert(findResult, "Resume release is empty")
				assert(CheckSource(), "Source protection blocked compilation")
				local v4, v5 = CompileSource(v3, "TeddyHub-Release")
				assert(v4, "Resume release cannot compile: " .. tostring(v5))
				return v4
			end,
			BuildLoader = function(arg2)
				local flag3 = type(arg2) == "string"
				local v6, matchResult2, v7
				if flag3 then
					v6 = arg2
					matchResult2 = v6:match("^https://")
					v7 = true
				else
					v6 = arg2
					matchResult2 = flag3
					assert(matchResult2, "Resume URL must be an HTTPS URL")
					v6 = "local e=getgenv(); e.__TeddyHubResumeUrl=" .. string.format("%q", v6) .. "; local ok, result = xpcall(function()\n    if not game:IsLoaded() then game.Loaded:Wait() end\n    if e.AutoLoadScript == false then return end\n    e.__TeddyHubSource = nil\n    assert(type(loadstring) == \"function\", \"Executor loadstring unavailable after teleport\")\n    local source = game:HttpGet(e.__TeddyHubResumeUrl)\n    assert(type(source) == \"string\" and source:find(\"%S\"), \"Resume release is empty\")\n    local chunk, compileError = loadstring(source, \"TeddyHub-Release\")\n    assert(type(chunk) == \"function\", \"Resume release cannot compile: \" .. tostring(compileError))\n    -- The downloaded release contains its own obfuscated startup protection.\n    return chunk()\nend, debug.traceback)\nif not ok then warn(\"[Teddy Hub] Resume failed: \" .. tostring(result)); return end\nreturn result\n"
					v7 = false
				end
				while true do
					if v7 then
						assert(matchResult2, "Resume URL must be an HTTPS URL")
						v6 = "local e=getgenv(); e.__TeddyHubResumeUrl=" .. string.format("%q", v6) .. "; local ok, result = xpcall(function()\n    if not game:IsLoaded() then game.Loaded:Wait() end\n    if e.AutoLoadScript == false then return end\n    e.__TeddyHubSource = nil\n    assert(type(loadstring) == \"function\", \"Executor loadstring unavailable after teleport\")\n    local source = game:HttpGet(e.__TeddyHubResumeUrl)\n    assert(type(source) == \"string\" and source:find(\"%S\"), \"Resume release is empty\")\n    local chunk, compileError = loadstring(source, \"TeddyHub-Release\")\n    assert(type(chunk) == \"function\", \"Resume release cannot compile: \" .. tostring(compileError))\n    -- The downloaded release contains its own obfuscated startup protection.\n    return chunk()\nend, debug.traceback)\nif not ok then warn(\"[Teddy Hub] Resume failed: \" .. tostring(result)); return end\nreturn result\n"
						v7 = false
						continue
					end
					break
				end
				return v6
			end,
		}
		local fn_351 = LimitTweenSpeed
		local tbl2 = {
			cyborgrace = type(getgenvResult.cyborgrace) == "boolean",
			autosoulguitar = type(getgenvResult.autosoulguitar) == "boolean",
			autoghoulrace = type(getgenvResult.autoghoulrace) == "boolean",
			autottk = type(getgenvResult.autottk) == "boolean",
			autoyama = type(getgenvResult.autoyama) == "boolean",
			autotushita = type(getgenvResult.autotushita) == "boolean",
			autocdk = type(getgenvResult.autocdk) == "boolean",
			autohakilegendary = type(getgenvResult.autohakilegendary) == "boolean",
			AutoPullLevel = type(getgenvResult.AutoPullLevel) == "boolean",
			autofarmboss = type(getgenvResult.autofarmboss) == "boolean",
			autofarmbosshop = type(getgenvResult.autofarmbosshop) == "boolean",
			AutoBuySwordLegendary = type(getgenvResult.AutoBuySwordLegendary) == "boolean",
			AutoBuyHakiLegendary = type(getgenvResult.AutoBuyHakiLegendary) == "boolean",
			autofactoryhop = type(getgenvResult.autofactoryhop) == "boolean",
			autopirateraidhop = type(getgenvResult.autopirateraidhop) == "boolean",
			autofruithop = type(getgenvResult.autofruithop) == "boolean",
			autoberryhop = type(getgenvResult.autoberryhop) == "boolean",
			AutoRandomFruit = type(getgenvResult.AutoRandomFruit) == "boolean",
			AutoStoreFruit = type(getgenvResult.AutoStoreFruit) == "boolean",
			TeleportMirageIsland = type(getgenvResult.TeleportMirageIsland) == "boolean",
			TeleportVolcanicIsland = type(getgenvResult.TeleportVolcanicIsland) == "boolean",
			TeleportKitsuneIsland = type(getgenvResult.TeleportKitsuneIsland) == "boolean",
			selectedboss = type(getgenvResult.selectedboss) == "string",
			SelectedWeapon = type(getgenvResult.SelectedWeapon) == "string",
			TweenSpeed = type(getgenvResult.TweenSpeed) == "number",
			AutoLoadScript = type(getgenvResult.AutoLoadScript) == "boolean",
		}
		local flag4 = getgenvResult.Team == "Pirates"
		if not flag4 then
			flag4 = getgenvResult.Team == "Marines"
		end
		tbl2.Team = flag4
		tbl2.AutoBuso = true
		tbl2.TurnOnRaceV3 = type(getgenvResult.TurnOnRaceV3) == "boolean"
		tbl2.TurnOnRaceV4 = type(getgenvResult.TurnOnRaceV4) == "boolean"
		tbl2.TurnOnObservationHaki = type(getgenvResult.TurnOnObservationHaki) == "boolean"
		if not (getgenvResult.cyborgrace ~= nil) then
			getgenvResult.cyborgrace = false
		end
		if not (getgenvResult.autosoulguitar ~= nil) then
			getgenvResult.autosoulguitar = false
		end
		if not (getgenvResult.autoghoulrace ~= nil) then
			getgenvResult.autoghoulrace = false
		end
		if not (getgenvResult.autottk ~= nil) then
			getgenvResult.autottk = false
		end
		if not (getgenvResult.autoyama ~= nil) then
			getgenvResult.autoyama = false
		end
		if not (getgenvResult.autotushita ~= nil) then
			getgenvResult.autotushita = false
		end
		if not (getgenvResult.autocdk ~= nil) then
			getgenvResult.autocdk = false
		end
		if not (getgenvResult.autohakilegendary ~= nil) then
			getgenvResult.autohakilegendary = false
		end
		if not (getgenvResult.AutoPullLevel ~= nil) then
			getgenvResult.AutoPullLevel = false
		end
		if not (getgenvResult.autofarmboss ~= nil) then
			getgenvResult.autofarmboss = false
		end
		if not (getgenvResult.autofarmbosshop ~= nil) then
			getgenvResult.autofarmbosshop = false
		end
		if not (getgenvResult.AutoBuySwordLegendary ~= nil) then
			getgenvResult.AutoBuySwordLegendary = false
		end
		if not (getgenvResult.AutoBuyHakiLegendary ~= nil) then
			getgenvResult.AutoBuyHakiLegendary = false
		end
		if not (getgenvResult.autofactoryhop ~= nil) then
			getgenvResult.autofactoryhop = false
		end
		if not (getgenvResult.autopirateraidhop ~= nil) then
			getgenvResult.autopirateraidhop = false
		end
		if not (getgenvResult.autofruithop ~= nil) then
			getgenvResult.autofruithop = false
		end
		if not (getgenvResult.autoberryhop ~= nil) then
			getgenvResult.autoberryhop = false
		end
		if getgenvResult.AutoRandomFruit == nil then
			getgenvResult.AutoRandomFruit = false
		end
		if not (getgenvResult.AutoStoreFruit ~= nil) then
			getgenvResult.AutoStoreFruit = false
		end
		if not (getgenvResult.TeleportMirageIsland ~= nil) then
			getgenvResult.TeleportMirageIsland = false
		end
		if not (getgenvResult.TeleportVolcanicIsland ~= nil) then
			getgenvResult.TeleportVolcanicIsland = false
		end
		if not (getgenvResult.TeleportKitsuneIsland ~= nil) then
			getgenvResult.TeleportKitsuneIsland = false
		end
		if not (getgenvResult.selectedboss ~= nil) then
			getgenvResult.selectedboss = "Rip Indra"
		end
		if not (getgenvResult.SelectedWeapon ~= nil) then
			getgenvResult.SelectedWeapon = "Melee"
		end
		getgenvResult.TweenSpeed = fn_351(getgenvResult.TweenSpeed)
		if not (getgenvResult.AutoLoadScript ~= nil) then
			getgenvResult.AutoLoadScript = true
		end
		getgenvResult.AutoBuso = true
		if not (getgenvResult.TurnOnRaceV3 ~= nil) then
			getgenvResult.TurnOnRaceV3 = false
		end
		if not (getgenvResult.TurnOnRaceV4 ~= nil) then
			getgenvResult.TurnOnRaceV4 = false
		end
		if not (getgenvResult.TurnOnObservationHaki ~= nil) then
			getgenvResult.TurnOnObservationHaki = false
		end
		local teddyHub = getgenvResult.TeddyHub
		if teddyHub then
			if type(teddyHub.Shutdown) ~= "function" then
				if not (type(teddyHub.Stop) ~= "function") then
					teddyHub.Stop()
				end
			else
				teddyHub.Shutdown()
			end
		end
		local Players2 = game:GetService("Players")
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local CollectionService = game:GetService("CollectionService")
		local TweenService = game:GetService("TweenService")
		local RunService = game:GetService("RunService")
		local HttpService = game:GetService("HttpService")
		while true do
			task.wait()
			if game:IsLoaded() and Players2.LocalPlayer and (Players2.LocalPlayer:FindFirstChild("PlayerGui") and Players2.LocalPlayer:FindFirstChild("DataLoaded")) and (Players2.LocalPlayer.PlayerGui:FindFirstChild("Main") or Players2.LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") or Players2.LocalPlayer.PlayerGui:FindFirstChild("TeamSelection")) then
				local localPlayer = Players2.LocalPlayer
				if not tbl2.Team then
					local flag5, v9 = pcall(function()
						local isfile_ = getgenvResult.isfile
						if not isfile_ then
							isfile_ = isfile
						end
						local readfile_ = getgenvResult.readfile
						if not readfile_ then
							readfile_ = readfile
						end
						local v8 = "TeddyHubHopBoss/ConfigMain/" .. localPlayer.Name .. ".json"
						if type(isfile_) ~= "function" or type(readfile_) ~= "function" or not isfile_(v8) then
							return
						end
						return HttpService:JSONDecode(readfile_(v8))
					end)
					if flag5 then
						flag5 = type(v9) == "table"
						if flag5 then
							flag5 = type(v9.Setting) == "table"
							if flag5 then
								flag5 = v9.Setting.Team
							end
						end
					end
					if not ((flag5 == "Pirates" or flag5 == "Marines") and flag5) then
						flag5 = "Marines"
					end
					getgenvResult.Team = flag5
				end
				local Util, isAResult, v10
				while true do
					Util = ReplicatedStorage:WaitForChild("Util", 120)
					if Util then
						Util = Util:WaitForChild("SeatUtil", 120)
						if Util then
							isAResult = Util:IsA("ModuleScript")
							v10 = 705
							break
						else
							v10 = 703
							break
						end
					else
						v10 = 703
						break
					end
				end
				if v10 == 703 then
					while true do
						isAResult = Util
						v10 = 705
						break
					end
				end
				if v10 == 705 then
					assert(isAResult, "ReplicatedStorage.Util.SeatUtil is unavailable")
					local requireResult = require(Util)
					assert(type(requireResult.isSeated) == "function", "SeatUtil.isSeated is unavailable")
					assert(type(requireResult.unseat) == "function", "SeatUtil.unseat is unavailable")
					local tbl3 = {}
					local v11
					if getgenvResult.Team ~= "Pirates" then
						v11 = "Marines"
					else
						v11 = "Pirates"
					end
					tbl3.Team = v11
					tbl3.ChestLimit = 50
					tbl3.MinLawFragments = 1000
					tbl3.MinCyborgFragments = 2500
					tbl3.MinSoulGuitarFragments = 5000
					tbl3.MinSoulGuitarLevel = 2300
					tbl3.GhoulEctoplasmTarget = 100
					tbl3.TweenSpeed = getgenvResult.TweenSpeed
					tbl3.OrderOffset = Vector3.new(7, 18, 0)
					tbl3.ActionDelay = 0.35
					local tbl4 = {NPC = CFrame.new(918.615234, 122.202454, 33454.3789), RewardGrace = 5}
					local tbl5 = {
						Swords = {"Shizu", "Saishi", "Oroshi"},
						BonesMobs = {"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"},
						Aliases = {Shizu = "Shizu", Shisui = "Shizu", Saishi = "Saishi", Saddi = "Saishi", Oroshi = "Oroshi", Wando = "Oroshi"},
						SwordPrice = 2000000,
						CraftPrice = 2000000,
						RequiredMastery = 300,
						Epoch = 0,
						Status = "Idle",
						ItemNames = {},
					}
					local tbl6 = {
						Names = {"Pure Red", "Winter Sky", "Snow White"},
						Price = 7500,
						Epoch = 0,
						Status = "Idle",
						Target = getgenvResult.__TeddyHubHakiTarget,
						BerryIgnored = setmetatable({}, {__mode = "k"}),
					}
					local tbl7 = {Labels = {}, Servers = {}, Choices = {}, Input = "", Started = os.clock()}
					local tbl8 = {
						Entries = {
							Sword = {
								Flag = "AutoBuySwordLegendary",
								Title = "Auto Buy Sword Legendary",
								Command = "LegendarySwordDealer",
								Currency = "Beli",
								Price = 2000000,
								Owner = "TTK",
							},
							Haki = {
								Flag = "AutoBuyHakiLegendary",
								Title = "Auto Buy Haki Legendary",
								Command = "ColorsDealer",
								Currency = "Fragments",
								Price = 7500,
								Owner = "Haki",
							},
						},
					}
					local tbl9 = {
						Epoch = 0,
						Status = "Idle",
						Calls = {},
						Tree = CFrame.new(3032.78, 2280.851, -7325.478),
						Temple = CFrame.new(28282.57, 14896.85, 105.1043),
						Tiki = CFrame.new(-16204.08, 9.086362, 479.226),
						LeverClosedZ = 75.469101,
					}
					local tbl10 = {
						States = {
							Factory = {Flag = "autofactoryhop", Title = "Auto Factory [Hop]", Sea = 2, Slug = "factory", Epoch = 0},
							Pirate = {Flag = "autopirateraidhop", Title = "Auto Pirate Raid [Hop]", Sea = 3, Slug = "castleraid", Epoch = 0},
							Fruit = {
								Flag = "autofruithop",
								Title = "Auto Fruit [Hop]",
								Slug = "fruit",
								Epoch = 0,
								Hint = getgenvResult.__TeddyHubFruitHint,
							},
							Berry = {Flag = "autoberryhop", Title = "Auto Berry [Hop]", Slug = "berry", Epoch = 0},
							Mirage = {
								Flag = "TeleportMirageIsland",
								Title = "Teleport Mirage Island",
								Island = "MysticIsland",
								Location = "Mirage Island",
								NPC = "Advanced Fruit Dealer",
								Epoch = 0,
							},
							Volcanic = {
								Flag = "TeleportVolcanicIsland",
								Title = "Teleport Vocalnic Island",
								Island = "PrehistoricIsland",
								Location = "Prehistoric Island",
								NPC = "Fossil Expert",
								Epoch = 0,
							},
							Kitsune = {
								Flag = "TeleportKitsuneIsland",
								Title = "Teleport Kitsune Island",
								Island = "KitsuneIsland",
								Location = "Kitsune Island",
								Epoch = 0,
							},
						},
						Castle = CFrame.new(-5581.235, 313.7656, -3064.095),
						Factory = CFrame.new(448, 199, -441),
						StoreRetry = setmetatable({}, {__mode = "k"}),
						FruitIgnored = setmetatable({}, {__mode = "k"}),
						BerryIgnored = setmetatable({}, {__mode = "k"}),
					}
					local tbl11 = {
						States = {
							Yama = {Flag = "autoyama", Status = "Idle", Epoch = 0},
							Tushita = {
								Flag = "autotushita",
								Status = "Idle",
								Epoch = 0,
								HydraReady = getgenvResult.__TeddyHubTushitaHydraReady == true,
							},
							CDK = {
								Flag = "autocdk",
								InventoryKey = "Cursed Dual Katana",
								Status = "Idle",
								Epoch = 0,
								Training = getgenvResult.__TeddyHubCDKTraining,
							},
						},
						Elites = {"Deandre", "Urban", "Diablo"},
						HydraGate = CFrame.new(5713.538, 38.38312, 255.2017),
						YamaRoom = CFrame.new(5251.9, 17.18115, 453.6025),
						LongmaRoom = CFrame.new(-10156.22, 337.778, -9445.865),
						PartCache = {},
					}
					local tbl12 = {
						Swords = {"Tushita", "Yama"},
						RequiredMastery = 350,
						Manor = CFrame.new(-12133.03, 576.903, -6707.399),
						Room = CFrame.new(-12396.5, 603.3456, -6502.425),
						BossRoom = CFrame.new(-12341.67, 603.3456, -6550.606),
						Castle = CFrame.new(-5543.5327148438, 313.80062866211, -2964.2585449219),
						PainSpawn = CFrame.new(-2138.747, 69.98305, -12322.69),
						QueenSpawn = CFrame.new(-821, 66, -10965),
						Summoner = CFrame.new(-8932.322, 146.8315, 6062.551),
					}
					local tbl13 = {}
					Vector3.new(-369.507, 6.73, 5190.749)
					Vector3.new(-9530.968, 7.219, -8375.256)
					Vector3.new(-6126.134, 16.508, -2251.773)
					Vector3.new(3234.833, 9.432, 1602.182)
					Vector3.new(-9549.828, 21.105, 4685.521)
					Vector3.new(-963.313, 7.768, -10813.18)
					Vector3.new(-1933.908, 8.049, -11475.2)
					Vector3.new(2222.733, 5.336, -6261.203)
					table.move({Vector3.new(-369.507, 6.73, 5190.749), Vector3.new(-9530.968, 7.219, -8375.256), Vector3.new(-6126.134, 16.508, -2251.773), Vector3.new(3234.833, 9.432, 1602.182), Vector3.new(-9549.828, 21.105, 4685.521), Vector3.new(-963.313, 7.768, -10813.18), Vector3.new(-1933.908, 8.049, -11475.2), Vector3.new(2222.733, 5.336, -6261.203)}, 1, 8, 1, tbl13)
					tbl12.BoatSpawns = tbl13
					tbl11.CDK = tbl12
					local tbl14 = {}
					local newResult = CFrame.new(-10752.79, 413.9829, -9367.361)
					local newResult2 = CFrame.new(-11671.51, 334.0489, -9474.318)
					local newResult3 = CFrame.new(-12131.79, 520.3677, -10655.04)
					local newResult4 = CFrame.new(-13335.09, 485.4693, -6985.52)
					local v12 = table.pack(CFrame.new(-13488.12, 335.76, -7923.95))
					table.move({newResult, newResult2, newResult3, newResult4}, 1, 4, 1, tbl14)
					table.move({table.unpack(v12, 1, v12.n)}, 1, 1, 5, tbl14)
					tbl11.Torches = tbl14
					local tbl15 = {
						List = {
							"Rip Indra",
							"Dough King",
							"Tyrant of the Skies",
							"Darkbeard",
							"Cursed Captain",
							"Cake Prince",
							"Soul Reaper",
							"Cake Queen",
							"Raid Castle",
						},
						Definitions = {
							["Rip Indra"] = {Sea = 3, Slug = "ripindra", Names = {"rip_indra True Form", "rip_indra", "Rip Indra"}},
							["Dough King"] = {Sea = 3, Slug = "doughking", Names = {"Dough King"}, Mirror = true},
							["Tyrant of the Skies"] = {Sea = 3, Slug = "tyrant", Names = {"Tyrant of the Skies"}},
							Darkbeard = {Sea = 2, Slug = "darkbeard", Names = {"Darkbeard"}},
							["Cursed Captain"] = {Sea = 2, Slug = "cursedcaptain", Names = {"Cursed Captain"}},
							["Cake Prince"] = {Sea = 3, Slug = "cakeprince", Names = {"Cake Prince"}, Mirror = true},
							["Soul Reaper"] = {Sea = 3, Slug = "soulreaper", Names = {"Soul Reaper"}},
							["Cake Queen"] = {Sea = 3, Slug = "cakequeen", Names = {"Cake Queen"}},
							["Raid Castle"] = {
								Sea = 3,
								Slug = "castleraid",
								Names = {"Raid Castle", "Castle Raid", "Pirate Raid", "Pirate / Castle Raid"},
								CastleRaid = true,
							},
						},
						ApiBase = "https://raw.banana-hub.xyz/api/data/recent?name=",
						ApiNames = {
							fullmoon = {"FullMoon"},
							["4hours"] = {"Near4Hours"},
							mirage = {"Mirage"},
							doughking = {"Dough King"},
							cakeprince = {"Cake Prince"},
							darkbeard = {"Darkbeard"},
							cakequeen = {"Cake Queen"},
							cursedcaptain = {"Cursed Captain"},
							ripindra = {"Rip Indra"},
							tyrant = {"Tyrant of the Skies"},
							oroshi = {"Oroshi"},
							saishi = {"Saishi"},
							shizu = {"Shizu"},
							soulreaper = {"Soul Reaper"},
							castleraid = {"Raid Castle"},
							sword = {"Oroshi", "Saishi", "Shizu"},
							haki = {"Pure Red", "Snow White", "Winter Sky"},
						},
						UnsupportedApiMessage = "Not supported yet. Please wait.",
						MaxAgeSeconds = 120,
						MissingGrace = 8,
						RetrySeconds = 3,
						TeleportTimeout = 25,
						VisitedSeconds = 600,
					}
					if not tbl15.Definitions[getgenvResult.selectedboss] then
						getgenvResult.selectedboss = tbl15.List[1]
					end
					tbl15.IsJobId = function(arg3)
						if type(arg3) ~= "string" or #arg3 ~= 36 then
							return false
						end
						local v13, v14, v15, v16, v17 = arg3:match("^(%x+)%-(%x+)%-(%x+)%-(%x+)%-(%x+)$")
						local flag6 = v13 ~= nil
						if flag6 then
							flag6 = #v13 == 8
							if flag6 then
								flag6 = #v14 == 4
								if flag6 then
									flag6 = #v15 == 4
									if flag6 then
										flag6 = #v16 == 4
										if flag6 then
											flag6 = #v17 == 12
										end
									end
								end
							end
						end
						return flag6
					end
					tbl15.ReadJobId = function(arg4)
						if not (tbl15.IsJobId(arg4) and arg4) then
							arg4 = nil
						end
						return arg4
					end
					tbl15.IsFreshServer = function(arg5)
						if type(arg5) ~= "table" or type(arg5.CreatedAtMillis) ~= "number" then
							return false
						end
						local v18 = DateTime.now().UnixTimestampMillis - arg5.CreatedAtMillis
						local flag7 = v18 >= 0
						if flag7 then
							flag7 = v18 < tbl15.MaxAgeSeconds * 1000
						end
						return flag7
					end
					tbl15.NormalizeServer = function(arg6, arg7)
						if not (type(arg6) ~= "table") then
							local ReadJobIdResult = tbl15.ReadJobId(arg6.jobid)
							local tonumberResult = tonumber(arg6.Players)
							local tonumberResult2 = tonumber(arg6.maxPlayers)
							local v19, v20, v21, v22, v23, v24, v25, maxPlayers, v26, v27, v28, v29, v30, v31, tbl16, flag8, v32, v33, v34, v35, v36, name, IsFreshServerResult
							if tonumberResult2 then
								v23 = arg7
								v24 = ReadJobIdResult
								v25 = tonumberResult
								maxPlayers = tonumberResult2
							else
								v19 = arg7
								v20 = ReadJobIdResult
								v21 = tonumberResult
								v22 = true
								while true do
									if v22 then
										v23 = v19
										v24 = v20
										v25 = v21
										maxPlayers = Players2.MaxPlayers
										v26 = v23
										v27 = v24
										v28 = v25
										v29 = maxPlayers
										if v27 and (v28 and v28 == v28) and not (v28 < 0) then
											if v28 % 1 ~= 0 then
												v19 = v26
												v20 = v27
												v21 = v28
												v22 = false
												continue
											end
											if v29 and not (v29 <= 0) and not (v29 ~= v29 or (v28 >= v29 or type(arg6.createdAt) ~= "string")) then
												v30, v31 = pcall(DateTime.fromIsoDate, arg6.createdAt)
												if not v30 or not v31 then
													break
												end
												tbl16 = {jobid = v27}
												flag8 = type(arg6.name) == "string"
												if flag8 then
													v32 = v26
													v33 = tbl16
													v34 = v28
													v35 = v29
													v36 = v31
													name = arg6.name
													if not name then
														v33.name = v32
														v33.placeid = tonumber(arg6.placeid)
														v33.Players = v34
														v33.playing = v34
														v33.maxPlayers = v35
														v33.createdAt = arg6.createdAt
														v33.CreatedAtMillis = v36.UnixTimestampMillis
														IsFreshServerResult = tbl15.IsFreshServer(v33)
														if IsFreshServerResult then
															if v33 then
																return v33
															end
															v33 = nil
															return v33
														end
														v33 = IsFreshServerResult
														if v33 then
															return v33
														end
														v33 = nil
														return v33
													end
													v32 = name
													v33.name = v32
													v33.placeid = tonumber(arg6.placeid)
													v33.Players = v34
													v33.playing = v34
													v33.maxPlayers = v35
													v33.createdAt = arg6.createdAt
													v33.CreatedAtMillis = v36.UnixTimestampMillis
													IsFreshServerResult = tbl15.IsFreshServer(v33)
													if IsFreshServerResult then
														if v33 then
															return v33
														end
														v33 = nil
														return v33
													end
													v33 = IsFreshServerResult
													if v33 then
														return v33
													end
													v33 = nil
													return v33
												end
												v32 = v26
												v33 = tbl16
												v34 = v28
												v35 = v29
												v36 = v31
												name = flag8
												if not name then
													v33.name = v32
													v33.placeid = tonumber(arg6.placeid)
													v33.Players = v34
													v33.playing = v34
													v33.maxPlayers = v35
													v33.createdAt = arg6.createdAt
													v33.CreatedAtMillis = v36.UnixTimestampMillis
													IsFreshServerResult = tbl15.IsFreshServer(v33)
													if IsFreshServerResult then
														if v33 then
															return v33
														end
														v33 = nil
														return v33
													end
													v33 = IsFreshServerResult
													if v33 then
														return v33
													end
													v33 = nil
													return v33
												end
												v32 = name
												v33.name = v32
												v33.placeid = tonumber(arg6.placeid)
												v33.Players = v34
												v33.playing = v34
												v33.maxPlayers = v35
												v33.createdAt = arg6.createdAt
												v33.CreatedAtMillis = v36.UnixTimestampMillis
												IsFreshServerResult = tbl15.IsFreshServer(v33)
												if IsFreshServerResult then
													if v33 then
														return v33
													end
													v33 = nil
													return v33
												end
												v33 = IsFreshServerResult
												if v33 then
													return v33
												end
												v33 = nil
												return v33
											end
											break
										end
										break
									end
									break
								end
								return nil
							end
							v26 = v23
							v27 = v24
							v28 = v25
							v29 = maxPlayers
							if v27 and (v28 and v28 == v28) and not (v28 < 0) then
								if v28 % 1 ~= 0 then
									v19 = v26
									v20 = v27
									v21 = v28
									v22 = false
									while true do
										if v22 then
											v23 = v19
											v24 = v20
											v25 = v21
											maxPlayers = Players2.MaxPlayers
											v26 = v23
											v27 = v24
											v28 = v25
											v29 = maxPlayers
											if v27 and (v28 and v28 == v28) and not (v28 < 0) then
												if v28 % 1 ~= 0 then
													v19 = v26
													v20 = v27
													v21 = v28
													v22 = false
													continue
												end
												if v29 and not (v29 <= 0) and not (v29 ~= v29 or (v28 >= v29 or type(arg6.createdAt) ~= "string")) then
													v30, v31 = pcall(DateTime.fromIsoDate, arg6.createdAt)
													if not v30 or not v31 then
														break
													end
													tbl16 = {jobid = v27}
													flag8 = type(arg6.name) == "string"
													if flag8 then
														v32 = v26
														v33 = tbl16
														v34 = v28
														v35 = v29
														v36 = v31
														name = arg6.name
														if not name then
															v33.name = v32
															v33.placeid = tonumber(arg6.placeid)
															v33.Players = v34
															v33.playing = v34
															v33.maxPlayers = v35
															v33.createdAt = arg6.createdAt
															v33.CreatedAtMillis = v36.UnixTimestampMillis
															IsFreshServerResult = tbl15.IsFreshServer(v33)
															if IsFreshServerResult then
																if v33 then
																	return v33
																end
																v33 = nil
																return v33
															end
															v33 = IsFreshServerResult
															if v33 then
																return v33
															end
															v33 = nil
															return v33
														end
														v32 = name
														v33.name = v32
														v33.placeid = tonumber(arg6.placeid)
														v33.Players = v34
														v33.playing = v34
														v33.maxPlayers = v35
														v33.createdAt = arg6.createdAt
														v33.CreatedAtMillis = v36.UnixTimestampMillis
														IsFreshServerResult = tbl15.IsFreshServer(v33)
														if IsFreshServerResult then
															if v33 then
																return v33
															end
															v33 = nil
															return v33
														end
														v33 = IsFreshServerResult
														if v33 then
															return v33
														end
														v33 = nil
														return v33
													end
													v32 = v26
													v33 = tbl16
													v34 = v28
													v35 = v29
													v36 = v31
													name = flag8
													if not name then
														v33.name = v32
														v33.placeid = tonumber(arg6.placeid)
														v33.Players = v34
														v33.playing = v34
														v33.maxPlayers = v35
														v33.createdAt = arg6.createdAt
														v33.CreatedAtMillis = v36.UnixTimestampMillis
														IsFreshServerResult = tbl15.IsFreshServer(v33)
														if IsFreshServerResult then
															if v33 then
																return v33
															end
															v33 = nil
															return v33
														end
														v33 = IsFreshServerResult
														if v33 then
															return v33
														end
														v33 = nil
														return v33
													end
													v32 = name
													v33.name = v32
													v33.placeid = tonumber(arg6.placeid)
													v33.Players = v34
													v33.playing = v34
													v33.maxPlayers = v35
													v33.createdAt = arg6.createdAt
													v33.CreatedAtMillis = v36.UnixTimestampMillis
													IsFreshServerResult = tbl15.IsFreshServer(v33)
													if IsFreshServerResult then
														if v33 then
															return v33
														end
														v33 = nil
														return v33
													end
													v33 = IsFreshServerResult
													if v33 then
														return v33
													end
													v33 = nil
													return v33
												end
												break
											end
											break
										end
										break
									end
									return nil
								end
								if v29 and not (v29 <= 0) and not (v29 ~= v29 or (v28 >= v29 or type(arg6.createdAt) ~= "string")) then
									v30, v31 = pcall(DateTime.fromIsoDate, arg6.createdAt)
									if not v30 or not v31 then
										return nil
									end
									tbl16 = {jobid = v27}
									flag8 = type(arg6.name) == "string"
									if flag8 then
										v32 = v26
										v33 = tbl16
										v34 = v28
										v35 = v29
										v36 = v31
										name = arg6.name
									else
										v32 = v26
										v33 = tbl16
										v34 = v28
										v35 = v29
										v36 = v31
										name = flag8
									end
									if name then
										v32 = name
									end
									v33.name = v32
									v33.placeid = tonumber(arg6.placeid)
									v33.Players = v34
									v33.playing = v34
									v33.maxPlayers = v35
									v33.createdAt = arg6.createdAt
									v33.CreatedAtMillis = v36.UnixTimestampMillis
									IsFreshServerResult = tbl15.IsFreshServer(v33)
									if not IsFreshServerResult then
										v33 = IsFreshServerResult
									end
									if not v33 then
										v33 = nil
									end
									return v33
								end
								return nil
							end
						end
						return nil
					end
					local tbl17 = {
						[85211729168715] = 1,
						[2753915549] = 1,
						[4442272183] = 2,
						[79091703265657] = 2,
						[7449423635] = 3,
						[100117331123089] = 3,
					}
					local __TeddyHubState = getgenvResult.__TeddyHubState
					if not __TeddyHubState then
						__TeddyHubState = {}
					end
					local v37 = __TeddyHubState
					getgenvResult.__TeddyHubState = v37
					local jobId = v37.JobId
					if not jobId then
						jobId = game.JobId
					end
					v37.JobId = jobId
					local chestCount = v37.ChestCount
					if not chestCount then
						chestCount = 0
					end
					v37.ChestCount = chestCount
					local seenChests = v37.SeenChests
					if not seenChests then
						seenChests = {}
					end
					v37.SeenChests = seenChests
					if v37.ChestCounterVersion ~= "server-confirm-v1" then
						v37.ChestCounterVersion = "server-confirm-v1"
						v37.ChestCount = 0
						v37.SeenChests = {}
						v37.LastChestCollected = nil
					end
					v37.ChestRetryAt = setmetatable({}, {__mode = "k"})
					v37.NextAction = 0
					local lastNotice = v37.LastNotice
					if not lastNotice then
						lastNotice = {}
					end
					v37.LastNotice = lastNotice
					local lastRemote = v37.LastRemote
					if not lastRemote then
						lastRemote = {}
					end
					v37.LastRemote = lastRemote
					v37.LastRemote.FistCheck = nil
					v37.Busy = false
					v37.Enabled = false
					v37.HopPending = false
					v37.FistSubmitted = false
					v37.FistSubmissionJob = nil
					v37.LastRaceCheck = -math.huge
					v37.LastRaceCheckOk = false
					v37.CoreBrainSubmissionAwaiting = false
					v37.CoreBrainSubmissionUntil = nil
					v37.LawSummon = nil
					v37.LawRewardUntil = nil
					local generation = v37.Generation
					if not generation then
						generation = 0
					end
					local generation2, __TeddyHubBossVisited
					while true do
						v37.Generation = generation + 1
						generation2 = v37.Generation
						v37.Worker = false
						v37.FastAttackWorker = false
						v37.FastAttackTarget = nil
						v37.FastAttackTargets = nil
						v37.ActiveWorkflow = nil
						v37.Connections = {}
						v37.BossSelection = nil
						v37.BossRequest = nil
						v37.BossHopDelaySince = nil
						v37.BossStatus = "Idle"
						v37.GhoulStatus = "Idle"
						v37.GhoulPhase = "Idle"
						v37.GhoulExchangeAwaiting = nil
						v37.GhoulTarget = nil
						v37.GhoulRewardUntil = nil
						v37.GhoulCount = nil
						v37.GhoulUnlocked = nil
						v37.GhoulChangeAttempted = false
						v37.TTKCompleted = false
						v37.TTKWeapon = nil
						v37.LastRemote.GhoulCheck = nil
						v37.LastRemote.GhoulExchange = nil
						if type(getgenvResult.__TeddyHubBossVisited) ~= "table" then
							v10 = 3290
							break
						else
							__TeddyHubBossVisited = getgenvResult.__TeddyHubBossVisited
							if __TeddyHubBossVisited then
								v10 = 1652
								break
							else
								v10 = 3290
								break
							end
						end
					end
					if v10 == 3290 then
						while true do
							while true do
								if type(v37.BossVisited) ~= "table" then
									v10 = 3294
									break
								else
									__TeddyHubBossVisited = v37.BossVisited
									if __TeddyHubBossVisited then
										v10 = 1652
										break
									else
										v10 = 3294
										break
									end
								end
							end
							if v10 == 3294 then
								__TeddyHubBossVisited = {}
								v10 = 1652
								break
							else
								break
							end
						end
					end
					if v10 == 1652 then
						v37.BossVisited = __TeddyHubBossVisited
						getgenvResult.__TeddyHubBossVisited = nil
						v37.BossCycle = nil
						getgenvResult.__TeddyHubBossCycle = nil
						if v37.JobId ~= game.JobId then
							v37.JobId = game.JobId
							v37.ChestCount = 0
							v37.SeenChests = {}
							v37.HopPending = false
							v37.FistSubmitted = false
							v37.Enabled = false
							v37.Worker = false
							v37.CurrentChest = nil
							v37.CurrentChestSince = nil
						end
						local function fn_3131(arg8)
							warn("[Teddy Hub] " .. tostring(arg8))
							return
						end
						local function fn_3063(arg9, arg10, arg11)
							if not arg10 then
								arg10 = v37.ActiveWorkflow
								if not arg10 then
									arg10 = "Controller"
								end
							end
							if not arg11 then
								if arg10 ~= "Ghoul" then
									arg11 = v37.Stage
									if not arg11 then
										arg11 = "Unknown"
									end
								else
									arg11 = v37.GhoulPhase
									if not arg11 then
										arg11 = v37.Stage
										if not arg11 then
											arg11 = "Unknown"
										end
									end
								end
							end
							local clockResult = os.clock()
							local lastControllerError = v37.LastControllerError
							local tostringResult = tostring(arg9)
							v37.LastControllerError = {Workflow = arg10, Phase = arg11, Traceback = tostringResult, Time = clockResult}
							if lastControllerError and lastControllerError.Traceback == tostringResult and lastControllerError.Phase == arg11 then
								local lastControllerErrorPrint = v37.LastControllerErrorPrint
								if not lastControllerErrorPrint then
									lastControllerErrorPrint = -math.huge
								end
								if 5 <= clockResult - lastControllerErrorPrint then
									v37.LastControllerErrorPrint = clockResult
									print("[Teddy Hub][ERROR][" .. arg10 .. "][" .. arg11 .. "]\n" .. tostringResult)
								end
							else
								v37.LastControllerErrorPrint = clockResult
								print("[Teddy Hub][ERROR][" .. arg10 .. "][" .. arg11 .. "]\n" .. tostringResult)
							end
							return
						end
						local function fn_3074(p1)
							local x2, x3 = v37.Generation == generation2 and v37.Enabled and v37.ActiveWorkflow == p1
							if x2 then
								local x4 = p1 == "Cyborg" and getgenvResult.cyborgrace == true or p1 == "SoulGuitar" and getgenvResult.autosoulguitar == true
								local x5 = x4 or p1 == "Ghoul" and getgenvResult.autoghoulrace == true
								x4 = x5 or p1 == "TTK" and getgenvResult.autottk == true and not v37.TTKCompleted
								x5 = x4 or p1 == "Haki" and getgenvResult.autohakilegendary == true and not tbl6.Completed
								x4 = x5 or p1 == "PullLever" and getgenvResult.AutoPullLevel == true and not tbl9.Completed
								x5 = x4 or tbl10.States[p1] and getgenvResult[tbl10.States[p1].Flag] == true
								x4 = x5 or tbl11.States[p1] and getgenvResult[tbl11.States[p1].Flag] == true and not tbl11.States[p1].Completed
								x3 = x4 or p1 == "Boss" and getgenvResult.autofarmboss == true and v37.BossSelection == getgenvResult.selectedboss
							else
								x3 = x2
							end
							return x3
						end
						local function fn_395()
							local x1 = fn_3074("Cyborg") or fn_3074("SoulGuitar") or fn_3074("Boss") or fn_3074("Ghoul") or fn_3074("TTK") or fn_3074("Yama") or fn_3074("Tushita") or fn_3074("CDK") or fn_3074("Haki") or fn_3074("Factory") or fn_3074("Pirate") or fn_3074("Fruit") or fn_3074("Berry") or fn_3074("Mirage") or fn_3074("Volcanic") or fn_3074("Kitsune") or fn_3074("PullLever")
							return x1
						end
						local function fn_1849(arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21)
							if getgenvResult.AutoPullLevel ~= true or tbl9.Completed then
								for key, value in ipairs({"Mirage", "Volcanic", "Kitsune"}) do
									local v38 = value
									if getgenvResult[tbl10.States[v38].Flag] ~= true or not tbl10.FindIsland(v38) then
										continue
									end
									return v38
								end
								if arg19 and not tbl11.States.Tushita.Completed then
									return "Tushita"
								end
								if arg18 and not tbl11.States.Yama.Completed then
									return "Yama"
								end
								if arg20 and not tbl11.States.CDK.Completed then
									return "CDK"
								end
								if arg17 and not v37.TTKCompleted then
									return "TTK"
								end
								if arg15 then
									return "Boss"
								end
								if arg16 then
									return "Ghoul"
								end
								if arg21 and not tbl6.Completed then
									return "Haki"
								end
								if arg12 and not arg14 then
									return "Cyborg"
								end
								if arg13 then
									return "SoulGuitar"
								end
								for key2, value2 in ipairs({"Factory", "Pirate", "Fruit", "Berry"}) do
									local v39 = value2
									if getgenvResult[tbl10.States[v39].Flag] ~= true then
										continue
									end
									return v39
								end
								for key3, value3 in ipairs({"Mirage", "Volcanic", "Kitsune"}) do
									local v40 = value3
									if getgenvResult[tbl10.States[v40].Flag] ~= true then
										continue
									end
									return v40
								end
								return nil
							end
							return "PullLever"
						end
						local function fn_174(arg22, arg23)
							if v37.Stage ~= arg22 then
								if not arg23 then
									v37.FastAttackTarget = nil
									v37.FastAttackTargets = nil
									v37.ZombieBatch = nil
								end
								v37.Stage = arg22
								fn_3131("Stage: " .. arg22)
							end
							return
						end
						local function fn_1504(arg24, arg25, arg26)
							local clockResult2 = os.clock()
							local Notification, v41, v42
							if arg25 then
								if v37.LastNotice[arg25] then
									local v43 = clockResult2 - v37.LastNotice[arg25]
									if arg26 then
										if not (v43 < arg26) then
											v37.LastNotice[arg25] = clockResult2
											Notification = ReplicatedStorage:FindFirstChild("Notification")
											if Notification then
												v41, v42 = pcall(function()
													require(Notification).new("<Color=Red>Teddy Hub: " .. arg24 .. "<Color=/>"):Display()
													return
												end)
												if not v41 then
													fn_3131("Notification unavailable: " .. tostring(v42))
													fn_3131(arg24)
												end
											else
												fn_3131(arg24)
											end
										end
									elseif not (v43 < 5) then
										v37.LastNotice[arg25] = clockResult2
										Notification = ReplicatedStorage:FindFirstChild("Notification")
										if Notification then
											v41, v42 = pcall(function()
												require(Notification).new("<Color=Red>Teddy Hub: " .. arg24 .. "<Color=/>"):Display()
												return
											end)
											if not v41 then
												fn_3131("Notification unavailable: " .. tostring(v42))
												fn_3131(arg24)
											end
										else
											fn_3131(arg24)
										end
									end
								else
									v37.LastNotice[arg25] = clockResult2
									Notification = ReplicatedStorage:FindFirstChild("Notification")
									if Notification then
										v41, v42 = pcall(function()
											require(Notification).new("<Color=Red>Teddy Hub: " .. arg24 .. "<Color=/>"):Display()
											return
										end)
										if not v41 then
											fn_3131("Notification unavailable: " .. tostring(v42))
											fn_3131(arg24)
										end
									else
										fn_3131(arg24)
									end
								end
							else
								Notification = ReplicatedStorage:FindFirstChild("Notification")
								if Notification then
									v41, v42 = pcall(function()
										require(Notification).new("<Color=Red>Teddy Hub: " .. arg24 .. "<Color=/>"):Display()
										return
									end)
									if not v41 then
										fn_3131("Notification unavailable: " .. tostring(v42))
										fn_3131(arg24)
									end
								else
									fn_3131(arg24)
								end
							end
							return
						end
						local function fn_3124()
							local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
							if Remotes then
								Remotes = Remotes:FindFirstChild("CommF_")
							end
							local isAResult2
							if Remotes then
								isAResult2 = Remotes:IsA("RemoteFunction")
							else
								isAResult2 = Remotes
							end
							assert(isAResult2, "ReplicatedStorage.Remotes.CommF_ is unavailable")
							return Remotes
						end
						local function fn_2713(...)
							local v44 = table.pack(...)
							local tbl18 = {table.unpack(v44, 1, v44.n)}
							local v45 = tbl18[1]
							local flag9 = v45 == "Buso"
							local v46
							if not flag9 then
								flag9 = v45 == "SetTeam"
								if not flag9 then
									flag9 = v45 == "TravelDressrosa"
									if not flag9 then
										flag9 = v45 == "TravelZou"
										if not flag9 then
											flag9 = v45 == "requestEntrance"
											if not flag9 then
												flag9 = v45 == "BlackbeardReward"
												if not flag9 then
													flag9 = v45 == "gravestoneEvent"
													if not flag9 then
														while true do
															if v45 ~= "CyborgTrainer" then
																v46 = 39
																break
															else
																flag9 = tbl18[2] == "Buy"
																if flag9 then
																	v46 = 10
																	break
																else
																	v46 = 39
																	break
																end
															end
														end
														if v46 == 39 then
															flag9 = v45 == "LoadItem"
															if not flag9 then
																flag9 = v45 == "StartQuest"
																if not flag9 then
																	flag9 = v45 == "AbandonQuest"
																	if not flag9 then
																		while true do
																			if v45 ~= "LegendarySwordDealer" then
																				v46 = 73
																				break
																			else
																				flag9 = tbl18[2] == "2"
																				if flag9 then
																					v46 = 10
																					break
																				else
																					v46 = 73
																					break
																				end
																			end
																		end
																		if v46 == 73 then
																			while true do
																				if v45 ~= "MysteriousMan" then
																					v46 = 83
																					break
																				else
																					flag9 = tbl18[2] == "2"
																					if flag9 then
																						v46 = 10
																						break
																					else
																						v46 = 83
																						break
																					end
																				end
																			end
																			if v46 == 83 then
																				while true do
																					if v45 ~= "ColorsDealer" then
																						v46 = 85
																						break
																					else
																						flag9 = tbl18[2] == "2"
																						if flag9 then
																							v46 = 10
																							break
																						else
																							v46 = 85
																							break
																						end
																					end
																				end
																				if v46 == 85 then
																					while true do
																						if v45 ~= "EliteHunter" then
																							v46 = 94
																							break
																						else
																							flag9 = tbl18[2] ~= "Progress"
																							if flag9 then
																								v46 = 10
																								break
																							else
																								v46 = 94
																								break
																							end
																						end
																					end
																					if v46 == 94 then
																						while true do
																							if v45 ~= "TushitaProgress" then
																								v46 = 103
																								break
																							else
																								flag9 = tbl18[2] == "Torch"
																								if flag9 then
																									v46 = 10
																									break
																								else
																									v46 = 103
																									break
																								end
																							end
																						end
																						if v46 == 103 then
																							while true do
																								if v45 ~= "CDKQuest" then
																									v46 = 122
																									break
																								else
																									flag9 = tbl18[2] ~= "Progress"
																									if flag9 then
																										v46 = 10
																										break
																									else
																										v46 = 122
																										break
																									end
																								end
																							end
																							if v46 == 122 then
																								while true do
																									if v45 ~= "Bones" then
																										v46 = 131
																										break
																									else
																										flag9 = tbl18[2] == "Buy"
																										if flag9 then
																											v46 = 10
																											break
																										else
																											v46 = 131
																											break
																										end
																									end
																								end
																								if v46 == 131 then
																									while true do
																										if v45 ~= "soulGuitarBuy" then
																											v46 = 140
																											break
																										else
																											flag9 = tbl18[2] ~= true
																											if flag9 then
																												v46 = 10
																												break
																											else
																												v46 = 140
																												break
																											end
																										end
																									end
																									if v46 == 140 then
																										while true do
																											if v45 ~= "GuitarPuzzleProgress" then
																												v46 = 149
																												break
																											else
																												flag9 = tbl18[2] ~= "Check"
																												if flag9 then
																													v46 = 10
																													break
																												else
																													v46 = 149
																													break
																												end
																											end
																										end
																										if v46 == 149 then
																											flag9 = v45 == "Ectoplasm"
																											if flag9 then
																												flag9 = tbl18[2] == "Buy"
																												if not flag9 then
																													flag9 = tbl18[2] == "Change"
																												end
																											end
																										end
																									end
																								end
																							end
																						end
																					end
																				end
																			end
																		end
																	end
																end
															end
														end
													end
												end
											end
										end
									end
								end
							end
							local flag10 = v37.Generation == generation2
							if flag10 then
								local hopPending = v37.HopPending
								flag10 = not hopPending
								if not hopPending then
									flag10 = tbl18[2] == "2"
									if flag10 then
										while true do
											if v45 ~= "LegendarySwordDealer" then
												v46 = 217
												break
											else
												flag10 = getgenvResult.AutoBuySwordLegendary == true
												if flag10 then
													v46 = 174
													break
												else
													v46 = 217
													break
												end
											end
										end
										if v46 == 217 then
											flag10 = v45 == "ColorsDealer"
											if flag10 then
												flag10 = getgenvResult.AutoBuyHakiLegendary == true
											end
										end
									end
								end
							end
							if flag9 and not fn_395() and not flag10 and (v45 ~= "Buso" or getgenvResult.AutoBuso ~= true) then
								return nil
							else
								return fn_3124():InvokeServer(table.unpack(v44, 1, v44.n))
							end
						end
						local function fn_972(arg27)
							local character = localPlayer.Character
							local Backpack = localPlayer:FindFirstChild("Backpack")
							local flag11
							if character then
								flag11 = character:FindFirstChild(arg27) ~= nil
								if flag11 then
									return flag11
								end
								if Backpack then
									flag11 = Backpack:FindFirstChild(arg27) ~= nil
									if flag11 then
										return flag11
									end
								end
								return false
							else
								if Backpack then
									flag11 = Backpack:FindFirstChild(arg27) ~= nil
									if flag11 then
										return flag11
									end
								end
								return false
							end
							return flag11
						end
						local function fn_1027(p1)
							local x2 = localPlayer.Character
							local x3, x4 = x2 and (x2:FindFirstChildOfClass("Humanoid")), localPlayer:FindFirstChild("Backpack")
							local x5 = x2 and x2:FindFirstChild(p1) or x4 and x4:FindFirstChild(p1)
							if x3 then
								if x5 then
									if not (x5:IsA("Tool")) then
										return false
									end
								else
									return false
								end
							else
								return false
							end
							if x5.Parent == x4 then
								x3:EquipTool(x5)
							end
							return true
						end
						local function fn_1131()
							local Data = localPlayer:FindFirstChild("Data")
							if Data then
								Data = Data:FindFirstChild("Race")
							end
							if Data ~= nil and Data.Value == "Cyborg" then
								v37.LastRaceCheck = os.clock()
								v37.LastRaceCheckOk = true
								v37.LastRaceCheckError = nil
								v37.LastRaceOwned = true
								local lastCoreBrainSubmitted = v37.LastCoreBrainSubmitted
								if not lastCoreBrainSubmitted then
									lastCoreBrainSubmitted = false
								end
								v37.LastCoreBrainSubmitted = lastCoreBrainSubmitted
								return true, v37.LastCoreBrainSubmitted
							end
							local clockResult3 = os.clock()
							local lastRaceCheck = v37.LastRaceCheck
							if not lastRaceCheck then
								lastRaceCheck = -math.huge
							end
							local v47, v48, flag12
							if not (clockResult3 - lastRaceCheck < 2) then
								v37.LastRaceCheck = os.clock()
								v37.LastRaceCheckOk = false
								v47, v48 = pcall(fn_2713, "CyborgTrainer", "Check")
								if not v47 then
									v37.LastRaceCheckError = tostring(v48)
									error("CyborgTrainer Check failed: " .. tostring(v48))
								end
								v37.LastRaceCheckOk = true
								v37.LastRaceCheckError = nil
								v37.LastRaceValue = v48
								v37.LastRaceOwned = v48 == 2
								flag12 = v48 == true
								if not flag12 then
									flag12 = v48 == 1
								end
								v37.LastCoreBrainSubmitted = flag12
							else
								if not v37.LastRaceCheckOk then
									local lastRaceCheckError = v37.LastRaceCheckError
									if not lastRaceCheckError then
										lastRaceCheckError = "CyborgTrainer Check failed"
									end
									error(lastRaceCheckError)
									v37.LastRaceCheck = os.clock()
									v37.LastRaceCheckOk = false
									v47, v48 = pcall(fn_2713, "CyborgTrainer", "Check")
									if not v47 then
										v37.LastRaceCheckError = tostring(v48)
										error("CyborgTrainer Check failed: " .. tostring(v48))
									end
									v37.LastRaceCheckOk = true
									v37.LastRaceCheckError = nil
									v37.LastRaceValue = v48
									v37.LastRaceOwned = v48 == 2
									flag12 = v48 == true
									if not flag12 then
										flag12 = v48 == 1
									end
									v37.LastCoreBrainSubmitted = flag12
								end
							end
							return v37.LastRaceOwned, v37.LastCoreBrainSubmitted
						end
						local function fn_343()
							local clockResult4 = os.clock()
							local buyRace = v37.LastRemote.BuyRace
							if not buyRace then
								buyRace = 0
							end
							if not (clockResult4 - buyRace < 5) then
								v37.LastRemote.BuyRace = os.clock()
								local v49, v50 = pcall(fn_2713, "CyborgTrainer", "Buy")
								v37.LastRaceCheck = -math.huge
								v37.LastRaceCheckOk = false
								if not v49 then
									error("CyborgTrainer Buy failed: " .. tostring(v50))
								end
								fn_3131("CyborgTrainer Buy response: " .. tostring(v50))
								return true
							end
							return false
						end
						local function fn_2190()
							if not (v37.Generation ~= generation2) then
								local PlayerGui = localPlayer:FindFirstChild("PlayerGui")
								if game:IsLoaded() and Players2.LocalPlayer == localPlayer and (PlayerGui and localPlayer:FindFirstChild("DataLoaded")) and (PlayerGui:FindFirstChild("Main") or PlayerGui:FindFirstChild("Main (minimal)") or PlayerGui:FindFirstChild("TeamSelection")) then
									local v51
									if getgenvResult.Team ~= "Pirates" then
										v51 = "Marines"
									else
										v51 = "Pirates"
									end
									tbl3.Team = v51
									if localPlayer.Team and localPlayer.Team.Name == tbl3.Team then
										return true
									end
									local clockResult5, v52, v53
									while true do
										local Remotes2 = ReplicatedStorage:FindFirstChild("Remotes")
										local CommF_
										if Remotes2 then
											CommF_ = Remotes2:FindFirstChild("CommF_")
										else
											CommF_ = Remotes2
										end
										if not CommF_ or not CommF_:IsA("RemoteFunction") then
											return false
										end
										clockResult5 = os.clock()
										if v37.LastRemote.Team and clockResult5 - v37.LastRemote.Team < 3 then
											return false
										end
										v37.LastRemote.Team = clockResult5
										v52, v53 = pcall(function()
											return CommF_:InvokeServer("SetTeam", tbl3.Team)
										end)
										if not v37 then
											continue
										end
										break
									end
									if v37.Generation ~= generation2 then
										return false
									end
									if not (v52 or v37.LastTeamError and not (5 <= clockResult5 - v37.LastTeamError)) then
										v37.LastTeamError = clockResult5
										fn_3131("Team join failed: " .. tostring(v53))
									end
									local flag13 = localPlayer.Team ~= nil
									if flag13 then
										flag13 = localPlayer.Team.Name == tbl3.Team
									end
									return flag13
								end
							end
							return false
						end
						local function fn_1024()
							if not tbl17[game.PlaceId] then
								if not (type(getgenvResult.CheckPlaceId) ~= "number") then
									tbl17[getgenvResult.CheckPlaceId] = 1
								end
								if not (type(getgenvResult.CheckPlaceId2) ~= "number") then
									tbl17[getgenvResult.CheckPlaceId2] = 2
								end
								if not (type(getgenvResult.CheckPlaceId3) ~= "number") then
									tbl17[getgenvResult.CheckPlaceId3] = 3
								end
							end
							return tbl17[game.PlaceId]
						end
						local fn_2319 = nil
						local function fn_2734()
							local v54 = fn_1024()
							if v54 ~= 2 then
								if v54 ~= 1 and v54 ~= 3 then
									fn_174("unsupported place")
									fn_1504("Unsupported PlaceId " .. tostring(game.PlaceId) .. "; cannot determine sea.", "place", 15)
								else
									fn_174("travel to Sea 2")
									local clockResult6 = os.clock()
									local travel = v37.LastRemote.Travel
									if not travel then
										travel = 0
									end
									if 10 <= clockResult6 - travel then
										v37.LastRemote.Travel = os.clock()
										fn_2319()
										fn_2713("TravelDressrosa")
									end
								end
								return false
							end
							return true
						end
						local function fn_3186()
							if fn_1024() ~= 3 then
								if fn_1024() then
									fn_174("travel to Sea 3")
									local clockResult7 = os.clock()
									local travel2 = v37.LastRemote.Travel
									if not travel2 then
										travel2 = 0
									end
									if 10 <= clockResult7 - travel2 then
										v37.LastRemote.Travel = os.clock()
										fn_2319()
										fn_2713("TravelZou")
									end
								else
									fn_1504("Cannot determine sea for this PlaceId.", "place", 5)
								end
								return false
							end
							return true
						end
						local function fn_3065()
							local x1 = localPlayer.Character
							return x1 and (x1:FindFirstChild("HumanoidRootPart"))
						end
						local function fn_2698(p1)
							local x2 = Vector3.new(p1.LookVector.X, 0, p1.LookVector.Z)
							x2 = if x2.Magnitude < 0.001 then Vector3.new(0, 0, -1) else x2
							return CFrame.lookAt(p1.Position, p1.Position + x2, (Vector3.new(0, 1, 0)))
						end
						local function fn_2848()
							local x1 = v37.UprightHold
							v37.UprightHold = nil
							if not (x1) then
								return
							end
							if x1.Connection then
								x1.Connection:Disconnect()
							end
							if x1.Humanoid.Parent then
								x1.Humanoid.AutoRotate = x1.AutoRotate
							end
							x1.Alignment:Destroy()
							x1.Attachment:Destroy()
						end
						local function fn_2403(p1)
							if v37.UprightHold then
								if v37.UprightHold.Root == p1 then
									return
								end
							end
							fn_2848()
							local x2 = localPlayer.Character
							local x3 = x2 and (x2:FindFirstChildOfClass("Humanoid"))
							if not x3 then
								return
							end
							x2 = Instance.new("Attachment")
							x2.Name = "TeddyHubUprightAttachment"
							x2.Parent = p1
							local x4 = Instance.new("AlignOrientation")
							x4.Name = "TeddyHubUpright"
							x4.Mode = Enum.OrientationAlignmentMode.OneAttachment
							x4.Attachment0 = x2
							x4.MaxTorque = 10000000
							x4.MaxAngularVelocity = 30
							x4.Responsiveness = 40
							x4.RigidityEnabled = false
							p1.CFrame = fn_2698(p1.CFrame)
							p1.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
							x4.CFrame = p1.CFrame
							x4.Parent = p1
							local x5 = {Root = p1, Humanoid = x3}
							x5.AutoRotate = x3.AutoRotate
							x5.Alignment = x4
							x5.Attachment = x2
							v37.UprightHold = x5
							x3.AutoRotate = false
							x5.Connection = RunService.Stepped:Connect(function()
								if v37.UprightHold ~= x5 then
									return
								end
								if fn_395() then
									if fn_3065() ~= p1 then
										fn_2848()
										return
									elseif x3.Health <= 0 then
										fn_2848()
										return
									end
								else
									fn_2848()
									return
								end
								x4.CFrame = fn_2698(p1.CFrame)
								p1.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
							end)
						end
						local function fn_1758(p1)
							local x2 = fn_3065()
							local x3 = v37.FloatRoot and (if p1 then v37.FloatRoot ~= x2 else not p1)
							if x3 then
								local x4 = v37.FloatRoot:FindFirstChild("TeddyHubFloat")
								if x4 then
									x4:Destroy()
								end
								v37.FloatRoot = nil
							end
							if not (p1) then
								fn_2848()
							end
							if not (x2) then
								fn_2848()
								return
							end
							x3 = x2:FindFirstChild("TeddyHubFloat")
							if p1 then
								fn_2403(x2)
								v37.FloatRoot = x2
								if not x3 then
									x3 = Instance.new("BodyVelocity")
									x3.Name = "TeddyHubFloat"
									x3.Velocity = Vector3.new(0, 0, 0)
									x3.MaxForce = Vector3.new(100000, 100000, 100000)
									x3.P = 10000
									x3.Parent = x2
								end
							elseif x3 then
								x3:Destroy()
							end
						end
						local function fn_691(p1)
							v37.NoClipEnabled = p1
							if p1 then
								if v37.NoClipConnection then
									return
								end
								local x2, x3 = setmetatable, {__mode = "k"}
								v37.SavedCollision = x2({}, x3)
								v37.NoClipConnection = RunService.Stepped:Connect(function()
									local x4 = localPlayer.Character
									if not (x4) then
										return
									end
									local x5, x6 = ipairs, table.pack(x4:GetDescendants())
									for x7, x8 in x5(table.unpack(x6, 1, x6.n)) do
										if x8:IsA("BasePart") then
											if x8.Name ~= "TeddyHubFloat" then
												if v37.SavedCollision[x8] == nil then
													v37.SavedCollision[x8] = x8.CanCollide
												end
												x8.CanCollide = false
											end
										end
									end
								end)
								return
							end
							if v37.NoClipConnection then
								v37.NoClipConnection:Disconnect()
								v37.NoClipConnection = nil
							end
							local x9, x10 = pairs, v37.SavedCollision or {}
							for x11, x12 in x9(x10) do
								if x11.Parent then
									x11.CanCollide = x12
								end
							end
							v37.SavedCollision = nil
						end
						local function fn_2603(p1)
							local x2 = fn_351(p1)
							getgenvResult.TweenSpeed = x2
							if tbl3.TweenSpeed ~= x2 then
								tbl3.TweenSpeed = x2
								v37.TravelSpeed = {Cap = x2, NextRaise = 0}
								if v37.Tween then
									if v37.Tween.Kind == "SafeInstantTP" then
										v37.Tween.Speed = x2
									end
								end
							end
							return x2
						end
						local function fn_3039()
							if v37.Tween then
								v37.Tween:Cancel()
								v37.Tween = nil
							end
							v37.TweenGoal = nil
						end
						local function fn_558(p1, p2, p3, p4)
							local x5 = localPlayer.Character
							local x6 = x5 and (x5:FindFirstChildOfClass("Humanoid"))
							if not x6 or x6.Health <= 0 then
								return
							elseif p1.Parent ~= x5 then
								return
							end
							p3, p4 = math.max(tonumber(p3) or 350, 1), tonumber(p4) or 2.5
							local x7 = v37.Tween
							if x7 then
								if x7.Kind == "SafeInstantTP" then
									if x7.Root == p1 then
										if x7.Owner == v37.ActiveWorkflow then
											if x7.Generation == generation2 then
												x7.Goal = p2
												x7.Speed = p3
												x7.Radius = p4
												x7.Position = p1.Position
												x7.BestDistance = 1 / 0
												x7.LastProgressAt = os.clock()
												x7.Tracking = true
												x7.LastWritten = nil
												x7.LastDistance = nil
												v37.TweenGoal = p2
												return x7
											end
										end
									end
								end
							end
							fn_3039()
							v37.TravelSpeed = v37.TravelSpeed or {Cap = 1000, NextRaise = 0}
							local x8 = {Kind = "SafeInstantTP", Root = p1}
							x8.Owner = v37.ActiveWorkflow
							x8.Generation = generation2
							x8.Goal = p2
							x8.Speed = p3
							x8.Radius = p4
							x8.Position = p1.Position
							x8.BestDistance = 1 / 0
							x8.LastProgressAt = os.clock()
							x8.Tracking = true
							x8.PlaybackState = Enum.PlaybackState.Playing
							x8.Cancel = function(p9)
								p9.PlaybackState = Enum.PlaybackState.Cancelled
								if p9.Connection then
									p9.Connection:Disconnect()
									p9.Connection = nil
								end
								if v37.Tween == p9 then
									v37.Tween = nil
									v37.TweenGoal = nil
								end
							end
							v37.Tween = x8
							v37.TweenGoal = p2
							x8.Connection = RunService.Heartbeat:Connect(function(p10)
								if v37.Tween ~= x8 then
									x8:Cancel()
									return
								end
								if v37.Generation ~= generation2 or not fn_395() or v37.ActiveWorkflow ~= x8.Owner or localPlayer.Character ~= x5 or fn_3065() ~= p1 or p1.Parent ~= x5 or x6.Health <= 0 or p1.Anchored then
									x8:Cancel()
									fn_691(false)
									fn_1758(false)
									return
								end
								local x11, x12 = os.clock(), p1.Position
								local x13, x14 = (x8.Goal.Position - x12).Magnitude, v37.TravelSpeed
								if x13 < x8.BestDistance - 5 then
									x8.BestDistance = x13
									x8.LastProgressAt = x11
								elseif x11 - x8.LastProgressAt > 2.5 then
									x8.Tracking = false
								end
								if x8.Tracking and x8.LastWritten and x8.LastDistance and x13 > x8.LastDistance + 40 then
									x14.Cap = math.max(x14.Cap * 0.7, 120)
									x14.NextRaise = x11 + 3
									x8.Position = x12
								elseif x8.LastWritten then
									if (x12 - x8.LastWritten).Magnitude > 40 then
										x8.Position = x12
									end
								end
								x12 = x8.Goal.Position - x8.Position
								local x15, x16 = x12.Magnitude, math.min(math.min(x8.Speed, x14.Cap) * math.max(p10, 0), 18)
								if x15 > x16 then
									if x11 >= x14.NextRaise then
										x14.Cap = math.min(x14.Cap * 1.08, x8.Speed)
										x14.NextRaise = x11 + 1.5
									end
								end
								if x15 <= x16 then
									x8.Position = x8.Goal.Position
								elseif x15 <= 0.05 then
									x8.Position = x8.Goal.Position
								else
									x8.Position = x8.Position + x12 / x15 * x16
								end
								p1.CFrame = CFrame.new(x8.Position)
								p1.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
								p1.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
								x8.LastWritten = x8.Position
								x8.LastDistance = x13
								if (x8.Goal.Position - p1.Position).Magnitude <= x8.Radius then
									p1.CFrame = x8.Goal
									x8:Cancel()
								end
							end)
							return x8
						end
						local function fn_2789(p1, p2, p3)
							if not (p2) then
								v37.CombatFollow = nil
							end
							if not (fn_395()) then
								return false
							end
							local x4 = fn_3065()
							assert(x4, "Character HumanoidRootPart is unavailable")
							assert(typeof(p1) == "CFrame", "moveTo target must be a CFrame")
							p1 = fn_2698(p1)
							local x5, x6
							if fn_1024() == 2 then
								p2 = Vector3.new(923.2125244140625, 126.97600555419922, 32852.83203125)
								local x7, x8 = (x4.Position - p2).Magnitude, (p1.Position - p2).Magnitude
								if x7 >= 3000 ~= (x8 >= 3000) then
									local x9 = workspace:FindFirstChild("Map")
									local x10 = x9 and x9:FindFirstChild(x7 >= 3000 and "GhostShip" or "GhostShipInterior")
									x5 = x10 and (x10:FindFirstChild("Teleport"))
									assert(x5 and x5:IsA("BasePart") and x5:FindFirstChild("TouchInterest"), "Cursed Ship Teleport/TouchInterest is unavailable; waiting for map replication")
									p1 = fn_2698(x5.CFrame)
								end
								x6 = x5
							else
								x6 = x5
							end
							p2 = (x4.Position - p1.Position).Magnitude
							if p2 <= (x6 and 3 or p3 or 8) then
								fn_3039()
								fn_691(false)
								fn_1758(false)
								if x6 then
									local x11 = getgenvResult.firetouchinterest or firetouchinterest
									if type(x11) == "function" then
										if os.clock() - (v37.LastRemote.ShipTouch or -1 / 0) >= 2 then
											v37.LastRemote.ShipTouch = os.clock()
											local x12, x13, x14 = v37.ActiveWorkflow, xpcall(function()
												if fn_395() then
													if fn_3065() ~= x4 then
														return
													end
												else
													return
												end
												x11(x4, x6, 0)
												task.wait()
											end, debug.traceback)
											local x15, x16 = pcall(x11, x4, x6, 1)
											if not (x13) then
												error(x14)
											end
											if not (x15) then
												error(x16)
											end
											if fn_395() then
												if fn_3065() ~= x4 then
													return false
												elseif v37.ActiveWorkflow ~= x12 then
													return false
												end
											else
												return false
											end
										end
									end
									return false
								end
								return true
							end
							if v37.Tween then
								if v37.Tween.PlaybackState == Enum.PlaybackState.Playing then
									if v37.Tween.Root == x4 then
										if v37.Tween.Owner == v37.ActiveWorkflow then
											if v37.Tween.Generation == generation2 then
												if v37.TweenGoal then
													if (v37.TweenGoal.Position - p1.Position).Magnitude < 8 then
														return false
													end
												end
											end
										end
									end
								end
							end
							fn_691(true)
							fn_1758(true)
							fn_558(x4, p1, tbl3.TweenSpeed, 2.5)
							return false
						end
						local function fn_3084()
							if v37.ChestAttempt then
								v37.ChestAttempt:Cancel()
							end
							v37.CombatFollow = nil
							fn_3039()
							fn_691(false)
							fn_1758(false)
						end
						local function fn_854(arg28)
							if arg28 then
								local clockResult8 = os.clock()
								local lastJumpRequest = v37.LastJumpRequest
								if not lastJumpRequest then
									lastJumpRequest = 0
								end
								if not (clockResult8 - lastJumpRequest < 0.8) then
									v37.LastJumpRequest = os.clock()
									local v55, v56 = pcall(function()
										arg28.Jump = true
										arg28:ChangeState(Enum.HumanoidStateType.Jumping)
										return
									end)
									if not v55 then
										fn_3131("Humanoid jump request failed: " .. tostring(v56))
									end
								end
							end
							return
						end
						local function fn_2253()
							local character2 = localPlayer.Character
							if character2 then
								local Humanoid = character2:FindFirstChildOfClass("Humanoid")
								if Humanoid then
									local v57, v58 = pcall(requireResult.isSeated, Humanoid)
									local clockResult9, seatStuckSince, lastSeatEscape, v59, v60
									if v57 then
										if v58 ~= true then
											if Humanoid.Sit or Humanoid.SeatPart ~= nil then
												fn_3039()
												fn_691(false)
												fn_1758(false)
												clockResult9 = os.clock()
												seatStuckSince = v37.SeatStuckSince
												if not seatStuckSince then
													seatStuckSince = clockResult9
												end
												v37.SeatStuckSince = seatStuckSince
												if not (clockResult9 - v37.SeatStuckSince < 0.4) then
													lastSeatEscape = v37.LastSeatEscape
													if not lastSeatEscape then
														lastSeatEscape = 0
													end
													if not (clockResult9 - lastSeatEscape < 1.5) then
														v37.LastSeatEscape = clockResult9
														v59, v60 = pcall(requireResult.unseat, Humanoid)
														if not v59 then
															fn_3131("SeatUtil.unseat failed: " .. tostring(v60))
														end
														Humanoid.Sit = false
														fn_854(Humanoid)
														Humanoid = character2:FindFirstChild("HumanoidRootPart")
														if Humanoid then
															clockResult9 = CFrame.new
															Humanoid.CFrame = Humanoid.CFrame * clockResult9(0, 10, 0)
														end
													end
												end
												return true
											end
											v37.SeatStuckSince = nil
											return false
										end
									else
										local clockResult10 = os.clock()
										local lastSeatUtilWarning = v37.LastSeatUtilWarning
										if not lastSeatUtilWarning then
											lastSeatUtilWarning = 0
										end
										if 5 <= clockResult10 - lastSeatUtilWarning then
											v37.LastSeatUtilWarning = os.clock()
											fn_3131("SeatUtil.isSeated failed: " .. tostring(v58))
										end
										if Humanoid.Sit or Humanoid.SeatPart ~= nil then
											fn_3039()
											fn_691(false)
											fn_1758(false)
											clockResult9 = os.clock()
											seatStuckSince = v37.SeatStuckSince
											if not seatStuckSince then
												seatStuckSince = clockResult9
											end
											v37.SeatStuckSince = seatStuckSince
											if not (clockResult9 - v37.SeatStuckSince < 0.4) then
												lastSeatEscape = v37.LastSeatEscape
												if not lastSeatEscape then
													lastSeatEscape = 0
												end
												if not (clockResult9 - lastSeatEscape < 1.5) then
													v37.LastSeatEscape = clockResult9
													v59, v60 = pcall(requireResult.unseat, Humanoid)
													if not v59 then
														fn_3131("SeatUtil.unseat failed: " .. tostring(v60))
													end
													Humanoid.Sit = false
													fn_854(Humanoid)
													Humanoid = character2:FindFirstChild("HumanoidRootPart")
													if Humanoid then
														clockResult9 = CFrame.new
														Humanoid.CFrame = Humanoid.CFrame * clockResult9(0, 10, 0)
													end
												end
											end
											return true
										end
										v37.SeatStuckSince = nil
										return false
									end
									fn_3039()
									fn_691(false)
									fn_1758(false)
									clockResult9 = os.clock()
									seatStuckSince = v37.SeatStuckSince
									if not seatStuckSince then
										seatStuckSince = clockResult9
									end
									v37.SeatStuckSince = seatStuckSince
									if not (clockResult9 - v37.SeatStuckSince < 0.4) then
										lastSeatEscape = v37.LastSeatEscape
										if not lastSeatEscape then
											lastSeatEscape = 0
										end
										if not (clockResult9 - lastSeatEscape < 1.5) then
											v37.LastSeatEscape = clockResult9
											v59, v60 = pcall(requireResult.unseat, Humanoid)
											if not v59 then
												fn_3131("SeatUtil.unseat failed: " .. tostring(v60))
											end
											Humanoid.Sit = false
											fn_854(Humanoid)
											Humanoid = character2:FindFirstChild("HumanoidRootPart")
											if Humanoid then
												clockResult9 = CFrame.new
												Humanoid.CFrame = Humanoid.CFrame * clockResult9(0, 10, 0)
											end
										end
									end
									return true
								end
								v37.SeatStuckSince = nil
							else
								v37.SeatStuckSince = nil
							end
							return false
						end
						local function fn_2552()
							local Map = workspace:FindFirstChild("Map")
							if Map then
								Map = Map:FindFirstChild("CircleIsland")
								if Map then
									Map = Map:FindFirstChild("RaidSummon")
									if Map then
										Map = Map:FindFirstChild("Button")
										if Map then
											Map = Map:FindFirstChild("Main")
										end
									end
								end
							end
							return Map
						end
						local newResult5 = CFrame.new(-5570.053, 332.41363525391, -5965.91)
						local function fn_3061(arg29)
							if fn_395() then
								if arg29 then
									arg29 = arg29:FindFirstChildOfClass("ClickDetector")
								end
								assert(arg29, "RaidSummon ClickDetector is unavailable")
								local fireclickdetector_ = getgenvResult.fireclickdetector
								if not fireclickdetector_ then
									fireclickdetector_ = _G.fireclickdetector
								end
								assert(type(fireclickdetector_) == "function", "Executor fireclickdetector is unavailable")
								fireclickdetector_(arg29)
								return
							end
							return false
						end
						v37.LawFist = (function(arg30)
							local tbl19 = {}
							local function fn_3182()
								local attempt = tbl19.Attempt
								if attempt then
									if arg30.Active() and arg30.Job() == attempt.Job and not (arg30.Character() ~= attempt.Character or not arg30.Alive()) and not (attempt.Until < arg30.Now()) then
										return true
									end
									tbl19.Attempt = nil
								end
								return false
							end
							local function fn_2418(arg31)
								if fn_3182() then
									arg30.Confirm(tbl19.Attempt.Job, arg31)
									tbl19.Attempt = nil
									return true
								end
								return false
							end
							tbl19.Begin = function()
								if arg30.Active() and arg30.Alive() and arg30.HasFist() then
									tbl19.Attempt = {Job = arg30.Job(), Character = arg30.Character(), Until = arg30.Now() + 5}
									return true
								end
								return false
							end
							tbl19.Observe = function()
								if fn_3182() and not arg30.HasFist() then
									return fn_2418("Fist consumed after pedestal click")
								end
								return false
							end
							tbl19.Notify = function(arg32, arg33)
								if not (arg32 ~= "Notify" or type(arg33) ~= "string" or not fn_3182()) then
									local lowerResult = string.lower(arg33)
									if lowerResult:find("fist", 1, true) or not lowerResult:find("microchip", 1, true) or not (lowerResult:find("supply", 1, true) or lowerResult:find("not found", 1, true)) then
										return false
									end
									return fn_2418("Pedestal requested a Law Microchip")
								end
								return false
							end
							tbl19.Pending = function()
								return fn_3182()
							end
							tbl19.Cancel = function()
								tbl19.Attempt = nil
								return
							end
							return tbl19
						end)({
							Now = os.clock,
							Active = function()
								return fn_3074("Cyborg")
							end,
							Job = function()
								return game.JobId
							end,
							Character = function()
								return localPlayer.Character
							end,
							Alive = function()
								local character3 = localPlayer.Character
								if character3 then
									character3 = character3:FindFirstChildOfClass("Humanoid")
									if character3 then
										character3 = character3.Health > 0
										if character3 then
											character3 = fn_3065() ~= nil
										end
									end
								end
								return character3
							end,
							HasFist = function()
								return fn_972("Fist of Darkness")
							end,
							Confirm = function(arg34, arg35)
								v37.FistSubmitted = true
								v37.FistSubmissionJob = arg34
								v37.LastRemote.FistCheck = nil
								fn_3131("Law raid unlocked: " .. arg35)
								return
							end,
						})
						local Remotes3 = ReplicatedStorage:FindFirstChild("Remotes")
						if Remotes3 then
							local CommE = Remotes3:FindFirstChild("CommE")
							if CommE then
								v37.Connections[#v37.Connections + 1] = CommE.OnClientEvent:Connect(function(arg36, arg37)
									if not (v37.Generation ~= generation2) then
										v37.LawFist.Notify(arg36, arg37)
									end
									return
								end)
							end
						end
						local function fn_795()
							if fn_3074("Cyborg") then
								if v37.LawFist then
									v37.LawFist.Observe()
								end
								if v37.FistSubmitted ~= true or v37.FistSubmissionJob ~= game.JobId then
									local clockResult11 = os.clock()
									local fistCheck = v37.LastRemote.FistCheck
									if not fistCheck then
										fistCheck = -math.huge
									end
									if not (clockResult11 - fistCheck < 2) then
										v37.LastRemote.FistCheck = os.clock()
										local jobId2 = game.JobId
										local v61, v62 = pcall(fn_2713, "CheckBlockPart")
										if fn_3074("Cyborg") and game.JobId == jobId2 and (v61 and v62 == true) then
											v37.FistSubmitted = true
											v37.FistSubmissionJob = jobId2
											return true
										end
										return false
									end
									return false
								end
								return true
							end
							return false
						end
						local function fn_934(arg38, arg39)
							if fn_3074("Cyborg") and arg39 and fn_972("Fist of Darkness") then
								local character4 = localPlayer.Character
								local Humanoid2
								if character4 then
									Humanoid2 = character4:FindFirstChildOfClass("Humanoid")
								else
									Humanoid2 = character4
								end
								local v63 = fn_3065()
								local jobId3 = game.JobId
								local Fist_of_Darkness
								if character4 then
									Fist_of_Darkness = character4:FindFirstChild("Fist of Darkness")
								else
									Fist_of_Darkness = character4
								end
								if Humanoid2 and not (Humanoid2.Health <= 0) and (v63 and Fist_of_Darkness) and (Fist_of_Darkness:IsA("Tool") and not (14 < (v63.Position - newResult5.Position).Magnitude) and not (v37.LawFist and not v37.LawFist.Begin())) then
									local v64, v65 = pcall(fn_3061, arg38)
									if v64 then
										task.wait(0.5)
									else
										if v37.LawFist then
											v37.LawFist.Cancel()
										end
										error(v65)
									end
									if fn_3074("Cyborg") and game.JobId == jobId3 and not (localPlayer.Character ~= character4 or Humanoid2.Health <= 0) and fn_3065() == v63 then
										v37.LastRemote.Submit = os.clock()
										if fn_972("Fist of Darkness") then
											v37.LastRemote.FistCheck = nil
											if fn_795() then
												return true
											end
											fn_3131("RaidSummon did not confirm Fist submission; will verify again before resuming chest farming.")
											return false
										else
											v37.FistSubmitted = true
											v37.FistSubmissionJob = jobId3
											fn_3131("RaidSummon confirmed the Fist of Darkness submission.")
										end
										return true
									end
									return false
								end
							end
							return false
						end
						local function fn_817(arg40)
							local v66 = fn_2552()
							assert(v66, "Map.CircleIsland.RaidSummon.Button.Main is unavailable")
							local v67 = fn_3065()
							assert(v67, "Character HumanoidRootPart is unavailable")
							local character5 = localPlayer.Character
							local jobId4 = game.JobId
							if character5 then
								local Humanoid3 = character5:FindFirstChildOfClass("Humanoid")
								if Humanoid3 and not (Humanoid3.Health <= 0) then
									if not (14 < (v67.Position - newResult5.Position).Magnitude) then
										if fn_1027(arg40) then
											task.wait(0.3)
											if fn_3074("Cyborg") and localPlayer.Character == character5 and not (game.JobId ~= jobId4 or (fn_3065() ~= v67 or Humanoid3.Health <= 0)) and (fn_972(arg40) and not (14 < (v67.Position - newResult5.Position).Magnitude)) then
												fn_3061(v66)
												v37.LastRemote.Submit = os.clock()
												return true
											end
											return false
										end
										return false
									end
									fn_2789(newResult5)
									return false
								end
							end
							return false
						end
						local function fn_1597(arg41)
							if arg41:IsA("BasePart") then
								return arg41.CFrame
							end
							if arg41:IsA("Model") then
								return arg41:GetPivot()
							end
							return nil
						end
						local function fn_1753(arg42)
							local parent
							if arg42 then
								parent = arg42.Parent
								if parent then
									parent = arg42:IsDescendantOf(workspace)
									if parent then
										local IsDisabled = arg42:GetAttribute("IsDisabled")
										parent = not IsDisabled
										if not IsDisabled then
											local Ignored = arg42:FindFirstChild("Ignored")
											parent = not Ignored
											if not Ignored then
												parent = CollectionService:HasTag(arg42, "_ChestTagged")
											end
										end
									end
								end
							else
								parent = arg42
							end
							return parent
						end
						local function fn_657()
							local v68 = fn_3065()
							if v68 then
								local v69, v70, v71 = ipairs(CollectionService:GetTagged("_ChestTagged"))
								local v72 = nil
								local v73 = nil
								for key4, value4 in v69, v70, v71 do
									local v74 = value4
									if fn_1753(v74) and not v37.SeenChests[v74] then
										local clockResult12 = os.clock()
										local v75 = v37.ChestRetryAt[v74]
										if v75 then
											if not (v75 <= clockResult12) then
												continue
											end
										elseif not (0 <= clockResult12) then
											continue
										end
										local v76 = fn_1597(v74)
										if v76 then
											local magnitude = (v68.Position - v76.Position).Magnitude
											if v72 and not (magnitude < v72) then
												continue
											end
											v72 = magnitude
											v73 = v74
											continue
										end
										continue
									end
								end
								return v73
							end
							return nil
						end
						local function fn_3673()
							local _WorldOrigin = workspace:FindFirstChild("_WorldOrigin")
							if _WorldOrigin then
								_WorldOrigin = _WorldOrigin:FindFirstChild("PlayerSpawns")
								if _WorldOrigin then
									_WorldOrigin = _WorldOrigin:FindFirstChild("Pirates")
								end
							end
							local v77 = fn_3065()
							if _WorldOrigin then
								if v77 then
									local seenChestSpawns = v37.SeenChestSpawns
									if not seenChestSpawns then
										seenChestSpawns = {}
									end
									v37.SeenChestSpawns = seenChestSpawns
									local v78, v79, v80 = ipairs(_WorldOrigin:GetChildren())
									local v81 = nil
									local v82 = nil
									for key5, value5 in v78, v79, v80 do
										local v83 = value5
										local Part = v83:FindFirstChild("Part")
										if Part and not v83:FindFirstChild("Ignored") and not v37.SeenChestSpawns[Part] then
											local magnitude2 = (v77.Position - Part.Position).Magnitude
											if v81 and not (magnitude2 < v81) then
												continue
											end
											v81 = magnitude2
											v82 = Part
											continue
										end
									end
									if not v82 then
										local clockResult13 = os.clock()
										local lastChestSpawnReset = v37.LastChestSpawnReset
										if not lastChestSpawnReset then
											lastChestSpawnReset = 0
										end
										if 30 < clockResult13 - lastChestSpawnReset then
											v37.SeenChestSpawns = {}
											v37.SeenChests = {}
											v37.LastChestSpawnReset = os.clock()
										end
									end
									return v82
								end
								return nil
							end
							return nil
						end
						fn_2319 = function(arg43)
							if getgenvResult.AutoLoadScript == false then
								return false
							end
							local flag14 = arg43 == true
							local v84
							if flag14 then
								v84 = flag14
							else
								v84 = fn_395()
							end
							assert(v84, "No enabled workflow owns this teleport")
							local GetLocationResult = tbl.GetLocation()
							local queue_on_teleport = getgenvResult.queue_on_teleport
							local v85, queue_on_teleport2
							if queue_on_teleport then
								v85 = GetLocationResult
								queue_on_teleport2 = queue_on_teleport
							else
								v85 = GetLocationResult
								queue_on_teleport2 = _G.queue_on_teleport
							end
							local v86 = v85
							local v87 = queue_on_teleport2
							if getgenvResult.syn then
								local v88 = v86
								local queue_on_teleport3 = v87
								if type(getgenvResult.syn.queue_on_teleport) == "function" then
									queue_on_teleport3 = getgenvResult.syn.queue_on_teleport
								end
								v86 = v88
								v87 = queue_on_teleport3
							end
							local v89 = v86
							local v90 = v87
							assert(type(v90) == "function", "Executor queue_on_teleport is unavailable; cannot resume after teleport")
							local tostringResult2 = tostring(getgenvResult.cyborgrace == true)
							local format = string.format
							local team = getgenvResult.Team
							local v91, v92, v93, v94, v95
							if team then
								v91 = v89
								v92 = v90
								v93 = tostringResult2
								v94 = format
								v95 = team
							else
								v91 = v89
								v92 = v90
								v93 = tostringResult2
								v94 = format
								v95 = "Marines"
							end
							local v96 = v91
							local v97 = v92
							local v98 = v93
							local v99 = v94("%q", v95)
							local tostringResult3 = tostring(getgenvResult.autosoulguitar == true)
							local tostringResult4 = tostring(getgenvResult.autoghoulrace == true)
							local tostringResult5 = tostring(getgenvResult.autottk == true)
							local tostringResult6 = tostring(getgenvResult.autoyama == true)
							local tostringResult7 = tostring(getgenvResult.autotushita == true)
							local tostringResult8 = tostring(getgenvResult.autocdk == true)
							local tostringResult9 = tostring(getgenvResult.autohakilegendary == true)
							local tostringResult10 = tostring(getgenvResult.AutoPullLevel == true)
							local tostringResult11 = tostring(getgenvResult.autofactoryhop == true)
							local tostringResult12 = tostring(getgenvResult.autopirateraidhop == true)
							local tostringResult13 = tostring(getgenvResult.autofruithop == true)
							local tostringResult14 = tostring(getgenvResult.autoberryhop == true)
							local tostringResult15 = tostring(getgenvResult.AutoRandomFruit == true)
							local tostringResult16 = tostring(getgenvResult.AutoStoreFruit == true)
							local tostringResult17 = tostring(getgenvResult.TeleportMirageIsland == true)
							local tostringResult18 = tostring(getgenvResult.TeleportVolcanicIsland == true)
							local tostringResult19 = tostring(getgenvResult.TeleportKitsuneIsland == true)
							local format2 = string.format
							local jSONEncode = HttpService.JSONEncode
							local hint = tbl10.States.Fruit.Hint
							if not hint then
								hint = {}
							end
							local v100 = format2("%q", jSONEncode(HttpService, hint))
							local format3 = string.format
							local target = tbl6.Target
							local v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111
							if target then
								v101 = v96
								v102 = v97
								v103 = v98
								v104 = v99
								v105 = tostringResult3
								v106 = tostringResult5
								v107 = tostringResult11
								v108 = tostringResult16
								v109 = v100
								v110 = format3
								v111 = target
							else
								v101 = v96
								v102 = v97
								v103 = v98
								v104 = v99
								v105 = tostringResult3
								v106 = tostringResult5
								v107 = tostringResult11
								v108 = tostringResult16
								v109 = v100
								v110 = format3
								v111 = ""
							end
							local v112 = v101
							local v113 = v102
							local v114 = v103
							local v115 = v104
							local v116 = v105
							local v117 = v106
							local v118 = v107
							local v119 = v108
							local v120 = v109
							local v121 = v110("%q", v111)
							local format4 = string.format
							local training = tbl11.States.CDK.Training
							local v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133
							if training then
								v122 = v112
								v123 = v113
								v124 = v114
								v125 = v115
								v126 = v116
								v127 = v117
								v128 = v118
								v129 = v119
								v130 = v120
								v131 = v121
								v132 = format4
								v133 = training
							else
								v122 = v112
								v123 = v113
								v124 = v114
								v125 = v115
								v126 = v116
								v127 = v117
								v128 = v118
								v129 = v119
								v130 = v120
								v131 = v121
								v132 = format4
								v133 = ""
							end
							local v134 = v122
							local v135 = v123
							local v136 = v124
							local v137 = v125
							local v138 = v126
							local v139 = v127
							local v140 = v128
							local v141 = v129
							local v142 = v130
							local v143 = v131
							local v144 = v132("%q", v133)
							local tostringResult20 = tostring(tbl11.States.Tushita.HydraReady == true)
							local format5 = string.format
							local selectedWeapon = getgenvResult.SelectedWeapon
							local v145, v146, v147, v148, v149, v150, v151, v152, v153, v154, v155, v156, v157, v158
							if selectedWeapon then
								v145 = v134
								v146 = v135
								v147 = v136
								v148 = v137
								v149 = v138
								v150 = v139
								v151 = v140
								v152 = v141
								v153 = v142
								v154 = v143
								v155 = v144
								v156 = tostringResult20
								v157 = format5
								v158 = selectedWeapon
							else
								v145 = v134
								v146 = v135
								v147 = v136
								v148 = v137
								v149 = v138
								v150 = v139
								v151 = v140
								v152 = v141
								v153 = v142
								v154 = v143
								v155 = v144
								v156 = tostringResult20
								v157 = format5
								v158 = "Melee"
							end
							local v159 = v145
							local v160 = v146
							local v161 = v147
							local v162 = v148
							local v163 = v149
							local v164 = v150
							local v165 = v151
							local v166 = v152
							local v167 = v153
							local v168 = v154
							local v169 = v155
							local v170 = v156
							local v171 = v157("%q", v158)
							local tostringResult21 = tostring(fn_351(getgenvResult.TweenSpeed))
							local tostringResult22 = tostring(getgenvResult.AutoBuso == true)
							local tostringResult23 = tostring(getgenvResult.TurnOnRaceV3 == true)
							local tostringResult24 = tostring(getgenvResult.TurnOnRaceV4 == true)
							local tostringResult25 = tostring(getgenvResult.TurnOnObservationHaki == true)
							local tostringResult26 = tostring(getgenvResult.autofarmboss == true)
							local tostringResult27 = tostring(getgenvResult.autofarmbosshop == true)
							local tostringResult28 = tostring(getgenvResult.AutoBuySwordLegendary == true)
							local tostringResult29 = tostring(getgenvResult.AutoBuyHakiLegendary == true)
							local format6 = string.format
							local selectedboss = getgenvResult.selectedboss
							local v172, v173, v174, v175, v176, v177, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187, v188, v189, v190
							if selectedboss then
								v172 = v159
								v173 = v160
								v174 = selectedboss
								v175 = v161
								v176 = v162
								v177 = v163
								v178 = v164
								v179 = v165
								v180 = v166
								v181 = v167
								v182 = v168
								v183 = v169
								v184 = v170
								v185 = v171
								v186 = tostringResult21
								v187 = tostringResult26
								v188 = tostringResult28
								v189 = tostringResult29
								v190 = format6
							else
								v172 = v159
								v173 = v160
								v174 = "Rip Indra"
								v175 = v161
								v176 = v162
								v177 = v163
								v178 = v164
								v179 = v165
								v180 = v166
								v181 = v167
								v182 = v168
								v183 = v169
								v184 = v170
								v185 = v171
								v186 = tostringResult21
								v187 = tostringResult26
								v188 = tostringResult28
								v189 = tostringResult29
								v190 = format6
							end
							local v191 = v173
							local v192 = "local e=getgenv(); e.AutoLoadScript=true; e.cyborgrace=" .. v175 .. "; e.Team=" .. v176 .. "; e.autosoulguitar=" .. v177 .. "; e.autoghoulrace=" .. tostringResult4 .. "; e.autottk=" .. v178 .. "; e.autoyama=" .. tostringResult6 .. "; e.autotushita=" .. tostringResult7 .. "; e.autocdk=" .. tostringResult8 .. "; e.autohakilegendary=" .. tostringResult9 .. "; e.AutoPullLevel=" .. tostringResult10 .. "; e.autofactoryhop=" .. v179 .. "; e.autopirateraidhop=" .. tostringResult12 .. "; e.autofruithop=" .. tostringResult13 .. "; e.autoberryhop=" .. tostringResult14 .. "; e.AutoRandomFruit=" .. tostringResult15 .. "; e.AutoStoreFruit=" .. v180 .. "; e.TeleportMirageIsland=" .. tostringResult17 .. "; e.TeleportVolcanicIsland=" .. tostringResult18 .. "; e.TeleportKitsuneIsland=" .. tostringResult19 .. "; e.__TeddyHubFruitHint=game:GetService('HttpService'):JSONDecode(" .. v181 .. ")" .. "; e.__TeddyHubHakiTarget=" .. v182 .. "; e.__TeddyHubCDKTraining=" .. v183 .. "; e.__TeddyHubTushitaHydraReady=" .. v184 .. "; e.SelectedWeapon=" .. v185 .. "; e.TweenSpeed=" .. v186 .. "; e.AutoBuso=" .. tostringResult22 .. "; e.TurnOnRaceV3=" .. tostringResult23 .. "; e.TurnOnRaceV4=" .. tostringResult24 .. "; e.TurnOnObservationHaki=" .. tostringResult25 .. "; e.autofarmboss=" .. v187 .. "; e.autofarmbosshop=" .. tostringResult27 .. "; e.AutoBuySwordLegendary=" .. v188 .. "; e.AutoBuyHakiLegendary=" .. v189 .. "; e.selectedboss=" .. v190("%q", v174) .. "; e.__TeddyHubResume=true; " .. tbl.BuildLoader(v172)
							local flag15 = getgenvResult.AutoPullLevel == true
							local v193, v194, flag16
							if flag15 then
								v193 = v192
								v194 = v191
								flag16 = flag15
							else
								v193 = v192
								v194 = v191
								flag16 = getgenvResult.autofarmboss == true
							end
							local v195 = v193
							local v196 = v194
							local flag17 = flag16
							if not flag17 then
								flag17 = getgenvResult.autoghoulrace == true
							end
							local v197 = v195
							local v198 = v196
							local flag18 = flag17
							if not flag18 then
								flag18 = getgenvResult.autottk == true
							end
							local v199 = v197
							local v200 = v198
							local flag19 = flag18
							if not flag19 then
								flag19 = getgenvResult.autoyama == true
							end
							local v201 = v199
							local v202 = v200
							local flag20 = flag19
							if not flag20 then
								flag20 = getgenvResult.autotushita == true
							end
							local v203 = v201
							local v204 = v202
							local flag21 = flag20
							if not flag21 then
								flag21 = getgenvResult.autocdk == true
							end
							local v205 = v203
							local v206 = v204
							local flag22 = flag21
							if not flag22 then
								flag22 = getgenvResult.autohakilegendary == true
							end
							local v207 = v205
							local v208 = v206
							local flag23 = flag22
							if not flag23 then
								flag23 = getgenvResult.autofactoryhop == true
							end
							local v209 = v207
							local v210 = v208
							local flag24 = flag23
							if not flag24 then
								flag24 = getgenvResult.autopirateraidhop == true
							end
							local v211 = v209
							local v212 = v210
							local flag25 = flag24
							if not flag25 then
								flag25 = getgenvResult.autofruithop == true
							end
							local v213 = v211
							local v214 = v212
							local flag26 = flag25
							if not flag26 then
								flag26 = getgenvResult.autoberryhop == true
							end
							local v215 = v213
							local v216 = v214
							if flag26 then
								v215 = "getgenv().__TeddyHubBossVisited=game:GetService('HttpService'):JSONDecode(" .. string.format("%q", HttpService:JSONEncode(v37.BossVisited)) .. "); " .. v215
							end
							v216("local autoEnv = getgenv()\nif autoEnv.AutoLoadScript == false then return end\nlocal exists, read = autoEnv.isfile or isfile, autoEnv.readfile or readfile\nif type(exists) == \"function\" and type(read) == \"function\" then\n\tlocal players = game:GetService(\"Players\")\n\trepeat task.wait() until players.LocalPlayer\n\tlocal configPath = \"TeddyHubHopBoss/ConfigMain/\" .. players.LocalPlayer.Name .. \".json\"\n\tlocal ok, saved = pcall(function()\n\t\tif exists(configPath) then return game:GetService(\"HttpService\"):JSONDecode(read(configPath)) end\n\tend)\n\tif ok and type(saved) == \"table\" and type(saved.Setting) == \"table\" and saved.Setting.AutoLoadScript == false then return end\nend\n" .. v215)
							return true
						end
						local function fn_3486(arg44)
							if fn_395() and not fn_972("Fist of Darkness") and not (fn_972("Core Brain") or fn_972("Microchip")) then
								local flag27 = arg44 == "moon"
								if not flag27 then
									flag27 = v37.ChestCount >= tbl3.ChestLimit
									if flag27 then
										local clockResult14 = os.clock()
										local lastChestCollected = v37.LastChestCollected
										if not lastChestCollected then
											lastChestCollected = 0
										end
										flag27 = clockResult14 - lastChestCollected >= 0.75
									end
								end
								return flag27
							end
							return false
						end
						local function fn_3378(arg45)
							if not arg45 then
								arg45 = "chest"
							end
							if fn_3486(arg45) and not v37.HopPending then
								local clockResult15 = os.clock()
								local hop = v37.LastRemote.Hop
								if not hop then
									hop = 0
								end
								if not (clockResult15 - hop < 15) then
									local __ServerBrowser = ReplicatedStorage:FindFirstChild("__ServerBrowser")
									local isAResult3
									if __ServerBrowser then
										isAResult3 = __ServerBrowser:IsA("RemoteFunction")
									else
										isAResult3 = __ServerBrowser
									end
									assert(isAResult3, "ReplicatedStorage.__ServerBrowser is unavailable")
									v37.LastRemote.Hop = os.clock()
									v37.HopPending = true
									local v217 = 0
									while true do
										if v217 + 1 <= 100 then
											local v218 = v217 + 1
											v217 = v217 + 1
											if fn_3486(arg45) then
												local v219, v220 = pcall(function()
													return __ServerBrowser:InvokeServer(v218)
												end)
												if v219 and type(v220) == "table" then
													local v221, v222, v223 = pairs(v220)
													local v224 = v217
													for i in v221, v222, v223 do
														local v225 = i
														if type(v225) ~= "string" or v225 == game.JobId then
															continue
														end
														if fn_3486(arg45) then
															fn_2319()
															__ServerBrowser:InvokeServer("teleport", v225)
															return
														end
														v37.HopPending = false
														return
													end
													v217 = v224
													continue
												end
												if v219 then
													continue
												end
												fn_3131("ServerBrowser query failed: " .. tostring(v220))
												break
											end
											v37.HopPending = false
											return
										end
										break
									end
									local data = HttpService:JSONDecode((game:HttpGet(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)))).data
									if not data then
										data = {}
									end
									for key6, value6 in ipairs(data) do
										local v226 = value6
										if v226.id ~= game.JobId and type(v226.playing) == "number" and not (type(v226.maxPlayers) ~= "number" or not (v226.playing < v226.maxPlayers)) then
											if fn_3486(arg45) then
												fn_2319()
												__ServerBrowser:InvokeServer("teleport", v226.id)
												return
											end
											v37.HopPending = false
											return
										end
									end
									v37.HopPending = false
									fn_3131("No public server available to hop into.")
								end
							end
							return
						end
						local tbl20 = {
							Count = function(arg46)
								if not (v37.ChestAttempt ~= arg46 or not arg46.Confirmed or v37.SeenChests[arg46.Chest]) then
									v37.SeenChests[arg46.Chest] = true
									v37.ChestCount = v37.ChestCount + 1
									v37.LastChestCollected = os.clock()
									arg46:Cancel()
									fn_3084()
									fn_3131("Chest confirmed by server: " .. v37.ChestCount .. "/" .. tbl3.ChestLimit)
								end
								return
							end,
						}
						tbl20.Watch = function(arg47, arg48, arg49)
							if v37.ChestAttempt then
								v37.ChestAttempt:Cancel()
							end
							local tbl21 = {
								Chest = arg47,
								Position = arg48.Position,
								Root = arg49,
								Character = localPlayer.Character,
								Owner = v37.ActiveWorkflow,
								Connections = {},
								Cancel = function(arg50)
									for key7, value7 in ipairs(arg50.Connections) do
										value7:Disconnect()
									end
									arg50.Connections = {}
									if not (v37.ChestAttempt ~= arg50) then
										v37.ChestAttempt = nil
										v37.CurrentChest = nil
										v37.CurrentChestSince = nil
									end
									return
								end,
								Observe = function(arg51)
									if not (v37.ChestAttempt ~= arg51) then
										local character6 = arg51.Character
										if character6 then
											character6 = arg51.Character:FindFirstChildOfClass("Humanoid")
										end
										if v37.Generation ~= generation2 or not fn_395() or (v37.ActiveWorkflow ~= arg51.Owner or localPlayer.Character ~= arg51.Character) or (fn_3065() ~= arg51.Root or not character6 or character6.Health <= 0) then
											arg51:Cancel()
										else
											local clockResult16 = os.clock()
											local magnitude3 = (arg51.Root.Position - arg51.Position).Magnitude
											if magnitude3 <= 9 then
												local nearSince = arg51.NearSince
												if not nearSince then
													nearSince = clockResult16
												end
												arg51.NearSince = nearSince
												arg51.LastNearAt = clockResult16
											else
												if 40 < magnitude3 then
													arg51.NearSince = nil
												end
											end
											if arg51.LastNearAt and clockResult16 - arg51.LastNearAt <= 2 and arg51.Chest:GetAttribute("IsDisabled") == true then
												arg51.Confirmed = true
												tbl20.Count(arg51)
											elseif fn_1753(arg51.Chest) then
												arg51.UnavailableSince = nil
											else
												local unavailableSince = arg51.UnavailableSince
												if not unavailableSince then
													unavailableSince = clockResult16
												end
												arg51.UnavailableSince = unavailableSince
											end
										end
									end
									return
								end,
							}
							v37.ChestAttempt = tbl21
							v37.CurrentChest = arg47
							v37.CurrentChestSince = os.clock()
							tbl21.Connections[1] = arg47:GetAttributeChangedSignal("IsDisabled"):Connect(function()
								tbl21:Observe()
								return
							end)
							tbl21.Connections[2] = RunService.Heartbeat:Connect(function()
								tbl21:Observe()
							end)
							tbl21:Observe()
							return tbl21
						end
						local function fn_3560()
							if fn_395() then
								if fn_972("Fist of Darkness") then
									fn_3084()
									v37.CurrentChest = nil
								elseif not (tbl3.ChestLimit <= v37.ChestCount) then
									if not fn_2253() then
										local currentChest = v37.CurrentChest
										local chestAttempt = v37.ChestAttempt
										local v227, v228, magnitude4, clockResult17, character7, clockResult18
										if currentChest then
											if chestAttempt then
												chestAttempt:Observe()
												if not (v37.ChestAttempt ~= chestAttempt) then
													if fn_1753(currentChest) then
														v227 = fn_1597(currentChest)
														if v227 then
															v228 = fn_3065()
															if v228 then
																if not chestAttempt then
																	chestAttempt = tbl20.Watch(currentChest, v227, v228)
																end
																if not (v37.ChestAttempt ~= chestAttempt) then
																	magnitude4 = (v228.Position - v227.Position).Magnitude
																	if 4 < magnitude4 then
																		fn_2789(v227 + Vector3.new(0, 2, 0), false, 2)
																	else
																		fn_3039()
																		fn_691(false)
																		fn_1758(false)
																		clockResult17 = localPlayer
																		if 4 < magnitude4 then
																			clockResult18 = os.clock()
																			if not (clockResult17 - clockResult18 <= 2) then
																				fn_3084()
																				v37.CurrentChest = nil
																				v37.CurrentChestSince = nil
																			end
																		else
																			character7 = clockResult17.Character
																			if character7 then
																				character7 = character7:FindFirstChildOfClass("Humanoid")
																			end
																			fn_854(character7)
																			if fn_972("Fist of Darkness") then
																				fn_3084()
																				v37.CurrentChest = nil
																			else
																				chestAttempt:Observe()
																				if not (v37.ChestAttempt ~= chestAttempt or not chestAttempt.NearSince or not (6 <= os.clock() - chestAttempt.NearSince)) then
																					v37.ChestRetryAt[currentChest] = os.clock() + 15
																					fn_3084()
																					fn_1504("No server confirmation after reaching chest; retry later. Counter unchanged.", "chest-stalled", 5)
																				end
																			end
																		end
																	end
																end
															end
														else
															fn_3084()
															v37.CurrentChest = nil
														end
													elseif chestAttempt and chestAttempt.LastNearAt then
														clockResult17 = os.clock()
														clockResult18 = chestAttempt.UnavailableSince
														if not clockResult18 then
															clockResult18 = os.clock()
														end
														if not (clockResult17 - clockResult18 <= 2) then
															fn_3084()
															v37.CurrentChest = nil
															v37.CurrentChestSince = nil
														end
													else
														fn_3084()
														v37.CurrentChest = nil
														v37.CurrentChestSince = nil
													end
												end
											elseif fn_1753(currentChest) then
												v227 = fn_1597(currentChest)
												if v227 then
													v228 = fn_3065()
													if v228 then
														if not chestAttempt then
															chestAttempt = tbl20.Watch(currentChest, v227, v228)
														end
														if not (v37.ChestAttempt ~= chestAttempt) then
															magnitude4 = (v228.Position - v227.Position).Magnitude
															if 4 < magnitude4 then
																fn_2789(v227 + Vector3.new(0, 2, 0), false, 2)
															else
																fn_3039()
																fn_691(false)
																fn_1758(false)
																clockResult17 = localPlayer
																if 4 < magnitude4 then
																	clockResult18 = os.clock()
																	if not (clockResult17 - clockResult18 <= 2) then
																		fn_3084()
																		v37.CurrentChest = nil
																		v37.CurrentChestSince = nil
																	end
																else
																	character7 = clockResult17.Character
																	if character7 then
																		character7 = character7:FindFirstChildOfClass("Humanoid")
																	end
																	fn_854(character7)
																	if fn_972("Fist of Darkness") then
																		fn_3084()
																		v37.CurrentChest = nil
																	else
																		chestAttempt:Observe()
																		if not (v37.ChestAttempt ~= chestAttempt or not chestAttempt.NearSince or not (6 <= os.clock() - chestAttempt.NearSince)) then
																			v37.ChestRetryAt[currentChest] = os.clock() + 15
																			fn_3084()
																			fn_1504("No server confirmation after reaching chest; retry later. Counter unchanged.", "chest-stalled", 5)
																		end
																	end
																end
															end
														end
													end
												else
													fn_3084()
													v37.CurrentChest = nil
												end
											elseif chestAttempt and chestAttempt.LastNearAt then
												clockResult17 = os.clock()
												clockResult18 = chestAttempt.UnavailableSince
												if not clockResult18 then
													clockResult18 = os.clock()
												end
												if not (clockResult17 - clockResult18 <= 2) then
													fn_3084()
													v37.CurrentChest = nil
													v37.CurrentChestSince = nil
												end
											else
												fn_3084()
												v37.CurrentChest = nil
												v37.CurrentChestSince = nil
											end
										else
											currentChest = fn_657()
											if currentChest then
												v227 = fn_1597(currentChest)
												if v227 then
													v228 = fn_3065()
													if v228 then
														if not chestAttempt then
															chestAttempt = tbl20.Watch(currentChest, v227, v228)
														end
														if not (v37.ChestAttempt ~= chestAttempt) then
															magnitude4 = (v228.Position - v227.Position).Magnitude
															if 4 < magnitude4 then
																fn_2789(v227 + Vector3.new(0, 2, 0), false, 2)
															else
																fn_3039()
																fn_691(false)
																fn_1758(false)
																clockResult17 = localPlayer
																if 4 < magnitude4 then
																	clockResult18 = os.clock()
																	if not (clockResult17 - clockResult18 <= 2) then
																		fn_3084()
																		v37.CurrentChest = nil
																		v37.CurrentChestSince = nil
																	end
																else
																	character7 = clockResult17.Character
																	if character7 then
																		character7 = character7:FindFirstChildOfClass("Humanoid")
																	end
																	fn_854(character7)
																	if fn_972("Fist of Darkness") then
																		fn_3084()
																		v37.CurrentChest = nil
																	else
																		chestAttempt:Observe()
																		if not (v37.ChestAttempt ~= chestAttempt or not chestAttempt.NearSince or not (6 <= os.clock() - chestAttempt.NearSince)) then
																			v37.ChestRetryAt[currentChest] = os.clock() + 15
																			fn_3084()
																			fn_1504("No server confirmation after reaching chest; retry later. Counter unchanged.", "chest-stalled", 5)
																		end
																	end
																end
															end
														end
													end
												else
													fn_3084()
													v37.CurrentChest = nil
												end
											else
												local v229 = fn_3673()
												if v229 then
													if fn_2789(v229.CFrame) then
														v37.SeenChestSpawns[v229] = true
													end
												else
													fn_1504("Waiting for collectable chests to load or respawn.", "chest-empty", 5)
												end
											end
										end
									end
								else
									fn_3084()
									fn_1504("Collected 50 chests; checking Fist of Darkness before server hop.", "chest-hop", 5)
									fn_3378("chest")
								end
							end
							return
						end
						local function fn_925()
							local Enemies = workspace:FindFirstChild("Enemies")
							local Order, key8, value8, Humanoid4
							if Enemies then
								Order = Enemies:FindFirstChild("Order")
								if Order then
									local Humanoid5 = Order:FindFirstChildOfClass("Humanoid")
									if Humanoid5 then
										if not (0 < Humanoid5.Health) or not Order:FindFirstChild("HumanoidRootPart") then
											for it, it2 in ipairs(Enemies:GetChildren()) do
												key8 = it
												value8 = it2
												Order = value8
												Humanoid4 = Order:FindFirstChildOfClass("Humanoid")
												if string.find(string.lower(Order.Name), "order", 1, true) and Humanoid4 and not (not (0 < Humanoid4.Health) or not Order:FindFirstChild("HumanoidRootPart")) then
													return Order
												end
											end
											return nil
										end
										return Order
									end
									if Enemies then
										for it3, it4 in ipairs(Enemies:GetChildren()) do
											key8 = it3
											value8 = it4
											Order = value8
											Humanoid4 = Order:FindFirstChildOfClass("Humanoid")
											if string.find(string.lower(Order.Name), "order", 1, true) and Humanoid4 and not (not (0 < Humanoid4.Health) or not Order:FindFirstChild("HumanoidRootPart")) then
												return Order
											end
										end
										return nil
									end
									return nil
								end
								if Enemies then
									for it5, it6 in ipairs(Enemies:GetChildren()) do
										key8 = it5
										value8 = it6
										Order = value8
										Humanoid4 = Order:FindFirstChildOfClass("Humanoid")
										if string.find(string.lower(Order.Name), "order", 1, true) and Humanoid4 and not (not (0 < Humanoid4.Health) or not Order:FindFirstChild("HumanoidRootPart")) then
											return Order
										end
									end
									return nil
								end
								return nil
							else
								if Enemies then
									for it7, it8 in ipairs(Enemies:GetChildren()) do
										key8 = it7
										value8 = it8
										Order = value8
										Humanoid4 = Order:FindFirstChildOfClass("Humanoid")
										if string.find(string.lower(Order.Name), "order", 1, true) and Humanoid4 and not (not (0 < Humanoid4.Health) or not Order:FindFirstChild("HumanoidRootPart")) then
											return Order
										end
									end
									return nil
								end
								return nil
							end
							return Order
						end
						local function fn_1997()
							local x1 = getgenvResult.SelectedWeapon
							local x2 = ({Melee = "M", Sword = "S", Fruit = "B", Gun = "G"})[x1]
							if not (x2) then
								return false
							end
							local x3, x4 = localPlayer.Character, localPlayer:FindFirstChild("Backpack")
							x1 = x3 and (x3:FindFirstChildOfClass("Humanoid"))
							if x3 then
								if not x1 then
									return false
								end
							else
								return false
							end
							local x5 = {x3, x4}
							for x6, x7 in ipairs(x5) do
								if x7 then
									for x8, x9 in ipairs(x7:GetChildren()) do
										if x9:IsA("Tool") then
											if type(x9.ToolTip) == "string" then
												if x9.ToolTip:sub(1, 1) == x2 then
													if x9.Parent == x4 then
														x1:EquipTool(x9)
													end
													return true
												end
											end
										end
									end
								end
							end
							return false
						end
						local function fn_1720()
							local x1 = localPlayer.Character
							if not (x1) then
								return false
							end
							if x1:FindFirstChild("HasBuso") then
								return true
							elseif x1:FindFirstChild("_BusoLayer1") then
								return true
							elseif CollectionService:HasTag(x1, "HasBuso") then
								return true
							end
							if os.clock() - (v37.LastBusoAttempt or 0) < 1.5 then
								return false
							end
							v37.LastBusoAttempt = os.clock()
							local x2, x3 = pcall(fn_2713, "Buso")
							if not (x2) then
								if os.clock() - (v37.LastBusoError or 0) >= 5 then
									v37.LastBusoError = os.clock()
									fn_3131("Buso activation failed: " .. tostring(x3))
								end
							end
							return x2
						end
						local function fn_2679(arg52)
							local character8 = localPlayer.Character
							local Backpack2 = localPlayer:FindFirstChild("Backpack")
							local findFirstChildResult
							if character8 then
								findFirstChildResult = character8:FindFirstChild(arg52)
								if findFirstChildResult then
									Backpack2 = findFirstChildResult
								elseif Backpack2 then
									findFirstChildResult = Backpack2:FindFirstChild(arg52)
									Backpack2 = findFirstChildResult
								end
							elseif Backpack2 then
								findFirstChildResult = Backpack2:FindFirstChild(arg52)
								Backpack2 = findFirstChildResult
							end
							return Backpack2
						end
						local function fn_1604(arg53)
							local VirtualInputManager = game:GetService("VirtualInputManager")
							VirtualInputManager:SendKeyEvent(true, arg53, false, game)
							task.wait(0.06)
							VirtualInputManager:SendKeyEvent(false, arg53, false, game)
							return
						end
						v37.LastRaceV3Attempt = -math.huge
						v37.LastRaceV4Attempt = -math.huge
						local function fn_629(arg54, arg55, arg56)
							task.spawn(function()
								local v230 = nil
								local v231 = 0
								while v37.Generation == generation2 do
									local character9 = localPlayer.Character
									if getgenvResult[arg54] ~= true or character9 ~= v230 then
										v37[arg55] = -math.huge
										v231 = 0
									end
									local Humanoid6
									if character9 then
										Humanoid6 = character9:FindFirstChildOfClass("Humanoid")
									else
										Humanoid6 = character9
									end
									local flag28 = v37.ActiveWorkflow == "PullLever"
									if not flag28 then
										flag28 = v37.ActiveWorkflow == "CDK"
										if flag28 then
											flag28 = tbl11.States.CDK.TakingDamage == true
										end
									end
									local clockResult19 = os.clock()
									if not (getgenvResult[arg54] ~= true or not Humanoid6 or (not (0 < Humanoid6.Health) or flag28) or (not (v231 <= clockResult19) or not (40 <= clockResult19 - v37[arg55]))) then
										local v232, v233 = pcall(arg56)
										if v37.Generation ~= generation2 then
											break
										end
										if v232 and v233 and (getgenvResult[arg54] == true and localPlayer.Character == character9) then
											v37[arg55] = os.clock()
										else
											if not v232 then
												v231 = os.clock() + 5
												fn_3063(v233, "Setting", arg54)
											end
										end
									end
									task.wait(0.75)
									v230 = character9
								end
								return
							end)
							return
						end
						fn_629("TurnOnRaceV3", "LastRaceV3Attempt", function()
							local Remotes4 = ReplicatedStorage:FindFirstChild("Remotes")
							if Remotes4 then
								Remotes4 = Remotes4:FindFirstChild("CommE")
							end
							local isAResult4
							if Remotes4 then
								isAResult4 = Remotes4:IsA("RemoteEvent")
							else
								isAResult4 = Remotes4
							end
							assert(isAResult4, "Race V3 CommE remote is unavailable")
							Remotes4:FireServer("ActivateAbility")
							return true
						end)
						fn_629("TurnOnRaceV4", "LastRaceV4Attempt", function()
							local character10 = localPlayer.Character
							if character10 then
								local RaceEnergy = character10:FindFirstChild("RaceEnergy")
								local RaceTransformed = character10:FindFirstChild("RaceTransformed")
								if RaceEnergy and not (RaceEnergy.Value < 1) and (RaceTransformed and not RaceTransformed.Value) then
									local v234 = fn_2679("Awakening")
									if v234 then
										local RemoteFunction = v234:FindFirstChild("RemoteFunction")
										if RemoteFunction and RemoteFunction:IsA("RemoteFunction") then
											return RemoteFunction:InvokeServer(true) ~= false
										end
										return false
									end
									return false
								end
							end
							return false
						end)
						task.spawn(function()
							while v37.Generation == generation2 do
								local clockResult20 = os.clock()
								fn_2190()
								local flag29 = v37.ActiveWorkflow == "CDK"
								if flag29 then
									flag29 = tbl11.States.CDK.TakingDamage == true
								end
								if not (getgenvResult.AutoBuso ~= true or flag29) then
									local v235, v236 = pcall(fn_1720)
									if not v235 then
										local lastSettingsError = v37.LastSettingsError
										if not lastSettingsError then
											lastSettingsError = 0
										end
										if 5 <= clockResult20 - lastSettingsError then
											v37.LastSettingsError = clockResult20
											print("[Teddy Hub][ERROR][Setting][AutoBuso]\n" .. tostring(v236))
										end
									end
								end
								local character11 = localPlayer.Character
								if character11 then
									local Humanoid7 = character11:FindFirstChildOfClass("Humanoid")
									if Humanoid7 and Humanoid7.Health > 0 and (not flag29 and getgenvResult.TurnOnObservationHaki == true) then
										local Global = ReplicatedStorage:FindFirstChild("Global")
										local v237, v238 = pcall(function()
											local requireResult2 = Global
											if Global then
												requireResult2 = require(Global)
											end
											return requireResult2
										end)
										if v237 and v238 then
											local oM = v238.OM
											if oM and not oM.active and not (character11:FindFirstChild("KenDisabled") or not ReplicatedStorage:FindFirstChild("Remotes")) then
												local CommE2 = ReplicatedStorage.Remotes:FindFirstChild("CommE")
												if CommE2 and CommE2:IsA("RemoteEvent") then
													oM.radius = 0
													oM:setActive(true)
													CommE2:FireServer("Ken", true)
												end
											end
										end
									end
								end
								task.wait(0.75)
							end
							return
						end)
						local function fn_1948(p1)
							if not (fn_395()) then
								return false
							end
							if v37.FastAttackTargets then
								local x2 = table.find(v37.FastAttackTargets, p1)
								return x2 ~= nil
							end
							local x3 = v37.FastAttackTarget
							return x3 == p1
						end
						local function fn_3540(p1)
							if not (fn_1948(p1)) then
								return
							end
							local x2 = ReplicatedStorage:FindFirstChild("Modules")
							local x3 = x2 and (x2:FindFirstChild("Net"))
							local x4, x5 = x3 and (x3:FindFirstChild("RE/RegisterAttack")), x3 and (x3:FindFirstChild("RE/RegisterHit"))
							assert(x4 and x5, "FastAttack Net remotes are unavailable")
							local x6, x7, x8 = p1 and (p1:FindFirstChildOfClass("Humanoid")), p1 and (p1:FindFirstChild("HumanoidRootPart")), fn_3065()
							if x6 then
								if x6.Health > 0 then
									if x7 then
										if x8 then
											if (x7.Position - x8.Position).Magnitude > 60 then
												return
											end
										else
											return
										end
									else
										return
									end
								else
									return
								end
							else
								return
							end
							x6, x2, x7 = {}, ipairs, v37.FastAttackTargets or {p1}
							for x9, x10 in x2(x7) do
								p1, x9 = x10.Parent and x10:FindFirstChildOfClass("Humanoid"), x10:FindFirstChild("HumanoidRootPart")
								if p1 then
									if p1.Health > 0 then
										if x9 then
											if (x9.Position - x8.Position).Magnitude <= 60 then
												x3 = x10:FindFirstChild("Head") or x10.PrimaryPart or x9
												x6[#x6 + 1] = {x10, x3}
											end
										end
									end
								end
							end
							if #x6 == 0 then
								return
							end
							x4:FireServer(0.1)
							x5:FireServer(x6[1][2], x6)
						end
						local function fn_1324()
							v37.CombatFollow = nil
							v37.FastAttackTarget = nil
							v37.FastAttackTargets = nil
							v37.ZombieBatch = nil
							v37.SwampBring = nil
							v37.SwampPreparation = nil
							local x1, x2 = pairs, v37.PuzzleCollision or {}
							for x3, x4 in x1(x2) do
								if x3.Parent then
									x3.CanCollide = x4
								end
							end
							v37.PuzzleCollision = nil
						end
						local function fn_340(p1)
							v37.FastAttackTarget = p1
							if v37.FastAttackWorker then
								return
							end
							v37.FastAttackWorker = true
							task.spawn(function()
								while fn_395() do
									local x2 = v37.FastAttackTarget
									local x3 = x2 and (x2:FindFirstChildOfClass("Humanoid"))
									if x2 then
										if x2.Parent then
											if x3 then
												if not (x3.Health > 0) then
													v37.FastAttackTarget = nil
													break
												end
											else
												v37.FastAttackTarget = nil
												break
											end
										else
											v37.FastAttackTarget = nil
											break
										end
									else
										v37.FastAttackTarget = nil
										break
									end
									local x4, x5 = pcall(fn_3540, x2)
									if not (x4) then
										if os.clock() - (v37.LastFastAttackError or 0) >= 5 then
											v37.LastFastAttackError = os.clock()
											fn_3131("Fast attack failed: " .. tostring(x5))
										end
									end
									task.wait(0.1)
								end
								if v37.Generation == generation2 then
									v37.FastAttackWorker = false
								end
							end)
						end
						local function fn_1595(p1)
							local x2 = p1 and p1.Parent and p1:FindFirstChildOfClass("Humanoid")
							return x2 ~= nil and x2.Health > 0 and p1:FindFirstChild("HumanoidRootPart") ~= nil
						end
						local function fn_1015(arg57, arg58, arg59, arg60, arg61)
							local setmetatableResult = setmetatable({}, {__mode = "k"})
							local tbl22 = {Connections = {}}
							local function fn_1561(arg62)
								if arg62:IsA("Model") and arg62 then
									if arg62:IsA("Model") and (arg62:FindFirstChildOfClass("Humanoid") or arg62:FindFirstChild("HumanoidRootPart")) then
										setmetatableResult[arg62] = true
									end
								elseif arg62:IsA("Humanoid") or arg62.Name == "HumanoidRootPart" then
									arg62 = arg62.Parent
									if arg62 then
										if arg62:IsA("Model") and (arg62:FindFirstChildOfClass("Humanoid") or arg62:FindFirstChild("HumanoidRootPart")) then
											setmetatableResult[arg62] = true
										end
									end
								end
								return
							end
							for key9, value9 in ipairs({arg57, arg58}) do
								local v239 = value9
								for key10, value10 in ipairs(v239:GetDescendants()) do
									fn_1561(value10)
								end
								tbl22.Connections[#tbl22.Connections + 1] = v239.DescendantAdded:Connect(fn_1561)
								tbl22.Connections[#tbl22.Connections + 1] = v239.DescendantRemoving:Connect(function(arg63)
									if arg63:IsA("Model") then
										setmetatableResult[arg63] = nil
									end
									return
								end)
							end
							tbl22.Valid = function(arg64, arg65)
								if arg64 and arg64.Parent and arg64:IsA("Model") then
									local v240
									if arg65 then
										v240 = arg58
										if not arg58 then
											v240 = arg57
										end
									else
										v240 = arg57
									end
									if arg64:IsDescendantOf(v240) and not arg59:GetPlayerFromCharacter(arg64) then
										local parent2 = arg64.Parent
										while true do
											if parent2 and parent2 ~= v240 then
												local lowerResult2 = parent2.Name:lower()
												if lowerResult2 ~= "npcs" and lowerResult2 ~= "templates" and (lowerResult2 ~= "assets" and lowerResult2 ~= "enemyspawns") then
													parent2 = parent2.Parent
													continue
												end
												return false
											end
											break
										end
										local gsubResult = arg64.Name:lower():gsub("%b[]", ""):gsub("[%s_%-]", "")
										if gsubResult:find("boss", 1, true) or gsubResult:find("friend", 1, true) or (gsubResult:find("wraith", 1, true) or gsubResult:find("ripindra", 1, true)) or gsubResult == "oni2" then
											return false
										end
										local Humanoid8 = arg64:FindFirstChildOfClass("Humanoid")
										local HumanoidRootPart = arg64:FindFirstChild("HumanoidRootPart")
										local flag30 = Humanoid8 ~= nil
										if flag30 then
											flag30 = Humanoid8.Health > 0
											if flag30 then
												flag30 = Humanoid8:GetState() ~= Enum.HumanoidStateType.Dead
												if flag30 then
													flag30 = HumanoidRootPart ~= nil
													if flag30 then
														flag30 = HumanoidRootPart:IsA("BasePart")
														if flag30 then
															flag30 = (HumanoidRootPart.Position - arg61).Magnitude <= 1000
														end
													end
												end
											end
										end
										return flag30
									end
								end
								return false
							end
							tbl22.Find = function(arg66, arg67)
								if arg67 and tbl22.Valid(arg67, arg66) then
									return arg67
								end
								local v241 = arg60()
								local v242, v243, v244 = pairs(setmetatableResult)
								local v245 = nil
								local v246 = nil
								for i2 in v242, v243, v244 do
									local v247 = i2
									if tbl22.Valid(v247, arg66) then
										local position = v247.HumanoidRootPart.Position
										local position2
										if v241 then
											position2 = v241.Position
											if not position2 then
												position2 = arg61
											end
										else
											position2 = arg61
										end
										local magnitude5 = (position - position2).Magnitude
										if v245 and not (magnitude5 < v245) then
											continue
										end
										v245 = magnitude5
										v246 = v247
										continue
									end
								end
								return v246
							end
							tbl22.Destroy = function()
								for key11, value11 in ipairs(tbl22.Connections) do
									value11:Disconnect()
								end
								table.clear(tbl22.Connections)
								table.clear(setmetatableResult)
								return
							end
							return tbl22
						end
						if getgenvResult.__TeddyCastleRaidTracker then
							getgenvResult.__TeddyCastleRaidTracker.Destroy()
						end
						local v248 = fn_1015(workspace, ReplicatedStorage, Players2, fn_3065, tbl10.Castle.Position)
						getgenvResult.__TeddyCastleRaidTracker = v248
						local function fn_2391()
							local x1 = v37.CombatFollow
							if not (x1) then
								return false
							end
							local x2 = x1.Target
							if v37.ZombieBatch then
								if fn_1595(x2) then
								else
									local x3, x4, x5 = ipairs, v37.ZombieBatch, x2
									for x6, x7 in x3(x4) do
										if fn_1595(x7) then
											x1.Target = x7
											v37.FastAttackTarget = x7
											x5 = x7
											break
										end
									end
									x2 = x5
								end
							end
							local x8, x9, x10, x11, x12 = x2.Parent and x2:FindFirstChild("HumanoidRootPart"), x2.Parent and x2:FindFirstChildOfClass("Humanoid"), fn_3065(), localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid"), fn_395()
							if (if x12 then v37.ActiveWorkflow ~= x1.Owner else not x12) or x10 ~= x1.Root or not x11 or x11.Health <= 0 or not x8 or not x9 or x9.Health <= 0 then
								fn_1324()
								fn_3084()
								return false
							end
							x1 = fn_2698(x8.CFrame) * CFrame.new(tbl3.OrderOffset)
							if (x10.Position - x1.Position).Magnitude > 150 then
								return false
							end
							fn_3039()
							x10.CFrame = x1
							x10.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
							x10.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
							return true
						end
						local function fn_724(p1)
							if not (fn_395()) then
								return
							end
							local x2, x3, x4 = p1:FindFirstChild("HumanoidRootPart"), p1:FindFirstChildOfClass("Humanoid"), fn_3065()
							if not (x2 and x3 and x3.Health > 0 and x4) then
								fn_1324()
								fn_3084()
								return
							end
							x3 = fn_2698(x2.CFrame) * CFrame.new(tbl3.OrderOffset)
							x2 = (x4.Position - x3.Position).Magnitude
							if x2 > 150 then
								v37.CombatFollow = nil
								v37.FastAttackTarget = nil
								fn_2789(x3, true)
								return
							end
							fn_691(true)
							fn_1758(true)
							if (v37.ActiveWorkflow == "TTK" or v37.ActiveWorkflow == "CDK") and v37.TTKWeapon then
								assert(fn_1027(v37.TTKWeapon), "TTK training sword is unavailable: " .. v37.TTKWeapon)
							else
								assert(fn_1997(), "No " .. tostring(getgenvResult.SelectedWeapon) .. " Tool is available in Character or Backpack")
							end
							if getgenvResult.AutoBuso == true then
								fn_1720()
							end
							if not (fn_395()) then
								return
							end
							v37.CombatFollow = {Target = p1, Root = x4, Owner = v37.ActiveWorkflow}
							if not (fn_2391()) then
								return
							end
							fn_340(p1)
						end
						local function fn_407(p1)
							return fn_724(p1)
						end
						local function fn_1590(arg68)
							return (tostring(arg68):lower():gsub("%b[]", ""):gsub("_", " "):gsub("%s+", " "):match("^%s*(.-)%s*$"))
						end
						tbl15.Matches = function(arg69, arg70)
							for key12, value12 in ipairs(arg70.Names) do
								if fn_1590(arg69) ~= fn_1590(value12) then
									continue
								end
								return true
							end
							return false
						end
						tbl15.SetStatus = function(arg71)
							local statusChanged
							if v37.ActiveWorkflow ~= "PullLever" then
								if v37.ActiveWorkflow ~= "Ghoul" then
									if v37.BossStatus ~= arg71 then
										v37.BossStatus = arg71
										if not (v37.ActiveWorkflow ~= "Boss") then
											fn_174(arg71)
										end
										if tbl15.StatusChanged then
											statusChanged = tbl15.StatusChanged
											statusChanged(arg71)
										end
									end
								else
									statusChanged = tbl4.SetStatus
									statusChanged(arg71)
								end
							else
								statusChanged = tbl9.SetStatus
								statusChanged(arg71)
							end
							return
						end
						tbl15.CancelHop = function()
							if v37.BossRequest then
								v37.HopPending = false
							end
							v37.BossRequest = nil
							v37.BossMissingSince = nil
							v37.BossHopDelaySince = nil
							v37.BossNextHopAt = 0
							v37.BossHopMessage = nil
							return
						end
						tbl15.Cancel = function()
							tbl15.ClearMirror()
							tbl15.CancelHop()
							if not (v37.ActiveWorkflow ~= "Boss" and v37.ActiveWorkflow ~= "Ghoul") then
								fn_1324()
								fn_3084()
							end
							return
						end
						tbl15.FindIn = function(arg72, arg73)
							if arg73.CastleRaid then
								return v248.Find(arg72 == ReplicatedStorage)
							end
							if arg72 then
								local combatFollow = v37.CombatFollow
								local v249, v250, v251, v252, v253, v254, key13, value13, v255, Humanoid9, HumanoidRootPart2, magnitude6
								if combatFollow and combatFollow.Owner == v37.ActiveWorkflow then
									local target2 = combatFollow.Target
									if target2 and not (target2.Parent ~= arg72 or not tbl15.Matches(target2.Name, arg73)) then
										local Humanoid10 = target2:FindFirstChildOfClass("Humanoid")
										if Humanoid10 and not (not (0 < Humanoid10.Health) or not target2:FindFirstChild("HumanoidRootPart")) then
											return target2
										end
										v249 = fn_3065()
										v250, v251, v252 = ipairs(arg72:GetChildren())
										v253 = nil
										v254 = nil
										for it9, it10 in v250, v251, v252 do
											key13 = it9
											value13 = it10
											v255 = value13
											if v255:IsA("Model") and tbl15.Matches(v255.Name, arg73) then
												Humanoid9 = v255:FindFirstChildOfClass("Humanoid")
												HumanoidRootPart2 = v255:FindFirstChild("HumanoidRootPart")
												if Humanoid9 and 0 < Humanoid9.Health and HumanoidRootPart2 then
													if v249 then
														magnitude6 = (HumanoidRootPart2.Position - v249.Position).Magnitude
														if not magnitude6 then
															magnitude6 = 0
														end
													else
														magnitude6 = 0
													end
													if v253 and not (magnitude6 < v253) then
														continue
													end
													v253 = magnitude6
													v254 = v255
													continue
												end
												continue
											end
										end
										return v254
									end
								end
								v249 = fn_3065()
								v250, v251, v252 = ipairs(arg72:GetChildren())
								v253 = nil
								v254 = nil
								for it11, it12 in v250, v251, v252 do
									key13 = it11
									value13 = it12
									v255 = value13
									if v255:IsA("Model") and tbl15.Matches(v255.Name, arg73) then
										Humanoid9 = v255:FindFirstChildOfClass("Humanoid")
										HumanoidRootPart2 = v255:FindFirstChild("HumanoidRootPart")
										if Humanoid9 and 0 < Humanoid9.Health and HumanoidRootPart2 then
											if v249 then
												magnitude6 = (HumanoidRootPart2.Position - v249.Position).Magnitude
												if not magnitude6 then
													magnitude6 = 0
												end
											else
												magnitude6 = 0
											end
											if v253 and not (magnitude6 < v253) then
												continue
											end
											v253 = magnitude6
											v254 = v255
											continue
										end
										continue
									end
								end
								return v254
							end
							return nil
						end
						tbl15.FindActive = function(arg74)
							return tbl15.FindIn(workspace:FindFirstChild("Enemies"), arg74)
						end
						tbl15.GetMirrorGate = function()
							local Map2 = workspace:FindFirstChild("Map")
							if Map2 then
								local CakeLoaf = Map2:FindFirstChild("CakeLoaf")
								if CakeLoaf then
									local BigMirror = CakeLoaf:FindFirstChild("BigMirror")
									if BigMirror then
										local Main = BigMirror:FindFirstChild("Main")
										if Main and Main:IsA("BasePart") then
											return Main.CFrame, Main
										end
										return CFrame.new(-2144.967, 70.37716, -12399.75), nil
									end
									return CFrame.new(-2144.967, 70.37716, -12399.75), nil
								end
							end
							return CFrame.new(-2144.967, 70.37716, -12399.75), nil
						end
						tbl15.IsInMirrorDimension = function(arg75)
							local Map3 = workspace:FindFirstChild("Map")
							if Map3 then
								Map3 = Map3:FindFirstChild("MirrorDimension")
								if Map3 then
									Map3 = Map3:FindFirstChild("MAIN")
								end
							end
							local newResult6 = Vector3.new(-2089.866, 4536.924, -14800.01)
							if Map3 then
								local isAResult5 = Map3:IsA("BasePart")
								newResult6 = Vector3.new(-2089.866, 4536.924, -14800.01)
								if isAResult5 then
									newResult6 = Map3.Position
								end
							end
							local flag31 = (arg75 - newResult6).Magnitude <= 2000
							if not flag31 then
								flag31 = arg75.X >= -2700
								if flag31 then
									flag31 = arg75.X <= -1400
									if flag31 then
										flag31 = arg75.Y >= 4000
										if flag31 then
											flag31 = arg75.Y <= 5800
											if flag31 then
												flag31 = arg75.Z >= -15600
												if flag31 then
													flag31 = arg75.Z <= -14000
												end
											end
										end
									end
								end
							end
							return flag31
						end
						tbl15.ReleaseMirrorTouch = function()
							local bossMirrorTouch = v37.BossMirrorTouch
							v37.BossMirrorTouch = nil
							if bossMirrorTouch and bossMirrorTouch.Started and (bossMirrorTouch.Root.Parent and bossMirrorTouch.Gate.Parent) then
								local v256, v257 = pcall(bossMirrorTouch.Fire, bossMirrorTouch.Root, bossMirrorTouch.Gate, 1)
								if not v256 then
									fn_3131("Mirror touch cleanup failed: " .. tostring(v257))
								end
							end
							return
						end
						tbl15.ClearMirror = function()
							tbl15.ReleaseMirrorTouch()
							v37.BossMirrorWaitUntil = nil
							return
						end
						tbl15.CanEnterMirror = function(arg76, arg77)
							local character12 = localPlayer.Character
							if character12 then
								character12 = character12:FindFirstChildOfClass("Humanoid")
							end
							if not arg77 then
								arg77 = "Boss"
							end
							local flag32 = fn_3074(arg77)
							if flag32 then
								flag32 = arg76 ~= nil
								if flag32 then
									flag32 = fn_3065() == arg76
									if flag32 then
										flag32 = character12 ~= nil
										if flag32 then
											flag32 = character12.Health > 0
										end
									end
								end
							end
							return flag32
						end
						tbl15.EnterMirror = function(arg78, arg79)
							if arg78.Mirror then
								local v258 = fn_3065()
								if tbl15.CanEnterMirror(v258, arg79) then
									local bossMirrorTouch2 = v37.BossMirrorTouch
									local GetMirrorGateResult
									if bossMirrorTouch2 then
										if not (os.clock() < bossMirrorTouch2.EndAt) then
											tbl15.ReleaseMirrorTouch()
											if tbl15.CanEnterMirror(v258, arg79) then
												if tbl15.IsInMirrorDimension(v258.Position) then
													tbl15.ClearMirror()
													return true
												end
												fn_1324()
												if v37.BossMirrorWaitUntil and os.clock() < v37.BossMirrorWaitUntil then
													tbl15.SetStatus("Waiting to enter Mirror Dimension")
												else
													GetMirrorGateResult = tbl15.GetMirrorGate()
													if 8 < (v258.Position - GetMirrorGateResult.Position).Magnitude then
														tbl15.SetStatus("Flying to Cake Island mirror")
														fn_2789(GetMirrorGateResult)
													else
														fn_3084()
														tbl15.SetStatus("Waiting for Cake Island mirror to load")
													end
												end
												return false
											end
											return false
										end
										return false
									end
									if tbl15.IsInMirrorDimension(v258.Position) then
										tbl15.ClearMirror()
										return true
									end
									fn_1324()
									if v37.BossMirrorWaitUntil and os.clock() < v37.BossMirrorWaitUntil then
										tbl15.SetStatus("Waiting to enter Mirror Dimension")
									else
										GetMirrorGateResult = tbl15.GetMirrorGate()
										if 8 < (v258.Position - GetMirrorGateResult.Position).Magnitude then
											tbl15.SetStatus("Flying to Cake Island mirror")
											fn_2789(GetMirrorGateResult)
										else
											fn_3084()
											tbl15.SetStatus("Waiting for Cake Island mirror to load")
										end
									end
								end
								return false
							end
							return true
						end
						tbl15.HasProtectedItem = function()
							for key14, value14 in ipairs({
								"Fist of Darkness",
								"Core Brain",
								"Microchip",
								"God's Chalice",
								"Sweet Chalice",
								"Hallow Essence",
								"Hellfire Torch",
							}) do
								if fn_972(value14) then
									return true
								end
							end
							return false
						end
						tbl15.HopStillAllowed = function(arg80)
							local character13 = localPlayer.Character
							if character13 then
								character13 = character13:FindFirstChildOfClass("Humanoid")
							end
							local flag33
							if arg80.Owner ~= "Ghoul" then
								flag33 = fn_3074("Boss")
								if flag33 then
									flag33 = getgenvResult.autofarmbosshop == true
									if flag33 then
										flag33 = getgenvResult.selectedboss == arg80.Selection
									end
								end
							else
								flag33 = tbl4.HopAllowed()
							end
							local flag34 = v37.Generation == generation2
							if flag34 then
								if flag33 then
									flag34 = character13 ~= nil
									if flag34 then
										flag34 = character13.Health > 0
										if flag34 then
											flag34 = fn_3065() ~= nil
											if flag34 then
												flag34 = v37.BossRequest == arg80
												if flag34 then
													flag34 = game.PlaceId == arg80.PlaceId
													if flag34 then
														flag34 = fn_1024() == arg80.Definition.Sea
														if flag34 then
															local HasProtectedItemResult = tbl15.HasProtectedItem()
															flag34 = not HasProtectedItemResult
															if not HasProtectedItemResult then
																local FindActiveResult = tbl15.FindActive(arg80.Definition)
																flag34 = not FindActiveResult
																if not FindActiveResult then
																	flag34 = not tbl15.FindIn(ReplicatedStorage, arg80.Definition)
																end
															end
														end
													end
												end
											end
										end
									end
								else
									flag34 = flag33
								end
							end
							return flag34
						end
						tbl15.FetchServers = function(arg81)
							local tbl23 = arg81
							local v259, tbl24
							while true do
								while true do
									local v260 = tbl15.ApiNames[tbl23]
									if tbl15.SupportsApi(tbl23) then
										tbl23 = v260
										v259 = 1478
										break
									else
										tbl23 = tbl15
										while true do
											local tbl25 = {}
											local flag35 = not not tbl23
											if tbl23 then
												tbl23 = tbl25
												return tbl23
											else
												tbl23 = tbl25
												if not flag35 then
													v259 = 1478
													break
												elseif not (flag35 <= 1) then
													if flag35 <= 2 then
														continue
													elseif not (flag35 <= 3) then
														tbl24 = {}
														v259 = 929
														break
													else
														return tbl23
													end
												elseif not (flag35 <= 0) then
													return tbl23
												else
													v259 = 48
													break
												end
											end
										end
										if v259 == 48 then
											continue
										end
										break
									end
								end
								break
							end
							if v259 == 1478 then
								while true do
									tbl24 = {}
									v259 = 929
									break
								end
							end
							if v259 == 929 then
								for key15, value15 in ipairs(tbl23) do
									local v261 = value15
									local v262, request_
									while true do
										v262 = tbl15.ApiBase .. HttpService:UrlEncode(v261) .. "&limit=1000"
										if getgenvResult.syn then
											request_ = getgenvResult.syn.request
											if request_ then
												v259 = 667
												break
											else
												v259 = 650
												break
											end
										else
											v259 = 650
											break
										end
									end
									if v259 == 650 then
										while true do
											request_ = getgenvResult.http_request
											v259 = 667
											break
										end
									end
									if v259 == 667 then
										if not request_ then
											request_ = getgenvResult.request
											if not request_ then
												request_ = http_request
												if not http_request then
													request_ = request
												end
											end
										end
										local body
										if type(request_) == "function" then
											local v263 = request_({Url = v262, Method = "GET", Timeout = 10})
											assert(type(v263) == "table", "Boss API returned no response")
											local statusCode = v263.StatusCode
											local v264, status
											if statusCode then
												v264 = v263
												status = statusCode
											else
												v264 = v263
												status = v263.Status
											end
											local tonumberResult3 = tonumber(status)
											local flag36 = not tonumberResult3
											local v265, v266, v267
											if tonumberResult3 then
												local v268 = v264
												local flag37 = tonumberResult3 >= 200
												if flag37 then
													flag37 = tonumberResult3 < 300
												end
												v265 = v268
												v266 = tonumberResult3
												v267 = flag37
											else
												v265 = v264
												v266 = tonumberResult3
												v267 = flag36
											end
											assert(v267, "Boss API HTTP " .. tostring(v266))
											body = v265.Body
										else
											body = game:HttpGet(v262)
										end
										assert(type(body) == "string", "Boss API response body is missing")
										local jSONDecodeResult = HttpService:JSONDecode(body)
										local flag38 = type(jSONDecodeResult) == "table"
										local v269, flag39
										if flag38 then
											v269 = jSONDecodeResult
											flag39 = type(jSONDecodeResult.data) == "table"
										else
											v269 = jSONDecodeResult
											flag39 = flag38
										end
										assert(flag39, "Boss API response schema is invalid")
										for key16, value16 in ipairs(v269.data) do
											local NormalizeServerResult = tbl15.NormalizeServer(value16, v261)
											if NormalizeServerResult then
												tbl24[#tbl24 + 1] = NormalizeServerResult
												continue
											else
												continue
											end
										end
										continue
									end
								end
								local sort = table.sort
								local bxorResult = 533653246
								local function fn_2032(arg82, arg83)
									local createdAtMillis = arg82.CreatedAtMillis
									if bxorResult + 26211932 ~= 135170884 then
										bxorResult = bit32.bxor(bxorResult, 3544272953)
									end
									return createdAtMillis > arg83.CreatedAtMillis
								end
								bxorResult = bit32.bxor(bxorResult, 430993942)
								sort(tbl24, fn_2032)
								local v270, v271, v272 = ipairs(tbl24)
								tbl23 = {}
								local tbl26 = {}
								local v273 = v270
								local v274 = v271
								local v275 = v272
								while true do
									local v276, v277 = v273(v274, v275)
									v275 = v276
									if v276 == nil then
										return tbl23
									else
										local v278 = v277
										while true do
											local v279 = v278.jobid .. "|" .. v278.name
											if tbl26[v279] then
												break
											else
												local v280 = tbl23
												local v281 = tbl26
												v281[v279] = true
												v280[#v280 + 1] = v278
												tbl23 = v280
												tbl26 = v281
												local v282, v283 = v273(v274, v275)
												v275 = v282
												if v282 == nil then
													return tbl23
												else
													v278 = v283
													continue
												end
											end
										end
										continue
									end
								end
							end
						end
						tbl15.SupportsApi = function(arg84)
							if tbl15.ApiNames[arg84] then
								return true
							end
							fn_1504(tbl15.UnsupportedApiMessage, "api-unsupported-" .. tostring(arg84), 15)
							return false
						end
						tbl15.SelectServer = function(arg85, arg86)
							local timeResult = os.time()
							for key17, value17 in pairs(v37.BossVisited) do
								local v284 = key17
								local v285 = value17
								if type(v285) == "number" and not (timeResult - v285 >= tbl15.VisitedSeconds) then
									continue
								end
								v37.BossVisited[v284] = nil
							end
							for key18, value18 in ipairs(arg85) do
								local v286 = value18
								if not tbl15.IsFreshServer(v286) then
									continue
								end
								local ReadJobIdResult2 = tbl15.ReadJobId(v286.jobid)
								local placeid = v286.placeid
								local MatchesResult = tbl15.Matches(v286.name, arg86)
								local v287, v288, flag40
								if MatchesResult then
									v287 = ReadJobIdResult2
									v288 = placeid
									flag40 = MatchesResult
								else
									v287 = ReadJobIdResult2
									v288 = placeid
									flag40 = fn_1590(v286.name) == fn_1590(arg86.Slug)
								end
								local v289 = v287
								local v290 = v288
								if v289 and (v289 ~= game.JobId and not v37.BossVisited[v289]) and not (not flag40 or v290 and v290 ~= game.PlaceId) and v286.playing < v286.maxPlayers then
									return v289, v286
								end
							end
							return nil
						end
						tbl15.BeginHop = function(arg87, arg88)
							if not (v37.BossRequest or v37.HopPending) then
								if not arg88 then
									arg88 = "Boss"
								end
								local tbl27 = {Owner = arg88}
								local selectedboss2
								if arg88 ~= "Ghoul" then
									selectedboss2 = getgenvResult.selectedboss
								else
									selectedboss2 = "Cursed Captain"
								end
								tbl27.Selection = selectedboss2
								tbl27.Definition = arg87
								tbl27.PlaceId = game.PlaceId
								tbl27.StartedAt = os.clock()
								tbl27.Phase = "Query"
								v37.BossRequest = tbl27
								v37.HopPending = true
								v37.BossNextHopAt = os.clock() + tbl15.RetrySeconds
								tbl15.SetStatus("Searching fresh API servers: " .. tbl27.Selection)
								task.spawn(function()
									local v293, v294 = xpcall(function()
										if tbl15.HopStillAllowed(tbl27) then
											local FetchServersResult = tbl15.FetchServers(arg87.Slug)
											if tbl15.HopStillAllowed(tbl27) then
												local v291, v292 = tbl15.SelectServer(FetchServersResult, arg87)
												if v291 then
													local __ServerBrowser2 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
													local isAResult6
													if __ServerBrowser2 then
														isAResult6 = __ServerBrowser2:IsA("RemoteFunction")
													else
														isAResult6 = __ServerBrowser2
													end
													assert(isAResult6, "__ServerBrowser is unavailable")
													tbl27.JobId = v291
													v37.BossVisited[v291] = os.time()
													v37.BossVisited[game.JobId] = os.time()
													fn_2319()
													if tbl15.HopStillAllowed(tbl27) then
														if tbl15.IsFreshServer(v292) then
															tbl27.Phase = "Teleport"
															tbl27.StartedAt = os.clock()
															tbl15.SetStatus("Hopping to " .. tbl27.Selection)
															assert(__ServerBrowser2:InvokeServer("teleport", v291) ~= false, "Server rejected the teleport")
															return
														end
														return "API server expired; searching again in 3s"
													end
													return "Search cancelled"
												end
												return "No matching API server <120s; retrying in 3s"
											end
										end
										return "Search cancelled"
									end, debug.traceback)
									if not (v37.Generation ~= generation2 or v37.BossRequest ~= tbl27 or v293 and tbl27.Phase == "Teleport") then
										v37.BossRequest = nil
										v37.HopPending = false
										local v295
										if v293 then
											if v294 then
												v295 = v294
											else
												v295 = "Search cancelled"
											end
										else
											v295 = "Boss API/teleport failed"
										end
										v37.BossHopMessage = v295
										v37.BossNextHopAt = os.clock() + tbl15.RetrySeconds
										tbl15.SetStatus(v37.BossHopMessage)
										if not v293 then
											local owner = tbl27.Owner
											local v296
											if tbl27.Phase ~= "Teleport" then
												v296 = "APISearch"
											else
												v296 = "APITeleport"
											end
											fn_3063(v294, owner, v296)
										end
									end
									return
								end)
							end
							return
						end
						tbl15.Step = function()
							if fn_3074("Boss") then
								local v297 = tbl15.Definitions[getgenvResult.selectedboss]
								if v297 then
									local character14 = localPlayer.Character
									if character14 then
										character14 = character14:FindFirstChildOfClass("Humanoid")
									end
									if character14 and not (character14.Health <= 0) and fn_3065() then
										if fn_2190() and fn_3074("Boss") then
											local setStatus, selectedboss3, v298, bossHopMessage
											if fn_1024() ~= v297.Sea then
												tbl15.Cancel()
												setStatus = tbl15.SetStatus
												selectedboss3 = getgenvResult.selectedboss
												v298 = " requires Sea " .. v297.Sea
												bossHopMessage = selectedboss3 .. v298
												setStatus(bossHopMessage)
											else
												local FindActiveResult2 = tbl15.FindActive(v297)
												if FindActiveResult2 then
													if v37.BossRequest then
														tbl15.Cancel()
													end
													v37.BossMissingSince = nil
													v37.BossNextHopAt = 0
													if tbl15.EnterMirror(v297) then
														local parent3 = FindActiveResult2.Parent
														if parent3 then
															parent3 = FindActiveResult2:FindFirstChildOfClass("Humanoid")
														end
														if fn_3074("Boss") and parent3 and not (parent3.Health <= 0) then
															local magnitude7 = (FindActiveResult2.HumanoidRootPart.Position - fn_3065().Position).Magnitude
															local setStatus2 = tbl15.SetStatus
															local v299
															if 60 < magnitude7 then
																v299 = "Flying to "
															else
																v299 = "Fighting "
															end
															setStatus2(v299 .. getgenvResult.selectedboss)
															fn_724(FindActiveResult2)
														end
													end
												else
													fn_1324()
													local FindInResult = tbl15.FindIn(ReplicatedStorage, v297)
													if FindInResult then
														if v297.Mirror then
															if v37.BossRequest then
																tbl15.Cancel()
															end
															v37.BossMissingSince = nil
															if tbl15.EnterMirror(v297) then
																if 120 < (FindInResult.HumanoidRootPart.Position - fn_3065().Position).Magnitude then
																	if v37.BossRequest then
																		tbl15.Cancel()
																	end
																	v37.BossMissingSince = nil
																	tbl15.SetStatus("Approaching replicated boss: " .. getgenvResult.selectedboss)
																	fn_2789(FindInResult.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
																else
																	if v37.BossRequest then
																		tbl15.Cancel()
																	end
																	fn_3084()
																	v37.BossMissingSince = nil
																	setStatus = tbl15.SetStatus
																	bossHopMessage = "Waiting for boss replication: " .. getgenvResult.selectedboss
																	setStatus(bossHopMessage)
																end
															end
														elseif not (120 < (FindInResult.HumanoidRootPart.Position - fn_3065().Position).Magnitude) then
															if v37.BossRequest then
																tbl15.Cancel()
															end
															fn_3084()
															v37.BossMissingSince = nil
															setStatus = tbl15.SetStatus
															bossHopMessage = "Waiting for boss replication: " .. getgenvResult.selectedboss
															setStatus(bossHopMessage)
														else
															if v37.BossRequest then
																tbl15.Cancel()
															end
															v37.BossMissingSince = nil
															tbl15.SetStatus("Approaching replicated boss: " .. getgenvResult.selectedboss)
															fn_2789(FindInResult.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
														end
													else
														tbl15.ClearMirror()
														fn_3084()
														local bossMissingSince = v37.BossMissingSince
														if not bossMissingSince then
															bossMissingSince = os.clock()
														end
														v37.BossMissingSince = bossMissingSince
														if os.clock() - v37.BossMissingSince < tbl15.MissingGrace then
															setStatus = tbl15.SetStatus
															bossHopMessage = "Checking boss spawn: " .. getgenvResult.selectedboss
															setStatus(bossHopMessage)
														elseif getgenvResult.autofarmbosshop ~= true then
															if v37.BossRequest then
																tbl15.Cancel()
															end
															setStatus = tbl15.SetStatus
															bossHopMessage = "Waiting for " .. getgenvResult.selectedboss
															setStatus(bossHopMessage)
														elseif tbl15.HasProtectedItem() then
															tbl15.Cancel()
															tbl15.SetStatus("Hop paused: carrying a protected item")
														else
															local bossRequest = v37.BossRequest
															if bossRequest then
																if tbl15.TeleportTimeout <= os.clock() - bossRequest.StartedAt then
																	v37.BossRequest = nil
																	v37.HopPending = false
																	local v300
																	if bossRequest.Phase ~= "Teleport" then
																		v300 = "API request timed out"
																	else
																		v300 = "Teleport timed out"
																	end
																	v37.BossHopMessage = v300
																	v37.BossNextHopAt = os.clock() + tbl15.RetrySeconds
																	setStatus = tbl15.SetStatus
																	bossHopMessage = v37.BossHopMessage
																	setStatus(bossHopMessage)
																end
															else
																local clockResult21 = os.clock()
																local bossNextHopAt = v37.BossNextHopAt
																local bossMissingSince2
																if bossNextHopAt then
																	if clockResult21 < bossNextHopAt then
																		setStatus = tbl15.SetStatus
																		selectedboss3 = v37.BossHopMessage
																		if not selectedboss3 then
																			selectedboss3 = "Waiting for API retry"
																		end
																		v298 = " (" .. math.ceil(v37.BossNextHopAt - os.clock()) .. "s)"
																		bossHopMessage = selectedboss3 .. v298
																		setStatus(bossHopMessage)
																	else
																		bossMissingSince2 = v37.BossMissingSince
																		if v37.BossHopDelaySince ~= bossMissingSince2 then
																			tbl15.SetStatus("Boss spawn check complete; waiting 1.5s before hop")
																			task.wait(1.5)
																			if fn_3074("Boss") and v37.BossMissingSince == bossMissingSince2 then
																				v37.BossHopDelaySince = bossMissingSince2
																			end
																		else
																			tbl15.BeginHop(v297)
																		end
																	end
																elseif not (clockResult21 < 0) then
																	bossMissingSince2 = v37.BossMissingSince
																	if v37.BossHopDelaySince ~= bossMissingSince2 then
																		tbl15.SetStatus("Boss spawn check complete; waiting 1.5s before hop")
																		task.wait(1.5)
																		if fn_3074("Boss") and v37.BossMissingSince == bossMissingSince2 then
																			v37.BossHopDelaySince = bossMissingSince2
																		end
																	else
																		tbl15.BeginHop(v297)
																	end
																else
																	setStatus = tbl15.SetStatus
																	selectedboss3 = v37.BossHopMessage
																	if not selectedboss3 then
																		selectedboss3 = "Waiting for API retry"
																	end
																	v298 = " (" .. math.ceil(v37.BossNextHopAt - os.clock()) .. "s)"
																	bossHopMessage = selectedboss3 .. v298
																	setStatus(bossHopMessage)
																end
															end
														end
													end
												end
											end
										end
									else
										tbl15.Cancel()
										tbl15.SetStatus("Waiting for character")
									end
								else
									tbl15.SetStatus("Invalid boss selection")
								end
							end
							return
						end
						local function fn_1268()
							local Data2 = localPlayer:FindFirstChild("Data")
							if Data2 then
								Data2 = Data2:FindFirstChild("Fragments")
							end
							local flag41
							if Data2 then
								flag41 = typeof(Data2.Value) == "number"
							else
								flag41 = Data2
							end
							assert(flag41, "Data.Fragments is unavailable")
							return Data2.Value
						end
						local function fn_3005()
							if fn_795() and fn_3074("Cyborg") then
								if fn_1268() < tbl3.MinLawFragments then
									fn_1504("Need at least 1000 Fragments; waiting before buying a Law Microchip.", "fragments", 5)
								else
									local clockResult22 = os.clock()
									local buyChip = v37.LastRemote.BuyChip
									if not buyChip then
										buyChip = 0
									end
									if not (clockResult22 - buyChip < 5) then
										v37.LastRemote.BuyChip = os.clock()
										local v301 = fn_2713("BlackbeardReward", "Microchip", "2")
										v37.LastLawChipResponse = v301
										if fn_3074("Cyborg") then
											if fn_972("Microchip") then
												fn_174("Cyborg: Law Microchip received; preparing summon")
											else
												fn_174("Cyborg: waiting for Law Microchip (response " .. tostring(v301) .. ")")
											end
										end
									end
								end
							end
							return
						end
						local tbl28 = {}
						local tbl29 = {Sea = 2, Required = 250, Names = {"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer"}}
						local tbl30 = {}
						local newResult7 = CFrame.new(1198, 126, 32988)
						local newResult8 = CFrame.new(917, 44, 32785)
						local newResult9 = CFrame.new(916, 130, 33418)
						local v302 = table.pack(CFrame.new(917, 181, 33355))
						table.move({newResult7, newResult8, newResult9}, 1, 3, 1, tbl30)
						table.move({table.unpack(v302, 1, v302.n)}, 1, 1, 4, tbl30)
						tbl29.Spawns = tbl30
						tbl28.Ectoplasm = tbl29
						local tbl31 = {Sea = 3, Required = 500, Names = {"Reborn Skeleton", "Demonic Soul", "Living Zombie", "Posessed Mummy"}}
						local tbl32 = {}
						local newResult10 = CFrame.new(-8737, 143, 6035)
						local newResult11 = CFrame.new(-9501, 172, 6036)
						local newResult12 = CFrame.new(-10150, 140, 5930)
						local v303 = table.pack(CFrame.new(-9500, 6, 6100))
						table.move({newResult10, newResult11, newResult12}, 1, 3, 1, tbl32)
						table.move({table.unpack(v303, 1, v303.n)}, 1, 1, 4, tbl32)
						tbl31.Spawns = tbl32
						tbl28.Bones = tbl31
						local tbl33 = {"Swamp", "Gravestones", "Ghost", "Trophies", "Pipes"}
						local tbl34 = {
							Grave = CFrame.new(-8654.314, 140.9499, 6167.528),
							Swamp = CFrame.new(-10171.76, 138.6267, 6008.065),
							Gravestones = CFrame.new(-8761.477, 142.1049, 6086.079),
							Ghost = CFrame.new(-9755.659, 271.0661, 6290.615),
							Lab = CFrame.new(-9530.013, 6.104854, 6054.833),
						}
						local tbl35 = {"Segment6", "Segment2", "Segment8", "Segment9", "Segment5"}
						local tbl36 = {
							Segment1 = "Trophy1",
							Segment3 = "Trophy2",
							Segment4 = "Trophy3",
							Segment7 = "Trophy4",
							Segment10 = "Trophy5",
						}
						local tbl37 = {
							Part1 = "Really black",
							Part2 = "Really black",
							Part3 = "Dusty Rose",
							Part4 = "Storm blue",
							Part5 = "Really black",
							Part6 = "Parsley green",
							Part7 = "Really black",
							Part8 = "Dusty Rose",
							Part9 = "Really black",
							Part10 = "Storm blue",
						}
						local function fn_2721(arg89)
							return arg89:gsub(" %p?Lv%.? %d+%p?", ""):match("^%s*(.-)%s*$")
						end
						local function fn_3422(arg90)
							local Enemies2 = workspace:FindFirstChild("Enemies")
							local v304 = fn_3065()
							if Enemies2 then
								if v304 then
									local combatFollow2 = v37.CombatFollow
									if combatFollow2 and combatFollow2.Owner == v37.ActiveWorkflow then
										local target3 = combatFollow2.Target
										if target3 and not (target3.Parent ~= Enemies2 or not fn_1595(target3)) and table.find(arg90, fn_2721(target3.Name)) then
											return target3
										end
									end
									local v305, v306, v307 = ipairs(Enemies2:GetChildren())
									local v308 = nil
									local v309 = nil
									for key19, value19 in v305, v306, v307 do
										local v310 = value19
										if fn_1595(v310) and table.find(arg90, fn_2721(v310.Name)) then
											local magnitude8 = (v310.HumanoidRootPart.Position - v304.Position).Magnitude
											if v308 and not (magnitude8 < v308) then
												continue
											end
											v308 = magnitude8
											v309 = v310
											continue
										end
									end
									return v309
								end
								return nil
							end
							return nil
						end
						local v311 = nil
						local v312 = nil
						local function fn_323(arg91)
							local ItemReplicationService, ItemConfig, v313, requireResult3, requireResult4, flag42, getItemsResult, tbl38, key20, value20, v314, flag43, v315, index, display, tbl39, v316, v317, v318, v319
							if not (arg91 or not v37.InventoryCounts) then
								local clockResult23 = os.clock()
								local inventoryReadAt = v37.InventoryReadAt
								if not inventoryReadAt then
									inventoryReadAt = 0
								end
								if not (clockResult23 - inventoryReadAt < 1) then
									if not v311 then
										ItemReplicationService = ReplicatedStorage:FindFirstChild("ItemReplicationService")
										ItemConfig = ReplicatedStorage:FindFirstChild("ItemConfig")
										if ItemReplicationService then
											v313 = ItemConfig
										else
											v313 = ItemReplicationService
										end
										assert(v313, "ItemReplicationService/ItemConfig are unavailable")
										requireResult3 = require(ItemReplicationService)
										requireResult4 = require(ItemConfig)
										flag42 = type(requireResult3.GetItems) == "function"
										if flag42 then
											flag42 = type(requireResult3.KEYS) == "table"
											if flag42 then
												flag42 = type(requireResult4.match) == "function"
											end
										end
										assert(flag42, "Inventory API does not match the verified sources")
										v311 = requireResult3
										v312 = requireResult4
									end
									getItemsResult = v311:GetItems(v311.KEYS.QUANTITY)
									assert(type(getItemsResult) == "table", "ItemReplicationService:GetItems did not return a table")
									tbl38 = {}
									for it13, it14 in pairs(getItemsResult) do
										key20 = it13
										value20 = it14
										v314 = value20
										assert(type(v314.Value) == "number", "Inventory quantity is not numeric")
										if not (0 < v314.Value) then
											continue
										end
										local v320 = v314
										flag43, v315 = pcall(function()
											local matchResult3 = v312.match(v320.ItemId)
											if type(matchResult3) ~= "table" then
												return nil
											end
											local v321, unwrap
											if type(matchResult3.asNullable) ~= "function" then
												if type(matchResult3.unwrap) ~= "function" then
													return matchResult3
												end
												v321 = matchResult3
												unwrap = matchResult3.unwrap
											else
												v321 = matchResult3
												unwrap = matchResult3.asNullable
											end
											return unwrap(v321)
										end)
										if flag43 then
											flag43 = type(v315) == "table"
										end
										assert(flag43, "Cannot resolve inventory ItemId " .. tostring(v314.ItemId))
										if type(v315.Index) == "table" then
											index = v315.Index
											if not index then
												index = {}
											end
										else
											index = {}
										end
										if type(v315.Display) == "table" then
											display = v315.Display
											if not display then
												display = {}
											end
										else
											display = {}
										end
										tbl39 = {index.StorageKey, display.Name, display.Title, v315.Name}
										v316 = 0
										while true do
											v317 = nil
											if v316 + 1 <= 4 then
												v318 = v316 + 1
												v316 = v316 + 1
												v317 = tbl39[v318]
												if type(v317) ~= "string" or v317 == "" then
													continue
												end
												break
											end
											break
										end
										assert(v317, "Inventory item name is unavailable for ItemId " .. tostring(v314.ItemId))
										v319 = tbl38[v317]
										if not v319 then
											v319 = 0
										end
										tbl38[v317] = v319 + v314.Value
									end
									v37.InventoryCounts = tbl38
									v37.InventoryReadAt = os.clock()
									return tbl38
								end
								return v37.InventoryCounts
							end
							if not v311 then
								ItemReplicationService = ReplicatedStorage:FindFirstChild("ItemReplicationService")
								ItemConfig = ReplicatedStorage:FindFirstChild("ItemConfig")
								if ItemReplicationService then
									v313 = ItemConfig
								else
									v313 = ItemReplicationService
								end
								assert(v313, "ItemReplicationService/ItemConfig are unavailable")
								requireResult3 = require(ItemReplicationService)
								requireResult4 = require(ItemConfig)
								flag42 = type(requireResult3.GetItems) == "function"
								if flag42 then
									flag42 = type(requireResult3.KEYS) == "table"
									if flag42 then
										flag42 = type(requireResult4.match) == "function"
									end
								end
								assert(flag42, "Inventory API does not match the verified sources")
								v311 = requireResult3
								v312 = requireResult4
							end
							getItemsResult = v311:GetItems(v311.KEYS.QUANTITY)
							assert(type(getItemsResult) == "table", "ItemReplicationService:GetItems did not return a table")
							tbl38 = {}
							for it15, it16 in pairs(getItemsResult) do
								key20 = it15
								value20 = it16
								v314 = value20
								assert(type(v314.Value) == "number", "Inventory quantity is not numeric")
								if not (0 < v314.Value) then
									continue
								end
								local v322 = v314
								flag43, v315 = pcall(function()
									local matchResult4 = v312.match(v322.ItemId)
									if type(matchResult4) ~= "table" then
										return nil
									end
									local v323, unwrap2
									if type(matchResult4.asNullable) ~= "function" then
										if type(matchResult4.unwrap) ~= "function" then
											return matchResult4
										end
										v323 = matchResult4
										unwrap2 = matchResult4.unwrap
									else
										v323 = matchResult4
										unwrap2 = matchResult4.asNullable
									end
									return unwrap2(v323)
								end)
								if flag43 then
									flag43 = type(v315) == "table"
								end
								assert(flag43, "Cannot resolve inventory ItemId " .. tostring(v314.ItemId))
								if type(v315.Index) == "table" then
									index = v315.Index
									if not index then
										index = {}
									end
								else
									index = {}
								end
								if type(v315.Display) == "table" then
									display = v315.Display
									if not display then
										display = {}
									end
								else
									display = {}
								end
								tbl39 = {index.StorageKey, display.Name, display.Title, v315.Name}
								v316 = 0
								while true do
									v317 = nil
									if v316 + 1 <= 4 then
										v318 = v316 + 1
										v316 = v316 + 1
										v317 = tbl39[v318]
										if type(v317) ~= "string" or v317 == "" then
											continue
										end
										break
									end
									break
								end
								assert(v317, "Inventory item name is unavailable for ItemId " .. tostring(v314.ItemId))
								v319 = tbl38[v317]
								if not v319 then
									v319 = 0
								end
								tbl38[v317] = v319 + v314.Value
							end
							v37.InventoryCounts = tbl38
							v37.InventoryReadAt = os.clock()
							return tbl38
						end
						tbl5.Canonical = function(arg92)
							if type(arg92) ~= "string" then
								return nil
							end
							local matchResult5 = arg92:gsub("^[Ss][Ww][Oo][Rr][Dd]%s*:%s*", ""):match("^%s*(.-)%s*$")
							if matchResult5:lower() ~= "true triple katana" then
								if matchResult5:lower() ~= "yama" then
									if matchResult5:lower() ~= "tushita" then
										if matchResult5:lower() ~= "cursed dual katana" then
											for key21, value21 in pairs(tbl5.Aliases) do
												local v324 = value21
												if key21:lower() ~= matchResult5:lower() then
													continue
												end
												return v324
											end
											return
										end
										return "Cursed Dual Katana"
									end
									return "Tushita"
								end
								return "Yama"
							end
							return "True Triple Katana"
						end
						tbl5.SetStatus = function(arg93)
							if v37.ActiveWorkflow ~= "CDK" then
								if tbl5.Status ~= arg93 then
									tbl5.Status = arg93
									print("[Teddy Hub][TTK] " .. arg93)
									if tbl5.StatusChanged then
										tbl5.StatusChanged(arg93)
									end
								end
							else
								tbl11.SetStatus("CDK", arg93)
							end
							return
						end
						tbl5.Cancel = function()
							tbl5.Epoch = tbl5.Epoch + 1
							if tbl5.Request then
								v37.HopPending = false
							end
							tbl5.Request = nil
							tbl5.NextHop = nil
							tbl5.WaitUntil = nil
							v37.TTKWeapon = nil
							if not (v37.ActiveWorkflow ~= "TTK") then
								fn_1324()
								fn_3084()
							end
							return
						end
						tbl5.Snapshot = function(arg94)
							local config, Modules, isAResult7, invokeServerResult, tbl40, key22, value22, v325, index2, asNullableResult, CanonicalResult
							if arg94 or not tbl5.Cache then
								config = tbl5.Config
								if not config then
									config = require(ReplicatedStorage:WaitForChild("ItemConfig", 10))
								end
								tbl5.Config = config
								Modules = ReplicatedStorage:FindFirstChild("Modules")
								if Modules then
									Modules = ReplicatedStorage.Modules:FindFirstChild("Net")
									if Modules then
										Modules = Modules:FindFirstChild("RF/GetAllItemValues")
									end
								end
								if Modules then
									isAResult7 = Modules:IsA("RemoteFunction")
								else
									isAResult7 = Modules
								end
								assert(isAResult7, "TTK inventory snapshot remote is unavailable")
								invokeServerResult = Modules:InvokeServer()
								assert(type(invokeServerResult) == "table", "TTK inventory snapshot is unavailable")
								tbl40 = {Owned = {}, Mastery = {}, Names = {}}
								for it17, it18 in pairs(invokeServerResult) do
									key22 = it17
									value22 = it18
									v325 = value22
									if v325.Key == "IsOwned" or v325.Key == "Mastery" then
										index2 = tbl5.ItemNames[v325.ItemId]
										if not (index2 ~= nil) then
											asNullableResult = tbl5.Config.match(v325.ItemId):asNullable()
											if asNullableResult then
												index2 = asNullableResult.Index
												if index2 then
													index2 = asNullableResult.Index.StorageKey
												end
											else
												index2 = asNullableResult
											end
											if not (tbl5.Canonical(index2) and index2) then
												index2 = false
											end
											tbl5.ItemNames[v325.ItemId] = index2
										end
										CanonicalResult = tbl5.Canonical(index2)
										if CanonicalResult then
											tbl40.Names[CanonicalResult] = index2
											if not (v325.Key ~= "IsOwned" or v325.Value ~= true) then
												tbl40.Owned[CanonicalResult] = true
											end
											if v325.Key ~= "Mastery" or type(v325.Value) ~= "number" then
												continue
											end
											tbl40.Mastery[CanonicalResult] = v325.Value
											continue
										end
										continue
									end
								end
								tbl5.Cache = tbl40
								tbl5.ReadAt = os.clock()
							else
								local clockResult24 = os.clock()
								local readAt = tbl5.ReadAt
								if not readAt then
									readAt = 0
								end
								if 3 <= clockResult24 - readAt then
									config = tbl5.Config
									if not config then
										config = require(ReplicatedStorage:WaitForChild("ItemConfig", 10))
									end
									tbl5.Config = config
									Modules = ReplicatedStorage:FindFirstChild("Modules")
									if Modules then
										Modules = ReplicatedStorage.Modules:FindFirstChild("Net")
										if Modules then
											Modules = Modules:FindFirstChild("RF/GetAllItemValues")
										end
									end
									if Modules then
										isAResult7 = Modules:IsA("RemoteFunction")
									else
										isAResult7 = Modules
									end
									assert(isAResult7, "TTK inventory snapshot remote is unavailable")
									invokeServerResult = Modules:InvokeServer()
									assert(type(invokeServerResult) == "table", "TTK inventory snapshot is unavailable")
									tbl40 = {Owned = {}, Mastery = {}, Names = {}}
									for it19, it20 in pairs(invokeServerResult) do
										key22 = it19
										value22 = it20
										v325 = value22
										if v325.Key == "IsOwned" or v325.Key == "Mastery" then
											index2 = tbl5.ItemNames[v325.ItemId]
											if not (index2 ~= nil) then
												asNullableResult = tbl5.Config.match(v325.ItemId):asNullable()
												if asNullableResult then
													index2 = asNullableResult.Index
													if index2 then
														index2 = asNullableResult.Index.StorageKey
													end
												else
													index2 = asNullableResult
												end
												if not (tbl5.Canonical(index2) and index2) then
													index2 = false
												end
												tbl5.ItemNames[v325.ItemId] = index2
											end
											CanonicalResult = tbl5.Canonical(index2)
											if CanonicalResult then
												tbl40.Names[CanonicalResult] = index2
												if not (v325.Key ~= "IsOwned" or v325.Value ~= true) then
													tbl40.Owned[CanonicalResult] = true
												end
												if v325.Key ~= "Mastery" or type(v325.Value) ~= "number" then
													continue
												end
												tbl40.Mastery[CanonicalResult] = v325.Value
												continue
											end
											continue
										end
									end
									tbl5.Cache = tbl40
									tbl5.ReadAt = os.clock()
								end
							end
							local cache = tbl5.Cache
							for key23, value23 in pairs({Character = localPlayer.Character, Backpack = localPlayer:FindFirstChild("Backpack")}) do
								for key24, value24 in ipairs(value23:GetChildren()) do
									local v326 = value24
									if v326:IsA("Tool") then
										local CanonicalResult2 = tbl5.Canonical(v326.Name)
										if CanonicalResult2 then
											cache.Owned[CanonicalResult2] = true
											cache.Names[CanonicalResult2] = v326.Name
											local Level = v326:FindFirstChild("Level")
											if Level and type(Level.Value) == "number" then
												local mastery = cache.Mastery
												local max = math.max
												local value25 = Level.Value
												local v327 = cache.Mastery[CanonicalResult2]
												if not v327 then
													v327 = 0
												end
												mastery[CanonicalResult2] = max(value25, v327)
												continue
											end
											continue
										end
										continue
									end
								end
							end
							return cache
						end
						tbl5.PreferredTraining = function(arg95)
							local training2 = tbl5.Training
							local character15, Tool, CanonicalResult3, v328
							if training2 and arg95.Owned[training2] then
								local v329 = arg95.Mastery[training2]
								if not v329 then
									v329 = 0
								end
								if not (v329 < tbl5.RequiredMastery) then
									character15 = localPlayer.Character
									if character15 then
										Tool = character15:FindFirstChildOfClass("Tool")
										if Tool then
											CanonicalResult3 = tbl5.Canonical(Tool.Name)
											if CanonicalResult3 and table.find(tbl5.Swords, CanonicalResult3) and arg95.Owned[CanonicalResult3] then
												v328 = arg95.Mastery[CanonicalResult3]
												if not v328 then
													v328 = 0
												end
												if not (v328 < tbl5.RequiredMastery) then
													return
												end
												return CanonicalResult3
											end
											return
										end
									end
									return
								end
								return training2
							end
							character15 = localPlayer.Character
							if character15 then
								Tool = character15:FindFirstChildOfClass("Tool")
								if Tool then
									CanonicalResult3 = tbl5.Canonical(Tool.Name)
									if CanonicalResult3 and table.find(tbl5.Swords, CanonicalResult3) and arg95.Owned[CanonicalResult3] then
										v328 = arg95.Mastery[CanonicalResult3]
										if not v328 then
											v328 = 0
										end
										if not (v328 < tbl5.RequiredMastery) then
											return
										end
										return CanonicalResult3
									end
									return
								end
							end
							return
						end
						tbl5.Plan = function(arg96, arg97, arg98, arg99)
							if arg96.Owned["True Triple Katana"] then
								return "Complete"
							end
							local swordPrice
							for key25, value26 in ipairs(tbl5.Swords) do
								local v330 = value26
								if arg96.Owned[v330] then
									continue
								end
								if not (arg97 < tbl5.SwordPrice) then
									return "Buy", v330
								end
								swordPrice = tbl5.SwordPrice
								return "Money", swordPrice
							end
							local tbl41 = {}
							for key26, value27 in ipairs(tbl5.Swords) do
								local v331 = value27
								local v332 = arg96.Mastery[v331]
								if not v332 then
									v332 = 0
								end
								if not (v332 < tbl5.RequiredMastery) then
									continue
								end
								tbl41[#tbl41 + 1] = v331
							end
							if not (0 < #tbl41) then
								if not (arg97 < tbl5.CraftPrice) then
									return "Craft"
								end
								swordPrice = tbl5.CraftPrice
								return "Money", swordPrice
							end
							if table.find(tbl41, arg98) then
								return "Mastery", arg98
							end
							if not arg99 then
								arg99 = math.random
							end
							return "Mastery", tbl41[arg99(1, #tbl41)]
						end
						tbl5.SelectServer = function(arg100, arg101)
							local timeResult2 = os.time()
							for key27, value28 in pairs(v37.BossVisited) do
								local v333 = key27
								local v334 = value28
								if type(v334) ~= "number" or tbl15.VisitedSeconds <= timeResult2 - v334 then
									v37.BossVisited[v333] = nil
									continue
								end
							end
							for key28, value29 in ipairs(arg100) do
								local v335 = value29
								if type(v335) ~= "table" then
									continue
								end
								local CanonicalResult4 = tbl5.Canonical(v335.name)
								local readJobId = tbl15.ReadJobId
								local jobid = v335.Jobid
								if not jobid then
									jobid = v335.Job_id
									if not jobid then
										jobid = v335.jobId
										if not jobid then
											jobid = v335.JobId
											if not jobid then
												jobid = v335.jobid
												if not jobid then
													jobid = v335.id
												end
											end
										end
									end
								end
								local v336 = readJobId(jobid)
								local place_id = v335.place_id
								if not place_id then
									place_id = v335.placeId
									if not place_id then
										place_id = v335.PlaceId
										if not place_id then
											place_id = v335.placeid
										end
									end
								end
								local tonumberResult4 = tonumber(place_id)
								local tonumberResult5 = tonumber(v335.playing)
								local tonumberResult6 = tonumber(v335.maxPlayers)
								if not (type(v335.players) ~= "string") then
									local v337, v338 = v335.players:match("^(%d+)%s*/%s*(%d+)$")
									local tonumberResult7 = tonumber(v337)
									if tonumberResult7 then
										tonumberResult5 = tonumberResult7
									end
									local tonumberResult8 = tonumber(v338)
									if tonumberResult8 then
										tonumberResult6 = tonumberResult8
									end
								end
								if CanonicalResult4 and CanonicalResult4 ~= "True Triple Katana" and not (arg101.Owned[CanonicalResult4] or not v336 or not (v336 ~= game.JobId and not v37.BossVisited[v336])) and not (tonumberResult4 and tonumberResult4 ~= game.PlaceId or tonumberResult5 and tonumberResult6 and not (tonumberResult5 < tonumberResult6)) then
									return v336, CanonicalResult4
								end
							end
							return
						end
						tbl5.HopAllowed = function(arg102)
							local character16 = localPlayer.Character
							if character16 then
								character16 = character16:FindFirstChildOfClass("Humanoid")
							end
							local flag44 = fn_3074("TTK")
							if flag44 then
								flag44 = arg102.Epoch == tbl5.Epoch
								if flag44 then
									flag44 = tbl5.Request == arg102
									if flag44 then
										flag44 = arg102.PlaceId == game.PlaceId
										if flag44 then
											flag44 = fn_1024() == 2
											if flag44 then
												if character16 then
													character16 = character16.Health > 0
													if character16 then
														character16 = localPlayer.Data.Beli.Value >= tbl5.SwordPrice
														if character16 then
															character16 = not tbl15.HasProtectedItem()
														end
													end
												end
											else
												character16 = flag44
											end
										else
											character16 = flag44
										end
									else
										character16 = flag44
									end
								else
									character16 = flag44
								end
							else
								character16 = flag44
							end
							return character16
						end
						tbl5.Hop = function(arg103)
							local spawn, fn_1666
							if tbl15.SupportsApi("sword") then
								if tbl5.Request then
									if tbl15.TeleportTimeout <= os.clock() - tbl5.Request.Started then
										tbl5.Epoch = tbl5.Epoch + 1
										tbl5.Request = nil
										v37.HopPending = false
										tbl5.NextHop = os.clock() + tbl15.RetrySeconds
										tbl5.SetStatus("Sword API/teleport timeout; retrying")
									end
								else
									local clockResult25 = os.clock()
									local nextHop = tbl5.NextHop
									local tbl42
									if nextHop then
										if not (clockResult25 < nextHop) then
											tbl42 = {Epoch = tbl5.Epoch, PlaceId = game.PlaceId, Started = os.clock()}
											tbl5.Request = tbl42
											v37.HopPending = true
											tbl5.SetStatus("Searching sword API for missing legendary swords")
											spawn = task.spawn
											fn_1666 = function()
												local v341, v342 = xpcall(function()
													local FetchServersResult2 = tbl15.FetchServers("sword")
													if tbl5.HopAllowed(tbl42) then
														local SnapshotResult = tbl5.Snapshot(true)
														if tbl5.HopAllowed(tbl42) then
															local v339, v340 = tbl5.SelectServer(FetchServersResult2, SnapshotResult)
															if v339 then
																local CanonicalResult5 = tbl5.Canonical(fn_2713("LegendarySwordDealer", "1"))
																if CanonicalResult5 and not SnapshotResult.Owned[CanonicalResult5] then
																	return "Missing sword found in current server"
																end
																if tbl5.HopAllowed(tbl42) then
																	local __ServerBrowser3 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
																	local isAResult8
																	if __ServerBrowser3 then
																		isAResult8 = __ServerBrowser3:IsA("RemoteFunction")
																	else
																		isAResult8 = __ServerBrowser3
																	end
																	assert(isAResult8, "Sword server browser is unavailable")
																	v37.BossVisited[v339] = os.time()
																	v37.BossVisited[game.JobId] = os.time()
																	fn_2319()
																	if tbl5.HopAllowed(tbl42) then
																		tbl42.Teleport = true
																		tbl42.Started = os.clock()
																		tbl5.SetStatus("Hopping for " .. v340)
																		assert(__ServerBrowser3:InvokeServer("teleport", v339) ~= false, "Sword server teleport rejected")
																		return
																	end
																	return "Sword search cancelled"
																end
																return "Sword search cancelled"
															end
															return "No API server for a missing sword; retrying"
														end
													end
													return "Sword search cancelled"
												end, debug.traceback)
												if not (v37.Generation ~= generation2 or tbl5.Request ~= tbl42 or v341 and tbl42.Teleport) then
													tbl5.Request = nil
													v37.HopPending = false
													tbl5.NextHop = os.clock() + tbl15.RetrySeconds
													local setStatus3 = tbl5.SetStatus
													local v343
													if v341 then
														if v342 then
															v343 = v342
														else
															v343 = "Sword search cancelled"
														end
													else
														v343 = "Sword API error; see console"
													end
													setStatus3(v343)
													if not v341 then
														fn_3063(v342, "TTK", "SwordHop")
													end
												end
												return
											end
											spawn(fn_1666)
										end
									elseif not (clockResult25 < 0) then
										tbl42 = {Epoch = tbl5.Epoch, PlaceId = game.PlaceId, Started = os.clock()}
										tbl5.Request = tbl42
										v37.HopPending = true
										tbl5.SetStatus("Searching sword API for missing legendary swords")
										spawn = task.spawn
										fn_1666 = function()
											local v346, v347 = xpcall(function()
												local FetchServersResult3 = tbl15.FetchServers("sword")
												if tbl5.HopAllowed(tbl42) then
													local SnapshotResult2 = tbl5.Snapshot(true)
													if tbl5.HopAllowed(tbl42) then
														local v344, v345 = tbl5.SelectServer(FetchServersResult3, SnapshotResult2)
														if v344 then
															local CanonicalResult6 = tbl5.Canonical(fn_2713("LegendarySwordDealer", "1"))
															if CanonicalResult6 and not SnapshotResult2.Owned[CanonicalResult6] then
																return "Missing sword found in current server"
															end
															if tbl5.HopAllowed(tbl42) then
																local __ServerBrowser4 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
																local isAResult9
																if __ServerBrowser4 then
																	isAResult9 = __ServerBrowser4:IsA("RemoteFunction")
																else
																	isAResult9 = __ServerBrowser4
																end
																assert(isAResult9, "Sword server browser is unavailable")
																v37.BossVisited[v344] = os.time()
																v37.BossVisited[game.JobId] = os.time()
																fn_2319()
																if tbl5.HopAllowed(tbl42) then
																	tbl42.Teleport = true
																	tbl42.Started = os.clock()
																	tbl5.SetStatus("Hopping for " .. v345)
																	assert(__ServerBrowser4:InvokeServer("teleport", v344) ~= false, "Sword server teleport rejected")
																	return
																end
																return "Sword search cancelled"
															end
															return "Sword search cancelled"
														end
														return "No API server for a missing sword; retrying"
													end
												end
												return "Sword search cancelled"
											end, debug.traceback)
											if not (v37.Generation ~= generation2 or tbl5.Request ~= tbl42 or v346 and tbl42.Teleport) then
												tbl5.Request = nil
												v37.HopPending = false
												tbl5.NextHop = os.clock() + tbl15.RetrySeconds
												local setStatus4 = tbl5.SetStatus
												local v348
												if v346 then
													if v347 then
														v348 = v347
													else
														v348 = "Sword search cancelled"
													end
												else
													v348 = "Sword API error; see console"
												end
												setStatus4(v348)
												if not v346 then
													fn_3063(v347, "TTK", "SwordHop")
												end
											end
											return
										end
										spawn(fn_1666)
									end
								end
							else
								spawn = tbl5.SetStatus
								fn_1666 = tbl15.UnsupportedApiMessage
								spawn(fn_1666)
							end
							return
						end
						tbl5.EnsureSword = function(arg104, arg105)
							local v349 = arg104.Names[arg105]
							if not v349 then
								v349 = arg105
							end
							v37.TTKWeapon = v349
							if fn_972(v349) then
								return fn_1027(v349)
							end
							fn_1324()
							local clockResult26 = os.clock()
							local lastLoad = tbl5.LastLoad
							if not lastLoad then
								lastLoad = 0
							end
							if 2 <= clockResult26 - lastLoad then
								tbl5.LastLoad = os.clock()
								fn_2713("LoadItem", v349)
							end
							tbl5.SetStatus("Loading mastery sword: " .. v349)
							return false
						end
						tbl5.BonesQuest = function(arg106)
							if not (2050 <= arg106) then
								if not (2025 <= arg106) then
									if not (2000 <= arg106) then
										if not (1975 <= arg106) then
											return
										end
										return "HauntedQuest1", 1, "Reborn Skeleton", CFrame.new(-9490.2793, 142.104858, 5565.8501)
									end
									return "HauntedQuest1", 2, "Living Zombie", CFrame.new(-9490.2793, 142.104858, 5565.8501)
								end
								return "HauntedQuest2", 1, "Demonic Soul", CFrame.new(-9506.95313, 172.104858, 6074.63086)
							end
							return "HauntedQuest2", 2, "Posessed Mummy", CFrame.new(-9506.95313, 172.104858, 6074.63086)
						end
						tbl5.AcceptBonesQuest = function()
							local v350, v351, v352, v353 = tbl5.BonesQuest(localPlayer.Data.Level.Value)
							local v354 = v353
							if v350 then
								local GuideModule = ReplicatedStorage:FindFirstChild("GuideModule")
								local flag45, clockResult27, lastQuest, v355, NPCs, v356, findFirstChildResult2, clockResult28, lastQuest2, findResult2, Main2, Quest, Container, lowerResult3
								if GuideModule then
									local GuideData = GuideModule:FindFirstChild("GuideData")
									if GuideData then
										local guideData = tbl5.GuideData
										if not guideData then
											guideData = require(GuideData)
										end
										tbl5.GuideData = guideData
										assert(type(tbl5.GuideData.Data) == "table", "Native quest data is unavailable")
										local questData = tbl5.GuideData.Data.QuestData
										flag45 = questData ~= nil
										if flag45 then
											local flag46 = type(questData) == "table"
											if flag46 then
												flag46 = type(questData.Info) == "table"
											end
											assert(flag46, "Native quest objective is unavailable")
											if questData.InternalQuestName ~= v350 then
												fn_1324()
												if flag45 then
													clockResult27 = os.clock()
													lastQuest = tbl5.LastQuest
													if not lastQuest then
														lastQuest = 0
													end
													if 2 <= clockResult27 - lastQuest then
														tbl5.LastQuest = os.clock()
														fn_2713("AbandonQuest")
													end
												else
													v355 = fn_3065()
													if v355 then
														NPCs = workspace:FindFirstChild("NPCs")
														if v350 ~= "HauntedQuest2" then
															v356 = "Haunted Castle Quest Giver 1"
														else
															v356 = "Haunted Castle Quest Giver 2"
														end
														if NPCs then
															findFirstChildResult2 = NPCs:FindFirstChild(v356)
															if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
																v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
															end
														end
														tbl5.SetStatus("Accepting Bones quest: " .. v352)
														if 5 < (v355.Position - v354.Position).Magnitude then
															fn_2789(v354)
														else
															fn_3084()
															clockResult28 = os.clock()
															lastQuest2 = tbl5.LastQuest
															if not lastQuest2 then
																lastQuest2 = 0
															end
															if 2 <= clockResult28 - lastQuest2 then
																tbl5.LastQuest = os.clock()
																fn_2713("StartQuest", v350, v351)
															end
														end
													end
												end
												return
											end
											if questData.Info.Name ~= v352 then
												if type(questData.Info.Task) ~= "table" then
													fn_1324()
													if flag45 then
														clockResult27 = os.clock()
														lastQuest = tbl5.LastQuest
														if not lastQuest then
															lastQuest = 0
														end
														if 2 <= clockResult27 - lastQuest then
															tbl5.LastQuest = os.clock()
															fn_2713("AbandonQuest")
														end
													else
														v355 = fn_3065()
														if v355 then
															NPCs = workspace:FindFirstChild("NPCs")
															if v350 ~= "HauntedQuest2" then
																v356 = "Haunted Castle Quest Giver 1"
															else
																v356 = "Haunted Castle Quest Giver 2"
															end
															if NPCs then
																findFirstChildResult2 = NPCs:FindFirstChild(v356)
																if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
																	v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
																end
															end
															tbl5.SetStatus("Accepting Bones quest: " .. v352)
															if 5 < (v355.Position - v354.Position).Magnitude then
																fn_2789(v354)
															else
																fn_3084()
																clockResult28 = os.clock()
																lastQuest2 = tbl5.LastQuest
																if not lastQuest2 then
																	lastQuest2 = 0
																end
																if 2 <= clockResult28 - lastQuest2 then
																	tbl5.LastQuest = os.clock()
																	fn_2713("StartQuest", v350, v351)
																end
															end
														end
													end
													return
												end
												findResult2 = questData.Info.Task[v352]
												if findResult2 ~= nil then
													return v352, v354
												end
												fn_1324()
												if flag45 then
													clockResult27 = os.clock()
													lastQuest = tbl5.LastQuest
													if not lastQuest then
														lastQuest = 0
													end
													if 2 <= clockResult27 - lastQuest then
														tbl5.LastQuest = os.clock()
														fn_2713("AbandonQuest")
													end
												else
													v355 = fn_3065()
													if v355 then
														NPCs = workspace:FindFirstChild("NPCs")
														if v350 ~= "HauntedQuest2" then
															v356 = "Haunted Castle Quest Giver 1"
														else
															v356 = "Haunted Castle Quest Giver 2"
														end
														if NPCs then
															findFirstChildResult2 = NPCs:FindFirstChild(v356)
															if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
																v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
															end
														end
														tbl5.SetStatus("Accepting Bones quest: " .. v352)
														if 5 < (v355.Position - v354.Position).Magnitude then
															fn_2789(v354)
														else
															fn_3084()
															clockResult28 = os.clock()
															lastQuest2 = tbl5.LastQuest
															if not lastQuest2 then
																lastQuest2 = 0
															end
															if 2 <= clockResult28 - lastQuest2 then
																tbl5.LastQuest = os.clock()
																fn_2713("StartQuest", v350, v351)
															end
														end
													end
												end
												return
											end
											return v352, v354
										end
										fn_1324()
										if flag45 then
											clockResult27 = os.clock()
											lastQuest = tbl5.LastQuest
											if not lastQuest then
												lastQuest = 0
											end
											if 2 <= clockResult27 - lastQuest then
												tbl5.LastQuest = os.clock()
												fn_2713("AbandonQuest")
											end
										else
											v355 = fn_3065()
											if v355 then
												NPCs = workspace:FindFirstChild("NPCs")
												if v350 ~= "HauntedQuest2" then
													v356 = "Haunted Castle Quest Giver 1"
												else
													v356 = "Haunted Castle Quest Giver 2"
												end
												if NPCs then
													findFirstChildResult2 = NPCs:FindFirstChild(v356)
													if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
														v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
													end
												end
												tbl5.SetStatus("Accepting Bones quest: " .. v352)
												if 5 < (v355.Position - v354.Position).Magnitude then
													fn_2789(v354)
												else
													fn_3084()
													clockResult28 = os.clock()
													lastQuest2 = tbl5.LastQuest
													if not lastQuest2 then
														lastQuest2 = 0
													end
													if 2 <= clockResult28 - lastQuest2 then
														tbl5.LastQuest = os.clock()
														fn_2713("StartQuest", v350, v351)
													end
												end
											end
										end
										return
									end
									if localPlayer:FindFirstChild("PlayerGui") then
										Main2 = localPlayer.PlayerGui:FindFirstChild("Main")
										if Main2 then
											Quest = Main2:FindFirstChild("Quest")
											if Quest then
												flag45 = Quest.Visible
												if flag45 then
													Container = Quest:FindFirstChild("Container")
													if Container then
														Container = Container:FindFirstChild("QuestTitle")
														if Container then
															Container = Container:FindFirstChild("Title")
														end
													end
													if Container and Container:IsA("TextLabel") then
														lowerResult3 = Container.Text:gsub("<[^>]*>", ""):lower()
														if lowerResult3 ~= "" then
															findResult2 = lowerResult3:find(v352:lower(), 1, true)
															if findResult2 ~= nil then
																return v352, v354
															end
															fn_1324()
															if flag45 then
																clockResult27 = os.clock()
																lastQuest = tbl5.LastQuest
																if not lastQuest then
																	lastQuest = 0
																end
																if 2 <= clockResult27 - lastQuest then
																	tbl5.LastQuest = os.clock()
																	fn_2713("AbandonQuest")
																end
															else
																v355 = fn_3065()
																if v355 then
																	NPCs = workspace:FindFirstChild("NPCs")
																	if v350 ~= "HauntedQuest2" then
																		v356 = "Haunted Castle Quest Giver 1"
																	else
																		v356 = "Haunted Castle Quest Giver 2"
																	end
																	if NPCs then
																		findFirstChildResult2 = NPCs:FindFirstChild(v356)
																		if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
																			v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
																		end
																	end
																	tbl5.SetStatus("Accepting Bones quest: " .. v352)
																	if 5 < (v355.Position - v354.Position).Magnitude then
																		fn_2789(v354)
																	else
																		fn_3084()
																		clockResult28 = os.clock()
																		lastQuest2 = tbl5.LastQuest
																		if not lastQuest2 then
																			lastQuest2 = 0
																		end
																		if 2 <= clockResult28 - lastQuest2 then
																			tbl5.LastQuest = os.clock()
																			fn_2713("StartQuest", v350, v351)
																		end
																	end
																end
															end
															return
														end
														tbl5.SetStatus("Waiting for quest objective text")
													else
														tbl5.SetStatus("Waiting for quest objective UI")
													end
													fn_1324()
													return
												end
												fn_1324()
												if flag45 then
													clockResult27 = os.clock()
													lastQuest = tbl5.LastQuest
													if not lastQuest then
														lastQuest = 0
													end
													if 2 <= clockResult27 - lastQuest then
														tbl5.LastQuest = os.clock()
														fn_2713("AbandonQuest")
													end
												else
													v355 = fn_3065()
													if v355 then
														NPCs = workspace:FindFirstChild("NPCs")
														if v350 ~= "HauntedQuest2" then
															v356 = "Haunted Castle Quest Giver 1"
														else
															v356 = "Haunted Castle Quest Giver 2"
														end
														if NPCs then
															findFirstChildResult2 = NPCs:FindFirstChild(v356)
															if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
																v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
															end
														end
														tbl5.SetStatus("Accepting Bones quest: " .. v352)
														if 5 < (v355.Position - v354.Position).Magnitude then
															fn_2789(v354)
														else
															fn_3084()
															clockResult28 = os.clock()
															lastQuest2 = tbl5.LastQuest
															if not lastQuest2 then
																lastQuest2 = 0
															end
															if 2 <= clockResult28 - lastQuest2 then
																tbl5.LastQuest = os.clock()
																fn_2713("StartQuest", v350, v351)
															end
														end
													end
												end
												return
											end
											tbl5.SetStatus("Waiting for quest UI")
											return
										end
									end
									tbl5.SetStatus("Waiting for quest UI")
									return
								else
									if localPlayer:FindFirstChild("PlayerGui") then
										Main2 = localPlayer.PlayerGui:FindFirstChild("Main")
										if Main2 then
											Quest = Main2:FindFirstChild("Quest")
											if Quest then
												flag45 = Quest.Visible
												if flag45 then
													Container = Quest:FindFirstChild("Container")
													if Container then
														Container = Container:FindFirstChild("QuestTitle")
														if Container then
															Container = Container:FindFirstChild("Title")
														end
													end
													if Container and Container:IsA("TextLabel") then
														lowerResult3 = Container.Text:gsub("<[^>]*>", ""):lower()
														if lowerResult3 ~= "" then
															findResult2 = lowerResult3:find(v352:lower(), 1, true)
															if findResult2 ~= nil then
																return v352, v354
															end
															fn_1324()
															if flag45 then
																clockResult27 = os.clock()
																lastQuest = tbl5.LastQuest
																if not lastQuest then
																	lastQuest = 0
																end
																if 2 <= clockResult27 - lastQuest then
																	tbl5.LastQuest = os.clock()
																	fn_2713("AbandonQuest")
																end
															else
																v355 = fn_3065()
																if v355 then
																	NPCs = workspace:FindFirstChild("NPCs")
																	if v350 ~= "HauntedQuest2" then
																		v356 = "Haunted Castle Quest Giver 1"
																	else
																		v356 = "Haunted Castle Quest Giver 2"
																	end
																	if NPCs then
																		findFirstChildResult2 = NPCs:FindFirstChild(v356)
																		if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
																			v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
																		end
																	end
																	tbl5.SetStatus("Accepting Bones quest: " .. v352)
																	if 5 < (v355.Position - v354.Position).Magnitude then
																		fn_2789(v354)
																	else
																		fn_3084()
																		clockResult28 = os.clock()
																		lastQuest2 = tbl5.LastQuest
																		if not lastQuest2 then
																			lastQuest2 = 0
																		end
																		if 2 <= clockResult28 - lastQuest2 then
																			tbl5.LastQuest = os.clock()
																			fn_2713("StartQuest", v350, v351)
																		end
																	end
																end
															end
															return
														end
														tbl5.SetStatus("Waiting for quest objective text")
													else
														tbl5.SetStatus("Waiting for quest objective UI")
													end
													fn_1324()
													return
												end
												fn_1324()
												if flag45 then
													clockResult27 = os.clock()
													lastQuest = tbl5.LastQuest
													if not lastQuest then
														lastQuest = 0
													end
													if 2 <= clockResult27 - lastQuest then
														tbl5.LastQuest = os.clock()
														fn_2713("AbandonQuest")
													end
												else
													v355 = fn_3065()
													if v355 then
														NPCs = workspace:FindFirstChild("NPCs")
														if v350 ~= "HauntedQuest2" then
															v356 = "Haunted Castle Quest Giver 1"
														else
															v356 = "Haunted Castle Quest Giver 2"
														end
														if NPCs then
															findFirstChildResult2 = NPCs:FindFirstChild(v356)
															if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
																v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
															end
														end
														tbl5.SetStatus("Accepting Bones quest: " .. v352)
														if 5 < (v355.Position - v354.Position).Magnitude then
															fn_2789(v354)
														else
															fn_3084()
															clockResult28 = os.clock()
															lastQuest2 = tbl5.LastQuest
															if not lastQuest2 then
																lastQuest2 = 0
															end
															if 2 <= clockResult28 - lastQuest2 then
																tbl5.LastQuest = os.clock()
																fn_2713("StartQuest", v350, v351)
															end
														end
													end
												end
												return
											end
											tbl5.SetStatus("Waiting for quest UI")
											return
										end
									end
									tbl5.SetStatus("Waiting for quest UI")
									return
								end
								fn_1324()
								if flag45 then
									clockResult27 = os.clock()
									lastQuest = tbl5.LastQuest
									if not lastQuest then
										lastQuest = 0
									end
									if 2 <= clockResult27 - lastQuest then
										tbl5.LastQuest = os.clock()
										fn_2713("AbandonQuest")
									end
								else
									v355 = fn_3065()
									if v355 then
										NPCs = workspace:FindFirstChild("NPCs")
										if v350 ~= "HauntedQuest2" then
											v356 = "Haunted Castle Quest Giver 1"
										else
											v356 = "Haunted Castle Quest Giver 2"
										end
										if NPCs then
											findFirstChildResult2 = NPCs:FindFirstChild(v356)
											if findFirstChildResult2 and findFirstChildResult2:IsA("Model") then
												v354 = findFirstChildResult2:GetPivot() * CFrame.new(0, 0, -3)
											end
										end
										tbl5.SetStatus("Accepting Bones quest: " .. v352)
										if 5 < (v355.Position - v354.Position).Magnitude then
											fn_2789(v354)
										else
											fn_3084()
											clockResult28 = os.clock()
											lastQuest2 = tbl5.LastQuest
											if not lastQuest2 then
												lastQuest2 = 0
											end
											if 2 <= clockResult28 - lastQuest2 then
												tbl5.LastQuest = os.clock()
												fn_2713("StartQuest", v350, v351)
											end
										end
									end
								end
							else
								tbl5.SetStatus("Bones quests require level 1975 or higher")
							end
							return
						end
						tbl5.FarmBones = function(arg107, arg108, arg109, arg110, arg111)
							local v357
							if arg110 then
								v357 = arg110
							else
								v357 = "TTK"
							end
							local function fn_233()
								if arg108 and arg111 ~= "Bones" then
									local SnapshotResult3 = tbl5.Snapshot()
									local requiredMastery
									if v357 ~= "CDK" then
										requiredMastery = tbl5.RequiredMastery
									else
										requiredMastery = tbl11.CDK.RequiredMastery
										if not requiredMastery then
											requiredMastery = tbl5.RequiredMastery
										end
									end
									local tonumberResult9 = tonumber(SnapshotResult3.Mastery[arg108])
									if not tonumberResult9 then
										tonumberResult9 = 0
									end
									return tonumberResult9 >= requiredMastery
								end
								return false
							end
							if fn_233() then
								fn_1324()
								fn_3084()
							elseif fn_3186() and not (arg108 and not tbl5.EnsureSword(arg107, arg108)) and fn_3074(v357) then
								local AcceptBonesQuestResult = tbl5.AcceptBonesQuest()
								if AcceptBonesQuestResult and fn_3074(v357) then
									if fn_233() then
										fn_1324()
										fn_3084()
									else
										if arg111 ~= "Bones" then
											local setStatus5, v358
											if arg108 then
												setStatus5 = tbl5.SetStatus
												local v359 = arg107.Mastery[arg108]
												if not v359 then
													v359 = "?"
												end
												local tostringResult30 = tostring(v359)
												local v360
												if v357 ~= "CDK" then
													v360 = 300
												else
													v360 = 350
												end
												v358 = "Bones mastery: " .. arg108 .. " " .. tostringResult30 .. "/" .. tostring(v360)
											else
												setStatus5 = tbl5.SetStatus
												v358 = "Bones + quest Beli: " .. tostring(localPlayer.Data.Beli.Value) .. "/" .. tostring(arg109)
											end
											setStatus5(v358)
										else
											tbl11.SetStatus(v357, "Evil trial 3: farming Bones for Hallow Essence")
										end
										local v361 = fn_3422(tbl5.BonesMobs)
										local v362
										if v361 then
											v362 = fn_724
										else
											fn_1324()
											v361 = ({
												["Reborn Skeleton"] = CFrame.new(-8737, 143, 6035),
												["Living Zombie"] = CFrame.new(-10150, 140, 5930),
												["Demonic Soul"] = CFrame.new(-9501, 172, 6036),
												["Posessed Mummy"] = CFrame.new(-9500, 6, 6100),
											})[AcceptBonesQuestResult] + Vector3.new(0, 18, 0)
											v362 = fn_2789
										end
										v362(v361)
									end
								end
							end
							return
						end
						tbl5.Buy = function(arg112)
							if fn_2734() then
								if tbl5.Request then
									tbl5.Hop(arg112)
								else
									local clockResult29 = os.clock()
									local lastDealer = tbl5.LastDealer
									if not lastDealer then
										lastDealer = 0
									end
									if not (clockResult29 - lastDealer < 2) then
										tbl5.LastDealer = os.clock()
										local CanonicalResult7 = tbl5.Canonical(fn_2713("LegendarySwordDealer", "1"))
										if fn_3074("TTK") then
											if CanonicalResult7 and CanonicalResult7 ~= "True Triple Katana" and not (arg112.Owned[CanonicalResult7] or not (tbl5.SwordPrice <= localPlayer.Data.Beli.Value)) then
												tbl5.SetStatus("Buying missing legendary sword: " .. CanonicalResult7)
												print("[Teddy Hub][TTK] Dealer response: " .. tostring((fn_2713("LegendarySwordDealer", "2"))))
												tbl5.ReadAt = -math.huge
												tbl5.WaitUntil = os.clock() + 4
											else
												tbl5.Hop(arg112)
											end
										end
									end
								end
							end
							return
						end
						tbl5.Complete = function()
							tbl5.Cancel()
							tbl5.Training = nil
							v37.TTKCompleted = true
							tbl5.SetStatus("Completed: True Triple Katana owned")
							return
						end
						tbl5.Step = function()
							if fn_3074("TTK") then
								local SnapshotResult4 = tbl5.Snapshot()
								if fn_3074("TTK") then
									local v363, v364 = tbl5.Plan(SnapshotResult4, localPlayer.Data.Beli.Value, tbl5.PreferredTraining(SnapshotResult4))
									local complete
									if v363 ~= "Complete" then
										if not (tbl5.WaitUntil and os.clock() < tbl5.WaitUntil) then
											if tbl15.HasProtectedItem() then
												tbl5.SetStatus("Paused: carrying a protected item")
												fn_1324()
												complete = fn_3084
												complete()
											else
												local v365 = fn_3065()
												local character17 = localPlayer.Character
												if character17 then
													character17 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
												end
												if v365 and character17 and not (character17.Health <= 0) then
													if v363 ~= "Mastery" then
														v37.TTKWeapon = nil
														tbl5.Training = nil
													end
													if v363 ~= "Buy" and tbl5.Request then
														tbl5.Cancel()
													end
													if v363 ~= "Money" then
														if v363 ~= "Buy" then
															if v363 ~= "Mastery" then
																if v363 == "Craft" then
																	fn_1324()
																	fn_3084()
																	if fn_2734() then
																		local clockResult30 = os.clock()
																		local lastCraft = tbl5.LastCraft
																		if not lastCraft then
																			lastCraft = 0
																		end
																		if not (clockResult30 - lastCraft < 5) then
																			tbl5.LastCraft = os.clock()
																			local v366 = fn_2713("MysteriousMan", "1")
																			if fn_3074("TTK") then
																				if v366 ~= -1 then
																					if v366 ~= 0 then
																						tbl5.ReadAt = -math.huge
																						tbl5.SetStatus("Server has not confirmed TTK mastery requirements")
																					elseif not (localPlayer.Data.Beli.Value < tbl5.CraftPrice) then
																						tbl5.SetStatus("Crafting True Triple Katana")
																						print("[Teddy Hub][TTK] Craft response: " .. tostring((fn_2713("MysteriousMan", "2"))))
																						tbl5.ReadAt = -math.huge
																						tbl5.WaitUntil = os.clock() + 3
																					end
																				else
																					tbl5.Complete()
																				end
																			end
																		end
																	end
																end
															else
																if tbl5.Training ~= v364 then
																	fn_1324()
																	fn_3084()
																	tbl5.Training = v364
																	tbl5.LastLoad = -math.huge
																end
																tbl5.FarmBones(SnapshotResult4, v364)
															end
														else
															fn_1324()
															fn_3084()
															tbl5.Buy(SnapshotResult4)
														end
													else
														tbl5.FarmBones(SnapshotResult4, nil, v364)
													end
												else
													tbl5.SetStatus("Waiting for character")
												end
											end
										end
									else
										complete = tbl5.Complete
										complete()
									end
								end
							end
							return
						end
						tbl11.SetStatus = function(arg113, arg114)
							local v367 = tbl11.States[arg113]
							if v367.Status ~= arg114 then
								v367.Status = arg114
								print("[Teddy Hub][" .. arg113 .. "] " .. arg114)
								if v367.StatusChanged then
									v367.StatusChanged(arg114)
								end
							end
							return
						end
						tbl11.Cancel = function(arg115)
							local v368 = tbl11.States[arg115]
							v368.Epoch = v368.Epoch + 1
							if v368.Request then
								v37.HopPending = false
							end
							v368.Request = nil
							v368.NextHop = nil
							v368.MissingSince = nil
							if not (arg115 ~= "CDK") then
								tbl11.CDK.ClearDamage()
								v368.Final = nil
								v37.TTKWeapon = nil
							end
							if v37.ActiveWorkflow ~= arg115 then
								return
							end
							fn_1324()
							fn_3084()
							return
						end
						tbl11.Complete = function(arg116)
							tbl11.Cancel(arg116)
							tbl11.States[arg116].Completed = true
							local setStatus6 = tbl11.SetStatus
							local inventoryKey = tbl11.States[arg116].InventoryKey
							if not inventoryKey then
								inventoryKey = arg116
							end
							setStatus6(arg116, "Completed: " .. inventoryKey .. " owned")
							return
						end
						tbl11.FindLive = function(arg117)
							local v369 = fn_3422(arg117)
							if v369 then
								return v369
							end
							local _WorldOrigin2 = workspace:FindFirstChild("_WorldOrigin")
							local tbl43 = {Characters = workspace:FindFirstChild("Characters")}
							if _WorldOrigin2 then
								_WorldOrigin2 = _WorldOrigin2:FindFirstChild("Enemies")
							end
							tbl43.Origin = _WorldOrigin2
							tbl43.World = workspace
							for key29, value30 in pairs(tbl43) do
								local FindInResult2 = tbl15.FindIn(value30, {Names = arg117})
								if FindInResult2 then
									return FindInResult2
								end
							end
							return
						end
						tbl11.FindHint = function(arg118)
							return tbl15.FindIn(ReplicatedStorage, {Names = arg118})
						end
						tbl11.QuestData = function()
							local GuideModule2 = ReplicatedStorage:FindFirstChild("GuideModule")
							if GuideModule2 then
								GuideModule2 = GuideModule2:FindFirstChild("GuideData")
							end
							assert(GuideModule2, "Native GuideData is unavailable")
							local guideData2 = tbl5.GuideData
							if not guideData2 then
								guideData2 = require(GuideModule2)
							end
							tbl5.GuideData = guideData2
							assert(type(tbl5.GuideData.Data) == "table", "Native quest state is unavailable")
							return tbl5.GuideData.Data.QuestData
						end
						tbl11.QuestMatches = function(arg119, arg120)
							if not (type(arg119) ~= "table" or type(arg119.Info) ~= "table") then
								local lowerResult4 = fn_2721(arg120):lower()
								local name2 = arg119.Info.Name
								if not name2 then
									name2 = ""
								end
								if fn_2721(tostring(name2)):lower() ~= lowerResult4 then
									local tbl44
									if type(arg119.Info.Task) ~= "table" then
										tbl44 = {}
									else
										tbl44 = arg119.Info.Task
										if not tbl44 then
											tbl44 = {}
										end
									end
									for i3 in pairs(tbl44) do
										if fn_2721(tostring(i3)):lower() ~= lowerResult4 then
											continue
										end
										return true
									end
									return false
								end
								return true
							end
							return false
						end
						tbl11.EliteProgress = function(arg121)
							local yama = tbl11.States.Yama
							local v370
							if arg121 or not yama.Progress then
								v370 = fn_2713("EliteHunter", "Progress")
								assert(type(v370) == "number", "Elite Hunter progress is unavailable")
								yama.Progress = v370
								yama.ProgressAt = os.clock()
							else
								local clockResult31 = os.clock()
								local progressAt = yama.ProgressAt
								if not progressAt then
									progressAt = 0
								end
								if 2 <= clockResult31 - progressAt then
									v370 = fn_2713("EliteHunter", "Progress")
									assert(type(v370) == "number", "Elite Hunter progress is unavailable")
									yama.Progress = v370
									yama.ProgressAt = os.clock()
								end
							end
							return yama.Progress
						end
						tbl11.TushitaProgress = function(arg122)
							local tushita = tbl11.States.Tushita
							local v371, flag47
							if arg122 or not tushita.Progress then
								v371 = fn_2713("TushitaProgress")
								flag47 = type(v371) == "table"
								if flag47 then
									flag47 = type(v371.OpenedDoor) == "boolean"
									if flag47 then
										flag47 = type(v371.Torches) == "table"
									end
								end
								assert(flag47, "Tushita progress is unavailable")
								tushita.Progress = v371
								tushita.ProgressAt = os.clock()
							else
								local clockResult32 = os.clock()
								local progressAt2 = tushita.ProgressAt
								if not progressAt2 then
									progressAt2 = 0
								end
								if 2 <= clockResult32 - progressAt2 then
									v371 = fn_2713("TushitaProgress")
									flag47 = type(v371) == "table"
									if flag47 then
										flag47 = type(v371.OpenedDoor) == "boolean"
										if flag47 then
											flag47 = type(v371.Torches) == "table"
										end
									end
									assert(flag47, "Tushita progress is unavailable")
									tushita.Progress = v371
									tushita.ProgressAt = os.clock()
								end
							end
							return tushita.Progress
						end
						tbl11.MapPart = function(arg123, arg124)
							local v372 = arg123 .. ":" .. tostring(arg124)
							local v373 = tbl11.PartCache[v372]
							if v373 and os.clock() - v373.At < 1 then
								return v373.Part
							end
							local Map4 = workspace:FindFirstChild("Map")
							if Map4 then
								for key30, value31 in ipairs(Map4:GetDescendants()) do
									local v374 = value31
									if v374.Name ~= arg123 or not v374:IsA("BasePart") or not ((v374.Position - arg124).Magnitude < 2) then
										continue
									end
									tbl11.PartCache[v372] = {Part = v374, At = os.clock()}
									return v374
								end
							end
							local getnilinstances_ = getgenvResult.getnilinstances
							if not getnilinstances_ then
								getnilinstances_ = getnilinstances
							end
							if not (type(getnilinstances_) ~= "function") then
								for key31, value32 in ipairs(getnilinstances_()) do
									local v375 = value32
									if v375.Name ~= arg123 or not v375:IsA("BasePart") or not ((v375.Position - arg124).Magnitude < 2) then
										continue
									end
									tbl11.PartCache[v372] = {Part = v375, At = os.clock()}
									return v375
								end
							end
							tbl11.PartCache[v372] = {At = os.clock()}
							return
						end
						tbl11.CanHop = function(arg125)
							local v376 = tbl11.States[arg125.Owner]
							local character18 = localPlayer.Character
							if character18 then
								character18 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
							end
							local flag48 = fn_3074(arg125.Owner)
							if flag48 then
								flag48 = v376.Request == arg125
								if flag48 then
									flag48 = v376.Epoch == arg125.Epoch
									if flag48 then
										flag48 = game.PlaceId == arg125.PlaceId
										if flag48 then
											flag48 = fn_1024() == 3
											if flag48 then
												if character18 then
													character18 = character18.Health > 0
													if character18 then
														local HasProtectedItemResult2 = tbl15.HasProtectedItem()
														character18 = not HasProtectedItemResult2
														if not HasProtectedItemResult2 then
															character18 = not fn_972("Holy Torch")
														end
													end
												end
											else
												character18 = flag48
											end
										else
											character18 = flag48
										end
									else
										character18 = flag48
									end
								else
									character18 = flag48
								end
							else
								character18 = flag48
							end
							return character18
						end
						tbl11.HopNeeded = function(arg126)
							if arg126.Owner ~= "CDK" then
								if arg126.Mode ~= "Elite" then
									local TushitaProgressResult = tbl11.TushitaProgress(true)
									if arg126.Mode ~= "Longma" then
										local names = tbl15.Definitions["Rip Indra"].Names
										local hydraReady = tbl11.States.Tushita.HydraReady
										if hydraReady then
											local openedDoor = TushitaProgressResult.OpenedDoor
											hydraReady = not openedDoor
											if not openedDoor then
												local v377 = fn_972("Holy Torch")
												hydraReady = not v377
												if not v377 then
													local FindLiveResult = tbl11.FindLive(names)
													hydraReady = not FindLiveResult
													if not FindLiveResult then
														hydraReady = not tbl11.FindHint(names)
													end
												end
											end
										end
										return hydraReady
									end
									local openedDoor2 = TushitaProgressResult.OpenedDoor
									if openedDoor2 then
										local FindLiveResult2 = tbl11.FindLive({"Longma"})
										openedDoor2 = not FindLiveResult2
										if not FindLiveResult2 then
											openedDoor2 = not tbl11.FindHint({"Longma"})
										end
									end
									return openedDoor2
								end
								local flag49 = tbl11.EliteProgress(true) < 30
								if flag49 then
									local FindLiveResult3 = tbl11.FindLive(tbl11.Elites)
									flag49 = not FindLiveResult3
									if not FindLiveResult3 then
										flag49 = not tbl11.FindHint(tbl11.Elites)
									end
								end
								return flag49
							end
							return tbl11.CDK.HopNeeded(arg126.Mode)
						end
						tbl11.PublicServer = function(arg127, arg128)
							local ReadJobIdResult3 = tbl15.ReadJobId(arg127)
							if ReadJobIdResult3 and ReadJobIdResult3 ~= game.JobId then
								local v378 = v37.BossVisited[ReadJobIdResult3]
								if type(v378) ~= "number" or not (os.time() - v378 < tbl15.VisitedSeconds) then
									v37.BossVisited[ReadJobIdResult3] = nil
									if not (type(arg128) ~= "table") then
										local playing = arg128.playing
										if not playing then
											playing = arg128.Count
											if not playing then
												playing = arg128.PlayerCount
											end
										end
										local tonumberResult10 = tonumber(playing)
										local maxPlayers2 = arg128.maxPlayers
										if not maxPlayers2 then
											maxPlayers2 = arg128.MaxPlayers
										end
										local tonumberResult11 = tonumber(maxPlayers2)
										if tonumberResult10 and (tonumberResult11 and tonumberResult11 <= tonumberResult10) then
											return
										end
									end
									return ReadJobIdResult3
								end
							end
							return
						end
						tbl11.PublicHopJob = function(arg129, arg130)
							local v379 = 0
							while true do
								if v379 + 1 <= 5 then
									local v380 = v379 + 1
									local v381 = v379 + 1
									if tbl11.CanHop(arg130) then
										local v382, v383 = pcall(function()
											return arg129:InvokeServer(v380)
										end)
										if tbl11.CanHop(arg130) then
											if v382 and type(v383) == "table" and next(v383) ~= nil then
												for key32, value33 in pairs(v383) do
													local v384 = key32
													local v385 = value33
													local publicServer = tbl11.PublicServer
													local flag50 = type(v385) == "table"
													if flag50 then
														flag50 = v385.id
														if not flag50 then
															flag50 = v385.JobId
															if not flag50 then
																flag50 = v384
															end
														end
													end
													if not flag50 then
														flag50 = v384
													end
													local v386 = publicServer(flag50, v385)
													if v386 then
														return v386
													end
												end
												v379 = v381
												continue
											end
											break
										end
										return
									end
									return
								end
								break
							end
							local nextPageCursor = nil
							local v387 = 0
							while true do
								if v387 + 1 <= 10 then
									local v388 = v387 + 1
									if tbl11.CanHop(arg130) then
										local formatResult = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
										if nextPageCursor then
											formatResult = formatResult .. "&cursor=" .. HttpService:UrlEncode(nextPageCursor)
										end
										local jSONDecodeResult2 = HttpService:JSONDecode(game:HttpGet(formatResult))
										if tbl11.CanHop(arg130) then
											local flag51 = type(jSONDecodeResult2) == "table"
											if flag51 then
												flag51 = type(jSONDecodeResult2.data) == "table"
											end
											assert(flag51, "Public server list is unavailable")
											for key33, value34 in ipairs(jSONDecodeResult2.data) do
												local v389 = value34
												local PublicServerResult = tbl11.PublicServer(v389.id, v389)
												if PublicServerResult then
													return PublicServerResult
												end
											end
											v387 = v388
											nextPageCursor = jSONDecodeResult2.nextPageCursor
											if nextPageCursor then
												continue
											end
											break
										end
										break
									end
									break
								end
								break
							end
							return
						end
						tbl11.Hop = function(arg131, arg132)
							local v390 = tbl11.States[arg131]
							if v390.Request then
								if v390.Request.Mode ~= arg132 or tbl15.TeleportTimeout <= os.clock() - v390.Request.Started then
									tbl11.Cancel(arg131)
									v390.NextHop = os.clock() + tbl15.RetrySeconds
									tbl11.SetStatus(arg131, "Server search/teleport timed out; retrying")
								end
							elseif tbl15.HasProtectedItem() or fn_972("Holy Torch") then
								tbl11.SetStatus(arg131, "Hop paused: carrying a protected item")
							else
								local missingSince = v390.MissingSince
								if not missingSince then
									missingSince = os.clock()
								end
								v390.MissingSince = missingSince
								if os.clock() - v390.MissingSince < tbl15.MissingGrace then
									tbl11.SetStatus(arg131, "Waiting for " .. arg132 .. " spawn / server retry")
								else
									local clockResult33 = os.clock()
									local nextHop2 = v390.NextHop
									local tbl45, setStatus7, v391
									if nextHop2 then
										if clockResult33 < nextHop2 then
											tbl11.SetStatus(arg131, "Waiting for " .. arg132 .. " spawn / server retry")
										else
											tbl45 = {
												Owner = arg131,
												Mode = arg132,
												Epoch = v390.Epoch,
												PlaceId = game.PlaceId,
												Started = os.clock(),
											}
											v390.Request = tbl45
											v37.HopPending = true
											setStatus7 = tbl11.SetStatus
											if arg132 ~= "Indra" then
												if arg132 ~= "CastleRaid" then
													v391 = "Searching public servers for " .. arg132
												else
													v391 = "Searching Castle Raid API"
												end
											else
												v391 = "Searching Rip Indra API"
											end
											setStatus7(arg131, v391)
											task.spawn(function()
												local v392, v393 = xpcall(function()
													local __ServerBrowser5 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
													local isAResult10
													if __ServerBrowser5 then
														isAResult10 = __ServerBrowser5:IsA("RemoteFunction")
													else
														isAResult10 = __ServerBrowser5
													end
													assert(isAResult10, "Server browser is unavailable")
													local PublicHopJobResult, SnapshotResult5, owned, inventoryKey2
													if arg132 ~= "Indra" then
														if arg132 ~= "CastleRaid" then
															PublicHopJobResult = tbl11.PublicHopJob(__ServerBrowser5, tbl45)
															if tbl11.CanHop(tbl45) then
																if PublicHopJobResult then
																	SnapshotResult5 = tbl5.Snapshot(true)
																	if tbl11.CanHop(tbl45) then
																		owned = SnapshotResult5.Owned
																		inventoryKey2 = v390.InventoryKey
																		if not inventoryKey2 then
																			inventoryKey2 = arg131
																		end
																		if owned[inventoryKey2] then
																			return "Server search cancelled: sword owned or stopped"
																		end
																		if tbl11.HopNeeded(tbl45) then
																			if tbl11.CanHop(tbl45) then
																				v37.BossVisited[PublicHopJobResult] = os.time()
																				v37.BossVisited[game.JobId] = os.time()
																				fn_2319()
																				if tbl11.CanHop(tbl45) then
																					tbl45.Teleport = true
																					tbl45.Started = os.clock()
																					tbl11.SetStatus(arg131, "Hopping for " .. arg132)
																					assert(__ServerBrowser5:InvokeServer("teleport", PublicHopJobResult) ~= false, "Server teleport was rejected")
																					return
																				end
																				return "Server search cancelled"
																			end
																			return "Server search cancelled"
																		end
																		return "Goal changed; staying in this server"
																	end
																	return "Server search cancelled: sword owned or stopped"
																end
																return "No suitable server found; retrying"
															end
															return "Server search cancelled"
														end
														local FetchServersResult4 = tbl15.FetchServers("castleraid")
														if tbl11.CanHop(tbl45) then
															PublicHopJobResult = tbl15.SelectServer(FetchServersResult4, {
																Slug = "castleraid",
																Names = {"Raid Castle", "Castle Raid", "Pirate Raid", "Pirate / Castle Raid"},
															})
															if tbl11.CanHop(tbl45) then
																if PublicHopJobResult then
																	SnapshotResult5 = tbl5.Snapshot(true)
																	if tbl11.CanHop(tbl45) then
																		owned = SnapshotResult5.Owned
																		inventoryKey2 = v390.InventoryKey
																		if not inventoryKey2 then
																			inventoryKey2 = arg131
																		end
																		if owned[inventoryKey2] then
																			return "Server search cancelled: sword owned or stopped"
																		end
																		if tbl11.HopNeeded(tbl45) then
																			if tbl11.CanHop(tbl45) then
																				v37.BossVisited[PublicHopJobResult] = os.time()
																				v37.BossVisited[game.JobId] = os.time()
																				fn_2319()
																				if tbl11.CanHop(tbl45) then
																					tbl45.Teleport = true
																					tbl45.Started = os.clock()
																					tbl11.SetStatus(arg131, "Hopping for " .. arg132)
																					assert(__ServerBrowser5:InvokeServer("teleport", PublicHopJobResult) ~= false, "Server teleport was rejected")
																					return
																				end
																				return "Server search cancelled"
																			end
																			return "Server search cancelled"
																		end
																		return "Goal changed; staying in this server"
																	end
																	return "Server search cancelled: sword owned or stopped"
																end
																return "No suitable server found; retrying"
															end
															return "Server search cancelled"
														end
													else
														local FetchServersResult5 = tbl15.FetchServers("ripindra")
														if tbl11.CanHop(tbl45) then
															PublicHopJobResult = tbl15.SelectServer(FetchServersResult5, tbl15.Definitions["Rip Indra"])
															if tbl11.CanHop(tbl45) then
																if PublicHopJobResult then
																	SnapshotResult5 = tbl5.Snapshot(true)
																	if tbl11.CanHop(tbl45) then
																		owned = SnapshotResult5.Owned
																		inventoryKey2 = v390.InventoryKey
																		if not inventoryKey2 then
																			inventoryKey2 = arg131
																		end
																		if owned[inventoryKey2] then
																			return "Server search cancelled: sword owned or stopped"
																		end
																		if tbl11.HopNeeded(tbl45) then
																			if tbl11.CanHop(tbl45) then
																				v37.BossVisited[PublicHopJobResult] = os.time()
																				v37.BossVisited[game.JobId] = os.time()
																				fn_2319()
																				if tbl11.CanHop(tbl45) then
																					tbl45.Teleport = true
																					tbl45.Started = os.clock()
																					tbl11.SetStatus(arg131, "Hopping for " .. arg132)
																					assert(__ServerBrowser5:InvokeServer("teleport", PublicHopJobResult) ~= false, "Server teleport was rejected")
																					return
																				end
																				return "Server search cancelled"
																			end
																			return "Server search cancelled"
																		end
																		return "Goal changed; staying in this server"
																	end
																	return "Server search cancelled: sword owned or stopped"
																end
																return "No suitable server found; retrying"
															end
															return "Server search cancelled"
														end
													end
													return "Server search cancelled"
												end, debug.traceback)
												if not (v37.Generation ~= generation2 or v390.Request ~= tbl45 or v392 and tbl45.Teleport) then
													v390.Request = nil
													v37.HopPending = false
													v390.NextHop = os.clock() + tbl15.RetrySeconds
													local setStatus8 = tbl11.SetStatus
													local v394
													if v392 then
														if v393 then
															v394 = v393
														else
															v394 = "Server search cancelled"
														end
													else
														v394 = "Server search error; see console"
													end
													setStatus8(arg131, v394)
													if v392 then
														return
													end
													fn_3063(v393, arg131, "ServerHop")
													return
												end
												return
											end)
										end
									elseif not (clockResult33 < 0) then
										tbl45 = {
											Owner = arg131,
											Mode = arg132,
											Epoch = v390.Epoch,
											PlaceId = game.PlaceId,
											Started = os.clock(),
										}
										v390.Request = tbl45
										v37.HopPending = true
										setStatus7 = tbl11.SetStatus
										if arg132 ~= "Indra" then
											if arg132 ~= "CastleRaid" then
												v391 = "Searching public servers for " .. arg132
											else
												v391 = "Searching Castle Raid API"
											end
										else
											v391 = "Searching Rip Indra API"
										end
										setStatus7(arg131, v391)
										task.spawn(function()
											local v395, v396 = xpcall(function()
												local __ServerBrowser6 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
												local isAResult11
												if __ServerBrowser6 then
													isAResult11 = __ServerBrowser6:IsA("RemoteFunction")
												else
													isAResult11 = __ServerBrowser6
												end
												assert(isAResult11, "Server browser is unavailable")
												local PublicHopJobResult2, SnapshotResult6, owned2, inventoryKey3
												if arg132 ~= "Indra" then
													if arg132 ~= "CastleRaid" then
														PublicHopJobResult2 = tbl11.PublicHopJob(__ServerBrowser6, tbl45)
														if tbl11.CanHop(tbl45) then
															if PublicHopJobResult2 then
																SnapshotResult6 = tbl5.Snapshot(true)
																if tbl11.CanHop(tbl45) then
																	owned2 = SnapshotResult6.Owned
																	inventoryKey3 = v390.InventoryKey
																	if not inventoryKey3 then
																		inventoryKey3 = arg131
																	end
																	if owned2[inventoryKey3] then
																		return "Server search cancelled: sword owned or stopped"
																	end
																	if tbl11.HopNeeded(tbl45) then
																		if tbl11.CanHop(tbl45) then
																			v37.BossVisited[PublicHopJobResult2] = os.time()
																			v37.BossVisited[game.JobId] = os.time()
																			fn_2319()
																			if tbl11.CanHop(tbl45) then
																				tbl45.Teleport = true
																				tbl45.Started = os.clock()
																				tbl11.SetStatus(arg131, "Hopping for " .. arg132)
																				assert(__ServerBrowser6:InvokeServer("teleport", PublicHopJobResult2) ~= false, "Server teleport was rejected")
																				return
																			end
																			return "Server search cancelled"
																		end
																		return "Server search cancelled"
																	end
																	return "Goal changed; staying in this server"
																end
																return "Server search cancelled: sword owned or stopped"
															end
															return "No suitable server found; retrying"
														end
														return "Server search cancelled"
													end
													local FetchServersResult6 = tbl15.FetchServers("castleraid")
													if tbl11.CanHop(tbl45) then
														PublicHopJobResult2 = tbl15.SelectServer(FetchServersResult6, {
															Slug = "castleraid",
															Names = {"Raid Castle", "Castle Raid", "Pirate Raid", "Pirate / Castle Raid"},
														})
														if tbl11.CanHop(tbl45) then
															if PublicHopJobResult2 then
																SnapshotResult6 = tbl5.Snapshot(true)
																if tbl11.CanHop(tbl45) then
																	owned2 = SnapshotResult6.Owned
																	inventoryKey3 = v390.InventoryKey
																	if not inventoryKey3 then
																		inventoryKey3 = arg131
																	end
																	if owned2[inventoryKey3] then
																		return "Server search cancelled: sword owned or stopped"
																	end
																	if tbl11.HopNeeded(tbl45) then
																		if tbl11.CanHop(tbl45) then
																			v37.BossVisited[PublicHopJobResult2] = os.time()
																			v37.BossVisited[game.JobId] = os.time()
																			fn_2319()
																			if tbl11.CanHop(tbl45) then
																				tbl45.Teleport = true
																				tbl45.Started = os.clock()
																				tbl11.SetStatus(arg131, "Hopping for " .. arg132)
																				assert(__ServerBrowser6:InvokeServer("teleport", PublicHopJobResult2) ~= false, "Server teleport was rejected")
																				return
																			end
																			return "Server search cancelled"
																		end
																		return "Server search cancelled"
																	end
																	return "Goal changed; staying in this server"
																end
																return "Server search cancelled: sword owned or stopped"
															end
															return "No suitable server found; retrying"
														end
														return "Server search cancelled"
													end
												else
													local FetchServersResult7 = tbl15.FetchServers("ripindra")
													if tbl11.CanHop(tbl45) then
														PublicHopJobResult2 = tbl15.SelectServer(FetchServersResult7, tbl15.Definitions["Rip Indra"])
														if tbl11.CanHop(tbl45) then
															if PublicHopJobResult2 then
																SnapshotResult6 = tbl5.Snapshot(true)
																if tbl11.CanHop(tbl45) then
																	owned2 = SnapshotResult6.Owned
																	inventoryKey3 = v390.InventoryKey
																	if not inventoryKey3 then
																		inventoryKey3 = arg131
																	end
																	if owned2[inventoryKey3] then
																		return "Server search cancelled: sword owned or stopped"
																	end
																	if tbl11.HopNeeded(tbl45) then
																		if tbl11.CanHop(tbl45) then
																			v37.BossVisited[PublicHopJobResult2] = os.time()
																			v37.BossVisited[game.JobId] = os.time()
																			fn_2319()
																			if tbl11.CanHop(tbl45) then
																				tbl45.Teleport = true
																				tbl45.Started = os.clock()
																				tbl11.SetStatus(arg131, "Hopping for " .. arg132)
																				assert(__ServerBrowser6:InvokeServer("teleport", PublicHopJobResult2) ~= false, "Server teleport was rejected")
																				return
																			end
																			return "Server search cancelled"
																		end
																		return "Server search cancelled"
																	end
																	return "Goal changed; staying in this server"
																end
																return "Server search cancelled: sword owned or stopped"
															end
															return "No suitable server found; retrying"
														end
														return "Server search cancelled"
													end
												end
												return "Server search cancelled"
											end, debug.traceback)
											if not (v37.Generation ~= generation2 or v390.Request ~= tbl45 or v395 and tbl45.Teleport) then
												v390.Request = nil
												v37.HopPending = false
												v390.NextHop = os.clock() + tbl15.RetrySeconds
												local setStatus9 = tbl11.SetStatus
												local v397
												if v395 then
													if v396 then
														v397 = v396
													else
														v397 = "Server search cancelled"
													end
												else
													v397 = "Server search error; see console"
												end
												setStatus9(arg131, v397)
												if v395 then
													return
												end
												fn_3063(v396, arg131, "ServerHop")
												return
											end
											return
										end)
									else
										tbl11.SetStatus(arg131, "Waiting for " .. arg132 .. " spawn / server retry")
									end
								end
							end
							return
						end
						tbl11.Yama = function()
							local yama2 = tbl11.States.Yama
							local EliteProgressResult = tbl11.EliteProgress()
							if fn_3074("Yama") then
								local FindLiveResult4, v398, QuestDataResult, clockResult34, lastQuest3
								if EliteProgressResult < 30 then
									if yama2.Target and not fn_1595(yama2.Target) then
										yama2.Target = nil
										yama2.ProgressAt = -math.huge
										yama2.RewardUntil = os.clock() + 2
									end
									local clockResult35 = os.clock()
									local rewardUntil = yama2.RewardUntil
									local flag52
									if rewardUntil then
										if not (clockResult35 < rewardUntil) then
											FindLiveResult4 = tbl11.FindLive(tbl11.Elites)
											flag52 = not FindLiveResult4
											if FindLiveResult4 then
												v398 = FindLiveResult4
											else
												flag52 = tbl11.FindHint(tbl11.Elites)
												v398 = flag52
												if v398 then
													if yama2.Request then
														tbl11.Cancel("Yama")
													end
													yama2.MissingSince = nil
													QuestDataResult = tbl11.QuestData()
													if tbl11.QuestMatches(QuestDataResult, v398.Name) then
														if FindLiveResult4 then
															yama2.Target = FindLiveResult4
															tbl11.SetStatus("Yama", "Elite " .. EliteProgressResult .. "/30: fighting " .. fn_2721(FindLiveResult4.Name))
															fn_724(FindLiveResult4)
															return
														end
														tbl11.SetStatus("Yama", "Approaching Elite / waiting for replication")
														fn_2789(fn_2698(flag52.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
														return
													end
													fn_1324()
													fn_3084()
													tbl11.SetStatus("Yama", "Accepting Elite quest: " .. fn_2721(v398.Name) .. " (" .. EliteProgressResult .. "/30)")
													clockResult34 = os.clock()
													lastQuest3 = yama2.LastQuest
													if not lastQuest3 then
														lastQuest3 = 0
													end
													if not (2 <= clockResult34 - lastQuest3) then
														return
													end
													yama2.LastQuest = os.clock()
													if QuestDataResult then
														fn_2713("AbandonQuest")
														return
													end
													fn_2713("EliteHunter")
													return
												end
												fn_1324()
												fn_3084()
												tbl11.Hop("Yama", "Elite")
												return
											end
											if yama2.Request then
												tbl11.Cancel("Yama")
											end
											yama2.MissingSince = nil
											QuestDataResult = tbl11.QuestData()
											if tbl11.QuestMatches(QuestDataResult, v398.Name) then
												if FindLiveResult4 then
													yama2.Target = FindLiveResult4
													tbl11.SetStatus("Yama", "Elite " .. EliteProgressResult .. "/30: fighting " .. fn_2721(FindLiveResult4.Name))
													fn_724(FindLiveResult4)
													return
												end
												tbl11.SetStatus("Yama", "Approaching Elite / waiting for replication")
												fn_2789(fn_2698(flag52.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
												return
											end
											fn_1324()
											fn_3084()
											tbl11.SetStatus("Yama", "Accepting Elite quest: " .. fn_2721(v398.Name) .. " (" .. EliteProgressResult .. "/30)")
											clockResult34 = os.clock()
											lastQuest3 = yama2.LastQuest
											if not lastQuest3 then
												lastQuest3 = 0
											end
											if not (2 <= clockResult34 - lastQuest3) then
												return
											end
											yama2.LastQuest = os.clock()
											if QuestDataResult then
												fn_2713("AbandonQuest")
												return
											end
											fn_2713("EliteHunter")
											return
										end
										fn_1324()
										fn_3084()
										return
									else
										if not (clockResult35 < 0) then
											FindLiveResult4 = tbl11.FindLive(tbl11.Elites)
											flag52 = not FindLiveResult4
											if FindLiveResult4 then
												v398 = FindLiveResult4
											else
												flag52 = tbl11.FindHint(tbl11.Elites)
												v398 = flag52
												if v398 then
													if yama2.Request then
														tbl11.Cancel("Yama")
													end
													yama2.MissingSince = nil
													QuestDataResult = tbl11.QuestData()
													if tbl11.QuestMatches(QuestDataResult, v398.Name) then
														if FindLiveResult4 then
															yama2.Target = FindLiveResult4
															tbl11.SetStatus("Yama", "Elite " .. EliteProgressResult .. "/30: fighting " .. fn_2721(FindLiveResult4.Name))
															fn_724(FindLiveResult4)
															return
														end
														tbl11.SetStatus("Yama", "Approaching Elite / waiting for replication")
														fn_2789(fn_2698(flag52.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
														return
													end
													fn_1324()
													fn_3084()
													tbl11.SetStatus("Yama", "Accepting Elite quest: " .. fn_2721(v398.Name) .. " (" .. EliteProgressResult .. "/30)")
													clockResult34 = os.clock()
													lastQuest3 = yama2.LastQuest
													if not lastQuest3 then
														lastQuest3 = 0
													end
													if not (2 <= clockResult34 - lastQuest3) then
														return
													end
													yama2.LastQuest = os.clock()
													if QuestDataResult then
														fn_2713("AbandonQuest")
														return
													end
													fn_2713("EliteHunter")
													return
												end
												fn_1324()
												fn_3084()
												tbl11.Hop("Yama", "Elite")
												return
											end
											if yama2.Request then
												tbl11.Cancel("Yama")
											end
											yama2.MissingSince = nil
											QuestDataResult = tbl11.QuestData()
											if tbl11.QuestMatches(QuestDataResult, v398.Name) then
												if FindLiveResult4 then
													yama2.Target = FindLiveResult4
													tbl11.SetStatus("Yama", "Elite " .. EliteProgressResult .. "/30: fighting " .. fn_2721(FindLiveResult4.Name))
													fn_724(FindLiveResult4)
													return
												end
												tbl11.SetStatus("Yama", "Approaching Elite / waiting for replication")
												fn_2789(fn_2698(flag52.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
												return
											end
											fn_1324()
											fn_3084()
											tbl11.SetStatus("Yama", "Accepting Elite quest: " .. fn_2721(v398.Name) .. " (" .. EliteProgressResult .. "/30)")
											clockResult34 = os.clock()
											lastQuest3 = yama2.LastQuest
											if not lastQuest3 then
												lastQuest3 = 0
											end
											if not (2 <= clockResult34 - lastQuest3) then
												return
											end
											yama2.LastQuest = os.clock()
											if QuestDataResult then
												fn_2713("AbandonQuest")
												return
											end
											fn_2713("EliteHunter")
											return
										end
										fn_1324()
										fn_3084()
										return
									end
									FindLiveResult4 = tbl11.FindLive(tbl11.Elites)
									flag52 = not FindLiveResult4
									if FindLiveResult4 then
										v398 = FindLiveResult4
									else
										flag52 = tbl11.FindHint(tbl11.Elites)
										v398 = flag52
										if v398 then
											if yama2.Request then
												tbl11.Cancel("Yama")
											end
											yama2.MissingSince = nil
											QuestDataResult = tbl11.QuestData()
											if tbl11.QuestMatches(QuestDataResult, v398.Name) then
												if FindLiveResult4 then
													yama2.Target = FindLiveResult4
													tbl11.SetStatus("Yama", "Elite " .. EliteProgressResult .. "/30: fighting " .. fn_2721(FindLiveResult4.Name))
													fn_724(FindLiveResult4)
													return
												end
												tbl11.SetStatus("Yama", "Approaching Elite / waiting for replication")
												fn_2789(fn_2698(flag52.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
												return
											end
											fn_1324()
											fn_3084()
											tbl11.SetStatus("Yama", "Accepting Elite quest: " .. fn_2721(v398.Name) .. " (" .. EliteProgressResult .. "/30)")
											clockResult34 = os.clock()
											lastQuest3 = yama2.LastQuest
											if not lastQuest3 then
												lastQuest3 = 0
											end
											if not (2 <= clockResult34 - lastQuest3) then
												return
											end
											yama2.LastQuest = os.clock()
											if QuestDataResult then
												fn_2713("AbandonQuest")
												return
											end
											fn_2713("EliteHunter")
											return
										end
										fn_1324()
										fn_3084()
										tbl11.Hop("Yama", "Elite")
										return
									end
									if yama2.Request then
										tbl11.Cancel("Yama")
									end
									yama2.MissingSince = nil
									QuestDataResult = tbl11.QuestData()
									if tbl11.QuestMatches(QuestDataResult, v398.Name) then
										if FindLiveResult4 then
											yama2.Target = FindLiveResult4
											tbl11.SetStatus("Yama", "Elite " .. EliteProgressResult .. "/30: fighting " .. fn_2721(FindLiveResult4.Name))
											fn_724(FindLiveResult4)
											return
										end
										tbl11.SetStatus("Yama", "Approaching Elite / waiting for replication")
										fn_2789(fn_2698(flag52.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
										return
									end
									fn_1324()
									fn_3084()
									tbl11.SetStatus("Yama", "Accepting Elite quest: " .. fn_2721(v398.Name) .. " (" .. EliteProgressResult .. "/30)")
									clockResult34 = os.clock()
									lastQuest3 = yama2.LastQuest
									if not lastQuest3 then
										lastQuest3 = 0
									end
									if not (2 <= clockResult34 - lastQuest3) then
										return
									end
									yama2.LastQuest = os.clock()
									if QuestDataResult then
										fn_2713("AbandonQuest")
										return
									end
									fn_2713("EliteHunter")
									return
								else
									if yama2.Request then
										tbl11.Cancel("Yama")
									end
									local Map5 = workspace:FindFirstChild("Map")
									local Hitbox, cFrame
									if Map5 then
										local Waterfall = Map5:FindFirstChild("Waterfall")
										if Waterfall then
											local SealedKatana = Waterfall:FindFirstChild("SealedKatana")
											if SealedKatana then
												Hitbox = SealedKatana:FindFirstChild("Hitbox")
												if Hitbox then
													if Hitbox:IsA("BasePart") then
														cFrame = Hitbox.CFrame
														if not cFrame then
															cFrame = tbl11.YamaRoom
														end
													else
														cFrame = tbl11.YamaRoom
													end
												else
													Hitbox = tbl11.MapPart("Hitbox", tbl11.YamaRoom.Position)
													if Hitbox then
														if Hitbox:IsA("BasePart") then
															cFrame = Hitbox.CFrame
															if not cFrame then
																cFrame = tbl11.YamaRoom
															end
														else
															cFrame = tbl11.YamaRoom
														end
													else
														cFrame = tbl11.YamaRoom
													end
												end
											else
												Hitbox = tbl11.MapPart("Hitbox", tbl11.YamaRoom.Position)
												if Hitbox then
													if Hitbox:IsA("BasePart") then
														cFrame = Hitbox.CFrame
														if not cFrame then
															cFrame = tbl11.YamaRoom
														end
													else
														cFrame = tbl11.YamaRoom
													end
												else
													cFrame = tbl11.YamaRoom
												end
											end
										else
											Hitbox = tbl11.MapPart("Hitbox", tbl11.YamaRoom.Position)
											if Hitbox then
												if Hitbox:IsA("BasePart") then
													cFrame = Hitbox.CFrame
													if not cFrame then
														cFrame = tbl11.YamaRoom
													end
												else
													cFrame = tbl11.YamaRoom
												end
											else
												cFrame = tbl11.YamaRoom
											end
										end
									else
										Hitbox = tbl11.MapPart("Hitbox", tbl11.YamaRoom.Position)
										if Hitbox then
											if Hitbox:IsA("BasePart") then
												cFrame = Hitbox.CFrame
												if not cFrame then
													cFrame = tbl11.YamaRoom
												end
											else
												cFrame = tbl11.YamaRoom
											end
										else
											cFrame = tbl11.YamaRoom
										end
									end
									local v399 = fn_3065()
									if not (40 < (v399.Position - cFrame.Position).Magnitude) then
										local FindLiveResult5 = tbl11.FindLive({"Ghost"})
										if FindLiveResult5 and (FindLiveResult5.HumanoidRootPart.Position - cFrame.Position).Magnitude < 150 then
											tbl11.SetStatus("Yama", "Clearing Sealed Katana ghosts")
											fn_724(FindLiveResult5)
											return
										end
										fn_1324()
										if not (8 < (v399.Position - cFrame.Position).Magnitude) then
											fn_3084()
											if Hitbox then
												FindLiveResult4 = Hitbox
												local FindFirstChildOfClassResult = Hitbox.FindFirstChildOfClass(FindLiveResult4, "ClickDetector")
												if FindFirstChildOfClassResult then
													local fireclickdetector_2 = getgenvResult.fireclickdetector
													if not fireclickdetector_2 then
														fireclickdetector_2 = fireclickdetector
													end
													assert(type(fireclickdetector_2) == "function", "Executor fireclickdetector is unavailable")
													tbl11.SetStatus("Yama", "Pulling Yama; waiting for inventory confirmation")
													local clockResult36 = os.clock()
													EliteProgressResult = yama2.LastPull
													if not EliteProgressResult then
														EliteProgressResult = 0
													end
													local v400 = clockResult36 - EliteProgressResult
													if not fn_3084 then
														tbl11.FindHint(tbl11.Elites)
														v398 = FindLiveResult4
														if yama2.Request then
															tbl11.Cancel("Yama")
														end
														yama2.MissingSince = nil
														QuestDataResult = tbl11.QuestData()
														if tbl11.QuestMatches(QuestDataResult, v398.Name) then
															yama2.Target = FindLiveResult4
															tbl11.SetStatus("Yama", "Elite " .. EliteProgressResult .. "/30: fighting " .. fn_2721(FindLiveResult4.Name))
															fn_724(FindLiveResult4)
															return
														end
														fn_1324()
														fn_3084()
														tbl11.SetStatus("Yama", "Accepting Elite quest: " .. fn_2721(v398.Name) .. " (" .. EliteProgressResult .. "/30)")
														clockResult34 = os.clock()
														lastQuest3 = yama2.LastQuest
														if not lastQuest3 then
															lastQuest3 = 0
														end
														if not (2 <= clockResult34 - lastQuest3) then
															return
														end
														yama2.LastQuest = os.clock()
														if QuestDataResult then
															fn_2713("AbandonQuest")
															return
														end
														fn_2713("EliteHunter")
														return
													end
													if not (1 <= v400) or not fn_3074("Yama") then
														return
													end
													yama2.LastPull = os.clock()
													fireclickdetector_2(FindFirstChildOfClassResult)
													tbl5.ReadAt = -math.huge
													return
												end
											end
											tbl11.SetStatus("Yama", "Waiting for Sealed Katana ClickDetector")
											return
										end
										fn_2789(cFrame)
										return
									end
									fn_1324()
									tbl11.SetStatus("Yama", "Elite 30/30: approaching Sealed Katana")
									fn_2789(cFrame)
									return
								end
								yama2.Target = FindLiveResult4
								tbl11.SetStatus("Yama", "Elite " .. EliteProgressResult .. "/30: fighting " .. fn_2721(FindLiveResult4.Name))
								fn_724(FindLiveResult4)
								return
							end
							return
						end
						tbl11.TouchHydra = function(arg133)
							local tushita2 = tbl11.States.Tushita
							local v401 = fn_3065()
							local firetouchinterest_ = getgenvResult.firetouchinterest
							if not firetouchinterest_ then
								firetouchinterest_ = firetouchinterest
							end
							if not (type(firetouchinterest_) ~= "function") then
								local clockResult37 = os.clock()
								local lastTouch = tushita2.LastTouch
								if not lastTouch then
									lastTouch = 0
								end
								if not (clockResult37 - lastTouch < 1) then
									tushita2.LastTouch = os.clock()
									if fn_3074("Tushita") then
										firetouchinterest_(v401, arg133, 0)
										task.wait()
										local v402, v403 = pcall(firetouchinterest_, v401, arg133, 1)
										if v402 then
											return
										end
										error(v403)
										return
									end
									return
								end
							end
							return
						end
						tbl11.Tushita = function()
							local tushita3 = tbl11.States.Tushita
							local TushitaProgressResult2 = tbl11.TushitaProgress()
							if fn_3074("Tushita") then
								if TushitaProgressResult2.OpenedDoor then
									if tushita3.Request and tushita3.Request.Mode ~= "Longma" then
										tbl11.Cancel("Tushita")
									end
									if tushita3.Target and not fn_1595(tushita3.Target) then
										tushita3.Target = nil
										tushita3.RewardUntil = os.clock() + 5
										tbl5.ReadAt = -math.huge
									end
									local clockResult38 = os.clock()
									local rewardUntil2 = tushita3.RewardUntil
									local FindLiveResult6, flag53
									if rewardUntil2 then
										if not (clockResult38 < rewardUntil2) then
											FindLiveResult6 = tbl11.FindLive({"Longma"})
											flag53 = not FindLiveResult6
											if not FindLiveResult6 then
												flag53 = tbl11.FindHint({"Longma"})
												if flag53 then
													if tushita3.Request then
														tbl11.Cancel("Tushita")
													end
													tushita3.MissingSince = nil
													if FindLiveResult6 then
														tushita3.Target = FindLiveResult6
														tbl11.SetStatus("Tushita", "Door open: fighting Longma")
														fn_724(FindLiveResult6)
														return
													end
													tbl11.SetStatus("Tushita", "Approaching Longma / waiting for replication")
													fn_2789(flag53.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
													return
												end
												fn_1324()
												if not (80 < (fn_3065().Position - tbl11.LongmaRoom.Position).Magnitude) then
													fn_3084()
													tbl11.Hop("Tushita", "Longma")
													return
												end
												tbl11.SetStatus("Tushita", "Door open: approaching Longma room")
												fn_2789(tbl11.LongmaRoom)
												return
											end
											if tushita3.Request then
												tbl11.Cancel("Tushita")
											end
											tushita3.MissingSince = nil
											if FindLiveResult6 then
												tushita3.Target = FindLiveResult6
												tbl11.SetStatus("Tushita", "Door open: fighting Longma")
												fn_724(FindLiveResult6)
												return
											end
											tbl11.SetStatus("Tushita", "Approaching Longma / waiting for replication")
											fn_2789(flag53.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
											return
										end
										fn_1324()
										fn_3084()
										tbl11.SetStatus("Tushita", "Waiting for Tushita drop / inventory replication")
										return
									else
										if not (clockResult38 < 0) then
											FindLiveResult6 = tbl11.FindLive({"Longma"})
											flag53 = not FindLiveResult6
											if not FindLiveResult6 then
												flag53 = tbl11.FindHint({"Longma"})
												if flag53 then
													if tushita3.Request then
														tbl11.Cancel("Tushita")
													end
													tushita3.MissingSince = nil
													if FindLiveResult6 then
														tushita3.Target = FindLiveResult6
														tbl11.SetStatus("Tushita", "Door open: fighting Longma")
														fn_724(FindLiveResult6)
														return
													end
													tbl11.SetStatus("Tushita", "Approaching Longma / waiting for replication")
													fn_2789(flag53.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
													return
												end
												fn_1324()
												if not (80 < (fn_3065().Position - tbl11.LongmaRoom.Position).Magnitude) then
													fn_3084()
													tbl11.Hop("Tushita", "Longma")
													return
												end
												tbl11.SetStatus("Tushita", "Door open: approaching Longma room")
												fn_2789(tbl11.LongmaRoom)
												return
											end
											if tushita3.Request then
												tbl11.Cancel("Tushita")
											end
											tushita3.MissingSince = nil
											if FindLiveResult6 then
												tushita3.Target = FindLiveResult6
												tbl11.SetStatus("Tushita", "Door open: fighting Longma")
												fn_724(FindLiveResult6)
												return
											end
											tbl11.SetStatus("Tushita", "Approaching Longma / waiting for replication")
											fn_2789(flag53.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
											return
										end
										fn_1324()
										fn_3084()
										tbl11.SetStatus("Tushita", "Waiting for Tushita drop / inventory replication")
										return
									end
									FindLiveResult6 = tbl11.FindLive({"Longma"})
									flag53 = not FindLiveResult6
									if not FindLiveResult6 then
										flag53 = tbl11.FindHint({"Longma"})
										if flag53 then
											if tushita3.Request then
												tbl11.Cancel("Tushita")
											end
											tushita3.MissingSince = nil
											if FindLiveResult6 then
												tushita3.Target = FindLiveResult6
												tbl11.SetStatus("Tushita", "Door open: fighting Longma")
												fn_724(FindLiveResult6)
												return
											end
											tbl11.SetStatus("Tushita", "Approaching Longma / waiting for replication")
											fn_2789(flag53.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
											return
										end
										fn_1324()
										if not (80 < (fn_3065().Position - tbl11.LongmaRoom.Position).Magnitude) then
											fn_3084()
											tbl11.Hop("Tushita", "Longma")
											return
										end
										tbl11.SetStatus("Tushita", "Door open: approaching Longma room")
										fn_2789(tbl11.LongmaRoom)
										return
									end
									if tushita3.Request then
										tbl11.Cancel("Tushita")
									end
									tushita3.MissingSince = nil
									if FindLiveResult6 then
										tushita3.Target = FindLiveResult6
										tbl11.SetStatus("Tushita", "Door open: fighting Longma")
										fn_724(FindLiveResult6)
										return
									end
									tbl11.SetStatus("Tushita", "Approaching Longma / waiting for replication")
									fn_2789(flag53.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
									return
								end
								local cFrame2
								if fn_972("Holy Torch") then
									if tushita3.Request then
										tbl11.Cancel("Tushita")
									end
									fn_1324()
									assert(fn_1027("Holy Torch"), "Holy Torch could not be equipped")
									local v404 = 0
									local v405
									while true do
										v405 = nil
										if v404 + 1 <= 5 then
											local v406 = v404 + 1
											v404 = v404 + 1
											if TushitaProgressResult2.Torches[v406] ~= true then
												v405 = v406
												break
											end
											continue
										end
										break
									end
									if v405 then
										local MapPartResult = tbl11.MapPart("Torch" .. v405, tbl11.Torches[v405].Position)
										if MapPartResult then
											cFrame2 = MapPartResult.CFrame
											if not cFrame2 then
												cFrame2 = tbl11.Torches[v405]
											end
										else
											cFrame2 = tbl11.Torches[v405]
										end
										tbl11.SetStatus("Tushita", "Lighting torch " .. v405 .. "/5")
										if (fn_3065().Position - cFrame2.Position).Magnitude > 8 then
											fn_2789(cFrame2)
											return
										end
										fn_3084()
										local clockResult39 = os.clock()
										local lastTorch = tushita3.LastTorch
										if not lastTorch then
											lastTorch = 0
										end
										if not (not (1 <= clockResult39 - lastTorch) or not fn_3074("Tushita")) then
											tushita3.LastTorch = os.clock()
											fn_2713("TushitaProgress", "Torch", v405)
											tushita3.ProgressAt = -math.huge
										end
										return
									end
									tbl11.SetStatus("Tushita", "Torches 5/5: waiting for door confirmation")
									fn_3084()
									return
								else
									local MapPartResult2 = tbl11.MapPart("Hitbox", tbl11.HydraGate.Position)
									if MapPartResult2 then
										cFrame2 = MapPartResult2.CFrame
										if not cFrame2 then
											cFrame2 = tbl11.HydraGate
										end
									else
										cFrame2 = tbl11.HydraGate
									end
									local names2
									if not tushita3.HydraReady then
										tbl11.SetStatus("Tushita", "Approaching Hydra gate before Rip Indra search")
										if not (8 < (fn_3065().Position - cFrame2.Position).Magnitude) then
											tushita3.HydraReady = true
											fn_3084()
											names2 = tbl15.Definitions["Rip Indra"].Names
											if tbl11.FindLive(names2) or tbl11.FindHint(names2) then
												if tushita3.Request then
													tbl11.Cancel("Tushita")
												end
												tushita3.MissingSince = nil
												tbl11.SetStatus("Tushita", "Rip Indra found: entering Hydra gate for Holy Torch")
												if not (3 < (fn_3065().Position - cFrame2.Position).Magnitude) then
													fn_3084()
													if MapPartResult2 and MapPartResult2:FindFirstChild("TouchInterest") then
														tbl11.TouchHydra(MapPartResult2)
														return
													end
													tbl11.SetStatus("Tushita", "Waiting for Hydra gate activation / replication")
													return
												end
												fn_2789(cFrame2)
												return
											end
											fn_1324()
											fn_3084()
											tbl11.Hop("Tushita", "Indra")
											return
										end
										fn_2789(cFrame2)
										return
									end
									names2 = tbl15.Definitions["Rip Indra"].Names
									if tbl11.FindLive(names2) or tbl11.FindHint(names2) then
										if tushita3.Request then
											tbl11.Cancel("Tushita")
										end
										tushita3.MissingSince = nil
										tbl11.SetStatus("Tushita", "Rip Indra found: entering Hydra gate for Holy Torch")
										if not (3 < (fn_3065().Position - cFrame2.Position).Magnitude) then
											fn_3084()
											if MapPartResult2 and MapPartResult2:FindFirstChild("TouchInterest") then
												tbl11.TouchHydra(MapPartResult2)
												return
											end
											tbl11.SetStatus("Tushita", "Waiting for Hydra gate activation / replication")
											return
										end
										fn_2789(cFrame2)
										return
									end
									fn_1324()
									fn_3084()
									tbl11.Hop("Tushita", "Indra")
									return
								end
								fn_2789(cFrame2)
								return
							end
							return
						end
						tbl11.Step = function(arg134)
							if fn_3074(arg134) then
								local SnapshotResult7 = tbl5.Snapshot()
								if fn_3074(arg134) then
									local owned3 = SnapshotResult7.Owned
									local inventoryKey4 = tbl11.States[arg134].InventoryKey
									if not inventoryKey4 then
										inventoryKey4 = arg134
									end
									if owned3[inventoryKey4] then
										tbl11.Complete(arg134)
									else
										local character19 = localPlayer.Character
										if character19 then
											character19 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
										end
										if fn_3065() and character19 and not (character19.Health <= 0) then
											if arg134 ~= "CDK" or SnapshotResult7.Owned.Yama and SnapshotResult7.Owned.Tushita then
												if arg134 ~= "Tushita" or not (localPlayer.Data.Level.Value < 2000) then
													if fn_3186() then
														if arg134 ~= "CDK" then
															local tushita4
															if arg134 ~= "Yama" then
																tushita4 = tbl11.Tushita
															else
																tushita4 = tbl11.Yama
															end
															tushita4()
														else
															tbl11.CDK.Step(SnapshotResult7)
														end
													else
														tbl11.SetStatus(arg134, "Travelling to Sea 3")
													end
												else
													tbl11.SetStatus(arg134, "Tushita requires level 2000 or higher")
												end
											else
												tbl11.CDK.Step(SnapshotResult7)
											end
										else
											fn_1324()
											fn_3084()
											tbl11.SetStatus(arg134, "Waiting for character")
										end
									end
								end
							end
							return
						end
						local cDK = tbl11.CDK
						local cDK2 = tbl11.States.CDK
						cDK.Plan = function(arg135, arg136, arg137, arg138)
							if arg135.Owned["Cursed Dual Katana"] then
								return "Complete"
							end
							for key34, value35 in ipairs(cDK.Swords) do
								local v407 = value35
								if arg135.Owned[v407] then
									continue
								end
								return "Missing", v407
							end
							local tbl46 = {}
							for key35, value36 in ipairs(cDK.Swords) do
								local v408 = value36
								local v409 = arg135.Mastery[v408]
								if not v409 then
									v409 = 0
								end
								if not (v409 < cDK.RequiredMastery) then
									continue
								end
								tbl46[#tbl46 + 1] = v408
							end
							if #tbl46 ~= 0 then
								if table.find(tbl46, arg136) then
									return "Mastery", arg136
								end
								if not arg137 then
									arg137 = {}
								end
								for key36, value37 in ipairs(arg137) do
									local v410 = value37
									if table.find(tbl46, v410) then
										return "Mastery", v410
									end
								end
								if not arg138 then
									arg138 = math.random
								end
								return "Mastery", tbl46[arg138(1, #tbl46)]
							end
							return "Trials"
						end
						cDK.AvailableSwords = function()
							local tbl47 = {}
							local tbl48 = {}
							if localPlayer.Character then
								tbl48[#tbl48 + 1] = localPlayer.Character
							end
							local Backpack3 = localPlayer:FindFirstChild("Backpack")
							if Backpack3 then
								tbl48[#tbl48 + 1] = Backpack3
							end
							for key37, value38 in ipairs(tbl48) do
								for key38, value39 in ipairs(value38:GetChildren()) do
									local v411 = value39
									local isAResult12 = v411:IsA("Tool")
									if isAResult12 then
										isAResult12 = tbl5.Canonical(v411.Name)
									end
									if table.find(cDK.Swords, isAResult12) and not table.find(tbl47, isAResult12) then
										tbl47[#tbl47 + 1] = isAResult12
										continue
									end
								end
							end
							return tbl47
						end
						cDK.Progress = function(arg139, arg140)
							local v412, flag54
							if arg139 or not cDK2.Progress then
								if not arg140 then
									arg140 = "Good"
								end
								v412 = fn_2713("CDKQuest", "Progress", arg140)
								flag54 = type(v412) == "table"
								if flag54 then
									flag54 = type(v412.Good) == "number"
									if flag54 then
										flag54 = type(v412.Evil) == "number"
									end
								end
								assert(flag54, "CDK progress is unavailable")
								cDK2.Progress = v412
								cDK2.ProgressAt = os.clock()
							else
								local clockResult40 = os.clock()
								local progressAt3 = cDK2.ProgressAt
								if not progressAt3 then
									progressAt3 = 0
								end
								if 2 <= clockResult40 - progressAt3 then
									if not arg140 then
										arg140 = "Good"
									end
									v412 = fn_2713("CDKQuest", "Progress", arg140)
									flag54 = type(v412) == "table"
									if flag54 then
										flag54 = type(v412.Good) == "number"
										if flag54 then
											flag54 = type(v412.Evil) == "number"
										end
									end
									assert(flag54, "CDK progress is unavailable")
									cDK2.Progress = v412
									cDK2.ProgressAt = os.clock()
								end
							end
							return cDK2.Progress
						end
						cDK.Map = function(arg141)
							local Map6 = workspace:FindFirstChild("Map")
							local findFirstChildResult3
							if arg141 ~= "Cursed" then
								if Map6 then
									findFirstChildResult3 = Map6:FindFirstChild(arg141)
									Map6 = findFirstChildResult3
								end
							elseif Map6 then
								Map6 = Map6:FindFirstChild("Turtle")
								if Map6 then
									findFirstChildResult3 = Map6:FindFirstChild("Cursed")
									Map6 = findFirstChildResult3
								end
							end
							return Map6
						end
						cDK.Approach = function(arg142, arg143)
							if fn_3074("CDK") then
								local magnitude9 = (fn_3065().Position - arg142.Position).Magnitude
								if arg143 then
									if not (arg143 < magnitude9) then
										fn_3084()
										return true
									end
									fn_2789(arg142)
									return false
								else
									if not (8 < magnitude9) then
										fn_3084()
										return true
									end
									fn_2789(arg142)
									return false
								end
								fn_3084()
								return true
							end
							return false
						end
						cDK.Remote = function(arg144, ...)
							local v413 = table.pack(...)
							if fn_3074("CDK") then
								local remotes = cDK2.Remotes
								if not remotes then
									remotes = {}
								end
								cDK2.Remotes = remotes
								local clockResult41 = os.clock()
								local v414 = cDK2.Remotes[arg144]
								if not v414 then
									v414 = -math.huge
								end
								if not (clockResult41 - v414 < 2) then
									cDK2.Remotes[arg144] = os.clock()
									local v415 = fn_2713(table.unpack(v413, 1, v413.n))
									cDK2.ProgressAt = -math.huge
									return v415
								end
							end
							return
						end
						cDK.Prompt = function(arg145)
							if arg145 and arg145:IsA("BasePart") and cDK.Approach(arg145.CFrame, 6) then
								local ProximityPrompt = arg145:FindFirstChildOfClass("ProximityPrompt")
								if ProximityPrompt and ProximityPrompt.Enabled then
									local promptTimes = cDK2.PromptTimes
									if not promptTimes then
										promptTimes = setmetatable({}, {__mode = "k"})
									end
									cDK2.PromptTimes = promptTimes
									local clockResult42 = os.clock()
									local v416 = cDK2.PromptTimes[ProximityPrompt]
									if not v416 then
										v416 = -math.huge
									end
									if not (clockResult42 - v416 < 1.5) then
										local fireproximityprompt_ = getgenvResult.fireproximityprompt
										if not fireproximityprompt_ then
											fireproximityprompt_ = fireproximityprompt
										end
										assert(type(fireproximityprompt_) == "function", "Executor fireproximityprompt is unavailable")
										cDK2.LastPrompt = os.clock()
										cDK2.PromptTimes[ProximityPrompt] = os.clock()
										if fn_3074("CDK") then
											fireproximityprompt_(ProximityPrompt, 2, true)
											cDK2.ProgressAt = -math.huge
											return true
										end
										return false
									end
									return false
								end
							end
							return false
						end
						cDK.Spawn = function(arg146, arg147)
							local _WorldOrigin3 = workspace:FindFirstChild("_WorldOrigin")
							if _WorldOrigin3 then
								local EnemySpawns = _WorldOrigin3:FindFirstChild("EnemySpawns")
								if EnemySpawns then
									local v417, v418, v419 = ipairs(EnemySpawns:GetChildren())
									local v420 = nil
									local v421 = nil
									for key39, value40 in v417, v418, v419 do
										local v422 = value40
										if tbl15.Matches(v422.Name, {Names = {arg146}}) then
											local cFrame3
											if v422:IsA("BasePart") then
												cFrame3 = v422.CFrame
												if not cFrame3 then
													cFrame3 = v422:IsA("Model")
													if cFrame3 then
														cFrame3 = v422:GetPivot()
													end
												end
											else
												cFrame3 = v422:IsA("Model")
												if cFrame3 then
													cFrame3 = v422:GetPivot()
												end
											end
											if cFrame3 then
												local magnitude10 = (fn_3065().Position - cFrame3.Position).Magnitude
												if magnitude10 and not (v420 and not (magnitude10 < v420)) then
													v420 = magnitude10
													v421 = cFrame3
													continue
												end
												continue
											end
											continue
										end
									end
									if v421 then
										arg147 = v421
									end
								end
							end
							return arg147
						end
						cDK.NearbyMob = function(arg148, arg149, arg150, arg151)
							local v423 = fn_3065()
							local Enemies3
							if arg151 then
								Enemies3 = ReplicatedStorage
								if not ReplicatedStorage then
									Enemies3 = workspace:FindFirstChild("Enemies")
								end
							else
								Enemies3 = workspace:FindFirstChild("Enemies")
							end
							local getChildrenResult
							if Enemies3 then
								getChildrenResult = Enemies3:GetChildren()
								if not getChildrenResult then
									getChildrenResult = {}
								end
							else
								getChildrenResult = {}
							end
							local v424, v425, v426 = ipairs(getChildrenResult)
							local v427 = nil
							local v428 = nil
							for key40, value41 in v424, v425, v426 do
								local v429 = value41
								local flag55 = fn_1595(v429)
								if flag55 then
									flag55 = (v429.HumanoidRootPart.Position - arg148).Magnitude <= arg149
									if flag55 then
										flag55 = not arg150
										if arg150 then
											flag55 = arg150(v429)
										end
									end
								end
								if flag55 then
									local magnitude11 = (v423.Position - v429.HumanoidRootPart.Position).Magnitude
									if v427 and not (magnitude11 < v427) then
										continue
									end
									v427 = magnitude11
									v428 = v429
									continue
								end
							end
							return v428
						end
						cDK.InDimension = function(arg152)
							local MapResult = cDK.Map(arg152)
							if MapResult then
								local ActivePlayers = MapResult:FindFirstChild("ActivePlayers")
								local _WorldOrigin4, Locations, findFirstChild, v430, v431, position3
								if ActivePlayers then
									local v432, v433, v434 = ipairs(ActivePlayers:GetChildren())
									local v435 = false
									for key41, value42 in v432, v433, v434 do
										local v436 = value42
										if v436:IsA("ValueBase") and not (v436.Value ~= localPlayer and tostring(v436.Value) ~= localPlayer.Name) then
											v435 = true
											break
										end
										v435 = false
									end
									if v435 then
										_WorldOrigin4 = workspace:FindFirstChild("_WorldOrigin")
										if _WorldOrigin4 then
											Locations = _WorldOrigin4:FindFirstChild("Locations")
											if Locations then
												findFirstChild = Locations.FindFirstChild
												if arg152 ~= "HellDimension" then
													v430 = "Heavenly Dimension"
												else
													v430 = "Hell Dimension"
												end
												v431 = findFirstChild(Locations, v430)
												if v431 then
													position3 = v431.Position
													if not position3 then
														position3 = MapResult:GetPivot().Position
													end
												else
													position3 = MapResult:GetPivot().Position
												end
											else
												position3 = MapResult:GetPivot().Position
											end
										else
											position3 = MapResult:GetPivot().Position
										end
										if position3 and (fn_3065().Position - position3).Magnitude < 1000 then
											return MapResult
										end
										return nil
									end
									return
								end
								_WorldOrigin4 = workspace:FindFirstChild("_WorldOrigin")
								if _WorldOrigin4 then
									Locations = _WorldOrigin4:FindFirstChild("Locations")
									if Locations then
										findFirstChild = Locations.FindFirstChild
										if arg152 ~= "HellDimension" then
											v430 = "Heavenly Dimension"
										else
											v430 = "Hell Dimension"
										end
										v431 = findFirstChild(Locations, v430)
										if v431 then
											position3 = v431.Position
											if not position3 then
												position3 = MapResult:GetPivot().Position
											end
										else
											position3 = MapResult:GetPivot().Position
										end
									else
										position3 = MapResult:GetPivot().Position
									end
								else
									position3 = MapResult:GetPivot().Position
								end
								if position3 and (fn_3065().Position - position3).Magnitude < 1000 then
									return MapResult
								end
								return nil
							end
							return
						end
						cDK.ClearDamage = function()
							cDK2.TakingDamage = nil
							if cDK2.RestoreObservation then
								local restoreObservation = cDK2.RestoreObservation
								cDK2.RestoreObservation = nil
								local v437, v438 = pcall(function()
									restoreObservation:setActive(true)
									ReplicatedStorage.Remotes.CommE:FireServer("Ken", true)
									return
								end)
								if not v437 then
									fn_3063(v438, "CDK", "RestoreObservation")
								end
							end
							return
						end
						cDK.TakeDamage = function(arg153, arg154)
							cDK2.TakingDamage = true
							fn_1324()
							v37.TTKWeapon = nil
							if arg153 then
								tbl11.SetStatus("CDK", "Receiving damage from " .. fn_2721(arg153.Name) .. "; attacks paused")
								local Global2 = ReplicatedStorage:FindFirstChild("Global")
								if Global2 then
									local oM2 = require(Global2).OM
									if oM2 and oM2.active then
										cDK2.RestoreObservation = oM2
										oM2:setActive(false)
										ReplicatedStorage.Remotes.CommE:FireServer("Ken", false)
									end
								end
								localPlayer.Character:FindFirstChildOfClass("Humanoid"):UnequipTools()
								cDK.Approach(fn_2698(arg153.HumanoidRootPart.CFrame) * CFrame.new(0, 0, -3), 4)
								return
							end
							cDK.Approach(arg154, 12)
							return
						end
						cDK.OpenRoom = function(arg155)
							if cDK2.DoorOpened then
								return true
							end
							tbl11.SetStatus("CDK", "Opening cursed room behind the mansion")
							local RemoteResult = cDK.Remote("CheckDoor", "CDKQuest", "OpenDoor")
							if fn_3074("CDK") then
								if RemoteResult ~= nil then
									cDK2.DoorCheck = RemoteResult
								end
								if cDK2.DoorCheck == "opened" then
									cDK2.DoorOpened = true
									return true
								end
								if cDK2.DoorCheck ~= "can" then
									tbl11.SetStatus("CDK", "Waiting for cursed room requirements / server confirmation")
									return false
								end
								local getPivotResult
								if workspace:FindFirstChild("NPCs") then
									local Crypt_Master = workspace.NPCs:FindFirstChild("Crypt Master")
									if Crypt_Master then
										getPivotResult = Crypt_Master:GetPivot()
										if not getPivotResult then
											getPivotResult = cDK.Manor
										end
									else
										getPivotResult = cDK.Manor
									end
								else
									getPivotResult = cDK.Manor
								end
								fn_1324()
								if cDK.Approach(getPivotResult, 10) and tbl5.EnsureSword(arg155, "Tushita") then
									local RemoteResult2 = cDK.Remote("OpenDoor", "CDKQuest", "OpenDoor", true)
									if fn_3074("CDK") then
										if not (RemoteResult2 ~= true and RemoteResult2 ~= "opened") then
											cDK2.DoorOpened = true
										end
										return cDK2.DoorOpened == true
									end
									return false
								end
							end
							return false
						end
						cDK.BeginTrial = function(arg156)
							fn_1324()
							local ProgressResult = cDK.Progress(true, arg156)
							if fn_3074("CDK") then
								if not (0 <= ProgressResult[arg156]) or not (ProgressResult[arg156] < 3) then
									if ProgressResult[arg156] ~= 3 then
										return
									end
									local MapResult2 = cDK.Map("Cursed")
									if MapResult2 then
										local v439 = MapResult2
										local findFirstChild2 = MapResult2.FindFirstChild
										local v440
										if arg156 ~= "Good" then
											v440 = "Pedestal2"
										else
											v440 = "Pedestal1"
										end
										MapResult2 = findFirstChild2(v439, v440)
									end
									tbl11.SetStatus("CDK", "Completing " .. arg156 .. " scroll")
									local approach = cDK.Approach
									local cFrame4
									if MapResult2 then
										cFrame4 = MapResult2.CFrame
										if not cFrame4 then
											cFrame4 = cDK.Room
										end
									else
										cFrame4 = cDK.Room
									end
									if approach(cFrame4, 8) then
										cDK.Prompt(MapResult2)
										return
									end
									return
								end
								fn_3084()
								tbl11.SetStatus("CDK", "Starting " .. arg156 .. " trial remotely")
								cDK.Remote("Start" .. arg156, "CDKQuest", "StartTrial", arg156)
							end
							return
						end
						cDK.Boats = function()
							fn_1324()
							local boats = cDK2.Boats
							if not boats then
								boats = {}
							end
							cDK2.Boats = boats
							local tbl49 = {}
							for key42, value43 in pairs({World = workspace:FindFirstChild("NPCs"), Stored = ReplicatedStorage:FindFirstChild("NPCs")}) do
								for key43, value44 in ipairs(value43:GetChildren()) do
									local v441 = value44
									if v441:IsA("Model") and v441.Name:match("Boat Dealer$") then
										local getPivotResult2 = v441:GetPivot()
										local tostringResult31 = tostring(getPivotResult2.Position)
										if cDK2.Boats[tostringResult31] then
											continue
										end
										tbl49[#tbl49 + 1] = {NPC = v441, Position = getPivotResult2, Key = tostringResult31}
										continue
									end
								end
							end
							table.sort(tbl49, function(arg157, arg158)
								return (arg157.Position.Position - fn_3065().Position).Magnitude < (arg158.Position.Position - fn_3065().Position).Magnitude
							end)
							local v442 = tbl49[1]
							tbl11.SetStatus("CDK", "Good trial 1: visiting boat dealers")
							if v442 then
								if cDK.Approach(v442.Position, 8) then
									local clockResult43 = os.clock()
									local lastBoat = cDK2.LastBoat
									if not lastBoat then
										lastBoat = -math.huge
									end
									if clockResult43 - lastBoat < 2 then
										return
									end
									cDK2.LastBoat = os.clock()
									local v443 = fn_2713("CDKQuest", "BoatQuest", v442.NPC, "Check")
									if fn_3074("CDK") then
										if v443 then
											fn_2713("CDKQuest", "BoatQuest", v442.NPC)
										end
										cDK2.Boats[v442.Key] = true
										cDK2.ProgressAt = -math.huge
										return
									end
									return
								end
							else
								local boatIndex = cDK2.BoatIndex
								if not boatIndex then
									boatIndex = 1
								end
								cDK2.BoatIndex = boatIndex
								if cDK.Approach(CFrame.new(cDK.BoatSpawns[cDK2.BoatIndex]), 10) then
									local boatWait = cDK2.BoatWait
									if not boatWait then
										boatWait = os.clock()
									end
									cDK2.BoatWait = boatWait
									if not (3 <= os.clock() - cDK2.BoatWait) then
										return
									end
									cDK2.BoatIndex = cDK2.BoatIndex % #cDK.BoatSpawns + 1
									cDK2.BoatWait = nil
									if cDK2.BoatIndex ~= 1 then
										return
									end
									cDK2.Boats = {}
									return
								end
							end
							return
						end
						cDK.CastleMob = function(arg159)
							return v248.Find(arg159, cDK2.CastleTarget)
						end
						cDK.CastleRaid = function()
							tbl11.SetStatus("CDK", "Good trial 2: clearing Castle pirate raid")
							local CastleMobResult = cDK.CastleMob()
							local v444
							if CastleMobResult then
								if cDK2.Request then
									local tTKWeapon = v37.TTKWeapon
									tbl11.Cancel("CDK")
									v37.TTKWeapon = tTKWeapon
								end
								cDK2.CastleTarget = CastleMobResult
								cDK2.RaidWait = nil
								cDK2.MissingSince = nil
								v444 = fn_724
								v444(CastleMobResult)
							else
								fn_1324()
								local CastleMobResult2 = cDK.CastleMob(true)
								if CastleMobResult2 then
									if cDK2.Request then
										local tTKWeapon2 = v37.TTKWeapon
										tbl11.Cancel("CDK")
										v37.TTKWeapon = tTKWeapon2
									end
									cDK2.RaidWait = nil
									cDK2.MissingSince = nil
									CastleMobResult = CastleMobResult2.HumanoidRootPart.CFrame
									v444 = fn_2789
									v444(CastleMobResult)
								elseif cDK.Approach(cDK.Castle, 150) then
									local raidWait = cDK2.RaidWait
									if not raidWait then
										raidWait = os.clock()
									end
									cDK2.RaidWait = raidWait
									local v445 = 15 - (os.clock() - cDK2.RaidWait)
									if 0 < v445 then
										tbl11.SetStatus("CDK", "Waiting for Castle Raid pirates (" .. math.ceil(v445) .. "s before API hop)")
									else
										cDK2.MissingSince = cDK2.RaidWait
										tbl11.Hop("CDK", "CastleRaid")
									end
								end
							end
							return
						end
						cDK.Dimension = function(arg160)
							local InDimensionResult = cDK.InDimension(arg160)
							if InDimensionResult then
								cDK.ClearDamage()
								local dimensionState = cDK2.DimensionState
								if not (dimensionState and dimensionState.Dimension == InDimensionResult and not (dimensionState.Character ~= localPlayer.Character or dimensionState.Job ~= game.JobId)) then
									dimensionState = {
										Name = arg160,
										Dimension = InDimensionResult,
										Character = localPlayer.Character,
										Job = game.JobId,
										Index = 1,
										Done = {},
									}
									cDK2.DimensionState = dimensionState
								end
								local Exit = InDimensionResult:FindFirstChild("Exit")
								local v446
								if Exit and Exit:IsA("BasePart") then
									while true do
										if 2 <= #Exit:GetChildren() then
											v446 = 374
											break
										else
											local brickColor = Exit.BrickColor
											local new = BrickColor.new
											local v447
											if arg160 ~= "HellDimension" then
												v447 = "Cloudy grey"
											else
												v447 = "Olivine"
											end
											if brickColor ~= new(v447) then
												v446 = 65
												break
											else
												v446 = 374
												break
											end
										end
									end
									if v446 == 374 then
										fn_1324()
										tbl11.SetStatus("CDK", arg160 .. ": leaving through exit")
										cDK.Approach(Exit.CFrame, 1)
										return true
									end
								end
								local NearbyMobResult = cDK.NearbyMob(fn_3065().Position, 1200)
								local attempt2 = dimensionState.Attempt
								if NearbyMobResult then
									if attempt2 then
										attempt2.SawMob = true
										attempt2.EmptyAt = nil
									end
									tbl11.SetStatus("CDK", arg160 .. ": clearing trial enemies")
									fn_724(NearbyMobResult)
									return true
								else
									local clockResult44, setStatus10, v448
									while true do
										fn_1324()
										clockResult44 = os.clock()
										if attempt2 then
											local findFirstChildResult4 = InDimensionResult:FindFirstChild("Torch" .. attempt2.Index)
											if findFirstChildResult4 then
												findFirstChildResult4 = findFirstChildResult4:FindFirstChild("Particles")
												if findFirstChildResult4 then
													findFirstChildResult4 = findFirstChildResult4:FindFirstChild("Main")
												end
											end
											if attempt2.SawMob then
												local emptyAt = attempt2.EmptyAt
												if not emptyAt then
													emptyAt = clockResult44
												end
												attempt2.EmptyAt = emptyAt
												if clockResult44 - attempt2.EmptyAt < 1 then
													tbl11.SetStatus("CDK", arg160 .. ": confirming wave cleared at torch " .. attempt2.Index .. "/3")
													return true
												else
													dimensionState.Done[attempt2.Index] = true
													dimensionState.Index = attempt2.Index + 1
													dimensionState.Attempt = nil
													v446 = 93
													break
												end
											else
												while true do
													if findFirstChildResult4 and findFirstChildResult4.Enabled and 5 <= clockResult44 - attempt2.At then
														dimensionState.Done[attempt2.Index] = true
														dimensionState.Index = attempt2.Index + 1
														v446 = 269
														break
													elseif not (clockResult44 - attempt2.At < 5) then
														v446 = 269
														break
													else
														setStatus10 = tbl11.SetStatus
														v448 = attempt2.Index .. "/3 enemy wave"
														v446 = 137
														break
													end
												end
												if v446 == 269 then
													dimensionState.Attempt = nil
													v446 = 93
													break
												else
													break
												end
											end
										else
											v446 = 93
											break
										end
									end
									local v449
									if v446 == 93 then
										while true do
											while true do
												if dimensionState.Index <= 3 then
													local index3 = dimensionState.Index
													local findFirstChildResult5 = InDimensionResult:FindFirstChild("Torch" .. index3)
													local Particles
													if findFirstChildResult5 then
														Particles = findFirstChildResult5:FindFirstChild("Particles")
														if Particles then
															Particles = Particles:FindFirstChild("Main")
														end
													else
														Particles = findFirstChildResult5
													end
													if dimensionState.Done[index3] or Particles and Particles.Enabled then
														dimensionState.Done[index3] = true
														dimensionState.Index = dimensionState.Index + 1
														continue
													else
														local ProximityPrompt2
														if findFirstChildResult5 then
															ProximityPrompt2 = findFirstChildResult5:FindFirstChildOfClass("ProximityPrompt")
														else
															ProximityPrompt2 = findFirstChildResult5
														end
														if ProximityPrompt2 and ProximityPrompt2.Enabled then
															tbl11.SetStatus("CDK", arg160 .. ": activating torch " .. index3 .. "/3")
															local tbl50 = {Index = index3, At = clockResult44}
															dimensionState.Attempt = tbl50
															if cDK.Prompt(findFirstChildResult5) or dimensionState.Attempt ~= tbl50 then
																return true
															else
																dimensionState.Attempt = nil
																return true
															end
														else
															setStatus10 = tbl11.SetStatus
															v448 = index3 .. "/3 prompt"
															v446 = 137
															break
														end
													end
												elseif Exit and Exit:IsA("BasePart") then
													tbl11.SetStatus("CDK", arg160 .. ": torches 3/3; approaching exit")
													if cDK.Approach(Exit.CFrame, 1) then
														setStatus10 = tbl11.SetStatus
														v449 = arg160 .. ": at exit; waiting to leave dimension"
														v446 = 139
														break
													else
														return true
													end
												else
													setStatus10 = tbl11.SetStatus
													v449 = arg160 .. ": torches 3/3; waiting for Exit replication"
													v446 = 139
													break
												end
											end
											break
										end
									end
									if v446 == 137 then
										while true do
											v449 = arg160 .. ": waiting for torch " .. v448
											v446 = 139
											break
										end
									end
									if v446 == 139 then
										setStatus10("CDK", v449)
										return true
									end
								end
							elseif cDK2.DimensionState and cDK2.DimensionState.Name == arg160 then
								cDK2.DimensionState = nil
								return false
							else
								return false
							end
						end
						cDK.Queen = function()
							if not cDK.Dimension("HeavenlyDimension") then
								local FindLiveResult7 = tbl11.FindLive({"Cake Queen"})
								local flag56 = not FindLiveResult7
								if FindLiveResult7 then
									if cDK2.Request then
										tbl11.Cancel("CDK")
									end
									cDK2.MissingSince = nil
									tbl11.SetStatus("CDK", "Good trial 3: defeating Cake Queen")
									if FindLiveResult7 then
										cDK2.Target = FindLiveResult7
										fn_724(FindLiveResult7)
									else
										fn_2789(flag56.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
									end
								else
									flag56 = tbl11.FindHint({"Cake Queen"})
									if flag56 then
										if cDK2.Request then
											tbl11.Cancel("CDK")
										end
										cDK2.MissingSince = nil
										tbl11.SetStatus("CDK", "Good trial 3: defeating Cake Queen")
										if FindLiveResult7 then
											cDK2.Target = FindLiveResult7
											fn_724(FindLiveResult7)
										else
											fn_2789(flag56.HumanoidRootPart.CFrame * CFrame.new(tbl3.OrderOffset))
										end
									else
										if cDK2.Target and not fn_1595(cDK2.Target) then
											cDK2.Target = nil
											cDK2.DimensionWait = os.clock() + 8
										end
										fn_1324()
										local clockResult45 = os.clock()
										local dimensionWait = cDK2.DimensionWait
										if dimensionWait then
											if clockResult45 < dimensionWait then
												fn_3084()
												tbl11.SetStatus("CDK", "Waiting for Heavenly Dimension teleport")
											elseif cDK.Approach(cDK.Spawn("Cake Queen", cDK.QueenSpawn), 100) then
												tbl11.Hop("CDK", "CakeQueen")
											end
										elseif not (clockResult45 < 0) then
											if cDK.Approach(cDK.Spawn("Cake Queen", cDK.QueenSpawn), 100) then
												tbl11.Hop("CDK", "CakeQueen")
											end
										else
											fn_3084()
											tbl11.SetStatus("CDK", "Waiting for Heavenly Dimension teleport")
										end
									end
								end
							end
							return
						end
						cDK.Haze = function()
							local QuestHaze = localPlayer:FindFirstChild("QuestHaze")
							if QuestHaze then
								local tbl51 = {}
								for key44, value45 in ipairs(QuestHaze:GetChildren()) do
									local v450 = value45
									if v450:IsA("ValueBase") then
										local tonumberResult12 = tonumber(v450.Value)
										if tonumberResult12 and 0 < tonumberResult12 then
											tbl51[#tbl51 + 1] = v450.Name
											continue
										end
										continue
									end
								end
								if #tbl51 ~= 0 then
									local v451 = fn_3065()
									local tbl52 = {Names = tbl51}
									local NearbyMobResult2 = cDK.NearbyMob(v451.Position, math.huge, function(arg161)
										local MatchesResult2 = tbl15.Matches(arg161.Name, tbl52)
										if MatchesResult2 then
											MatchesResult2 = arg161:FindFirstChild("HazeESP") ~= nil
										end
										return MatchesResult2
									end)
									local v452
									if NearbyMobResult2 then
										tbl11.SetStatus("CDK", "Evil trial 2: clearing nearest Haze enemy: " .. NearbyMobResult2.Name)
										v452 = fn_724
										v452(NearbyMobResult2)
									else
										fn_1324()
										local v453, v454, v455 = ipairs(tbl51)
										local v456 = nil
										local v457 = nil
										local v458 = nil
										for key45, value46 in v453, v454, v455 do
											local v459 = value46
											local SpawnResult = cDK.Spawn(v459)
											if SpawnResult then
												local magnitude12 = (v451.Position - SpawnResult.Position).Magnitude
												if magnitude12 and not (v456 and not (magnitude12 < v456)) then
													v456 = magnitude12
													v457 = SpawnResult
													v458 = v459
													continue
												end
												continue
											end
										end
										if v457 then
											tbl11.SetStatus("CDK", "Approaching nearest Haze spawn: " .. v458)
											NearbyMobResult2 = v457 + Vector3.new(0, 18, 0)
											v452 = fn_2789
											v452(NearbyMobResult2)
										else
											fn_3084()
											tbl11.SetStatus("CDK", "Waiting for Haze enemy spawns")
										end
									end
								else
									fn_1324()
									fn_3084()
									cDK2.ProgressAt = -math.huge
								end
							else
								fn_1324()
								fn_3084()
								tbl11.SetStatus("CDK", "Waiting for QuestHaze")
							end
							return
						end
						cDK.Reaper = function(arg162)
							if not cDK.Dimension("HellDimension") then
								local FindLiveResult8 = tbl11.FindLive({"Soul Reaper"})
								if FindLiveResult8 then
									cDK.TakeDamage(FindLiveResult8)
								else
									cDK.ClearDamage()
									fn_1324()
									if fn_972("Hallow Essence") then
										local MapPartResult3 = tbl11.MapPart("Detection", cDK.Summoner.Position)
										local cFrame5
										if MapPartResult3 then
											cFrame5 = MapPartResult3.CFrame
											if not cFrame5 then
												cFrame5 = cDK.Summoner
											end
										else
											cFrame5 = cDK.Summoner
										end
										tbl11.SetStatus("CDK", "Evil trial 3: summoning Soul Reaper with Hallow Essence")
										if cDK.Approach(cFrame5, 3) then
											assert(fn_1027("Hallow Essence"), "Hallow Essence disappeared before summon")
											local firetouchinterest_2 = getgenvResult.firetouchinterest
											if not firetouchinterest_2 then
												firetouchinterest_2 = firetouchinterest
											end
											if MapPartResult3 and type(firetouchinterest_2) == "function" then
												local clockResult46 = os.clock()
												local lastSummon = cDK2.LastSummon
												if not lastSummon then
													lastSummon = -math.huge
												end
												if 2 <= clockResult46 - lastSummon then
													cDK2.LastSummon = os.clock()
													firetouchinterest_2(fn_3065(), MapPartResult3, 0)
													firetouchinterest_2(fn_3065(), MapPartResult3, 1)
												end
											end
										end
									else
										local FindHintResult = tbl11.FindHint({"Soul Reaper"})
										if FindHintResult then
											fn_2789(FindHintResult.HumanoidRootPart.CFrame)
											tbl11.SetStatus("CDK", "Waiting for Soul Reaper replication")
										else
											local clockResult47 = os.clock()
											local bonesAt = cDK2.BonesAt
											if not bonesAt then
												bonesAt = -math.huge
											end
											if 2 <= clockResult47 - bonesAt then
												cDK2.Bones = fn_2713("Bones", "Check")
												cDK2.BonesAt = os.clock()
											end
											local bones = cDK2.Bones
											if fn_3074("CDK") then
												if type(bones) ~= "number" or not (50 <= bones) then
													tbl5.FarmBones(arg162, "Yama", nil, "CDK", "Bones")
												else
													tbl11.SetStatus("CDK", "Rolling Bones for Hallow Essence")
													cDK.Remote("BonesRoll", "Bones", "Buy", 1, 1)
												end
											end
										end
									end
								end
							end
							return
						end
						cDK.FinalReady = function(arg163)
							local flag57 = type(arg163) == "table"
							if flag57 then
								flag57 = type(arg163.Good) == "number"
								if flag57 then
									flag57 = type(arg163.Evil) == "number"
									if flag57 then
										flag57 = arg163.Good >= 3
										if flag57 then
											flag57 = arg163.Evil >= 3
										end
									end
								end
							end
							return flag57
						end
						cDK.FinalPartPosition = function(arg164)
							if arg164 then
								if arg164:IsA("BasePart") then
									return arg164.CFrame
								end
								if arg164:IsA("Model") then
									return arg164:GetPivot()
								end
								return
							end
							return nil
						end
						cDK.FinalDialogue = function(arg165)
							local clockResult48 = os.clock()
							local dialogueUntil = arg165.DialogueUntil
							local clockResult49, nextDialogue, PlayerGui2, Main3, Dialogue, TextFrame, v460, VirtualUser
							if dialogueUntil then
								if not (dialogueUntil < clockResult48) then
									clockResult49 = os.clock()
									nextDialogue = arg165.NextDialogue
									if nextDialogue then
										if not (clockResult49 < nextDialogue) then
											PlayerGui2 = localPlayer:FindFirstChild("PlayerGui")
											if PlayerGui2 then
												Main3 = PlayerGui2:FindFirstChild("Main")
												if Main3 then
													Dialogue = Main3:FindFirstChild("Dialogue")
													if Dialogue and Dialogue.Visible then
														arg165.NextDialogue = os.clock() + 0.5
														TextFrame = Dialogue:FindFirstChild("TextFrame")
														if not TextFrame then
															TextFrame = Dialogue
														end
														v460 = TextFrame.AbsolutePosition + TextFrame.AbsoluteSize / 2
														VirtualUser = game:GetService("VirtualUser")
														VirtualUser:Button1Down(v460)
														VirtualUser:Button1Up(v460)
													end
												end
											end
										end
									elseif not (clockResult49 < 0) then
										PlayerGui2 = localPlayer:FindFirstChild("PlayerGui")
										if PlayerGui2 then
											Main3 = PlayerGui2:FindFirstChild("Main")
											if Main3 then
												Dialogue = Main3:FindFirstChild("Dialogue")
												if Dialogue and Dialogue.Visible then
													arg165.NextDialogue = os.clock() + 0.5
													TextFrame = Dialogue:FindFirstChild("TextFrame")
													if not TextFrame then
														TextFrame = Dialogue
													end
													v460 = TextFrame.AbsolutePosition + TextFrame.AbsoluteSize / 2
													VirtualUser = game:GetService("VirtualUser")
													VirtualUser:Button1Down(v460)
													VirtualUser:Button1Up(v460)
												end
											end
										end
									end
								end
							elseif not (0 < clockResult48) then
								clockResult49 = os.clock()
								nextDialogue = arg165.NextDialogue
								if nextDialogue then
									if not (clockResult49 < nextDialogue) then
										PlayerGui2 = localPlayer:FindFirstChild("PlayerGui")
										if PlayerGui2 then
											Main3 = PlayerGui2:FindFirstChild("Main")
											if Main3 then
												Dialogue = Main3:FindFirstChild("Dialogue")
												if Dialogue and Dialogue.Visible then
													arg165.NextDialogue = os.clock() + 0.5
													TextFrame = Dialogue:FindFirstChild("TextFrame")
													if not TextFrame then
														TextFrame = Dialogue
													end
													v460 = TextFrame.AbsolutePosition + TextFrame.AbsoluteSize / 2
													VirtualUser = game:GetService("VirtualUser")
													VirtualUser:Button1Down(v460)
													VirtualUser:Button1Up(v460)
												end
											end
										end
									end
								elseif not (clockResult49 < 0) then
									PlayerGui2 = localPlayer:FindFirstChild("PlayerGui")
									if PlayerGui2 then
										Main3 = PlayerGui2:FindFirstChild("Main")
										if Main3 then
											Dialogue = Main3:FindFirstChild("Dialogue")
											if Dialogue and Dialogue.Visible then
												arg165.NextDialogue = os.clock() + 0.5
												TextFrame = Dialogue:FindFirstChild("TextFrame")
												if not TextFrame then
													TextFrame = Dialogue
												end
												v460 = TextFrame.AbsolutePosition + TextFrame.AbsoluteSize / 2
												VirtualUser = game:GetService("VirtualUser")
												VirtualUser:Button1Down(v460)
												VirtualUser:Button1Up(v460)
											end
										end
									end
								end
							end
							return
						end
						cDK.Final = function(arg166, arg167)
							if fn_3074("CDK") then
								if not arg166.Owned["Cursed Dual Katana"] then
									local character20 = localPlayer.Character
									local v461 = fn_3065()
									local Humanoid11
									if character20 then
										Humanoid11 = character20:FindFirstChildOfClass("Humanoid")
									else
										Humanoid11 = character20
									end
									if not v461 or not Humanoid11 or Humanoid11.Health <= 0 then
										return
									else
										if not arg167 then
											arg167 = cDK.Progress()
										end
										if fn_3074("CDK") and cDK.FinalReady(arg167) then
											local final = cDK2.Final
											if not (final and final.JobId == game.JobId and not (final.Character ~= character20 or final.Epoch ~= cDK2.Epoch)) then
												fn_1324()
												fn_3084()
												final = {
													JobId = game.JobId,
													Character = character20,
													Epoch = cDK2.Epoch,
													Stage = "Scrolls",
												}
												cDK2.Final = final
											end
											local v462 = final
											local function fn_2986()
												local flag58 = fn_3074("CDK")
												if flag58 then
													flag58 = cDK2.Final == v462
													if flag58 then
														flag58 = cDK2.Epoch == v462.Epoch
														if flag58 then
															flag58 = localPlayer.Character == character20
															if flag58 then
																flag58 = fn_3065() == v461
																if flag58 then
																	flag58 = Humanoid11.Health > 0
																end
															end
														end
													end
												end
												return flag58
											end
											cDK.FinalDialogue(v462)
											local v463 = cDK.AvailableSwords()[1]
											if not v463 then
												v463 = "Tushita"
											end
											if tbl5.EnsureSword(arg166, v463) and fn_2986() then
												local FindLiveResult9 = tbl11.FindLive({"Cursed Skeleton Boss"})
												if FindLiveResult9 then
													v462.Stage = "Fight"
													v462.Target = FindLiveResult9
													v462.BossSeen = true
													v462.MissingBossSince = nil
													tbl11.SetStatus("CDK", "Final: fighting Cursed Skeleton Boss with " .. v463)
													fn_724(FindLiveResult9)
													return
												else
													fn_1324()
													local target4 = v462.Target
													if target4 then
														target4 = v462.Target:FindFirstChildOfClass("Humanoid")
													end
													if v462.BossSeen and target4 and target4.Health <= 0 then
														v462.Target = nil
														v462.BossSeen = nil
														local v464 = os.clock() + 5
														v462.Stage = "Reward"
														v462.RewardUntil = v464
														tbl5.ReadAt = -math.huge
													end
													if v462.BossSeen then
														local missingBossSince = v462.MissingBossSince
														if not missingBossSince then
															missingBossSince = os.clock()
														end
														v462.MissingBossSince = missingBossSince
														if os.clock() - v462.MissingBossSince < 10 then
															fn_3084()
															tbl11.SetStatus("CDK", "Final: waiting for boss replication / reward confirmation")
															return
														else
															v462.Target = nil
															v462.BossSeen = nil
															v462.Stage = "Approach"
														end
													end
													local v465
													while true do
														if v462.Stage ~= "Reward" then
															v465 = 149
															break
														else
															fn_3084()
															tbl11.SetStatus("CDK", "Final: checking inventory for Cursed Dual Katana")
															if os.clock() < v462.RewardUntil then
																return
															else
																local SnapshotResult8 = tbl5.Snapshot(true)
																if fn_2986() then
																	if SnapshotResult8.Owned["Cursed Dual Katana"] then
																		v465 = 180
																		break
																	else
																		local v466 = os.clock() + 3
																		v462.Stage = "Approach"
																		v462.NextStart = v466
																		v465 = 149
																		break
																	end
																else
																	return
																end
															end
														end
													end
													if v465 == 149 then
														local MapResult3 = cDK.Map("Cursed")
														local FindLiveResult10, spawn2
														if MapResult3 then
															while true do
																v465 = 251
																for key46, value47 in ipairs({"Good", "Evil"}) do
																	local v467 = value47
																	local findFirstChild3 = MapResult3.FindFirstChild
																	local v468
																	if v467 == "Good" then
																		v468 = "Pedestal1"
																	else
																		v468 = "Pedestal2"
																	end
																	local v469 = findFirstChild3(MapResult3, v468, true)
																	local ProximityPrompt3
																	if v469 then
																		ProximityPrompt3 = v469:FindFirstChildOfClass("ProximityPrompt")
																	else
																		ProximityPrompt3 = v469
																	end
																	if arg167[v467] ~= 3 and not (ProximityPrompt3 and ProximityPrompt3.Enabled) then
																		continue
																	else
																		v462.Stage = "Scrolls"
																		local setStatus11 = tbl11.SetStatus
																		local v470
																		if v467 ~= "Good" then
																			v470 = "Yama"
																		else
																			v470 = "Tushita"
																		end
																		setStatus11("CDK", "Final: claiming last " .. v470 .. " fragment at scroll pedestal")
																		local approach2 = cDK.Approach
																		local FinalPartPositionResult = cDK.FinalPartPosition(v469)
																		if not FinalPartPositionResult then
																			FinalPartPositionResult = cDK.Room
																		end
																		if approach2(FinalPartPositionResult, 6) then
																			local clockResult50 = os.clock()
																			local nextScroll = v462.NextScroll
																			if nextScroll then
																				if clockResult50 < nextScroll then
																					return
																				end
																			else
																				if clockResult50 < 0 then
																					return
																				end
																			end
																			v462.NextScroll = os.clock() + 2
																			local ProgressResult2 = cDK.Progress(true, v467)
																			if fn_2986() then
																				local flag59 = ProgressResult2[v467] == 3
																				if not flag59 then
																					if ProximityPrompt3 then
																						flag59 = ProximityPrompt3.Parent
																						if flag59 then
																							flag59 = ProximityPrompt3.Enabled
																						end
																					else
																						return
																					end
																				end
																				if flag59 and cDK.Prompt(v469) then
																					v465 = 409
																					break
																				else
																					return
																				end
																			else
																				return
																			end
																		else
																			return
																		end
																	end
																end
																break
															end
															if v465 == 251 then
																while true do
																	while true do
																		FindLiveResult10 = tbl11.FindLive({"Cursed Skeleton"})
																		if FindLiveResult10 then
																			local HumanoidRootPart3 = FindLiveResult10:FindFirstChild("HumanoidRootPart")
																			if HumanoidRootPart3 and (HumanoidRootPart3.Position - cDK.BossRoom.Position).Magnitude <= 200 then
																				tbl11.SetStatus("CDK", "Final: clearing Cursed Skeletons in the boss chamber")
																				spawn2 = fn_724
																				v465 = 234
																				break
																			else
																				v465 = 265
																				break
																			end
																		else
																			v465 = 265
																			break
																		end
																	end
																	if v465 == 265 then
																		local Pedestal3 = MapResult3:FindFirstChild("Pedestal3", true)
																		local FinalPartPositionResult2 = cDK.FinalPartPosition(Pedestal3)
																		if not (v462.Stage ~= "Scrolls") then
																			v462.Stage = "Approach"
																		end
																		while true do
																			if v462.Stage ~= "Approach" then
																				v465 = 287
																				break
																			else
																				tbl11.SetStatus("CDK", "Final: approaching Alucard Gem pedestal")
																				local approach3 = cDK.Approach
																				if not FinalPartPositionResult2 then
																					FinalPartPositionResult2 = cDK.Room
																				end
																				if approach3(FinalPartPositionResult2, 6) then
																					if Pedestal3 then
																						local clockResult51 = os.clock()
																						local nextStart = v462.NextStart
																						if nextStart then
																							if clockResult51 < nextStart then
																								return
																							end
																						else
																							if clockResult51 < 0 then
																								return
																							end
																						end
																						local ProximityPrompt4 = Pedestal3:FindFirstChildOfClass("ProximityPrompt")
																						if ProximityPrompt4 and ProximityPrompt4.Enabled then
																							tbl11.SetStatus("CDK", "Final: combining six fragments at Alucard Gem pedestal")
																							local clockResult52 = os.clock()
																							local nextMerge = v462.NextMerge
																							if nextMerge then
																								if not (nextMerge <= clockResult52) then
																									return
																								end
																							elseif not (0 <= clockResult52) then
																								return
																							end
																							if cDK.Prompt(Pedestal3) then
																								v462.NextMerge = os.clock() + 2
																								v465 = 409
																								break
																							else
																								return
																							end
																						else
																							local RemoteResult3 = cDK.Remote("BossTrial", "CDKQuest", "StartTrial", "Boss")
																							if fn_2986() then
																								v462.NextStart = os.clock() + 8
																								if RemoteResult3 ~= false then
																									local clockResult53 = os.clock()
																									v462.Stage = "WaitDoor"
																									v462.StartedAt = clockResult53
																									v462.DialogueUntil = os.clock() + 5
																									v465 = 287
																									break
																								else
																									tbl11.SetStatus("CDK", "Final: boss trial rejected; rechecking scroll rewards")
																									v465 = 357
																									break
																								end
																							else
																								return
																							end
																						end
																					else
																						tbl11.SetStatus("CDK", "Final: waiting for Pedestal3 replication")
																						return
																					end
																				else
																					return
																				end
																			end
																		end
																		if v465 == 287 then
																			local PlacedGem = MapResult3:FindFirstChild("PlacedGem", true)
																			local isAResult13
																			if PlacedGem then
																				isAResult13 = PlacedGem:IsA("BasePart")
																				if isAResult13 then
																					isAResult13 = PlacedGem.Transparency < 0.05
																				end
																				if PlacedGem:IsA("Model") then
																					for key47, value48 in ipairs(PlacedGem:GetDescendants()) do
																						local v471 = value48
																						if v471:IsA("BasePart") and v471.Transparency < 0.05 then
																							isAResult13 = true
																							break
																						else
																							continue
																						end
																					end
																				end
																			else
																				isAResult13 = PlacedGem
																			end
																			if v462.Stage ~= "WaitDoor" then
																				tbl11.SetStatus("CDK", "Final: entering chamber / waiting for Cursed Skeleton Boss")
																				if cDK.Approach(cDK.BossRoom, 5) then
																					if v462.Stage == "Enter" then
																						local v472 = os.clock() + 20
																						v462.Stage = "WaitBoss"
																						v462.SpawnUntil = v472
																					end
																					local clockResult54 = os.clock()
																					local spawnUntil = v462.SpawnUntil
																					if spawnUntil then
																						if not (spawnUntil <= clockResult54) then
																							return
																						end
																					elseif not (0 <= clockResult54) then
																						return
																					end
																					local v473 = os.clock() + 3
																					v462.Stage = "Approach"
																					v462.NextStart = v473
																					return
																				else
																					return
																				end
																			else
																				tbl11.SetStatus("CDK", "Final: waiting for Alucard Gem / chamber opening")
																				fn_3084()
																				if isAResult13 then
																					v462.Stage = "Enter"
																					return
																				elseif not (v462.NextStart <= os.clock()) then
																					return
																				else
																					v462.Stage = "Approach"
																					return
																				end
																			end
																		else
																			break
																		end
																	else
																		break
																	end
																end
															end
															if v465 == 409 then
																while true do
																	v462.DialogueUntil = os.clock() + 5
																	v465 = 357
																	break
																end
															end
															if v465 == 357 then
																cDK2.ProgressAt = -math.huge
																return
															end
														else
															tbl11.SetStatus("CDK", "Final: loading cursed room behind the mansion")
															if cDK.Approach(cDK.Room, 8) then
																local clockResult55 = os.clock()
																local nextStream = v462.NextStream
																if nextStream then
																	if not (nextStream <= clockResult55) then
																		return
																	end
																elseif not (0 <= clockResult55) then
																	return
																end
																v462.NextStream = os.clock() + 8
																spawn2 = task.spawn
																FindLiveResult10 = function()
																	pcall(function()
																		localPlayer:RequestStreamAroundAsync(cDK.Room.Position, 5)
																		return
																	end)
																	return
																end
															else
																return
															end
														end
														spawn2(FindLiveResult10)
														return
													end
												end
											else
												return
											end
										else
											return
										end
									end
								end
								tbl11.Complete("CDK")
								return
							else
								return
							end
						end
						cDK.HopNeeded = function(arg168)
							local ProgressResult3 = cDK.Progress(true)
							if cDK.InDimension("HellDimension") or cDK.InDimension("HeavenlyDimension") then
								return false
							end
							if arg168 ~= "CastleRaid" then
								local flag60 = arg168 == "CakeQueen"
								if flag60 then
									flag60 = ProgressResult3.Good == -5
									if flag60 then
										local FindLiveResult11 = tbl11.FindLive({"Cake Queen"})
										flag60 = not FindLiveResult11
										if not FindLiveResult11 then
											flag60 = not tbl11.FindHint({"Cake Queen"})
										end
									end
								end
								return flag60
							end
							local flag61 = ProgressResult3.Good == -4
							if flag61 then
								local CastleMobResult3 = cDK.CastleMob()
								flag61 = not CastleMobResult3
								if not CastleMobResult3 then
									flag61 = not cDK.CastleMob(true)
								end
							end
							return flag61
						end
						cDK.Step = function(arg169)
							local v474, v475 = cDK.Plan(arg169, cDK2.Training, cDK.AvailableSwords())
							if v474 ~= "Complete" then
								if v474 ~= "Missing" then
									if v474 ~= "Mastery" then
										cDK2.Training = nil
										if localPlayer.Data.Level.Value < 2200 then
											tbl11.SetStatus("CDK", "CDK trials require level 2200 or higher")
										elseif cDK.OpenRoom(arg169) then
											local ProgressResult4 = cDK.Progress()
											if fn_3074("CDK") then
												local v476 = tostring(ProgressResult4.Good) .. ":" .. tostring(ProgressResult4.Evil)
												if cDK2.Phase ~= v476 then
													if cDK2.Request then
														tbl11.Cancel("CDK")
													end
													cDK.ClearDamage()
													cDK2.Phase = v476
													cDK2.MissingSince = nil
													cDK2.Target = nil
													cDK2.DimensionWait = nil
													cDK2.RaidWait = nil
												end
												if cDK.FinalReady(ProgressResult4) then
													cDK.ClearDamage()
													cDK.Final(arg169, ProgressResult4)
												else
													local v477
													if ProgressResult4.Good ~= -2 and ProgressResult4.Good < 4 then
														v477 = "Good"
													else
														v477 = "Evil"
													end
													local ensureSword = tbl5.EnsureSword
													local v478
													if v477 ~= "Good" then
														v478 = "Yama"
													else
														v478 = "Tushita"
													end
													if ensureSword(arg169, v478) then
														local v479 = ProgressResult4[v477]
														if -2 <= v479 then
															cDK.ClearDamage()
															cDK.BeginTrial(v477)
														else
															local haze
															if v477 ~= "Good" then
																if v479 ~= -3 then
																	if v479 ~= -4 then
																		if not (v479 ~= -5) then
																			cDK.Reaper(arg169)
																		end
																	else
																		cDK.ClearDamage()
																		haze = cDK.Haze
																		haze()
																	end
																else
																	local FindLiveResult12 = tbl11.FindLive({"Marine Commodore"})
																	tbl11.SetStatus("CDK", "Evil trial 1: Pain and Suffering")
																	cDK.TakeDamage(FindLiveResult12, cDK.Spawn("Marine Commodore", cDK.PainSpawn))
																end
															else
																cDK.ClearDamage()
																if v479 ~= -3 then
																	if v479 ~= -4 then
																		if not (v479 ~= -5) then
																			haze = cDK.Queen
																			haze()
																		end
																	else
																		haze = cDK.CastleRaid
																		haze()
																	end
																else
																	haze = cDK.Boats
																	haze()
																end
															end
														end
													end
												end
											end
										end
									else
										cDK2.Training = v475
										tbl5.FarmBones(arg169, v475, nil, "CDK")
									end
								else
									fn_1324()
									fn_3084()
									tbl11.SetStatus("CDK", "Requires " .. v475 .. "; obtain both Yama and Tushita first")
									fn_1504("Auto Cursed Dual Katana requires Yama and Tushita.", "cdk-missing", 5)
								end
							else
								tbl11.Complete("CDK")
							end
							return
						end
						tbl6.SetStatus = function(arg170)
							if tbl6.Status ~= arg170 then
								tbl6.Status = arg170
								print("[Teddy Hub][Haki] " .. arg170)
							end
							return
						end
						tbl6.Canonical = function(arg171)
							if not (type(arg171) ~= "string") then
								local matchResult6 = arg171:gsub("^[Hh][Aa][Kk][Ii]%s*:%s*", ""):match("^%s*(.-)%s*$")
								for key48, value49 in ipairs(tbl6.Names) do
									local v480 = value49
									if matchResult6:lower() ~= v480:lower() then
										continue
									end
									return v480
								end
							end
							return
						end
						tbl6.Read = function(arg172)
							local getItemsResult2, tbl53, key49, value50, v481, matchResult7, v482, unwrap3, index4, display2, CanonicalResult8, clockResult56
							if not (arg172 or not tbl6.Owned) then
								local clockResult57 = os.clock()
								local readAt2 = tbl6.ReadAt
								if not readAt2 then
									readAt2 = 0
								end
								if not (clockResult57 - readAt2 < 1) then
									if not v311 then
										v311 = require(ReplicatedStorage:WaitForChild("ItemReplicationService"))
										v312 = require(ReplicatedStorage:WaitForChild("ItemConfig"))
									end
									getItemsResult2 = v311:GetItems(v311.KEYS.IS_OWNED)
									assert(type(getItemsResult2) == "table", "Aura ownership inventory is unavailable")
									tbl53 = {}
									for it21, it22 in pairs(getItemsResult2) do
										key49 = it21
										value50 = it22
										v481 = value50
										if v481.Value ~= true then
											continue
										end
										matchResult7 = v312.match(v481.ItemId)
										if type(matchResult7.asNullable) ~= "function" then
											if not (type(matchResult7.unwrap) ~= "function") then
												v482 = matchResult7
												unwrap3 = matchResult7.unwrap
												matchResult7 = unwrap3(v482)
											end
										else
											v482 = matchResult7
											unwrap3 = matchResult7.asNullable
											matchResult7 = unwrap3(v482)
										end
										if type(matchResult7) ~= "table" then
											continue
										end
										index4 = matchResult7.Index
										if not index4 then
											index4 = {}
										end
										display2 = matchResult7.Display
										if not display2 then
											display2 = {}
										end
										if index4.IdType ~= "Skin" or not (matchResult7.Skin and matchResult7.Skin.Type == "Aura") then
											continue
										end
										CanonicalResult8 = tbl6.Canonical(index4.StorageKey)
										if not CanonicalResult8 then
											CanonicalResult8 = tbl6.Canonical(display2.Name)
											if CanonicalResult8 then
												tbl53[CanonicalResult8] = true
												continue
											end
											continue
										end
										tbl53[CanonicalResult8] = true
									end
									clockResult56 = os.clock()
									tbl6.Owned = tbl53
									tbl6.ReadAt = clockResult56
									return tbl53
								end
								return tbl6.Owned
							end
							if not v311 then
								v311 = require(ReplicatedStorage:WaitForChild("ItemReplicationService"))
								v312 = require(ReplicatedStorage:WaitForChild("ItemConfig"))
							end
							getItemsResult2 = v311:GetItems(v311.KEYS.IS_OWNED)
							assert(type(getItemsResult2) == "table", "Aura ownership inventory is unavailable")
							tbl53 = {}
							for it23, it24 in pairs(getItemsResult2) do
								key49 = it23
								value50 = it24
								v481 = value50
								if v481.Value ~= true then
									continue
								end
								matchResult7 = v312.match(v481.ItemId)
								if type(matchResult7.asNullable) ~= "function" then
									if not (type(matchResult7.unwrap) ~= "function") then
										v482 = matchResult7
										unwrap3 = matchResult7.unwrap
										matchResult7 = unwrap3(v482)
									end
								else
									v482 = matchResult7
									unwrap3 = matchResult7.asNullable
									matchResult7 = unwrap3(v482)
								end
								if type(matchResult7) ~= "table" then
									continue
								end
								index4 = matchResult7.Index
								if not index4 then
									index4 = {}
								end
								display2 = matchResult7.Display
								if not display2 then
									display2 = {}
								end
								if index4.IdType ~= "Skin" or not (matchResult7.Skin and matchResult7.Skin.Type == "Aura") then
									continue
								end
								CanonicalResult8 = tbl6.Canonical(index4.StorageKey)
								if not CanonicalResult8 then
									CanonicalResult8 = tbl6.Canonical(display2.Name)
									if CanonicalResult8 then
										tbl53[CanonicalResult8] = true
										continue
									end
									continue
								end
								tbl53[CanonicalResult8] = true
							end
							clockResult56 = os.clock()
							tbl6.Owned = tbl53
							tbl6.ReadAt = clockResult56
							return tbl53
						end
						tbl6.ReadCrafting = function(arg173)
							local juiceRemote, invokeServerResult2, flag62, clockResult58
							if not (arg173 or not tbl6.Crafting) then
								local clockResult59 = os.clock()
								local craftingAt = tbl6.CraftingAt
								if not craftingAt then
									craftingAt = 0
								end
								if not (clockResult59 - craftingAt < 5) then
									juiceRemote = tbl6.JuiceRemote
									if not juiceRemote then
										juiceRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("JuiceNetworkRF")
									end
									tbl6.JuiceRemote = juiceRemote
									invokeServerResult2 = tbl6.JuiceRemote:InvokeServer({Context = "GetRecipesAndMaterials"})
									flag62 = type(invokeServerResult2) == "table"
									if flag62 then
										flag62 = type(invokeServerResult2.Recipes) == "table"
										if flag62 then
											flag62 = type(invokeServerResult2.Materials) == "table"
										end
									end
									assert(flag62, "Aura recipe/material inventory is unavailable")
									clockResult58 = os.clock()
									tbl6.Crafting = invokeServerResult2
									tbl6.CraftingAt = clockResult58
									return invokeServerResult2
								end
								return tbl6.Crafting
							end
							juiceRemote = tbl6.JuiceRemote
							if not juiceRemote then
								juiceRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("JuiceNetworkRF")
							end
							tbl6.JuiceRemote = juiceRemote
							invokeServerResult2 = tbl6.JuiceRemote:InvokeServer({Context = "GetRecipesAndMaterials"})
							flag62 = type(invokeServerResult2) == "table"
							if flag62 then
								flag62 = type(invokeServerResult2.Recipes) == "table"
								if flag62 then
									flag62 = type(invokeServerResult2.Materials) == "table"
								end
							end
							assert(flag62, "Aura recipe/material inventory is unavailable")
							clockResult58 = os.clock()
							tbl6.Crafting = invokeServerResult2
							tbl6.CraftingAt = clockResult58
							return invokeServerResult2
						end
						tbl6.Acquired = function(arg174)
							local ReadResult = tbl6.Read(arg174)
							local ReadCraftingResult = tbl6.ReadCrafting(arg174)
							local tbl54 = {}
							for key50, value51 in ipairs(tbl6.Names) do
								local v483 = value51
								local flag63 = ReadResult[v483]
								if not flag63 then
									flag63 = ReadCraftingResult.Recipes[v483] == true
								end
								tbl54[v483] = flag63
							end
							return tbl54
						end
						tbl6.NeedBerry = function(arg175, arg176)
							for key51, value52 in pairs((require(ReplicatedStorage.Definitions.Skin.Recipe).match(arg175, "Skin")):unwrap().Ingredients) do
								local v484 = value52
								local storageKey = v312.match(key51):unwrap().Index.StorageKey
								local tonumberResult13 = tonumber(arg176.Materials[storageKey])
								if tonumberResult13 then
									if not (tonumberResult13 < v484) then
										continue
									end
									return storageKey, v484, tonumberResult13
								end
								if not (0 < v484) then
									continue
								end
								return storageKey, v484, 0
							end
							return
						end
						tbl6.SelectColor = function(arg177, arg178)
							local CanonicalResult9 = tbl6.Canonical(tbl6.Target)
							if not (CanonicalResult9 and not arg177[CanonicalResult9] and arg178.Recipes[CanonicalResult9] == true) then
								local tbl55 = {}
								for key52, value53 in ipairs(tbl6.Names) do
									local v485 = value53
									if arg177[v485] or arg178.Recipes[v485] ~= true then
										continue
									end
									tbl55[#tbl55 + 1] = v485
								end
								tbl6.Cancel()
								fn_3039()
								local v486
								if 0 < #tbl55 then
									v486 = tbl55[math.random(#tbl55)]
									if not v486 then
										v486 = nil
									end
								else
									v486 = nil
								end
								tbl6.Target = v486
								getgenvResult.__TeddyHubHakiTarget = tbl6.Target
								tbl6.BerryTarget = nil
								tbl6.EmptySince = nil
								tbl6.NextHop = nil
								CanonicalResult9 = tbl6.Target
							end
							return CanonicalResult9
						end
						tbl6.FindCraftNPC = function()
							local v487 = fn_3065()
							local NPCs2 = workspace:FindFirstChild("NPCs")
							if v487 and NPCs2 then
								local v488, v489, v490 = ipairs(NPCs2:GetChildren())
								local v491 = nil
								local v492 = nil
								for key53, value54 in v488, v489, v490 do
									local v493 = value54
									if v493.Name ~= "Barista" or not (v493:IsA("Model") and v493:GetAttribute("NPCLoaded") == true) then
										continue
									end
									local HumanoidRootPart4 = v493:FindFirstChild("HumanoidRootPart")
									local magnitude13
									if not HumanoidRootPart4 then
										HumanoidRootPart4 = v493.PrimaryPart
										if HumanoidRootPart4 then
											magnitude13 = (v487.Position - HumanoidRootPart4.Position).Magnitude
											if v491 and not (magnitude13 < v491) then
												continue
											end
											v491 = magnitude13
											v492 = v493
											continue
										end
										continue
									end
									magnitude13 = (v487.Position - HumanoidRootPart4.Position).Magnitude
									if v491 and not (magnitude13 < v491) then
										continue
									end
									v491 = magnitude13
									v492 = v493
								end
								return v492
							end
							return
						end
						tbl6.ApproachCrafter = function()
							local v494 = fn_3065()
							local FindCraftNPCResult = tbl6.FindCraftNPC()
							if v494 then
								local v495
								if FindCraftNPCResult then
									local HumanoidRootPart5 = FindCraftNPCResult:FindFirstChild("HumanoidRootPart")
									if not HumanoidRootPart5 then
										HumanoidRootPart5 = FindCraftNPCResult.PrimaryPart
									end
									if not ((v494.Position - HumanoidRootPart5.Position).Magnitude < 15) then
										tbl6.SetStatus("Approaching Barista to craft " .. tbl6.Target)
										v495 = HumanoidRootPart5.CFrame * CFrame.new(0, 0, 5)
										fn_2789(v495)
										return false
									end
									return true
								else
									local v496, v497, v498 = ipairs(CollectionService:GetTagged("JuiceBar"))
									local v499 = nil
									local cFrame6 = nil
									for key54, value55 in v496, v497, v498 do
										local StandPart = value55:FindFirstChild("StandPart")
										if StandPart and StandPart:IsA("BasePart") then
											local magnitude14 = (v494.Position - StandPart.Position).Magnitude
											if v499 and not (magnitude14 < v499) then
												continue
											end
											cFrame6 = StandPart.CFrame
											v499 = magnitude14
											continue
										end
									end
									local setStatus12 = tbl6.SetStatus
									local v500
									if cFrame6 then
										v500 = "Approaching JuiceBar / waiting for Barista: " .. tbl6.Target
									else
										v500 = "Waiting for Barista / JuiceBar to load"
									end
									setStatus12(v500)
									if cFrame6 then
										v495 = cFrame6 + Vector3.new(0, 3, 0)
										fn_2789(v495)
									end
									return false
								end
								fn_2789(v495)
							end
							return false
						end
						tbl6.Craft = function(arg179, arg180)
							local SelectColorResult = tbl6.SelectColor(arg179, arg180)
							if SelectColorResult and not tbl6.NeedBerry(SelectColorResult, arg180) then
								tbl6.Cancel()
								tbl6.BerryTarget = nil
								local clockResult60 = os.clock()
								local nextCraft = tbl6.NextCraft
								local ReadCraftingResult2, v501, FindCraftNPCResult2, HumanoidRootPart6, character21, invokeServerResult3
								if nextCraft then
									if not (clockResult60 < nextCraft) then
										if fn_3074("Haki") and tbl6.ApproachCrafter() then
											fn_3084()
											ReadCraftingResult2 = tbl6.ReadCrafting(true)
											if fn_3074("Haki") and not tbl6.Read(true)[SelectColorResult] and not tbl6.NeedBerry(SelectColorResult, ReadCraftingResult2) then
												v501 = fn_3065()
												FindCraftNPCResult2 = tbl6.FindCraftNPC()
												if FindCraftNPCResult2 then
													HumanoidRootPart6 = FindCraftNPCResult2:FindFirstChild("HumanoidRootPart")
													if HumanoidRootPart6 then
														FindCraftNPCResult2 = HumanoidRootPart6
													else
														FindCraftNPCResult2 = FindCraftNPCResult2.PrimaryPart
													end
												end
												character21 = localPlayer.Character
												if character21 then
													character21 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
													if v501 then
														if FindCraftNPCResult2 and character21 and (not (character21.Health <= 0) and not (15 <= (v501.Position - FindCraftNPCResult2.Position).Magnitude)) then
															tbl6.NextCraft = os.clock() + 15
															tbl6.SetStatus("Crafting legendary Haki: " .. SelectColorResult)
															invokeServerResult3 = tbl6.JuiceRemote:InvokeServer({Context = "Craft", StorageName = SelectColorResult})
															print("[Teddy Hub][Haki] Craft response: " .. tostring(invokeServerResult3))
															tbl6.ReadAt = -math.huge
															tbl6.CraftingAt = -math.huge
															if invokeServerResult3 then
																tbl6.ConfirmUntil = os.clock() + 35
																return true
															end
															tbl6.SetStatus("Craft rejected: " .. SelectColorResult .. "; retrying in 15 seconds")
															return true
														end
														return true
													end
													return true
												else
													if v501 then
														if FindCraftNPCResult2 and character21 and (not (character21.Health <= 0) and not (15 <= (v501.Position - FindCraftNPCResult2.Position).Magnitude)) then
															tbl6.NextCraft = os.clock() + 15
															tbl6.SetStatus("Crafting legendary Haki: " .. SelectColorResult)
															invokeServerResult3 = tbl6.JuiceRemote:InvokeServer({Context = "Craft", StorageName = SelectColorResult})
															print("[Teddy Hub][Haki] Craft response: " .. tostring(invokeServerResult3))
															tbl6.ReadAt = -math.huge
															tbl6.CraftingAt = -math.huge
															if invokeServerResult3 then
																tbl6.ConfirmUntil = os.clock() + 35
																return true
															end
															tbl6.SetStatus("Craft rejected: " .. SelectColorResult .. "; retrying in 15 seconds")
															return true
														end
														return true
													end
													return true
												end
												if FindCraftNPCResult2 and character21 and (not (character21.Health <= 0) and not (15 <= (v501.Position - FindCraftNPCResult2.Position).Magnitude)) then
													tbl6.NextCraft = os.clock() + 15
													tbl6.SetStatus("Crafting legendary Haki: " .. SelectColorResult)
													invokeServerResult3 = tbl6.JuiceRemote:InvokeServer({Context = "Craft", StorageName = SelectColorResult})
													print("[Teddy Hub][Haki] Craft response: " .. tostring(invokeServerResult3))
													tbl6.ReadAt = -math.huge
													tbl6.CraftingAt = -math.huge
													if invokeServerResult3 then
														tbl6.ConfirmUntil = os.clock() + 35
														return true
													end
													tbl6.SetStatus("Craft rejected: " .. SelectColorResult .. "; retrying in 15 seconds")
													return true
												end
												return true
											end
											return true
										end
										return true
									end
								elseif not (clockResult60 < 0) then
									if fn_3074("Haki") and tbl6.ApproachCrafter() then
										fn_3084()
										ReadCraftingResult2 = tbl6.ReadCrafting(true)
										if fn_3074("Haki") and not tbl6.Read(true)[SelectColorResult] and not tbl6.NeedBerry(SelectColorResult, ReadCraftingResult2) then
											v501 = fn_3065()
											FindCraftNPCResult2 = tbl6.FindCraftNPC()
											if FindCraftNPCResult2 then
												HumanoidRootPart6 = FindCraftNPCResult2:FindFirstChild("HumanoidRootPart")
												if HumanoidRootPart6 then
													FindCraftNPCResult2 = HumanoidRootPart6
												else
													FindCraftNPCResult2 = FindCraftNPCResult2.PrimaryPart
												end
											end
											character21 = localPlayer.Character
											if character21 then
												character21 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
												if v501 then
													if FindCraftNPCResult2 and character21 and (not (character21.Health <= 0) and not (15 <= (v501.Position - FindCraftNPCResult2.Position).Magnitude)) then
														tbl6.NextCraft = os.clock() + 15
														tbl6.SetStatus("Crafting legendary Haki: " .. SelectColorResult)
														invokeServerResult3 = tbl6.JuiceRemote:InvokeServer({Context = "Craft", StorageName = SelectColorResult})
														print("[Teddy Hub][Haki] Craft response: " .. tostring(invokeServerResult3))
														tbl6.ReadAt = -math.huge
														tbl6.CraftingAt = -math.huge
														if invokeServerResult3 then
															tbl6.ConfirmUntil = os.clock() + 35
															return true
														end
														tbl6.SetStatus("Craft rejected: " .. SelectColorResult .. "; retrying in 15 seconds")
														return true
													end
													return true
												end
												return true
											else
												if v501 then
													if FindCraftNPCResult2 and character21 and (not (character21.Health <= 0) and not (15 <= (v501.Position - FindCraftNPCResult2.Position).Magnitude)) then
														tbl6.NextCraft = os.clock() + 15
														tbl6.SetStatus("Crafting legendary Haki: " .. SelectColorResult)
														invokeServerResult3 = tbl6.JuiceRemote:InvokeServer({Context = "Craft", StorageName = SelectColorResult})
														print("[Teddy Hub][Haki] Craft response: " .. tostring(invokeServerResult3))
														tbl6.ReadAt = -math.huge
														tbl6.CraftingAt = -math.huge
														if invokeServerResult3 then
															tbl6.ConfirmUntil = os.clock() + 35
															return true
														end
														tbl6.SetStatus("Craft rejected: " .. SelectColorResult .. "; retrying in 15 seconds")
														return true
													end
													return true
												end
												return true
											end
											if FindCraftNPCResult2 and character21 and (not (character21.Health <= 0) and not (15 <= (v501.Position - FindCraftNPCResult2.Position).Magnitude)) then
												tbl6.NextCraft = os.clock() + 15
												tbl6.SetStatus("Crafting legendary Haki: " .. SelectColorResult)
												invokeServerResult3 = tbl6.JuiceRemote:InvokeServer({Context = "Craft", StorageName = SelectColorResult})
												print("[Teddy Hub][Haki] Craft response: " .. tostring(invokeServerResult3))
												tbl6.ReadAt = -math.huge
												tbl6.CraftingAt = -math.huge
												if invokeServerResult3 then
													tbl6.ConfirmUntil = os.clock() + 35
													return true
												end
												tbl6.SetStatus("Craft rejected: " .. SelectColorResult .. "; retrying in 15 seconds")
												return true
											end
											return true
										end
										return true
									end
									return true
								end
								return true
							end
							return false
						end
						tbl6.BerryPosition = function(arg181, arg182, arg183)
							if arg181 then
								local parent4 = arg181.Parent
								if parent4 and arg181:GetAttribute(arg182) == arg183 then
									local CFrame_ = parent4:GetAttribute("CFrame")
									local getAttributeResult = parent4:GetAttribute(arg182)
									if typeof(CFrame_) ~= "CFrame" or typeof(getAttributeResult) ~= "CFrame" then
										return
									end
									return CFrame_:ToWorldSpace(getAttributeResult)
								end
							end
							return
						end
						tbl6.FindBerry = function(arg184)
							local v502 = fn_3065()
							if v502 then
								local v503, v504, v505 = ipairs(CollectionService:GetTagged("BerryBush"))
								local v506 = nil
								local tbl56 = nil
								for key55, value56 in v503, v504, v505 do
									local v507 = value56
									for key56, value57 in pairs(v507:GetAttributes()) do
										local v508 = key56
										if value57 ~= arg184 or not v508:match("^_BerryCFrame%d+$") then
											continue
										end
										local v509 = tbl6.BerryIgnored[v507]
										local BerryPositionResult = tbl6.BerryPosition(v507, v508, arg184)
										if BerryPositionResult then
											local flag64 = not v509
											if v509 then
												local clockResult61 = os.clock()
												local v510 = v509[v508]
												if not v510 then
													v510 = 0
												end
												flag64 = clockResult61 >= v510
											end
											if flag64 then
												local magnitude15 = (v502.Position - BerryPositionResult.Position).Magnitude
												local flag65 = not v506
												if v506 then
													flag65 = magnitude15 < v506
												end
												if flag65 then
													tbl56 = {
														Bush = v507,
														Slot = v508,
														Berry = arg184,
														Position = BerryPositionResult,
														Attempts = 0,
													}
													v506 = magnitude15
													continue
												end
												continue
											end
											continue
										end
									end
								end
								return tbl56
							end
							return
						end
						tbl6.CollectBerry = function(arg185, arg186)
							local SelectColorResult2 = tbl6.SelectColor(arg185, arg186)
							if SelectColorResult2 then
								local v511, v512, v513 = tbl6.NeedBerry(SelectColorResult2, arg186)
								if v511 then
									local berryTarget = tbl6.BerryTarget
									local clockResult62, nextClaim, BerryPositionResult2, claimRemote, invokeServerResult4, tbl57, slot, clockResult63, v514, emptySince
									if berryTarget then
										if berryTarget.Berry ~= v511 or not tbl6.BerryPosition(berryTarget.Bush, berryTarget.Slot, v511) then
											fn_3039()
											tbl6.BerryTarget = nil
											berryTarget = tbl6.FindBerry(v511)
											tbl6.BerryTarget = berryTarget
											if berryTarget then
												if tbl6.Request then
													tbl6.Cancel()
												end
												tbl6.EmptySince = nil
												tbl6.SetStatus("Collecting " .. v511 .. " " .. v513 .. "/" .. v512 .. " for " .. SelectColorResult2)
												if fn_2789(berryTarget.Position + Vector3.new(0, 2, 0)) then
													clockResult62 = os.clock()
													nextClaim = tbl6.NextClaim
													if nextClaim then
														if not (clockResult62 < nextClaim) then
															if fn_3074("Haki") then
																BerryPositionResult2 = tbl6.BerryPosition(berryTarget.Bush, berryTarget.Slot, v511)
																if BerryPositionResult2 and not (15 < (fn_3065().Position - BerryPositionResult2.Position).Magnitude) then
																	tbl6.NextClaim = os.clock() + 0.5
																	claimRemote = tbl6.ClaimRemote
																	if not claimRemote then
																		claimRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("ClaimBerry")
																	end
																	tbl6.ClaimRemote = claimRemote
																	invokeServerResult4 = tbl6.ClaimRemote:InvokeServer(berryTarget.Bush.Parent.Name, berryTarget.Slot)
																	tbl6.CraftingAt = -math.huge
																	berryTarget.Attempts = berryTarget.Attempts + 1
																	if invokeServerResult4 or 3 <= berryTarget.Attempts then
																		tbl57 = tbl6.BerryIgnored[berryTarget.Bush]
																		if not tbl57 then
																			tbl57 = {}
																		end
																		tbl6.BerryIgnored[berryTarget.Bush] = tbl57
																		slot = berryTarget.Slot
																		clockResult63 = os.clock()
																		if invokeServerResult4 then
																			v514 = 5
																		else
																			v514 = 60
																		end
																		tbl57[slot] = clockResult63 + v514
																		tbl6.BerryTarget = nil
																		if not invokeServerResult4 then
																			print("[Teddy Hub][Haki] Berry claim rejected: " .. v511 .. "; skipping slot temporarily")
																		end
																	end
																end
															end
														end
													elseif not (clockResult62 < 0) then
														if fn_3074("Haki") then
															BerryPositionResult2 = tbl6.BerryPosition(berryTarget.Bush, berryTarget.Slot, v511)
															if BerryPositionResult2 and not (15 < (fn_3065().Position - BerryPositionResult2.Position).Magnitude) then
																tbl6.NextClaim = os.clock() + 0.5
																claimRemote = tbl6.ClaimRemote
																if not claimRemote then
																	claimRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("ClaimBerry")
																end
																tbl6.ClaimRemote = claimRemote
																invokeServerResult4 = tbl6.ClaimRemote:InvokeServer(berryTarget.Bush.Parent.Name, berryTarget.Slot)
																tbl6.CraftingAt = -math.huge
																berryTarget.Attempts = berryTarget.Attempts + 1
																if invokeServerResult4 or 3 <= berryTarget.Attempts then
																	tbl57 = tbl6.BerryIgnored[berryTarget.Bush]
																	if not tbl57 then
																		tbl57 = {}
																	end
																	tbl6.BerryIgnored[berryTarget.Bush] = tbl57
																	slot = berryTarget.Slot
																	clockResult63 = os.clock()
																	if invokeServerResult4 then
																		v514 = 5
																	else
																		v514 = 60
																	end
																	tbl57[slot] = clockResult63 + v514
																	tbl6.BerryTarget = nil
																	if not invokeServerResult4 then
																		print("[Teddy Hub][Haki] Berry claim rejected: " .. v511 .. "; skipping slot temporarily")
																	end
																end
															end
														end
													end
												end
												return
											end
											emptySince = tbl6.EmptySince
											if not emptySince then
												emptySince = os.clock()
											end
											tbl6.EmptySince = emptySince
											fn_3039()
											if not (os.clock() - tbl6.EmptySince < 5) then
												fn_3039()
												tbl6.Hop("berry", v511)
												return
											end
											tbl6.SetStatus("No " .. v511 .. " found; waiting for replication before API hop")
											return
										end
									else
										berryTarget = tbl6.FindBerry(v511)
										tbl6.BerryTarget = berryTarget
										if berryTarget then
											if tbl6.Request then
												tbl6.Cancel()
											end
											tbl6.EmptySince = nil
											tbl6.SetStatus("Collecting " .. v511 .. " " .. v513 .. "/" .. v512 .. " for " .. SelectColorResult2)
											if fn_2789(berryTarget.Position + Vector3.new(0, 2, 0)) then
												clockResult62 = os.clock()
												nextClaim = tbl6.NextClaim
												if nextClaim then
													if not (clockResult62 < nextClaim) then
														if fn_3074("Haki") then
															BerryPositionResult2 = tbl6.BerryPosition(berryTarget.Bush, berryTarget.Slot, v511)
															if BerryPositionResult2 and not (15 < (fn_3065().Position - BerryPositionResult2.Position).Magnitude) then
																tbl6.NextClaim = os.clock() + 0.5
																claimRemote = tbl6.ClaimRemote
																if not claimRemote then
																	claimRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("ClaimBerry")
																end
																tbl6.ClaimRemote = claimRemote
																invokeServerResult4 = tbl6.ClaimRemote:InvokeServer(berryTarget.Bush.Parent.Name, berryTarget.Slot)
																tbl6.CraftingAt = -math.huge
																berryTarget.Attempts = berryTarget.Attempts + 1
																if invokeServerResult4 or 3 <= berryTarget.Attempts then
																	tbl57 = tbl6.BerryIgnored[berryTarget.Bush]
																	if not tbl57 then
																		tbl57 = {}
																	end
																	tbl6.BerryIgnored[berryTarget.Bush] = tbl57
																	slot = berryTarget.Slot
																	clockResult63 = os.clock()
																	if invokeServerResult4 then
																		v514 = 5
																	else
																		v514 = 60
																	end
																	tbl57[slot] = clockResult63 + v514
																	tbl6.BerryTarget = nil
																	if not invokeServerResult4 then
																		print("[Teddy Hub][Haki] Berry claim rejected: " .. v511 .. "; skipping slot temporarily")
																	end
																end
															end
														end
													end
												elseif not (clockResult62 < 0) then
													if fn_3074("Haki") then
														BerryPositionResult2 = tbl6.BerryPosition(berryTarget.Bush, berryTarget.Slot, v511)
														if BerryPositionResult2 and not (15 < (fn_3065().Position - BerryPositionResult2.Position).Magnitude) then
															tbl6.NextClaim = os.clock() + 0.5
															claimRemote = tbl6.ClaimRemote
															if not claimRemote then
																claimRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("ClaimBerry")
															end
															tbl6.ClaimRemote = claimRemote
															invokeServerResult4 = tbl6.ClaimRemote:InvokeServer(berryTarget.Bush.Parent.Name, berryTarget.Slot)
															tbl6.CraftingAt = -math.huge
															berryTarget.Attempts = berryTarget.Attempts + 1
															if invokeServerResult4 or 3 <= berryTarget.Attempts then
																tbl57 = tbl6.BerryIgnored[berryTarget.Bush]
																if not tbl57 then
																	tbl57 = {}
																end
																tbl6.BerryIgnored[berryTarget.Bush] = tbl57
																slot = berryTarget.Slot
																clockResult63 = os.clock()
																if invokeServerResult4 then
																	v514 = 5
																else
																	v514 = 60
																end
																tbl57[slot] = clockResult63 + v514
																tbl6.BerryTarget = nil
																if not invokeServerResult4 then
																	print("[Teddy Hub][Haki] Berry claim rejected: " .. v511 .. "; skipping slot temporarily")
																end
															end
														end
													end
												end
											end
											return
										end
										emptySince = tbl6.EmptySince
										if not emptySince then
											emptySince = os.clock()
										end
										tbl6.EmptySince = emptySince
										fn_3039()
										if not (os.clock() - tbl6.EmptySince < 5) then
											fn_3039()
											tbl6.Hop("berry", v511)
											return
										end
										tbl6.SetStatus("No " .. v511 .. " found; waiting for replication before API hop")
										return
									end
									if tbl6.Request then
										tbl6.Cancel()
									end
									tbl6.EmptySince = nil
									tbl6.SetStatus("Collecting " .. v511 .. " " .. v513 .. "/" .. v512 .. " for " .. SelectColorResult2)
									if fn_2789(berryTarget.Position + Vector3.new(0, 2, 0)) then
										clockResult62 = os.clock()
										nextClaim = tbl6.NextClaim
										if nextClaim then
											if not (clockResult62 < nextClaim) then
												if fn_3074("Haki") then
													BerryPositionResult2 = tbl6.BerryPosition(berryTarget.Bush, berryTarget.Slot, v511)
													if BerryPositionResult2 and not (15 < (fn_3065().Position - BerryPositionResult2.Position).Magnitude) then
														tbl6.NextClaim = os.clock() + 0.5
														claimRemote = tbl6.ClaimRemote
														if not claimRemote then
															claimRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("ClaimBerry")
														end
														tbl6.ClaimRemote = claimRemote
														invokeServerResult4 = tbl6.ClaimRemote:InvokeServer(berryTarget.Bush.Parent.Name, berryTarget.Slot)
														tbl6.CraftingAt = -math.huge
														berryTarget.Attempts = berryTarget.Attempts + 1
														if invokeServerResult4 or 3 <= berryTarget.Attempts then
															tbl57 = tbl6.BerryIgnored[berryTarget.Bush]
															if not tbl57 then
																tbl57 = {}
															end
															tbl6.BerryIgnored[berryTarget.Bush] = tbl57
															slot = berryTarget.Slot
															clockResult63 = os.clock()
															if invokeServerResult4 then
																v514 = 5
															else
																v514 = 60
															end
															tbl57[slot] = clockResult63 + v514
															tbl6.BerryTarget = nil
															if not invokeServerResult4 then
																print("[Teddy Hub][Haki] Berry claim rejected: " .. v511 .. "; skipping slot temporarily")
															end
														end
													end
												end
											end
										elseif not (clockResult62 < 0) then
											if fn_3074("Haki") then
												BerryPositionResult2 = tbl6.BerryPosition(berryTarget.Bush, berryTarget.Slot, v511)
												if BerryPositionResult2 and not (15 < (fn_3065().Position - BerryPositionResult2.Position).Magnitude) then
													tbl6.NextClaim = os.clock() + 0.5
													claimRemote = tbl6.ClaimRemote
													if not claimRemote then
														claimRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("ClaimBerry")
													end
													tbl6.ClaimRemote = claimRemote
													invokeServerResult4 = tbl6.ClaimRemote:InvokeServer(berryTarget.Bush.Parent.Name, berryTarget.Slot)
													tbl6.CraftingAt = -math.huge
													berryTarget.Attempts = berryTarget.Attempts + 1
													if invokeServerResult4 or 3 <= berryTarget.Attempts then
														tbl57 = tbl6.BerryIgnored[berryTarget.Bush]
														if not tbl57 then
															tbl57 = {}
														end
														tbl6.BerryIgnored[berryTarget.Bush] = tbl57
														slot = berryTarget.Slot
														clockResult63 = os.clock()
														if invokeServerResult4 then
															v514 = 5
														else
															v514 = 60
														end
														tbl57[slot] = clockResult63 + v514
														tbl6.BerryTarget = nil
														if not invokeServerResult4 then
															print("[Teddy Hub][Haki] Berry claim rejected: " .. v511 .. "; skipping slot temporarily")
														end
													end
												end
											end
										end
									end
									return
								end
								tbl6.Craft(arg185, arg186)
								return
							end
							return
						end
						tbl6.Complete = function(arg187)
							for key57, value58 in ipairs(tbl6.Names) do
								if arg187[value58] then
									continue
								end
								return false
							end
							return true
						end
						tbl6.Cancel = function()
							tbl6.Epoch = tbl6.Epoch + 1
							if tbl6.Request then
								v37.HopPending = false
							end
							tbl6.Request = nil
							return
						end
						tbl6.CanHop = function(arg188)
							local character22 = localPlayer.Character
							if character22 then
								character22 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
							end
							local Fragments = localPlayer.Data:FindFirstChild("Fragments")
							local flag66 = fn_3074("Haki")
							if flag66 then
								flag66 = tbl6.Request == arg188
								if flag66 then
									flag66 = tbl6.Epoch == arg188.Epoch
									if flag66 then
										local HasProtectedItemResult3
										if not (arg188.Slug ~= "berry") then
											flag66 = tbl6.Target == arg188.Target
											if flag66 then
												flag66 = game.PlaceId == arg188.PlaceId
												if flag66 then
													if character22 then
														flag66 = character22.Health > 0
														if flag66 then
															if Fragments then
																Fragments = Fragments.Value >= tbl6.Price
																if Fragments then
																	HasProtectedItemResult3 = tbl15.HasProtectedItem()
																	Fragments = not HasProtectedItemResult3
																	if HasProtectedItemResult3 then
																		return Fragments
																	end
																	return not fn_972("Holy Torch")
																end
															end
															return Fragments
														end
														return flag66
													end
													return character22
												end
												return flag66
											end
											return flag66
										end
										flag66 = game.PlaceId == arg188.PlaceId
										if flag66 then
											if character22 then
												flag66 = character22.Health > 0
												if flag66 then
													if Fragments then
														Fragments = Fragments.Value >= tbl6.Price
														if Fragments then
															HasProtectedItemResult3 = tbl15.HasProtectedItem()
															Fragments = not HasProtectedItemResult3
															if HasProtectedItemResult3 then
																return Fragments
															end
															return not fn_972("Holy Torch")
														end
													end
													return Fragments
												end
												return flag66
											end
											return character22
										end
										return flag66
									end
									return flag66
								end
							end
							return flag66
						end
						tbl6.Hop = function(arg189, arg190)
							local v515
							if arg189 then
								v515 = arg189
							else
								v515 = "haki"
							end
							if tbl15.SupportsApi(v515) then
								if tbl6.Request then
									if not (tbl15.TeleportTimeout <= os.clock() - tbl6.Request.Started) then
										return
									end
									tbl6.Cancel()
									tbl6.NextHop = os.clock() + tbl15.RetrySeconds
									tbl6.SetStatus("Haki API/teleport timed out; retrying")
									return
								else
									local clockResult64 = os.clock()
									local nextHop3 = tbl6.NextHop
									if not nextHop3 then
										nextHop3 = 0
									end
									if clockResult64 < nextHop3 then
										return
									end
									if tbl15.HasProtectedItem() or fn_972("Holy Torch") then
										tbl6.SetStatus("Hop paused: carrying a protected item")
										return
									end
									local tbl58 = {
										Epoch = tbl6.Epoch,
										PlaceId = game.PlaceId,
										Started = os.clock(),
										Slug = v515,
										Berry = arg190,
										Target = tbl6.Target,
									}
									tbl6.Request = tbl58
									v37.HopPending = true
									local setStatus13 = tbl6.SetStatus
									local v516
									if v515 == "berry" then
										v516 = "Searching Berry API: " .. arg190
									else
										v516 = "Searching Haki API for missing legendary colors"
									end
									setStatus13(v516)
									task.spawn(function()
										local v521, v522 = xpcall(function()
											local FetchServersResult8 = tbl15.FetchServers(v515)
											if tbl6.CanHop(tbl58) then
												local AcquiredResult = tbl6.Acquired(true)
												local tbl59 = {}
												local tbl60 = {}
												if v515 ~= "berry" then
													for key58, value59 in ipairs(tbl6.Names) do
														local v517 = value59
														if AcquiredResult[v517] then
															continue
														end
														tbl60[#tbl60 + 1] = v517
														tbl60[#tbl60 + 1] = "Haki: " .. v517
													end
													for key59, value60 in ipairs(FetchServersResult8) do
														local v518 = value60
														if type(v518) == "table" then
															local CanonicalResult10 = tbl6.Canonical(v518.name)
															if CanonicalResult10 and not AcquiredResult[CanonicalResult10] then
																tbl59[#tbl59 + 1] = v518
																continue
															end
															continue
														end
													end
												else
													tbl60 = {arg190, "Berry: " .. arg190}
													for key60, value61 in ipairs(FetchServersResult8) do
														local v519 = value61
														if type(v519) == "table" and type(v519.name) == "string" then
															local matchResult8 = v519.name:gsub("^[Bb][Ee][Rr][Rr][Yy]%s*:%s*", ""):match("^%s*(.-)%s*$")
															if matchResult8 and matchResult8:lower() == arg190:lower() then
																tbl59[#tbl59 + 1] = v519
																continue
															end
															continue
														end
													end
												end
												local SelectServerResult = tbl15.SelectServer(tbl59, {Slug = v515, Names = tbl60})
												if SelectServerResult then
													if tbl6.CanHop(tbl58) then
														if v515 ~= "berry" then
															local AcquiredResult2 = tbl6.Acquired(true)
															if tbl6.Complete(AcquiredResult2) then
																return "All legendary recipes already learned"
															end
															local CanonicalResult11 = tbl6.Canonical(fn_2713("ColorsDealer", "1"))
															if CanonicalResult11 and not AcquiredResult2[CanonicalResult11] then
																return "Missing recipe found in current server; staying"
															end
														else
															if tbl6.Read(true)[tbl58.Target] or tbl6.NeedBerry(tbl58.Target, tbl6.ReadCrafting(true)) ~= arg190 then
																return "Berry requirement already met; staying to craft"
															end
															if tbl6.FindBerry(arg190) then
																return "Matching berry found in current server; staying"
															end
														end
														if tbl6.CanHop(tbl58) then
															local __ServerBrowser7 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
															local isAResult14
															if __ServerBrowser7 then
																isAResult14 = __ServerBrowser7:IsA("RemoteFunction")
															else
																isAResult14 = __ServerBrowser7
															end
															assert(isAResult14, "Server browser is unavailable")
															v37.BossVisited[SelectServerResult] = os.time()
															v37.BossVisited[game.JobId] = os.time()
															fn_2319()
															if tbl6.CanHop(tbl58) then
																tbl58.Teleport = true
																tbl58.Started = os.clock()
																local setStatus14 = tbl6.SetStatus
																local v520
																if v515 ~= "berry" then
																	v520 = "Hopping to a missing legendary Haki recipe"
																else
																	v520 = "Hopping for " .. arg190 .. " / " .. tbl58.Target
																end
																setStatus14(v520)
																assert(__ServerBrowser7:InvokeServer("teleport", SelectServerResult) ~= false, "Haki server teleport was rejected")
																return
															end
															return "Haki search cancelled"
														end
														return "Haki search cancelled"
													end
													return "Haki search cancelled"
												end
												return "No matching " .. v515 .. " API server; retrying"
											end
											return "Haki search cancelled"
										end, debug.traceback)
										if not (v37.Generation ~= generation2 or tbl6.Request ~= tbl58 or v521 and tbl58.Teleport) then
											tbl6.Request = nil
											v37.HopPending = false
											tbl6.NextHop = os.clock() + tbl15.RetrySeconds
											local setStatus15 = tbl6.SetStatus
											local v523
											if v521 then
												if v522 then
													v523 = v522
												else
													v523 = "Haki search cancelled"
												end
											else
												v523 = "Haki API error; see console"
											end
											setStatus15(v523)
											if v521 then
												return
											end
											fn_3063(v522, "Haki", "APIHop")
											return
										end
										return
									end)
									return
								end
								return
							end
							tbl6.SetStatus(tbl15.UnsupportedApiMessage)
							return
						end
						tbl6.Step = function()
							if fn_3074("Haki") then
								local ReadResult2 = tbl6.Read()
								if tbl6.Complete(ReadResult2) then
									tbl6.Cancel()
									fn_3039()
									tbl6.Target = nil
									getgenvResult.__TeddyHubHakiTarget = nil
									tbl6.Completed = true
									tbl6.SetStatus("Completed: Pure Red, Winter Sky, Snow White owned")
									return
								end
								local clockResult65 = os.clock()
								local confirmUntil = tbl6.ConfirmUntil
								local Fragments2, character23, ReadCraftingResult3, clockResult66, dealerAt, clockResult67, lastBuy, CanonicalResult12, AcquiredResult3, v524, setStatus16, v525
								if confirmUntil then
									if not (clockResult65 < confirmUntil) then
										Fragments2 = localPlayer.Data:FindFirstChild("Fragments")
										if Fragments2 then
											if not (Fragments2.Value < tbl6.Price) then
												character23 = localPlayer.Character
												if character23 then
													character23 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
												end
												if fn_3065() and character23 and not (character23.Health <= 0) then
													if fn_1024() ~= 1 then
														if fn_1024() ~= 2 and fn_1024() ~= 3 then
															tbl6.SetStatus("Unsupported sea for Haki dealer")
															return
														end
														ReadCraftingResult3 = tbl6.ReadCrafting()
														if fn_3074("Haki") then
															if tbl6.Complete(tbl6.Acquired()) then
																tbl6.CollectBerry(ReadResult2, ReadCraftingResult3)
																return
															end
															clockResult66 = os.clock()
															dealerAt = tbl6.DealerAt
															if not dealerAt then
																dealerAt = -math.huge
															end
															if 2 <= clockResult66 - dealerAt then
																tbl6.Dealer = tbl6.Canonical(fn_2713("ColorsDealer", "1"))
																tbl6.DealerAt = os.clock()
															end
															if fn_3074("Haki") then
																if tbl6.Dealer and not ReadResult2[tbl6.Dealer] and ReadCraftingResult3.Recipes[tbl6.Dealer] ~= true then
																	tbl6.Cancel()
																	clockResult67 = os.clock()
																	lastBuy = tbl6.LastBuy
																	if not lastBuy then
																		lastBuy = -math.huge
																	end
																	if not (clockResult67 - lastBuy < 5) then
																		CanonicalResult12 = tbl6.Canonical(fn_2713("ColorsDealer", "1"))
																		AcquiredResult3 = tbl6.Acquired(true)
																		if fn_3074("Haki") and CanonicalResult12 and not (AcquiredResult3[CanonicalResult12] or Fragments2.Value < tbl6.Price) then
																			tbl6.LastBuy = os.clock()
																			tbl6.SetStatus("Buying legendary Haki recipe: " .. CanonicalResult12)
																			v524 = fn_2713("ColorsDealer", "2")
																			print("[Teddy Hub][Haki] Buy response: " .. tostring(v524))
																			tbl6.ReadAt = -math.huge
																			tbl6.CraftingAt = -math.huge
																			tbl6.DealerAt = -math.huge
																			if v524 ~= 1 and v524 ~= 2 then
																				if v524 ~= 0 then
																					tbl6.SetStatus("Dealer offer unavailable; checking again")
																					return
																				end
																				tbl6.SetStatus("Recipe purchase rejected: insufficient currency")
																				return
																			end
																			tbl6.ReadCrafting(true)
																			setStatus16 = tbl6.SetStatus
																			if v524 ~= 2 then
																				v525 = "Recipe learned: " .. CanonicalResult12
																			else
																				v525 = "Recipe already learned: " .. CanonicalResult12
																			end
																			setStatus16(v525)
																			return
																		end
																		return
																	end
																	return
																end
																tbl6.Hop()
																return
															end
															return
														end
														return
													end
													tbl6.SetStatus("Traveling to Sea 2 for Legendary Haki")
													fn_2734()
													return
												end
												tbl6.Cancel()
												tbl6.SetStatus("Waiting for character")
												return
											end
											tbl6.Cancel()
											getgenvResult.autohakilegendary = false
											tbl6.SetStatus("Stopped: insufficient fragments (need 7500)")
											fn_1504("Auto Haki Legendary stopped: not enough fragments (need 7500).", "haki-fragments", 5)
											return
										end
										tbl6.SetStatus("Waiting for fragment data")
										return
									end
									tbl6.SetStatus("Waiting for Haki inventory confirmation")
									return
								else
									if not (clockResult65 < 0) then
										Fragments2 = localPlayer.Data:FindFirstChild("Fragments")
										if Fragments2 then
											if not (Fragments2.Value < tbl6.Price) then
												character23 = localPlayer.Character
												if character23 then
													character23 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
												end
												if fn_3065() and character23 and not (character23.Health <= 0) then
													if fn_1024() ~= 1 then
														if fn_1024() ~= 2 and fn_1024() ~= 3 then
															tbl6.SetStatus("Unsupported sea for Haki dealer")
															return
														end
														ReadCraftingResult3 = tbl6.ReadCrafting()
														if fn_3074("Haki") then
															if tbl6.Complete(tbl6.Acquired()) then
																tbl6.CollectBerry(ReadResult2, ReadCraftingResult3)
																return
															end
															clockResult66 = os.clock()
															dealerAt = tbl6.DealerAt
															if not dealerAt then
																dealerAt = -math.huge
															end
															if 2 <= clockResult66 - dealerAt then
																tbl6.Dealer = tbl6.Canonical(fn_2713("ColorsDealer", "1"))
																tbl6.DealerAt = os.clock()
															end
															if fn_3074("Haki") then
																if tbl6.Dealer and not ReadResult2[tbl6.Dealer] and ReadCraftingResult3.Recipes[tbl6.Dealer] ~= true then
																	tbl6.Cancel()
																	clockResult67 = os.clock()
																	lastBuy = tbl6.LastBuy
																	if not lastBuy then
																		lastBuy = -math.huge
																	end
																	if not (clockResult67 - lastBuy < 5) then
																		CanonicalResult12 = tbl6.Canonical(fn_2713("ColorsDealer", "1"))
																		AcquiredResult3 = tbl6.Acquired(true)
																		if fn_3074("Haki") and CanonicalResult12 and not (AcquiredResult3[CanonicalResult12] or Fragments2.Value < tbl6.Price) then
																			tbl6.LastBuy = os.clock()
																			tbl6.SetStatus("Buying legendary Haki recipe: " .. CanonicalResult12)
																			v524 = fn_2713("ColorsDealer", "2")
																			print("[Teddy Hub][Haki] Buy response: " .. tostring(v524))
																			tbl6.ReadAt = -math.huge
																			tbl6.CraftingAt = -math.huge
																			tbl6.DealerAt = -math.huge
																			if v524 ~= 1 and v524 ~= 2 then
																				if v524 ~= 0 then
																					tbl6.SetStatus("Dealer offer unavailable; checking again")
																					return
																				end
																				tbl6.SetStatus("Recipe purchase rejected: insufficient currency")
																				return
																			end
																			tbl6.ReadCrafting(true)
																			setStatus16 = tbl6.SetStatus
																			if v524 ~= 2 then
																				v525 = "Recipe learned: " .. CanonicalResult12
																			else
																				v525 = "Recipe already learned: " .. CanonicalResult12
																			end
																			setStatus16(v525)
																			return
																		end
																		return
																	end
																	return
																end
																tbl6.Hop()
																return
															end
															return
														end
														return
													end
													tbl6.SetStatus("Traveling to Sea 2 for Legendary Haki")
													fn_2734()
													return
												end
												tbl6.Cancel()
												tbl6.SetStatus("Waiting for character")
												return
											end
											tbl6.Cancel()
											getgenvResult.autohakilegendary = false
											tbl6.SetStatus("Stopped: insufficient fragments (need 7500)")
											fn_1504("Auto Haki Legendary stopped: not enough fragments (need 7500).", "haki-fragments", 5)
											return
										end
										tbl6.SetStatus("Waiting for fragment data")
										return
									end
									tbl6.SetStatus("Waiting for Haki inventory confirmation")
									return
								end
								Fragments2 = localPlayer.Data:FindFirstChild("Fragments")
								if Fragments2 then
									if not (Fragments2.Value < tbl6.Price) then
										character23 = localPlayer.Character
										if character23 then
											character23 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
										end
										if fn_3065() and character23 and not (character23.Health <= 0) then
											if fn_1024() ~= 1 then
												if fn_1024() ~= 2 and fn_1024() ~= 3 then
													tbl6.SetStatus("Unsupported sea for Haki dealer")
													return
												end
												ReadCraftingResult3 = tbl6.ReadCrafting()
												if fn_3074("Haki") then
													if tbl6.Complete(tbl6.Acquired()) then
														tbl6.CollectBerry(ReadResult2, ReadCraftingResult3)
														return
													end
													clockResult66 = os.clock()
													dealerAt = tbl6.DealerAt
													if not dealerAt then
														dealerAt = -math.huge
													end
													if 2 <= clockResult66 - dealerAt then
														tbl6.Dealer = tbl6.Canonical(fn_2713("ColorsDealer", "1"))
														tbl6.DealerAt = os.clock()
													end
													if fn_3074("Haki") then
														if tbl6.Dealer and not ReadResult2[tbl6.Dealer] and ReadCraftingResult3.Recipes[tbl6.Dealer] ~= true then
															tbl6.Cancel()
															clockResult67 = os.clock()
															lastBuy = tbl6.LastBuy
															if not lastBuy then
																lastBuy = -math.huge
															end
															if not (clockResult67 - lastBuy < 5) then
																CanonicalResult12 = tbl6.Canonical(fn_2713("ColorsDealer", "1"))
																AcquiredResult3 = tbl6.Acquired(true)
																if fn_3074("Haki") and CanonicalResult12 and not (AcquiredResult3[CanonicalResult12] or Fragments2.Value < tbl6.Price) then
																	tbl6.LastBuy = os.clock()
																	tbl6.SetStatus("Buying legendary Haki recipe: " .. CanonicalResult12)
																	v524 = fn_2713("ColorsDealer", "2")
																	print("[Teddy Hub][Haki] Buy response: " .. tostring(v524))
																	tbl6.ReadAt = -math.huge
																	tbl6.CraftingAt = -math.huge
																	tbl6.DealerAt = -math.huge
																	if v524 ~= 1 and v524 ~= 2 then
																		if v524 ~= 0 then
																			tbl6.SetStatus("Dealer offer unavailable; checking again")
																			return
																		end
																		tbl6.SetStatus("Recipe purchase rejected: insufficient currency")
																		return
																	end
																	tbl6.ReadCrafting(true)
																	setStatus16 = tbl6.SetStatus
																	if v524 ~= 2 then
																		v525 = "Recipe learned: " .. CanonicalResult12
																	else
																		v525 = "Recipe already learned: " .. CanonicalResult12
																	end
																	setStatus16(v525)
																	return
																end
																return
															end
															return
														end
														tbl6.Hop()
														return
													end
													return
												end
												return
											end
											tbl6.SetStatus("Traveling to Sea 2 for Legendary Haki")
											fn_2734()
											return
										end
										tbl6.Cancel()
										tbl6.SetStatus("Waiting for character")
										return
									end
									tbl6.Cancel()
									getgenvResult.autohakilegendary = false
									tbl6.SetStatus("Stopped: insufficient fragments (need 7500)")
									fn_1504("Auto Haki Legendary stopped: not enough fragments (need 7500).", "haki-fragments", 5)
									return
								end
								tbl6.SetStatus("Waiting for fragment data")
								return
							end
							return
						end
						tbl8.Ready = function(arg191)
							local character24 = localPlayer.Character
							if character24 then
								character24 = character24:FindFirstChildOfClass("Humanoid")
							end
							local v526 = fn_1024()
							local flag67 = v37.Generation == generation2
							if flag67 then
								flag67 = getgenvResult[arg191.Flag] == true
								if flag67 then
									local hopPending2 = v37.HopPending
									flag67 = not hopPending2
									if hopPending2 then
										return flag67
									end
									flag67 = v37.ActiveWorkflow ~= arg191.Owner
									if flag67 then
										local flag68 = arg191.Owner == "TTK"
										if flag68 then
											flag68 = tbl5.Request
										end
										flag67 = not flag68
										if flag68 then
											return flag67
										end
										local flag69 = arg191.Owner == "Haki"
										if flag69 then
											flag69 = tbl6.Request
										end
										flag67 = not flag69
										if flag69 then
											return flag67
										end
										flag67 = character24 ~= nil
										if flag67 then
											flag67 = character24.Health > 0
											if flag67 then
												flag67 = v526 == 2
												if flag67 then
													return flag67
												end
												flag67 = arg191.Owner == "Haki"
												if flag67 then
													return v526 == 3
												end
												return flag67
											end
											return flag67
										end
										return flag67
									end
									return flag67
								end
							end
							return flag67
						end
						tbl8.Step = function(arg192)
							local v527 = tbl8.Entries[arg192]
							if tbl8.Ready(v527) then
								local clockResult68 = os.clock()
								local nextCheck = v527.NextCheck
								if nextCheck then
									if clockResult68 < nextCheck then
										return
									end
								else
									if clockResult68 < 0 then
										return
									end
								end
								local v528, v529
								while true do
									v527.NextCheck = os.clock() + 5
									if arg192 ~= "Sword" then
										v528 = 16
										break
									else
										v529 = tbl5
										if tbl5 then
											v528 = 21
											break
										else
											v528 = 16
											break
										end
									end
								end
								if v528 == 16 then
									while true do
										v529 = tbl6
										v528 = 21
										break
									end
								end
								if v528 == 21 then
									local clockResult69 = os.clock()
									local lastBuy2 = v529.LastBuy
									if not lastBuy2 then
										lastBuy2 = -math.huge
									end
									if clockResult69 - lastBuy2 < 5 then
										return
									else
										local v530 = fn_2713(v527.Command, "1")
										if tbl8.Ready(v527) then
											local CanonicalResult13
											if arg192 ~= "Sword" then
												CanonicalResult13 = tbl6.Canonical(v530)
												if not (CanonicalResult13 and not tbl6.Acquired()[CanonicalResult13]) then
													return
												end
											else
												CanonicalResult13 = tbl5.Canonical(v530)
												if not (CanonicalResult13 and table.find(tbl5.Swords, CanonicalResult13) and not tbl5.Snapshot().Owned[CanonicalResult13]) then
													return
												end
											end
											local Data3 = localPlayer:FindFirstChild("Data")
											if Data3 then
												Data3 = Data3:FindFirstChild(v527.Currency)
											end
											if Data3 and not (Data3.Value < v527.Price) then
												if tbl8.Ready(v527) then
													local v531
													while true do
														v531 = fn_2713(v527.Command, "1")
														if arg192 ~= "Sword" then
															v528 = 77
															break
														else
															local CanonicalResult14 = tbl5.Canonical(v531)
															if CanonicalResult14 then
																if CanonicalResult14 ~= CanonicalResult13 then
																	return
																else
																	v528 = 88
																	break
																end
															else
																v528 = 77
																break
															end
														end
													end
													if v528 == 77 then
														while true do
															if tbl6.Canonical(v531) ~= CanonicalResult13 then
																return
															else
																v528 = 88
																break
															end
														end
													end
													if v528 == 88 then
														if tbl8.Ready(v527) and not (Data3.Value < v527.Price) then
															v529.LastBuy = os.clock()
															print("[Teddy Hub][" .. v527.Title .. "] " .. CanonicalResult13 .. ": " .. tostring((fn_2713(v527.Command, "2"))))
															if arg192 ~= "Sword" then
																tbl6.ReadAt = -math.huge
																tbl6.CraftingAt = -math.huge
																tbl6.DealerAt = -math.huge
																return
															else
																tbl5.ReadAt = -math.huge
																return
															end
														else
															return
														end
													end
												else
													return
												end
											else
												fn_1504(v527.Title .. ": need " .. v527.Price .. " " .. v527.Currency .. ".", v527.Flag .. "-currency", 15)
												return
											end
										else
											return
										end
									end
								end
							else
								return
							end
						end
						local function fn_1651(arg193)
							if not (v37.SoulGuitarOwned or fn_972("Skull Guitar") or fn_972("Soul Guitar")) then
								local skull_Guitar = arg193["Skull Guitar"]
								if skull_Guitar and 0 < skull_Guitar then
									v37.SoulGuitarOwned = true
									return true
								end
								local soul_Guitar = arg193["Soul Guitar"]
								if soul_Guitar and 0 < soul_Guitar then
									v37.SoulGuitarOwned = true
									return true
								end
								local clockResult70 = os.clock()
								local soulOwnership = v37.LastRemote.SoulOwnership
								if not soulOwnership then
									soulOwnership = -math.huge
								end
								if 5 <= clockResult70 - soulOwnership then
									v37.LastRemote.SoulOwnership = os.clock()
									v37.LastSoulBuyCheck = fn_2713("soulGuitarBuy", true)
									v37.SoulGuitarOwned = v37.LastSoulBuyCheck == "[You already own this item.]"
								end
								return v37.SoulGuitarOwned == true
							end
							v37.SoulGuitarOwned = true
							return true
						end
						local function fn_804(arg194)
							if not (type(arg194) ~= "table") then
								for key61, value62 in ipairs(tbl33) do
									if arg194[value62] ~= true then
										return false
									end
								end
								return true
							end
							return false
						end
						local function fn_2485(arg195, arg196, arg197, arg198)
							if arg195 then
								return "owned"
							end
							local dark_Fragment = arg196["Dark Fragment"]
							if dark_Fragment and not (dark_Fragment < 1) then
								local ectoplasm = arg196.Ectoplasm
								if ectoplasm and not (ectoplasm < 250) then
									local bones2 = arg196.Bones
									if bones2 and not (bones2 < 500) then
										if fn_804(arg197) then
											if not (arg198 < tbl3.MinSoulGuitarFragments) then
												return "buy"
											end
											return "fragments"
										end
										return "puzzle"
									end
									return "bones"
								end
								return "ectoplasm"
							end
							return "dark-fragment"
						end
						local function fn_1636(arg199)
							if fn_3074("SoulGuitar") and fn_1024() == 3 then
								local character25 = localPlayer.Character
								if character25 then
									local Humanoid12 = character25:FindFirstChildOfClass("Humanoid")
									if Humanoid12 and not (Humanoid12.Health <= 0) and fn_3065() then
										local dark_Fragment2 = arg199["Dark Fragment"]
										if dark_Fragment2 and not (dark_Fragment2 < 1) then
											local ectoplasm2 = arg199.Ectoplasm
											if ectoplasm2 and not (ectoplasm2 < 250) then
												local bones3 = arg199.Bones
												if bones3 and not (bones3 < 500) and not (fn_1268() < tbl3.MinSoulGuitarFragments) then
													local clockResult71 = os.clock()
													local soulBuy = v37.LastRemote.SoulBuy
													if not soulBuy then
														soulBuy = -math.huge
													end
													if not (clockResult71 - soulBuy < 5) then
														v37.LastRemote.SoulBuy = os.clock()
														fn_174("Soul Guitar: checking purchase eligibility")
														local v532 = fn_2713("soulGuitarBuy", true)
														v37.LastSoulBuyCheck = v532
														if fn_3074("SoulGuitar") and localPlayer.Character == character25 and not (Humanoid12.Health <= 0) then
															if v532 ~= "[You already own this item.]" then
																v37.LastSoulBuyResponse = fn_2713("soulGuitarBuy")
																fn_3131("Soul Guitar buy response: " .. tostring(v37.LastSoulBuyResponse))
															end
															v37.SoulPurchaseVerifyUntil = os.clock() + 3
															if fn_3074("SoulGuitar") and localPlayer.Character == character25 and not (Humanoid12.Health <= 0) then
																v37.InventoryReadAt = -math.huge
																v37.LastRemote.SoulOwnership = -math.huge
																local v533 = fn_323(true)
																if fn_3074("SoulGuitar") then
																	if fn_1651(v533) then
																		fn_174("Soul Guitar already owned")
																		fn_1324()
																		fn_3084()
																		fn_1504("Soul Guitar is already owned; completed.", "soul-owned", 5)
																		return true
																	end
																	v37.PuzzleReadAt = nil
																	return false
																end
																return false
															end
															return false
														end
														return false
													end
													return false
												end
												return false
											end
											return false
										end
										return false
									end
									return false
								end
							end
							return false
						end
						local function fn_2378(arg200)
							if arg200 or not v37.PuzzleReadAt or not (os.clock() - v37.PuzzleReadAt < 1) then
								local v534 = fn_2713("GuitarPuzzleProgress", "Check")
								local flag70 = v534 == nil
								if not flag70 then
									flag70 = v534 == false
									if not flag70 then
										flag70 = type(v534) == "table"
									end
								end
								assert(flag70, "Unexpected GuitarPuzzleProgress Check response")
								v37.PuzzleProgress = v534
								v37.PuzzleReadAt = os.clock()
								return v534
							end
							return v37.PuzzleProgress
						end
						local function fn_2192(arg201)
							local v535 = tbl28[arg201]
							if (v535.Sea ~= 2 or fn_2734()) and (v535.Sea ~= 3 or fn_3186()) then
								fn_174("farm " .. arg201)
								local v536 = fn_3422(v535.Names)
								if v536 then
									fn_724(v536)
									return
								end
								fn_1324()
								local clockResult72 = os.clock()
								if v37.MaterialName ~= arg201 then
									v37.MaterialName = arg201
									v37.MaterialSpawnIndex = 1
									v37.MaterialSpawnAt = clockResult72
								else
									if 12 < clockResult72 - v37.MaterialSpawnAt then
										v37.MaterialSpawnIndex = v37.MaterialSpawnIndex % #v535.Spawns + 1
										v37.MaterialSpawnAt = clockResult72
									end
								end
								fn_2789(v535.Spawns[v37.MaterialSpawnIndex] * CFrame.new(0, 20, 0))
								return
							end
							return
						end
						tbl4.Owned = function()
							local Data4 = localPlayer:FindFirstChild("Data")
							if Data4 then
								Data4 = Data4:FindFirstChild("Race")
							end
							local flag71 = Data4 ~= nil
							if flag71 then
								flag71 = Data4.Value == "Ghoul"
							end
							return flag71
						end
						tbl4.Trace = function(arg202)
							if v37.GhoulPhase ~= arg202 then
								v37.GhoulPhase = arg202
							end
							return
						end
						tbl4.CharacterReady = function()
							if fn_3074("Ghoul") then
								local character26 = localPlayer.Character
								if character26 then
									character26 = character26:FindFirstChildOfClass("Humanoid")
								end
								if fn_3065() and character26 and 0 < character26.Health then
									return true
								end
								tbl15.Cancel()
								tbl4.Trace("WaitCharacter")
								tbl4.SetStatus("Waiting for character")
							end
							return false
						end
						tbl4.ReadEctoplasm = function(arg203)
							tbl4.Trace("ReadEctoplasm")
							local v537 = fn_323(arg203)
							if tbl4.CharacterReady() then
								local ectoplasm3 = v537.Ectoplasm
								if not ectoplasm3 then
									ectoplasm3 = 0
								end
								local flag72 = type(ectoplasm3) == "number"
								if flag72 then
									flag72 = ectoplasm3 >= 0
								end
								assert(flag72, "Ectoplasm quantity is invalid")
								v37.GhoulCount = ectoplasm3
								return ectoplasm3
							end
							return nil
						end
						tbl4.FarmEctoplasm = function()
							if tbl4.CharacterReady() then
								tbl4.Trace("FarmEctoplasm")
								if v37.BossRequest then
									tbl15.Cancel()
								end
								fn_2192("Ectoplasm")
								tbl4.SetStatus("Farming Ectoplasm " .. v37.GhoulCount .. "/" .. tbl3.GhoulEctoplasmTarget)
							end
							return
						end
						tbl4.SetStatus = function(arg204)
							if v37.GhoulStatus ~= arg204 then
								v37.GhoulStatus = arg204
								fn_3131("Ghoul: " .. arg204)
								if tbl4.StatusChanged then
									local v538, v539 = xpcall(function()
										tbl4.StatusChanged(arg204)
										return
									end, debug.traceback)
									if not v538 then
										fn_3063(v539, "Ghoul", "UIStatus")
									end
								end
							end
							return
						end
						tbl4.Complete = function()
							tbl4.Trace("Completed")
							getgenvResult.autoghoulrace = false
							tbl15.Cancel()
							fn_1324()
							fn_3084()
							tbl4.SetStatus("Ghoul Race acquired")
							fn_1504("Ghoul Race acquired; workflow stopped.", "ghoul-owned", 5)
							return
						end
						tbl4.HopAllowed = function()
							local flag73 = fn_3074("Ghoul")
							if flag73 then
								flag73 = getgenvResult.autofarmboss ~= true
								if flag73 then
									local OwnedResult = tbl4.Owned()
									flag73 = not OwnedResult
									if not OwnedResult then
										local v540 = fn_972("Hellfire Torch")
										flag73 = not v540
										if not v540 then
											local ghoulCount = v37.GhoulCount
											if not ghoulCount then
												ghoulCount = 0
											end
											flag73 = ghoulCount >= tbl3.GhoulEctoplasmTarget
											if flag73 then
												local clockResult73 = os.clock()
												local ghoulRewardUntil = v37.GhoulRewardUntil
												if not ghoulRewardUntil then
													ghoulRewardUntil = 0
												end
												flag73 = clockResult73 >= ghoulRewardUntil
											end
										end
									end
								end
							end
							return flag73
						end
						tbl4.CheckUnlocked = function()
							tbl4.Trace("CheckUnlock")
							local clockResult74 = os.clock()
							local ghoulCheck = v37.LastRemote.GhoulCheck
							if not ghoulCheck then
								ghoulCheck = -math.huge
							end
							if not (clockResult74 - ghoulCheck < 5) then
								local v541 = fn_2713("Ectoplasm", "BuyCheck", 4)
								if tbl4.CharacterReady() then
									v37.LastRemote.GhoulCheck = os.clock()
									if v37.GhoulCheckResult ~= v541 then
										fn_3131("Ghoul BuyCheck response: " .. tostring(v541))
									end
									v37.GhoulCheckResult = v541
									v37.GhoulUnlocked = v541 == 1
								end
							end
							return
						end
						tbl4.Exchange = function(arg205)
							if tbl4.CharacterReady() then
								tbl4.Trace("TravelToGhoulNPC")
								fn_1324()
								if v37.BossRequest then
									tbl15.Cancel()
								end
								local setStatus17 = tbl4.SetStatus
								local v542
								if arg205 ~= "Change" then
									v542 = "Exchanging Hellfire Torch for Ghoul Race"
								else
									v542 = "Changing back to unlocked Ghoul Race"
								end
								setStatus17(v542)
								if fn_2789(tbl4.NPC) then
									fn_3084()
									local clockResult75 = os.clock()
									local ghoulExchange = v37.LastRemote.GhoulExchange
									if not ghoulExchange then
										ghoulExchange = -math.huge
									end
									if not (clockResult75 - ghoulExchange < 5) then
										local v543 = fn_3065()
										local character27 = localPlayer.Character
										if character27 then
											character27 = character27:FindFirstChildOfClass("Humanoid")
										end
										if fn_3074("Ghoul") and v543 and (character27 and not (character27.Health <= 0)) and not (8 < (v543.Position - tbl4.NPC.Position).Magnitude) then
											local trace, v544, v545
											if arg205 ~= "Buy" then
												if not (fn_3065() ~= v543 or character27.Health <= 0 or 8 < (v543.Position - tbl4.NPC.Position).Magnitude) then
													v37.LastRemote.GhoulExchange = os.clock()
													trace = tbl4.Trace
													if arg205 == "Buy" then
														v544 = "BuyGhoul"
													else
														v544 = "ChangeGhoul"
													end
													trace(v544)
													v545 = fn_2713("Ectoplasm", arg205, 4)
													if fn_3074("Ghoul") then
														v37.InventoryReadAt = -math.huge
														if not (arg205 ~= "Change") then
															v37.GhoulChangeAttempted = true
														end
														v37.GhoulExchangeAwaiting = os.clock() + 5
														fn_3131("Ghoul " .. arg205 .. " response: " .. tostring(v545))
														if tbl4.Owned() then
															tbl4.Complete()
														else
															tbl4.SetStatus("Waiting for race confirmation / exchange retry")
														end
													end
												end
											else
												local ReadEctoplasmResult = tbl4.ReadEctoplasm(true)
												if ReadEctoplasmResult and fn_972("Hellfire Torch") and not (ReadEctoplasmResult < tbl3.GhoulEctoplasmTarget) then
													if not (fn_3065() ~= v543 or character27.Health <= 0 or 8 < (v543.Position - tbl4.NPC.Position).Magnitude) then
														v37.LastRemote.GhoulExchange = os.clock()
														trace = tbl4.Trace
														if arg205 == "Buy" then
															v544 = "BuyGhoul"
														else
															v544 = "ChangeGhoul"
														end
														trace(v544)
														v545 = fn_2713("Ectoplasm", arg205, 4)
														if fn_3074("Ghoul") then
															v37.InventoryReadAt = -math.huge
															if not (arg205 ~= "Change") then
																v37.GhoulChangeAttempted = true
															end
															v37.GhoulExchangeAwaiting = os.clock() + 5
															fn_3131("Ghoul " .. arg205 .. " response: " .. tostring(v545))
															if tbl4.Owned() then
																tbl4.Complete()
															else
																tbl4.SetStatus("Waiting for race confirmation / exchange retry")
															end
														end
													end
												end
											end
										end
									end
								end
							end
							return
						end
						tbl4.Step = function()
							if fn_3074("Ghoul") then
								tbl4.Trace("CheckRace")
								if not tbl4.Owned() then
									if tbl4.CharacterReady() then
										local clockResult76 = os.clock()
										local ghoulExchangeAwaiting = v37.GhoulExchangeAwaiting
										local ReadEctoplasmResult2
										if ghoulExchangeAwaiting then
											if not (clockResult76 < ghoulExchangeAwaiting) then
												tbl4.Trace("TravelSea2")
												if fn_2734() then
													tbl4.CheckUnlocked()
													if tbl4.CharacterReady() then
														if tbl4.Owned() then
															tbl4.Complete()
															return
														end
														if v37.GhoulUnlocked and not fn_972("Hellfire Torch") and not v37.GhoulChangeAttempted then
															tbl4.Exchange("Change")
															return
														end
														ReadEctoplasmResult2 = tbl4.ReadEctoplasm()
														if ReadEctoplasmResult2 then
															if not (ReadEctoplasmResult2 < tbl3.GhoulEctoplasmTarget) then
																if fn_972("Hellfire Torch") then
																	tbl4.Exchange("Buy")
																	return
																end
																tbl4.FindTorch()
																return
															end
															tbl4.FarmEctoplasm()
															return
														end
														return
													end
													return
												end
												return
											end
											tbl4.Trace("ConfirmRace")
											fn_1324()
											fn_3084()
											tbl4.SetStatus("Waiting for race confirmation")
											return
										else
											if not (clockResult76 < 0) then
												tbl4.Trace("TravelSea2")
												if fn_2734() then
													tbl4.CheckUnlocked()
													if tbl4.CharacterReady() then
														if tbl4.Owned() then
															tbl4.Complete()
															return
														end
														if v37.GhoulUnlocked and not fn_972("Hellfire Torch") and not v37.GhoulChangeAttempted then
															tbl4.Exchange("Change")
															return
														end
														ReadEctoplasmResult2 = tbl4.ReadEctoplasm()
														if ReadEctoplasmResult2 then
															if not (ReadEctoplasmResult2 < tbl3.GhoulEctoplasmTarget) then
																if fn_972("Hellfire Torch") then
																	tbl4.Exchange("Buy")
																	return
																end
																tbl4.FindTorch()
																return
															end
															tbl4.FarmEctoplasm()
															return
														end
														return
													end
													return
												end
												return
											end
											tbl4.Trace("ConfirmRace")
											fn_1324()
											fn_3084()
											tbl4.SetStatus("Waiting for race confirmation")
											return
										end
										tbl4.Trace("TravelSea2")
										if fn_2734() then
											tbl4.CheckUnlocked()
											if tbl4.CharacterReady() then
												if tbl4.Owned() then
													tbl4.Complete()
													return
												end
												if v37.GhoulUnlocked and not fn_972("Hellfire Torch") and not v37.GhoulChangeAttempted then
													tbl4.Exchange("Change")
													return
												end
												ReadEctoplasmResult2 = tbl4.ReadEctoplasm()
												if ReadEctoplasmResult2 then
													if not (ReadEctoplasmResult2 < tbl3.GhoulEctoplasmTarget) then
														if fn_972("Hellfire Torch") then
															tbl4.Exchange("Buy")
															return
														end
														tbl4.FindTorch()
														return
													end
													tbl4.FarmEctoplasm()
													return
												end
												return
											end
											return
										end
										return
									end
									return
								end
								tbl4.Complete()
								return
							end
							return
						end
						tbl4.FindTorch = function()
							if tbl4.CharacterReady() then
								tbl4.Trace("FindCaptain")
								local cursed_Captain = tbl15.Definitions["Cursed Captain"]
								local FindActiveResult3 = tbl15.FindActive(cursed_Captain)
								if FindActiveResult3 then
									if v37.BossRequest then
										tbl15.Cancel()
									end
									v37.BossMissingSince = nil
									v37.GhoulTarget = FindActiveResult3
									tbl4.Trace("FightCaptain")
									tbl4.SetStatus("Fighting Cursed Captain for Hellfire Torch")
									fn_724(FindActiveResult3)
									return
								end
								fn_1324()
								if v37.GhoulTarget then
									v37.GhoulTarget = nil
									v37.GhoulRewardUntil = os.clock() + tbl4.RewardGrace
									v37.InventoryReadAt = -math.huge
								end
								local clockResult77 = os.clock()
								local ghoulRewardUntil2 = v37.GhoulRewardUntil
								local FindInResult3, bossMissingSince3, bossRequest2, trace2, v546, clockResult78, bossNextHopAt2, setStatus18, bossHopMessage2
								if ghoulRewardUntil2 then
									if not (clockResult77 < ghoulRewardUntil2) then
										FindInResult3 = tbl15.FindIn(ReplicatedStorage, cursed_Captain)
										if FindInResult3 then
											if v37.BossRequest then
												tbl15.Cancel()
											end
											v37.BossMissingSince = nil
											tbl4.Trace("WaitCaptainReplication")
											tbl4.SetStatus("Approaching Cursed Captain / waiting for replication")
											fn_2789(fn_2698(FindInResult3.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
											return
										end
										fn_3084()
										bossMissingSince3 = v37.BossMissingSince
										if not bossMissingSince3 then
											bossMissingSince3 = os.clock()
										end
										v37.BossMissingSince = bossMissingSince3
										if not (os.clock() - v37.BossMissingSince < tbl15.MissingGrace) then
											if tbl15.HasProtectedItem() then
												tbl15.Cancel()
												tbl4.SetStatus("Hop paused: carrying a protected item")
												return
											end
											bossRequest2 = v37.BossRequest
											if bossRequest2 then
												trace2 = tbl4.Trace
												if bossRequest2.Phase ~= "Teleport" then
													v546 = "APISearch"
												else
													v546 = "APITeleport"
												end
												trace2(v546)
												if not (tbl15.TeleportTimeout <= os.clock() - bossRequest2.StartedAt) then
													return
												end
												v37.BossRequest = nil
												v37.HopPending = false
												v37.BossNextHopAt = os.clock() + tbl15.RetrySeconds
												tbl4.SetStatus("API / teleport timed out; waiting to retry")
												return
											end
											clockResult78 = os.clock()
											bossNextHopAt2 = v37.BossNextHopAt
											if bossNextHopAt2 then
												if not (clockResult78 < bossNextHopAt2) then
													tbl4.Trace("APISearch")
													tbl15.BeginHop(cursed_Captain, "Ghoul")
													return
												end
												setStatus18 = tbl4.SetStatus
												bossHopMessage2 = v37.BossHopMessage
												if not bossHopMessage2 then
													bossHopMessage2 = "Waiting for API retry"
												end
												setStatus18(bossHopMessage2)
												return
											else
												if not (clockResult78 < 0) then
													tbl4.Trace("APISearch")
													tbl15.BeginHop(cursed_Captain, "Ghoul")
													return
												end
												setStatus18 = tbl4.SetStatus
												bossHopMessage2 = v37.BossHopMessage
												if not bossHopMessage2 then
													bossHopMessage2 = "Waiting for API retry"
												end
												setStatus18(bossHopMessage2)
												return
											end
											tbl4.Trace("APISearch")
											tbl15.BeginHop(cursed_Captain, "Ghoul")
											return
										end
										tbl4.Trace("CheckCaptainSpawn")
										tbl4.SetStatus("Checking Cursed Captain spawn (" .. math.ceil(tbl15.MissingGrace - (os.clock() - v37.BossMissingSince)) .. "s)")
										return
									end
									tbl4.Trace("WaitDrops")
									fn_3084()
									tbl4.SetStatus("Waiting for Cursed Captain drops")
									return
								else
									if not (clockResult77 < 0) then
										FindInResult3 = tbl15.FindIn(ReplicatedStorage, cursed_Captain)
										if FindInResult3 then
											if v37.BossRequest then
												tbl15.Cancel()
											end
											v37.BossMissingSince = nil
											tbl4.Trace("WaitCaptainReplication")
											tbl4.SetStatus("Approaching Cursed Captain / waiting for replication")
											fn_2789(fn_2698(FindInResult3.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
											return
										end
										fn_3084()
										bossMissingSince3 = v37.BossMissingSince
										if not bossMissingSince3 then
											bossMissingSince3 = os.clock()
										end
										v37.BossMissingSince = bossMissingSince3
										if not (os.clock() - v37.BossMissingSince < tbl15.MissingGrace) then
											if tbl15.HasProtectedItem() then
												tbl15.Cancel()
												tbl4.SetStatus("Hop paused: carrying a protected item")
												return
											end
											bossRequest2 = v37.BossRequest
											if bossRequest2 then
												trace2 = tbl4.Trace
												if bossRequest2.Phase ~= "Teleport" then
													v546 = "APISearch"
												else
													v546 = "APITeleport"
												end
												trace2(v546)
												if not (tbl15.TeleportTimeout <= os.clock() - bossRequest2.StartedAt) then
													return
												end
												v37.BossRequest = nil
												v37.HopPending = false
												v37.BossNextHopAt = os.clock() + tbl15.RetrySeconds
												tbl4.SetStatus("API / teleport timed out; waiting to retry")
												return
											end
											clockResult78 = os.clock()
											bossNextHopAt2 = v37.BossNextHopAt
											if bossNextHopAt2 then
												if not (clockResult78 < bossNextHopAt2) then
													tbl4.Trace("APISearch")
													tbl15.BeginHop(cursed_Captain, "Ghoul")
													return
												end
												setStatus18 = tbl4.SetStatus
												bossHopMessage2 = v37.BossHopMessage
												if not bossHopMessage2 then
													bossHopMessage2 = "Waiting for API retry"
												end
												setStatus18(bossHopMessage2)
												return
											else
												if not (clockResult78 < 0) then
													tbl4.Trace("APISearch")
													tbl15.BeginHop(cursed_Captain, "Ghoul")
													return
												end
												setStatus18 = tbl4.SetStatus
												bossHopMessage2 = v37.BossHopMessage
												if not bossHopMessage2 then
													bossHopMessage2 = "Waiting for API retry"
												end
												setStatus18(bossHopMessage2)
												return
											end
											tbl4.Trace("APISearch")
											tbl15.BeginHop(cursed_Captain, "Ghoul")
											return
										end
										tbl4.Trace("CheckCaptainSpawn")
										tbl4.SetStatus("Checking Cursed Captain spawn (" .. math.ceil(tbl15.MissingGrace - (os.clock() - v37.BossMissingSince)) .. "s)")
										return
									end
									tbl4.Trace("WaitDrops")
									fn_3084()
									tbl4.SetStatus("Waiting for Cursed Captain drops")
									return
								end
								FindInResult3 = tbl15.FindIn(ReplicatedStorage, cursed_Captain)
								if FindInResult3 then
									if v37.BossRequest then
										tbl15.Cancel()
									end
									v37.BossMissingSince = nil
									tbl4.Trace("WaitCaptainReplication")
									tbl4.SetStatus("Approaching Cursed Captain / waiting for replication")
									fn_2789(fn_2698(FindInResult3.HumanoidRootPart.CFrame) * CFrame.new(tbl3.OrderOffset))
									return
								end
								fn_3084()
								bossMissingSince3 = v37.BossMissingSince
								if not bossMissingSince3 then
									bossMissingSince3 = os.clock()
								end
								v37.BossMissingSince = bossMissingSince3
								if not (os.clock() - v37.BossMissingSince < tbl15.MissingGrace) then
									if tbl15.HasProtectedItem() then
										tbl15.Cancel()
										tbl4.SetStatus("Hop paused: carrying a protected item")
										return
									end
									bossRequest2 = v37.BossRequest
									if bossRequest2 then
										trace2 = tbl4.Trace
										if bossRequest2.Phase ~= "Teleport" then
											v546 = "APISearch"
										else
											v546 = "APITeleport"
										end
										trace2(v546)
										if not (tbl15.TeleportTimeout <= os.clock() - bossRequest2.StartedAt) then
											return
										end
										v37.BossRequest = nil
										v37.HopPending = false
										v37.BossNextHopAt = os.clock() + tbl15.RetrySeconds
										tbl4.SetStatus("API / teleport timed out; waiting to retry")
										return
									end
									clockResult78 = os.clock()
									bossNextHopAt2 = v37.BossNextHopAt
									if bossNextHopAt2 then
										if not (clockResult78 < bossNextHopAt2) then
											tbl4.Trace("APISearch")
											tbl15.BeginHop(cursed_Captain, "Ghoul")
											return
										end
										setStatus18 = tbl4.SetStatus
										bossHopMessage2 = v37.BossHopMessage
										if not bossHopMessage2 then
											bossHopMessage2 = "Waiting for API retry"
										end
										setStatus18(bossHopMessage2)
										return
									else
										if not (clockResult78 < 0) then
											tbl4.Trace("APISearch")
											tbl15.BeginHop(cursed_Captain, "Ghoul")
											return
										end
										setStatus18 = tbl4.SetStatus
										bossHopMessage2 = v37.BossHopMessage
										if not bossHopMessage2 then
											bossHopMessage2 = "Waiting for API retry"
										end
										setStatus18(bossHopMessage2)
										return
									end
									tbl4.Trace("APISearch")
									tbl15.BeginHop(cursed_Captain, "Ghoul")
									return
								end
								tbl4.Trace("CheckCaptainSpawn")
								tbl4.SetStatus("Checking Cursed Captain spawn (" .. math.ceil(tbl15.MissingGrace - (os.clock() - v37.BossMissingSince)) .. "s)")
							end
							return
						end
						local function fn_994()
							if fn_2734() then
								local v547 = fn_3422({"Darkbeard"})
								if v547 then
									v37.DarkbeardTarget = v547
									v37.DarkbeardSummonUntil = nil
									fn_174("fight Darkbeard for Dark Fragment")
									fn_724(v547)
									return
								end
								fn_1324()
								if v37.DarkbeardTarget then
									v37.DarkbeardTarget = nil
									v37.DarkbeardSummonUntil = os.clock() + 3
									v37.InventoryReadAt = -math.huge
								end
								if v37.DarkbeardSummonUntil and os.clock() < v37.DarkbeardSummonUntil then
									fn_174("wait for Darkbeard summon/reward")
									fn_3084()
									return
								end
								if fn_972("Fist of Darkness") then
									fn_174("summon Darkbeard with Fist of Darkness")
									local Map7 = workspace:FindFirstChild("Map")
									if Map7 then
										local DarkbeardArena = Map7:FindFirstChild("DarkbeardArena")
										if DarkbeardArena then
											local Summoner = DarkbeardArena:FindFirstChild("Summoner")
											if Summoner then
												local Detection = Summoner:FindFirstChild("Detection")
												if Detection then
													if fn_2789(Detection.CFrame) then
														local clockResult79 = os.clock()
														local darkbeardSummon = v37.LastRemote.DarkbeardSummon
														if not darkbeardSummon then
															darkbeardSummon = 0
														end
														if not (clockResult79 - darkbeardSummon < 3) then
															assert(fn_1027("Fist of Darkness"), "Cannot equip Fist of Darkness for Darkbeard")
															task.wait(0.3)
															if fn_3074("SoulGuitar") then
																local character28 = localPlayer.Character
																if character28 then
																	character28 = character28:FindFirstChild("Fist of Darkness")
																	if character28 then
																		character28 = character28:FindFirstChild("Handle")
																	end
																end
																local v548 = fn_3065()
																local v549
																if character28 then
																	v549 = v548
																else
																	v549 = character28
																end
																assert(v549, "Fist of Darkness Handle or character root is unavailable")
																local firetouchinterest_3 = getgenvResult.firetouchinterest
																if not firetouchinterest_3 then
																	firetouchinterest_3 = _G.firetouchinterest
																end
																assert(type(firetouchinterest_3) == "function", "Executor firetouchinterest is unavailable")
																v37.LastRemote.DarkbeardSummon = os.clock()
																for key62, value63 in ipairs({character28, v548}) do
																	local v550 = value63
																	if fn_3074("SoulGuitar") then
																		firetouchinterest_3(v550, Detection, 0)
																		firetouchinterest_3(v550, Detection, 1)
																		continue
																	end
																	return
																end
																v37.DarkbeardSummonUntil = os.clock() + 10
																v37.InventoryReadAt = -math.huge
																return
															end
															return
														end
														return
													end
													return
												end
												fn_2789(CFrame.new(3777.22266, 13.319315, -3496.96118))
												fn_1504("Waiting for DarkbeardArena.Summoner.Detection to load.", "darkbeard-map", 5)
												return
											end
											fn_2789(CFrame.new(3777.22266, 13.319315, -3496.96118))
											fn_1504("Waiting for DarkbeardArena.Summoner.Detection to load.", "darkbeard-map", 5)
											return
										end
									end
									fn_2789(CFrame.new(3777.22266, 13.319315, -3496.96118))
									fn_1504("Waiting for DarkbeardArena.Summoner.Detection to load.", "darkbeard-map", 5)
									return
								end
								fn_174("Soul Guitar: collect chests for Fist of Darkness")
								fn_3560()
								return
							end
							return
						end
						local function fn_156()
							local Lighting = game:GetService("Lighting")
							local Sky = Lighting:FindFirstChildOfClass("Sky")
							if Lighting:GetAttribute("MoonPhase") ~= 5 then
								if Sky then
									Sky = Sky.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431"
									if Sky then
										Sky = Lighting.ClockTime > 16
										if Sky then
											return Sky
										end
										return Lighting.ClockTime < 5
									end
									return Sky
								end
							else
								Sky = Lighting.ClockTime > 16
								if Sky then
									return Sky
								end
								return Lighting.ClockTime < 5
							end
							return Sky
						end
						local function fn_597(arg206)
							assert(arg206, "Required Haunted Castle puzzle part is unavailable")
							local getFullNameResult = arg206:GetFullName()
							local lastPuzzleClick = v37.LastPuzzleClick
							if not lastPuzzleClick then
								lastPuzzleClick = {}
							end
							v37.LastPuzzleClick = lastPuzzleClick
							local clockResult80 = os.clock()
							local v551 = v37.LastPuzzleClick[getFullNameResult]
							if not v551 then
								v551 = 0
							end
							if not (clockResult80 - v551 < 0.75) and fn_3074("SoulGuitar") then
								fn_3061(arg206)
								v37.LastPuzzleClick[getFullNameResult] = os.clock()
								v37.PuzzleReadAt = -math.huge
								return
							end
							return
						end
						local function fn_2238(p1, p2, p3, p4)
							if fn_3074("SoulGuitar") then
								if not (fn_1595(p1)) then
									return false
								end
							else
								return false
							end
							p1 = fn_3065()
							if p1 then
								if (p1.Position - p3.Position).Magnitude > 50 then
									return false
								end
							else
								return false
							end
							p1 = v37.SwampBring
							if if p1 then p1.Batch ~= v37.ZombieBatch else not p1 then
								p1 = {Batch = v37.ZombieBatch, Anchor = p3, NextAt = 0, Limit = 3}
								v37.SwampBring = p1
							end
							local x5 = os.clock()
							if x5 < p1.NextAt then
								return p1.Killing == true
							end
							p1.NextAt = x5 + 0.1
							local x6, x7 = v37.PuzzleCollision
							if x6 then
								x7 = x6
							else
								local x8, x9 = setmetatable, {__mode = "k"}
								x7 = x8({}, x9)
							end
							v37.PuzzleCollision = x7
							x7, x6 = ipairs, 0
							for x10, x11 in x7(p2) do
								local x12 = x11:FindFirstChild("HumanoidRootPart")
								if x10 <= p1.Limit and fn_1595(x11) and x12 and fn_2721(x11.Name) == "Living Zombie" and (x12.Position - p3.Position).Magnitude <= 500 then
									local x13, x14 = ipairs, table.pack(x11:GetDescendants())
									for x15, x16 in x13(table.unpack(x14, 1, x14.n)) do
										if x16:IsA("BasePart") then
											if v37.PuzzleCollision[x16] == nil then
												v37.PuzzleCollision[x16] = x16.CanCollide
											end
											x16.CanCollide = false
										end
									end
									x12.CFrame = p3 * CFrame.new(0, math.random(0, 2), math.random(0, 2))
								end
								x6 = if x10 <= 3 then if x12 then if fn_1595(x11) then if (x12.Position - p3.Position).Magnitude <= 12 then x6 + 1 else x6 else x6 else x6 else x6
							end
							if p1.Killing then
								return true
							end
							if p1.Limit == 3 then
								if x6 == 3 then
									p1.FirstAt = p1.FirstAt or x5
								else
									p1.FirstAt = nil
								end
								fn_174("Soul Guitar: gathering first 3 zombies; waiting 1.5s", true)
								if p1.FirstAt then
									if x5 - p1.FirstAt >= 1.5 then
										p1.Limit = 6
									end
								end
								return false
							end
							x6, x7 = ipairs, 0
							for x17, x18 in x6(p2) do
								x17 = x18:FindFirstChild("HumanoidRootPart")
								x7 = if fn_1595(x18) then if x17 then if (x17.Position - p3.Position).Magnitude <= 12 then x7 + 1 else x7 else x7 else x7
							end
							fn_174("Soul Guitar: gathered " .. x7 .. "/6 zombies", true)
							if x7 ~= 6 then
								p1.StableAt = nil
								return false
							end
							p1.StableAt = p1.StableAt or x5
							if x5 - p1.StableAt < 0.5 then
								return false
							end
							p1.Killing = true
							return true
						end
						local function fn_2669(arg207, arg208)
							local swampPreparation = v37.SwampPreparation
							if not swampPreparation then
								swampPreparation = {Phase = "Visit", Visited = {}, Count = 0}
								v37.SwampPreparation = swampPreparation
							end
							if swampPreparation.Phase ~= "Fight" then
								local v552 = fn_3065()
								if v552 then
									if not (swampPreparation.Phase ~= "Visit") then
										local target5 = swampPreparation.Target
										if target5 and not (fn_1595(target5) and not (swampPreparation.StartedAt and 0.5 <= os.clock() - swampPreparation.StartedAt)) then
											swampPreparation.Visited[target5] = true
											swampPreparation.Count = swampPreparation.Count + 1
											swampPreparation.Target = nil
											swampPreparation.StartedAt = nil
											v37.CombatFollow = nil
											v37.FastAttackTarget = nil
											v37.FastAttackTargets = nil
										end
										if not swampPreparation.Target then
											local v553, v554, v555 = ipairs(arg207)
											local v556 = math.huge
											for key63, value64 in v553, v554, v555 do
												local v557 = value64
												if swampPreparation.Visited[v557] then
													continue
												end
												local magnitude16 = (v557.HumanoidRootPart.Position - v552.Position).Magnitude
												if not (magnitude16 < v556) then
													continue
												end
												swampPreparation.Target = v557
												v556 = magnitude16
											end
										end
										if swampPreparation.Target then
											fn_174("Soul Guitar: visiting zombie " .. math.min(6, swampPreparation.Count + 1) .. "/6", true)
											v37.FastAttackTargets = {swampPreparation.Target}
											fn_724(swampPreparation.Target)
											if v37.CombatFollow and v37.CombatFollow.Target == swampPreparation.Target and (swampPreparation.Target.HumanoidRootPart.Position - v552.Position).Magnitude <= 60 then
												local startedAt = swampPreparation.StartedAt
												if not startedAt then
													startedAt = os.clock()
												end
												swampPreparation.StartedAt = startedAt
											end
											return false
										end
										swampPreparation.Phase = "Gather"
										v37.CombatFollow = nil
										v37.FastAttackTarget = nil
										v37.FastAttackTargets = nil
									end
									fn_174("Soul Guitar: returning to swamp centre to gather zombies", true)
									if not (10 < (v552.Position - (arg208 * CFrame.new(0, 20, 0)).Position).Magnitude) then
										fn_3039()
										v37.SwampBring = nil
										swampPreparation.Phase = "Fight"
										return true
									end
									fn_2789(arg208 * CFrame.new(0, 20, 0))
								end
								return false
							end
							return true
						end
						local function fn_3297()
							local Enemies4 = workspace:FindFirstChild("Enemies")
							local v558 = fn_3065()
							if Enemies4 and v558 then
								local swamp = tbl34.Swamp
								local tbl61, key64, value65, v559, tbl62, key65, value66, key66, value67, v560, HumanoidRootPart7, v561, v562, v563, v564, v565, key67, value68, v566, magnitude17, key68, value69, v567
								if v37.ZombieBatch then
									tbl61 = {}
									if v37.ZombieBatch then
										for it25, it26 in ipairs(v37.ZombieBatch) do
											key64 = it25
											value65 = it26
											v559 = value65
											if v559.Parent ~= Enemies4 or not fn_1595(v559) then
												continue
											end
											tbl61[#tbl61 + 1] = v559
										end
										if #tbl61 ~= 0 then
											if not (not (#tbl61 < 6) or v37.SwampBring and v37.SwampBring.Killing) then
												tbl62 = {}
												for it27, it28 in ipairs(tbl61) do
													key65 = it27
													value66 = it28
													tbl62[value66] = true
												end
												for it29, it30 in ipairs(Enemies4:GetChildren()) do
													key66 = it29
													value67 = it30
													v560 = value67
													HumanoidRootPart7 = v560:FindFirstChild("HumanoidRootPart")
													if not (#tbl61 < 6) or tbl62[v560] or not (fn_1595(v560) and HumanoidRootPart7) or (fn_2721(v560.Name) ~= "Living Zombie" or not ((HumanoidRootPart7.Position - swamp.Position).Magnitude < 500)) then
														continue
													end
													tbl61[#tbl61 + 1] = v560
													tbl62[v560] = true
												end
												v37.CombatFollow = nil
												v37.FastAttackTarget = nil
												v37.FastAttackTargets = nil
												if not (#tbl61 < 6) then
													v37.ZombieBatch = tbl61
													v37.SwampBring = nil
													v37.SwampPreparation = nil
													if fn_2669(tbl61, swamp) then
														fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
														if fn_2238(tbl61[1], tbl61, swamp, true) then
															v561, v562, v563 = ipairs(tbl61)
															v564 = nil
															v565 = 60
															for it31, it32 in v561, v562, v563 do
																key67 = it31
																value68 = it32
																v566 = value68
																magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
																if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
																	continue
																end
																v564 = v566
																v565 = magnitude17
															end
															if v564 then
																v37.FastAttackTargets = tbl61
																fn_724(v564)
																return
															end
															v37.CombatFollow = nil
															v37.FastAttackTarget = nil
															v37.FastAttackTargets = nil
															fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
															return
														end
														v37.CombatFollow = nil
														v37.FastAttackTarget = nil
														v37.FastAttackTargets = nil
														return
													end
													return
												end
												fn_174("Soul Guitar: waiting for missing zombie to spawn (" .. #tbl61 .. "/6)", true)
												return
											end
											if fn_2669(tbl61, swamp) then
												fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
												if fn_2238(tbl61[1], tbl61, swamp, true) then
													v561, v562, v563 = ipairs(tbl61)
													v564 = nil
													v565 = 60
													for it33, it34 in v561, v562, v563 do
														key67 = it33
														value68 = it34
														v566 = value68
														magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
														if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
															continue
														end
														v564 = v566
														v565 = magnitude17
													end
													if v564 then
														v37.FastAttackTargets = tbl61
														fn_724(v564)
														return
													end
													v37.CombatFollow = nil
													v37.FastAttackTarget = nil
													v37.FastAttackTargets = nil
													fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
													return
												end
												v37.CombatFollow = nil
												v37.FastAttackTarget = nil
												v37.FastAttackTargets = nil
												return
											end
											return
										end
										fn_1324()
										fn_3084()
										v37.PuzzleReadAt = -math.huge
										return
									end
									for it35, it36 in ipairs(Enemies4:GetChildren()) do
										key68 = it35
										value69 = it36
										v567 = value69
										if fn_1595(v567) and not (fn_2721(v567.Name) ~= "Living Zombie" or not ((v567.HumanoidRootPart.Position - swamp.Position).Magnitude < 500)) then
											tbl61[#tbl61 + 1] = v567
											continue
										end
									end
									if not (#tbl61 < 6) then
										table.sort(tbl61, function(arg209, arg210)
											return arg209.Humanoid.Health > arg210.Humanoid.Health
										end)
										while 6 < #tbl61 do
											table.remove(tbl61)
										end
										v37.ZombieBatch = tbl61
										if not (not (#tbl61 < 6) or v37.SwampBring and v37.SwampBring.Killing) then
											tbl62 = {}
											for it37, it38 in ipairs(tbl61) do
												key65 = it37
												value66 = it38
												tbl62[value66] = true
											end
											for it39, it40 in ipairs(Enemies4:GetChildren()) do
												key66 = it39
												value67 = it40
												v560 = value67
												HumanoidRootPart7 = v560:FindFirstChild("HumanoidRootPart")
												if not (#tbl61 < 6) or tbl62[v560] or not (fn_1595(v560) and HumanoidRootPart7) or (fn_2721(v560.Name) ~= "Living Zombie" or not ((HumanoidRootPart7.Position - swamp.Position).Magnitude < 500)) then
													continue
												end
												tbl61[#tbl61 + 1] = v560
												tbl62[v560] = true
											end
											v37.CombatFollow = nil
											v37.FastAttackTarget = nil
											v37.FastAttackTargets = nil
											if not (#tbl61 < 6) then
												v37.ZombieBatch = tbl61
												v37.SwampBring = nil
												v37.SwampPreparation = nil
												if fn_2669(tbl61, swamp) then
													fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
													if fn_2238(tbl61[1], tbl61, swamp, true) then
														v561, v562, v563 = ipairs(tbl61)
														v564 = nil
														v565 = 60
														for it41, it42 in v561, v562, v563 do
															key67 = it41
															value68 = it42
															v566 = value68
															magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
															if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
																continue
															end
															v564 = v566
															v565 = magnitude17
														end
														if v564 then
															v37.FastAttackTargets = tbl61
															fn_724(v564)
															return
														end
														v37.CombatFollow = nil
														v37.FastAttackTarget = nil
														v37.FastAttackTargets = nil
														fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
														return
													end
													v37.CombatFollow = nil
													v37.FastAttackTarget = nil
													v37.FastAttackTargets = nil
													return
												end
												return
											end
											fn_174("Soul Guitar: waiting for missing zombie to spawn (" .. #tbl61 .. "/6)", true)
											return
										end
										if fn_2669(tbl61, swamp) then
											fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
											if fn_2238(tbl61[1], tbl61, swamp, true) then
												v561, v562, v563 = ipairs(tbl61)
												v564 = nil
												v565 = 60
												for it43, it44 in v561, v562, v563 do
													key67 = it43
													value68 = it44
													v566 = value68
													magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
													if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
														continue
													end
													v564 = v566
													v565 = magnitude17
												end
												if v564 then
													v37.FastAttackTargets = tbl61
													fn_724(v564)
													return
												end
												v37.CombatFollow = nil
												v37.FastAttackTarget = nil
												v37.FastAttackTargets = nil
												fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
												return
											end
											v37.CombatFollow = nil
											v37.FastAttackTarget = nil
											v37.FastAttackTargets = nil
											return
										end
										return
									end
									fn_1324()
									fn_3084()
									fn_174("Soul Guitar: waiting for six zombies (" .. #tbl61 .. "/6)")
									fn_1504("Swamp puzzle: waiting for six living zombies before attacking.", "swamp-zombies", 5)
									return
								else
									if not (50 < (v558.Position - swamp.Position).Magnitude) then
										tbl61 = {}
										if v37.ZombieBatch then
											for it45, it46 in ipairs(v37.ZombieBatch) do
												key64 = it45
												value65 = it46
												v559 = value65
												if v559.Parent ~= Enemies4 or not fn_1595(v559) then
													continue
												end
												tbl61[#tbl61 + 1] = v559
											end
											if #tbl61 ~= 0 then
												if not (not (#tbl61 < 6) or v37.SwampBring and v37.SwampBring.Killing) then
													tbl62 = {}
													for it47, it48 in ipairs(tbl61) do
														key65 = it47
														value66 = it48
														tbl62[value66] = true
													end
													for it49, it50 in ipairs(Enemies4:GetChildren()) do
														key66 = it49
														value67 = it50
														v560 = value67
														HumanoidRootPart7 = v560:FindFirstChild("HumanoidRootPart")
														if not (#tbl61 < 6) or tbl62[v560] or not (fn_1595(v560) and HumanoidRootPart7) or (fn_2721(v560.Name) ~= "Living Zombie" or not ((HumanoidRootPart7.Position - swamp.Position).Magnitude < 500)) then
															continue
														end
														tbl61[#tbl61 + 1] = v560
														tbl62[v560] = true
													end
													v37.CombatFollow = nil
													v37.FastAttackTarget = nil
													v37.FastAttackTargets = nil
													if not (#tbl61 < 6) then
														v37.ZombieBatch = tbl61
														v37.SwampBring = nil
														v37.SwampPreparation = nil
														if fn_2669(tbl61, swamp) then
															fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
															if fn_2238(tbl61[1], tbl61, swamp, true) then
																v561, v562, v563 = ipairs(tbl61)
																v564 = nil
																v565 = 60
																for it51, it52 in v561, v562, v563 do
																	key67 = it51
																	value68 = it52
																	v566 = value68
																	magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
																	if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
																		continue
																	end
																	v564 = v566
																	v565 = magnitude17
																end
																if v564 then
																	v37.FastAttackTargets = tbl61
																	fn_724(v564)
																	return
																end
																v37.CombatFollow = nil
																v37.FastAttackTarget = nil
																v37.FastAttackTargets = nil
																fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
																return
															end
															v37.CombatFollow = nil
															v37.FastAttackTarget = nil
															v37.FastAttackTargets = nil
															return
														end
														return
													end
													fn_174("Soul Guitar: waiting for missing zombie to spawn (" .. #tbl61 .. "/6)", true)
													return
												end
												if fn_2669(tbl61, swamp) then
													fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
													if fn_2238(tbl61[1], tbl61, swamp, true) then
														v561, v562, v563 = ipairs(tbl61)
														v564 = nil
														v565 = 60
														for it53, it54 in v561, v562, v563 do
															key67 = it53
															value68 = it54
															v566 = value68
															magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
															if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
																continue
															end
															v564 = v566
															v565 = magnitude17
														end
														if v564 then
															v37.FastAttackTargets = tbl61
															fn_724(v564)
															return
														end
														v37.CombatFollow = nil
														v37.FastAttackTarget = nil
														v37.FastAttackTargets = nil
														fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
														return
													end
													v37.CombatFollow = nil
													v37.FastAttackTarget = nil
													v37.FastAttackTargets = nil
													return
												end
												return
											end
											fn_1324()
											fn_3084()
											v37.PuzzleReadAt = -math.huge
											return
										end
										for it55, it56 in ipairs(Enemies4:GetChildren()) do
											key68 = it55
											value69 = it56
											v567 = value69
											if fn_1595(v567) and not (fn_2721(v567.Name) ~= "Living Zombie" or not ((v567.HumanoidRootPart.Position - swamp.Position).Magnitude < 500)) then
												tbl61[#tbl61 + 1] = v567
												continue
											end
										end
										if not (#tbl61 < 6) then
											table.sort(tbl61, function(arg211, arg212)
												return arg211.Humanoid.Health > arg212.Humanoid.Health
											end)
											while 6 < #tbl61 do
												table.remove(tbl61)
											end
											v37.ZombieBatch = tbl61
											if not (not (#tbl61 < 6) or v37.SwampBring and v37.SwampBring.Killing) then
												tbl62 = {}
												for it57, it58 in ipairs(tbl61) do
													key65 = it57
													value66 = it58
													tbl62[value66] = true
												end
												for it59, it60 in ipairs(Enemies4:GetChildren()) do
													key66 = it59
													value67 = it60
													v560 = value67
													HumanoidRootPart7 = v560:FindFirstChild("HumanoidRootPart")
													if not (#tbl61 < 6) or tbl62[v560] or not (fn_1595(v560) and HumanoidRootPart7) or (fn_2721(v560.Name) ~= "Living Zombie" or not ((HumanoidRootPart7.Position - swamp.Position).Magnitude < 500)) then
														continue
													end
													tbl61[#tbl61 + 1] = v560
													tbl62[v560] = true
												end
												v37.CombatFollow = nil
												v37.FastAttackTarget = nil
												v37.FastAttackTargets = nil
												if not (#tbl61 < 6) then
													v37.ZombieBatch = tbl61
													v37.SwampBring = nil
													v37.SwampPreparation = nil
													if fn_2669(tbl61, swamp) then
														fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
														if fn_2238(tbl61[1], tbl61, swamp, true) then
															v561, v562, v563 = ipairs(tbl61)
															v564 = nil
															v565 = 60
															for it61, it62 in v561, v562, v563 do
																key67 = it61
																value68 = it62
																v566 = value68
																magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
																if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
																	continue
																end
																v564 = v566
																v565 = magnitude17
															end
															if v564 then
																v37.FastAttackTargets = tbl61
																fn_724(v564)
																return
															end
															v37.CombatFollow = nil
															v37.FastAttackTarget = nil
															v37.FastAttackTargets = nil
															fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
															return
														end
														v37.CombatFollow = nil
														v37.FastAttackTarget = nil
														v37.FastAttackTargets = nil
														return
													end
													return
												end
												fn_174("Soul Guitar: waiting for missing zombie to spawn (" .. #tbl61 .. "/6)", true)
												return
											end
											if fn_2669(tbl61, swamp) then
												fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
												if fn_2238(tbl61[1], tbl61, swamp, true) then
													v561, v562, v563 = ipairs(tbl61)
													v564 = nil
													v565 = 60
													for it63, it64 in v561, v562, v563 do
														key67 = it63
														value68 = it64
														v566 = value68
														magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
														if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
															continue
														end
														v564 = v566
														v565 = magnitude17
													end
													if v564 then
														v37.FastAttackTargets = tbl61
														fn_724(v564)
														return
													end
													v37.CombatFollow = nil
													v37.FastAttackTarget = nil
													v37.FastAttackTargets = nil
													fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
													return
												end
												v37.CombatFollow = nil
												v37.FastAttackTarget = nil
												v37.FastAttackTargets = nil
												return
											end
											return
										end
										fn_1324()
										fn_3084()
										fn_174("Soul Guitar: waiting for six zombies (" .. #tbl61 .. "/6)")
										fn_1504("Swamp puzzle: waiting for six living zombies before attacking.", "swamp-zombies", 5)
										return
									end
									fn_1324()
									fn_2789(swamp * CFrame.new(0, 20, 0))
									return
								end
								if not (not (#tbl61 < 6) or v37.SwampBring and v37.SwampBring.Killing) then
									tbl62 = {}
									for it65, it66 in ipairs(tbl61) do
										key65 = it65
										value66 = it66
										tbl62[value66] = true
									end
									for it67, it68 in ipairs(Enemies4:GetChildren()) do
										key66 = it67
										value67 = it68
										v560 = value67
										HumanoidRootPart7 = v560:FindFirstChild("HumanoidRootPart")
										if not (#tbl61 < 6) or tbl62[v560] or not (fn_1595(v560) and HumanoidRootPart7) or (fn_2721(v560.Name) ~= "Living Zombie" or not ((HumanoidRootPart7.Position - swamp.Position).Magnitude < 500)) then
											continue
										end
										tbl61[#tbl61 + 1] = v560
										tbl62[v560] = true
									end
									v37.CombatFollow = nil
									v37.FastAttackTarget = nil
									v37.FastAttackTargets = nil
									if not (#tbl61 < 6) then
										v37.ZombieBatch = tbl61
										v37.SwampBring = nil
										v37.SwampPreparation = nil
										if fn_2669(tbl61, swamp) then
											fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
											if fn_2238(tbl61[1], tbl61, swamp, true) then
												v561, v562, v563 = ipairs(tbl61)
												v564 = nil
												v565 = 60
												for it69, it70 in v561, v562, v563 do
													key67 = it69
													value68 = it70
													v566 = value68
													magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
													if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
														continue
													end
													v564 = v566
													v565 = magnitude17
												end
												if v564 then
													v37.FastAttackTargets = tbl61
													fn_724(v564)
													return
												end
												v37.CombatFollow = nil
												v37.FastAttackTarget = nil
												v37.FastAttackTargets = nil
												fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
												return
											end
											v37.CombatFollow = nil
											v37.FastAttackTarget = nil
											v37.FastAttackTargets = nil
											return
										end
										return
									end
									fn_174("Soul Guitar: waiting for missing zombie to spawn (" .. #tbl61 .. "/6)", true)
									return
								end
								if fn_2669(tbl61, swamp) then
									fn_174("Soul Guitar: fighting swamp zombies (" .. #tbl61 .. " remaining)", true)
									if fn_2238(tbl61[1], tbl61, swamp, true) then
										v561, v562, v563 = ipairs(tbl61)
										v564 = nil
										v565 = 60
										for it71, it72 in v561, v562, v563 do
											key67 = it71
											value68 = it72
											v566 = value68
											magnitude17 = (v566.HumanoidRootPart.Position - v558.Position).Magnitude
											if not (magnitude17 <= 60) or v564 and not (magnitude17 < v565) then
												continue
											end
											v564 = v566
											v565 = magnitude17
										end
										if v564 then
											v37.FastAttackTargets = tbl61
											fn_724(v564)
											return
										end
										v37.CombatFollow = nil
										v37.FastAttackTarget = nil
										v37.FastAttackTargets = nil
										fn_174("Soul Guitar: waiting for zombies to gather at swamp centre", true)
										return
									end
									v37.CombatFollow = nil
									v37.FastAttackTarget = nil
									v37.FastAttackTargets = nil
									return
								end
							end
							return
						end
						local function fn_1664(arg213)
							if arg213 then
								local v568, v569, v570 = ipairs(tbl33)
								local v571 = nil
								for key69, value70 in v568, v569, v570 do
									local v572 = value70
									if arg213[v572] ~= true then
										v571 = v572
										break
									end
									v571 = nil
								end
								if v571 then
									if v571 ~= "Swamp" then
										fn_174("Soul Guitar puzzle: " .. v571)
										fn_1324()
										local lab = tbl34[v571]
										if not lab then
											lab = tbl34.Lab
										end
										if fn_2789(lab) then
											local clockResult81 = os.clock()
											local puzzleAdvance = v37.LastRemote.PuzzleAdvance
											if not puzzleAdvance then
												puzzleAdvance = 0
											end
											local Map8, Lab_Puzzle, key70, value71, v573, findFirstChildResult6, Tablet, key71, value72, v574, findFirstChildResult7, Line, Trophies, key72, value73, v575, v576, findFirstChildResult8, findFirstChildResult9, Line2, v577, v578, v579, v580, v581, v582, tbl63, placardIndex, placardIndex2, findFirstChildResult10
											if not (not (3 <= clockResult81 - puzzleAdvance) or not fn_3074("SoulGuitar")) then
												v37.LastRemote.PuzzleAdvance = os.clock()
												fn_2713("GuitarPuzzleProgress", v571)
												v37.PuzzleReadAt = -math.huge
												local v583 = fn_2378(true)
												if fn_3074("SoulGuitar") and not (v583 and v583[v571] == true) then
													if v571 ~= "Ghost" then
														Map8 = workspace:FindFirstChild("Map")
														if Map8 then
															Map8 = Map8:FindFirstChild("Haunted Castle")
														end
														assert(Map8, "Map.Haunted Castle has not loaded at the puzzle location")
														if v571 ~= "Gravestones" then
															if v571 ~= "Trophies" then
																if v571 ~= "Pipes" then
																	return
																end
																Lab_Puzzle = Map8:FindFirstChild("Lab Puzzle")
																if Lab_Puzzle then
																	Lab_Puzzle = Lab_Puzzle:FindFirstChild("ColorFloor")
																	if Lab_Puzzle then
																		Lab_Puzzle = Lab_Puzzle:FindFirstChild("Model")
																	end
																	assert(Lab_Puzzle, "Haunted Castle Lab Puzzle.ColorFloor.Model is unavailable")
																else
																	assert(Lab_Puzzle, "Haunted Castle Lab Puzzle.ColorFloor.Model is unavailable")
																end
																for it73, it74 in pairs(tbl37) do
																	key70 = it73
																	value71 = it74
																	v573 = key70
																	findFirstChildResult6 = Lab_Puzzle:FindFirstChild(v573)
																	assert(findFirstChildResult6, "Pipe floor tile is unavailable: " .. v573)
																	if findFirstChildResult6.BrickColor.Name ~= value71 then
																		fn_597(findFirstChildResult6)
																		return
																	end
																end
																return
															end
															Tablet = Map8:FindFirstChild("Tablet")
															assert(Tablet, "Haunted Castle Tablet is unavailable")
															for it75, it76 in ipairs(tbl35) do
																key71 = it75
																value72 = it76
																v574 = value72
																findFirstChildResult7 = Tablet:FindFirstChild(v574)
																if findFirstChildResult7 then
																	Line = findFirstChildResult7:FindFirstChild("Line")
																else
																	Line = findFirstChildResult7
																end
																assert(Line, "Blank tablet Line is unavailable: " .. v574)
																if not (0.05 < math.abs(Line.Position.X + 9707.863)) then
																	continue
																end
																fn_597(findFirstChildResult7)
																return
															end
															Trophies = Map8:FindFirstChild("Trophies")
															if Trophies then
																Trophies = Trophies:FindFirstChild("Quest")
															end
															assert(Trophies, "Haunted Castle Trophies.Quest is unavailable")
															for it77, it78 in pairs(tbl36) do
																key72 = it77
																value73 = it78
																v575 = key72
																v576 = value73
																findFirstChildResult8 = Trophies:FindFirstChild(v576)
																if findFirstChildResult8 then
																	findFirstChildResult8 = findFirstChildResult8:FindFirstChild("Handle")
																end
																findFirstChildResult9 = Tablet:FindFirstChild(v575)
																if findFirstChildResult9 then
																	Line2 = findFirstChildResult9:FindFirstChild("Line")
																else
																	Line2 = findFirstChildResult9
																end
																if findFirstChildResult8 then
																	v577 = Line2
																else
																	v577 = findFirstChildResult8
																end
																assert(v577, "Trophy handle/tablet Line is unavailable: " .. v576)
																v578, v579, v580, v581 = findFirstChildResult8.CFrame:GetComponents()
																if math.abs(v581) > 0.9 then
																	v582 = 90
																else
																	v582 = 0
																end
																if not (0.1 < math.abs(Line2.Rotation.Z % 180 - v582)) then
																	continue
																end
																fn_597(findFirstChildResult9)
																return
															end
															return
														end
														tbl63 = {"Right", "Right", "Left", "Right", "Left", "Left", "Left"}
														placardIndex = v37.PlacardIndex
														if not placardIndex then
															placardIndex = 1
														end
														v37.PlacardIndex = placardIndex
														placardIndex2 = v37.PlacardIndex
														findFirstChildResult10 = Map8:FindFirstChild("Placard" .. placardIndex2)
														if findFirstChildResult10 then
															findFirstChildResult10 = findFirstChildResult10:FindFirstChild(tbl63[placardIndex2])
														end
														fn_597(findFirstChildResult10)
														v37.PlacardIndex = placardIndex2 % #tbl63 + 1
														return
													end
													return
												end
												return
											end
											if v571 ~= "Ghost" then
												Map8 = workspace:FindFirstChild("Map")
												if Map8 then
													Map8 = Map8:FindFirstChild("Haunted Castle")
												end
												assert(Map8, "Map.Haunted Castle has not loaded at the puzzle location")
												if v571 ~= "Gravestones" then
													if v571 ~= "Trophies" then
														if v571 ~= "Pipes" then
															return
														end
														Lab_Puzzle = Map8:FindFirstChild("Lab Puzzle")
														if Lab_Puzzle then
															Lab_Puzzle = Lab_Puzzle:FindFirstChild("ColorFloor")
															if Lab_Puzzle then
																Lab_Puzzle = Lab_Puzzle:FindFirstChild("Model")
															end
															assert(Lab_Puzzle, "Haunted Castle Lab Puzzle.ColorFloor.Model is unavailable")
														else
															assert(Lab_Puzzle, "Haunted Castle Lab Puzzle.ColorFloor.Model is unavailable")
														end
														for it79, it80 in pairs(tbl37) do
															key70 = it79
															value71 = it80
															v573 = key70
															findFirstChildResult6 = Lab_Puzzle:FindFirstChild(v573)
															assert(findFirstChildResult6, "Pipe floor tile is unavailable: " .. v573)
															if findFirstChildResult6.BrickColor.Name ~= value71 then
																fn_597(findFirstChildResult6)
																return
															end
														end
														return
													end
													Tablet = Map8:FindFirstChild("Tablet")
													assert(Tablet, "Haunted Castle Tablet is unavailable")
													for it81, it82 in ipairs(tbl35) do
														key71 = it81
														value72 = it82
														v574 = value72
														findFirstChildResult7 = Tablet:FindFirstChild(v574)
														if findFirstChildResult7 then
															Line = findFirstChildResult7:FindFirstChild("Line")
														else
															Line = findFirstChildResult7
														end
														assert(Line, "Blank tablet Line is unavailable: " .. v574)
														if not (0.05 < math.abs(Line.Position.X + 9707.863)) then
															continue
														end
														fn_597(findFirstChildResult7)
														return
													end
													Trophies = Map8:FindFirstChild("Trophies")
													if Trophies then
														Trophies = Trophies:FindFirstChild("Quest")
													end
													assert(Trophies, "Haunted Castle Trophies.Quest is unavailable")
													for it83, it84 in pairs(tbl36) do
														key72 = it83
														value73 = it84
														v575 = key72
														v576 = value73
														findFirstChildResult8 = Trophies:FindFirstChild(v576)
														if findFirstChildResult8 then
															findFirstChildResult8 = findFirstChildResult8:FindFirstChild("Handle")
														end
														findFirstChildResult9 = Tablet:FindFirstChild(v575)
														if findFirstChildResult9 then
															Line2 = findFirstChildResult9:FindFirstChild("Line")
														else
															Line2 = findFirstChildResult9
														end
														if findFirstChildResult8 then
															v577 = Line2
														else
															v577 = findFirstChildResult8
														end
														assert(v577, "Trophy handle/tablet Line is unavailable: " .. v576)
														v578, v579, v580, v581 = findFirstChildResult8.CFrame:GetComponents()
														if math.abs(v581) > 0.9 then
															v582 = 90
														else
															v582 = 0
														end
														if not (0.1 < math.abs(Line2.Rotation.Z % 180 - v582)) then
															continue
														end
														fn_597(findFirstChildResult9)
														return
													end
													return
												end
												tbl63 = {"Right", "Right", "Left", "Right", "Left", "Left", "Left"}
												placardIndex = v37.PlacardIndex
												if not placardIndex then
													placardIndex = 1
												end
												v37.PlacardIndex = placardIndex
												placardIndex2 = v37.PlacardIndex
												findFirstChildResult10 = Map8:FindFirstChild("Placard" .. placardIndex2)
												if findFirstChildResult10 then
													findFirstChildResult10 = findFirstChildResult10:FindFirstChild(tbl63[placardIndex2])
												end
												fn_597(findFirstChildResult10)
												v37.PlacardIndex = placardIndex2 % #tbl63 + 1
												return
											end
											return
										end
										return
									end
									fn_3297()
									return
								end
							else
								fn_1324()
								if fn_156() then
									fn_174("start Soul Guitar gravestone event")
									if fn_2789(tbl34.Grave) then
										local clockResult82 = os.clock()
										local gravestoneStart = v37.LastRemote.GravestoneStart
										if not gravestoneStart then
											gravestoneStart = 0
										end
										if clockResult82 - gravestoneStart >= 5 and fn_3074("SoulGuitar") then
											v37.LastRemote.GravestoneStart = os.clock()
											fn_2713("gravestoneEvent", 2)
											if fn_3074("SoulGuitar") then
												fn_2713("gravestoneEvent", 2, true)
												v37.PuzzleReadAt = -math.huge
												return
											end
											return
										end
										return
									end
									return
								end
								fn_3084()
								fn_174("Soul Guitar: wait for full moon at night")
								fn_1504("Soul Guitar puzzle needs a full moon at night; searching another server.", "soul-moon", 5)
								fn_3378("moon")
							end
							return
						end
						local function fn_2346()
							if not (v37.Busy or not fn_3074("Cyborg")) then
								local v584, v585, clockResult83, lastErrorLog
								if v37.HopPending then
									local clockResult84 = os.clock()
									local hop2 = v37.LastRemote.Hop
									if not hop2 then
										hop2 = 0
									end
									if not (clockResult84 - hop2 < 20) then
										v37.HopPending = false
										if not (os.clock() < v37.NextAction) then
											v37.NextAction = os.clock() + tbl3.ActionDelay
											v37.Busy = true
											v584, v585 = xpcall(function()
												local v586 = fn_1131()
												if fn_3074("Cyborg") then
													if v586 then
														v37.CoreBrainSubmissionAwaiting = false
														fn_174("Cyborg already owned")
														fn_1324()
														fn_3084()
														fn_1504("Cyborg Race is already owned.", "owned", 5)
													else
														local character29 = localPlayer.Character
														local Humanoid13
														if character29 then
															Humanoid13 = character29:FindFirstChildOfClass("Humanoid")
														else
															Humanoid13 = character29
														end
														if fn_3065() and Humanoid13 and not (Humanoid13.Health <= 0) then
															if v37.CoreBrainSubmissionAwaiting then
																if fn_972("Core Brain") then
																	v37.CoreBrainSubmissionAwaiting = false
																	v37.CoreBrainSubmissionUntil = nil
																	v37.LastRaceCheck = -math.huge
																	v37.LastRaceCheckOk = false
																else
																	local clockResult85 = os.clock()
																	local coreBrainSubmissionUntil = v37.CoreBrainSubmissionUntil
																	if not coreBrainSubmissionUntil then
																		coreBrainSubmissionUntil = 0
																	end
																	if clockResult85 >= coreBrainSubmissionUntil then
																		v37.CoreBrainSubmissionAwaiting = false
																		v37.CoreBrainSubmissionUntil = nil
																		v37.LastRaceCheck = -math.huge
																		v37.LastRaceCheckOk = false
																	else
																		fn_174("verify Core Brain submission")
																		fn_1324()
																		fn_3084()
																		fn_1504("Waiting for server confirmation of Core Brain submission.", "core-brain-check", 5)
																	end
																end
															elseif fn_2190() then
																if fn_2734() and fn_3065() and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
																	local v587 = fn_2552()
																	if v587 then
																		if fn_972("Core Brain") then
																			fn_174("submit Core Brain and buy Cyborg")
																			fn_1324()
																			fn_3084()
																			if 14 < (fn_3065().Position - newResult5.Position).Magnitude then
																				fn_2789(newResult5)
																			else
																				local clockResult86 = os.clock()
																				local submit = v37.LastRemote.Submit
																				if not submit then
																					submit = 0
																				end
																				if 1 <= clockResult86 - submit then
																					local v588 = fn_3065()
																					local jobId5 = game.JobId
																					if fn_817("Core Brain") then
																						task.wait(0.4)
																						if fn_3074("Cyborg") and localPlayer.Character == character29 and (not (Humanoid13.Health <= 0) and fn_3065() == v588) and game.JobId == jobId5 then
																							if fn_972("Core Brain") then
																								fn_3131("Core Brain was not consumed by RaidSummon; will retry.")
																							else
																								v37.CoreBrainSubmissionAwaiting = true
																								v37.CoreBrainSubmissionUntil = os.clock() + 10
																								v37.LastRaceCheck = -math.huge
																								v37.LastRaceCheckOk = false
																								v37.LastRemote.Submit = os.clock()
																								fn_3131("Core Brain consumed; waiting for CyborgTrainer Check=true.")
																							end
																						end
																					end
																				end
																			end
																		else
																			local v589 = fn_795()
																			if fn_3074("Cyborg") then
																				local v590
																				if v589 then
																					local v591 = fn_925()
																					if v591 then
																						v37.LawSummon = nil
																						v37.LawRewardUntil = os.clock() + 3
																						fn_174("fight Order for Core Brain")
																						fn_407(v591)
																					else
																						fn_1324()
																						fn_3084()
																						local lawSummon = v37.LawSummon
																						if lawSummon and lawSummon.JobId == game.JobId and not (lawSummon.Character ~= character29 or not (os.clock() < lawSummon.Until)) then
																							fn_174("Cyborg: waiting for Order to spawn (" .. math.ceil(lawSummon.Until - os.clock()) .. "s)")
																						else
																							v37.LawSummon = nil
																							local clockResult87 = os.clock()
																							local lawRewardUntil = v37.LawRewardUntil
																							local clockResult88, summon, v592, lastRemote2, clockResult89, v593, bandResult, bandResult2, bandResult3, v594, bandResult4, bandResult5, bandResult6, v595
																							if lawRewardUntil then
																								if clockResult87 < lawRewardUntil then
																									fn_174("Cyborg: waiting for Core Brain reward")
																								elseif fn_972("Microchip") then
																									fn_174("summon Order")
																									if 14 < (fn_3065().Position - newResult5.Position).Magnitude then
																										fn_2789(newResult5)
																									else
																										clockResult88 = os.clock()
																										summon = v37.LastRemote.Summon
																										if not summon then
																											summon = 0
																										end
																										if 5 <= clockResult88 - summon then
																											assert(fn_1027("Microchip"), "Microchip could not be equipped")
																											task.wait(0.3)
																											v592 = fn_3065()
																											if fn_3074("Cyborg") and localPlayer.Character == character29 and (not (Humanoid13.Health <= 0) and v592) and (fn_972("Microchip") and character29:FindFirstChild("Microchip") and not (14 < (v592.Position - newResult5.Position).Magnitude)) then
																												fn_3061(v587)
																												lastRemote2 = v37.LastRemote
																												clockResult89 = os.clock()
																												if not (clockResult88 % 4294967296 ~= clockResult88 % 4294967296) then
																													v593 = clockResult88 % 4294967296 - clockResult88 % 4294967296 % 1
																													bandResult = bit32.band(v593, 4294967295)
																													bandResult2 = bit32.band(bandResult, 65535)
																													bandResult3 = bit32.band(0 * bandResult2 + bit32.lshift(bit32.band(0 * bit32.rshift(bandResult, 16) + 32768 * bandResult2, 65535), 16), 4294967295)
																													if not (bandResult3 % 4294967296 ~= bandResult3 % 4294967296) then
																														v594 = bandResult3 % 4294967296 - bandResult3 % 4294967296 % 1
																														bandResult4 = bit32.band(bit32.bxor(v593, 511821482), 4294967295)
																														bandResult5 = bit32.band(bandResult4, 65535)
																														bandResult6 = bit32.band(0 * bandResult5 + bit32.lshift(bit32.band(0 * bit32.rshift(bandResult4, 16) + 32768 * bandResult5, 65535), 16), 4294967295)
																														if not (bandResult6 % 4294967296 ~= bandResult6 % 4294967296) then
																															v595 = 4223916510 + (3355442112 + (v594 + (bandResult6 % 4294967296 - bandResult6 % 4294967296 % 1)))
																															if not (v595 % 4294967296 ~= v595 % 4294967296) then
																																lastRemote2.Summon = clockResult89
																																v37.LawSummon = {
																																	JobId = game.JobId,
																																	Character = character29,
																																	Until = os.clock() + 10,
																																}
																															end
																														end
																													end
																												end
																											end
																										end
																									end
																								else
																									fn_174("buy Law Microchip")
																									v590 = fn_3005
																									v590()
																								end
																							elseif not (clockResult87 < 0) then
																								if fn_972("Microchip") then
																									fn_174("summon Order")
																									if 14 < (fn_3065().Position - newResult5.Position).Magnitude then
																										fn_2789(newResult5)
																									else
																										clockResult88 = os.clock()
																										summon = v37.LastRemote.Summon
																										if not summon then
																											summon = 0
																										end
																										if 5 <= clockResult88 - summon then
																											assert(fn_1027("Microchip"), "Microchip could not be equipped")
																											task.wait(0.3)
																											v592 = fn_3065()
																											if fn_3074("Cyborg") and localPlayer.Character == character29 and (not (Humanoid13.Health <= 0) and v592) and (fn_972("Microchip") and character29:FindFirstChild("Microchip") and not (14 < (v592.Position - newResult5.Position).Magnitude)) then
																												fn_3061(v587)
																												lastRemote2 = v37.LastRemote
																												clockResult89 = os.clock()
																												if not (clockResult88 % 4294967296 ~= clockResult88 % 4294967296) then
																													v593 = clockResult88 % 4294967296 - clockResult88 % 4294967296 % 1
																													bandResult = bit32.band(v593, 4294967295)
																													bandResult2 = bit32.band(bandResult, 65535)
																													bandResult3 = bit32.band(0 * bandResult2 + bit32.lshift(bit32.band(0 * bit32.rshift(bandResult, 16) + 32768 * bandResult2, 65535), 16), 4294967295)
																													if not (bandResult3 % 4294967296 ~= bandResult3 % 4294967296) then
																														v594 = bandResult3 % 4294967296 - bandResult3 % 4294967296 % 1
																														bandResult4 = bit32.band(bit32.bxor(v593, 511821482), 4294967295)
																														bandResult5 = bit32.band(bandResult4, 65535)
																														bandResult6 = bit32.band(0 * bandResult5 + bit32.lshift(bit32.band(0 * bit32.rshift(bandResult4, 16) + 32768 * bandResult5, 65535), 16), 4294967295)
																														if not (bandResult6 % 4294967296 ~= bandResult6 % 4294967296) then
																															v595 = 4223916510 + (3355442112 + (v594 + (bandResult6 % 4294967296 - bandResult6 % 4294967296 % 1)))
																															if not (v595 % 4294967296 ~= v595 % 4294967296) then
																																lastRemote2.Summon = clockResult89
																																v37.LawSummon = {
																																	JobId = game.JobId,
																																	Character = character29,
																																	Until = os.clock() + 10,
																																}
																															end
																														end
																													end
																												end
																											end
																										end
																									end
																								else
																									fn_174("buy Law Microchip")
																									v590 = fn_3005
																									v590()
																								end
																							else
																								fn_174("Cyborg: waiting for Core Brain reward")
																							end
																						end
																					end
																				elseif v37.LawFist and v37.LawFist.Pending() then
																					fn_174("Cyborg: verifying Fist submission before buying Law chip")
																					fn_1324()
																					v590 = fn_3084
																					v590()
																				else
																					fn_1324()
																					fn_3084()
																					if fn_972("Fist of Darkness") then
																						fn_174("submit Fist of Darkness")
																						if 14 < (fn_3065().Position - newResult5.Position).Magnitude then
																							fn_2789(newResult5)
																						else
																							local clockResult90 = os.clock()
																							local submit2 = v37.LastRemote.Submit
																							if not submit2 then
																								submit2 = 0
																							end
																							if not (not (1 <= clockResult90 - submit2) or not fn_1027("Fist of Darkness")) then
																								task.wait(0.3)
																								if fn_3074("Cyborg") then
																									fn_934(v587, true)
																								end
																							end
																						end
																					else
																						fn_174("collect chests for Fist of Darkness")
																						v590 = fn_3560
																						v590()
																					end
																				end
																			end
																		end
																	end
																end
															else
																fn_174("join team")
															end
														else
															fn_1324()
															fn_3084()
															v37.LawSummon = nil
															fn_174("Cyborg: waiting for character respawn")
														end
													end
												end
												return
											end, debug.traceback)
											if v37.Generation ~= generation2 then
												return
											end
											v37.Busy = false
											if v584 then
												return
											end
											clockResult83 = os.clock()
											lastErrorLog = v37.LastErrorLog
											if not lastErrorLog then
												lastErrorLog = 0
											end
											if not (5 <= clockResult83 - lastErrorLog) then
												return
											end
											v37.LastErrorLog = os.clock()
											fn_3131(v585)
											fn_1504("Workflow error; see executor console.", "error", 5)
											return
										end
										return
									end
									return
								end
								if not (os.clock() < v37.NextAction) then
									v37.NextAction = os.clock() + tbl3.ActionDelay
									v37.Busy = true
									v584, v585 = xpcall(function()
										local v596 = fn_1131()
										if fn_3074("Cyborg") then
											if v596 then
												v37.CoreBrainSubmissionAwaiting = false
												fn_174("Cyborg already owned")
												fn_1324()
												fn_3084()
												fn_1504("Cyborg Race is already owned.", "owned", 5)
											else
												local character30 = localPlayer.Character
												local Humanoid14
												if character30 then
													Humanoid14 = character30:FindFirstChildOfClass("Humanoid")
												else
													Humanoid14 = character30
												end
												if fn_3065() and Humanoid14 and not (Humanoid14.Health <= 0) then
													if v37.CoreBrainSubmissionAwaiting then
														if fn_972("Core Brain") then
															v37.CoreBrainSubmissionAwaiting = false
															v37.CoreBrainSubmissionUntil = nil
															v37.LastRaceCheck = -math.huge
															v37.LastRaceCheckOk = false
														else
															local clockResult91 = os.clock()
															local coreBrainSubmissionUntil2 = v37.CoreBrainSubmissionUntil
															if not coreBrainSubmissionUntil2 then
																coreBrainSubmissionUntil2 = 0
															end
															if clockResult91 >= coreBrainSubmissionUntil2 then
																v37.CoreBrainSubmissionAwaiting = false
																v37.CoreBrainSubmissionUntil = nil
																v37.LastRaceCheck = -math.huge
																v37.LastRaceCheckOk = false
															else
																fn_174("verify Core Brain submission")
																fn_1324()
																fn_3084()
																fn_1504("Waiting for server confirmation of Core Brain submission.", "core-brain-check", 5)
															end
														end
													elseif fn_2190() then
														if fn_2734() and fn_3065() and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
															local v597 = fn_2552()
															if v597 then
																if fn_972("Core Brain") then
																	fn_174("submit Core Brain and buy Cyborg")
																	fn_1324()
																	fn_3084()
																	if 14 < (fn_3065().Position - newResult5.Position).Magnitude then
																		fn_2789(newResult5)
																	else
																		local clockResult92 = os.clock()
																		local submit3 = v37.LastRemote.Submit
																		if not submit3 then
																			submit3 = 0
																		end
																		if 1 <= clockResult92 - submit3 then
																			local v598 = fn_3065()
																			local jobId6 = game.JobId
																			if fn_817("Core Brain") then
																				task.wait(0.4)
																				if fn_3074("Cyborg") and localPlayer.Character == character30 and (not (Humanoid14.Health <= 0) and fn_3065() == v598) and game.JobId == jobId6 then
																					if fn_972("Core Brain") then
																						fn_3131("Core Brain was not consumed by RaidSummon; will retry.")
																					else
																						v37.CoreBrainSubmissionAwaiting = true
																						v37.CoreBrainSubmissionUntil = os.clock() + 10
																						v37.LastRaceCheck = -math.huge
																						v37.LastRaceCheckOk = false
																						v37.LastRemote.Submit = os.clock()
																						fn_3131("Core Brain consumed; waiting for CyborgTrainer Check=true.")
																					end
																				end
																			end
																		end
																	end
																else
																	local v599 = fn_795()
																	if fn_3074("Cyborg") then
																		local v600
																		if v599 then
																			local v601 = fn_925()
																			if v601 then
																				v37.LawSummon = nil
																				v37.LawRewardUntil = os.clock() + 3
																				fn_174("fight Order for Core Brain")
																				fn_407(v601)
																			else
																				fn_1324()
																				fn_3084()
																				local lawSummon2 = v37.LawSummon
																				if lawSummon2 and lawSummon2.JobId == game.JobId and not (lawSummon2.Character ~= character30 or not (os.clock() < lawSummon2.Until)) then
																					fn_174("Cyborg: waiting for Order to spawn (" .. math.ceil(lawSummon2.Until - os.clock()) .. "s)")
																				else
																					v37.LawSummon = nil
																					local clockResult93 = os.clock()
																					local lawRewardUntil2 = v37.LawRewardUntil
																					local clockResult94, summon2, v602, lastRemote3, clockResult95, v603, bandResult7, bandResult8, bandResult9, v604, bandResult10, bandResult11, bandResult12, v605
																					if lawRewardUntil2 then
																						if clockResult93 < lawRewardUntil2 then
																							fn_174("Cyborg: waiting for Core Brain reward")
																						elseif fn_972("Microchip") then
																							fn_174("summon Order")
																							if 14 < (fn_3065().Position - newResult5.Position).Magnitude then
																								fn_2789(newResult5)
																							else
																								clockResult94 = os.clock()
																								summon2 = v37.LastRemote.Summon
																								if not summon2 then
																									summon2 = 0
																								end
																								if 5 <= clockResult94 - summon2 then
																									assert(fn_1027("Microchip"), "Microchip could not be equipped")
																									task.wait(0.3)
																									v602 = fn_3065()
																									if fn_3074("Cyborg") and localPlayer.Character == character30 and (not (Humanoid14.Health <= 0) and v602) and (fn_972("Microchip") and character30:FindFirstChild("Microchip") and not (14 < (v602.Position - newResult5.Position).Magnitude)) then
																										fn_3061(v597)
																										lastRemote3 = v37.LastRemote
																										clockResult95 = os.clock()
																										if not (clockResult94 % 4294967296 ~= clockResult94 % 4294967296) then
																											v603 = clockResult94 % 4294967296 - clockResult94 % 4294967296 % 1
																											bandResult7 = bit32.band(v603, 4294967295)
																											bandResult8 = bit32.band(bandResult7, 65535)
																											bandResult9 = bit32.band(0 * bandResult8 + bit32.lshift(bit32.band(0 * bit32.rshift(bandResult7, 16) + 32768 * bandResult8, 65535), 16), 4294967295)
																											if not (bandResult9 % 4294967296 ~= bandResult9 % 4294967296) then
																												v604 = bandResult9 % 4294967296 - bandResult9 % 4294967296 % 1
																												bandResult10 = bit32.band(bit32.bxor(v603, 511821482), 4294967295)
																												bandResult11 = bit32.band(bandResult10, 65535)
																												bandResult12 = bit32.band(0 * bandResult11 + bit32.lshift(bit32.band(0 * bit32.rshift(bandResult10, 16) + 32768 * bandResult11, 65535), 16), 4294967295)
																												if not (bandResult12 % 4294967296 ~= bandResult12 % 4294967296) then
																													v605 = 4223916510 + (3355442112 + (v604 + (bandResult12 % 4294967296 - bandResult12 % 4294967296 % 1)))
																													if not (v605 % 4294967296 ~= v605 % 4294967296) then
																														lastRemote3.Summon = clockResult95
																														v37.LawSummon = {
																															JobId = game.JobId,
																															Character = character30,
																															Until = os.clock() + 10,
																														}
																													end
																												end
																											end
																										end
																									end
																								end
																							end
																						else
																							fn_174("buy Law Microchip")
																							v600 = fn_3005
																							v600()
																						end
																					elseif not (clockResult93 < 0) then
																						if fn_972("Microchip") then
																							fn_174("summon Order")
																							if 14 < (fn_3065().Position - newResult5.Position).Magnitude then
																								fn_2789(newResult5)
																							else
																								clockResult94 = os.clock()
																								summon2 = v37.LastRemote.Summon
																								if not summon2 then
																									summon2 = 0
																								end
																								if 5 <= clockResult94 - summon2 then
																									assert(fn_1027("Microchip"), "Microchip could not be equipped")
																									task.wait(0.3)
																									v602 = fn_3065()
																									if fn_3074("Cyborg") and localPlayer.Character == character30 and (not (Humanoid14.Health <= 0) and v602) and (fn_972("Microchip") and character30:FindFirstChild("Microchip") and not (14 < (v602.Position - newResult5.Position).Magnitude)) then
																										fn_3061(v597)
																										lastRemote3 = v37.LastRemote
																										clockResult95 = os.clock()
																										if not (clockResult94 % 4294967296 ~= clockResult94 % 4294967296) then
																											v603 = clockResult94 % 4294967296 - clockResult94 % 4294967296 % 1
																											bandResult7 = bit32.band(v603, 4294967295)
																											bandResult8 = bit32.band(bandResult7, 65535)
																											bandResult9 = bit32.band(0 * bandResult8 + bit32.lshift(bit32.band(0 * bit32.rshift(bandResult7, 16) + 32768 * bandResult8, 65535), 16), 4294967295)
																											if not (bandResult9 % 4294967296 ~= bandResult9 % 4294967296) then
																												v604 = bandResult9 % 4294967296 - bandResult9 % 4294967296 % 1
																												bandResult10 = bit32.band(bit32.bxor(v603, 511821482), 4294967295)
																												bandResult11 = bit32.band(bandResult10, 65535)
																												bandResult12 = bit32.band(0 * bandResult11 + bit32.lshift(bit32.band(0 * bit32.rshift(bandResult10, 16) + 32768 * bandResult11, 65535), 16), 4294967295)
																												if not (bandResult12 % 4294967296 ~= bandResult12 % 4294967296) then
																													v605 = 4223916510 + (3355442112 + (v604 + (bandResult12 % 4294967296 - bandResult12 % 4294967296 % 1)))
																													if not (v605 % 4294967296 ~= v605 % 4294967296) then
																														lastRemote3.Summon = clockResult95
																														v37.LawSummon = {
																															JobId = game.JobId,
																															Character = character30,
																															Until = os.clock() + 10,
																														}
																													end
																												end
																											end
																										end
																									end
																								end
																							end
																						else
																							fn_174("buy Law Microchip")
																							v600 = fn_3005
																							v600()
																						end
																					else
																						fn_174("Cyborg: waiting for Core Brain reward")
																					end
																				end
																			end
																		elseif v37.LawFist and v37.LawFist.Pending() then
																			fn_174("Cyborg: verifying Fist submission before buying Law chip")
																			fn_1324()
																			v600 = fn_3084
																			v600()
																		else
																			fn_1324()
																			fn_3084()
																			if fn_972("Fist of Darkness") then
																				fn_174("submit Fist of Darkness")
																				if 14 < (fn_3065().Position - newResult5.Position).Magnitude then
																					fn_2789(newResult5)
																				else
																					local clockResult96 = os.clock()
																					local submit4 = v37.LastRemote.Submit
																					if not submit4 then
																						submit4 = 0
																					end
																					if not (not (1 <= clockResult96 - submit4) or not fn_1027("Fist of Darkness")) then
																						task.wait(0.3)
																						if fn_3074("Cyborg") then
																							fn_934(v597, true)
																						end
																					end
																				end
																			else
																				fn_174("collect chests for Fist of Darkness")
																				v600 = fn_3560
																				v600()
																			end
																		end
																	end
																end
															end
														end
													else
														fn_174("join team")
													end
												else
													fn_1324()
													fn_3084()
													v37.LawSummon = nil
													fn_174("Cyborg: waiting for character respawn")
												end
											end
										end
										return
									end, debug.traceback)
									if v37.Generation ~= generation2 then
										return
									end
									v37.Busy = false
									if v584 then
										return
									end
									clockResult83 = os.clock()
									lastErrorLog = v37.LastErrorLog
									if not lastErrorLog then
										lastErrorLog = 0
									end
									if not (5 <= clockResult83 - lastErrorLog) then
										return
									end
									v37.LastErrorLog = os.clock()
									fn_3131(v585)
									fn_1504("Workflow error; see executor console.", "error", 5)
									return
								end
							end
							return
						end
						local function fn_2056()
							if not (v37.Busy or not fn_3074("SoulGuitar")) then
								local v606, v607, clockResult97, lastSoulErrorLog
								if v37.HopPending then
									local clockResult98 = os.clock()
									local hop3 = v37.LastRemote.Hop
									if not hop3 then
										hop3 = 0
									end
									if not (clockResult98 - hop3 < 20) then
										v37.HopPending = false
										if not (os.clock() < v37.NextAction) then
											v37.NextAction = os.clock() + tbl3.ActionDelay
											v37.Busy = true
											v606, v607 = xpcall(function()
												if v37.SoulGuitarOwned or fn_972("Skull Guitar") or fn_972("Soul Guitar") then
													v37.SoulGuitarOwned = true
													fn_174("Soul Guitar already owned")
													fn_1324()
													fn_3084()
													fn_1504("Soul Guitar is already owned; completed.", "soul-owned", 5)
												else
													local v608 = fn_323()
													local v609 = fn_1651(v608)
													local v610, v611
													if not fn_3074 then
														if fn_3186() and not fn_1636(v608) and fn_3074("SoulGuitar") then
															v610 = fn_2378()
															if fn_3074("SoulGuitar") then
																v611 = fn_2485(false, v608, v610, fn_1268())
																if v611 ~= "puzzle" then
																	fn_1324()
																	fn_3084()
																	if v611 ~= "fragments" then
																		if not (v611 ~= "buy") then
																			fn_174("Soul Guitar: verifying purchase; response " .. tostring(v37.LastSoulBuyResponse))
																		end
																	else
																		fn_174("Soul Guitar: waiting for 5000 Fragments")
																		fn_1504("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
																	end
																else
																	fn_1664(v610)
																end
															end
														end
													elseif fn_3074("SoulGuitar") then
														if v609 then
															fn_174("Soul Guitar already owned")
															fn_1324()
															fn_3084()
															fn_1504("Soul Guitar is already owned; completed.", "soul-owned", 5)
														else
															local clockResult99 = os.clock()
															local soulPurchaseVerifyUntil = v37.SoulPurchaseVerifyUntil
															local character31, v612, Data5, flag74, v613
															if soulPurchaseVerifyUntil then
																if clockResult99 < soulPurchaseVerifyUntil then
																	fn_174("Soul Guitar: waiting for purchase replication")
																	fn_1324()
																	v613 = fn_3084
																	v613()
																elseif fn_2190() then
																	character31 = localPlayer.Character
																	if character31 then
																		character31 = character31:FindFirstChildOfClass("Humanoid")
																	end
																	if fn_3065() and character31 and not (character31.Health <= 0) then
																		v612 = fn_2485(false, v608, nil, fn_1268())
																		if v612 ~= "dark-fragment" then
																			if v612 ~= "ectoplasm" then
																				if v612 ~= "bones" then
																					Data5 = localPlayer:FindFirstChild("Data")
																					if Data5 then
																						Data5 = Data5:FindFirstChild("Level")
																					end
																					if Data5 then
																						flag74 = type(Data5.Value) == "number"
																					else
																						flag74 = Data5
																					end
																					assert(flag74, "Data.Level is unavailable")
																					if Data5.Value < tbl3.MinSoulGuitarLevel then
																						fn_174("Soul Guitar: waiting for level 2300")
																						fn_1324()
																						fn_3084()
																						fn_1504("Soul Guitar puzzle requires level 2300; material farming is complete.", "soul-level", 5)
																					elseif fn_3186() and not fn_1636(v608) and fn_3074("SoulGuitar") then
																						v610 = fn_2378()
																						if fn_3074("SoulGuitar") then
																							v611 = fn_2485(false, v608, v610, fn_1268())
																							if v611 ~= "puzzle" then
																								fn_1324()
																								fn_3084()
																								if v611 ~= "fragments" then
																									if not (v611 ~= "buy") then
																										fn_174("Soul Guitar: verifying purchase; response " .. tostring(v37.LastSoulBuyResponse))
																									end
																								else
																									fn_174("Soul Guitar: waiting for 5000 Fragments")
																									fn_1504("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
																								end
																							else
																								fn_1664(v610)
																							end
																						end
																					end
																				else
																					fn_2192("Bones")
																				end
																			else
																				fn_2192("Ectoplasm")
																			end
																		else
																			v613 = fn_994
																			v613()
																		end
																	else
																		fn_1324()
																		v613 = fn_3084
																		v613()
																	end
																else
																	fn_174("join team")
																end
															elseif not (clockResult99 < 0) then
																if fn_2190() then
																	character31 = localPlayer.Character
																	if character31 then
																		character31 = character31:FindFirstChildOfClass("Humanoid")
																	end
																	if fn_3065() and character31 and not (character31.Health <= 0) then
																		v612 = fn_2485(false, v608, nil, fn_1268())
																		if v612 ~= "dark-fragment" then
																			if v612 ~= "ectoplasm" then
																				if v612 ~= "bones" then
																					Data5 = localPlayer:FindFirstChild("Data")
																					if Data5 then
																						Data5 = Data5:FindFirstChild("Level")
																					end
																					if Data5 then
																						flag74 = type(Data5.Value) == "number"
																					else
																						flag74 = Data5
																					end
																					assert(flag74, "Data.Level is unavailable")
																					if Data5.Value < tbl3.MinSoulGuitarLevel then
																						fn_174("Soul Guitar: waiting for level 2300")
																						fn_1324()
																						fn_3084()
																						fn_1504("Soul Guitar puzzle requires level 2300; material farming is complete.", "soul-level", 5)
																					elseif fn_3186() and not fn_1636(v608) and fn_3074("SoulGuitar") then
																						v610 = fn_2378()
																						if fn_3074("SoulGuitar") then
																							v611 = fn_2485(false, v608, v610, fn_1268())
																							if v611 ~= "puzzle" then
																								fn_1324()
																								fn_3084()
																								if v611 ~= "fragments" then
																									if not (v611 ~= "buy") then
																										fn_174("Soul Guitar: verifying purchase; response " .. tostring(v37.LastSoulBuyResponse))
																									end
																								else
																									fn_174("Soul Guitar: waiting for 5000 Fragments")
																									fn_1504("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
																								end
																							else
																								fn_1664(v610)
																							end
																						end
																					end
																				else
																					fn_2192("Bones")
																				end
																			else
																				fn_2192("Ectoplasm")
																			end
																		else
																			v613 = fn_994
																			v613()
																		end
																	else
																		fn_1324()
																		v613 = fn_3084
																		v613()
																	end
																else
																	fn_174("join team")
																end
															else
																fn_174("Soul Guitar: waiting for purchase replication")
																fn_1324()
																v613 = fn_3084
																v613()
															end
														end
													end
												end
												return
											end, debug.traceback)
											if not (v37.Generation ~= generation2) then
												v37.Busy = false
												if not v606 then
													fn_1324()
													fn_3084()
													clockResult97 = os.clock()
													lastSoulErrorLog = v37.LastSoulErrorLog
													if not lastSoulErrorLog then
														lastSoulErrorLog = 0
													end
													if 5 <= clockResult97 - lastSoulErrorLog then
														v37.LastSoulErrorLog = os.clock()
														fn_3131(v607)
														fn_1504("Soul Guitar workflow error; see executor console.", "soul-error", 5)
													end
												end
											end
										end
									end
								elseif not (os.clock() < v37.NextAction) then
									v37.NextAction = os.clock() + tbl3.ActionDelay
									v37.Busy = true
									v606, v607 = xpcall(function()
										if v37.SoulGuitarOwned or fn_972("Skull Guitar") or fn_972("Soul Guitar") then
											v37.SoulGuitarOwned = true
											fn_174("Soul Guitar already owned")
											fn_1324()
											fn_3084()
											fn_1504("Soul Guitar is already owned; completed.", "soul-owned", 5)
										else
											local v614 = fn_323()
											local v615 = fn_1651(v614)
											local v616, v617
											if not fn_3074 then
												if fn_3186() and not fn_1636(v614) and fn_3074("SoulGuitar") then
													v616 = fn_2378()
													if fn_3074("SoulGuitar") then
														v617 = fn_2485(false, v614, v616, fn_1268())
														if v617 ~= "puzzle" then
															fn_1324()
															fn_3084()
															if v617 ~= "fragments" then
																if not (v617 ~= "buy") then
																	fn_174("Soul Guitar: verifying purchase; response " .. tostring(v37.LastSoulBuyResponse))
																end
															else
																fn_174("Soul Guitar: waiting for 5000 Fragments")
																fn_1504("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
															end
														else
															fn_1664(v616)
														end
													end
												end
											elseif fn_3074("SoulGuitar") then
												if v615 then
													fn_174("Soul Guitar already owned")
													fn_1324()
													fn_3084()
													fn_1504("Soul Guitar is already owned; completed.", "soul-owned", 5)
												else
													local clockResult100 = os.clock()
													local soulPurchaseVerifyUntil2 = v37.SoulPurchaseVerifyUntil
													local character32, v618, Data6, flag75, v619
													if soulPurchaseVerifyUntil2 then
														if clockResult100 < soulPurchaseVerifyUntil2 then
															fn_174("Soul Guitar: waiting for purchase replication")
															fn_1324()
															v619 = fn_3084
															v619()
														elseif fn_2190() then
															character32 = localPlayer.Character
															if character32 then
																character32 = character32:FindFirstChildOfClass("Humanoid")
															end
															if fn_3065() and character32 and not (character32.Health <= 0) then
																v618 = fn_2485(false, v614, nil, fn_1268())
																if v618 ~= "dark-fragment" then
																	if v618 ~= "ectoplasm" then
																		if v618 ~= "bones" then
																			Data6 = localPlayer:FindFirstChild("Data")
																			if Data6 then
																				Data6 = Data6:FindFirstChild("Level")
																			end
																			if Data6 then
																				flag75 = type(Data6.Value) == "number"
																			else
																				flag75 = Data6
																			end
																			assert(flag75, "Data.Level is unavailable")
																			if Data6.Value < tbl3.MinSoulGuitarLevel then
																				fn_174("Soul Guitar: waiting for level 2300")
																				fn_1324()
																				fn_3084()
																				fn_1504("Soul Guitar puzzle requires level 2300; material farming is complete.", "soul-level", 5)
																			elseif fn_3186() and not fn_1636(v614) and fn_3074("SoulGuitar") then
																				v616 = fn_2378()
																				if fn_3074("SoulGuitar") then
																					v617 = fn_2485(false, v614, v616, fn_1268())
																					if v617 ~= "puzzle" then
																						fn_1324()
																						fn_3084()
																						if v617 ~= "fragments" then
																							if not (v617 ~= "buy") then
																								fn_174("Soul Guitar: verifying purchase; response " .. tostring(v37.LastSoulBuyResponse))
																							end
																						else
																							fn_174("Soul Guitar: waiting for 5000 Fragments")
																							fn_1504("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
																						end
																					else
																						fn_1664(v616)
																					end
																				end
																			end
																		else
																			fn_2192("Bones")
																		end
																	else
																		fn_2192("Ectoplasm")
																	end
																else
																	v619 = fn_994
																	v619()
																end
															else
																fn_1324()
																v619 = fn_3084
																v619()
															end
														else
															fn_174("join team")
														end
													elseif not (clockResult100 < 0) then
														if fn_2190() then
															character32 = localPlayer.Character
															if character32 then
																character32 = character32:FindFirstChildOfClass("Humanoid")
															end
															if fn_3065() and character32 and not (character32.Health <= 0) then
																v618 = fn_2485(false, v614, nil, fn_1268())
																if v618 ~= "dark-fragment" then
																	if v618 ~= "ectoplasm" then
																		if v618 ~= "bones" then
																			Data6 = localPlayer:FindFirstChild("Data")
																			if Data6 then
																				Data6 = Data6:FindFirstChild("Level")
																			end
																			if Data6 then
																				flag75 = type(Data6.Value) == "number"
																			else
																				flag75 = Data6
																			end
																			assert(flag75, "Data.Level is unavailable")
																			if Data6.Value < tbl3.MinSoulGuitarLevel then
																				fn_174("Soul Guitar: waiting for level 2300")
																				fn_1324()
																				fn_3084()
																				fn_1504("Soul Guitar puzzle requires level 2300; material farming is complete.", "soul-level", 5)
																			elseif fn_3186() and not fn_1636(v614) and fn_3074("SoulGuitar") then
																				v616 = fn_2378()
																				if fn_3074("SoulGuitar") then
																					v617 = fn_2485(false, v614, v616, fn_1268())
																					if v617 ~= "puzzle" then
																						fn_1324()
																						fn_3084()
																						if v617 ~= "fragments" then
																							if not (v617 ~= "buy") then
																								fn_174("Soul Guitar: verifying purchase; response " .. tostring(v37.LastSoulBuyResponse))
																							end
																						else
																							fn_174("Soul Guitar: waiting for 5000 Fragments")
																							fn_1504("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
																						end
																					else
																						fn_1664(v616)
																					end
																				end
																			end
																		else
																			fn_2192("Bones")
																		end
																	else
																		fn_2192("Ectoplasm")
																	end
																else
																	v619 = fn_994
																	v619()
																end
															else
																fn_1324()
																v619 = fn_3084
																v619()
															end
														else
															fn_174("join team")
														end
													else
														fn_174("Soul Guitar: waiting for purchase replication")
														fn_1324()
														v619 = fn_3084
														v619()
													end
												end
											end
										end
										return
									end, debug.traceback)
									if not (v37.Generation ~= generation2) then
										v37.Busy = false
										if not v606 then
											fn_1324()
											fn_3084()
											clockResult97 = os.clock()
											lastSoulErrorLog = v37.LastSoulErrorLog
											if not lastSoulErrorLog then
												lastSoulErrorLog = 0
											end
											if 5 <= clockResult97 - lastSoulErrorLog then
												v37.LastSoulErrorLog = os.clock()
												fn_3131(v607)
												fn_1504("Soul Guitar workflow error; see executor console.", "soul-error", 5)
											end
										end
									end
								end
							end
							return
						end
						assert(type(getgenvResult) == "table", "getgenv() is unavailable")
						assert(type(loadstring) == "function", "Executor loadstring is unavailable")
						local v620 = os.clock() + 120
						while true do
							local Remotes5 = ReplicatedStorage:FindFirstChild("Remotes")
							if Remotes5 and Remotes5:FindFirstChild("CommF_") then
								fn_2190()
							end
							if v37.Generation ~= generation2 then
								return
							else
								while true do
									if localPlayer:FindFirstChild("DataLoaded") and Remotes5 and Remotes5:FindFirstChild("CommF_") then
										v10 = 2411
										break
									else
										task.wait(0.5)
										if v620 <= os.clock() then
											v10 = 2411
											break
										else
											v10 = 2375
											break
										end
									end
								end
								if v10 == 2411 then
									assert(localPlayer:FindFirstChild("DataLoaded"), "LocalPlayer.DataLoaded did not appear within 120 seconds")
									assert(ReplicatedStorage:FindFirstChild("Remotes"), "ReplicatedStorage.Remotes is unavailable")
									assert(ReplicatedStorage.Remotes:FindFirstChild("CommF_"), "ReplicatedStorage.Remotes.CommF_ is unavailable")
									local teddyHub2 = getgenvResult.TeddyHub
									if not teddyHub2 then
										teddyHub2 = {}
									end
									getgenvResult.TeddyHub = teddyHub2
									getgenvResult.TeddyHub.Run = fn_2346
									getgenvResult.TeddyHub.Start = function()
										getgenvResult.cyborgrace = true
										fn_3131("Cyborg workflow enabled.")
										return
									end
									getgenvResult.TeddyHub.Stop = function()
										getgenvResult.cyborgrace = false
										if not (v37.ActiveWorkflow ~= "Cyborg") then
											v37.HopPending = false
											fn_1324()
											fn_3084()
										end
										fn_3131("Cyborg workflow disabled.")
										return
									end
									getgenvResult.SoulGuitarCodex = {
										Run = fn_2056,
										Start = function()
											getgenvResult.autosoulguitar = true
											fn_3131("Soul Guitar workflow enabled.")
											return
										end,
										Stop = function()
											getgenvResult.autosoulguitar = false
											if not (v37.ActiveWorkflow ~= "SoulGuitar") then
												v37.HopPending = false
												fn_1324()
												fn_3084()
											end
											fn_3131("Soul Guitar workflow disabled.")
											return
										end,
									}
									getgenvResult.BossFarmCodex = {
										Run = tbl15.Step,
										Start = function()
											getgenvResult.autofarmboss = true
											tbl15.Cancel()
											fn_3131("Boss farming enabled.")
											return
										end,
										Stop = function()
											getgenvResult.autofarmboss = false
											if v37.ActiveWorkflow ~= "Ghoul" then
												tbl15.Cancel()
												tbl15.SetStatus("Idle")
												return
											end
											return
										end,
									}
									getgenvResult.GhoulCodex = {
										Run = tbl4.Step,
										Start = function()
											getgenvResult.autoghoulrace = true
											v37.GhoulChangeAttempted = false
											v37.GhoulExchangeAwaiting = nil
											v37.GhoulCheckResult = nil
											v37.LastRemote.GhoulCheck = nil
											tbl4.Trace("Queued")
											tbl4.SetStatus("Queued")
											fn_3131("Ghoul workflow enabled.")
											return
										end,
										Stop = function()
											getgenvResult.autoghoulrace = false
											if not (v37.ActiveWorkflow ~= "Ghoul") then
												tbl15.Cancel()
												fn_1324()
												fn_3084()
											end
											tbl4.Trace("Stopped")
											tbl4.SetStatus("Stopped")
											fn_3131("Ghoul workflow disabled.")
											return
										end,
									}
									getgenvResult.HakiCodex = {
										Run = tbl6.Step,
										Start = function()
											getgenvResult.autohakilegendary = true
											tbl6.Cancel()
											tbl6.Completed = false
											tbl6.ReadAt = -math.huge
											tbl6.DealerAt = -math.huge
											tbl6.CraftingAt = -math.huge
											tbl6.NextHop = nil
											tbl6.ConfirmUntil = nil
											tbl6.SetStatus("Queued")
											return
										end,
										Stop = function()
											getgenvResult.autohakilegendary = false
											tbl6.Cancel()
											tbl6.SetStatus("Stopped")
											return
										end,
									}
									getgenvResult.TTKCodex = {
										Run = tbl5.Step,
										Start = function()
											getgenvResult.autottk = true
											tbl5.Cancel()
											tbl5.ReadAt = -math.huge
											v37.TTKCompleted = false
											tbl5.SetStatus("Queued")
											return
										end,
										Stop = function()
											getgenvResult.autottk = false
											tbl5.Cancel()
											tbl5.SetStatus("Stopped")
											return
										end,
									}
									for key73, value74 in pairs(tbl11.States) do
										local v621 = key73
										local v622 = value74
										local v623 = v621
										local v624 = v622
										getgenvResult[v621 .. "Codex"] = {
											Run = function()
												tbl11.Step(v623)
												return
											end,
											Start = function()
												getgenvResult[v624.Flag] = true
												tbl11.Cancel(v623)
												v624.Completed = false
												v624.RewardUntil = nil
												v624.Target = nil
												if not (v623 ~= "Tushita") then
													v624.HydraReady = false
												end
												v624.ProgressAt = -math.huge
												tbl5.ReadAt = -math.huge
												tbl11.SetStatus(v623, "Queued")
												return
											end,
											Stop = function()
												getgenvResult[v624.Flag] = false
												tbl11.Cancel(v623)
												tbl11.SetStatus(v623, "Stopped")
												return
											end,
										}
									end
									tbl10.SetStatus = function(arg214, arg215)
										local v625 = tbl10.States[arg214]
										if v625.Status ~= arg215 then
											v625.Status = arg215
											fn_3131(arg214 .. ": " .. arg215)
										end
										return
									end
									tbl10.Cancel = function(arg216)
										local v626 = tbl10.States[arg216]
										v626.Epoch = v626.Epoch + 1
										if v626.Request then
											v37.HopPending = false
										end
										v626.Request = nil
										v626.WaitSince = nil
										v626.Character = nil
										v626.Target = nil
										v626.PickupSince = nil
										v626.RewardUntil = nil
										v626.NextHop = 0
										return
									end
									tbl10.FruitKey = function(arg217)
										if arg217 then
											if arg217:IsA("Tool") then
												if arg217.Name:find("Fruit", 1, true) then
													local OriginalName = arg217:GetAttribute("OriginalName")
													local OriginalName2 = arg217:FindFirstChild("OriginalName")
													if type(OriginalName) ~= "string" and OriginalName2 and OriginalName2:IsA("StringValue") then
														OriginalName = OriginalName2.Value
													end
													local v627, v628 = pcall(function()
														return require(ReplicatedStorage.FruitInfo)
													end)
													if v627 then
														local list = v628.List
														if list then
															if type(OriginalName) ~= "string" or not list[OriginalName] then
																local gsubResult2 = arg217.Name:gsub(" Fruit$", "")
																local v629 = gsubResult2 .. "-" .. gsubResult2
																if not list[v629] then
																	v629 = nil
																end
																return v629
															end
															return OriginalName
														end
													end
													return nil
												end
												return nil
											end
											return nil
										end
										return nil
									end
									tbl10.CarriedFruit = function()
										local tbl64 = {}
										local tbl65 = {}
										local character33 = localPlayer.Character
										local v630 = table.pack(localPlayer:FindFirstChild("Backpack"))
										table.move({character33}, 1, 1, 1, tbl65)
										table.move({table.unpack(v630, 1, v630.n)}, 1, 1, 2, tbl65)
										for key74, value75 in pairs(tbl65) do
											for key75, value76 in ipairs(value75:GetChildren()) do
												local v631 = value76
												if tbl10.FruitKey(v631) then
													tbl64[#tbl64 + 1] = v631
													continue
												end
											end
										end
										return tbl64
									end
									tbl10.StorageSnapshot = function(arg218)
										local v632, v633, clockResult101, clockResult102, storageErrorAt
										if not (arg218 or not tbl10.StorageCache) then
											local clockResult103 = os.clock()
											local storageAt = tbl10.StorageAt
											if not storageAt then
												storageAt = 0
											end
											if not (clockResult103 - storageAt < 1) then
												v632, v633 = pcall(function()
													local requireResult5 = require(ReplicatedStorage.ItemReplicationService)
													local requireResult6 = require(ReplicatedStorage.ItemConfig)
													local getItemsResult3 = requireResult5:GetItems(requireResult5.KEYS.QUANTITY)
													assert(type(getItemsResult3) == "table", "Stored fruit quantities are unavailable")
													local tbl66 = {}
													for key76, value77 in pairs(getItemsResult3) do
														local v634 = value77
														assert(type(v634.Value) == "number", "Stored fruit quantity is invalid")
														if not (0 < v634.Value) then
															continue
														end
														local asNullableResult2 = requireResult6.match(v634.ItemId):asNullable()
														assert(type(asNullableResult2) == "table", "Stored fruit item metadata is unavailable")
														if asNullableResult2.State and asNullableResult2.State.StorageMethod == "StoredFruits" then
															local index5 = asNullableResult2.Index
															if index5 then
																index5 = asNullableResult2.Index.StorageKey
															end
															assert(type(index5) == "string", "Stored fruit key is unavailable")
															local v635 = tbl66[index5]
															if not v635 then
																v635 = 0
															end
															tbl66[index5] = v635 + v634.Value
															continue
														end
													end
													local Data7 = localPlayer:FindFirstChild("Data")
													if Data7 then
														Data7 = Data7:FindFirstChild("FruitCap")
														if Data7 then
															Data7 = tonumber(Data7.Value)
														end
													end
													local tbl67 = {Counts = tbl66}
													if not (Data7 and 1 <= Data7) then
														Data7 = nil
													end
													tbl67.Limit = Data7
													return tbl67
												end)
												if v632 then
													clockResult101 = os.clock()
													tbl10.StorageCache = v633
													tbl10.StorageAt = clockResult101
													return v633
												end
												tbl10.StorageCache = nil
												clockResult102 = os.clock()
												storageErrorAt = tbl10.StorageErrorAt
												if not storageErrorAt then
													storageErrorAt = -math.huge
												end
												if 5 <= clockResult102 - storageErrorAt then
													tbl10.StorageErrorAt = os.clock()
													fn_3063(v633, "FruitSafe", "Inventory")
												end
												return nil
											end
											return tbl10.StorageCache
										end
										v632, v633 = pcall(function()
											local requireResult7 = require(ReplicatedStorage.ItemReplicationService)
											local requireResult8 = require(ReplicatedStorage.ItemConfig)
											local getItemsResult4 = requireResult7:GetItems(requireResult7.KEYS.QUANTITY)
											assert(type(getItemsResult4) == "table", "Stored fruit quantities are unavailable")
											local tbl68 = {}
											for key77, value78 in pairs(getItemsResult4) do
												local v636 = value78
												assert(type(v636.Value) == "number", "Stored fruit quantity is invalid")
												if not (0 < v636.Value) then
													continue
												end
												local asNullableResult3 = requireResult8.match(v636.ItemId):asNullable()
												assert(type(asNullableResult3) == "table", "Stored fruit item metadata is unavailable")
												if asNullableResult3.State and asNullableResult3.State.StorageMethod == "StoredFruits" then
													local index6 = asNullableResult3.Index
													if index6 then
														index6 = asNullableResult3.Index.StorageKey
													end
													assert(type(index6) == "string", "Stored fruit key is unavailable")
													local v637 = tbl68[index6]
													if not v637 then
														v637 = 0
													end
													tbl68[index6] = v637 + v636.Value
													continue
												end
											end
											local Data8 = localPlayer:FindFirstChild("Data")
											if Data8 then
												Data8 = Data8:FindFirstChild("FruitCap")
												if Data8 then
													Data8 = tonumber(Data8.Value)
												end
											end
											local tbl69 = {Counts = tbl68}
											if not (Data8 and 1 <= Data8) then
												Data8 = nil
											end
											tbl69.Limit = Data8
											return tbl69
										end)
										if v632 then
											clockResult101 = os.clock()
											tbl10.StorageCache = v633
											tbl10.StorageAt = clockResult101
											return v633
										end
										tbl10.StorageCache = nil
										clockResult102 = os.clock()
										storageErrorAt = tbl10.StorageErrorAt
										if not storageErrorAt then
											storageErrorAt = -math.huge
										end
										if 5 <= clockResult102 - storageErrorAt then
											tbl10.StorageErrorAt = os.clock()
											fn_3063(v633, "FruitSafe", "Inventory")
										end
										return nil
									end
									tbl10.PendingFruit = function(arg219, arg220)
										local CarriedFruitResult = tbl10.CarriedFruit()
										if #CarriedFruitResult ~= 0 then
											local StorageSnapshotResult = tbl10.StorageSnapshot(arg220)
											local tbl70 = {}
											for key78, value79 in ipairs((tbl10.CarriedFruit())) do
												local v638 = value79
												local FruitKeyResult = tbl10.FruitKey(v638)
												local v639
												if StorageSnapshotResult then
													v639 = FruitKeyResult
													if v639 then
														v639 = StorageSnapshotResult.Counts[FruitKeyResult]
													end
												else
													v639 = StorageSnapshotResult
												end
												local flag76
												if arg219 == "Pirate" then
													flag76 = v639
													if flag76 then
														flag76 = v639 >= 1
													end
												else
													flag76 = arg219 == "Factory"
													if flag76 then
														flag76 = v639
														if flag76 then
															flag76 = v639 >= 1
														end
													end
												end
												local limit
												if v639 then
													limit = StorageSnapshotResult.Limit
													if limit then
														limit = v639 >= StorageSnapshotResult.Limit
													end
												else
													limit = v639
												end
												if flag76 or limit then
													continue
												end
												tbl70[#tbl70 + 1] = v638
											end
											return tbl70
										end
										return CarriedFruitResult
									end
									tbl10.StoreStep = function()
										if not (getgenvResult.AutoStoreFruit ~= true or v37.Generation ~= generation2) then
											local StorageSnapshotResult2 = tbl10.StorageSnapshot()
											if StorageSnapshotResult2 and StorageSnapshotResult2.Limit then
												for key79, value80 in ipairs(tbl10.CarriedFruit()) do
													local v640 = value80
													local FruitKeyResult2 = tbl10.FruitKey(v640)
													if FruitKeyResult2 then
														local v641 = StorageSnapshotResult2.Counts[FruitKeyResult2]
														if not v641 then
															v641 = 0
														end
														if not (StorageSnapshotResult2.Limit <= v641) then
															local clockResult104 = os.clock()
															local v642 = tbl10.StoreRetry[v640]
															local v643
															if v642 then
																if not (v642 <= clockResult104) then
																	continue
																end
																if getgenvResult.AutoStoreFruit ~= true or v37.Generation ~= generation2 or v640.Parent ~= localPlayer.Character and v640.Parent ~= localPlayer:FindFirstChild("Backpack") then
																	break
																end
																tbl10.StoreRetry[v640] = os.clock() + 15
																v643 = fn_2713("StoreFruit", FruitKeyResult2, v640)
																tbl10.StorageCache = nil
																fn_3131("Store Fruit: " .. FruitKeyResult2 .. " | response " .. tostring(v643))
																if v640.Parent ~= localPlayer.Character and v640.Parent ~= localPlayer:FindFirstChild("Backpack") then
																	break
																end
																fn_1504("Store requested for " .. FruitKeyResult2 .. "; waiting for inventory confirmation.", "fruit-store-" .. FruitKeyResult2, 15)
																break
															end
															if not (0 <= clockResult104) then
																continue
															end
															if getgenvResult.AutoStoreFruit ~= true or v37.Generation ~= generation2 or v640.Parent ~= localPlayer.Character and v640.Parent ~= localPlayer:FindFirstChild("Backpack") then
																break
															end
															tbl10.StoreRetry[v640] = os.clock() + 15
															v643 = fn_2713("StoreFruit", FruitKeyResult2, v640)
															tbl10.StorageCache = nil
															fn_3131("Store Fruit: " .. FruitKeyResult2 .. " | response " .. tostring(v643))
															if v640.Parent ~= localPlayer.Character and v640.Parent ~= localPlayer:FindFirstChild("Backpack") then
																break
															end
															fn_1504("Store requested for " .. FruitKeyResult2 .. "; waiting for inventory confirmation.", "fruit-store-" .. FruitKeyResult2, 15)
															break
														end
														continue
													end
												end
											end
										end
										return
									end
									tbl10.FindFruit = function()
										local v644 = fn_3065()
										if v644 then
											local getChildrenResult2 = workspace:GetChildren()
											local Fruits = workspace:FindFirstChild("Fruits")
											if Fruits and Fruits:IsA("Folder") then
												for key80, value81 in ipairs(Fruits:GetChildren()) do
													getChildrenResult2[#getChildrenResult2 + 1] = value81
												end
											end
											local v645, v646, v647 = ipairs(getChildrenResult2)
											local v648 = nil
											local v649 = nil
											for key81, value82 in v645, v646, v647 do
												local v650 = value82
												if (v650:IsA("Tool") or v650:IsA("Model")) and v650.Name:find("Fruit", 1, true) then
													local clockResult105 = os.clock()
													local v651 = tbl10.FruitIgnored[v650]
													if v651 then
														if not (v651 <= clockResult105) then
															continue
														end
													elseif not (0 <= clockResult105) then
														continue
													end
													local Handle = v650:FindFirstChild("Handle")
													if Handle and Handle:IsA("BasePart") then
														local magnitude18 = (v644.Position - Handle.Position).Magnitude
														if v648 and not (magnitude18 < v648) then
															continue
														end
														v648 = magnitude18
														v649 = v650
														continue
													end
													continue
												end
											end
											return v649
										end
										return nil
									end
									tbl10.FindTarget = function(arg221)
										if arg221 ~= "Fruit" then
											if arg221 ~= "Berry" then
												if arg221 ~= "Factory" then
													return v248.Find(false, tbl10.States.Pirate.Target)
												end
												return tbl15.FindIn(workspace:FindFirstChild("Enemies"), {Names = {"Core"}})
											end
											local target6 = tbl10.States.Berry.Target
											if not target6 then
												target6 = tbl10.FindBerry(true)
											end
											return target6
										end
										return tbl10.FindFruit()
									end
									tbl10.FindBerry = function(arg222)
										local v652 = fn_3065()
										if v652 then
											local v653, v654, v655 = ipairs(CollectionService:GetTagged("BerryBush"))
											local v656 = nil
											local tbl71 = nil
											for key82, value83 in v653, v654, v655 do
												local v657 = value83
												if v657:IsDescendantOf(workspace) then
													for key83, value84 in pairs(v657:GetAttributes()) do
														local v658 = key83
														local v659 = value84
														if v658:match("^_BerryCFrame%d+$") and type(v659) == "string" and v659 ~= "" then
															local BerryPositionResult3 = tbl6.BerryPosition(v657, v658, v659)
															local v660 = tbl10.BerryIgnored[v657]
															local v661, magnitude19, flag77
															if v660 then
																v661 = v660[v658]
																if v661 then
																	if BerryPositionResult3 then
																		if arg222 or os.clock() >= v661 then
																			magnitude19 = (v652.Position - BerryPositionResult3.Position).Magnitude
																			flag77 = not v656
																			if v656 then
																				if magnitude19 < v656 then
																					tbl71 = {
																						Bush = v657,
																						BushId = v657.Parent.Name,
																						Slot = v658,
																						Berry = v659,
																						Position = BerryPositionResult3,
																						Attempts = 0,
																					}
																					v656 = magnitude19
																					continue
																				end
																				continue
																			else
																				if flag77 then
																					tbl71 = {
																						Bush = v657,
																						BushId = v657.Parent.Name,
																						Slot = v658,
																						Berry = v659,
																						Position = BerryPositionResult3,
																						Attempts = 0,
																					}
																					v656 = magnitude19
																					continue
																				end
																				continue
																			end
																			tbl71 = {
																				Bush = v657,
																				BushId = v657.Parent.Name,
																				Slot = v658,
																				Berry = v659,
																				Position = BerryPositionResult3,
																				Attempts = 0,
																			}
																			v656 = magnitude19
																			continue
																		end
																		continue
																	end
																	continue
																end
																v661 = 0
																if BerryPositionResult3 then
																	if arg222 or os.clock() >= v661 then
																		magnitude19 = (v652.Position - BerryPositionResult3.Position).Magnitude
																		flag77 = not v656
																		if v656 then
																			if magnitude19 < v656 then
																				tbl71 = {
																					Bush = v657,
																					BushId = v657.Parent.Name,
																					Slot = v658,
																					Berry = v659,
																					Position = BerryPositionResult3,
																					Attempts = 0,
																				}
																				v656 = magnitude19
																				continue
																			end
																			continue
																		else
																			if flag77 then
																				tbl71 = {
																					Bush = v657,
																					BushId = v657.Parent.Name,
																					Slot = v658,
																					Berry = v659,
																					Position = BerryPositionResult3,
																					Attempts = 0,
																				}
																				v656 = magnitude19
																				continue
																			end
																			continue
																		end
																		tbl71 = {
																			Bush = v657,
																			BushId = v657.Parent.Name,
																			Slot = v658,
																			Berry = v659,
																			Position = BerryPositionResult3,
																			Attempts = 0,
																		}
																		v656 = magnitude19
																		continue
																	end
																	continue
																end
																continue
															else
																v661 = 0
																if BerryPositionResult3 then
																	if arg222 or os.clock() >= v661 then
																		magnitude19 = (v652.Position - BerryPositionResult3.Position).Magnitude
																		flag77 = not v656
																		if v656 then
																			if magnitude19 < v656 then
																				tbl71 = {
																					Bush = v657,
																					BushId = v657.Parent.Name,
																					Slot = v658,
																					Berry = v659,
																					Position = BerryPositionResult3,
																					Attempts = 0,
																				}
																				v656 = magnitude19
																				continue
																			end
																			continue
																		else
																			if flag77 then
																				tbl71 = {
																					Bush = v657,
																					BushId = v657.Parent.Name,
																					Slot = v658,
																					Berry = v659,
																					Position = BerryPositionResult3,
																					Attempts = 0,
																				}
																				v656 = magnitude19
																				continue
																			end
																			continue
																		end
																		tbl71 = {
																			Bush = v657,
																			BushId = v657.Parent.Name,
																			Slot = v658,
																			Berry = v659,
																			Position = BerryPositionResult3,
																			Attempts = 0,
																		}
																		v656 = magnitude19
																		continue
																	end
																	continue
																end
																continue
															end
															if arg222 or os.clock() >= v661 then
																magnitude19 = (v652.Position - BerryPositionResult3.Position).Magnitude
																flag77 = not v656
																if v656 then
																	if magnitude19 < v656 then
																		tbl71 = {
																			Bush = v657,
																			BushId = v657.Parent.Name,
																			Slot = v658,
																			Berry = v659,
																			Position = BerryPositionResult3,
																			Attempts = 0,
																		}
																		v656 = magnitude19
																		continue
																	end
																	continue
																else
																	if flag77 then
																		tbl71 = {
																			Bush = v657,
																			BushId = v657.Parent.Name,
																			Slot = v658,
																			Berry = v659,
																			Position = BerryPositionResult3,
																			Attempts = 0,
																		}
																		v656 = magnitude19
																		continue
																	end
																	continue
																end
																tbl71 = {
																	Bush = v657,
																	BushId = v657.Parent.Name,
																	Slot = v658,
																	Berry = v659,
																	Position = BerryPositionResult3,
																	Attempts = 0,
																}
																v656 = magnitude19
																continue
															end
															continue
														end
													end
													continue
												end
											end
											return tbl71
										end
										return nil
									end
									tbl10.BerryStep = function()
										local berry = tbl10.States.Berry
										local workspaceRef = fn_3065()
										if workspaceRef and fn_3074("Berry") then
											local target7 = berry.Target
											if not target7 then
												target7 = tbl10.FindBerry()
												berry.Target = target7
												if not target7 then
													fn_3084()
													if tbl10.FindBerry(true) then
														berry.WaitSince = nil
														tbl10.SetStatus("Berry", "Waiting to retry uncollected berries")
														return
													else
														local waitSince = berry.WaitSince
														if not waitSince then
															waitSince = os.clock()
														end
														berry.WaitSince = waitSince
														if os.clock() - berry.WaitSince < 8 then
															tbl10.SetStatus("Berry", "No berries found; waiting for replication")
															return
														else
															tbl10.Hop("Berry")
															return
														end
													end
												end
											end
											berry.WaitSince = nil
											if berry.Request then
												tbl10.Cancel("Berry")
												berry.Target = target7
											end
											local bushId = target7.BushId
											if not bushId then
												bushId = target7.Bush.Parent
												if bushId then
													bushId = target7.Bush.Parent.Name
												end
											end
											target7.BushId = bushId
											local bush = target7.Bush
											if not bush:IsDescendantOf(workspace) then
												for key84, value85 in ipairs(CollectionService:GetTagged("BerryBush")) do
													local v662 = value85
													if v662.Parent and v662.Parent.Name == target7.BushId and v662:IsDescendantOf(workspace) then
														target7.Bush = v662
														bush = v662
														break
													else
														continue
													end
												end
											end
											local isDescendantOfResult = bush:IsDescendantOf(workspace)
											if isDescendantOfResult then
												isDescendantOfResult = tbl6.BerryPosition(bush, target7.Slot, target7.Berry)
												if isDescendantOfResult then
													target7.Position = isDescendantOfResult
												end
											end
											local position4 = target7.Position
											local magnitude20 = (workspaceRef.Position - position4.Position).Magnitude
											if 10 < magnitude20 then
												tbl10.SetStatus("Berry", "Flying to " .. target7.Berry)
												fn_2789(position4 + Vector3.new(0, 2, 0))
												return
											else
												fn_3084()
												while true do
													if isDescendantOfResult then
														target7.MissingSince = nil
														tbl10.SetStatus("Berry", "Collecting " .. target7.Berry)
														local clockResult106 = os.clock()
														local nextClaim2 = berry.NextClaim
														if nextClaim2 then
															if clockResult106 < nextClaim2 then
																return
															end
														else
															if clockResult106 < 0 then
																return
															end
														end
														local clockResult107 = os.clock()
														local verifyUntil = target7.VerifyUntil
														if verifyUntil then
															if clockResult107 < verifyUntil then
																return
															end
														else
															if clockResult107 < 0 then
																return
															end
														end
														if 3 <= target7.Attempts then
															local tbl72 = tbl10.BerryIgnored[target7.Bush]
															if not tbl72 then
																tbl72 = {}
															end
															tbl10.BerryIgnored[target7.Bush] = tbl72
															tbl72[target7.Slot] = os.clock() + 30
															berry.Target = nil
															tbl10.SetStatus("Berry", "Collection not confirmed; retrying this berry in 30 seconds")
															return
														else
															local epoch = berry.Epoch
															local character34 = localPlayer.Character
															local claimRemote2 = tbl10.ClaimRemote
															if not claimRemote2 then
																claimRemote2 = require(ReplicatedStorage.Modules.Net):RemoteFunction("ClaimBerry")
															end
															tbl10.ClaimRemote = claimRemote2
															if fn_3074("Berry") and fn_3065() == workspaceRef and target7.Bush.Parent then
																berry.NextClaim = os.clock() + 0.5
																target7.Attempts = target7.Attempts + 1
																local invokeServerResult5 = tbl10.ClaimRemote:InvokeServer(target7.BushId, target7.Slot)
																if fn_3074("Berry") and berry.Epoch == epoch and localPlayer.Character == character34 then
																	target7.LastClaimSucceeded = invokeServerResult5 == true
																	local clockResult108 = os.clock()
																	local v663
																	if invokeServerResult5 then
																		v663 = 2
																		target7.VerifyUntil = clockResult108 + v663
																		return
																	else
																		v663 = 0.5
																		target7.VerifyUntil = clockResult108 + v663
																		return
																	end
																else
																	return
																end
															else
																return
															end
														end
													elseif target7.LastClaimSucceeded then
														berry.Target = nil
														return
													else
														if 0 < target7.Attempts then
															workspaceRef = workspace
															if bush:IsDescendantOf(workspace) then
																workspaceRef = target7.Slot
																if bush:GetAttribute(workspaceRef) ~= target7.Berry then
																	berry.Target = nil
																	return
																end
															end
														end
														local missingSince2 = target7.MissingSince
														if not missingSince2 then
															missingSince2 = os.clock()
														end
														target7.MissingSince = missingSince2
														if not target7.StreamRequested then
															target7.StreamRequested = true
															task.spawn(function()
																local v664, v665 = pcall(function()
																	localPlayer:RequestStreamAroundAsync(position4.Position, 5)
																	return
																end)
																if not (v664 or not fn_3074("Berry")) then
																	fn_3131("Berry streaming request: " .. tostring(v665))
																end
																return
															end)
														end
														local v666 = os.clock() - target7.MissingSince
														magnitude20 = not (10 < magnitude20)
														if magnitude20 then
															if v666 < 8 then
																tbl10.SetStatus("Berry", "At berry position; waiting for bush replication")
																return
															else
																tbl10.SetStatus("Berry", "Berry no longer present at destination; checking next target")
																berry.Target = nil
																return
															end
														else
															continue
														end
													end
												end
											end
										else
											return
										end
									end
									tbl10.RandomStep = function()
										if not (getgenvResult.AutoRandomFruit ~= true or v37.Generation ~= generation2 or v37.HopPending) then
											local clockResult109 = os.clock()
											local nextRandom = tbl10.NextRandom
											local key85, value86, character35, Humanoid15, BannerClient, boxName, requireResult9, TryGetBannerItemIfActiveAsyncResult, gachaRemote, gachaRemote2, invokeServer, tbl73, v667, v668, typeResult, key86, value87, invokeServerResult6
											if nextRandom then
												if not (clockResult109 < nextRandom) then
													for it85, it86 in pairs(tbl10.States) do
														key85 = it85
														value86 = it86
														if value86.Request then
															return
														end
													end
													character35 = localPlayer.Character
													if character35 then
														Humanoid15 = character35:FindFirstChildOfClass("Humanoid")
														if Humanoid15 and not (Humanoid15.Health <= 0) and localPlayer.Team then
															tbl10.NextRandom = os.clock() + 15
															BannerClient = ReplicatedStorage.Controllers:FindFirstChild("BannerClient")
															boxName = "ZiolesGacha"
															if BannerClient then
																requireResult9 = require(BannerClient)
																boxName = "ZiolesGacha"
																if not (type(requireResult9.TryGetBannerItemIfActiveAsync) ~= "function") then
																	TryGetBannerItemIfActiveAsyncResult = requireResult9.TryGetBannerItemIfActiveAsync()
																	boxName = "ZiolesGacha"
																	if not (type(TryGetBannerItemIfActiveAsyncResult) ~= "table") then
																		boxName = "ZiolesGacha"
																		if not (type(TryGetBannerItemIfActiveAsyncResult.BoxName) ~= "string") then
																			boxName = TryGetBannerItemIfActiveAsyncResult.BoxName
																		end
																	end
																end
															end
															gachaRemote = tbl10.GachaRemote
															if not gachaRemote then
																gachaRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("GachaNetworkRF")
															end
															tbl10.GachaRemote = gachaRemote
															tbl10.RandomCloseUntil = os.clock() + 8
															gachaRemote2 = tbl10.GachaRemote
															invokeServer = gachaRemote2.InvokeServer
															tbl73 = {Context = "Check", BoxName = boxName}
															if boxName ~= "ZiolesGacha" then
																v667 = nil
															else
																v667 = "Blox Fruit Gacha"
															end
															tbl73.SpokeNPC = v667
															v668 = invokeServer(gachaRemote2, tbl73)
															typeResult = type(v668)
															if not (typeResult ~= "table" or (v668.RequirementsMet ~= true or getgenvResult.AutoRandomFruit ~= true) or (v37.Generation ~= generation2 or v37.HopPending or (localPlayer.Character ~= character35 or Humanoid15.Health <= 0))) then
																for it87, it88 in pairs(tbl10.States) do
																	key86 = it87
																	value87 = it88
																	if value87.Request then
																		return
																	end
																end
																tbl10.RandomCloseUntil = os.clock() + 8
																invokeServerResult6 = tbl10.GachaRemote:InvokeServer({Context = "Purchase", BoxName = boxName})
																if typeResult ~= "0" and v37.Generation == generation2 then
																	tbl10.RandomCloseUntil = os.clock() + 8
																	tbl10.CloseRandomUI()
																	fn_3131("Random Fruit: " .. boxName .. " | response " .. tostring(invokeServerResult6))
																end
															end
														end
													end
												end
											elseif not (clockResult109 < 0) then
												for it89, it90 in pairs(tbl10.States) do
													key85 = it89
													value86 = it90
													if value86.Request then
														return
													end
												end
												character35 = localPlayer.Character
												if character35 then
													Humanoid15 = character35:FindFirstChildOfClass("Humanoid")
													if Humanoid15 and not (Humanoid15.Health <= 0) and localPlayer.Team then
														tbl10.NextRandom = os.clock() + 15
														BannerClient = ReplicatedStorage.Controllers:FindFirstChild("BannerClient")
														boxName = "ZiolesGacha"
														if BannerClient then
															requireResult9 = require(BannerClient)
															boxName = "ZiolesGacha"
															if not (type(requireResult9.TryGetBannerItemIfActiveAsync) ~= "function") then
																TryGetBannerItemIfActiveAsyncResult = requireResult9.TryGetBannerItemIfActiveAsync()
																boxName = "ZiolesGacha"
																if not (type(TryGetBannerItemIfActiveAsyncResult) ~= "table") then
																	boxName = "ZiolesGacha"
																	if not (type(TryGetBannerItemIfActiveAsyncResult.BoxName) ~= "string") then
																		boxName = TryGetBannerItemIfActiveAsyncResult.BoxName
																	end
																end
															end
														end
														gachaRemote = tbl10.GachaRemote
														if not gachaRemote then
															gachaRemote = require(ReplicatedStorage.Modules.Net):RemoteFunction("GachaNetworkRF")
														end
														tbl10.GachaRemote = gachaRemote
														tbl10.RandomCloseUntil = os.clock() + 8
														gachaRemote2 = tbl10.GachaRemote
														invokeServer = gachaRemote2.InvokeServer
														tbl73 = {Context = "Check", BoxName = boxName}
														if boxName ~= "ZiolesGacha" then
															v667 = nil
														else
															v667 = "Blox Fruit Gacha"
														end
														tbl73.SpokeNPC = v667
														v668 = invokeServer(gachaRemote2, tbl73)
														typeResult = type(v668)
														if not (typeResult ~= "table" or (v668.RequirementsMet ~= true or getgenvResult.AutoRandomFruit ~= true) or (v37.Generation ~= generation2 or v37.HopPending or (localPlayer.Character ~= character35 or Humanoid15.Health <= 0))) then
															for it91, it92 in pairs(tbl10.States) do
																key86 = it91
																value87 = it92
																if value87.Request then
																	return
																end
															end
															tbl10.RandomCloseUntil = os.clock() + 8
															invokeServerResult6 = tbl10.GachaRemote:InvokeServer({Context = "Purchase", BoxName = boxName})
															if typeResult ~= "0" and v37.Generation == generation2 then
																tbl10.RandomCloseUntil = os.clock() + 8
																tbl10.CloseRandomUI()
																fn_3131("Random Fruit: " .. boxName .. " | response " .. tostring(invokeServerResult6))
															end
														end
													end
												end
											end
										end
										return
									end
									tbl10.Position = function(arg223)
										local tbl74
										if type(arg223) ~= "table" or not arg223 then
											tbl74 = {}
										else
											tbl74 = arg223
										end
										local tonumberResult14, tonumberResult15, tonumberResult16
										if type(arg223) ~= "string" then
											if not (#tbl74 < 3) then
												tonumberResult14 = tonumber(tbl74[1])
												tonumberResult15 = tonumber(tbl74[2])
												tonumberResult16 = tonumber(tbl74[3])
												if tonumberResult14 and tonumberResult15 and (tonumberResult16 and tonumberResult14 == tonumberResult14) and not (tonumberResult15 ~= tonumberResult15 or tonumberResult16 ~= tonumberResult16 or not (not (1000000 < math.abs(tonumberResult14)) and not (1000000 < math.abs(tonumberResult15)))) and not (1000000 < math.abs(tonumberResult16)) then
													return CFrame.new(tonumberResult14, tonumberResult15, tonumberResult16)
												end
												return nil
											end
										else
											for i4 in arg223:gmatch("[^,%s]+") do
												local tonumberResult17 = tonumber(i4)
												if tonumberResult17 then
													tbl74[#tbl74 + 1] = tonumberResult17
													continue
												end
												return nil
											end
											if not (#tbl74 < 3) then
												tonumberResult14 = tonumber(tbl74[1])
												tonumberResult15 = tonumber(tbl74[2])
												tonumberResult16 = tonumber(tbl74[3])
												if tonumberResult14 and tonumberResult15 and (tonumberResult16 and tonumberResult14 == tonumberResult14) and not (tonumberResult15 ~= tonumberResult15 or tonumberResult16 ~= tonumberResult16 or not (not (1000000 < math.abs(tonumberResult14)) and not (1000000 < math.abs(tonumberResult15)))) and not (1000000 < math.abs(tonumberResult16)) then
													return CFrame.new(tonumberResult14, tonumberResult15, tonumberResult16)
												end
												return nil
											end
										end
										return nil
									end
									tbl10.SelectServer = function(arg224, arg225)
										local sea = tbl10.States[arg225].Sea
										local v669
										if sea then
											v669 = sea
										else
											v669 = fn_1024()
										end
										local v670 = v669
										for key87, value88 in pairs(v37.BossVisited) do
											local v671 = key87
											local v672 = value88
											if type(v672) == "number" and not (os.time() - v672 >= tbl15.VisitedSeconds) then
												continue
											else
												v37.BossVisited[v671] = nil
												continue
											end
										end
										local v673, v674, v675 = ipairs(arg224)
										while true do
											local v676, v677 = v673(v674, v675)
											v675 = v676
											if v676 == nil then
												return
											else
												local v678 = v677
												while true do
													if type(v678) ~= "table" then
														break
													else
														local v679, job_id, v680, v681, id
														while true do
															local readJobId2 = tbl15.ReadJobId
															local jobid2 = v678.Jobid
															if jobid2 then
																v681 = readJobId2
																id = jobid2
																v680 = 262
																break
															else
																v679 = readJobId2
																job_id = v678.Job_id
																if job_id then
																	v680 = 1560
																	break
																else
																	job_id = v678.jobId
																	if job_id then
																		v680 = 1560
																		break
																	else
																		job_id = v678.JobId
																		if not job_id then
																			job_id = v678.jobid
																		end
																		if job_id then
																			v680 = 1560
																			break
																		else
																			v681 = v679
																			id = v678.id
																			v680 = 262
																			break
																		end
																	end
																end
															end
														end
														if v680 == 262 then
															while true do
																v679 = v681
																job_id = id
																v680 = 1560
																break
															end
														end
														if v680 == 1560 then
															local v682, placeid2, tonumberResult18, match, v683
															while true do
																v682 = v679(job_id)
																local place_id2 = v678.place_id
																if place_id2 then
																	placeid2 = place_id2
																	v680 = 405
																	break
																else
																	local placeId
																	while true do
																		placeId = v678.placeId
																		if placeId then
																			v680 = 1398
																			break
																		else
																			placeId = v678.PlaceId
																			if placeId then
																				v680 = 1398
																				break
																			else
																				placeid2 = v678.placeid
																				v680 = 405
																				break
																			end
																		end
																	end
																	if v680 == 1398 then
																		tonumberResult18 = tonumber(placeId)
																		local players = v678.players
																		if players then
																			local tostringResult32 = tostring(players)
																			match = tostringResult32.match
																			v683 = tostringResult32
																			v680 = 1444
																			break
																		else
																			v680 = 1161
																			break
																		end
																	else
																		break
																	end
																end
															end
															if v680 == 405 then
																while true do
																	tonumberResult18 = tonumber(placeid2)
																	local players2 = v678.players
																	if players2 then
																		local tostringResult33 = tostring(players2)
																		match = tostringResult33.match
																		v683 = tostringResult33
																		v680 = 1444
																		break
																	else
																		v680 = 1161
																		break
																	end
																end
															end
															local v684, v685, tonumberResult19
															if v680 == 1161 then
																while true do
																	local players3 = v678.Players
																	if players3 then
																		local v686
																		v686, v684 = tostring(players3):match("^(%d+)%s*/%s*(%d+)$")
																		local tonumberResult20 = tonumber(v686)
																		if tonumberResult20 then
																			v685 = v684
																			tonumberResult19 = tonumberResult20
																			v680 = 1083
																			break
																		else
																			v680 = 463
																			break
																		end
																	else
																		local tostringResult34 = tostring("")
																		match = tostringResult34.match
																		v683 = tostringResult34
																		v680 = 1444
																		break
																	end
																end
															end
															local v687, v688, flag78
															if v680 == 1444 then
																while true do
																	local v689
																	v689, v684 = match(v683, "^(%d+)%s*/%s*(%d+)$")
																	local tonumberResult21 = tonumber(v689)
																	if tonumberResult21 then
																		v687 = tonumberResult21
																		local tonumberResult22 = tonumber(v684)
																		if tonumberResult22 then
																			v688 = tonumberResult22
																			if v682 then
																				v680 = 843
																				break
																			else
																				flag78 = v682
																				v680 = 546
																				break
																			end
																		else
																			v680 = 963
																			break
																		end
																	else
																		v680 = 463
																		break
																	end
																end
															end
															if v680 == 463 then
																while true do
																	v685 = v684
																	tonumberResult19 = tonumber(v678.playing)
																	v680 = 1083
																	break
																end
															end
															local tonumberResult23
															if v680 == 1083 then
																while true do
																	v687 = tonumberResult19
																	local tonumberResult24 = tonumber(v685)
																	if tonumberResult24 then
																		tonumberResult23 = tonumberResult24
																		v680 = 966
																		break
																	else
																		v680 = 963
																		break
																	end
																end
															end
															if v680 == 963 then
																while true do
																	tonumberResult23 = tonumber(v678.maxPlayers)
																	v680 = 966
																	break
																end
															end
															if v680 == 966 then
																while true do
																	v688 = tonumberResult23
																	if v682 then
																		v680 = 843
																		break
																	elseif not v682 then
																		v680 = 149
																		break
																	else
																		v680 = 600
																		break
																	end
																end
															end
															if v680 == 843 then
																while true do
																	if v682 == game.JobId or not not v37.BossVisited[v682] then
																		v680 = 149
																		break
																	else
																		flag78 = tbl17[tonumberResult18] == v670
																		v680 = 546
																		break
																	end
																end
															end
															if v680 == 546 then
																while true do
																	if not flag78 then
																		v680 = 149
																		break
																	elseif not v687 or not v688 or v687 < v688 then
																		v680 = 600
																		break
																	else
																		local v690, v691 = v673(v674, v675)
																		v675 = v690
																		if v690 == nil then
																			return
																		else
																			v678 = v691
																			v680 = 202
																			break
																		end
																	end
																end
															end
															if v680 == 600 then
																if arg225 ~= "Fruit" then
																	return v682, tonumberResult18, nil
																else
																	local position5 = tbl10.Position
																	local cframe = v678.cframe
																	if not cframe then
																		cframe = v678.CFrame
																	end
																	local v692 = position5(cframe)
																	if v692 then
																		return v682, tonumberResult18, v692
																	else
																		return v682, tonumberResult18, nil
																	end
																end
															else
																if v680 == 202 then
																	continue
																end
																break
															end
														end
													end
												end
												continue
											end
										end
									end
									tbl10.CanHop = function(arg226, arg227)
										local v693 = tbl10.States[arg226]
										local character36 = localPlayer.Character
										local v694, Humanoid16
										if character36 then
											v694 = v693
											Humanoid16 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
										else
											v694 = v693
											Humanoid16 = character36
										end
										local v695 = v694
										local v696 = Humanoid16
										local v697 = fn_3074(arg226)
										local flag79
										if v697 then
											flag79 = v695.Request == arg227
										else
											flag79 = v697
										end
										if flag79 then
											flag79 = v695.Epoch == arg227.Epoch
										end
										if flag79 then
											flag79 = not tbl10.RandomBusy
										end
										if flag79 then
											flag79 = game.JobId == arg227.JobId
										end
										if flag79 then
											flag79 = localPlayer.Character == arg227.Character
										end
										if flag79 then
											flag79 = fn_1024() == arg227.Sea
										end
										if flag79 then
											flag79 = v696
										end
										if flag79 then
											flag79 = v696.Health > 0
										end
										if flag79 then
											flag79 = not tbl15.HasProtectedItem()
										end
										if flag79 then
											flag79 = not fn_972("Holy Torch")
										end
										if flag79 then
											flag79 = #tbl10.PendingFruit(arg226, true) == 0
										end
										if flag79 then
											flag79 = not tbl10.FindTarget(arg226)
										end
										if flag79 then
											local flag80 = arg226 == "Pirate"
											local FindResult
											if flag80 then
												FindResult = v248.Find(true)
											else
												FindResult = flag80
											end
											flag79 = not FindResult
										end
										if flag79 then
											flag79 = fn_3074(arg226)
										end
										if flag79 then
											flag79 = v695.Request == arg227
										end
										if flag79 then
											flag79 = v695.Epoch == arg227.Epoch
										end
										if flag79 then
											flag79 = not tbl10.RandomBusy
										end
										if flag79 then
											flag79 = game.JobId == arg227.JobId
										end
										if flag79 then
											flag79 = localPlayer.Character == arg227.Character
										end
										if flag79 then
											flag79 = fn_1024() == arg227.Sea
										end
										if flag79 then
											flag79 = v696.Health > 0
										end
										if flag79 then
											flag79 = not tbl15.HasProtectedItem()
										end
										if flag79 then
											flag79 = not fn_972("Holy Torch")
										end
										return flag79
									end
									tbl10.Hop = function(arg228)
										local v698 = tbl10.States[arg228]
										if tbl15.SupportsApi(v698.Slug) then
											local v699, v700, v701, clockResult110, flag81
											while true do
												if arg228 == "Berry" then
													if v698.Target or v698.Request or v37.HopPending then
														return
													else
														v699 = true
														v700 = 1
														v701 = 4734
														break
													end
												elseif v698.Request or (v37.HopPending or tbl10.RandomBusy) then
													return
												else
													clockResult110 = os.clock()
													local nextHop4 = v698.NextHop
													if not nextHop4 then
														v701 = 2999
														break
													elseif clockResult110 < nextHop4 then
														return
													else
														local HasProtectedItemResult4 = tbl15.HasProtectedItem()
														if HasProtectedItemResult4 then
															flag81 = HasProtectedItemResult4
															v701 = 886
															break
														else
															v700 = 0
															v701 = 4734
															break
														end
													end
												end
											end
											local v702
											if v701 == 4734 then
												while true do
													while true do
														local v703
														while true do
															if v700 == 0 then
																v703 = fn_972("Holy Torch")
																v701 = 2334
																break
															elseif v699 then
																if tbl10.RandomBusy then
																	return
																else
																	clockResult110 = os.clock()
																	local nextHop5 = v698.NextHop
																	if not nextHop5 then
																		v701 = 2999
																		break
																	elseif clockResult110 < nextHop5 then
																		return
																	else
																		local HasProtectedItemResult5 = tbl15.HasProtectedItem()
																		if HasProtectedItemResult5 then
																			v703 = HasProtectedItemResult5
																			v701 = 2334
																			break
																		else
																			v700 = 0
																			v701 = 4734
																			break
																		end
																	end
																end
															else
																v701 = 3468
																break
															end
														end
														if v701 == 2334 then
															v702 = v703
															if v702 then
																v701 = 2201
																break
															else
																v699 = false
																v700 = 1
																continue
															end
														else
															if v701 == 4734 then
																continue
															end
															break
														end
													end
													break
												end
											end
											if v701 == 2999 then
												while true do
													if clockResult110 < 0 then
														return
													else
														local HasProtectedItemResult6 = tbl15.HasProtectedItem()
														local v704
														if HasProtectedItemResult6 then
															v704 = HasProtectedItemResult6
														else
															v704 = fn_972("Holy Torch")
														end
														v702 = v704
														if v702 then
															v701 = 2201
															break
														else
															v701 = 3468
															break
														end
													end
												end
											end
											if v701 == 3468 then
												while true do
													flag81 = #tbl10.PendingFruit(arg228, true) > 0
													v701 = 886
													break
												end
											end
											if v701 == 886 then
												while true do
													v702 = flag81
													v701 = 2201
													break
												end
											end
											if v701 == 2201 then
												local v705
												if v702 then
													v705 = false
												else
													v705 = true
												end
												if v705 then
													if #tbl10.CarriedFruit() > 0 then
														fn_1504("Carried fruit is already stored or storage is full; continuing API hop. Unstored duplicates may be lost.", "event-fruit-duplicate-hop", 15)
													end
													local tbl75 = {
														Epoch = v698.Epoch,
														Sea = fn_1024(),
														JobId = game.JobId,
														Character = localPlayer.Character,
													}
													v698.Request = tbl75
													v698.NextHop = os.clock() + 15
													tbl10.SetStatus(arg228, "Searching " .. v698.Slug .. " server API")
													local spawn3 = task.spawn
													local bxorResult2 = 201922630
													local function fn_1900()
														local v714, v715 = xpcall(function()
															local FetchServersResult9 = tbl15.FetchServers(v698.Slug)
															if tbl10.CanHop(arg228, tbl75) then
																local v706, v707, v708 = tbl10.SelectServer(FetchServersResult9, arg228)
																if not v706 then
																	tbl10.SetStatus(arg228, "No available API server; retrying in 15 seconds")
																elseif tbl10.CanHop(arg228, tbl75) then
																	local __ServerBrowser8 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
																	local v709, tbl76, v710, isAResult15
																	if __ServerBrowser8 then
																		v709 = v706
																		tbl76 = v708
																		v710 = __ServerBrowser8
																		isAResult15 = v710:IsA("RemoteFunction")
																	else
																		v709 = v706
																		tbl76 = v708
																		v710 = __ServerBrowser8
																		isAResult15 = v710
																	end
																	assert(isAResult15, "ReplicatedStorage.__ServerBrowser is unavailable")
																	if arg228 == "Fruit" then
																		local v711 = v698
																		if tbl76 then
																			local v712 = v709
																			local v713 = tbl76
																			v709 = v712
																			tbl76 = {JobId = v712, Position = {v713.X, v713.Y, v713.Z}}
																		end
																		if not tbl76 then
																			tbl76 = nil
																		end
																		v711.Hint = tbl76
																	end
																	v37.BossVisited[v709] = os.time()
																	v37.BossVisited[game.JobId] = os.time()
																	fn_2319()
																	if tbl10.CanHop(arg228, tbl75) then
																		v37.HopPending = true
																		tbl75.Teleporting = true
																		tbl10.SetStatus(arg228, "Joining event server")
																		assert(v710:InvokeServer("teleport", v709) ~= false, "Event server teleport rejected")
																		local delay = task.delay
																		local bxorResult3 = 308333703
																		local function fn_1240()
																			local flag82 = v37.Generation == generation2
																			if bxorResult3 + 416200152 == 319164121 then
																				bxorResult3 = bit32.bxor(bxorResult3, 1859156809)
																			end
																			if flag82 then
																				while true do
																					if v698.Request == tbl75 then
																						v698.Request = nil
																						v37.HopPending = false
																						tbl10.SetStatus(arg228, "Transfer timed out; retrying")
																					end
																					if bxorResult3 + 127956868 == 500942436 then
																						break
																					end
																				end
																			end
																			return
																		end
																		bxorResult3 = bit32.bxor(bxorResult3, 73106023)
																		delay(25, fn_1240)
																	end
																end
															end
															return
														end, debug.traceback)
														local flag83 = v698.Request == tbl75
														if bxorResult2 ~= 96630933 then
															bxorResult2 = bit32.bxor(bxorResult2, 955155761)
														end
														if flag83 then
															if not (v714 and tbl75.Teleporting) then
																v698.Request = nil
																v37.HopPending = false
															end
															while bxorResult2 + 360979635 ~= 457610568 do
																v698.Request = nil
																v37.HopPending = false
															end
														end
														if not (v714 or v37.Generation ~= generation2) then
															fn_3063(v715, arg228, "APIHop")
														end
														return
													end
													bxorResult2 = bit32.bxor(bxorResult2, 164323539)
													spawn3(fn_1900)
													return
												else
													tbl10.SetStatus(arg228, "Hop paused: store carried fruit / keep protected items safe")
													return
												end
											end
										else
											tbl10.SetStatus(arg228, tbl15.UnsupportedApiMessage)
											return
										end
									end
									tbl10.Pickup = function(arg229)
										local fruit = tbl10.States.Fruit
										local v716 = fn_3065()
										if arg229 then
											local Handle2 = arg229:FindFirstChild("Handle")
											if Handle2 and v716 then
												if fruit.Target ~= arg229 then
													fruit.Target = arg229
													fruit.PickupSince = nil
												end
												tbl10.SetStatus("Fruit", "Collecting " .. arg229.Name)
												local magnitude21 = (v716.Position - Handle2.Position).Magnitude
												if 8 < magnitude21 then
													fn_2789(Handle2.CFrame)
												else
													fn_3084()
													local pickupSince = fruit.PickupSince
													if not pickupSince then
														pickupSince = os.clock()
													end
													fruit.PickupSince = pickupSince
													local firetouchinterest_4 = getgenvResult.firetouchinterest
													if not firetouchinterest_4 then
														firetouchinterest_4 = firetouchinterest
													end
													local Humanoid17
													if type(firetouchinterest_4) ~= "function" then
														if type(firetouchinterest_4) ~= "function" and localPlayer.Character then
															Humanoid17 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
															if Humanoid17 then
																Humanoid17:MoveTo(Handle2.Position)
															end
														end
													else
														local clockResult111 = os.clock()
														local nextTouch = fruit.NextTouch
														if nextTouch then
															if nextTouch <= clockResult111 then
																fruit.NextTouch = os.clock() + 1
																firetouchinterest_4(v716, Handle2, 0)
																firetouchinterest_4(v716, Handle2, 1)
															elseif type(firetouchinterest_4) ~= "function" and localPlayer.Character then
																Humanoid17 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
																if Humanoid17 then
																	Humanoid17:MoveTo(Handle2.Position)
																end
															end
														elseif not (0 <= clockResult111) then
															if type(firetouchinterest_4) ~= "function" and localPlayer.Character then
																Humanoid17 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
																if Humanoid17 then
																	Humanoid17:MoveTo(Handle2.Position)
																end
															end
														else
															fruit.NextTouch = os.clock() + 1
															firetouchinterest_4(v716, Handle2, 0)
															firetouchinterest_4(v716, Handle2, 1)
														end
													end
													while true do
														local v717 = os.clock() - fruit.PickupSince
														if not (10 < v717) then
															break
														end
														local fruitIgnored = tbl10.FruitIgnored
														Handle2 = os.clock() + 30
														fruitIgnored[arg229] = Handle2
														fruit.Target = nil
														fruit.PickupSince = nil
														firetouchinterest_4 = not (v717 < magnitude21)
														if firetouchinterest_4 then
															tbl10.SetStatus("Fruit", "Pickup not confirmed; retrying this fruit later")
															break
														end
														fruit.NextTouch = os.clock() + 1
														firetouchinterest_4(v716, Handle2, 0)
														firetouchinterest_4(v716, Handle2, 1)
													end
												end
											end
										end
										return
									end
									tbl10.FindIsland = function(arg230)
										local v718 = tbl10.States[arg230]
										local Map9 = workspace:FindFirstChild("Map")
										local findFirstChildResult11
										if Map9 then
											findFirstChildResult11 = Map9:FindFirstChild(v718.Island)
											if not findFirstChildResult11 then
												findFirstChildResult11 = workspace:FindFirstChild("_WorldOrigin")
												if findFirstChildResult11 then
													findFirstChildResult11 = findFirstChildResult11:FindFirstChild("Locations")
													if findFirstChildResult11 then
														findFirstChildResult11 = findFirstChildResult11:FindFirstChild(v718.Location)
													end
												end
											end
										else
											findFirstChildResult11 = workspace:FindFirstChild("_WorldOrigin")
											if findFirstChildResult11 then
												findFirstChildResult11 = findFirstChildResult11:FindFirstChild("Locations")
												if findFirstChildResult11 then
													findFirstChildResult11 = findFirstChildResult11:FindFirstChild(v718.Location)
												end
											end
										end
										return findFirstChildResult11
									end
									tbl10.IslandDestination = function(arg231, arg232)
										local v719 = tbl10.States[arg231]
										local CFrame_2 = arg232:GetAttribute("CFrame")
										if typeof(CFrame_2) ~= "CFrame" then
											if arg232:IsA("Model") then
												CFrame_2 = arg232:GetPivot()
											elseif arg232:IsA("BasePart") then
												CFrame_2 = arg232.CFrame
											end
										end
										if typeof(CFrame_2) ~= "CFrame" then
											return nil
										end
										local v720, ShrineDialogPart, cFrame7
										if arg231 ~= "Kitsune" then
											local NPCs3 = workspace:FindFirstChild("NPCs")
											local findFirstChild4, nPC
											if NPCs3 then
												local findFirstChildResult12 = NPCs3:FindFirstChild(v719.NPC)
												if findFirstChildResult12 then
													local HumanoidRootPart8 = findFirstChildResult12:FindFirstChild("HumanoidRootPart")
													if HumanoidRootPart8 and HumanoidRootPart8:IsA("BasePart") and (HumanoidRootPart8.Position - CFrame_2.Position).Magnitude < 2500 then
														v720 = HumanoidRootPart8.CFrame * CFrame.new(0, 0, 6)
														return v720, true
													end
													findFirstChild4 = arg232.FindFirstChild
													if arg231 ~= "Volcanic" then
														nPC = v719.NPC
													else
														nPC = "FossilExpertSpawn"
													end
													ShrineDialogPart = findFirstChild4(arg232, nPC, true)
													if ShrineDialogPart and ShrineDialogPart:IsA("BasePart") then
														cFrame7 = ShrineDialogPart.CFrame
														v720 = cFrame7 + Vector3.new(0, 4, 0)
														return v720, true
													end
													return CFrame_2 + Vector3.new(0, 80, 0), false
												end
											end
											findFirstChild4 = arg232.FindFirstChild
											if arg231 ~= "Volcanic" then
												nPC = v719.NPC
											else
												nPC = "FossilExpertSpawn"
											end
											ShrineDialogPart = findFirstChild4(arg232, nPC, true)
											if ShrineDialogPart and ShrineDialogPart:IsA("BasePart") then
												cFrame7 = ShrineDialogPart.CFrame
												v720 = cFrame7 + Vector3.new(0, 4, 0)
												return v720, true
											end
											return CFrame_2 + Vector3.new(0, 80, 0), false
										else
											ShrineDialogPart = arg232:FindFirstChild("ShrineDialogPart", true)
											if ShrineDialogPart and ShrineDialogPart:IsA("BasePart") then
												cFrame7 = ShrineDialogPart.CFrame
												v720 = cFrame7 + Vector3.new(0, 4, 0)
												return v720, true
											end
											local ShrineInactive = arg232:FindFirstChild("ShrineInactive", true)
											if ShrineInactive and ShrineInactive:IsA("Model") then
												cFrame7 = ShrineInactive:GetPivot()
												v720 = cFrame7 + Vector3.new(0, 4, 0)
												return v720, true
											end
											return CFrame_2 + Vector3.new(0, 80, 0), false
										end
										return v720, true
									end
									tbl10.IslandStep = function(arg233)
										local FindIslandResult = tbl10.FindIsland(arg233)
										if FindIslandResult then
											local v721, v722 = tbl10.IslandDestination(arg233, FindIslandResult)
											local v723 = fn_3065()
											if v721 and v723 then
												if 8 < (v723.Position - v721.Position).Magnitude then
													local setStatus19 = tbl10.SetStatus
													local v724
													if v722 then
														local nPC2 = tbl10.States[arg233].NPC
														if not nPC2 then
															nPC2 = "Kitsune shrine"
														end
														v724 = "Tweening to " .. nPC2
													else
														v724 = "Approaching island; waiting for target replication"
													end
													setStatus19(arg233, v724)
													fn_2789(v721)
												elseif v722 then
													fn_3084()
													tbl10.SetStatus(arg233, "Arrived at island")
												else
													fn_3039()
													fn_691(false)
													fn_1758(true)
													tbl10.SetStatus(arg233, "At island; waiting for target replication")
												end
											else
												fn_3084()
												tbl10.SetStatus(arg233, "Waiting for island position replication")
											end
										else
											fn_3084()
											tbl10.SetStatus(arg233, "Waiting for island to spawn in this server")
										end
										return
									end
									tbl10.Step = function(arg234)
										if fn_3074(arg234) then
											local v725 = tbl10.States[arg234]
											local character37 = localPlayer.Character
											local Humanoid18
											if character37 then
												Humanoid18 = character37:FindFirstChildOfClass("Humanoid")
											else
												Humanoid18 = character37
											end
											local v726 = fn_3065()
											local islandStep
											if v726 and Humanoid18 and not (Humanoid18.Health <= 0) then
												if v725.Character ~= character37 then
													tbl10.Cancel(arg234)
													v725.Character = character37
												end
												if arg234 == "Pirate" and (v248.Find(false) or v248.Find(true)) and v725.Request then
													tbl10.Cancel(arg234)
													v725.Character = character37
												end
												if v37.HopPending then
													return
												elseif v725.Island then
													islandStep = tbl10.IslandStep
												else
													local berryStep, v727
													while true do
														if arg234 ~= "Berry" then
															local FindTargetResult
															while true do
																if v725.Sea then
																	if fn_1024() ~= v725.Sea then
																		if not (0 < #tbl10.PendingFruit(arg234, true)) and not tbl15.HasProtectedItem() then
																			tbl10.SetStatus(arg234, "Traveling to Sea " .. v725.Sea)
																			if v725.Sea ~= 2 then
																				berryStep = fn_3186
																				v727 = 84
																				break
																			else
																				berryStep = fn_2734
																				v727 = 84
																				break
																			end
																		else
																			tbl10.SetStatus(arg234, "Travel paused: store fruit / protect carried items")
																			return
																		end
																	else
																		FindTargetResult = tbl10.FindTarget(arg234)
																		if FindTargetResult then
																			v727 = 95
																			break
																		else
																			while true do
																				fn_1324()
																				if arg234 ~= "Pirate" then
																					v727 = 447
																					break
																				else
																					FindTargetResult = v248.Find(true)
																					if FindTargetResult then
																						v727 = 110
																						break
																					else
																						v727 = 447
																						break
																					end
																				end
																			end
																			if v727 == 447 then
																				if v725.RewardUntil then
																					v727 = 180
																					break
																				else
																					v727 = 357
																					break
																				end
																			else
																				break
																			end
																		end
																	end
																else
																	FindTargetResult = tbl10.FindTarget(arg234)
																	if FindTargetResult then
																		v727 = 95
																		break
																	else
																		while true do
																			fn_1324()
																			if arg234 ~= "Pirate" then
																				v727 = 103
																				break
																			else
																				FindTargetResult = v248.Find(true)
																				if FindTargetResult then
																					v727 = 110
																					break
																				else
																					v727 = 103
																					break
																				end
																			end
																		end
																		if v727 == 103 then
																			if v725.RewardUntil then
																				v727 = 180
																				break
																			elseif not (0 < #tbl10.PendingFruit(arg234)) then
																				while true do
																					if arg234 ~= "Pirate" then
																						v727 = 208
																						break
																					else
																						FindTargetResult = tbl10.Castle
																						if FindTargetResult then
																							v727 = 214
																							break
																						else
																							v727 = 208
																							break
																						end
																					end
																				end
																				if v727 == 208 then
																					while true do
																						FindTargetResult = arg234 == "Factory"
																						if FindTargetResult then
																							FindTargetResult = tbl10.Factory
																							v727 = 214
																							break
																						else
																							v727 = 214
																							break
																						end
																					end
																				end
																				if v727 == 214 then
																					if arg234 ~= "Fruit" then
																						v727 = 217
																						break
																					else
																						v727 = 221
																						break
																					end
																				end
																			else
																				v727 = 190
																				break
																			end
																		else
																			break
																		end
																	end
																end
															end
															if v727 == 110 then
																while true do
																	v725.WaitSince = nil
																	tbl10.SetStatus(arg234, "Approaching Castle pirates / waiting for replication")
																	FindTargetResult = FindTargetResult.HumanoidRootPart.CFrame
																	v727 = 175
																	break
																end
															end
															if v727 == 180 then
																while true do
																	if os.clock() < v725.RewardUntil then
																		tbl10.SetStatus(arg234, "Waiting for event reward")
																		return
																	else
																		v727 = 357
																		break
																	end
																end
															end
															if v727 == 357 then
																while true do
																	if 0 < #tbl10.PendingFruit(arg234) then
																		v727 = 190
																		break
																	else
																		while true do
																			if arg234 ~= "Pirate" then
																				v727 = 378
																				break
																			else
																				FindTargetResult = tbl10.Castle
																				if FindTargetResult then
																					v727 = 384
																					break
																				else
																					v727 = 378
																					break
																				end
																			end
																		end
																		if v727 == 378 then
																			while true do
																				FindTargetResult = arg234 == "Factory"
																				if FindTargetResult then
																					FindTargetResult = tbl10.Factory
																					v727 = 384
																					break
																				else
																					v727 = 384
																					break
																				end
																			end
																		end
																		if v727 == 384 then
																			if arg234 ~= "Fruit" then
																				v727 = 225
																				break
																			else
																				v727 = 221
																				break
																			end
																		end
																	end
																end
															end
															if v727 == 190 then
																fn_3084()
																local setStatus20 = tbl10.SetStatus
																local v728
																if getgenvResult.AutoStoreFruit ~= true then
																	v728 = "Fruit collected; enable Auto Store Fruit before hopping"
																else
																	v728 = "Waiting for fruit storage"
																end
																setStatus20(arg234, v728)
																return
															end
															if v727 == 221 then
																while true do
																	if type(v725.Hint) ~= "table" or v725.Hint.JobId ~= game.JobId then
																		v727 = 225
																		break
																	else
																		FindTargetResult = tbl10.Position(v725.Hint.Position)
																		v727 = 217
																		break
																	end
																end
															end
															if v727 == 217 then
																while true do
																	if FindTargetResult then
																		v727 = 252
																		break
																	else
																		local waitSince2 = v725.WaitSince
																		if not waitSince2 then
																			waitSince2 = os.clock()
																		end
																		v725.WaitSince = waitSince2
																		if arg234 ~= "Pirate" then
																			v727 = 159
																			break
																		else
																			v727 = 137
																			break
																		end
																	end
																end
															end
															if v727 == 225 then
																while true do
																	if FindTargetResult then
																		v727 = 252
																		break
																	else
																		v727 = 122
																		break
																	end
																end
															end
															if v727 == 252 then
																while true do
																	if v725.WaitSince then
																		v727 = 122
																		break
																	else
																		local setStatus21 = tbl10.SetStatus
																		local v729
																		if arg234 ~= "Pirate" then
																			if arg234 ~= "Factory" then
																				v729 = "API fruit position"
																			else
																				v729 = "Factory"
																			end
																		else
																			v729 = "Castle gate"
																		end
																		setStatus21(arg234, "Approaching " .. v729)
																		if 60 < (v726.Position - FindTargetResult.Position).Magnitude then
																			v727 = 175
																			break
																		else
																			fn_3084()
																			v727 = 122
																			break
																		end
																	end
																end
															end
															local pickup
															if v727 == 175 then
																while true do
																	pickup = fn_2789
																	v727 = 176
																	break
																end
															end
															if v727 == 122 then
																while true do
																	local waitSince3 = v725.WaitSince
																	if not waitSince3 then
																		waitSince3 = os.clock()
																	end
																	v725.WaitSince = waitSince3
																	if arg234 ~= "Pirate" and (arg234 ~= "Fruit" or not FindTargetResult) then
																		v727 = 159
																		break
																	else
																		v727 = 137
																		break
																	end
																end
															end
															local v730
															if v727 == 137 then
																while true do
																	v730 = 15
																	v727 = 139
																	break
																end
															end
															if v727 == 159 then
																while true do
																	v730 = 8
																	v727 = 139
																	break
																end
															end
															if v727 == 139 then
																while true do
																	local v731 = v730 - (os.clock() - v725.WaitSince)
																	if 0 < v731 then
																		tbl10.SetStatus(arg234, "Waiting for event replication (" .. math.ceil(v731) .. "s)")
																		return
																	else
																		islandStep = tbl10.Hop
																		v727 = 28
																		break
																	end
																end
															end
															if v727 == 95 then
																while true do
																	v725.WaitSince = nil
																	if arg234 ~= "Fruit" then
																		v725.Target = FindTargetResult
																		v725.RewardUntil = os.clock() + 5
																		tbl10.SetStatus(arg234, "Fighting " .. FindTargetResult.Name)
																		pickup = fn_724
																		v727 = 176
																		break
																	else
																		pickup = tbl10.Pickup
																		v727 = 176
																		break
																	end
																end
															end
															if v727 == 176 then
																pickup(FindTargetResult)
																return
															else
																break
															end
														else
															berryStep = tbl10.BerryStep
															v727 = 84
															break
														end
													end
													if v727 == 84 then
														berryStep()
														return
													end
												end
											else
												islandStep = tbl10.Cancel
											end
											islandStep(arg234)
											return
										else
											return
										end
									end
									getgenvResult.EventFarmCodex = tbl10
									tbl9.SetStatus = function(arg235)
										if tbl9.Status ~= arg235 then
											tbl9.Status = arg235
											fn_3131("Auto Pull Level: " .. arg235)
										end
										return
									end
									tbl9.RestoreCamera = function()
										local camera = tbl9.Camera
										tbl9.Camera = nil
										tbl9.MoonSince = nil
										if camera and camera.Instance.Parent then
											camera.Instance.CameraType = camera.Type
											local instance = camera.Instance
											local subject
											if camera.Subject and camera.Subject.Parent then
												subject = camera.Subject
												if not subject then
													subject = localPlayer.Character
													if subject then
														subject = localPlayer.Character:FindFirstChildOfClass("Humanoid")
													end
												end
											else
												subject = localPlayer.Character
												if subject then
													subject = localPlayer.Character:FindFirstChildOfClass("Humanoid")
												end
											end
											instance.CameraSubject = subject
										end
										return
									end
									tbl9.ClearFakeV3 = function()
										local fakeV3Emitter = tbl9.FakeV3Emitter
										tbl9.FakeV3Emitter = nil
										if fakeV3Emitter then
											fakeV3Emitter:Destroy()
										end
										return
									end
									tbl9.FakeV3 = function()
										local newParticleEmitter
										if fn_3074("PullLever") then
											local v732 = fn_3065()
											if v732 then
												local Agility = v732:FindFirstChild("Agility")
												if Agility then
													return Agility
												end
												tbl9.ClearFakeV3()
												newParticleEmitter = Instance.new("ParticleEmitter")
												newParticleEmitter.Acceleration = Vector3.new(0, 0, 0)
												newParticleEmitter.Archivable = true
												newParticleEmitter.Drag = 20
												newParticleEmitter.EmissionDirection = Enum.NormalId.Top
												newParticleEmitter.Enabled = true
												newParticleEmitter.Lifetime = NumberRange.new(0, 0)
												newParticleEmitter.LightInfluence = 0
												newParticleEmitter.LockedToPart = true
												newParticleEmitter.Name = "Agility"
												newParticleEmitter.Rate = 500
												local new2 = NumberSequence.new
												local tbl77 = {}
												local newResult13 = NumberSequenceKeypoint.new(0, 0)
												local v733 = table.pack(NumberSequenceKeypoint.new(1, 4))
												table.move({newResult13}, 1, 1, 1, tbl77)
												table.move({table.unpack(v733, 1, v733.n)}, 1, 1, 2, tbl77)
												newParticleEmitter.Size = new2(tbl77)
												newParticleEmitter.RotSpeed = NumberRange.new(9999, 99999)
												newParticleEmitter.Rotation = NumberRange.new(0, 0)
												newParticleEmitter.Speed = NumberRange.new(30, 30)
												newParticleEmitter.SpreadAngle = Vector2.new(0, 0)
												newParticleEmitter.Texture = "rbxassetid://243098098"
												newParticleEmitter.VelocityInheritance = 0
												newParticleEmitter.ZOffset = 2
												newParticleEmitter.Transparency = NumberSequence.new(0)
												local new3 = ColorSequence.new
												Color3.new(0, 0, 0)
												Color3.new(0, 0, 0)
												newParticleEmitter.Color = new3(Color3.new(0, 0, 0), Color3.new(0, 0, 0))
												tbl9.FakeV3Emitter = newParticleEmitter
												newParticleEmitter.Parent = v732
												return newParticleEmitter
											end
											return nil
										end
										return newParticleEmitter
									end
									tbl9.Cancel = function()
										tbl9.Epoch = tbl9.Epoch + 1
										if tbl9.Request then
											v37.HopPending = false
										end
										tbl9.Request = nil
										tbl9.WaitSince = nil
										tbl9.RewardUntil = nil
										tbl9.ActionPending = nil
										for key88, value89 in pairs(tbl9.Calls) do
											local v734 = value89
											if v734.Thread and not v734.Done then
												pcall(task.cancel, v734.Thread)
												continue
											end
										end
										tbl9.Calls = {}
										tbl9.RestoreCamera()
										tbl9.ClearFakeV3()
										tbl15.ClearMirror()
										return
									end
									tbl9.Poll = function(arg236, arg237)
										if fn_3074("PullLever") then
											local v735 = arg236 .. ":" .. tostring(arg237)
											local clockResult112 = os.clock()
											local v736 = tbl9.Calls[v735]
											local tbl78
											if v736 then
												if not (v736.Done or not (8 <= clockResult112 - v736.At)) then
													if v736.Thread then
														pcall(task.cancel, v736.Thread)
													end
													v736.Done = true
													v736.Ok = false
													v736.Error = "Remote timed out: " .. v735
													v736.FinishedAt = clockResult112
													fn_3063(v736.Error, "PullLever", "Remote")
												end
												if v736.Done then
													local v737 = clockResult112 - v736.FinishedAt
													if v736.Ok then
														if not (v737 < 2) then
															tbl78 = {At = clockResult112, Epoch = tbl9.Epoch}
															tbl9.Calls[v735] = tbl78
															tbl78.Thread = task.spawn(function()
																if fn_3074("PullLever") and tbl78.Epoch == tbl9.Epoch then
																	local v738, v739 = pcall(function()
																		if arg237 ~= nil then
																			return fn_2713(arg236, arg237)
																		end
																		return fn_2713(arg236)
																	end)
																	if tbl78.Done or v37.Generation ~= generation2 or (tbl78.Epoch ~= tbl9.Epoch or tbl9.Calls[v735] ~= tbl78) then
																		return
																	end
																	local clockResult113 = os.clock()
																	tbl78.Done = true
																	tbl78.Ok = v738
																	tbl78.Value = v739
																	tbl78.FinishedAt = clockResult113
																	if v738 then
																		return
																	end
																	fn_3063(v739, "PullLever", "Remote")
																	return
																end
																return
															end)
															return false
														end
													elseif not (v737 < 5) then
														tbl78 = {At = clockResult112, Epoch = tbl9.Epoch}
														tbl9.Calls[v735] = tbl78
														tbl78.Thread = task.spawn(function()
															if fn_3074("PullLever") and tbl78.Epoch == tbl9.Epoch then
																local v740, v741 = pcall(function()
																	if arg237 ~= nil then
																		return fn_2713(arg236, arg237)
																	end
																	return fn_2713(arg236)
																end)
																if tbl78.Done or v37.Generation ~= generation2 or (tbl78.Epoch ~= tbl9.Epoch or tbl9.Calls[v735] ~= tbl78) then
																	return
																end
																local clockResult114 = os.clock()
																tbl78.Done = true
																tbl78.Ok = v740
																tbl78.Value = v741
																tbl78.FinishedAt = clockResult114
																if v740 then
																	return
																end
																fn_3063(v741, "PullLever", "Remote")
																return
															end
															return
														end)
														return false
													end
													return v736.Ok, v736.Value
												end
												return false
											end
											tbl78 = {At = clockResult112, Epoch = tbl9.Epoch}
											tbl9.Calls[v735] = tbl78
											tbl78.Thread = task.spawn(function()
												if fn_3074("PullLever") and tbl78.Epoch == tbl9.Epoch then
													local v742, v743 = pcall(function()
														if arg237 ~= nil then
															return fn_2713(arg236, arg237)
														end
														return fn_2713(arg236)
													end)
													if tbl78.Done or v37.Generation ~= generation2 or (tbl78.Epoch ~= tbl9.Epoch or tbl9.Calls[v735] ~= tbl78) then
														return
													end
													local clockResult115 = os.clock()
													tbl78.Done = true
													tbl78.Ok = v742
													tbl78.Value = v743
													tbl78.FinishedAt = clockResult115
													if v742 then
														return
													end
													fn_3063(v743, "PullLever", "Remote")
													return
												end
												return
											end)
										end
										return false
									end
									tbl9.Read = function()
										local v744, v745 = tbl9.Poll("RaceV4Progress", "Check")
										local v746, v747 = tbl9.Poll("CheckTempleDoor")
										if v744 and v746 and (tonumber(v745) and type(v747) == "boolean") then
											return {Progress = tonumber(v745), Door = v747}
										end
										tbl9.SetStatus("Waiting for verified RaceV4Progress / CheckTempleDoor")
										return nil
									end
									tbl9.Advance = function(arg238)
										fn_1324()
										fn_3084()
										tbl9.ActionPending = arg238
										tbl9.Poll("RaceV4Progress", arg238)
										return
									end
									tbl9.AwaitTransition = function()
										if tbl9.ActionPending then
											if tbl9.Poll("RaceV4Progress", tbl9.ActionPending) then
												tbl9.ActionPending = nil
												for key89, value90 in ipairs({"RaceV4Progress:Check", "CheckTempleDoor:nil"}) do
													local v748 = value90
													local v749 = tbl9.Calls[v748]
													if v749 and (v749.Thread and not v749.Done) then
														pcall(task.cancel, v749.Thread)
													end
													tbl9.Calls[v748] = nil
												end
											else
												tbl9.SetStatus("Waiting for ancient tablet transition: " .. tbl9.ActionPending)
											end
											return true
										end
										return false
									end
									tbl9.Items = function(arg239)
										if arg239 or not tbl9.Inventory or not (os.clock() - tbl9.InventoryAt < 2) then
											local requireResult10 = require(ReplicatedStorage.ItemReplicationService)
											local requireResult11 = require(ReplicatedStorage.ItemConfig)
											local tbl79 = {Helm = false, Fractal = false}
											for key90, value91 in ipairs({requireResult10.KEYS.IS_OWNED, requireResult10.KEYS.QUANTITY}) do
												local getItemsResult5 = requireResult10:GetItems(value91)
												assert(type(getItemsResult5) == "table", "Pull Level inventory is unavailable")
												for key91, value92 in pairs(getItemsResult5) do
													local v750 = value92
													local flag84 = v750.Value == true
													if not flag84 then
														flag84 = type(v750.Value) == "number"
														if flag84 then
															flag84 = v750.Value > 0
														end
													end
													if flag84 then
														local asNullableResult4 = requireResult11.match(v750.ItemId):asNullable()
														local flag85 = type(asNullableResult4) == "table"
														if flag85 then
															flag85 = type(asNullableResult4.Index) == "table"
														end
														assert(flag85, "Pull Level item metadata is unavailable")
														local storageKey2 = asNullableResult4.Index.StorageKey
														if not (storageKey2 ~= "Valkyrie Helm") then
															tbl79.Helm = true
														end
														if storageKey2 ~= "Mirror Fractal" then
															continue
														end
														tbl79.Fractal = true
														continue
													end
												end
											end
											local clockResult116 = os.clock()
											tbl9.Inventory = tbl79
											tbl9.InventoryAt = clockResult116
											return tbl79
										end
										return tbl9.Inventory
									end
									tbl9.Plan = function(arg240, arg241, arg242, arg243, arg244)
										if arg244 then
											return "Complete"
										end
										if not (arg240 < 1500) then
											if arg243 ~= true then
												if arg241.Helm then
													if arg241.Fractal then
														if arg242 ~= 1 then
															if arg242 ~= 2 then
																if arg242 ~= 3 then
																	if arg242 ~= 4 then
																		return "Unknown"
																	end
																	return "Mirage"
																end
																return "Continue"
															end
															return "Tree"
														end
														return "Begin"
													end
													return "Fractal"
												end
												return "Helm"
											end
											return "Lever"
										end
										return "Level"
									end
									tbl9.Approach = function(arg245, arg246)
										local v751 = fn_3065()
										if v751 then
											local magnitude22 = (v751.Position - arg245.Position).Magnitude
											if arg246 then
												if not (arg246 < magnitude22) then
													fn_3084()
													return true
												end
												fn_2789(arg245, false, arg246)
												return false
											else
												if not (8 < magnitude22) then
													fn_3084()
													return true
												end
												fn_2789(arg245, false, arg246)
												return false
											end
											fn_3084()
											return true
										end
										return false
									end
									tbl9.CanHop = function(arg247)
										local character38 = localPlayer.Character
										local Humanoid19
										if character38 then
											Humanoid19 = character38:FindFirstChildOfClass("Humanoid")
										else
											Humanoid19 = character38
										end
										if fn_3074("PullLever") and tbl9.Request == arg247 and not (tbl9.Epoch ~= arg247.Epoch or game.JobId ~= arg247.JobId) and not (fn_1024() ~= 3 or character38 ~= arg247.Character or not (Humanoid19 and not (Humanoid19.Health <= 0))) and (fn_3065() and not tbl15.HasProtectedItem() and not (fn_972("Holy Torch") or #tbl10.CarriedFruit() > 0)) then
											local ItemsResult = tbl9.Items(true)
											local raceV4Progress_Check
											if arg247.Goal ~= "Helm" then
												if arg247.Goal ~= "Fractal" then
													local checkTempleDoor_nil = tbl9.Calls["CheckTempleDoor:nil"]
													raceV4Progress_Check = tbl9.Calls["RaceV4Progress:Check"]
													local helm = ItemsResult.Helm
													if helm then
														local fractal = ItemsResult.Fractal
														if fractal then
															if checkTempleDoor_nil then
																fractal = checkTempleDoor_nil.Done
																if fractal then
																	fractal = checkTempleDoor_nil.Ok
																	if fractal then
																		fractal = checkTempleDoor_nil.Value == false
																		if fractal then
																			if raceV4Progress_Check then
																				fractal = raceV4Progress_Check.Done
																				if fractal then
																					fractal = raceV4Progress_Check.Ok
																					if fractal then
																						raceV4Progress_Check = tonumber(raceV4Progress_Check.Value) == 4
																						if raceV4Progress_Check then
																							raceV4Progress_Check = not tbl10.FindIsland("Mirage")
																						end
																					else
																						raceV4Progress_Check = fractal
																					end
																				else
																					raceV4Progress_Check = fractal
																				end
																			end
																		else
																			raceV4Progress_Check = fractal
																		end
																	else
																		raceV4Progress_Check = fractal
																	end
																else
																	raceV4Progress_Check = fractal
																end
															else
																raceV4Progress_Check = checkTempleDoor_nil
															end
														else
															raceV4Progress_Check = fractal
														end
													else
														raceV4Progress_Check = helm
													end
													return raceV4Progress_Check
												end
												local helm2 = ItemsResult.Helm
												if helm2 then
													local fractal2 = ItemsResult.Fractal
													helm2 = not fractal2
													if not fractal2 then
														helm2 = not tbl15.FindActive(tbl15.Definitions["Dough King"])
													end
												end
												return helm2
											else
												local helm3 = ItemsResult.Helm
												raceV4Progress_Check = not helm3
												if not helm3 then
													raceV4Progress_Check = not tbl15.FindActive(tbl15.Definitions["Rip Indra"])
												end
											end
											return raceV4Progress_Check
										end
										return false
									end
									tbl9.Hop = function(arg248, arg249)
										if not (tbl9.Request or v37.HopPending) then
											local clockResult117 = os.clock()
											local nextHop6 = tbl9.NextHop
											local tbl80
											if nextHop6 then
												if not (clockResult117 < nextHop6) then
													tbl80 = {
														Goal = arg248,
														Epoch = tbl9.Epoch,
														JobId = game.JobId,
														Character = localPlayer.Character,
													}
													tbl9.Request = tbl80
													tbl9.NextHop = os.clock() + 15
													tbl9.SetStatus("Searching " .. arg249 .. " API")
													task.spawn(function()
														local v752, v753 = xpcall(function()
															if tbl9.CanHop(tbl80) then
																local FetchServersResult10 = tbl15.FetchServers(arg249)
																if tbl9.CanHop(tbl80) then
																	local tbl81
																	if arg248 ~= "Helm" then
																		if arg248 ~= "Fractal" then
																			tbl81 = {Slug = "mirage", Names = {"Mirage", "Mirage Island"}}
																		else
																			tbl81 = tbl15.Definitions["Dough King"]
																			if not tbl81 then
																				tbl81 = {
																					Slug = "mirage",
																					Names = {"Mirage", "Mirage Island"},
																				}
																			end
																		end
																	else
																		tbl81 = tbl15.Definitions["Rip Indra"]
																		if not tbl81 then
																			if arg248 ~= "Fractal" then
																				tbl81 = {
																					Slug = "mirage",
																					Names = {"Mirage", "Mirage Island"},
																				}
																			else
																				tbl81 = tbl15.Definitions["Dough King"]
																				if not tbl81 then
																					tbl81 = {
																						Slug = "mirage",
																						Names = {"Mirage", "Mirage Island"},
																					}
																				end
																			end
																		end
																	end
																	local SelectServerResult2 = tbl15.SelectServer(FetchServersResult10, tbl81)
																	if SelectServerResult2 then
																		local __ServerBrowser9 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
																		local isAResult16
																		if __ServerBrowser9 then
																			isAResult16 = __ServerBrowser9:IsA("RemoteFunction")
																		else
																			isAResult16 = __ServerBrowser9
																		end
																		assert(isAResult16, "__ServerBrowser is unavailable")
																		local bossVisited = v37.BossVisited
																		local bossVisited2 = v37.BossVisited
																		local jobId7 = game.JobId
																		local timeResult3 = os.time()
																		local timeResult4 = os.time()
																		bossVisited[SelectServerResult2] = timeResult3
																		bossVisited2[jobId7] = timeResult4
																		fn_2319()
																		if tbl9.CanHop(tbl80) then
																			tbl80.Teleporting = true
																			v37.HopPending = true
																			tbl9.SetStatus("Joining " .. arg249 .. " server")
																			assert(__ServerBrowser9:InvokeServer("teleport", SelectServerResult2) ~= false, "Pull Level teleport rejected")
																			task.delay(25, function()
																				if not (v37.Generation ~= generation2 or tbl9.Request ~= tbl80) then
																					tbl9.Request = nil
																					v37.HopPending = false
																					tbl9.SetStatus("Transfer timed out; retrying")
																				end
																				return
																			end)
																		end
																	else
																		tbl9.SetStatus("No matching API server; retrying in 15s")
																	end
																end
															end
															return
														end, debug.traceback)
														if tbl9.Request ~= tbl80 then
															if not v752 then
																if not (v37.Generation ~= generation2) then
																	fn_3063(v753, "PullLever", "APIHop")
																end
															end
														elseif v752 then
															if not tbl80.Teleporting then
																tbl9.Request = nil
																v37.HopPending = false
															end
														else
															tbl9.Request = nil
															v37.HopPending = false
															if not (v37.Generation ~= generation2) then
																fn_3063(v753, "PullLever", "APIHop")
															end
														end
														return
													end)
												end
											elseif not (clockResult117 < 0) then
												tbl80 = {
													Goal = arg248,
													Epoch = tbl9.Epoch,
													JobId = game.JobId,
													Character = localPlayer.Character,
												}
												tbl9.Request = tbl80
												tbl9.NextHop = os.clock() + 15
												tbl9.SetStatus("Searching " .. arg249 .. " API")
												task.spawn(function()
													local v754, v755 = xpcall(function()
														if tbl9.CanHop(tbl80) then
															local FetchServersResult11 = tbl15.FetchServers(arg249)
															if tbl9.CanHop(tbl80) then
																local tbl82
																if arg248 ~= "Helm" then
																	if arg248 ~= "Fractal" then
																		tbl82 = {Slug = "mirage", Names = {"Mirage", "Mirage Island"}}
																	else
																		tbl82 = tbl15.Definitions["Dough King"]
																		if not tbl82 then
																			tbl82 = {Slug = "mirage", Names = {"Mirage", "Mirage Island"}}
																		end
																	end
																else
																	tbl82 = tbl15.Definitions["Rip Indra"]
																	if not tbl82 then
																		if arg248 ~= "Fractal" then
																			tbl82 = {Slug = "mirage", Names = {"Mirage", "Mirage Island"}}
																		else
																			tbl82 = tbl15.Definitions["Dough King"]
																			if not tbl82 then
																				tbl82 = {
																					Slug = "mirage",
																					Names = {"Mirage", "Mirage Island"},
																				}
																			end
																		end
																	end
																end
																local SelectServerResult3 = tbl15.SelectServer(FetchServersResult11, tbl82)
																if SelectServerResult3 then
																	local __ServerBrowser10 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
																	local isAResult17
																	if __ServerBrowser10 then
																		isAResult17 = __ServerBrowser10:IsA("RemoteFunction")
																	else
																		isAResult17 = __ServerBrowser10
																	end
																	assert(isAResult17, "__ServerBrowser is unavailable")
																	local bossVisited3 = v37.BossVisited
																	local bossVisited4 = v37.BossVisited
																	local jobId8 = game.JobId
																	local timeResult5 = os.time()
																	local timeResult6 = os.time()
																	bossVisited3[SelectServerResult3] = timeResult5
																	bossVisited4[jobId8] = timeResult6
																	fn_2319()
																	if tbl9.CanHop(tbl80) then
																		tbl80.Teleporting = true
																		v37.HopPending = true
																		tbl9.SetStatus("Joining " .. arg249 .. " server")
																		assert(__ServerBrowser10:InvokeServer("teleport", SelectServerResult3) ~= false, "Pull Level teleport rejected")
																		task.delay(25, function()
																			if not (v37.Generation ~= generation2 or tbl9.Request ~= tbl80) then
																				tbl9.Request = nil
																				v37.HopPending = false
																				tbl9.SetStatus("Transfer timed out; retrying")
																			end
																			return
																		end)
																	end
																else
																	tbl9.SetStatus("No matching API server; retrying in 15s")
																end
															end
														end
														return
													end, debug.traceback)
													if tbl9.Request ~= tbl80 then
														if not v754 then
															if not (v37.Generation ~= generation2) then
																fn_3063(v755, "PullLever", "APIHop")
															end
														end
													elseif v754 then
														if not tbl80.Teleporting then
															tbl9.Request = nil
															v37.HopPending = false
														end
													else
														tbl9.Request = nil
														v37.HopPending = false
														if not (v37.Generation ~= generation2) then
															fn_3063(v755, "PullLever", "APIHop")
														end
													end
													return
												end)
											end
										end
										return
									end
									tbl9.Boss = function(arg250)
										local v756
										if arg250 ~= "Helm" then
											v756 = "Dough King"
										else
											v756 = "Rip Indra"
										end
										local v757 = tbl15.Definitions[v756]
										local FindActiveResult4 = tbl15.FindActive(v757)
										if FindActiveResult4 then
											tbl9.WaitSince = nil
											tbl9.RewardUntil = os.clock() + 5
											if tbl15.EnterMirror(v757, "PullLever") then
												local setStatus22 = tbl9.SetStatus
												local v758
												if arg250 ~= "Helm" then
													v758 = "Mirror Fractal"
												else
													v758 = "Valkyrie Helm"
												end
												setStatus22("Fighting " .. v756 .. " for " .. v758)
												fn_724(FindActiveResult4)
											end
										else
											fn_1324()
											local clockResult118 = os.clock()
											local rewardUntil3 = tbl9.RewardUntil
											local waitSince4, GetMirrorGateResult2, setStatus23, v759, waitSince5
											if rewardUntil3 then
												if clockResult118 < rewardUntil3 then
													tbl9.SetStatus("Waiting for boss reward replication")
												elseif v757.Mirror and tbl15.FindIn(ReplicatedStorage, v757) then
													if tbl15.EnterMirror(v757, "PullLever") then
														waitSince4 = tbl9.WaitSince
														if not waitSince4 then
															waitSince4 = os.clock()
														end
														tbl9.WaitSince = waitSince4
														tbl9.SetStatus("Waiting for Dough King replication inside Mirror Dimension")
														if not (os.clock() - tbl9.WaitSince < 8) then
															tbl9.Hop(arg250, v757.Slug)
														end
													end
												else
													if arg250 ~= "Helm" then
														GetMirrorGateResult2 = tbl15.GetMirrorGate()
													else
														GetMirrorGateResult2 = tbl10.Castle
														if not GetMirrorGateResult2 then
															GetMirrorGateResult2 = tbl15.GetMirrorGate()
														end
													end
													setStatus23 = tbl9.SetStatus
													if arg250 ~= "Helm" then
														v759 = "Cake Island gate"
													else
														v759 = "Castle gate"
													end
													setStatus23("Approaching " .. v759)
													if tbl9.Approach(GetMirrorGateResult2) then
														if tbl15 then
															waitSince5 = tbl9.WaitSince
															if not waitSince5 then
																waitSince5 = os.clock()
															end
															tbl9.WaitSince = waitSince5
															if not (os.clock() - tbl9.WaitSince < 8) then
																tbl9.Hop(arg250, v757.Slug)
															end
														else
															waitSince4 = tbl9.WaitSince
															if not waitSince4 then
																waitSince4 = os.clock()
															end
															tbl9.WaitSince = waitSince4
															tbl9.SetStatus("Waiting for Dough King replication inside Mirror Dimension")
															if not (os.clock() - tbl9.WaitSince < 8) then
																tbl9.Hop(arg250, v757.Slug)
															end
														end
													end
												end
											elseif not (clockResult118 < 0) then
												if v757.Mirror and tbl15.FindIn(ReplicatedStorage, v757) then
													if tbl15.EnterMirror(v757, "PullLever") then
														waitSince4 = tbl9.WaitSince
														if not waitSince4 then
															waitSince4 = os.clock()
														end
														tbl9.WaitSince = waitSince4
														tbl9.SetStatus("Waiting for Dough King replication inside Mirror Dimension")
														if not (os.clock() - tbl9.WaitSince < 8) then
															tbl9.Hop(arg250, v757.Slug)
														end
													end
												else
													if arg250 ~= "Helm" then
														GetMirrorGateResult2 = tbl15.GetMirrorGate()
													else
														GetMirrorGateResult2 = tbl10.Castle
														if not GetMirrorGateResult2 then
															GetMirrorGateResult2 = tbl15.GetMirrorGate()
														end
													end
													setStatus23 = tbl9.SetStatus
													if arg250 ~= "Helm" then
														v759 = "Cake Island gate"
													else
														v759 = "Castle gate"
													end
													setStatus23("Approaching " .. v759)
													if tbl9.Approach(GetMirrorGateResult2) then
														if tbl15 then
															waitSince5 = tbl9.WaitSince
															if not waitSince5 then
																waitSince5 = os.clock()
															end
															tbl9.WaitSince = waitSince5
															if not (os.clock() - tbl9.WaitSince < 8) then
																tbl9.Hop(arg250, v757.Slug)
															end
														else
															waitSince4 = tbl9.WaitSince
															if not waitSince4 then
																waitSince4 = os.clock()
															end
															tbl9.WaitSince = waitSince4
															tbl9.SetStatus("Waiting for Dough King replication inside Mirror Dimension")
															if not (os.clock() - tbl9.WaitSince < 8) then
																tbl9.Hop(arg250, v757.Slug)
															end
														end
													end
												end
											else
												tbl9.SetStatus("Waiting for boss reward replication")
											end
										end
										return
									end
									tbl9.FindGear = function(arg251)
										for key92, value93 in ipairs(arg251:GetDescendants()) do
											local v760 = value93
											if v760:IsA("MeshPart") and v760.MeshId:match("10153114969$") and not (not (v760.Transparency < 1) or v760.CanCollide) then
												return v760
											end
										end
										return
									end
									tbl9.HighestPoint = function(arg252)
										local v761, v762, v763 = ipairs(arg252:GetDescendants())
										local y = nil
										local v764 = nil
										for key93, value94 in v761, v762, v763 do
											local v765 = value94
											if v765:IsA("MeshPart") and v765.MeshId:match("6745037796$") then
												return v765.CFrame * CFrame.new(0, 211.88, 0)
											end
											if v765:IsA("Model") and v765.Name ~= "BiggTree" then
												local getPivotResult3 = v765:GetPivot()
												if y and not (y < getPivotResult3.Y) then
													continue
												end
												y = getPivotResult3.Y
												v764 = getPivotResult3
												continue
											end
										end
										if v764 then
											v764 = v764 + Vector3.new(0, 210, 0)
										end
										return v764
									end
									tbl9.MoonVisible = function()
										local Lighting2 = game:GetService("Lighting")
										local flag86
										if 18 <= Lighting2.ClockTime then
											flag86 = Lighting2:GetMoonDirection().Y > 0
										else
											flag86 = Lighting2.ClockTime < 6
											if flag86 then
												flag86 = Lighting2:GetMoonDirection().Y > 0
											end
										end
										return flag86
									end
									tbl9.LookMoon = function()
										if tbl9.MoonVisible() then
											local currentCamera = workspace.CurrentCamera
											if currentCamera then
												if not tbl9.Camera then
													tbl9.Camera = {
														Instance = currentCamera,
														Type = currentCamera.CameraType,
														Subject = currentCamera.CameraSubject,
													}
													tbl9.MoonSince = os.clock()
													currentCamera.CameraType = Enum.CameraType.Scriptable
												end
												fn_3039()
												fn_691(false)
												fn_1758(true)
												tbl9.SetStatus("Locking moon / activating Race V3")
												if not (os.clock() - tbl9.MoonSince < 3) then
													local clockResult119 = os.clock()
													local lastV3 = tbl9.LastV3
													if not lastV3 then
														lastV3 = -math.huge
													end
													if not (clockResult119 - lastV3 < 40) then
														local v766, v767, v768 = ipairs({
															"Last Resort",
															"Agility",
															"Water Body",
															"Heavenly Blood",
															"Energy Core",
															"Heightened Senses",
														})
														local v769 = nil
														for key94, value95 in v766, v767, v768 do
															if fn_2679(value95) then
																v769 = true
																break
															end
															v769 = nil
														end
														if v769 then
															tbl9.LastV3 = os.clock()
															v37.LastRaceV3Attempt = tbl9.LastV3
															fn_1604(Enum.KeyCode.T)
															tbl9.FakeV3()
														else
															fn_1504("Auto Pull Level requires Race V3 ability.", "pull-v3-required", 5)
														end
													end
												end
											end
										else
											tbl9.RestoreCamera()
											tbl9.SetStatus("Waiting for the moon on Mirage Island")
										end
										return
									end
									tbl9.Mirage = function()
										local FindIslandResult2 = tbl10.FindIsland("Mirage")
										if FindIslandResult2 then
											local FindGearResult = tbl9.FindGear(FindIslandResult2)
											if FindGearResult then
												tbl9.RestoreCamera()
												tbl9.ClearFakeV3()
												tbl9.SetStatus("Collecting Blue Gear; waiting for CheckTempleDoor confirmation")
												fn_2789(FindGearResult.CFrame, false, 3)
											else
												local HighestPointResult = tbl9.HighestPoint(FindIslandResult2)
												if HighestPointResult then
													if fn_3065() and not (8 < (fn_3065().Position - HighestPointResult.Position).Magnitude) then
														tbl9.LookMoon()
													else
														tbl9.RestoreCamera()
														tbl9.SetStatus("Tweening to highest Mirage point")
														fn_2789(HighestPointResult)
													end
												else
													tbl9.RestoreCamera()
													tbl10.IslandStep("Mirage")
													tbl9.SetStatus("Approaching Mirage / waiting for peak and gear replication")
												end
											end
										else
											tbl9.RestoreCamera()
											tbl9.SetStatus("Approaching Tiki Outpost gate before Mirage API hop")
											if tbl9.Approach(tbl9.Tiki) then
												tbl9.Hop("Mirage", "mirage")
											end
										end
										return
									end
									tbl9.TempleMap = function()
										local Map10 = workspace:FindFirstChild("Map")
										local Temple_of_Time
										if Map10 then
											Temple_of_Time = Map10:FindFirstChild("Temple of Time")
											if not (Temple_of_Time and not Temple_of_Time:GetAttribute("ClientBorrowed")) then
												Temple_of_Time = nil
											end
										else
											Temple_of_Time = nil
										end
										return Temple_of_Time
									end
									tbl9.Pulled = function(arg253)
										if arg253 then
											local Lever = arg253:FindFirstChild("Lever")
											if Lever then
												local Lever2 = Lever:FindFirstChild("Lever")
												if Lever2 and Lever2:IsA("BasePart") then
													local flag87 = math.abs(Lever2.Position.Z - tbl9.LeverClosedZ) <= 0.2
													if flag87 then
														return flag87
													end
													return false
												end
												return false
											end
										end
										return false
									end
									tbl9.Finish = function()
										tbl9.Completed = true
										tbl9.Cancel()
										fn_1324()
										fn_3084()
										tbl9.SetStatus("Completed: Temple lever pulled")
										fn_1504("Auto Pull Level completed: Temple lever pulled.", "pull-level-complete", 5)
										return
									end
									tbl9.CheckCompletion = function(arg254)
										tbl9.RestoreCamera()
										tbl9.ClearFakeV3()
										fn_1324()
										fn_3084()
										local TempleMapResult = tbl9.TempleMap()
										if arg254 and arg254.Door == true and tbl9.Pulled(TempleMapResult) then
											tbl9.Finish()
										else
											local setStatus24 = tbl9.SetStatus
											local v770
											if TempleMapResult then
												v770 = "Waiting for player to pull the lever; automatic pulling disabled"
											else
												v770 = "Gear unlocked; waiting for replicated player lever status; no automatic teleport or pull"
											end
											setStatus24(v770)
										end
										return
									end
									tbl9.Step = function()
										if fn_3074("PullLever") then
											local character39 = localPlayer.Character
											if character39 then
												local Humanoid20 = character39:FindFirstChildOfClass("Humanoid")
												if Humanoid20 and not (Humanoid20.Health <= 0) and fn_3065() then
													if tbl9.Character ~= character39 then
														tbl9.Cancel()
														tbl9.Character = character39
													end
													local Data9 = localPlayer:FindFirstChild("Data")
													if Data9 then
														Data9 = localPlayer.Data:FindFirstChild("Level")
													end
													if Data9 and not (Data9.Value < 1500) then
														local mirage
														if fn_1024() ~= 3 then
															tbl9.SetStatus("Traveling to Sea 3")
															mirage = fn_3186
															mirage()
														else
															if not (v37.HopPending or tbl9.AwaitTransition()) then
																local ReadResult3 = tbl9.Read()
																if ReadResult3 then
																	if ReadResult3.Door ~= true or not tbl9.Pulled(tbl9.TempleMap()) then
																		local PlanResult = tbl9.Plan(Data9.Value, tbl9.Items(), ReadResult3.Progress, ReadResult3.Door, tbl9.Completed)
																		if PlanResult ~= tbl9.Goal then
																			fn_1324()
																			fn_3084()
																			tbl9.RestoreCamera()
																			tbl9.Goal = PlanResult
																			tbl9.WaitSince = nil
																			tbl9.RewardUntil = nil
																		end
																		local advance
																		if PlanResult ~= "Helm" and PlanResult ~= "Fractal" then
																			if PlanResult ~= "Begin" and PlanResult ~= "Continue" then
																				if PlanResult ~= "Tree" then
																					if PlanResult ~= "Mirage" then
																						if PlanResult ~= "Lever" then
																							tbl9.SetStatus("Unknown RaceV4Progress; no hop or trial action")
																						else
																							tbl9.CheckCompletion(ReadResult3)
																						end
																					else
																						mirage = tbl9.Mirage
																						mirage()
																					end
																				else
																					tbl9.SetStatus("Ancient tablet: approaching Great Tree")
																					if tbl9.Approach(tbl9.Tree) then
																						tbl9.Advance("Teleport")
																					end
																				end
																			else
																				tbl9.SetStatus("Ancient tablet: RaceV4Progress " .. PlanResult)
																				advance = tbl9.Advance
																				advance(PlanResult)
																			end
																		else
																			advance = tbl9.Boss
																			advance(PlanResult)
																		end
																	else
																		mirage = tbl9.Finish
																		mirage()
																	end
																end
															end
														end
													else
														fn_1324()
														fn_3084()
														tbl9.SetStatus("Stopped: requires level 1500+")
														fn_1504("Auto Pull Level requires level 1500 or higher.", "pull-level-required", 5)
													end
												else
													tbl9.Cancel()
												end
											else
												tbl9.Cancel()
											end
										end
										return
									end
									v37.Connections[#v37.Connections + 1] = RunService.RenderStepped:Connect(function()
										local x1 = tbl9.Camera
										if not (x1) then
											return
										end
										if fn_3074("PullLever") then
											if tbl9.MoonVisible() then
												if not (tbl10.FindIsland("Mirage")) then
													tbl9.RestoreCamera()
													return
												end
											else
												tbl9.RestoreCamera()
												return
											end
										else
											tbl9.RestoreCamera()
											return
										end
										local x2 = game:GetService("Lighting"):GetMoonDirection()
										x1.Instance.CFrame = CFrame.lookAt(x1.Instance.CFrame.Position, x1.Instance.CFrame.Position + x2)
									end)
									getgenvResult.PullLevelCodex = {
										Run = tbl9.Step,
										Start = function()
											getgenvResult.AutoPullLevel = true
											tbl9.Cancel()
											tbl9.Completed = false
											tbl9.NextHop = nil
											tbl9.Inventory = nil
											tbl9.SetStatus("Queued")
											return
										end,
										Stop = function()
											getgenvResult.AutoPullLevel = false
											tbl9.Cancel()
											if not (v37.ActiveWorkflow ~= "PullLever") then
												fn_1324()
												fn_3084()
											end
											tbl9.SetStatus("Stopped")
											return
										end,
									}
									local function fn_2513()
										v37.LawSummon = nil
										v37.LawRewardUntil = nil
										tbl9.Cancel()
										tbl15.Cancel()
										tbl5.Cancel()
										tbl6.Cancel()
										for i5 in pairs(tbl10.States) do
											tbl10.Cancel(i5)
										end
										for i6 in pairs(tbl11.States) do
											tbl11.Cancel(i6)
										end
										fn_1324()
										fn_3084()
										v37.ActiveWorkflow = nil
										v37.Stage = nil
										v37.CurrentChest = nil
										v37.CurrentChestSince = nil
										v37.ZombieBatch = nil
										v37.PuzzleReadAt = nil
										v37.HopPending = false
										v37.BossSelection = nil
										v37.GhoulTarget = nil
										v37.GhoulRewardUntil = nil
										v37.GhoulExchangeAwaiting = nil
										return
									end
									local tbl83 = {}
									local tbl84 = {}
									local isfolder_ = getgenvResult.isfolder
									if not isfolder_ then
										isfolder_ = isfolder
									end
									tbl84.isfolder = isfolder_
									local makefolder_ = getgenvResult.makefolder
									if not makefolder_ then
										makefolder_ = makefolder
									end
									tbl84.makefolder = makefolder_
									local isfile_2 = getgenvResult.isfile
									if not isfile_2 then
										isfile_2 = isfile
									end
									tbl84.isfile = isfile_2
									local readfile_2 = getgenvResult.readfile
									if not readfile_2 then
										readfile_2 = readfile
									end
									tbl84.readfile = readfile_2
									local writefile_ = getgenvResult.writefile
									if not writefile_ then
										writefile_ = writefile
									end
									local v771, v772
									while true do
										tbl84.writefile = writefile_
										tbl83.SetFolder = function(arg255, arg256)
											for key95, value96 in ipairs({"isfolder", "makefolder", "isfile", "readfile", "writefile"}) do
												local v773 = value96
												assert(type(tbl84[v773]) == "function", "Executor " .. v773 .. " is unavailable; cannot save config")
											end
											arg255.CurrentFolder = arg256
											arg255.AutoSave = arg256 .. "/Main"
											arg255.Config = arg256 .. "/ConfigMain"
											arg255.AutoLoad = arg255.AutoSave .. "/" .. localPlayer.Name .. ".txt"
											arg255.AutoData = arg255.Config .. "/" .. localPlayer.Name .. ".json"
											arg255.AutoConfig = arg255.AutoData
											for key96, value97 in ipairs({arg256, arg255.AutoSave, arg255.Config}) do
												local v774 = value97
												if tbl84.isfolder(v774) then
													continue
												end
												tbl84.makefolder(v774)
											end
											arg255.Ready = true
											return
										end
										tbl83.LoadAutoConfig = function(arg257)
											assert(arg257.Ready, "Config storage has not initialized")
											if tbl84.isfile(arg257.AutoLoad) then
												local readfileResult = tbl84.readfile(arg257.AutoLoad)
												assert(readfileResult == arg257.AutoData, "Unexpected TeddyHub auto-load config path")
												arg257.AutoConfig = readfileResult
											else
												tbl84.writefile(arg257.AutoLoad, arg257.AutoData)
											end
											if tbl84.isfile(arg257.AutoConfig) then
												local jSONDecodeResult3 = HttpService:JSONDecode(tbl84.readfile(arg257.AutoConfig))
												local flag88 = type(jSONDecodeResult3) == "table"
												if flag88 then
													flag88 = type(jSONDecodeResult3.Setting) == "table"
												end
												assert(flag88, "Invalid TeddyHub config schema")
												for key97, value98 in ipairs({"cyborgrace", "autosoulguitar"}) do
													local v775 = value98
													assert(type(jSONDecodeResult3.Setting[v775]) == "boolean", "Config " .. v775 .. " must be boolean")
												end
												for key98, value99 in ipairs({
													"autofarmboss",
													"autofarmbosshop",
													"autoghoulrace",
													"autottk",
													"autoyama",
													"autotushita",
													"autocdk",
													"autohakilegendary",
													"autofactoryhop",
													"autopirateraidhop",
													"autofruithop",
													"autoberryhop",
													"AutoRandomFruit",
													"AutoStoreFruit",
													"TeleportMirageIsland",
													"TeleportVolcanicIsland",
													"TeleportKitsuneIsland",
													"AutoPullLevel",
													"AutoBuySwordLegendary",
													"AutoBuyHakiLegendary",
												}) do
													local v776 = value99
													if not (jSONDecodeResult3.Setting[v776] ~= nil) then
														jSONDecodeResult3.Setting[v776] = false
													end
													assert(type(jSONDecodeResult3.Setting[v776]) == "boolean", "Config " .. v776 .. " must be boolean")
												end
												if not (jSONDecodeResult3.Setting.SelectedWeapon ~= nil) then
													jSONDecodeResult3.Setting.SelectedWeapon = "Melee"
												end
												jSONDecodeResult3.Setting.TweenSpeed = fn_351(jSONDecodeResult3.Setting.TweenSpeed)
												if not (jSONDecodeResult3.Setting.Team ~= nil) then
													jSONDecodeResult3.Setting.Team = "Marines"
												end
												local flag89 = jSONDecodeResult3.Setting.Team == "Pirates"
												if not flag89 then
													flag89 = jSONDecodeResult3.Setting.Team == "Marines"
												end
												assert(flag89, "Config Team is invalid")
												assert(table.find({"Melee", "Sword", "Fruit", "Gun"}, jSONDecodeResult3.Setting.SelectedWeapon), "Config SelectedWeapon is invalid")
												for key99, value100 in ipairs({
													"AutoBuso",
													"TurnOnRaceV3",
													"TurnOnRaceV4",
													"TurnOnObservationHaki",
													"AutoLoadScript",
												}) do
													local v777 = value100
													if not (jSONDecodeResult3.Setting[v777] ~= nil) then
														local setting = jSONDecodeResult3.Setting
														local flag90 = v777 == "AutoBuso"
														if not flag90 then
															flag90 = v777 == "AutoLoadScript"
														end
														setting[v777] = flag90
													end
													assert(type(jSONDecodeResult3.Setting[v777]) == "boolean", "Config " .. v777 .. " must be boolean")
												end
												if not (jSONDecodeResult3.Setting.selectedboss ~= nil) then
													jSONDecodeResult3.Setting.selectedboss = tbl15.List[1]
												end
												assert(tbl15.Definitions[jSONDecodeResult3.Setting.selectedboss], "Config selectedboss is invalid")
												return jSONDecodeResult3
											end
											return nil
										end
										tbl83.Save = function(arg258)
											assert(arg258.Ready, "Config storage is unavailable")
											local flag91 = type(getgenvResult.cyborgrace) == "boolean"
											if flag91 then
												flag91 = type(getgenvResult.autosoulguitar) == "boolean"
											end
											assert(flag91, "Workflow flags must be boolean")
											local flag92 = type(getgenvResult.autofarmboss) == "boolean"
											if flag92 then
												flag92 = type(getgenvResult.autofarmbosshop) == "boolean"
											end
											assert(flag92, "Boss flags must be boolean")
											assert(type(getgenvResult.autoghoulrace) == "boolean", "Ghoul flag must be boolean")
											assert(type(getgenvResult.autottk) == "boolean", "TTK flag must be boolean")
											local flag93 = type(getgenvResult.autoyama) == "boolean"
											if flag93 then
												flag93 = type(getgenvResult.autotushita) == "boolean"
											end
											assert(flag93, "Sword workflow flags must be boolean")
											assert(type(getgenvResult.autocdk) == "boolean", "CDK flag must be boolean")
											assert(type(getgenvResult.autohakilegendary) == "boolean", "Haki flag must be boolean")
											for key100, value101 in ipairs({
												"autofactoryhop",
												"autopirateraidhop",
												"autofruithop",
												"autoberryhop",
												"AutoRandomFruit",
												"AutoStoreFruit",
												"TeleportMirageIsland",
												"TeleportVolcanicIsland",
												"TeleportKitsuneIsland",
												"AutoPullLevel",
												"AutoBuySwordLegendary",
												"AutoBuyHakiLegendary",
											}) do
												local v778 = value101
												assert(type(getgenvResult[v778]) == "boolean", v778 .. " must be boolean")
											end
											assert(tbl15.Definitions[getgenvResult.selectedboss], "Boss selection is invalid")
											local flag94 = getgenvResult.Team == "Pirates"
											if not flag94 then
												flag94 = getgenvResult.Team == "Marines"
											end
											assert(flag94, "Team selection is invalid")
											assert(table.find({"Melee", "Sword", "Fruit", "Gun"}, getgenvResult.SelectedWeapon), "Weapon selection is invalid")
											for key101, value102 in ipairs({
												"AutoBuso",
												"TurnOnRaceV3",
												"TurnOnRaceV4",
												"TurnOnObservationHaki",
												"AutoLoadScript",
											}) do
												local v779 = value102
												assert(type(getgenvResult[v779]) == "boolean", v779 .. " must be boolean")
											end
											tbl84.writefile(arg258.AutoData, HttpService:JSONEncode({
												Setting = {
													Team = getgenvResult.Team,
													cyborgrace = getgenvResult.cyborgrace,
													autosoulguitar = getgenvResult.autosoulguitar,
													autoghoulrace = getgenvResult.autoghoulrace,
													autottk = getgenvResult.autottk,
													autoyama = getgenvResult.autoyama,
													autotushita = getgenvResult.autotushita,
													autocdk = getgenvResult.autocdk,
													autohakilegendary = getgenvResult.autohakilegendary,
													autofactoryhop = getgenvResult.autofactoryhop,
													autopirateraidhop = getgenvResult.autopirateraidhop,
													autofruithop = getgenvResult.autofruithop,
													AutoStoreFruit = getgenvResult.AutoStoreFruit,
													autoberryhop = getgenvResult.autoberryhop,
													AutoRandomFruit = getgenvResult.AutoRandomFruit,
													TeleportMirageIsland = getgenvResult.TeleportMirageIsland,
													TeleportVolcanicIsland = getgenvResult.TeleportVolcanicIsland,
													TeleportKitsuneIsland = getgenvResult.TeleportKitsuneIsland,
													AutoPullLevel = getgenvResult.AutoPullLevel,
													AutoBuySwordLegendary = getgenvResult.AutoBuySwordLegendary,
													AutoBuyHakiLegendary = getgenvResult.AutoBuyHakiLegendary,
													autofarmboss = getgenvResult.autofarmboss,
													autofarmbosshop = getgenvResult.autofarmbosshop,
													selectedboss = getgenvResult.selectedboss,
													SelectedWeapon = getgenvResult.SelectedWeapon,
													TweenSpeed = fn_351(getgenvResult.TweenSpeed),
													AutoBuso = getgenvResult.AutoBuso,
													TurnOnRaceV3 = getgenvResult.TurnOnRaceV3,
													TurnOnRaceV4 = getgenvResult.TurnOnRaceV4,
													TurnOnObservationHaki = getgenvResult.TurnOnObservationHaki,
													AutoLoadScript = getgenvResult.AutoLoadScript,
												},
											}))
											tbl84.writefile(arg258.AutoLoad, arg258.AutoData)
											return
										end
										v771 = nil
										local function fn_1272(p1)
											local x2, x3, x4 = getgenvResult.getthreadidentity or getthreadidentity or getidentity, getgenvResult.setthreadidentity or setthreadidentity or setidentity
											if v771 then
												if v771.Identity then
													if type(x2) == "function" then
														if type(x3) == "function" then
															local x5 = x2()
															x3(v771.Identity)
															x4 = x5
														end
													end
												end
											end
											local x6, x7 = xpcall(p1, debug.traceback)
											if x4 ~= nil then
												x3(x4)
											end
											if not (x6) then
												error(x7, 0)
											end
											return x7
										end
										tbl10.CloseRandomUI = function()
											if not (getgenvResult.AutoRandomFruit ~= true or v37.Generation ~= generation2) then
												local clockResult120 = os.clock()
												local randomCloseUntil = tbl10.RandomCloseUntil
												if randomCloseUntil then
													if not (randomCloseUntil < clockResult120) then
														fn_1272(function()
															local Controllers = ReplicatedStorage:FindFirstChild("Controllers")
															if Controllers then
																local UI = Controllers:FindFirstChild("UI")
																if UI then
																	local randomUIControllers = tbl10.RandomUIControllers
																	if not randomUIControllers then
																		randomUIControllers = {}
																	end
																	tbl10.RandomUIControllers = randomUIControllers
																	for key102, value103 in ipairs({"GachaWindow", "Spinner"}) do
																		local v780 = value103
																		local findFirstChildResult13 = UI:FindFirstChild(v780)
																		if findFirstChildResult13 then
																			local requireResult12 = tbl10.RandomUIControllers[v780]
																			if not requireResult12 then
																				requireResult12 = require(findFirstChildResult13)
																			end
																			tbl10.RandomUIControllers[v780] = requireResult12
																			if getgenvResult.AutoRandomFruit ~= true or v37.Generation ~= generation2 then
																				break
																			end
																			if type(requireResult12.IsOpen) ~= "function" or type(requireResult12.Close) ~= "function" or not requireResult12:IsOpen() then
																				continue
																			end
																			if v780 ~= "GachaWindow" then
																				requireResult12:Close()
																				continue
																			end
																			requireResult12:Close(true)
																			continue
																		end
																	end
																end
															end
															return
														end)
													end
												elseif not (-math.huge < clockResult120) then
													fn_1272(function()
														local Controllers2 = ReplicatedStorage:FindFirstChild("Controllers")
														if Controllers2 then
															local UI2 = Controllers2:FindFirstChild("UI")
															if UI2 then
																local randomUIControllers2 = tbl10.RandomUIControllers
																if not randomUIControllers2 then
																	randomUIControllers2 = {}
																end
																tbl10.RandomUIControllers = randomUIControllers2
																for key103, value104 in ipairs({"GachaWindow", "Spinner"}) do
																	local v781 = value104
																	local findFirstChildResult14 = UI2:FindFirstChild(v781)
																	if findFirstChildResult14 then
																		local requireResult13 = tbl10.RandomUIControllers[v781]
																		if not requireResult13 then
																			requireResult13 = require(findFirstChildResult14)
																		end
																		tbl10.RandomUIControllers[v781] = requireResult13
																		if getgenvResult.AutoRandomFruit ~= true or v37.Generation ~= generation2 then
																			break
																		end
																		if type(requireResult13.IsOpen) ~= "function" or type(requireResult13.Close) ~= "function" or not requireResult13:IsOpen() then
																			continue
																		end
																		if v781 ~= "GachaWindow" then
																			requireResult13:Close()
																			continue
																		end
																		requireResult13:Close(true)
																		continue
																	end
																end
															end
														end
														return
													end)
												end
											end
											return
										end
										local function fn_2179()
											local x1, x2 = pcall(function()
												tbl83:Save()
											end)
											if not (x1) then
												fn_3131("Config save failed: " .. tostring(x2))
												fn_1504("Config save failed; see executor console.", "config-save-error", 5)
											end
											return x1
										end
										local function fn_2460()
											local x1 = v37.ActiveWorkflow
											if not (x1) then
												return "TEDDY HUB  ·  READY", "idle"
											end
											local x2, x3
											if x1 == "Ghoul" then
												x2, x3 = "AUTO GHOUL", v37.GhoulStatus
											else
												if x1 == "PullLever" then
													x2, x3 = "AUTO PULL LEVEL", tbl9.Status
												else
													if x1 == "Haki" then
														x2, x3 = "AUTO HAKI LEGENDARY", tbl6.Status
													else
														if x1 == "Boss" then
															x2, x3 = "BOSS FARM", v37.BossStatus
														else
															if tbl10.States[x1] then
																x2, x3 = tbl10.States[x1].Title, tbl10.States[x1].Status
															else
																if x1 == "TTK" then
																	x2, x3 = "AUTO TTK", tbl5.Status
																else
																	if tbl11.States[x1] then
																		x2, x3 = "AUTO " .. string.upper(x1), tbl11.States[x1].Status
																	else
																		if x1 == "Cyborg" or x1 == "SoulGuitar" then
																			x2, x3 = x1 == "Cyborg" and "AUTO CYBORG" or "AUTO SOUL GUITAR", v37.Stage
																		end
																	end
																end
															end
														end
													end
												end
											end
											x3 = tostring(x3 or v37.Stage or "Starting")
											x1 = string.lower(x3)
											local x4 = if x1:find("error", 1, true) then "error" else if x1:find("failed", 1, true) then "error" else if x1:find("cannot", 1, true) then "error" else if x1:find("wait", 1, true) then "waiting" else if x1:find("idle", 1, true) then "waiting" else if x1:find("checking", 1, true) then "waiting" else if x1:find("need ", 1, true) then "waiting" else if x1:find("not found", 1, true) then "waiting" else if x1:find("complete", 1, true) then "success" else if x1:find("owned", 1, true) then "success" else if x1:find("success", 1, true) then "success" else "active"
											return x2 .. "  ·  " .. x3, x4
										end
										local function fn_3503()
											local x1 = localPlayer:FindFirstChildOfClass("PlayerGui") or localPlayer:WaitForChild("PlayerGui", 10)
											if not (x1) then
												return nil
											end
											local x2 = x1:FindFirstChild("TeddyHubDynamicIsland")
											if x2 then
												x2:Destroy()
											end
											x2 = 1
											for x3, x4 in ipairs(x1:GetChildren()) do
												x2 = if x4:IsA("ScreenGui") then math.max(x2, x4.DisplayOrder + 1) else x2
											end
											local x5 = Instance.new("ScreenGui")
											x5.Name = "TeddyHubDynamicIsland"
											x5.ResetOnSpawn = false
											x5.IgnoreGuiInset = true
											x5.ScreenInsets = Enum.ScreenInsets.None
											x5.DisplayOrder = x2
											x5.Parent = x1
											local x6 = Instance.new("Frame")
											x6.Name = "StatusIsland"
											x6.AnchorPoint = Vector2.new(0.5, 0)
											x6.Position = UDim2.new(0.5, 0, 0, 8)
											x6.Size = UDim2.fromOffset(124, 30)
											x6.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
											x6.BorderSizePixel = 0
											x6.ClipsDescendants = true
											x6.Parent = x5
											Instance.new("UICorner", x6).CornerRadius = UDim.new(1, 0)
											local x7 = Instance.new("UIStroke", x6)
											x7.Color = Color3.fromRGB(65, 65, 65)
											x7.Thickness = 1
											local x8 = Instance.new("Frame", x6)
											x8.Name = "StatusDot"
											x8.Position = UDim2.fromOffset(12, 11)
											x8.Size = UDim2.fromOffset(8, 8)
											x8.BorderSizePixel = 0
											Instance.new("UICorner", x8).CornerRadius = UDim.new(1, 0)
											local x9 = Instance.new("TextLabel", x6)
											x9.Name = "StatusText"
											x9.Position = UDim2.fromOffset(30, 0)
											x9.Size = UDim2.new(1, -42, 1, 0)
											x9.BackgroundTransparency = 1
											x9.TextColor3 = Color3.fromRGB(238, 238, 242)
											x9.Font = Enum.Font.GothamBold
											x9.TextSize = 10
											x9.TextXAlignment = Enum.TextXAlignment.Center
											x9.TextTruncate = Enum.TextTruncate.AtEnd
											local x10 = {}
											x10.idle = Color3.fromRGB(145, 145, 150)
											x10.active = Color3.fromRGB(190, 65, 255)
											x10.waiting = Color3.fromRGB(245, 185, 80)
											x10.success = Color3.fromRGB(85, 220, 150)
											x10.error = Color3.fromRGB(255, 100, 110)
											local x11 = game:GetService("TextService")
											local x12, x13, x14, x15
											local fn16
											fn16 = function()
												if not (x5.Parent) then
													return
												end
												local x17, x18 = fn_2460()
												if x17 ~= x12 then
													x12 = x17
													x9.Text = x17
													local x19, x20 = x11:GetTextSize(x17, 10, Enum.Font.GothamBold, Vector2.new(1000, 30)), workspace.CurrentCamera
													local x21 = math.max(150, math.min(420, (x20 and x20.ViewportSize.X or 480) - 24))
													x20 = math.clamp(math.ceil(x19.X) + 54, 124, x21)
													if x14 then
														x14:Cancel()
													end
													x14 = TweenService:Create(x6, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(x20, 30)})
													x14:Play()
												end
												if x18 ~= x13 then
													x13 = x18
													x8.BackgroundColor3 = x10[x18]
													if x15 then
														x15:Cancel()
													end
													x15 = TweenService:Create(x7, TweenInfo.new(0.2), {Color = x18 == "idle" and Color3.fromRGB(65, 65, 65) or x10[x18]})
													x15:Play()
												end
											end
											local x22 = 0
											local x24 = RunService.Heartbeat:Connect(function(p23)
												x22 += p23
												if x22 >= 0.15 then
													x22 = 0
													fn16()
												end
											end)
											x5.Destroying:Connect(function()
												x24:Disconnect()
												if x14 then
													x14:Cancel()
												end
												if x15 then
													x15:Cancel()
												end
											end)
											fn16()
											return x5
										end
										local function fn_2817()
											if v771 then
												if v771.Fluent.Unloaded then
													return
												end
											else
												return
											end
											local x1 = false
											v771.Syncing = true
											local x7, x8 = xpcall(function()
												fn_1272(function()
													local x2, x3 = pairs, v771.Toggles
													for x4, x5 in x2(x3) do
														local x6 = getgenvResult[x4] == true
														if x5.Value ~= x6 then
															x5:SetValue(x6)
														end
														if v771.LastFlags[x4] ~= x6 then
															x1 = true
														end
														v771.LastFlags[x4] = x6
													end
													if v771.WeaponDropdown then
														if v771.WeaponDropdown.Value ~= getgenvResult.SelectedWeapon then
															v771.WeaponDropdown:SetValue(getgenvResult.SelectedWeapon)
															x1 = true
														end
													end
													if v771.TeamDropdown then
														if v771.TeamDropdown.Value ~= getgenvResult.Team then
															v771.TeamDropdown:SetValue(getgenvResult.Team)
															x1 = true
														end
													end
													x2 = fn_2603(getgenvResult.TweenSpeed)
													if v771.TweenSpeedSlider then
														if v771.TweenSpeedSlider.Value ~= x2 then
															v771.TweenSpeedSlider:SetValue(x2)
														end
													end
													if v771.LastTweenSpeed ~= x2 then
														x1 = true
													end
													v771.LastTweenSpeed = x2
													if v771.BossDropdown then
														if tbl15.Definitions[getgenvResult.selectedboss] then
															if v771.BossDropdown.Value ~= getgenvResult.selectedboss then
																v771.BossDropdown:SetValue(getgenvResult.selectedboss)
															end
															if v771.LastBoss ~= getgenvResult.selectedboss then
																x1 = true
															end
															v771.LastBoss = getgenvResult.selectedboss
														end
													end
												end)
											end, debug.traceback)
											v771.Syncing = false
											if not (x7) then
												error(x8)
											end
											if x1 then
												fn_2179()
											end
										end
										tbl7.Duration = function(arg259)
											local max2 = math.max
											local floor = math.floor
											if not arg259 then
												arg259 = 0
											end
											local v782 = max2(0, floor(arg259))
											return string.format("%02d:%02d:%02d", math.floor(v782 / 3600), math.floor(v782 / 60) % 60, v782 % 60)
										end
										tbl7.ReadStatus = function()
											local _WorldOrigin5 = workspace:FindFirstChild("_WorldOrigin")
											if _WorldOrigin5 then
												_WorldOrigin5 = _WorldOrigin5:FindFirstChild("Locations")
											end
											local Map11 = workspace:FindFirstChild("Map")
											local maxResult = nil
											if _WorldOrigin5 then
												local v783, v784, v785 = ipairs(_WorldOrigin5:GetChildren())
												maxResult = nil
												for key104, value105 in v783, v784, v785 do
													local TimeIn = value105:GetAttribute("TimeIn")
													if type(TimeIn) ~= "number" or maxResult and not (TimeIn < maxResult) then
														continue
													end
													maxResult = TimeIn
												end
											end
											if maxResult then
												maxResult = math.max(0, workspace:GetServerTimeNow() - maxResult)
											end
											local Sky2 = game:GetService("Lighting"):FindFirstChildOfClass("Sky")
											if Sky2 then
												Sky2 = Sky2.MoonTextureId:match("(%d+)$")
											end
											local v786
											if Sky2 ~= "9709149431" then
												if Sky2 ~= "9709149052" then
													v786 = "Other Phase"
												else
													v786 = "Next Night"
												end
											else
												v786 = "Full Moon"
											end
											local clockTime = game:GetService("Lighting").ClockTime
											local function fn_207(arg260, arg261)
												if arg260 and arg260:FindFirstChild(arg261) then
													return "Present"
												end
												return "Not found"
											end
											local tbl85 = {}
											for key105, value106 in ipairs(tbl11.Elites) do
												local v787 = value106
												if tbl15.FindIn(workspace:FindFirstChild("Enemies"), {Names = {v787}}) then
													tbl85[#tbl85 + 1] = v787
													continue
												end
											end
											local TikiOutpost
											if Map11 then
												TikiOutpost = Map11:FindFirstChild("TikiOutpost")
											else
												TikiOutpost = Map11
											end
											local v788 = 0
											local v789 = 0
											local v790 = 0
											while true do
												if v790 + 1 <= 4 then
													local v791 = v790 + 1
													v790 = v790 + 1
													if TikiOutpost then
														local findFirstChildResult15 = TikiOutpost:FindFirstChild("Eye" .. v791, true)
														if findFirstChildResult15 and findFirstChildResult15:IsA("BasePart") then
															v788 = v788 + 1
															if findFirstChildResult15.Transparency ~= 1 then
																continue
															end
															v789 = v789 + 1
															continue
														end
														continue
													end
													continue
												end
												break
											end
											local tbl86 = {Timer = tbl7.Duration(os.clock() - tbl7.Started)}
											local v792
											if maxResult then
												v792 = tbl7.Duration(maxResult) .. " (location estimate)"
											else
												v792 = "Unavailable"
											end
											tbl86.ServerTimer = v792
											local v793
											if maxResult then
												v793 = tbl7.Duration(14400 - maxResult % 14400) .. " (4-hour estimate)"
											else
												v793 = "Unavailable"
											end
											tbl86.NextSpawn = v793
											local concatResult
											if 0 < #tbl85 then
												concatResult = table.concat(tbl85, ", ")
												if not concatResult then
													concatResult = "Not found"
												end
											else
												concatResult = "Not found"
											end
											tbl86.Elite = concatResult
											local v794
											if fn_1024() ~= 3 then
												v794 = "Sea 3 only"
											elseif not (0 < v788) then
												v794 = "Island not loaded"
											else
												v794 = v789 .. "/4 eyes"
											end
											tbl86.Tyrant = v794
											tbl86.CakePrince = "Sea 3 only"
											tbl86.Leviathan = "Sea 3 only"
											tbl86.AncientOne = "Sea 3 only"
											tbl86.Mirage = fn_207(Map11, "MysticIsland")
											tbl86.Prehistoric = fn_207(Map11, "PrehistoricIsland")
											tbl86.Frozen = fn_207(_WorldOrigin5, "Frozen Dimension")
											local format7 = string.format
											local floorResult = math.floor(clockTime)
											local floorResult2 = math.floor(clockTime % 1 * 60)
											local v795
											if not (18 <= clockTime) and not (clockTime < 5) then
												v795 = "Day"
											else
												v795 = "Night"
											end
											tbl86.Moon = v786 .. format7(" | %02d:%02d | %s", floorResult, floorResult2, v795)
											tbl86.Server = string.format("Sea %s | %d players\nPlaceId: %s\nJobId: %s", tostring(fn_1024()), #Players2:GetPlayers(), tostring(game.PlaceId), game.JobId)
											if fn_1024() == 3 then
												local v796, v797 = pcall(fn_2713, "CakePrinceSpawner", true)
												local gsubResult3
												if v796 and type(v797) == "string" then
													if v797:match("%d+") then
														gsubResult3 = v797:match("%d+") .. " mobs remaining"
													else
														gsubResult3 = v797:gsub("<[^>]+>", "")
														if not gsubResult3 then
															gsubResult3 = "Unavailable"
														end
													end
												else
													gsubResult3 = "Unavailable"
												end
												tbl86.CakePrince = gsubResult3
												local v798, v799 = pcall(fn_2713, "InfoLeviathan", "1")
												local v800
												if v798 then
													if v799 ~= 5 then
														if type(v799) ~= "number" or v799 == -1 then
															v800 = "Unavailable"
														else
															v800 = "Spy progress: " .. v799 .. "/5"
														end
													else
														v800 = "Ready to search"
													end
												else
													v800 = "Unavailable"
												end
												tbl86.Leviathan = v800
												local character40 = localPlayer.Character
												tbl86.AncientOne = "Race V4 not unlocked"
												if character40 and character40:FindFirstChild("RaceTransformed") then
													local v801, v802, v803, v804 = pcall(fn_2713, "UpgradeRace", "Check")
													if v801 then
														if v802 ~= 0 then
															local v805
															if v802 ~= 2 and v802 ~= 4 and v802 ~= 7 then
																if v802 ~= 5 then
																	if v802 ~= 8 then
																		if v802 ~= 6 then
																			tbl86.AncientOne = "More training required"
																		else
																			if not v803 then
																				v803 = 2
																			end
																			v805 = tostring(v803 - 2) .. "/3 upgrades; train more"
																			tbl86.AncientOne = v805
																		end
																	else
																		local max3 = math.max
																		if not v803 then
																			v803 = 0
																		end
																		tbl86.AncientOne = tostring(max3(0, 10 - v803)) .. " training sessions remaining"
																	end
																else
																	tbl86.AncientOne = "Race upgrades completed"
																end
															else
																if not v804 then
																	v804 = 0
																end
																v805 = "Can buy gear: " .. tostring(v804) .. " fragments"
																tbl86.AncientOne = v805
															end
														else
															tbl86.AncientOne = "Ready for trial"
														end
													else
														tbl86.AncientOne = "Unavailable"
													end
												end
											end
											return tbl86
										end
										tbl7.RefreshStatus = function()
											local ReadStatusResult = tbl7.ReadStatus()
											fn_1272(function()
												for key106, value107 in pairs(ReadStatusResult) do
													local v806 = key106
													local v807 = value107
													local v808 = tbl7.Labels[v806]
													if v808 and tbl7.LastStatus[v806] ~= v807 then
														v808:SetDesc(v807)
														tbl7.LastStatus[v806] = v807
														continue
													end
												end
												return
											end)
											return
										end
										tbl7.Fetch = function(arg262)
											if not (tbl7.Fetching or not arg262 and tbl7.Finished) then
												local clockResult121 = os.clock()
												local retryAt = tbl7.RetryAt
												if retryAt then
													if clockResult121 < retryAt then
														error("Server API cooldown; try again shortly")
													end
												else
													if clockResult121 < 0 then
														error("Server API cooldown; try again shortly")
													end
												end
												tbl7.Fetching = true
												local v811, v812 = xpcall(function()
													local request_2
													if getgenvResult.syn then
														request_2 = getgenvResult.syn.request
														if not request_2 then
															request_2 = getgenvResult.http_request
															if not request_2 then
																request_2 = getgenvResult.request
																if not request_2 then
																	request_2 = http_request
																	if not http_request then
																		request_2 = request
																	end
																end
															end
														end
													else
														request_2 = getgenvResult.http_request
														if not request_2 then
															request_2 = getgenvResult.request
															if not request_2 then
																request_2 = http_request
																if not http_request then
																	request_2 = request
																end
															end
														end
													end
													local formatResult2 = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
													if not (arg262 or not tbl7.Cursor) then
														formatResult2 = formatResult2 .. "&cursor=" .. HttpService:UrlEncode(tbl7.Cursor)
													end
													local httpGetResult2
													if type(request_2) ~= "function" then
														httpGetResult2 = game:HttpGet(formatResult2)
													else
														local v809 = request_2({Url = formatResult2, Method = "GET", Timeout = 10})
														assert(type(v809) == "table", "Server API returned no response")
														local statusCode2 = v809.StatusCode
														if not statusCode2 then
															statusCode2 = v809.Status
														end
														local tonumberResult25 = tonumber(statusCode2)
														if not (tonumberResult25 ~= 429) then
															tbl7.RetryAt = os.clock() + 30
														end
														local flag95 = not tonumberResult25
														if tonumberResult25 then
															flag95 = tonumberResult25 >= 200
															if flag95 then
																flag95 = tonumberResult25 < 300
															end
														end
														assert(flag95, "Server API HTTP " .. tostring(tonumberResult25))
														httpGetResult2 = v809.Body
													end
													local jSONDecodeResult4 = HttpService:JSONDecode(httpGetResult2)
													assert(type(jSONDecodeResult4.data) == "table", "Invalid server API response")
													if not (v37.Generation ~= generation2) then
														if arg262 then
															tbl7.Servers = {}
															tbl7.Seen = {}
														end
														local seen = tbl7.Seen
														if not seen then
															seen = {}
														end
														tbl7.Seen = seen
														for key107, value108 in ipairs(jSONDecodeResult4.data) do
															local v810 = value108
															local tonumberResult26 = tonumber(v810.playing)
															local tonumberResult27 = tonumber(v810.maxPlayers)
															if tbl15.IsJobId(v810.id) and v810.id ~= game.JobId and (tonumberResult26 and tonumberResult27) and not (not (tonumberResult26 < tonumberResult27) or tbl7.Seen[v810.id]) then
																v810.playing = tonumberResult26
																v810.maxPlayers = tonumberResult27
																tbl7.Seen[v810.id] = true
																tbl7.Servers[#tbl7.Servers + 1] = v810
																continue
															end
														end
														tbl7.Cursor = jSONDecodeResult4.nextPageCursor
														local cursor = tbl7.Cursor
														local flag96 = not cursor
														if cursor then
															flag96 = tbl7.Cursor == ""
														end
														tbl7.Finished = flag96
														tbl7.RenderServers()
													end
													return
												end, debug.traceback)
												tbl7.Fetching = false
												if not v811 then
													error(v812, 0)
												end
											end
											return
										end
										tbl7.RenderServers = function()
											table.sort(tbl7.Servers, function(arg263, arg264)
												local playing2
												if tbl7.Sort ~= "Lowest Ping" then
													playing2 = arg263.playing
												else
													playing2 = tonumber(arg263.ping)
													if not playing2 then
														playing2 = math.huge
													end
												end
												local playing3, flag97
												if tbl7.Sort ~= "Lowest Ping" then
													playing3 = arg264.playing
													if playing2 ~= playing3 then
														return playing2 < playing3
													end
													flag97 = arg263.id < arg264.id
													if flag97 then
														return flag97
													end
												else
													playing3 = tonumber(arg264.ping)
													if playing3 then
														if playing2 ~= playing3 then
															return playing2 < playing3
														end
														flag97 = arg263.id < arg264.id
														if flag97 then
															return flag97
														end
														return playing2 < playing3
													end
													playing3 = math.huge
													if playing2 ~= math.huge then
														return playing2 < playing3
													end
													flag97 = arg263.id < arg264.id
													if flag97 then
														return flag97
													end
												end
												return playing2 < playing3
											end)
											local tbl87 = {}
											local tbl88 = {}
											for key108, value109 in ipairs(tbl7.Servers) do
												local v813 = value109
												if not (50 < key108) then
													local format8 = string.format
													local playing4 = v813.playing
													local maxPlayers3 = v813.maxPlayers
													local ping = v813.ping
													if not ping then
														ping = "?"
													end
													local v814 = format8("%d/%d | %s ms | %s", playing4, maxPlayers3, tostring(ping), v813.id:sub(1, 8))
													tbl87[#tbl87 + 1] = v814
													tbl88[v814] = v813.id
													continue
												end
												break
											end
											tbl7.Choices = tbl88
											fn_1272(function()
												tbl7.Dropdown:SetValues(tbl87)
												local v815, v816, v817 = pairs(tbl88)
												local v818 = nil
												for key109, value110 in v815, v816, v817 do
													local v819 = key109
													if value110 ~= tbl7.Selected then
														continue
													end
													v818 = v819
												end
												local dropdown = tbl7.Dropdown
												local setValue = dropdown.SetValue
												if not v818 then
													v818 = tbl87[1]
												end
												setValue(dropdown, v818)
												local browserLabel = tbl7.BrowserLabel
												local setDesc = browserLabel.SetDesc
												local count = #tbl7.Servers
												local v820
												if tbl7.Finished then
													v820 = "All pages loaded"
												else
													v820 = "More pages available"
												end
												setDesc(browserLabel, count .. " available servers | " .. v820)
												return
											end)
											return
										end
										tbl7.Join = function(arg265, arg266)
											local v821
											if tbl7.JoinAttempt then
												v821 = false
												if v821 then
													return
												else
													tbl7.JoinAttempt.Disconnect()
												end
											end
											while true do
												local tbl89 = {}
												tbl7.JoinAttempt = tbl89
												local v822 = false
												local v823 = nil
												local tbl90 = {Started = os.clock(), Stage = "Validate JobId"}
												tbl7.LastJoinTiming = tbl90
												tbl89.Disconnect = function()
													if v823 then
														v823:Disconnect()
														v823 = nil
													end
													return
												end
												local function fn_2631()
													tbl89.Disconnect()
													if not (tbl7.JoinAttempt ~= tbl89) then
														tbl7.JoinAttempt = nil
														if v822 and v37.Generation == generation2 then
															v37.HopPending = false
														end
													end
													return
												end
												local traceback = debug.traceback
												local v828, v829 = xpcall(function()
													if not (v37.Generation ~= generation2 or tbl7.JoinAttempt ~= tbl89) then
														local clockResult122 = os.clock()
														local ReadJobIdResult4 = tbl15.ReadJobId(arg265)
														tbl90.ValidateSeconds = os.clock() - clockResult122
														assert(ReadJobIdResult4, "Invalid or unsupported JobId")
														if ReadJobIdResult4 == game.JobId then
															fn_1504("You are already in this server.", "manual-hop-current", 3)
														else
															local tonumberResult28 = tonumber(arg266)
															local placeId2
															if tonumberResult28 then
																placeId2 = tonumberResult28
															else
																placeId2 = game.PlaceId
															end
															local v824 = placeId2
															assert(tbl17[v824], "Unsupported server PlaceId")
															local __ServerBrowser11 = ReplicatedStorage:FindFirstChild("__ServerBrowser")
															local v825, v826, isAResult18
															if __ServerBrowser11 then
																v825 = ReadJobIdResult4
																v826 = __ServerBrowser11
																isAResult18 = v826:IsA("RemoteFunction")
															else
																v825 = ReadJobIdResult4
																v826 = __ServerBrowser11
																isAResult18 = v826
															end
															assert(isAResult18, "ReplicatedStorage.__ServerBrowser is unavailable")
															tbl90.Stage = "Prepare resume"
															local clockResult123 = os.clock()
															fn_2319(true)
															tbl90.PrepareSeconds = os.clock() - clockResult123
															if not (v37.Generation ~= generation2 or tbl7.JoinAttempt ~= tbl89) then
																local bxorResult4 = 58989085
																local function fn_418()
																	local TeleportService = game:GetService("TeleportService")
																	local v827
																	if bit32.bxor(bxorResult4, 519302226) == 330050896 then
																		bxorResult4 = bit32.bxor(bxorResult4, 3947935343)
																		v827 = "TeleportInitFailed"
																	else
																		v827 = "TeleportInitFailed"
																	end
																	v823 = TeleportService[v827]:Connect(function(arg267, arg268, arg269, arg270)
																		if v37.Generation == generation2 and arg267 == localPlayer and not (tonumber(arg270) ~= v824 or not v822) then
																			while tbl7.JoinAttempt == tbl89 do
																				if not v37 then
																					continue
																				end
																				tbl90.Stage = "Failed"
																				fn_2631()
																				fn_1504("Server transfer failed: " .. tostring(arg269), "manual-hop-failed", 5)
																				break
																			end
																		end
																		return
																	end)
																	return
																end
																bxorResult4 = bit32.bxor(bxorResult4, 2641847)
																pcall(fn_418)
																v37.HopPending = true
																v822 = true
																tbl90.Stage = "Waiting for Roblox transfer"
																tbl90.DispatchSeconds = os.clock() - tbl90.Started
																assert(v826:InvokeServer("teleport", v825) ~= false, "Server teleport rejected")
															end
														end
													end
													return
												end, traceback)
												local v830
												if v828 then
													v830 = traceback
												else
													v830 = traceback
													tbl90.Stage = "Failed"
													fn_2631()
													error(v829, 0)
												end
												local v831
												if v822 then
													task.delay(30, function()
														if tbl7.JoinAttempt == tbl89 then
															if v37.Generation == generation2 then
																tbl90.Stage = "Transfer timeout"
															end
															fn_2631()
														end
														return
													end)
													v831 = false
												else
													v831 = true
												end
												if v831 then
													fn_2631()
													if v830 then
														v821 = true
														if v821 then
															return
														else
															tbl7.JoinAttempt.Disconnect()
															continue
														end
													else
														continue
													end
												else
													return
												end
											end
										end
										tbl7.Action = function(arg271)
											task.spawn(function()
												if not (v37.Generation ~= generation2) then
													local v832, v833 = xpcall(arg271, debug.traceback)
													if not v832 then
														fn_3063(v833, "Server", "Action")
														fn_1504("Server action failed; see console.", "server-action-error", 5)
													end
												end
												return
											end)
											return
										end
										tbl7.HopEvents = {
											{"berry", "Berry", "cherry"},
											{"prehistoric", "Prehistoric Island", "mountain"},
											{"fullmoon", "Full Moon", "moon"},
											{"nearmoon", "Near Full Moon", "moon"},
											{"mirage", "Mirage Island", "compass"},
											{"kitsune", "Kitsune Island", "flame"},
											{"fruit", "Fruit Spawns", "apple"},
											{"haki", "Legendary Haki", "sparkles"},
											{"sword", "Legendary Sword", "swords"},
											{"castleraid", "Castle Raid", "castle"},
											{"factory", "Factory Raid", "factory"},
											{"4hours", "Near 4 Hours", "clock"},
											{"doughking", "Dough King", "crown"},
											{"ripindra", "Rip Indra", "swords"},
											{"cakeprince", "Cake Prince", "crown"},
											{"cakequeen", "Cake Queen", "crown"},
											{"oroshi", "Oroshi", "swords"},
											{"saishi", "Saishi", "swords"},
											{"shizu", "Shizu", "swords"},
											{"soulreaper", "Soul Reaper", "skull"},
											{"cursedcaptain", "Cursed Captain", "ship"},
											{"tyrant", "Tyrant of the Skies", "bird"},
											{"darkbeard", "Darkbeard", "skull"},
											{"elite", "Elite Hunter", "swords"},
										}
										tbl7.HopLists = {}
										tbl7.NormalizeEventServers = function(arg272, arg273, arg274)
											local tbl91 = {}
											local tbl92 = {}
											local bxorResult5 = 149613142
											local function fn_2132(arg275, arg276)
												if bit32.bxor(bxorResult5, 59026269) == 272473752 then
													bxorResult5 = bit32.bxor(bxorResult5, 3727937891)
												end
												return bit32.bxor(arg276, 417005842), tostring(arg275):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
											end
											bxorResult5 = bit32.bxor(bxorResult5, 339082805)
											local v834, v835, v836 = ipairs(arg272)
											local v837 = 0
											local v838 = v834
											local v839 = v835
											local v840 = v836
											while true do
												local v841, v842 = v838(v839, v840)
												v840 = v841
												if v841 == nil then
													return tbl91, v837, 0
												else
													local v843 = v841
													local v844 = v842
													if not arg273 or arg273(v843) then
														local v845, v846
														while true do
															if type(v844) ~= "table" then
																v845 = 4164
																break
															else
																local job_id2, id2
																while true do
																	local jobid3 = v844.Jobid
																	if jobid3 then
																		job_id2 = jobid3
																		v845 = 334
																		break
																	else
																		job_id2 = v844.Job_id
																		if job_id2 then
																			v845 = 334
																			break
																		else
																			job_id2 = v844.jobId
																			if job_id2 then
																				v845 = 334
																				break
																			else
																				job_id2 = v844.JobId
																				if job_id2 then
																					v845 = 334
																					break
																				else
																					job_id2 = v844.jobid
																					if job_id2 then
																						v845 = 334
																						break
																					else
																						id2 = v844.id
																						v845 = 336
																						break
																					end
																				end
																			end
																		end
																	end
																end
																if v845 == 334 then
																	while true do
																		id2 = job_id2
																		v845 = 336
																		break
																	end
																end
																if v845 == 336 then
																	local v847 = id2
																	local IsJobIdResult = tbl15.IsJobId(v847)
																	local IsJobIdResult2
																	if IsJobIdResult then
																		IsJobIdResult2 = tbl15.IsJobId(v847)
																	else
																		IsJobIdResult2 = IsJobIdResult
																	end
																	local v848
																	if not IsJobIdResult2 or not v847 then
																		v848 = nil
																	else
																		v848 = v847
																	end
																	local map = v844.map
																	local mAP
																	if map then
																		mAP = map
																	else
																		mAP = v844.MAP
																		if not mAP then
																			mAP = v844.Sea
																			if not mAP then
																				mAP = v844.sea
																				if not mAP then
																					mAP = ""
																				end
																			end
																		end
																	end
																	local tostringResult35 = tostring(mAP)
																	local tonumberResult29 = tonumber(tostringResult35)
																	local tonumberResult30
																	if tonumberResult29 then
																		tonumberResult30 = tonumberResult29
																	else
																		tonumberResult30 = tonumber(tostringResult35:lower():match("sea%s*(%d)"))
																	end
																	local v849, placeId3, placeid3, tonumberResult31
																	while true do
																		v849 = tonumberResult30
																		local place_id3 = v844.place_id
																		if place_id3 then
																			placeId3 = place_id3
																			v845 = 553
																			break
																		else
																			placeId3 = v844.placeId
																			if placeId3 then
																				v845 = 553
																				break
																			else
																				placeId3 = v844.PlaceId
																				if placeId3 then
																					v845 = 553
																					break
																				else
																					placeid3 = v844.placeid
																					tonumberResult31 = tonumber(placeid3)
																					if placeid3 then
																						v845 = 581
																						break
																					elseif not v849 or v849 == fn_1024() then
																						tonumberResult31 = game.PlaceId
																						v845 = 581
																						break
																					else
																						tonumberResult31 = ({
																							[1] = 2753915549,
																							[2] = 4442272183,
																							[3] = 7449423635,
																						})[v849]
																						v845 = 581
																						break
																					end
																				end
																			end
																		end
																	end
																	if v845 == 553 then
																		while true do
																			placeid3 = placeId3
																			tonumberResult31 = tonumber(placeid3)
																			v845 = 581
																			break
																		end
																	end
																	if v845 == 581 then
																		local v850 = tonumberResult31
																		local v851 = tbl17[v850]
																		if not v851 then
																			v851 = v849
																		end
																		local v852 = v851
																		local flag98 = not arg274
																		if arg274 then
																			flag98 = tonumber(placeid3) == arg274
																		end
																		local v853 = flag98
																		if not IsJobIdResult then
																			v845 = 4164
																			break
																		elseif not v850 or not tbl17[v850] or (not v853 or not not tbl92[v847]) then
																			if not IsJobIdResult or (not v850 or not tbl17[v850]) then
																				v845 = 4164
																				break
																			else
																				v846 = v837
																				v845 = 4150
																				break
																			end
																		else
																			local name3, tostringResult36
																			while true do
																				tbl92[v847] = true
																				local name4 = v844.name
																				if name4 then
																					name3 = name4
																					v845 = 828
																					break
																				else
																					name3 = v844.Name
																					if name3 then
																						v845 = 828
																						break
																					else
																						tostringResult36 = tostring("Server")
																						v845 = 831
																						break
																					end
																				end
																			end
																			if v845 == 828 then
																				while true do
																					tostringResult36 = tostring(name3)
																					v845 = 831
																					break
																				end
																			end
																			if v845 == 831 then
																				local v854, players4, tostringResult37
																				while true do
																					v854 = tostringResult36
																					local players5 = v844.players
																					if players5 then
																						players4 = players5
																						v845 = 866
																						break
																					else
																						players4 = v844.Players
																						if players4 then
																							v845 = 866
																							break
																						else
																							tostringResult37 = tostring("?")
																							v845 = 869
																							break
																						end
																					end
																				end
																				if v845 == 866 then
																					while true do
																						tostringResult37 = tostring(players4)
																						v845 = 869
																						break
																					end
																				end
																				if v845 == 869 then
																					local v855 = tostringResult37
																					local v856
																					if v850 == tonumber(game.PlaceId) then
																						v856 = "#00FF88"
																					else
																						v856 = "#FF3333"
																					end
																					local tbl93 = {
																						JobToken = v847,
																						JobId = v848,
																						PlaceId = v850,
																					}
																					local format9 = string.format
																					local v857
																					if v848 == game.JobId then
																						v857 = " [Current]"
																					else
																						v857 = ""
																					end
																					tbl93.Title = format9("[%d] %s%s", 1, v854, v857)
																					local format10 = string.format
																					local v858, v859 = fn_2132(v854, 381247316)
																					local v860, v861 = fn_2132(v855, bit32.bxor(v858, 417005842))
																					tbl93.Description = format10("Name: %s\nPlayers: %s\nSea: %s\nPlaceId: <font color=\"%s\">%s</font>", v859, v861, tostring(v852), v856, tostring(v850))
																					tbl91[1] = tbl93
																					local v862 = v837
																					local v863 = 1
																					while true do
																						local v864, v865 = v838(v839, v840)
																						v840 = v864
																						if v864 == nil then
																							return tbl91, v862, v863
																						else
																							local v866 = v865
																							if not arg273 or arg273(v864) then
																								local v867, v868
																								while true do
																									if type(v866) ~= "table" then
																										v845 = 2633
																										break
																									else
																										local job_id3, id3
																										while true do
																											local jobid4 = v866.Jobid
																											if jobid4 then
																												job_id3 = jobid4
																												v845 = 1376
																												break
																											else
																												job_id3 = v866.Job_id
																												if job_id3 then
																													v845 = 1376
																													break
																												else
																													job_id3 = v866.jobId
																													if job_id3 then
																														v845 = 1376
																														break
																													else
																														job_id3 = v866.JobId
																														if job_id3 then
																															v845 = 1376
																															break
																														else
																															job_id3 = v866.jobid
																															if job_id3 then
																																v845 = 1376
																																break
																															else
																																id3 = v866.id
																																v845 = 1378
																																break
																															end
																														end
																													end
																												end
																											end
																										end
																										if v845 == 1376 then
																											while true do
																												id3 = job_id3
																												v845 = 1378
																												break
																											end
																										end
																										if v845 == 1378 then
																											local v869 = id3
																											local IsJobIdResult3 = tbl15.IsJobId(v869)
																											local IsJobIdResult4
																											if IsJobIdResult3 then
																												IsJobIdResult4 = tbl15.IsJobId(v869)
																											else
																												IsJobIdResult4 = IsJobIdResult3
																											end
																											local v870
																											if not IsJobIdResult4 or not v869 then
																												v870 = nil
																											else
																												v870 = v869
																											end
																											local map2 = v866.map
																											local mAP2
																											if map2 then
																												mAP2 = map2
																											else
																												mAP2 = v866.MAP
																												if not mAP2 then
																													mAP2 = v866.Sea
																													if not mAP2 then
																														mAP2 = v866.sea
																														if not mAP2 then
																															mAP2 = ""
																														end
																													end
																												end
																											end
																											local tostringResult38 = tostring(mAP2)
																											local tonumberResult32 = tonumber(tostringResult38)
																											local tonumberResult33
																											if tonumberResult32 then
																												tonumberResult33 = tonumberResult32
																											else
																												tonumberResult33 = tonumber(tostringResult38:lower():match("sea%s*(%d)"))
																											end
																											local v871, placeId4, placeid4, tonumberResult34
																											while true do
																												v871 = tonumberResult33
																												local place_id4 = v866.place_id
																												if place_id4 then
																													placeId4 = place_id4
																													v845 = 1595
																													break
																												else
																													placeId4 = v866.placeId
																													if placeId4 then
																														v845 = 1595
																														break
																													else
																														placeId4 = v866.PlaceId
																														if placeId4 then
																															v845 = 1595
																															break
																														else
																															placeid4 = v866.placeid
																															tonumberResult34 = tonumber(placeid4)
																															if placeid4 then
																																v845 = 1623
																																break
																															elseif not v871 or v871 == fn_1024() then
																																tonumberResult34 = game.PlaceId
																																v845 = 1623
																																break
																															else
																																tonumberResult34 = ({
																																	[1] = 2753915549,
																																	[2] = 4442272183,
																																	[3] = 7449423635,
																																})[v871]
																																v845 = 1623
																																break
																															end
																														end
																													end
																												end
																											end
																											if v845 == 1595 then
																												while true do
																													placeid4 = placeId4
																													tonumberResult34 = tonumber(placeid4)
																													v845 = 1623
																													break
																												end
																											end
																											if v845 == 1623 then
																												local v872 = tonumberResult34
																												local v873 = tbl17[v872]
																												if not v873 then
																													v873 = v871
																												end
																												local v874 = v873
																												local flag99 = not arg274
																												if arg274 then
																													flag99 = tonumber(placeid4) == arg274
																												end
																												local v875 = flag99
																												if IsJobIdResult3 then
																													local v876
																													while true do
																														if not v872 or not tbl17[v872] or (not v875 or not not tbl92[v869]) then
																															if not IsJobIdResult3 or not v872 or not tbl17[v872] then
																																v845 = 2633
																																break
																															else
																																v876 = v863
																																v845 = 2621
																																break
																															end
																														else
																															tbl92[v869] = true
																															local v877 = v863 + 1
																															local randomResult
																															if v877 <= 50 then
																																randomResult = v877
																															else
																																randomResult = math.random(1, v877)
																															end
																															local v878 = randomResult
																															if v878 <= 50 then
																																local name5, tostringResult39
																																while true do
																																	local name6 = v866.name
																																	if name6 then
																																		name5 = name6
																																		v845 = 1919
																																		break
																																	else
																																		name5 = v866.Name
																																		if name5 then
																																			v845 = 1919
																																			break
																																		else
																																			tostringResult39 = tostring("Server")
																																			v845 = 1922
																																			break
																																		end
																																	end
																																end
																																if v845 == 1919 then
																																	while true do
																																		tostringResult39 = tostring(name5)
																																		v845 = 1922
																																		break
																																	end
																																end
																																if v845 == 1922 then
																																	local v879, players6, tostringResult40
																																	while true do
																																		v879 = tostringResult39
																																		local players7 = v866.players
																																		if players7 then
																																			players6 = players7
																																			v845 = 1957
																																			break
																																		else
																																			players6 = v866.Players
																																			if players6 then
																																				v845 = 1957
																																				break
																																			else
																																				tostringResult40 = tostring("?")
																																				v845 = 1960
																																				break
																																			end
																																		end
																																	end
																																	if v845 == 1957 then
																																		while true do
																																			tostringResult40 = tostring(players6)
																																			v845 = 1960
																																			break
																																		end
																																	end
																																	if v845 == 1960 then
																																		local v880 = tostringResult40
																																		local v881
																																		if v872 == tonumber(game.PlaceId) then
																																			v881 = "#00FF88"
																																		else
																																			v881 = "#FF3333"
																																		end
																																		local tbl94 = {
																																			JobToken = v869,
																																			JobId = v870,
																																			PlaceId = v872,
																																		}
																																		local format11 = string.format
																																		local v882
																																		if v870 == game.JobId then
																																			v882 = " [Current]"
																																		else
																																			v882 = ""
																																		end
																																		tbl94.Title = format11("[%d] %s%s", v878, v879, v882)
																																		local format12 = string.format
																																		local v883, v884 = fn_2132(v879, 381247316)
																																		local v885, v886 = fn_2132(v880, bit32.bxor(v883, 417005842))
																																		tbl94.Description = format12("Name: %s\nPlayers: %s\nSea: %s\nPlaceId: <font color=\"%s\">%s</font>", v884, v886, tostring(v874), v881, tostring(v872))
																																		tbl91[v878] = tbl94
																																		v867 = v877
																																		v868 = v862
																																		v845 = 1877
																																		break
																																	end
																																end
																															else
																																v876 = v877
																																v845 = 2621
																																break
																															end
																														end
																													end
																													if v845 == 2621 then
																														v867 = v876
																														v868 = v862
																														v845 = 1877
																														break
																													else
																														break
																													end
																												else
																													v845 = 2633
																													break
																												end
																											end
																										end
																									end
																								end
																								if v845 == 2633 then
																									while true do
																										v867 = v863
																										v868 = v862 + 1
																										v845 = 1877
																										break
																									end
																								end
																								if v845 == 1877 then
																									v862 = v868
																									v863 = v867
																									continue
																								end
																							else
																								return nil
																							end
																						end
																					end
																				end
																			end
																		end
																	end
																end
															end
														end
														if v845 == 4164 then
															while true do
																v846 = v837 + 1
																v845 = 4150
																break
															end
														end
														if v845 == 4150 then
															v837 = v846
															continue
														end
													else
														return nil
													end
												end
											end
										end
										tbl7.EventCheckpoint = function(arg277)
											local clockResult124 = os.clock()
											return function(arg278)
												if v37.Generation ~= generation2 or v771 ~= arg277 or not (v771 and not v771.Fluent.Unloaded) then
													return false
												end
												if not (arg278 % 6 ~= 0 and not (0.003 <= os.clock() - clockResult124)) then
													task.wait()
													clockResult124 = os.clock()
												end
												local flag100 = v37.Generation == generation2
												if flag100 then
													flag100 = v771 == arg277
													if flag100 then
														flag100 = v771 ~= nil
														if flag100 then
															flag100 = not v771.Fluent.Unloaded
														end
													end
												end
												return flag100
											end
										end
										tbl7.RenderEventList = function(arg279)
											if arg279.Rendering then
												return false
											end
											arg279.Rendering = true
											local v896, v897 = xpcall(function()
												local rows = arg279.Rows
												if not rows then
													rows = {}
												end
												local v887 = rows
												local EventCheckpointResult = tbl7.EventCheckpoint(v771)
												local count2 = #v887
												local v888 = 0
												local v889 = count2 + 0
												while true do
													if v888 + 1 <= v889 then
														local v890 = v888 + 1
														v888 = v888 + 1
														if EventCheckpointResult(v890) then
															local v891 = v887[v890]
															fn_1272(function()
																local v892 = arg279.Buttons[v890]
																local tbl95
																if v892 then
																	if v892.Server and v892.Server.Title ~= v891.Title then
																		v892.Button:SetTitle(v891.Title)
																	end
																	if not (v892.Server and v892.Server.Description == v891.Description) then
																		v892.Button:SetDesc(v891.Description)
																	end
																	if not v892.Server then
																		v892.Button:SetTitle(v891.Title)
																	end
																	tbl95 = v892
																else
																	tbl95 = {}
																	arg279.Buttons[v890] = tbl95
																	tbl95.Button = arg279.Tab:AddButton({
																		Title = v891.Title,
																		Description = v891.Description,
																		Callback = function()
																			local server = tbl95.Server
																			if server then
																				tbl7.Action(function()
																					if server.JobId ~= game.JobId then
																						tbl7.Join(server.JobToken, server.PlaceId)
																						return
																					end
																					fn_1504("You are already in this server.", "manual-hop-current", 3)
																					return
																				end)
																			end
																			return
																		end,
																	})
																	tbl95.Button.DescLabel.RichText = true
																	tbl95.Button.TitleLabel.RichText = false
																end
																tbl95.Server = v891
																tbl95.Button.Frame.Visible = true
																return
															end)
															continue
														end
														return false
													end
													break
												end
												if EventCheckpointResult(0) then
													fn_1272(function()
														local v893 = count2 + 1 - 1
														local v894 = #arg279.Buttons + 0
														while true do
															if v893 + 1 <= v894 then
																local v895 = v893 + 1
																v893 = v893 + 1
																arg279.Buttons[v895].Server = nil
																arg279.Buttons[v895].Button.Frame.Visible = false
																continue
															end
															break
														end
														arg279.Tab.ContainerFrame.CanvasPosition = Vector2.zero
														local status2 = arg279.Status
														local setDesc2 = status2.SetDesc
														local format13 = string.format
														local total = arg279.Total
														if not total then
															total = #v887
														end
														local count3 = #v887
														local skipped = arg279.Skipped
														if not skipped then
															skipped = 0
														end
														setDesc2(status2, format13("%d servers | Showing %d | %d unsupported entries skipped", total, count3, skipped))
														return
													end)
													return true
												end
												return false
											end, debug.traceback)
											arg279.Rendering = false
											if not v896 then
												error(v897, 0)
											end
											return v897
										end
										tbl7.RefreshEvent = function(arg280)
											if tbl15.SupportsApi(arg280.Slug) then
												if not (arg280.Busy or arg280.Rendering) then
													local clockResult125 = os.clock()
													local nextRefresh = arg280.NextRefresh
													local v898, v899
													if nextRefresh then
														if not (clockResult125 < nextRefresh) then
															arg280.Busy = true
															arg280.NextRefresh = os.clock() + 3
															v898, v899 = xpcall(function()
																fn_1272(function()
																	arg280.Status:SetDesc("Loading server list...")
																	return
																end)
																local EventCheckpointResult2 = tbl7.EventCheckpoint(v771)
																local FetchServersResult12 = tbl15.FetchServers(arg280.Slug)
																if EventCheckpointResult2(0) then
																	local tonumberResult35
																	if arg280.Slug ~= "4hours" and arg280.Slug ~= "haki" then
																		tonumberResult35 = nil
																	else
																		tonumberResult35 = tonumber(game.PlaceId)
																		if not tonumberResult35 then
																			tonumberResult35 = nil
																		end
																	end
																	local v900, v901, v902 = tbl7.NormalizeEventServers(FetchServersResult12, EventCheckpointResult2, tonumberResult35)
																	if v900 and EventCheckpointResult2(0) then
																		arg280.Rows = v900
																		arg280.Skipped = v901
																		arg280.Total = v902
																		if tbl7.RenderEventList(arg280) then
																			local formatResult3
																			if #v900 > 0 then
																				formatResult3 = string.format("Loaded %d servers for %s.", v902, arg280.Title)
																				if not formatResult3 then
																					formatResult3 = "No servers found for " .. arg280.Title .. "."
																				end
																			else
																				formatResult3 = "No servers found for " .. arg280.Title .. "."
																			end
																			fn_1504(formatResult3, "hop-list-" .. arg280.Slug, 3)
																		end
																	end
																end
																return
															end, debug.traceback)
															arg280.Busy = false
															if not (v898 or v37.Generation ~= generation2 or not (v771 and not v771.Fluent.Unloaded)) then
																fn_1272(function()
																	arg280.Status:SetDesc("Refresh failed. Previous list retained; see console.")
																	return
																end)
																fn_3063(v899, "Server", arg280.Slug)
																fn_1504("Could not load " .. arg280.Title .. " servers; see console.", "hop-list-error-" .. arg280.Slug, 4)
															end
														end
													elseif not (clockResult125 < 0) then
														arg280.Busy = true
														arg280.NextRefresh = os.clock() + 3
														v898, v899 = xpcall(function()
															fn_1272(function()
																arg280.Status:SetDesc("Loading server list...")
																return
															end)
															local EventCheckpointResult3 = tbl7.EventCheckpoint(v771)
															local FetchServersResult13 = tbl15.FetchServers(arg280.Slug)
															if EventCheckpointResult3(0) then
																local tonumberResult36
																if arg280.Slug ~= "4hours" and arg280.Slug ~= "haki" then
																	tonumberResult36 = nil
																else
																	tonumberResult36 = tonumber(game.PlaceId)
																	if not tonumberResult36 then
																		tonumberResult36 = nil
																	end
																end
																local v903, v904, v905 = tbl7.NormalizeEventServers(FetchServersResult13, EventCheckpointResult3, tonumberResult36)
																if v903 and EventCheckpointResult3(0) then
																	arg280.Rows = v903
																	arg280.Skipped = v904
																	arg280.Total = v905
																	if tbl7.RenderEventList(arg280) then
																		local formatResult4
																		if #v903 > 0 then
																			formatResult4 = string.format("Loaded %d servers for %s.", v905, arg280.Title)
																			if not formatResult4 then
																				formatResult4 = "No servers found for " .. arg280.Title .. "."
																			end
																		else
																			formatResult4 = "No servers found for " .. arg280.Title .. "."
																		end
																		fn_1504(formatResult4, "hop-list-" .. arg280.Slug, 3)
																	end
																end
															end
															return
														end, debug.traceback)
														arg280.Busy = false
														if not (v898 or v37.Generation ~= generation2 or not (v771 and not v771.Fluent.Unloaded)) then
															fn_1272(function()
																arg280.Status:SetDesc("Refresh failed. Previous list retained; see console.")
																return
															end)
															fn_3063(v899, "Server", arg280.Slug)
															fn_1504("Could not load " .. arg280.Title .. " servers; see console.", "hop-list-error-" .. arg280.Slug, 4)
														end
													end
												end
											else
												fn_1272(function()
													arg280.Status:SetDesc(tbl15.UnsupportedApiMessage)
													return
												end)
											end
											return
										end
										tbl7.SetupHopTab = function(arg281, arg282, arg283)
											local tbl96 = {Tab = arg281, Slug = arg282, Title = arg283, Buttons = {}}
											tbl7.HopLists[arg282] = tbl96
											arg281:AddSection(arg283 .. " - Server List")
											arg281:AddButton({
												Title = "Refresh Server",
												Description = "Reload server list",
												Callback = function()
													tbl7.Action(function()
														tbl7.RefreshEvent(tbl96)
														return
													end)
													return
												end,
											})
											tbl96.Status = arg281:AddParagraph({Title = "Server List", Content = "Not loaded"})
											return tbl96
										end
										tbl7.BuildHopTabs = function(arg284)
											for key110, value111 in ipairs(tbl7.HopEvents) do
												local v906 = value111
												tbl7.SetupHopTab(arg284:AddTab({Title = v906[2], Icon = ""}), v906[1], v906[2])
											end
											return
										end
										tbl7.Build = function(arg285)
											local addTabResult = arg285:AddTab({Title = "Status And Server", Icon = "server"})
											tbl7.Tab = addTabResult
											tbl7.LastStatus = {}
											tbl7.Labels = {}
											addTabResult:AddSection("Status")
											for key111, value112 in ipairs({
												{"Timer", "Session Timer"},
												{"ServerTimer", "Server Timer"},
												{"NextSpawn", "Next Fist of Darkness / God's Chalice"},
												{"Elite", "Elite Hunter"},
												{"Tyrant", "Tyrant Eyes"},
												{"CakePrince", "Cake Prince"},
												{"Leviathan", "Leviathan / Spy"},
												{"Mirage", "Mirage Island"},
												{"Prehistoric", "Prehistoric Island"},
												{"Frozen", "Frozen Dimension"},
												{"Moon", "Moon Phase"},
												{"AncientOne", "Ancient One"},
											}) do
												local v907 = value112
												tbl7.Labels[v907[1]] = addTabResult:AddParagraph({Title = v907[2], Content = "Loading..."})
											end
											addTabResult:AddSection("Server")
											tbl7.Labels.Server = addTabResult:AddParagraph({Title = "Current Server", Content = "Loading..."})
											addTabResult:AddInput("ServerJobId", {
												Title = "Input JobId",
												Default = "",
												Placeholder = "JobId",
												Finished = true,
												Callback = function(arg286)
													tbl7.Input = tostring(arg286):match("^%s*(.-)%s*$")
													return
												end,
											})
											addTabResult:AddButton({
												Title = "Join JobId",
												Callback = function()
													tbl7.Action(function()
														tbl7.Join(tbl7.Input)
														return
													end)
													return
												end,
											})
											addTabResult:AddButton({
												Title = "Copy JobId",
												Callback = function()
													tbl7.Action(function()
														local setclipboard_ = getgenvResult.setclipboard
														if not setclipboard_ then
															setclipboard_ = setclipboard
															if not setclipboard then
																setclipboard_ = getgenvResult.toclipboard
																if not setclipboard_ then
																	setclipboard_ = toclipboard
																end
															end
														end
														assert(type(setclipboard_) == "function", "Clipboard is unavailable")
														setclipboard_(game.JobId)
														fn_1504("JobId copied.", "jobid-copied", 2)
														return
													end)
													return
												end,
											})
											addTabResult:AddButton({
												Title = "Rejoin Server",
												Callback = function()
													tbl7.Action(function()
														tbl7.Join(game.JobId)
														return
													end)
													return
												end,
											})
											tbl7.BrowserLabel = addTabResult:AddParagraph({Title = "Server Browser", Content = "Not loaded"})
											local addDropdownResult = addTabResult:AddDropdown("ServerSort", {
												Title = "Sort Servers",
												Values = {"Lowest Players", "Lowest Ping"},
												Multi = false,
												Default = "Lowest Players",
											})
											tbl7.Dropdown = addTabResult:AddDropdown("ServerSelection", {Title = "Selected Server", Values = {}, Multi = false})
											tbl7.Dropdown:OnChanged(function(arg287)
												tbl7.Selected = tbl7.Choices[arg287]
												return
											end)
											addDropdownResult:OnChanged(function(arg288)
												tbl7.Sort = arg288
												tbl7.RenderServers()
												return
											end)
											for key112, value113 in ipairs({{"Open Server Browser / Refresh", true}, {"Load More Servers", false}}) do
												local v908 = value113
												local v909 = v908[2]
												addTabResult:AddButton({
													Title = v908[1],
													Callback = function()
														tbl7.Action(function()
															tbl7.Fetch(v909)
															return
														end)
														return
													end,
												})
											end
											addTabResult:AddButton({
												Title = "Join Selected Server",
												Callback = function()
													tbl7.Action(function()
														tbl7.Join(tbl7.Selected)
														return
													end)
													return
												end,
											})
											for key113, value114 in ipairs({"Hop Server", "Hop Server Less People"}) do
												local v910 = value114
												local flag101 = v910 == "Hop Server Less People"
												addTabResult:AddButton({
													Title = v910,
													Callback = function()
														tbl7.Action(function()
															tbl7.Sort = "Lowest Players"
															tbl7.Fetch(true)
															assert(#tbl7.Servers > 0, "No available server found")
															local join = tbl7.Join
															local servers = tbl7.Servers
															local randomResult2
															if flag101 then
																randomResult2 = 1
															else
																randomResult2 = math.random(#tbl7.Servers)
															end
															join(servers[randomResult2].id)
															return
														end)
														return
													end,
												})
											end
											task.spawn(function()
												while not (v37.Generation ~= generation2 or not v771 or v771.Fluent.Unloaded) do
													local v911, v912 = xpcall(tbl7.RefreshStatus, debug.traceback)
													if not v911 then
														fn_3063(v912, "Status", "Refresh")
													end
													task.wait(5)
												end
												return
											end)
											return
										end
										local function fn_2942(p1, p2)
											if p1.Section then
												return
											end
											local x3 = p1.TabHolder
											local x4 = p1.TabManager
											assert(x3 and x4, "Fluent sidebar extension is unavailable")
											local x5 = game:GetService("TweenService")
											local x6 = x3:FindFirstChildOfClass("UIListLayout")
											x6.SortOrder = Enum.SortOrder.LayoutOrder
											local x7, x8, x9 = {}, {}, 0
											local x10 = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
											local fn11
											fn11 = function(p12, p13)
												local x14 = p12:Connect(p13)
												x8[#x8 + 1] = x14
												return x14
											end
											local fn15
											fn15 = function(p16, p17, p18)
												local x19 = Instance.new(p16)
												for x20, x21 in pairs(p17) do
													x19[x20] = x21
												end
												x19.Parent = p18
												return x19
											end
											local fn22
											fn22 = function()
												if x3.Parent then
													x3.CanvasSize = UDim2.fromOffset(0, x6.AbsoluteContentSize.Y + 4)
													p1:RefreshTabSelector()
												end
											end
											local x23 = x4.GetCurrentTabPos
											x4.GetCurrentTabPos = function(p24)
												local x25 = p24.Tabs[p24.SelectedTab]
												if not (x25) then
													return 0
												end
												p24 = x7[x25]
												return (p24 and not p24.Opened and p24.Header or x25.Frame).AbsolutePosition.Y - x3.AbsolutePosition.Y
											end
											local x26 = x4.SelectTab
											x4.SelectTab = function(p27, p28)
												local x29 = p27.Tabs[p28]
												assert(x29, "Invalid Fluent tab index")
												local x30 = x7[x29]
												if x30 then
													if not (x30.Opened) then
														x30:SetOpened(true)
													end
												end
												return x26(p27, p28)
											end
											fn11(x6:GetPropertyChangedSignal("AbsoluteContentSize"), fn22)
											local x31 = p1.AddTab
											p1.AddTab = function(p32, p33)
												local x34 = x31(p32, p33)
												x9 += 1
												x34.Frame.LayoutOrder = x9
												fn11(x34.Frame:GetPropertyChangedSignal("AbsolutePosition"), fn22)
												return x34
											end
											p1.Section = function(p35, p36)
												assert(type(p36.Title) == "string", "Section requires a Title")
												local x37 = p2:GetIcon(p36.Icon)
												x9 += 1
												local x38 = {}
												x38.Opened = p36.Opened ~= false
												x38.Tabs = {}
												x38.Tweens = {}
												x38.Frame = fn15("Frame", {Name = "SidebarSection", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 30), LayoutOrder = x9, ClipsDescendants = true}, x3)
												x38.Header = fn15("TextButton", {Name = "Header", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 30)}, x38.Frame)
												x38.Icon = fn15("ImageLabel", {BackgroundTransparency = 1, Size = UDim2.fromOffset(16, 16), Position = UDim2.fromOffset(8, 7), Image = x37 or "", Visible = x37 ~= nil, ImageColor3 = Color3.fromRGB(210, 210, 220)}, x38.Header)
												x38.Label = fn15("TextLabel", {BackgroundTransparency = 1, Text = p36.Title, TextSize = 12, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold), TextColor3 = Color3.fromRGB(210, 210, 220), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, x37 and -54 or -36, 1, 0), Position = UDim2.fromOffset(x37 and 30 or 12, 0)}, x38.Header)
												x38.Chevron = fn15("ImageLabel", {BackgroundTransparency = 1, Image = assert(p2:GetIcon("chevron-right")), Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -20, 0, 8), Rotation = x38.Opened and 90 or 0, ImageColor3 = x38.Label.TextColor3}, x38.Header)
												x38.Body = fn15("Frame", {BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 34), Size = UDim2.new(1, -8, 0, 0)}, x38.Frame)
												fn15("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, x38.Body)
												x38.SetOpened = function(p39, p40, p41)
													p39.Opened = p40 == true
													for x42, x43 in ipairs(p39.Tweens) do
														x43:Cancel()
													end
													p39.Tweens = {}
													local x44, x45 = #p39.Tabs > 0 and 34 + #p39.Tabs * 38 - 4 or 30
													x45, x44 = UDim2.new, p39.Opened and x44
													local x46, x47 = x45(1, 0, 0, x44 or 30), p39.Opened and 90 or 0
													if p41 then
														p39.Frame.Size, p39.Chevron.Rotation = x46, x47
													else
														p39.Tweens = {x5:Create(p39.Frame, x10, {Size = x46}), x5:Create(p39.Chevron, x10, {Rotation = x47})}
														for x48, x49 in ipairs(p39.Tweens) do
															x49:Play()
														end
													end
													fn22()
												end
												x38.AdoptTab = function(p50, p51)
													assert(not x7[p51], "Tab already belongs to a sidebar section")
													p50.Tabs[#p50.Tabs + 1] = p51
													x7[p51] = p50
													p51.Frame.Parent, p51.Frame.LayoutOrder = p50.Body, #p50.Tabs
													local x52 = p51.Frame:FindFirstChildOfClass("TextLabel")
													if x52 then
														x52.Size = UDim2.new(1, -x52.Position.X.Offset - 6, 1, 0)
														x52.TextTruncate = Enum.TextTruncate.AtEnd
														local fn53
														fn53 = function()
															p50.Label.TextColor3 = x52.TextColor3
															p50.Icon.ImageColor3, p50.Chevron.ImageColor3 = x52.TextColor3, x52.TextColor3
														end
														fn53()
														fn11(x52:GetPropertyChangedSignal("TextColor3"), fn53)
													end
													p50.Body.Size = UDim2.new(1, -8, 0, #p50.Tabs * 38 - 4)
													fn11(p51.Frame:GetPropertyChangedSignal("AbsolutePosition"), fn22)
													p50:SetOpened(p50.Opened, true)
													return p51
												end
												x38.AddTab = function(p54, p55)
													local x56 = table.pack(x31(p1, p55))
													return p54:AdoptTab(table.unpack(x56, 1, x56.n))
												end
												fn11(x38.Header.Activated, function()
													x38:SetOpened(not x38.Opened)
												end)
												p35.SidebarSections[#p35.SidebarSections + 1] = x38
												return x38
											end
											p1.SidebarSections = {}
											fn11(p1.Root.Destroying, function()
												for x57, x58 in ipairs(p1.SidebarSections) do
													for x59, x60 in ipairs(x58.Tweens) do
														x60:Cancel()
													end
												end
												for x61, x62 in ipairs(x8) do
													x62:Disconnect()
												end
											end)
										end
										local function fn_2282()
											local x6, x7 = xpcall(function()
												tbl83:SetFolder("TeddyHubHopBoss")
												local x1 = tbl83:LoadAutoConfig()
												if x1 then
													local x2, x3 = ipairs, {"cyborgrace", "autosoulguitar", "autoghoulrace", "autottk", "autoyama", "autotushita", "autocdk", "autohakilegendary", "autofarmboss", "autofarmbosshop", "selectedboss", "autofactoryhop", "autopirateraidhop", "autofruithop", "autoberryhop", "AutoRandomFruit", "AutoStoreFruit", "TeleportMirageIsland", "TeleportVolcanicIsland", "TeleportKitsuneIsland", "AutoPullLevel", "Team", "SelectedWeapon", "TweenSpeed", "AutoBuso", "TurnOnRaceV3", "TurnOnRaceV4", "TurnOnObservationHaki", "AutoBuySwordLegendary", "AutoBuyHakiLegendary", "AutoLoadScript"}
													for x4, x5 in x2(x3) do
														if not (tbl2[x5]) then
															getgenvResult[x5] = x1.Setting[x5]
														end
													end
												end
											end, debug.traceback)
											if not (x6) then
												fn_3131("Config load failed: " .. tostring(x7))
												fn_1504("Config could not load; current workflow flags are unchanged.", "config-load-error", 5)
											end
											fn_2603(getgenvResult.TweenSpeed)
											x6 = game:HttpGet("https://raw.githubusercontent.com/hoannhatz/backup/refs/heads/main/Fluent_fixed.lua")
											assert(x6:find("function v.SelectTab(O,P)N:SelectTab(1)end", 1, true), "Fluent sidebar API changed; extension needs updating")
											x6 = x6:gsub("function v%.SelectTab%(O,P%)N:SelectTab%(1%)end", "v.TabManager=N function v.SelectTab(O,P)N:SelectTab(P)end function v.RefreshTabSelector() if N.Tabs[N.SelectedTab] then v.SelectorPosMotor:setGoal(r(N:GetCurrentTabPos())) end end", 1)
											assert(CheckSource(), "Source protection blocked compilation")
											local x8, x9 = CompileSource(x6, "TeddyHub-Fluent")
											assert(x8, "Fluent compile failed: " .. tostring(x9))
											local x10, x11, x12 = getgenvResult.Fluent, pcall(x8)
											getgenvResult.Fluent = x10
											assert(x11, "Fluent load failed: " .. tostring(x12))
											assert(type(x12) == "table" and type(x12.CreateWindow) == "function" and type(x12.Destroy) == "function", "Fluent API does not match the verified library")
											v771 = {Fluent = x12, Toggles = {}, LastFlags = {}, Syncing = true, SettingManager = tbl83}
											x8 = getgenvResult.getthreadidentity or getthreadidentity or getidentity
											if type(x8) == "function" then
												v771.Identity = x8()
											end
											getgenvResult.TeddyHubUI = v771
											local x13 = x12:CreateWindow({Title = "Teddy Hub", SubTitle = "discord.gg/YYeRQnhQH5", TabWidth = 140, Size = UDim2.fromOffset(480, 360), Acrylic = false, Theme = "Dark", MinimizeKey = Enum.KeyCode.LeftControl})
											assert(x13, "Fluent did not create the window")
											v771.Window = x13
											do
												x6, x7 = game:GetService("CoreGui"), {"UIBUTTON", "Teddy Hub Btn", "Banana Cat Hub Btn"}
												for x14, x15 in ipairs(x7) do
													x8 = x6:FindFirstChild(x15)
													if x8 then
														x8:Destroy()
													end
												end
												x10 = Instance.new("ScreenGui")
												x10.Name = "UIBUTTON"
												x10.ResetOnSpawn = false
												x10.DisplayOrder = 20
												x10.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
												x10.Parent = x6
												v771.ToggleGui = x10
												local x16 = Instance.new("Frame")
												x16.BackgroundTransparency = 1
												x16.AnchorPoint = Vector2.new(0, 1)
												x16.Position = UDim2.new(0, 15, 0.2, 5)
												x16.Size = UDim2.fromOffset(40, 40)
												x16.Parent = x10
												x9 = Instance.new("ImageButton")
												x9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
												x9.BorderSizePixel = 0
												x9.Size = UDim2.fromScale(1, 1)
												x9.Image = "rbxassetid://136103435617044"
												x9.Active = true
												x9.Draggable = false
												x9.ZIndex = 2
												x9.Parent = x16
												x11 = Instance.new("UICorner")
												x11.CornerRadius = UDim.new(1, 0)
												x11.Parent = x9
												local x17 = Instance.new("UIStroke")
												x17.Thickness = 3
												x17.Color = Color3.fromRGB(255, 255, 255)
												x17.Transparency = 0.05
												x17.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
												x17.Parent = x9
												local x18 = Instance.new("UIGradient")
												x18.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(233, 213, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(109, 40, 217)), ColorSequenceKeypoint.new(1, Color3.fromRGB(233, 213, 255))})
												x18.Parent = x17
												local x19, x20 = game:GetService("TweenService"), {}
												local fn21
												fn21 = function()
													for x22, x23 in ipairs(x20) do
														x23:Cancel()
													end
													table.clear(x20)
												end
												local x24 = x19:Create(x18, TweenInfo.new(2.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), {Rotation = 360})
												table.insert(x20, x24)
												x24:Play()
												x24 = x19:Create(x17, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Transparency = 0.22})
												table.insert(x20, x24)
												x24:Play()
												for x25 = 1, 2 do
													x17 = Instance.new("Frame")
													x17.Name = "PurpleGlow" .. x25
													x17.BackgroundTransparency = 1
													x17.Size = UDim2.fromScale(1, 1)
													x17.ZIndex = 1
													x17.Parent = x16
													x18 = Instance.new("UICorner")
													x18.CornerRadius = UDim.new(1, 0)
													x18.Parent = x17
													x24 = Instance.new("UIStroke")
													x24.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
													x24.Color = Color3.fromRGB(216, 180, 254)
													x24.Thickness = 4 + x25 * 3
													x24.Transparency = 0.72 + x25 * 0.08
													x24.Parent = x17
													local x26 = x19:Create(x24, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Color = Color3.fromRGB(109, 40, 217), Transparency = 0.6 + x25 * 0.08, Thickness = 5 + x25 * 3})
													table.insert(x20, x26)
													x26:Play()
												end
												x19 = game:GetService("UserInputService")
												local x27, x28, x29, x30, x31
												x9.InputBegan:Connect(function(p32)
													if x27 then
														return
													elseif p32.UserInputType ~= Enum.UserInputType.MouseButton1 then
														if p32.UserInputType ~= Enum.UserInputType.Touch then
															return
														end
													end
													local x33, x34
													x33, x34, x27 = p32.Position, x16.Position, p32
													x28, x29, x30 = x33, x34, false
													x31 = p32.Changed:Connect(function()
														if p32.UserInputState ~= Enum.UserInputState.End then
															if p32.UserInputState ~= Enum.UserInputState.Cancel then
																return
															end
														end
														local x35 = if x30 then not x30 else p32.UserInputState == Enum.UserInputState.End
														x27 = nil
														if x31 then
															x31:Disconnect()
															x31 = nil
														end
														if x35 then
															if v37.Generation ~= generation2 then
																return
															elseif x12.Unloaded then
																return
															end
														else
															return
														end
														local x36, x37 = pcall(function()
															fn_1272(function()
																x13:Minimize()
															end)
														end)
														if not (x36) then
															fn_3063(x37, "UI", "ToggleButton")
														end
													end)
												end)
												local x40 = x19.InputChanged:Connect(function(p38)
													if not (x27) then
														return
													end
													if p38 ~= x27 then
														if x27.UserInputType == Enum.UserInputType.MouseButton1 then
															if p38.UserInputType ~= Enum.UserInputType.MouseMovement then
																return
															end
														else
															return
														end
													end
													local x39 = p38.Position - x28
													if x39.Magnitude > 6 then
														x30 = true
													end
													if x30 then
														x16.Position = UDim2.new(x29.X.Scale, x29.X.Offset + x39.X, x29.Y.Scale, x29.Y.Offset + x39.Y)
													end
												end)
												x10.Destroying:Connect(function()
													x40:Disconnect()
													if x31 then
														x31:Disconnect()
														x31 = nil
													end
													x27 = nil
													fn21()
												end)
											end
											fn_2942(x13, x12)
											tbl7.Build(x13)
											x6, x8 = x13:Section({Title = "General Tab", Icon = "", Opened = true}), x13:Section({Title = "Hop Tab", Icon = "bird", Opened = false})
											v771.StatusGui = fn_3503()
											local x41, x42, x43, x44, x45, x46, x47, x48, x49, x50, x51, x52, x53 = x6:AddTab({Title = "Farm", Icon = "layers"}), x6:AddTab({Title = "Auto Get", Icon = "scroll"}), ipairs, {}, {Key = "AutoPullLevel", Title = "Auto Pull Level", Controller = getgenvResult.PullLevelCodex}, {Key = "cyborgrace", Title = "Auto Cyborg Race", Controller = getgenvResult.TeddyHub}, {Key = "autosoulguitar", Title = "Auto Soul Guitar", Controller = getgenvResult.SoulGuitarCodex}, {Key = "autoghoulrace", Title = "Auto Ghoul Race", Controller = getgenvResult.GhoulCodex}, {Key = "autottk", Title = "Auto Get TTK", Controller = getgenvResult.TTKCodex}, {Key = "autoyama", Title = "Auto Yama", Controller = getgenvResult.YamaCodex}, {Key = "autotushita", Title = "Auto Tushita", Controller = getgenvResult.TushitaCodex}, {Key = "autocdk", Title = "Auto Cursed Dual Katana", Controller = getgenvResult.CDKCodex}, {Key = "autohakilegendary", Title = "Auto Haki Legendary", Controller = getgenvResult.HakiCodex}
											x44 = {x45, x46, x47, x48, x49, x50, x51, x52, x53}
											for x54, x55 in x43(x44) do
												local x56 = x55.Key
												local x57 = x55.Controller
												x51 = x42:AddToggle(x56, {Title = x55.Title, Default = getgenvResult[x56] == true})
												v771.Toggles[x56] = x51
												v771.LastFlags[x56] = getgenvResult[x56] == true
												x51:OnChanged(function(p58)
													if v37.Generation ~= generation2 then
														return
													elseif v771.Syncing then
														return
													end
													if p58 then
														x57.Start()
													else
														x57.Stop()
													end
													v771.LastFlags[x56] = p58
													fn_2179()
												end)
											end
											v771.FarmTab = x41
											v771.BossDropdown = x41:AddDropdown("selectedboss", {Title = "Selected Boss", Values = tbl15.List, Multi = false, Default = getgenvResult.selectedboss})
											v771.LastBoss = getgenvResult.selectedboss
											v771.BossDropdown:OnChanged(function(p59)
												if v37.Generation ~= generation2 then
													return
												elseif v771.Syncing then
													return
												elseif not (tbl15.Definitions[p59]) then
													return
												end
												getgenvResult.selectedboss = p59
												if v37.ActiveWorkflow ~= "Ghoul" then
													tbl15.Cancel()
												end
												v771.LastBoss = p59
												fn_2179()
											end)
											x50, x53 = ipairs, {{Key = "autofarmboss", Title = "Auto Farm Boss"}, {Key = "autofarmbosshop", Title = "Auto Farm Boss [Hop]"}}
											for x60, x61 in x50(x53) do
												local x62 = x61.Key
												x7 = x41:AddToggle(x62, {Title = x61.Title, Default = getgenvResult[x62] == true})
												v771.Toggles[x62] = x7
												v771.LastFlags[x62] = getgenvResult[x62] == true
												x7:OnChanged(function(p63)
													if v37.Generation ~= generation2 then
														return
													elseif v771.Syncing then
														return
													end
													if x62 == "autofarmboss" then
														if p63 then
															getgenvResult.BossFarmCodex.Start()
														else
															getgenvResult.BossFarmCodex.Stop()
														end
													else
														getgenvResult.autofarmbosshop = p63
														if v37.ActiveWorkflow ~= "Ghoul" then
															tbl15.CancelHop()
														end
													end
													v771.LastFlags[x62] = p63
													fn_2179()
												end)
											end
											x41:AddSection("Buy")
											x7, x53 = ipairs, {"Sword", "Haki"}
											for x64, x65 in x7(x53) do
												local x66 = tbl8.Entries[x65]
												local x67 = x66.Flag
												x45 = x41:AddToggle(x67, {Title = x66.Title, Default = getgenvResult[x67] == true})
												v771.Toggles[x67], v771.LastFlags[x67] = x45, getgenvResult[x67] == true
												x45:OnChanged(function(p68)
													if v37.Generation ~= generation2 then
														return
													elseif v771.Syncing then
														return
													end
													getgenvResult[x67] = p68 == true
													x66.NextCheck = nil
													v771.LastFlags[x67] = getgenvResult[x67]
													fn_2179()
												end)
											end
											x49, x7, x43 = x41:AddSection("Event Game"), ipairs, {"Factory", "Pirate", "Fruit", "Berry"}
											for x69, x70 in x7(x43) do
												x50 = tbl10.States[x70]
												local x71 = x50.Flag
												x46 = x49:AddToggle(x71, {Title = x50.Title, Default = getgenvResult[x71] == true})
												v771.Toggles[x71], v771.LastFlags[x71] = x46, getgenvResult[x71] == true
												x46:OnChanged(function(p72)
													if v37.Generation ~= generation2 then
														return
													elseif v771.Syncing then
														return
													end
													getgenvResult[x71] = p72 == true
													tbl10.Cancel(x70)
													if v37.ActiveWorkflow == x70 then
														if not (p72) then
															fn_1324()
															fn_3084()
														end
													end
													tbl10.SetStatus(x70, p72 and "Queued" or "Stopped")
													v771.LastFlags[x71] = getgenvResult[x71]
													fn_2179()
												end)
											end
											x48 = x41:AddSection("Fruit Safe")
											x51 = x48:AddToggle("AutoRandomFruit", {Title = "Auto Random Fruit", Default = getgenvResult.AutoRandomFruit == true})
											v771.Toggles.AutoRandomFruit, v771.LastFlags.AutoRandomFruit = x51, getgenvResult.AutoRandomFruit == true
											x51:OnChanged(function(p73)
												if v37.Generation ~= generation2 then
													return
												elseif v771.Syncing then
													return
												end
												getgenvResult.AutoRandomFruit = p73 == true
												tbl10.NextRandom = 0
												v771.LastFlags.AutoRandomFruit = getgenvResult.AutoRandomFruit
												fn_2179()
											end)
											x44 = x48:AddToggle("AutoStoreFruit", {Title = "Auto Store Fruit", Default = getgenvResult.AutoStoreFruit == true})
											v771.Toggles.AutoStoreFruit, v771.LastFlags.AutoStoreFruit = x44, getgenvResult.AutoStoreFruit == true
											x44:OnChanged(function(p74)
												if v37.Generation ~= generation2 then
													return
												elseif v771.Syncing then
													return
												end
												getgenvResult.AutoStoreFruit = p74 == true
												v771.LastFlags.AutoStoreFruit = getgenvResult.AutoStoreFruit
												fn_2179()
											end)
											x43, x48, x46 = x41:AddSection("Island"), ipairs, {"Mirage", "Volcanic", "Kitsune"}
											for x75, x76 in x48(x46) do
												x50 = tbl10.States[x76]
												local x77 = x50.Flag
												x53 = x43:AddToggle(x77, {Title = x50.Title, Default = getgenvResult[x77] == true})
												v771.Toggles[x77], v771.LastFlags[x77] = x53, getgenvResult[x77] == true
												x53:OnChanged(function(p78)
													if v37.Generation ~= generation2 then
														return
													elseif v771.Syncing then
														return
													end
													getgenvResult[x77] = p78 == true
													tbl10.Cancel(x76)
													if v37.ActiveWorkflow == x76 then
														fn_2513()
														v37.ActiveWorkflow = nil
													end
													v771.LastFlags[x77] = getgenvResult[x77]
													fn_2179()
												end)
											end
											x11 = x6:AddTab({Title = "Setting", Icon = "settings"})
											v771.TeamDropdown = x11:AddDropdown("SelectedTeam", {Title = "Selected Team", Values = {"Pirates", "Marines"}, Multi = false, Default = getgenvResult.Team})
											v771.TeamDropdown:OnChanged(function(p79)
												if v37.Generation ~= generation2 then
													return
												elseif v771.Syncing then
													return
												elseif p79 ~= "Pirates" then
													if p79 ~= "Marines" then
														return
													end
												end
												getgenvResult.Team = p79
												tbl3.Team = p79
												v37.LastRemote.Team = nil
												fn_2179()
												task.spawn(fn_2190)
											end)
											v771.WeaponDropdown = x11:AddDropdown("SelectedWeapon", {Title = "Selected Weapon", Values = {"Melee", "Sword", "Fruit", "Gun"}, Multi = false, Default = getgenvResult.SelectedWeapon})
											v771.WeaponDropdown:OnChanged(function(p80)
												if v37.Generation ~= generation2 then
													return
												elseif v771.Syncing then
													return
												elseif not (table.find({"Melee", "Sword", "Fruit", "Gun"}, p80)) then
													return
												end
												getgenvResult.SelectedWeapon = p80
												fn_2179()
											end)
											x44, x51 = ipairs, {{Key = "AutoBuso", Title = "Auto Buso"}, {Key = "TurnOnRaceV3", Title = "Turn On Race V3"}, {Key = "TurnOnRaceV4", Title = "Turn On Race V4"}, {Key = "TurnOnObservationHaki", Title = "Auto Turn On Observation"}}
											for x81, x82 in x44(x51) do
												local x83 = x82.Key
												x47 = x11:AddToggle(x83, {Title = x82.Title, Default = getgenvResult[x83] == true})
												v771.Toggles[x83] = x47
												v771.LastFlags[x83] = getgenvResult[x83] == true
												x47:OnChanged(function(p84)
													if v37.Generation ~= generation2 then
														return
													elseif v771.Syncing then
														return
													end
													getgenvResult[x83] = p84 == true
													if x83 == "TurnOnRaceV3" then
														v37.LastRaceV3Attempt = -1 / 0
													end
													if x83 == "TurnOnRaceV4" then
														v37.LastRaceV4Attempt = -1 / 0
													end
													v771.LastFlags[x83] = getgenvResult[x83]
													fn_2179()
												end)
											end
											v771.TweenSpeedSlider = x11:AddSlider("TweenSpeed", {Title = "Tween Speed", Default = getgenvResult.TweenSpeed, Min = 50, Max = 600, Rounding = 0})
											v771.LastTweenSpeed = getgenvResult.TweenSpeed
											v771.TweenSpeedSlider:OnChanged(function(p85)
												if v37.Generation ~= generation2 then
													return
												elseif v771.Syncing then
													return
												end
												v771.LastTweenSpeed = fn_2603(p85)
												fn_2179()
											end)
											x49 = x11:AddToggle("AutoLoadScript", {Title = "Auto Load Script", Default = getgenvResult.AutoLoadScript == true})
											v771.Toggles.AutoLoadScript, v771.LastFlags.AutoLoadScript = x49, getgenvResult.AutoLoadScript == true
											x49:OnChanged(function(p86)
												if v37.Generation ~= generation2 then
													return
												elseif v771.Syncing then
													return
												end
												getgenvResult.AutoLoadScript = p86 == true
												v771.LastFlags.AutoLoadScript = getgenvResult.AutoLoadScript
												fn_2179()
											end)
											x42:AddButton({Title = "Save Config", Callback = function()
												if v37.Generation ~= generation2 then
													return
												end
												fn_2817()
												if fn_2179() then
													fn_1504("Configuration saved.", "config-saved", 5)
												end
											end})
											x13:SelectTab(1)
											v771.Syncing = false
											tbl7.BuildHopTabs(x8)
											local x87 = v771
											x87.Worker = task.spawn(function()
												while true do
													local x88 = v37.Generation == generation2 and v771 == x87
													if not (x88 and not x87.Fluent.Unloaded) then
														break
													end
													local x89, x90 = xpcall(fn_2817, debug.traceback)
													if not (x89) then
														fn_3063(x90, "UI", "Sync")
													end
													task.wait(0.2)
												end
												if v37.Generation == generation2 then
													if x87.Fluent.Unloaded then
														getgenvResult.TeddyHub.Shutdown()
													end
												end
												if x87.StatusGui then
													if x87.StatusGui.Parent then
														x87.StatusGui:Destroy()
													end
												end
												if x87.ToggleGui then
													x87.ToggleGui:Destroy()
												end
											end)
										end
										getgenvResult.TeddyHub.StopAll = function()
											getgenvResult.AutoBuySwordLegendary = false
											getgenvResult.AutoBuyHakiLegendary = false
											getgenvResult.cyborgrace = false
											getgenvResult.autosoulguitar = false
											getgenvResult.autoghoulrace = false
											getgenvResult.autottk = false
											getgenvResult.autoyama = false
											getgenvResult.autotushita = false
											getgenvResult.autocdk = false
											getgenvResult.autohakilegendary = false
											getgenvResult.autofarmboss = false
											getgenvResult.autofarmbosshop = false
											getgenvResult.autofactoryhop = false
											getgenvResult.autopirateraidhop = false
											getgenvResult.autofruithop = false
											getgenvResult.autoberryhop = false
											getgenvResult.AutoRandomFruit = false
											getgenvResult.AutoStoreFruit = false
											getgenvResult.AutoPullLevel = false
											getgenvResult.TeleportMirageIsland = false
											getgenvResult.TeleportVolcanicIsland = false
											getgenvResult.TeleportKitsuneIsland = false
											v37.Enabled = false
											fn_2513()
											return
										end
										getgenvResult.TeddyHub.Shutdown = function()
											v37.Enabled = false
											v37.Generation = v37.Generation + 1
											fn_2513()
											for key114, value115 in ipairs(v37.Connections) do
												value115:Disconnect()
											end
											v37.Connections = {}
											if v771 then
												local v913, v914 = pcall(function()
													v771.Fluent:Destroy()
													return
												end)
												if not v913 then
													fn_3131("Fluent cleanup failed: " .. tostring(v914))
												end
												if v771.StatusGui and v771.StatusGui.Parent then
													v771.StatusGui:Destroy()
												end
												if v771.ToggleGui then
													v771.ToggleGui:Destroy()
												end
												if not (getgenvResult.TeddyHubUI ~= v771) then
													getgenvResult.TeddyHubUI = nil
												end
											end
											FinishUnload()
											return
										end
										v37.Connections[#v37.Connections + 1] = RunService.Heartbeat:Connect(function()
											if v37.Generation ~= generation2 then
												return
											end
											if v37.ActiveWorkflow then
												if not (fn_3074(v37.ActiveWorkflow)) then
													fn_2513()
												end
											end
											if v37.CombatFollow then
												local x1, x2 = pcall(fn_2391)
												if not (x1) then
													fn_1324()
													fn_3084()
													fn_3063(x2, "Combat", "Follow")
												end
											end
										end)
										local flag102 = getgenvResult.__TeddyHubResume == true
										getgenvResult.__TeddyHubResume = false
										if flag102 then
											v37.ChestCount = 0
											v37.SeenChests = {}
											local v915
											v915, v772 = xpcall(fn_2282, debug.traceback)
											if v915 then
												v10 = 2818
												break
											else
												v10 = 2820
												break
											end
										else
											local v916
											v916, v772 = xpcall(fn_2282, debug.traceback)
											if v916 then
												v10 = 2818
												break
											else
												v10 = 2820
												break
											end
										end
									end
									if v10 == 2820 then
										while true do
											if v771 then
												local v917, v918 = pcall(function()
													v771.Fluent:Destroy()
													return
												end)
												if not v917 then
													fn_3131("Fluent cleanup failed: " .. tostring(v918))
												end
												if v771.StatusGui and v771.StatusGui.Parent then
													v771.StatusGui:Destroy()
												end
												if v771.ToggleGui then
													v771.ToggleGui:Destroy()
												end
												if not (getgenvResult.TeddyHubUI ~= v771) then
													getgenvResult.TeddyHubUI = nil
												end
												v771 = nil
											end
											fn_3131("Fluent UI startup failed: " .. tostring(v772))
											fn_1504("Fluent UI failed to load; see executor console.", "ui-error", 5)
											v10 = 2818
											break
										end
									end
									if v10 == 2818 then
										v37.Worker = true
										task.spawn(function()
											while v37.Generation == generation2 do
												local v926, v927 = xpcall(function()
													local flag103 = getgenvResult.cyborgrace == true
													local flag104 = getgenvResult.autosoulguitar == true
													local flag105 = getgenvResult.autofarmboss == true
													local flag106 = getgenvResult.autoghoulrace == true
													local flag107 = getgenvResult.autottk == true
													local flag108 = getgenvResult.autoyama == true
													local flag109 = getgenvResult.autotushita == true
													local flag110 = getgenvResult.autocdk == true
													local flag111 = getgenvResult.autohakilegendary == true
													local flag112, v919
													if flag103 then
														flag112 = flag103
													elseif flag104 then
														flag112 = flag104
													elseif flag105 then
														flag112 = flag105
													elseif flag106 then
														flag112 = flag106
													else
														while true do
															if flag107 then
																local tTKCompleted = v37.TTKCompleted
																flag112 = not tTKCompleted
																if tTKCompleted then
																	v919 = 27
																	break
																else
																	v919 = 45
																	break
																end
															else
																v919 = 27
																break
															end
														end
														if v919 == 27 then
															while true do
																while true do
																	if flag108 then
																		local completed = tbl11.States.Yama.Completed
																		flag112 = not completed
																		if completed then
																			v919 = 31
																			break
																		else
																			v919 = 45
																			break
																		end
																	else
																		v919 = 31
																		break
																	end
																end
																if v919 == 31 then
																	while true do
																		if flag109 then
																			local completed2 = tbl11.States.Tushita.Completed
																			flag112 = not completed2
																			if completed2 then
																				v919 = 35
																				break
																			else
																				v919 = 45
																				break
																			end
																		else
																			v919 = 35
																			break
																		end
																	end
																	if v919 == 35 then
																		while true do
																			if flag110 then
																				local completed3 = tbl11.States.CDK.Completed
																				flag112 = not completed3
																				if completed3 then
																					v919 = 39
																					break
																				else
																					v919 = 45
																					break
																				end
																			else
																				v919 = 39
																				break
																			end
																		end
																		if v919 == 39 then
																			while true do
																				if flag111 then
																					local completed4 = tbl6.Completed
																					flag112 = not completed4
																					if completed4 then
																						v919 = 43
																						break
																					else
																						v919 = 45
																						break
																					end
																				else
																					v919 = 43
																					break
																				end
																			end
																			if v919 == 43 then
																				flag112 = getgenvResult.autofactoryhop == true
																				if flag112 then
																					v919 = 45
																					break
																				else
																					flag112 = getgenvResult.autopirateraidhop == true
																					if flag112 then
																						v919 = 45
																						break
																					else
																						flag112 = getgenvResult.autofruithop == true
																						if flag112 then
																							v919 = 45
																							break
																						else
																							flag112 = getgenvResult.autoberryhop == true
																							if flag112 then
																								v919 = 45
																								break
																							else
																								flag112 = getgenvResult.TeleportMirageIsland == true
																								if flag112 then
																									v919 = 58
																									break
																								else
																									v919 = 60
																									break
																								end
																							end
																						end
																					end
																				end
																			else
																				break
																			end
																		else
																			break
																		end
																	else
																		break
																	end
																else
																	break
																end
															end
														end
														if v919 == 45 then
															while true do
																if flag112 then
																	v919 = 58
																	break
																else
																	v919 = 60
																	break
																end
															end
														end
														if v919 == 60 then
															flag112 = getgenvResult.TeleportVolcanicIsland == true
															if not flag112 then
																flag112 = getgenvResult.TeleportKitsuneIsland == true
																if not flag112 then
																	flag112 = getgenvResult.AutoPullLevel == true
																	if flag112 then
																		flag112 = not tbl9.Completed
																	end
																end
															end
														end
													end
													while true do
														v37.Enabled = flag112
														if getgenvResult.AutoPullLevel ~= true or not tbl9.Completed then
															if flag111 then
																v919 = 81
																break
															else
																v919 = 83
																break
															end
														else
															fn_1504("Auto Pull Level completed: Temple lever pulled.", "pull-level-complete", 5)
															if flag111 then
																v919 = 81
																break
															else
																v919 = 83
																break
															end
														end
													end
													if v919 == 81 then
														while true do
															if tbl6.Completed then
																fn_1504("Auto Haki Legendary completed: Pure Red, Winter Sky and Snow White are owned.", "haki-complete", 5)
																if flag107 then
																	v919 = 85
																	break
																else
																	v919 = 87
																	break
																end
															else
																v919 = 83
																break
															end
														end
													end
													if v919 == 83 then
														while true do
															if flag107 then
																v919 = 85
																break
															else
																v919 = 87
																break
															end
														end
													end
													if v919 == 85 then
														while true do
															if v37.TTKCompleted then
																fn_1504("Auto Get TTK completed: True Triple Katana is owned.", "ttk-complete", 5)
																v919 = 87
																break
															else
																v919 = 87
																break
															end
														end
													end
													if v919 == 87 then
														for key115, value116 in pairs(tbl11.States) do
															local v920 = key115
															local v921 = value116
															local inventoryKey5 = v921.InventoryKey
															if not inventoryKey5 then
																inventoryKey5 = v920
															end
															if not (getgenvResult[v921.Flag] ~= true or v921.Completed or not tbl5.Snapshot().Owned[inventoryKey5]) then
																tbl11.Complete(v920)
															end
															if getgenvResult[v921.Flag] ~= true or not v921.Completed then
																continue
															else
																fn_1504("Completed: " .. inventoryKey5 .. " is already owned.", v920 .. "-complete", 5)
																continue
															end
														end
														local Data10 = localPlayer:FindFirstChild("Data")
														if Data10 then
															Data10 = Data10:FindFirstChild("Race")
														end
														local flag113 = Data10 ~= nil
														if flag113 then
															flag113 = Data10.Value == "Cyborg"
														end
														local v922 = fn_1849(flag103, flag104, flag113, flag105, flag106, flag107, flag108, flag109, flag110, flag111)
														if v922 ~= v37.ActiveWorkflow or not (v922 ~= "Boss" or v37.BossSelection == getgenvResult.selectedboss) then
															fn_2513()
															v37.ActiveWorkflow = v922
															v37.NextAction = 0
															if not (v922 ~= "Boss") then
																v37.BossSelection = getgenvResult.selectedboss
															end
														end
														if fn_2190() then
															if flag103 and flag113 then
																fn_1504("Cyborg Race is already owned; completed.", "owned", 5)
															end
															while true do
																if flag106 and v922 ~= "Ghoul" then
																	tbl4.Trace("WaitingWorkflow")
																	tbl4.SetStatus("Waiting for " .. tostring(v922) .. " workflow")
																	if v922 ~= "Boss" then
																		v919 = 137
																		break
																	else
																		v919 = 141
																		break
																	end
																elseif v922 ~= "Boss" then
																	v919 = 137
																	break
																else
																	v919 = 141
																	break
																end
															end
															if v919 == 137 then
																while true do
																	if v922 ~= "Ghoul" then
																		tbl15.SetStatus("Idle")
																		v919 = 141
																		break
																	else
																		v919 = 141
																		break
																	end
																end
															end
															if v919 == 141 then
																for key116, value117 in pairs(tbl11.States) do
																	local v923 = key116
																	local v924 = value117
																	if getgenvResult[v924.Flag] ~= true or v924.Completed or v922 == v923 then
																		continue
																	else
																		tbl11.SetStatus(v923, "Waiting for " .. tostring(v922) .. " workflow")
																		continue
																	end
																end
																for key117, value118 in pairs(tbl10.States) do
																	local v925 = key117
																	if getgenvResult[value118.Flag] ~= true or v922 == v925 then
																		continue
																	else
																		tbl10.SetStatus(v925, "Waiting for " .. tostring(v922) .. " workflow")
																		continue
																	end
																end
																if v922 ~= "PullLever" then
																	if tbl10.States[v922] then
																		tbl10.Step(v922)
																		return
																	elseif v922 ~= "Haki" then
																		if v922 ~= "Yama" and v922 ~= "Tushita" then
																			if v922 ~= "CDK" then
																				if v922 ~= "TTK" then
																					if v922 ~= "Boss" then
																						if v922 ~= "Ghoul" then
																							if v922 ~= "Cyborg" then
																								if v922 ~= "SoulGuitar" then
																									return
																								else
																									fn_2056()
																									return
																								end
																							else
																								if flag104 then
																									fn_1504("Soul Guitar is waiting for the active Cyborg workflow.", "soul-priority", 5)
																								end
																								fn_2346()
																								return
																							end
																						else
																							tbl4.Step()
																							return
																						end
																					else
																						tbl15.Step()
																						return
																					end
																				else
																					tbl5.Step()
																					return
																				end
																			else
																				tbl11.Step(v922)
																				return
																			end
																		else
																			tbl11.Step(v922)
																			return
																		end
																	else
																		tbl6.Step()
																		return
																	end
																else
																	tbl9.Step()
																	return
																end
															end
														elseif v922 ~= "Boss" then
															return
														else
															tbl15.SetStatus("Waiting to join " .. tbl3.Team)
															return
														end
													end
												end, debug.traceback)
												if not v926 then
													fn_3063(v927)
													local v928, v929 = pcall(function()
														fn_1324()
														fn_3084()
														return
													end)
													if not v928 then
														print("[Teddy Hub][ERROR][Cleanup] " .. tostring(v929))
													end
													fn_1504("Controller error; full traceback printed in console.", "controller-error", 5)
												end
												task.wait(tbl3.ActionDelay)
											end
											if not (v37.Generation ~= generation2) then
												v37.Worker = false
											end
											return
										end)
										task.spawn(function()
											while v37.Generation == generation2 do
												for key118, value119 in ipairs({"Sword", "Haki"}) do
													local v930 = value119
													local v931, v932 = xpcall(function()
														tbl8.Step(v930)
														return
													end, debug.traceback)
													if v931 then
														continue
													end
													fn_3063(v932, "AutoBuy", v930)
												end
												task.wait(1)
											end
											return
										end)
										task.spawn(function()
											while v37.Generation == generation2 do
												tbl10.RandomBusy = true
												local v933, v934 = xpcall(tbl10.RandomStep, debug.traceback)
												tbl10.RandomBusy = false
												if not v933 then
													fn_3063(v934, "FruitSafe", "Random")
												end
												local v935, v936 = xpcall(tbl10.CloseRandomUI, debug.traceback)
												if not v935 then
													fn_3063(v936, "FruitSafe", "RandomUI")
												end
												local v937, v938 = xpcall(tbl10.StoreStep, debug.traceback)
												if not v937 then
													fn_3063(v938, "FruitSafe", "Store")
												end
												task.wait(1)
											end
											return
										end)
										local Players3 = game:GetService("Players")
										local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
										local Workspace = game:GetService("Workspace")
										local RunService2 = game:GetService("RunService")
										local localPlayer2 = Players3.LocalPlayer
										local Enemies5 = Workspace:WaitForChild("Enemies")
										local Characters = Workspace:WaitForChild("Characters")
										local net = ReplicatedStorage2.Modules.Net
										local rE_RegisterAttack = net["RE/RegisterAttack"]
										local rE_RegisterHit = net["RE/RegisterHit"]
										local v939 = nil
										local Id = nil
										for key119, value120 in next, {
											ReplicatedStorage2.Util,
											ReplicatedStorage2.Common,
											ReplicatedStorage2.Remotes,
											ReplicatedStorage2.Assets,
											ReplicatedStorage2.FX,
										}, nil do
											local v940 = value120
											local nextRef = next
											local v941, v942 = v940:GetChildren()
											local v943 = nextRef
											local v944 = v941
											local v945 = v942
											while true do
												local v946, v947 = v943(v944, v945)
												v945 = v946
												if v946 == nil then
													v37.Connections[#v37.Connections + 1] = v940.ChildAdded:Connect(function(arg289)
														if arg289:IsA("RemoteEvent") and arg289:GetAttribute("Id") then
															v939 = arg289
															Id = arg289:GetAttribute("Id")
															return
														end
														return
													end)
													local v948, v949 = v943(v944, v945)
													v945 = v948
													if v948 == nil then
														break
													else
														v940 = v949
														local nextRef2 = next
														local v950, v951 = v940:GetChildren()
														v943 = nextRef2
														v944 = v950
														v945 = v951
														continue
													end
												else
													local v952 = v947
													if v952:IsA("RemoteEvent") and v952:GetAttribute("Id") then
														v939 = v952
														Id = v952:GetAttribute("Id")
														continue
													else
														continue
													end
												end
											end
											break
										end
										local tbl97 = {
											Rate = 0.036,
											GetMob = function(p1, p2, p3)
												local x4, x5, x6, x7, x8 = p2:GetPivot().Position, {}, next, p3:GetChildren()
												for x9, x10 in x6, x7, x8 do
													x9, p2 = x10:FindFirstChild("Humanoid"), x10:FindFirstChild("HumanoidRootPart")
													if fn_1948(x10) then
														if x9 then
															if p2 then
																if x9.Health > 0 then
																	if (p2.Position - x4).Magnitude <= 60 then
																		x5[#x5 + 1] = x10
																	end
																end
															end
														end
													end
												end
												return x5
											end,
											Collect = function(p1, p2)
												local x3, x4, x5 = {}, p1:GetMob(p2, Enemies5), p1:GetMob(p2, Characters)
												for x6 = 1, #x4 do
													x3[#x3 + 1] = x4[x6]
												end
												for x7 = 1, #x5 do
													x3[#x3 + 1] = x5[x7]
												end
												return x3
											end,
										}
										tbl97.Fast = function(p1)
											if not (fn_395()) then
												return
											end
											local x2 = localPlayer2.Character
											if not (x2) then
												return
											end
											local x3 = p1:Collect(x2)
											if #x3 < 1 then
												return
											end
											x2 = {}
											for x4 = 1, #x3 do
												p1 = x3[x4]:FindFirstChild("Head") or x3[x4].PrimaryPart
												if p1 then
													x2[#x2 + 1] = {x3[x4], p1}
												end
											end
											if #x2 < 1 then
												return
											end
											rE_RegisterAttack:FireServer(tbl97.Rate)
											rE_RegisterHit:FireServer(x2[1][2], x2)
										end
										local function fn_2062()
											if not (fn_395()) then
												return
											end
											local x1 = localPlayer2.Character
											if not x1 then
												return
											end
											local x2 = x1:FindFirstChild("HumanoidRootPart")
											if not x2 then
												return
											end
											local x3 = {}
											local fn4
											fn4 = function(p5)
												local x6, x7, x8 = next, p5:GetChildren()
												for x9, x10 in x6, x7, x8 do
													p5, x9 = x10:FindFirstChild("Humanoid"), x10:FindFirstChild("HumanoidRootPart")
													if fn_1948(x10) and p5 and x9 and p5.Health > 0 and x10 ~= x1 and (x9.Position - x2.Position).Magnitude <= 60 then
														local x11, x12, x13 = next, x10:GetChildren()
														for x14, x15 in x11, x12, x13 do
															if x15:IsA("BasePart") then
																x3[#x3 + 1] = {x10, x15}
															end
														end
													end
												end
											end
											fn4(Enemies5)
											fn4(Characters)
											if #x3 < 1 then
												return
											end
											fn4 = net.seed:InvokeServer()
											if fn_395() then
												if localPlayer2.Character ~= x1 then
													return
												end
											else
												return
											end
											local x16 = ipairs
											for x17, x18 in x16(x3) do
												if not (fn_1948(x18[1])) then
													return
												end
											end
											rE_RegisterAttack:FireServer()
											x16 = x3[1][1]:FindFirstChild("Head")
											if not x16 then
												return
											end
											rE_RegisterHit:FireServer(x16, x3, {})
											if v939 then
												local x19 = math.floor(Workspace:GetServerTimeNow() / 10 % 10) + 1
												v939:FireServer(("RE/RegisterHit"):gsub(".", function(p20)
													return string.char(bit32.bxor(p20:byte(), x19))
												end), bit32.bxor(Id + 909090, fn4 * 2), x16, x3)
											end
										end
										local v953 = false
										task.spawn(function()
											while v37.Generation == generation2 and task.wait(tbl97.Rate) do
												if fn_395() and v37.FastAttackTarget then
													if not v953 then
														require(ReplicatedStorage2.Util.CameraShaker).Stop()
														return
													end
													tbl97.Fast()
													return
												end
											end
											return
										end)
										local v954 = false
										local v955 = 0
										v37.Connections[#v37.Connections + 1] = RunService2.Heartbeat:Connect(function()
											if v37.Generation ~= generation2 then
												return
											elseif fn_395() then
												if v37.FastAttackTarget then
													if v954 then
														return
													elseif os.clock() < v955 then
														return
													end
												else
													return
												end
											else
												return
											end
											v954 = true
											v955 = os.clock() + 0.1
											local x1, x2 = pcall(fn_2062)
											v954 = false
											if not (x1) then
												if os.clock() - (v37.LastSeedAttackError or 0) >= 5 then
													v37.LastSeedAttackError = os.clock()
													fn_3131("Seed fast attack failed: " .. tostring(x2))
												end
											end
										end)
										task.spawn(function()
											while true do
												local x1 = v37.Generation == generation2
												if not (x1 and task.wait()) then
													break
												end
												if fn_395() then
													if not (v37.FastAttackTarget) then
														continue
													end
												else
													continue
												end
												x1 = localPlayer2.Character
												if not x1 then
													continue
												end
												local x2 = x1:FindFirstChild("HumanoidRootPart")
												if not (x2) then
													continue
												end
												local x3, x4, x5, x6 = tostring(localPlayer2.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15), next, Enemies5:GetChildren()
												x1 = false
												for x7, x8 in x4, x5, x6 do
													local x9, x10 = x8:FindFirstChild("HumanoidRootPart"), x8:FindFirstChild("Humanoid")
													if fn_1948(x8) then
														if x9 then
															if x10 then
																if x10.Health > 0 then
																	if (x9.Position - x2.Position).Magnitude <= 60 then
																		if x1 then
																		else
																			rE_RegisterAttack:FireServer()
																			x1 = true
																		end
																		rE_RegisterHit:FireServer(x9, {{x8, x9}}, nil, nil, x3)
																	end
																end
															end
														end
													end
												end
											end
										end)
										local teddyHubUI = getgenvResult.TeddyHubUI
										if teddyHubUI then
											teddyHubUI = getgenvResult.TeddyHubUI.Toggles.TeleportMirageIsland
											if teddyHubUI then
												teddyHubUI = getgenvResult.TeddyHubUI.Toggles.TeleportVolcanicIsland
												if teddyHubUI then
													teddyHubUI = getgenvResult.TeddyHubUI.Toggles.TeleportKitsuneIsland
													if teddyHubUI then
														teddyHubUI = getgenvResult.TeddyHubUI.Toggles.AutoPullLevel
														if teddyHubUI then
															teddyHubUI = getgenvResult.TeddyHubUI.Toggles.autoberryhop
															if teddyHubUI then
																teddyHubUI = getgenvResult.TeddyHubUI.Toggles.AutoRandomFruit
																if teddyHubUI then
																	teddyHubUI = getgenvResult.TeddyHubUI.Toggles.AutoBuySwordLegendary
																	if teddyHubUI then
																		teddyHubUI = getgenvResult.TeddyHubUI.Toggles.AutoBuyHakiLegendary
																		assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
																		return
																	else
																		assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
																		return
																	end
																else
																	assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
																	return
																end
															else
																assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
																return
															end
														else
															assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
															return
														end
													else
														assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
														return
													end
												else
													assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
													return
												end
											else
												assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
												return
											end
										else
											assert(teddyHubUI, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
											return
										end
									end
								else
									continue
								end
							end
						end
					end
				end
			else
				continue
			end
		end
	else
		task.wait(0.1)
		continue
	end
end
