-- Deobfuscated by 2zvh | discord.gg/syncrypt

local r3, r7_1, r5 = r7(154452432)
local r3_1, r4_1 = pcall(r7_1)
if r3_1 then
	if r4_1 then
		local r12 = getgenv()
		if r12.loader then
			warn("[Teddy Hub] Script is already running; duplicate load skipped.")
			return
		end
		local r14 = {}
		local r16 = r12.TeddyHub
		r12.loader = true
		r12.__TeddyHubLoaderToken = r14
		local r18 = function()
			if r12.__TeddyHubLoaderToken ~= r14 then
				return
			end
			r12.loader = false
			r12.__TeddyHubLoaderToken = nil
		end
		local r8, r9 = xpcall(function()
			if not game:IsLoaded() then
				game.Loaded:Wait()
			end
			local s10 = game:GetService("Players")
			while not s10.LocalPlayer do
				task.wait(0.1)
			end
			assert(r7_1(), "Source protection blocked execution")
			local s71 = getgenv()
			s71.__TeddyHubSource = nil
			local s72 = {
				GetLocation = function()
					error("devirt: arith on <open upvalues> 1 (at 253:23)")
				end,
				LoadRelease = function()
					error("devirt: arith on <open upvalues> 1 (at 253:182)")
				end,
				BuildLoader = function()
					error("devirt: arith on <open upvalues> 1 (at 253:109)")
				end,
			}
			local s73 = function(t4)
				local t4_1 = tonumber(t4)
				if t4_1 then
					if t4_1 ~= t4_1 then
						return 250
					end
					return math.max(50, math.min(600, math.floor(t4_1 + 0.5)))
				end
				return 250
			end
			local s74 = {
				cyborgrace = type(s71.cyborgrace) == "boolean",
				autosoulguitar = type(s71.autosoulguitar) == "boolean",
				autoghoulrace = type(s71.autoghoulrace) == "boolean",
				autottk = type(s71.autottk) == "boolean",
				autoyama = type(s71.autoyama) == "boolean",
				autotushita = type(s71.autotushita) == "boolean",
				autocdk = type(s71.autocdk) == "boolean",
				autohakilegendary = type(s71.autohakilegendary) == "boolean",
				AutoPullLevel = type(s71.AutoPullLevel) == "boolean",
				autofarmboss = type(s71.autofarmboss) == "boolean",
				autofarmbosshop = type(s71.autofarmbosshop) == "boolean",
				AutoBuySwordLegendary = type(s71.AutoBuySwordLegendary) == "boolean",
				AutoBuyHakiLegendary = type(s71.AutoBuyHakiLegendary) == "boolean",
				autofactoryhop = type(s71.autofactoryhop) == "boolean",
				autopirateraidhop = type(s71.autopirateraidhop) == "boolean",
				autofruithop = type(s71.autofruithop) == "boolean",
				autoberryhop = type(s71.autoberryhop) == "boolean",
				AutoRandomFruit = type(s71.AutoRandomFruit) == "boolean",
				AutoStoreFruit = type(s71.AutoStoreFruit) == "boolean",
				TeleportMirageIsland = type(s71.TeleportMirageIsland) == "boolean",
				TeleportVolcanicIsland = type(s71.TeleportVolcanicIsland) == "boolean",
				TeleportKitsuneIsland = type(s71.TeleportKitsuneIsland) == "boolean",
				selectedboss = type(s71.selectedboss) == "string",
				SelectedWeapon = type(s71.SelectedWeapon) == "string",
				TweenSpeed = type(s71.TweenSpeed) == "number",
				AutoLoadScript = type(s71.AutoLoadScript) == "boolean",
				Team = s71.Team == "Pirates" or s71.Team == "Marines",
				AutoBuso = true,
				TurnOnRaceV3 = type(s71.TurnOnRaceV3) == "boolean",
				TurnOnRaceV4 = type(s71.TurnOnRaceV4) == "boolean",
				TurnOnObservationHaki = type(s71.TurnOnObservationHaki) == "boolean",
			}
			if s71.cyborgrace == nil then
				s71.cyborgrace = false
			end
			if s71.autosoulguitar == nil then
				s71.autosoulguitar = false
			end
			if s71.autoghoulrace == nil then
				s71.autoghoulrace = false
			end
			if s71.autottk == nil then
				s71.autottk = false
			end
			if s71.autoyama == nil then
				s71.autoyama = false
			end
			if s71.autotushita == nil then
				s71.autotushita = false
			end
			if s71.autocdk == nil then
				s71.autocdk = false
			end
			if s71.autohakilegendary == nil then
				s71.autohakilegendary = false
			end
			if s71.AutoPullLevel == nil then
				s71.AutoPullLevel = false
			end
			if s71.autofarmboss == nil then
				s71.autofarmboss = false
			end
			if s71.autofarmbosshop == nil then
				s71.autofarmbosshop = false
			end
			if s71.AutoBuySwordLegendary == nil then
				s71.AutoBuySwordLegendary = false
			end
			if s71.AutoBuyHakiLegendary == nil then
				s71.AutoBuyHakiLegendary = false
			end
			if s71.autofactoryhop == nil then
				s71.autofactoryhop = false
			end
			if s71.autopirateraidhop == nil then
				s71.autopirateraidhop = false
			end
			if s71.autofruithop == nil then
				s71.autofruithop = false
			end
			if s71.autoberryhop == nil then
				s71.autoberryhop = false
			end
			if s71.AutoRandomFruit == nil then
				s71.AutoRandomFruit = false
			end
			if s71.AutoStoreFruit == nil then
				s71.AutoStoreFruit = false
			end
			if s71.TeleportMirageIsland == nil then
				s71.TeleportMirageIsland = false
			end
			if s71.TeleportVolcanicIsland == nil then
				s71.TeleportVolcanicIsland = false
			end
			if s71.TeleportKitsuneIsland == nil then
				s71.TeleportKitsuneIsland = false
			end
			if s71.selectedboss == nil then
				s71.selectedboss = "Rip Indra"
			end
			if s71.SelectedWeapon == nil then
				s71.SelectedWeapon = "Melee"
			end
			s71.TweenSpeed = s73(s71.TweenSpeed)
			if s71.AutoLoadScript == nil then
				s71.AutoLoadScript = true
			end
			s71.AutoBuso = true
			if s71.TurnOnRaceV3 == nil then
				s71.TurnOnRaceV3 = false
			end
			if s71.TurnOnRaceV4 == nil then
				s71.TurnOnRaceV4 = false
			end
			if s71.TurnOnObservationHaki == nil then
				s71.TurnOnObservationHaki = false
			end
			local s2 = s71.TeddyHub
			if s2 then
				if type(s2.Shutdown) ~= "function" then
					if type(s2.Stop) == "function" then
						s2.Stop()
					end
				else
					s2.Shutdown()
				end
			end
			local s37 = game:GetService("Players")
			local s38 = game:GetService("ReplicatedStorage")
			local s11 = game:GetService("CollectionService")
			local s12 = game:GetService("TweenService")
			local s13 = game:GetService("RunService")
			local s14 = game:GetService("HttpService")
			while true do
				task.wait()
				if not (game:IsLoaded() and s37.LocalPlayer) then
					continue
				end
				if not s37.LocalPlayer:FindFirstChild("PlayerGui") then
					continue
				end
				if not s37.LocalPlayer:FindFirstChild("DataLoaded") then
					continue
				end
				if not s37.LocalPlayer.PlayerGui:FindFirstChild("Main") and not s37.LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") and not s37.LocalPlayer.PlayerGui:FindFirstChild("TeamSelection") then
					continue
				end
				break
			end
			local s75 = s37.LocalPlayer
			if not s74.Team then
				local s2_5, s3_1 = pcall(function()
					local t2 = s71.isfile or isfile
					local t5 = s71.readfile or readfile
					local t7 = "TeddyHubHopBoss/ConfigMain/" .. s75.Name .. ".json"
					if type(t2) ~= "function" or type(t5) ~= "function" or not t2(t7) then
						return
					end
					return s14:JSONDecode(t5(t7))
				end)
				s2_5 = s2_5 and type(s3_1) == "table" and type(s3_1.Setting) == "table" and s3_1.Setting.Team
				if s2_5 ~= "Pirates" and s2_5 ~= "Marines" or not s2_5 then
					s2_5 = "Marines"
				end
				s71.Team = s2_5
			end
			local s2_6 = s38:WaitForChild("Util", 120)
			s2_6 = s2_6 and s2_6:WaitForChild("SeatUtil", 120)
			assert(s2_6 and s2_6:IsA("ModuleScript"), "ReplicatedStorage.Util.SeatUtil is unavailable")
			local s76 = require(s2_6)
			assert(type(s76.isSeated) == "function", "SeatUtil.isSeated is unavailable")
			assert(type(s76.unseat) == "function", "SeatUtil.unseat is unavailable")
			local s77 = {}
			local s3_2
			if s71.Team ~= "Pirates" then
				s3_2 = "Marines"
			else
				s3_2 = "Pirates"
			end
			s77.Team = s3_2
			s77.ChestLimit = 50
			s77.MinLawFragments = 1000
			s77.MinCyborgFragments = 2500
			s77.MinSoulGuitarFragments = 5000
			s77.MinSoulGuitarLevel = 2300
			s77.GhoulEctoplasmTarget = 100
			s77.TweenSpeed = s71.TweenSpeed
			s77.OrderOffset = Vector3.new(7, 18, 0)
			s77.ActionDelay = 0.35
			local s78 = { NPC = CFrame.new(918.615234, 122.202454, 33454.3789), RewardGrace = 5 }
			local s79 = {
				Swords = { "Shizu", "Saishi", "Oroshi" },
				BonesMobs = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" },
				Aliases = {
					Shizu = "Shizu",
					Shisui = "Shizu",
					Saishi = "Saishi",
					Saddi = "Saishi",
					Oroshi = "Oroshi",
					Wando = "Oroshi",
				},
				SwordPrice = 2000000,
				CraftPrice = 2000000,
				RequiredMastery = 300,
				Epoch = 0,
				Status = "Idle",
				ItemNames = {},
			}
			local s80 = {
				Names = { "Pure Red", "Winter Sky", "Snow White" },
				Price = 7500,
				Epoch = 0,
				Status = "Idle",
				Target = s71.__TeddyHubHakiTarget,
				BerryIgnored = setmetatable({}, { __mode = "k" }),
			}
			local s81 = { Labels = {}, Servers = {}, Choices = {}, Input = "", Started = os.clock() }
			local s82 = {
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
			local s83 = {
				Epoch = 0,
				Status = "Idle",
				Calls = {},
				Tree = CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375),
				Temple = CFrame.new(28282.5703125, 14896.8505859375, 105.10427093505859),
				Tiki = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375),
				LeverClosedZ = 75.469101,
			}
			local s84 = {
				States = {
					Factory = {
						Flag = "autofactoryhop",
						Title = "Auto Factory [Hop]",
						Sea = 2,
						Slug = "factory",
						Epoch = 0,
					},
					Pirate = {
						Flag = "autopirateraidhop",
						Title = "Auto Pirate Raid [Hop]",
						Sea = 3,
						Slug = "castleraid",
						Epoch = 0,
					},
					Fruit = {
						Flag = "autofruithop",
						Title = "Auto Fruit [Hop]",
						Slug = "fruit",
						Epoch = 0,
						Hint = s71.__TeddyHubFruitHint,
					},
					Berry = { Flag = "autoberryhop", Title = "Auto Berry [Hop]", Slug = "berry", Epoch = 0 },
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
				Castle = CFrame.new(-5581.2353515625, 313.76556396484375, -3064.094970703125),
				Factory = CFrame.new(448, 199, -441),
				StoreRetry = setmetatable({}, { __mode = "k" }),
				FruitIgnored = setmetatable({}, { __mode = "k" }),
				BerryIgnored = setmetatable({}, { __mode = "k" }),
			}
			local s85 = {
				States = {
					Yama = { Flag = "autoyama", Status = "Idle", Epoch = 0 },
					Tushita = {
						Flag = "autotushita",
						Status = "Idle",
						Epoch = 0,
						HydraReady = s71.__TeddyHubTushitaHydraReady == true,
					},
					CDK = {
						Flag = "autocdk",
						InventoryKey = "Cursed Dual Katana",
						Status = "Idle",
						Epoch = 0,
						Training = s71.__TeddyHubCDKTraining,
					},
				},
				Elites = { "Deandre", "Urban", "Diablo" },
				HydraGate = CFrame.new(5713.53759765625, 38.38311767578125, 255.20170593261719),
				YamaRoom = CFrame.new(5251.900390625, 17.18115234375, 453.6025390625),
				LongmaRoom = CFrame.new(-10156.22265625, 337.77801513671875, -9445.865234375),
				PartCache = {},
				CDK = {
					Swords = { "Tushita", "Yama" },
					RequiredMastery = 350,
					Manor = CFrame.new(-12133.0283203125, 576.90301513671875, -6707.39892578125),
					Room = CFrame.new(-12396.498046875, 603.3455810546875, -6502.42529296875),
					BossRoom = CFrame.new(-12341.66796875, 603.3455810546875, -6550.6064453125),
					Castle = CFrame.new(-5543.5327148438, 313.80062866211, -2964.2585449219),
					PainSpawn = CFrame.new(-2138.746826171875, 69.983047485351562, -12322.69140625),
					QueenSpawn = CFrame.new(-821, 66, -10965),
					Summoner = CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125),
					BoatSpawns = {
						Vector3.new(-369.507, 6.73, 5190.749),
						Vector3.new(-9530.968, 7.219, -8375.256),
						Vector3.new(-6126.134, 16.508, -2251.773),
						Vector3.new(3234.833, 9.432, 1602.182),
						Vector3.new(-9549.828, 21.105, 4685.521),
						Vector3.new(-963.313, 7.768, -10813.18),
						Vector3.new(-1933.908, 8.049, -11475.199),
						Vector3.new(2222.733, 5.336, -6261.203),
					},
				},
				Torches = {
					CFrame.new(-10752.7861328125, 413.98294067382812, -9367.361328125),
					CFrame.new(-11671.5146484375, 334.04891967773438, -9474.318359375),
					CFrame.new(-12131.79296875, 520.36773681640625, -10655.0419921875),
					CFrame.new(-13335.0869140625, 485.46932983398438, -6985.51953125),
					CFrame.new(-13488.1171875, 335.75997924804688, -7923.94970703125),
				},
			}
			local s86 = {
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
					["Rip Indra"] = { Sea = 3, Slug = "ripindra", Names = { "rip_indra True Form", "rip_indra", "Rip Indra" } },
					["Dough King"] = { Sea = 3, Slug = "doughking", Names = { "Dough King" }, Mirror = true },
					["Tyrant of the Skies"] = { Sea = 3, Slug = "tyrant", Names = { "Tyrant of the Skies" } },
					Darkbeard = { Sea = 2, Slug = "darkbeard", Names = { "Darkbeard" } },
					["Cursed Captain"] = { Sea = 2, Slug = "cursedcaptain", Names = { "Cursed Captain" } },
					["Cake Prince"] = { Sea = 3, Slug = "cakeprince", Names = { "Cake Prince" }, Mirror = true },
					["Soul Reaper"] = { Sea = 3, Slug = "soulreaper", Names = { "Soul Reaper" } },
					["Cake Queen"] = { Sea = 3, Slug = "cakequeen", Names = { "Cake Queen" } },
					["Raid Castle"] = {
						Sea = 3,
						Slug = "castleraid",
						Names = { "Raid Castle", "Castle Raid", "Pirate Raid", "Pirate / Castle Raid" },
						CastleRaid = true,
					},
				},
				ApiBase = "https://raw.banana-hub.xyz/api/data/recent?name=",
				ApiNames = {
					fullmoon = { "FullMoon" },
					["4hours"] = { "Near4Hours" },
					mirage = { "Mirage" },
					doughking = { "Dough King" },
					cakeprince = { "Cake Prince" },
					darkbeard = { "Darkbeard" },
					cakequeen = { "Cake Queen" },
					cursedcaptain = { "Cursed Captain" },
					ripindra = { "Rip Indra" },
					tyrant = { "Tyrant of the Skies" },
					oroshi = { "Oroshi" },
					saishi = { "Saishi" },
					shizu = { "Shizu" },
					soulreaper = { "Soul Reaper" },
					castleraid = { "Raid Castle" },
					sword = { "Oroshi", "Saishi", "Shizu" },
					haki = { "Pure Red", "Snow White", "Winter Sky" },
				},
				UnsupportedApiMessage = "Not supported yet. Please wait.",
				MaxAgeSeconds = 120,
				MissingGrace = 8,
				RetrySeconds = 3,
				TeleportTimeout = 25,
				VisitedSeconds = 600,
			}
			if not s86.Definitions[s71.selectedboss] then
				s71.selectedboss = s86.List[1]
			end
			s86.IsJobId = function(t37)
				if type(t37) ~= "string" then
					return false
				end
				if #t37 ~= 36 then
					return false
				end
				local t33, t34, t35, t36, t37_1 = t37:match("^(%x+)%-(%x+)%-(%x+)%-(%x+)%-(%x+)$")
				local t1 = t33 ~= nil
				if t1 then
					t1 = #t33 == 8
					if t1 then
						t1 = #t34 == 4
						if t1 then
							t1 = #t35 == 4
							if t1 then
								t1 = #t36 == 4
								if t1 then
									return #t37_1 == 12
								end
							end
						end
					end
				end
				return t1
			end
			s86.ReadJobId = function(t13)
				if s86.IsJobId(t13) and t13 then
					return t13
				end
				return nil
			end
			s86.IsFreshServer = function(t9)
				if type(t9) ~= "table" then
					return false
				end
				if type(t9.CreatedAtMillis) ~= "number" then
					return false
				end
				local t2 = DateTime.now().UnixTimestampMillis - t9.CreatedAtMillis
				local t5 = t2 >= 0
				if t5 then
					return t2 < s86.MaxAgeSeconds * 1000
				end
				return t5
			end
			s86.NormalizeServer = function()
				error("devirt: arith on <open upvalues> 1 (at 253:7)")
			end
			local s88 = {
				[85211729168715] = 1,
				[2753915549] = 1,
				[4442272183] = 2,
				[79091703265657] = 2,
				[7449423635] = 3,
				[100117331123089] = 3,
			}
			local s89 = s71.__TeddyHubState or {}
			s71.__TeddyHubState = s89
			s89.JobId = s89.JobId or game.JobId
			s89.ChestCount = s89.ChestCount or 0
			s89.SeenChests = s89.SeenChests or {}
			if s89.ChestCounterVersion ~= "server-confirm-v1" then
				s89.ChestCounterVersion = "server-confirm-v1"
				s89.ChestCount = 0
				s89.SeenChests = {}
				s89.LastChestCollected = nil
			end
			s89.ChestRetryAt = setmetatable({}, { __mode = "k" })
			s89.NextAction = 0
			s89.LastNotice = s89.LastNotice or {}
			s89.LastRemote = s89.LastRemote or {}
			s89.LastRemote.FistCheck = nil
			s89.Busy = false
			s89.Enabled = false
			s89.HopPending = false
			s89.FistSubmitted = false
			s89.FistSubmissionJob = nil
			s89.LastRaceCheck = -math.huge
			s89.LastRaceCheckOk = false
			s89.CoreBrainSubmissionAwaiting = false
			s89.CoreBrainSubmissionUntil = nil
			s89.LawSummon = nil
			s89.LawRewardUntil = nil
			s89.Generation = (s89.Generation or 0) + 1
			local s90 = s89.Generation
			s89.Worker = false
			s89.FastAttackWorker = false
			s89.FastAttackTarget = nil
			s89.FastAttackTargets = nil
			s89.ActiveWorkflow = nil
			s89.Connections = {}
			s89.BossSelection = nil
			s89.BossRequest = nil
			s89.BossHopDelaySince = nil
			s89.BossStatus = "Idle"
			s89.GhoulStatus = "Idle"
			s89.GhoulPhase = "Idle"
			s89.GhoulExchangeAwaiting = nil
			s89.GhoulTarget = nil
			s89.GhoulRewardUntil = nil
			s89.GhoulCount = nil
			s89.GhoulUnlocked = nil
			s89.GhoulChangeAttempted = false
			s89.TTKCompleted = false
			s89.TTKWeapon = nil
			s89.LastRemote.GhoulCheck = nil
			s89.LastRemote.GhoulExchange = nil
			local s3_9
			if type(s71.__TeddyHubBossVisited) ~= "table" then
				if type(s89.BossVisited) ~= "table" then
					s3_9 = {}
				else
					s3_9 = s89.BossVisited or {}
				end
			else
				s3_9 = s71.__TeddyHubBossVisited
				if not s3_9 then
					if type(s89.BossVisited) ~= "table" then
						s3_9 = {}
					else
						s3_9 = s89.BossVisited or {}
					end
				end
			end
			s89.BossVisited = s3_9
			s71.__TeddyHubBossVisited = nil
			s89.BossCycle = nil
			s71.__TeddyHubBossCycle = nil
			if s89.JobId ~= game.JobId then
				s89.JobId = game.JobId
				s89.ChestCount = 0
				s89.SeenChests = {}
				s89.HopPending = false
				s89.FistSubmitted = false
				s89.Enabled = false
				s89.Worker = false
				s89.CurrentChest = nil
				s89.CurrentChestSince = nil
			end
			local s91 = function(t2)
				warn("[Teddy Hub] " .. tostring(t2))
			end
			local s92 = function(t14, t15, t16)
				t15 = t15 or s89.ActiveWorkflow or "Controller"
				if not t16 then
					if t15 ~= "Ghoul" then
						t16 = s89.Stage or "Unknown"
					else
						t16 = s89.GhoulPhase or s89.Stage or "Unknown"
					end
				end
				local t1 = os.clock()
				local t2 = s89.LastControllerError
				local t4 = tostring(t14)
				s89.LastControllerError = { Workflow = t15, Phase = t16, Traceback = t4, Time = t1 }
				if t2 and t2.Traceback == t4 and t2.Phase == t16 and not (t1 - (s89.LastControllerErrorPrint or -math.huge) >= 5) then
					return
				end
				s89.LastControllerErrorPrint = t1
				print("[Teddy Hub][ERROR][" .. t15 .. "][" .. t16 .. "]\n" .. t4)
			end
			local s93 = function( k1 )local  k2 , k3 = s89 .Generation== s90  and  s89 .Enabled and  s89 .ActiveWorkflow== k1 ;if  k2  then local  k4 = k1 =="Cyborg"and  s71 .cyborgrace==true or  k1 =="SoulGuitar"and  s71 .autosoulguitar==true;local  k5 = k4  or  k1 =="Ghoul"and  s71 .autoghoulrace==true; k4 = k5  or  k1 =="TTK"and  s71 .autottk==true and not  s89 .TTKCompleted; k5 = k4  or  k1 =="Haki"and  s71 .autohakilegendary==true and not  s80 .Completed; k4 = k5  or  k1 =="PullLever"and  s71 .AutoPullLevel==true and not  s83 .Completed; k5 = k4  or  s84 .States[ k1 ]and  s71 [ s84 .States[ k1 ].Flag]==true; k4 = k5  or  s85 .States[ k1 ]and  s71 [ s85 .States[ k1 ].Flag]==true and not  s85 .States[ k1 ].Completed; k3 = k4  or  k1 =="Boss"and  s71 .autofarmboss==true and  s89 .BossSelection== s71 .selectedboss;else  k3 = k2 ;end;return  k3 ;end
			local s94 = function()local  k1 = s93 ("Cyborg")or  s93 ("SoulGuitar")or  s93 ("Boss")or  s93 ("Ghoul")or  s93 ("TTK")or  s93 ("Yama")or  s93 ("Tushita")or  s93 ("CDK")or  s93 ("Haki")or  s93 ("Factory")or  s93 ("Pirate")or  s93 ("Fruit")or  s93 ("Berry")or  s93 ("Mirage")or  s93 ("Volcanic")or  s93 ("Kitsune")or  s93 ("PullLever");return  k1 ;end
			local s95 = function(t37, t38, t39, t40, t41, t42, t43, t44, t45, t46)
				if s71.AutoPullLevel ~= true or s83.Completed then
					for _, t2 in ipairs({ "Mirage", "Volcanic", "Kitsune" }) do
						if s71[s84.States[t2].Flag] ~= true or not s84.FindIsland(t2) then
							continue
						end
						return t2
					end
					if t44 and not s85.States.Tushita.Completed then
						return "Tushita"
					end
					if t43 and not s85.States.Yama.Completed then
						return "Yama"
					end
					if t45 and not s85.States.CDK.Completed then
						return "CDK"
					end
					if t42 and not s89.TTKCompleted then
						return "TTK"
					end
					if t40 then
						return "Boss"
					end
					if t41 then
						return "Ghoul"
					end
					if t46 and not s80.Completed then
						return "Haki"
					end
					if t37 and not t39 then
						return "Cyborg"
					end
					if t38 then
						return "SoulGuitar"
					end
					for _, t5 in ipairs({ "Factory", "Pirate", "Fruit", "Berry" }) do
						if s71[s84.States[t5].Flag] ~= true then
							continue
						end
						return t5
					end
					for _, t8 in ipairs({ "Mirage", "Volcanic", "Kitsune" }) do
						if s71[s84.States[t8].Flag] ~= true then
							continue
						end
						return t8
					end
					return nil
				end
				return "PullLever"
			end
			local s96 = function(t2, t3)
				if s89.Stage ~= t2 then
					if not t3 then
						s89.FastAttackTarget = nil
						s89.FastAttackTargets = nil
						s89.ZombieBatch = nil
					end
					s89.Stage = t2
					s91("Stage: " .. t2)
				end
			end
			local s70 = function(t36, t37, t38)
				local t1 = os.clock()
				if t37 then
					if s89.LastNotice[t37] then
						local t2 = t1 - s89.LastNotice[t37]
						if t38 then
							if t2 < t38 then
								return
							end
						elseif t2 < 5 then
							return
						end
					end
					s89.LastNotice[t37] = t1
				end
				local t37_1 = s38:FindFirstChild("Notification")
				if t37_1 then
					local t1_1, t2_1 = pcall(function()
						require(t37_1).new("<Color=Red>Teddy Hub: " .. t36 .. "<Color=/>"):Display()
					end)
					if t1_1 then
						return
					end
					s91("Notification unavailable: " .. tostring(t2_1))
				end
				s91(t36)
			end
			local s97 = function()
				local t8 = s38:FindFirstChild("Remotes")
				t8 = t8 and t8:FindFirstChild("CommF_")
				assert(t8 and t8:IsA("RemoteFunction"), "ReplicatedStorage.Remotes.CommF_ is unavailable")
				return t8
			end
			local s98 = function(...)
				local state = 1
				local t1, t2, t3, t4
				while true do
					if state < 24 then
						if state < 12 then
							if state == 1 then
								t1 = { ... }
								t2 = t1[1]
								t3 = t2 == "Buso"
								if t3 then
									state = 34
								else
									state = 2
								end
							elseif state == 2 then
								t3 = t2 == "SetTeam"
								if t3 then
									state = 34
								else
									state = 3
								end
							elseif state == 3 then
								t3 = t2 == "TravelDressrosa"
								if t3 then
									state = 34
								else
									state = 4
								end
							elseif state == 4 then
								t3 = t2 == "TravelZou"
								if t3 then
									state = 34
								else
									state = 5
								end
							elseif state == 5 then
								t3 = t2 == "requestEntrance"
								if t3 then
									state = 34
								else
									state = 6
								end
							elseif state == 6 then
								t3 = t2 == "BlackbeardReward"
								if t3 then
									state = 34
								else
									state = 7
								end
							elseif state == 7 then
								t3 = t2 == "gravestoneEvent"
								if t3 then
									state = 34
								else
									state = 8
								end
							elseif state == 8 then
								if t2 ~= "CyborgTrainer" then
									state = 10
								else
									state = 9
								end
							elseif state == 9 then
								t3 = t1[2] == "Buy"
								if t3 then
									state = 34
								else
									state = 10
								end
							elseif state == 10 then
								t3 = t2 == "LoadItem"
								if t3 then
									state = 34
								else
									state = 11
								end
							elseif state == 11 then
								t3 = t2 == "StartQuest"
								if t3 then
									state = 34
								else
									state = 12
								end
							end
						elseif state == 12 then
							t3 = t2 == "AbandonQuest"
							if t3 then
								state = 34
							else
								state = 13
							end
						elseif state == 13 then
							if t2 ~= "LegendarySwordDealer" then
								state = 15
							else
								state = 14
							end
						elseif state == 14 then
							t3 = t1[2] == "2"
							if t3 then
								state = 34
							else
								state = 15
							end
						elseif state == 15 then
							if t2 ~= "MysteriousMan" then
								state = 17
							else
								state = 16
							end
						elseif state == 16 then
							t3 = t1[2] == "2"
							if t3 then
								state = 34
							else
								state = 17
							end
						elseif state == 17 then
							if t2 ~= "ColorsDealer" then
								state = 19
							else
								state = 18
							end
						elseif state == 18 then
							t3 = t1[2] == "2"
							if t3 then
								state = 34
							else
								state = 19
							end
						elseif state == 19 then
							if t2 ~= "EliteHunter" then
								state = 21
							else
								state = 20
							end
						elseif state == 20 then
							t3 = t1[2] ~= "Progress"
							if t3 then
								state = 34
							else
								state = 21
							end
						elseif state == 21 then
							if t2 ~= "TushitaProgress" then
								state = 23
							else
								state = 22
							end
						elseif state == 22 then
							t3 = t1[2] == "Torch"
							if t3 then
								state = 34
							else
								state = 23
							end
						elseif state == 23 then
							if t2 ~= "CDKQuest" then
								state = 25
							else
								state = 24
							end
						end
					elseif state < 36 then
						if state == 24 then
							t3 = t1[2] ~= "Progress"
							if t3 then
								state = 34
							else
								state = 25
							end
						elseif state == 25 then
							if t2 ~= "Bones" then
								state = 27
							else
								state = 26
							end
						elseif state == 26 then
							t3 = t1[2] == "Buy"
							if t3 then
								state = 34
							else
								state = 27
							end
						elseif state == 27 then
							if t2 ~= "soulGuitarBuy" then
								state = 29
							else
								state = 28
							end
						elseif state == 28 then
							t3 = t1[2] ~= true
							if t3 then
								state = 34
							else
								state = 29
							end
						elseif state == 29 then
							if t2 ~= "GuitarPuzzleProgress" then
								state = 31
							else
								state = 30
							end
						elseif state == 30 then
							t3 = t1[2] ~= "Check"
							if t3 then
								state = 34
							else
								state = 31
							end
						elseif state == 31 then
							t3 = t2 == "Ectoplasm"
							if t3 then
								state = 32
							else
								state = 34
							end
						elseif state == 32 then
							t3 = t1[2] == "Buy"
							if t3 then
								state = 34
							else
								state = 33
							end
						elseif state == 33 then
							t3 = t1[2] == "Change"
							state = 34
						elseif state == 34 then
							t4 = s89.Generation == s90
							if t4 then
								state = 35
							else
								state = 41
							end
						elseif state == 35 then
							local t5 = s89.HopPending
							t4 = not t5
							if t5 then
								state = 41
							else
								state = 36
							end
						end
					elseif state == 36 then
						t4 = t1[2] == "2"
						if t4 then
							state = 37
						else
							state = 41
						end
					elseif state == 37 then
						if t2 ~= "LegendarySwordDealer" then
							state = 39
						else
							state = 38
						end
					elseif state == 38 then
						t4 = s71.AutoBuySwordLegendary == true
						if t4 then
							state = 41
						else
							state = 39
						end
					elseif state == 39 then
						t4 = t2 == "ColorsDealer"
						if t4 then
							state = 40
						else
							state = 41
						end
					elseif state == 40 then
						t4 = s71.AutoBuyHakiLegendary == true
						if t3 then
							state = 42
						else
							state = 47
						end
					elseif state == 41 then
						if t3 then
							state = 42
						else
							state = 47
						end
					elseif state == 42 then
						if s94() or t4 then
							state = 47
						else
							state = 43
						end
					elseif state == 43 then
						if t2 ~= "Buso" then
							state = 46
						else
							state = 44
						end
					elseif state == 44 then
						if s71.AutoBuso ~= true then
							state = 45
						else
							state = 47
						end
					else
						if state == 45 then
							return nil
						end
						if state == 46 then
							return nil
						end
						if state == 47 then
							return s97():InvokeServer(...)
						end
					end
				end
			end
			local s99 = function(t24)
				local t3 = s75.Character
				local t25 = s75:FindFirstChild("Backpack")
				local t3_1
				if t3 then
					t3_1 = t3:FindFirstChild(t24) ~= nil
					if not t3_1 then
						if t25 then
							t3_1 = t25:FindFirstChild(t24) ~= nil
							if t3_1 then
								return t3_1
							end
						end
						return false
					end
				else
					if t25 then
						t3_1 = t25:FindFirstChild(t24) ~= nil
						if t3_1 then
							return t3_1
						end
					end
					return false
				end
				return t3_1
			end
			local s100 = luraph_runtime1(2335959520, table.pack(r75), 3670978543)
			local s101 = function()
				local t5 = s75:FindFirstChild("Data")
				t5 = t5 and t5:FindFirstChild("Race")
				if t5 ~= nil and t5.Value == "Cyborg" then
					s89.LastRaceCheck = os.clock()
					s89.LastRaceCheckOk = true
					s89.LastRaceCheckError = nil
					s89.LastRaceOwned = true
					s89.LastCoreBrainSubmitted = s89.LastCoreBrainSubmitted or false
					return true, s89.LastCoreBrainSubmitted
				end
				if os.clock() - (s89.LastRaceCheck or -math.huge) < 2 then
					if s89.LastRaceCheckOk then
						return s89.LastRaceOwned, s89.LastCoreBrainSubmitted
					end
					error(s89.LastRaceCheckError or "CyborgTrainer Check failed")
				end
				s89.LastRaceCheck = os.clock()
				s89.LastRaceCheckOk = false
				local t2_2, t3_1 = pcall(s98, "CyborgTrainer", "Check")
				if not t2_2 then
					s89.LastRaceCheckError = tostring(t3_1)
					error("CyborgTrainer Check failed: " .. tostring(t3_1))
				end
				s89.LastRaceCheckOk = true
				s89.LastRaceCheckError = nil
				s89.LastRaceValue = t3_1
				s89.LastRaceOwned = t3_1 == 2
				s89.LastCoreBrainSubmitted = t3_1 == true or t3_1 == 1
				return s89.LastRaceOwned, s89.LastCoreBrainSubmitted
			end
			local s102 = function()
				if not (os.clock() - (s89.LastRemote.BuyRace or 0) < 5) then
					s89.LastRemote.BuyRace = os.clock()
					local t4_1, t5_1 = pcall(s98, "CyborgTrainer", "Buy")
					s89.LastRaceCheck = -math.huge
					s89.LastRaceCheckOk = false
					if not t4_1 then
						error("CyborgTrainer Buy failed: " .. tostring(t5_1))
					end
					s91("CyborgTrainer Buy response: " .. tostring(t5_1))
					return true
				end
				return false
			end
			local s103 = function()
				if s89.Generation ~= s90 then
					return false
				end
				local t2 = s75:FindFirstChild("PlayerGui")
				if game:IsLoaded() then
					if s37.LocalPlayer ~= s75 then
						return false
					end
					if t2 then
						if s75:FindFirstChild("DataLoaded") then
							if t2:FindFirstChild("Main") or t2:FindFirstChild("Main (minimal)") or t2:FindFirstChild("TeamSelection") then
								local t2_1 = s77
								local t4
								if s71.Team ~= "Pirates" then
									t4 = "Marines"
								else
									t4 = "Pirates"
								end
								t2_1.Team = t4
								if s75.Team and s75.Team.Name == s77.Team then
									return true
								end
								local t4_1 = s38:FindFirstChild("Remotes")
								local t12 = t4_1 and t4_1:FindFirstChild("CommF_")
								if not t12 or not t12:IsA("RemoteFunction") then
									return false
								end
								local t6 = os.clock()
								if s89.LastRemote.Team and t6 - s89.LastRemote.Team < 3 then
									return false
								end
								s89.LastRemote.Team = t6
								local t2_2, t3 = pcall(function()
									return t12:InvokeServer("SetTeam", s77.Team)
								end)
								if s89.Generation ~= s90 then
									return false
								end
								if not t2_2 and (not s89.LastTeamError or t6 - s89.LastTeamError >= 5) then
									s89.LastTeamError = t6
									s91("Team join failed: " .. tostring(t3))
								end
								local t2_3 = s75.Team ~= nil
								if t2_3 then
									return s75.Team.Name == s77.Team
								end
								return t2_3
							end
							return false
						end
						return false
					end
					return false
				end
				return false
			end
			local s104 = function()
				if s88[game.PlaceId] then
					return s88[game.PlaceId]
				end
				if type(s71.CheckPlaceId) == "number" then
					s88[s71.CheckPlaceId] = 1
				end
				if type(s71.CheckPlaceId2) == "number" then
					s88[s71.CheckPlaceId2] = 2
				end
				if type(s71.CheckPlaceId3) == "number" then
					s88[s71.CheckPlaceId3] = 3
				end
				return s88[game.PlaceId]
			end
			local s105
			local s106 = function()
				local t6 = s104()
				if t6 ~= 2 then
					if t6 ~= 1 and t6 ~= 3 then
						s96("unsupported place")
						s70("Unsupported PlaceId " .. tostring(game.PlaceId) .. "; cannot determine sea.", "place", 15)
						return false
					end
					s96("travel to Sea 2")
					if not (os.clock() - (s89.LastRemote.Travel or 0) >= 10) then
						return false
					end
					s89.LastRemote.Travel = os.clock()
					s105()
					s98("TravelDressrosa")
					return false
				end
				return true
			end
			local s107 = function()
				if s104() ~= 3 then
					if s104() then
						s96("travel to Sea 3")
						if not (os.clock() - (s89.LastRemote.Travel or 0) >= 10) then
							return false
						end
						s89.LastRemote.Travel = os.clock()
						s105()
						s98("TravelZou")
						return false
					end
					s70("Cannot determine sea for this PlaceId.", "place", 5)
					return false
				end
				return true
			end
			local s18 = function()local  k1 = s75 .Character;return  k1  and( k1 :FindFirstChild("HumanoidRootPart"));end
			local s108 = function( k1 )local  k2 =Vector3.new( k1 .LookVector.X,0, k1 .LookVector.Z); k2 =if  k2 .Magnitude<0.001 then Vector3.new(0,0,-1)else  k2 ;return CFrame.lookAt( k1 .Position, k1 .Position+ k2 ,(Vector3.new(0.0,1.0,0.0)));end
			local s109 = function()local  k1 = s89 .UprightHold; s89 .UprightHold=nil;if not( k1 )then return;end;if  k1 .Connection then  k1 .Connection:Disconnect();end;if  k1 .Humanoid.Parent then  k1 .Humanoid.AutoRotate= k1 .AutoRotate;end; k1 .Alignment:Destroy(); k1 .Attachment:Destroy();end
			local s110 = function( k1 )if  s89 .UprightHold then if  s89 .UprightHold.Root== k1  then return;end;end; s109 ();local  k2 = s75 .Character;local  k3 = k2  and( k2 :FindFirstChildOfClass("Humanoid"));if not  k3  then return;end; k2 =Instance.new("Attachment"); k2 .Name="TeddyHubUprightAttachment"; k2 .Parent= k1 ;local  k4 =Instance.new("AlignOrientation"); k4 .Name="TeddyHubUpright"; k4 .Mode=Enum.OrientationAlignmentMode.OneAttachment; k4 .Attachment0= k2 ; k4 .MaxTorque=10000000; k4 .MaxAngularVelocity=30; k4 .Responsiveness=40; k4 .RigidityEnabled=false; k1 .CFrame= s108 ( k1 .CFrame); k1 .AssemblyAngularVelocity=Vector3.new(0.0,0.0,0.0); k4 .CFrame= k1 .CFrame; k4 .Parent= k1 ;local  k5 ={Root= k1 ,Humanoid= k3 }; k5 .AutoRotate= k3 .AutoRotate; k5 .Alignment= k4 ; k5 .Attachment= k2 ; s89 .UprightHold= k5 ; k3 .AutoRotate=false; k5 .Connection= s13 .Stepped:Connect(function()if  s89 .UprightHold~= k5  then return;end;if  s94 ()then if  s18 ()~= k1  then  s109 ();return;elseif  k3 .Health<=0 then  s109 ();return;end;else  s109 ();return;end; k4 .CFrame= s108 ( k1 .CFrame); k1 .AssemblyAngularVelocity=Vector3.new(0.0,0.0,0.0);end);end
			local s111 = function( k1 )local  k2 = s18 ();local  k3 = s89 .FloatRoot and(if  k1  then  s89 .FloatRoot~= k2  else not  k1 );if  k3  then local  k4 = s89 .FloatRoot:FindFirstChild("TeddyHubFloat");if  k4  then  k4 :Destroy();end; s89 .FloatRoot=nil;end;if not( k1 )then  s109 ();end;if not( k2 )then  s109 ();return;end; k3 = k2 :FindFirstChild("TeddyHubFloat");if  k1  then  s110 ( k2 ); s89 .FloatRoot= k2 ;if not  k3  then  k3 =Instance.new("BodyVelocity"); k3 .Name="TeddyHubFloat"; k3 .Velocity=Vector3.new(0.0,0.0,0.0); k3 .MaxForce=Vector3.new(100000,100000,100000); k3 .P=10000; k3 .Parent= k2 ;end;elseif  k3  then  k3 :Destroy();end;end
			local s112 = luraph_runtime2(3300500574, 3731951055, table.pack(r89, r13, r75))
			local s113 = function( k1 )local  k2 = s73 ( k1 ); s71 .TweenSpeed= k2 ;if  s77 .TweenSpeed~= k2  then  s77 .TweenSpeed= k2 ; s89 .TravelSpeed={Cap= k2 ,NextRaise=0};if  s89 .Tween then if  s89 .Tween.Kind=="SafeInstantTP"then  s89 .Tween.Speed= k2 ;end;end;end;return  k2 ;end
			local s114 = function()if  s89 .Tween then  s89 .Tween:Cancel(); s89 .Tween=nil;end; s89 .TweenGoal=nil;end
			local s115 = function( k1 , k2 , k3 , k4 )local  k5 = s75 .Character;local  k6 = k5  and( k5 :FindFirstChildOfClass("Humanoid"));if not  k6  or  k6 .Health<=0 then return;elseif  k1 .Parent~= k5  then return;end; k3 , k4 =math.max(tonumber( k3 )or 350,1),tonumber( k4 )or 2.5;local  k7 = s89 .Tween;if  k7  then if  k7 .Kind=="SafeInstantTP"then if  k7 .Root== k1  then if  k7 .Owner== s89 .ActiveWorkflow then if  k7 .Generation== s90  then  k7 .Goal= k2 ; k7 .Speed= k3 ; k7 .Radius= k4 ; k7 .Position= k1 .Position; k7 .BestDistance=1/0; k7 .LastProgressAt=os.clock(); k7 .Tracking=true; k7 .LastWritten=nil; k7 .LastDistance=nil; s89 .TweenGoal= k2 ;return  k7 ;end;end;end;end;end; s114 (); s89 .TravelSpeed= s89 .TravelSpeed or{Cap=1000,NextRaise=0};local  k8 ={Kind="SafeInstantTP",Root= k1 }; k8 .Owner= s89 .ActiveWorkflow; k8 .Generation= s90 ; k8 .Goal= k2 ; k8 .Speed= k3 ; k8 .Radius= k4 ; k8 .Position= k1 .Position; k8 .BestDistance=1/0; k8 .LastProgressAt=os.clock(); k8 .Tracking=true; k8 .PlaybackState=Enum.PlaybackState.Playing; k8 .Cancel=function( k9 ) k9 .PlaybackState=Enum.PlaybackState.Cancelled;if  k9 .Connection then  k9 .Connection:Disconnect(); k9 .Connection=nil;end;if  s89 .Tween== k9  then  s89 .Tween=nil; s89 .TweenGoal=nil;end;end; s89 .Tween= k8 ; s89 .TweenGoal= k2 ; k8 .Connection= s13 .Heartbeat:Connect(function( k10 )if  s89 .Tween~= k8  then  k8 :Cancel();return;end;if  s89 .Generation~= s90  or not  s94 ()or  s89 .ActiveWorkflow~= k8 .Owner or  s75 .Character~= k5  or  s18 ()~= k1  or  k1 .Parent~= k5  or  k6 .Health<=0 or  k1 .Anchored then  k8 :Cancel(); s112 (false); s111 (false);return;end;local  k11 , k12 =os.clock(), k1 .Position;local  k13 , k14 =( k8 .Goal.Position- k12 ).Magnitude, s89 .TravelSpeed;if  k13 < k8 .BestDistance-5 then  k8 .BestDistance= k13 ; k8 .LastProgressAt= k11 ;elseif  k11 - k8 .LastProgressAt>2.5 then  k8 .Tracking=false;end;if  k8 .Tracking and  k8 .LastWritten and  k8 .LastDistance and  k13 > k8 .LastDistance+40 then  k14 .Cap=math.max( k14 .Cap*0.7,120); k14 .NextRaise= k11 +3; k8 .Position= k12 ;elseif  k8 .LastWritten then if( k12 - k8 .LastWritten).Magnitude>40 then  k8 .Position= k12 ;end;end; k12 = k8 .Goal.Position- k8 .Position;local  k15 , k16 = k12 .Magnitude,math.min(math.min( k8 .Speed, k14 .Cap)*math.max( k10 ,0),18);if  k15 > k16  then if  k11 >= k14 .NextRaise then  k14 .Cap=math.min( k14 .Cap*1.08, k8 .Speed); k14 .NextRaise= k11 +1.5;end;end;if  k15 <= k16  then  k8 .Position= k8 .Goal.Position;elseif  k15 <=0.05 then  k8 .Position= k8 .Goal.Position;else  k8 .Position= k8 .Position+ k12 / k15 * k16 ;end; k1 .CFrame=CFrame.new( k8 .Position); k1 .AssemblyLinearVelocity=Vector3.new(0.0,0.0,0.0); k1 .AssemblyAngularVelocity=Vector3.new(0.0,0.0,0.0); k8 .LastWritten= k8 .Position; k8 .LastDistance= k13 ;if( k8 .Goal.Position- k1 .Position).Magnitude<= k8 .Radius then  k1 .CFrame= k8 .Goal; k8 :Cancel();end;end);return  k8 ;end
			local s116 = function( k1 , k2 , k3 )if not( k2 )then  s89 .CombatFollow=nil;end;if not( s94 ())then return false;end;local  k4 = s18 ();assert( k4 ,"Character HumanoidRootPart is unavailable");assert(typeof( k1 )=="CFrame","moveTo target must be a CFrame"); k1 = s108 ( k1 );local  k5 , k6 ;if  s104 ()==2 then  k2 =Vector3.new(923.2125244140625,126.97600555419922,32852.83203125);local  k7 , k8 =( k4 .Position- k2 ).Magnitude,( k1 .Position- k2 ).Magnitude;if  k7 >=3000~=( k8 >=3000)then local  k9 =workspace:FindFirstChild("Map");local  k10 = k9  and  k9 :FindFirstChild( k7 >=3000 and"GhostShip"or"GhostShipInterior"); k5 = k10  and( k10 :FindFirstChild("Teleport"));assert( k5  and  k5 :IsA("BasePart")and  k5 :FindFirstChild("TouchInterest"),"Cursed Ship Teleport/TouchInterest is unavailable; waiting for map replication"); k1 = s108 ( k5 .CFrame);else end; k6 = k5 ;else  k6 = k5 ;end; k2 =( k4 .Position- k1 .Position).Magnitude;if  k2 <=( k6  and 3 or  k3  or 8)then  s114 (); s112 (false); s111 (false);if  k6  then local  k11 = s71 .firetouchinterest or firetouchinterest;if type( k11 )=="function"then if os.clock()-( s89 .LastRemote.ShipTouch or-1/0)>=2 then  s89 .LastRemote.ShipTouch=os.clock();local  k12 , k13 , k14 = s89 .ActiveWorkflow,xpcall(function()if  s94 ()then if  s18 ()~= k4  then return;end;else return;end; k11 ( k4 , k6 ,0);task.wait();end,debug.traceback);local  k15 , k16 =pcall( k11 , k4 , k6 ,1);if not( k13 )then error( k14 );end;if not( k15 )then error( k16 );end;if  s94 ()then if  s18 ()~= k4  then return false;elseif  s89 .ActiveWorkflow~= k12  then return false;end;else return false;end;end;end;return false;end;return true;end;if  s89 .Tween then if  s89 .Tween.PlaybackState==Enum.PlaybackState.Playing then if  s89 .Tween.Root== k4  then if  s89 .Tween.Owner== s89 .ActiveWorkflow then if  s89 .Tween.Generation== s90  then if  s89 .TweenGoal then if( s89 .TweenGoal.Position- k1 .Position).Magnitude<8 then return false;end;end;end;end;end;end;end; s112 (true); s111 (true); s115 ( k4 , k1 , s77 .TweenSpeed,2.5);return false;end
			local s117 = function()if  s89 .ChestAttempt then  s89 .ChestAttempt:Cancel();end; s89 .CombatFollow=nil; s114 (); s112 (false); s111 (false);end
			local s118 = function(t18)
				if not t18 then
					return
				end
				if os.clock() - (s89.LastJumpRequest or 0) < 0.8 then
					return
				end
				s89.LastJumpRequest = os.clock()
				local t1_1, t2_1 = pcall(function()
					t18.Jump = true
					t18:ChangeState(Enum.HumanoidStateType.Jumping)
				end)
				if t1_1 then
					return
				end
				s91("Humanoid jump request failed: " .. tostring(t2_1))
			end
			local s119 = function()
				local t9 = s75.Character
				if t9 then
					local t6 = t9:FindFirstChildOfClass("Humanoid")
					if t6 then
						local t4, t5 = pcall(s76.isSeated, t6)
						if t4 then
							if t5 ~= true and not t6.Sit and t6.SeatPart == nil then
								s89.SeatStuckSince = nil
								return false
							end
						else
							if os.clock() - (s89.LastSeatUtilWarning or 0) >= 5 then
								s89.LastSeatUtilWarning = os.clock()
								s91("SeatUtil.isSeated failed: " .. tostring(t5))
							end
							if not t6.Sit and t6.SeatPart == nil then
								s89.SeatStuckSince = nil
								return false
							end
						end
						s114()
						s112(false)
						s111(false)
						local t4_2 = os.clock()
						s89.SeatStuckSince = s89.SeatStuckSince or t4_2
						if not (t4_2 - s89.SeatStuckSince < 0.4) then
							if not (t4_2 - (s89.LastSeatEscape or 0) < 1.5) then
								s89.LastSeatEscape = t4_2
								local t4_3, t5_3 = pcall(s76.unseat, t6)
								if not t4_3 then
									s91("SeatUtil.unseat failed: " .. tostring(t5_3))
								end
								t6.Sit = false
								local t5_4 = s118
								s118(t6)
								local t6_1 = t9:FindFirstChild("HumanoidRootPart")
								if t6_1 then
									t6_1.CFrame = t6_1.CFrame * CFrame.new(0, 10, 0)
									return true
								end
								return true
							end
							return true
						end
						return true
					end
				end
				s89.SeatStuckSince = nil
				return false
			end
			local s121 = function()
				local t6 = workspace:FindFirstChild("Map")
				if t6 then
					t6 = t6:FindFirstChild("CircleIsland")
					if t6 then
						t6 = t6:FindFirstChild("RaidSummon")
						if t6 then
							t6 = t6:FindFirstChild("Button")
							if t6 then
								return (t6:FindFirstChild("Main"))
							end
						end
					end
				end
				return t6
			end
			local s16_1 = CFrame.new(-5570.052734375, 332.41363525391, -5965.91015625)
			local s122 = function(t6)
				if s94() then
					t6 = t6 and t6:FindFirstChildOfClass("ClickDetector")
					assert(t6, "RaidSummon ClickDetector is unavailable")
					local t4 = s71.fireclickdetector or _G.fireclickdetector
					assert(type(t4) == "function", "Executor fireclickdetector is unavailable")
					t4(t6)
					return
				end
				return false
			end
			local s2_9 = function(t17)
				local t2 = {}
				local t3 = function()
					local u3 = t2.Attempt
					if u3 then
						if t17.Active() then
							if t17.Job() ~= u3.Job then
								t2.Attempt = nil
								return false
							end
							if t17.Character() ~= u3.Character then
								t2.Attempt = nil
								return false
							end
							if t17.Alive() then
								if not (u3.Until < t17.Now()) then
									return true
								end
								t2.Attempt = nil
								return false
							end
							t2.Attempt = nil
							return false
						end
						t2.Attempt = nil
						return false
					end
					return false
				end
				local t5 = function(u22)
					if t3() then
						t17.Confirm(t2.Attempt.Job, u22)
						t2.Attempt = nil
						return true
					end
					return false
				end
				t2.Begin = function()
					if t17.Active() then
						if t17.Alive() then
							if t17.HasFist() then
								t2.Attempt = { Job = t17.Job(), Character = t17.Character(), Until = t17.Now() + 5 }
								return true
							end
							return false
						end
						return false
					end
					return false
				end
				t2.Observe = function()
					if t3() and not t17.HasFist() then
						return t5("Fist consumed after pedestal click")
					end
					return false
				end
				t2.Notify = function(arg1, u6)
					if arg1 ~= "Notify" then
						return false
					end
					if type(u6) ~= "string" then
						return false
					end
					if t3() then
						local u12 = string.lower(u6)
						if u12:find("fist", 1, true) then
							return false
						end
						if u12:find("microchip", 1, true) then
							if u12:find("supply", 1, true) then
								return t5("Pedestal requested a Law Microchip")
							end
							if u12:find("not found", 1, true) then
								return t5("Pedestal requested a Law Microchip")
							end
						end
						return false
					end
					return false
				end
				t2.Pending = function()
					return t3()
				end
				t2.Cancel = function()
					t2.Attempt = nil
				end
				return t2
			end
			s89.LawFist = s2_9({
				Now = os.clock,
				Active = function()
					error("devirt: mode 153 selects no dispatch loop (at 153:1)")
				end,
				Job = function()
					return game.JobId
				end,
				Character = function()
					return s75.Character
				end,
				Alive = function()
					local t10 = s75.Character
					if t10 then
						t10 = t10:FindFirstChildOfClass("Humanoid")
						if t10 then
							t10 = t10.Health > 0
							if t10 then
								return s18() ~= nil
							end
						end
					end
					return t10
				end,
				HasFist = function()
					return s99("Fist of Darkness")
				end,
				Confirm = function(t24, t25)
					s89.FistSubmitted = true
					s89.FistSubmissionJob = t24
					s89.LastRemote.FistCheck = nil
					s91("Law raid unlocked: " .. t25)
				end,
			})
			local s2_10 = s38:FindFirstChild("Remotes")
			if s2_10 then
				local s2_11 = s2_10:FindFirstChild("CommE")
				if s2_11 then
					s89.Connections[#s89.Connections + 1] = s2_11.OnClientEvent:Connect(function(t22, t23)
						if s89.Generation ~= s90 then
							return
						end
						s89.LawFist.Notify(t22, t23)
					end)
				end
			end
			local s123 = function()
				if s93("Cyborg") then
					if s89.LawFist then
						s89.LawFist.Observe()
					end
					if s89.FistSubmitted ~= true or s89.FistSubmissionJob ~= game.JobId then
						if not (os.clock() - (s89.LastRemote.FistCheck or -math.huge) < 2) then
							s89.LastRemote.FistCheck = os.clock()
							local t11 = game.JobId
							local t2_1, t3_1 = pcall(s98, "CheckBlockPart")
							if s93("Cyborg") then
								if game.JobId ~= t11 then
									return false
								end
								if t2_1 and t3_1 == true then
									s89.FistSubmitted = true
									s89.FistSubmissionJob = t11
									return true
								end
								return false
							end
							return false
						end
						return false
					end
					return true
				end
				return false
			end
			local s124 = function(t32, t33)
				if s93("Cyborg") then
					if t33 then
						if s99("Fist of Darkness") then
							local t6 = s75.Character
							local t35 = t6 and t6:FindFirstChildOfClass("Humanoid")
							local t7 = s18()
							local t8 = game.JobId
							local t36 = t6 and t6:FindFirstChild("Fist of Darkness")
							if t35 then
								if not (t35.Health <= 0) then
									if t7 then
										if t36 then
											if t36:IsA("Tool") then
												if not ((t7.Position - s16_1.Position).Magnitude > 14) then
													if s89.LawFist and not s89.LawFist.Begin() then
														return false
													end
													local t1, t2 = pcall(s122, t32)
													if t1 then
														task.wait(0.5)
													else
														if s89.LawFist then
															s89.LawFist.Cancel()
														end
														error(t2)
													end
													if s93("Cyborg") then
														if game.JobId ~= t8 then
															return false
														end
														if s75.Character ~= t6 then
															return false
														end
														if not (t35.Health <= 0) then
															if s18() ~= t7 then
																return false
															end
															s89.LastRemote.Submit = os.clock()
															if s99("Fist of Darkness") then
																s89.LastRemote.FistCheck = nil
																if s123() then
																	return true
																end
																s91("RaidSummon did not confirm Fist submission; will verify again before resuming chest farming.")
																return false
															end
															s89.FistSubmitted = true
															s89.FistSubmissionJob = t8
															s91("RaidSummon confirmed the Fist of Darkness submission.")
															return true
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
						return false
					end
					return false
				end
				return false
			end
			local s125 = function(t6)
				local t3 = s121()
				assert(t3, "Map.CircleIsland.RaidSummon.Button.Main is unavailable")
				local t4 = s18()
				assert(t4, "Character HumanoidRootPart is unavailable")
				local t12 = s75.Character
				local t14 = game.JobId
				if t12 then
					local t8 = t12:FindFirstChildOfClass("Humanoid")
					if t8 then
						if not (t8.Health <= 0) then
							if not ((t4.Position - s16_1.Position).Magnitude > 14) then
								if s100(t6) then
									task.wait(0.3)
									if s93("Cyborg") then
										if s75.Character ~= t12 then
											return false
										end
										if game.JobId ~= t14 then
											return false
										end
										if s18() ~= t4 then
											return false
										end
										if not (t8.Health <= 0) then
											if s99(t6) then
												if not ((t4.Position - s16_1.Position).Magnitude > 14) then
													s122(t3)
													s89.LastRemote.Submit = os.clock()
													return true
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
							s116(s16_1)
							return false
						end
						return false
					end
				end
				return false
			end
			local s126 = function(t28)
				if t28:IsA("BasePart") then
					return t28.CFrame
				end
				if t28:IsA("Model") then
					return t28:GetPivot()
				end
				return nil
			end
			local s127 = function(t20)
				if t20 then
					local t3 = t20.Parent
					if t3 then
						t3 = t20:IsDescendantOf(workspace)
						if t3 then
							local t23 = t20:GetAttribute("IsDisabled")
							t3 = not t23
							if not t23 then
								local t23_1 = t20:FindFirstChild("Ignored")
								t3 = not t23_1
								if not t23_1 then
									return (s11:HasTag(t20, "_ChestTagged"))
								end
							end
						end
					end
					return t3
				end
				return t20
			end
			local s128 = function()
				local t11 = s18()
				if t11 then
					local t5
					local t7
					for _, t3 in ipairs(s11:GetTagged("_ChestTagged")) do
						if s127(t3) and not s89.SeenChests[t3] then
							local t9 = os.clock()
							local t13 = s89.ChestRetryAt[t3]
							if t13 then
								if not (t13 <= t9) then
									continue
								end
							elseif not (t9 >= 0) then
								continue
							end
							local t9_1 = s126(t3)
							if t9_1 then
								local t9_2 = (t11.Position - t9_1.Position).Magnitude
								if t5 then
									if t9_2 < t5 then
										t5 = t9_2
										t7 = t3
									end
								else
									t5 = t9_2
									t7 = t3
								end
							end
						end
					end
					return t7
				end
				return nil
			end
			local s129 = function()
				local t5 = workspace:FindFirstChild("_WorldOrigin")
				if t5 then
					t5 = t5:FindFirstChild("PlayerSpawns")
					t5 = t5 and t5:FindFirstChild("Pirates")
				end
				local t12 = s18()
				if t5 then
					if t12 then
						s89.SeenChestSpawns = s89.SeenChestSpawns or {}
						local t14
						local t16
						for _, t2 in ipairs(t5:GetChildren()) do
							local t5_1 = t2:FindFirstChild("Part")
							if not t5_1 or t2:FindFirstChild("Ignored") or s89.SeenChestSpawns[t5_1] then
								continue
							end
							local t6 = (t12.Position - t5_1.Position).Magnitude
							if t14 then
								if t6 < t14 then
									t14 = t6
									t16 = t5_1
								end
							else
								t14 = t6
								t16 = t5_1
							end
						end
						if t16 then
							return t16
						end
						if os.clock() - (s89.LastChestSpawnReset or 0) > 30 then
							s89.SeenChestSpawns = {}
							s89.SeenChests = {}
							s89.LastChestSpawnReset = os.clock()
						end
						return t16
					end
					return nil
				end
				return nil
			end
			s105 = function()
				error("devirt: arith on <open upvalues> 1 (at 253:12740)")
			end
			local s131 = function(t21)
				if s94() then
					if s99("Fist of Darkness") then
						return false
					end
					if s99("Core Brain") then
						return false
					end
					if s99("Microchip") then
						return false
					end
					local t1 = t21 == "moon"
					if not t1 then
						t1 = s89.ChestCount >= s77.ChestLimit
						if t1 then
							return os.clock() - (s89.LastChestCollected or 0) >= 0.75
						end
					end
					return t1
				end
				return false
			end
			local s132 = function(arg1)
				local t23 = arg1 or "chest"
				if not s131(t23) then
					return
				end
				if s89.HopPending then
					return
				end
				if os.clock() - (s89.LastRemote.Hop or 0) < 15 then
					return
				end
				local t25 = s38:FindFirstChild("__ServerBrowser")
				assert(t25 and t25:IsA("RemoteFunction"), "ReplicatedStorage.__ServerBrowser is unavailable")
				s89.LastRemote.Hop = os.clock()
				s89.HopPending = true
				for t7 = 1, 100 do
					if s131(t23) then
						local t1_1, t2_2 = pcall(function()
							return t25:InvokeServer(t7)
						end)
						if t1_1 and type(t2_2) == "table" then
							for t4_2 in pairs(t2_2) do
								if type(t4_2) ~= "string" or t4_2 == game.JobId then
									continue
								end
								if s131(t23) then
									s105()
									t25:InvokeServer("teleport", t4_2)
									return
								end
								s89.HopPending = false
								return
							end
							continue
						end
						if t1_1 then
							continue
						end
						s91("ServerBrowser query failed: " .. tostring(t2_2))
						break
					end
					s89.HopPending = false
					return
				end
				local t30 = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
				local t28 = game:HttpGet(t30)
				local t4 = ipairs
				local t5 = s14:JSONDecode(t28).data or {}
				for _, t2_3 in t4(t5) do
					if t2_3.id ~= game.JobId and type(t2_3.playing) == "number" and type(t2_3.maxPlayers) == "number" and t2_3.playing < t2_3.maxPlayers then
						if s131(t23) then
							s105()
							t25:InvokeServer("teleport", t2_3.id)
							return
						end
						s89.HopPending = false
						return
					end
				end
				s89.HopPending = false
				s91("No public server available to hop into.")
			end
			local s133
			s133 = {
				Count = function(t19)
					if s89.ChestAttempt ~= t19 then
						return
					end
					if t19.Confirmed then
						if s89.SeenChests[t19.Chest] then
							return
						end
						s89.SeenChests[t19.Chest] = true
						s89.ChestCount = s89.ChestCount + 1
						s89.LastChestCollected = os.clock()
						t19:Cancel()
						s117()
						s91("Chest confirmed by server: " .. s89.ChestCount .. "/" .. s77.ChestLimit)
					end
				end,
				Watch = function(t12, t13, t14)
					if s89.ChestAttempt then
						s89.ChestAttempt:Cancel()
					end
					local t5 = {
						Chest = t12,
						Position = t13.Position,
						Root = t14,
						Character = s75.Character,
						Owner = s89.ActiveWorkflow,
						Connections = {},
						Cancel = function(u19)
							for _, u2 in ipairs(u19.Connections) do
								u2:Disconnect()
							end
							u19.Connections = {}
							if s89.ChestAttempt ~= u19 then
								return
							end
							s89.ChestAttempt = nil
							s89.CurrentChest = nil
							s89.CurrentChestSince = nil
						end,
						Observe = function(u18)
							if s89.ChestAttempt ~= u18 then
								return
							end
							local u2 = u18.Character and u18.Character:FindFirstChildOfClass("Humanoid")
							if s89.Generation ~= s90 or not s94() or s89.ActiveWorkflow ~= u18.Owner then
								u18:Cancel()
								return
							end
							if s75.Character ~= u18.Character then
								u18:Cancel()
								return
							end
							if s18() ~= u18.Root then
								u18:Cancel()
								return
							end
							if u2 then
								if not (u2.Health <= 0) then
									local u2_1 = os.clock()
									local u1 = (u18.Root.Position - u18.Position).Magnitude
									if not (u1 <= 9) then
										if u1 > 40 then
											u18.NearSince = nil
										end
									else
										u18.NearSince = u18.NearSince or u2_1
										u18.LastNearAt = u2_1
									end
									if u18.LastNearAt and u2_1 - u18.LastNearAt <= 2 and u18.Chest:GetAttribute("IsDisabled") == true then
										u18.Confirmed = true
										s133.Count(u18)
										return
									end
									if s127(u18.Chest) then
										u18.UnavailableSince = nil
										return
									end
									u18.UnavailableSince = u18.UnavailableSince or u2_1
									return
								end
								u18:Cancel()
								return
							end
							u18:Cancel()
						end,
					}
					s89.ChestAttempt = t5
					s89.CurrentChest = t12
					s89.CurrentChestSince = os.clock()
					t5.Connections[1] = t12:GetAttributeChangedSignal("IsDisabled"):Connect(function()
						t5:Observe()
					end)
					local t3 = t5.Connections
					local t2 = s13.Heartbeat
					local t14_1 = t2.Connect
					local t16 = luraph_runtime15(table.pack(r5))
					t3[2] = t14_1(t2, t16)
					t5:Observe()
					return t5
				end,
			}
			local s134 = function()
				if s94() then
					if s99("Fist of Darkness") then
						s117()
						s89.CurrentChest = nil
						return
					end
					if not (s77.ChestLimit <= s89.ChestCount) then
						if s119() then
							return
						end
						local t12 = s89.CurrentChest
						local t10 = s89.ChestAttempt
						local t4, t5, t8, t2_1, t8_1
						if t12 then
							if t10 then
								t10:Observe()
								if s89.ChestAttempt ~= t10 then
									return
								end
							end
							if s127(t12) then
								t4 = s126(t12)
								if not t4 then
									s117()
									s89.CurrentChest = nil
									return
								end
								t5 = s18()
								if not t5 then
									return
								end
								t10 = t10 or s133.Watch(t12, t4, t5)
								if s89.ChestAttempt ~= t10 then
									return
								end
								t8 = (t5.Position - t4.Position).Magnitude
								if t8 > 4 then
									s116(t4 + Vector3.new(0, 2, 0), false, 2)
									return
								end
								s114()
								s112(false)
								s111(false)
								t2_1 = s75
								if not (t8 > 4) then
									t8_1 = t2_1.Character
									s118(t8_1 and t8_1:FindFirstChildOfClass("Humanoid"))
									if s99("Fist of Darkness") then
										s117()
										s89.CurrentChest = nil
										return
									end
									t10:Observe()
									if s89.ChestAttempt ~= t10 then
										return
									end
									if t10.NearSince and os.clock() - t10.NearSince >= 6 then
										s89.ChestRetryAt[t12] = os.clock() + 15
										s117()
										s70("No server confirmation after reaching chest; retry later. Counter unchanged.", "chest-stalled", 5)
									end
									return
								end
								if t2_1 - os.clock() <= 2 then
									return
								end
							elseif t10 and t10.LastNearAt and os.clock() - (t10.UnavailableSince or os.clock()) <= 2 then
								return
							end
						else
							t12 = s128()
							if not t12 then
								local t2 = s129()
								if t2 then
									if s116(t2.CFrame) then
										s89.SeenChestSpawns[t2] = true
										return
									end
									return
								end
								s70("Waiting for collectable chests to load or respawn.", "chest-empty", 5)
								return
							end
							t4 = s126(t12)
							if not t4 then
								s117()
								s89.CurrentChest = nil
								return
							end
							t5 = s18()
							if not t5 then
								return
							end
							t10 = t10 or s133.Watch(t12, t4, t5)
							if s89.ChestAttempt ~= t10 then
								return
							end
							t8 = (t5.Position - t4.Position).Magnitude
							if t8 > 4 then
								s116(t4 + Vector3.new(0, 2, 0), false, 2)
								return
							end
							s114()
							s112(false)
							s111(false)
							t2_1 = s75
							if not (t8 > 4) then
								t8_1 = t2_1.Character
								s118(t8_1 and t8_1:FindFirstChildOfClass("Humanoid"))
								if s99("Fist of Darkness") then
									s117()
									s89.CurrentChest = nil
									return
								end
								t10:Observe()
								if s89.ChestAttempt ~= t10 then
									return
								end
								if t10.NearSince and os.clock() - t10.NearSince >= 6 then
									s89.ChestRetryAt[t12] = os.clock() + 15
									s117()
									s70("No server confirmation after reaching chest; retry later. Counter unchanged.", "chest-stalled", 5)
								end
								return
							end
							if t2_1 - os.clock() <= 2 then
								return
							end
						end
						s117()
						s89.CurrentChest = nil
						s89.CurrentChestSince = nil
						return
					end
					s117()
					s70("Collected 50 chests; checking Fist of Darkness before server hop.", "chest-hop", 5)
					s132("chest")
				end
			end
			local s135 = function()
				local t2 = workspace:FindFirstChild("Enemies")
				local t3
				if t2 then
					t3 = t2:FindFirstChild("Order")
					if t3 then
						local t4 = t3:FindFirstChildOfClass("Humanoid")
						if t4 and t4.Health > 0 and t3:FindFirstChild("HumanoidRootPart") then
							return t3
						end
					end
				else
					t3 = t2
					return nil
				end
				for _, t3_1 in ipairs(t2:GetChildren()) do
					local t5 = t3_1:FindFirstChildOfClass("Humanoid")
					if string.find(string.lower(t3_1.Name), "order", 1, true) and t5 and t5.Health > 0 and t3_1:FindFirstChild("HumanoidRootPart") then
						return t3_1
					end
				end
				return nil
			end
			local s136 = luraph_runtime3(table.pack(r71, r75))
			local s137 = luraph_runtime4(557143515, table.pack(r75, r11, r89, r98, r91))
			local s138 = function(t15)
				local t2 = s75.Character
				local t1 = s75:FindFirstChild("Backpack")
				if t2 then
					local t11 = t2:FindFirstChild(t15)
					if t11 then
						return t11
					end
				end
				if t1 then
					return (t1:FindFirstChild(t15))
				end
				return t1
			end
			local s139 = function(t34)
				local t35 = game:GetService("VirtualInputManager")
				t35:SendKeyEvent(true, t34, false, game)
				task.wait(0.06)
				t35:SendKeyEvent(false, t34, false, game)
			end
			s89.LastRaceV3Attempt = -math.huge
			s89.LastRaceV4Attempt = -math.huge
			local s26 = function()
				local t6 = s38:FindFirstChild("Remotes")
				t6 = t6 and t6:FindFirstChild("CommE")
				assert(t6 and t6:IsA("RemoteEvent"), "Race V3 CommE remote is unavailable")
				t6:FireServer("ActivateAbility")
				return true
			end
			local s2_12 = function()
				local t13 = s75.Character
				if t13 then
					local t2 = t13:FindFirstChild("RaceEnergy")
					local t13_1 = t13:FindFirstChild("RaceTransformed")
					if t2 then
						if not (t2.Value < 1) then
							if t13_1 then
								if t13_1.Value then
									return false
								end
								local t3 = s138("Awakening")
								if t3 then
									local t3_1 = t3:FindFirstChild("RemoteFunction")
									if t3_1 then
										if t3_1:IsA("RemoteFunction") then
											return t3_1:InvokeServer(true) ~= false
										end
										return false
									end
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
			local s23 = function(t35, t36, t37)
				task.spawn(function()
					local u2
					local u7 = 0
					while true do
						if s89.Generation ~= s90 then
							return
						end
						local u9 = s75.Character
						if s71[t35] ~= true then
							s89[t36] = -math.huge
							u7 = 0
						elseif u9 ~= u2 then
							s89[t36] = -math.huge
							u7 = 0
						end
						local u2_1 = u9 and u9:FindFirstChildOfClass("Humanoid")
						local u3 = s89.ActiveWorkflow == "PullLever" or s89.ActiveWorkflow == "CDK" and s85.States.CDK.TakingDamage == true
						local u4 = os.clock()
						if s71[t35] == true and u2_1 and u2_1.Health > 0 and not u3 and u7 <= u4 and u4 - s89[t36] >= 40 then
							local u2_2, u3_1 = pcall(t37)
							if s89.Generation ~= s90 then
								break
							end
							if u2_2 and u3_1 and s71[t35] == true and s75.Character == u9 then
								s89[t36] = os.clock()
							elseif not u2_2 then
								u7 = os.clock() + 5
								s92(u3_1, "Setting", t35)
							end
						end
						task.wait(0.75)
						u2 = u9
					end
				end)
			end
			s23("TurnOnRaceV3", "LastRaceV3Attempt", s26)
			s23("TurnOnRaceV4", "LastRaceV4Attempt", s2_12)
			task.spawn(function()
				while s89.Generation == s90 do
					local t6 = os.clock()
					s103()
					local t7 = s89.ActiveWorkflow == "CDK" and s85.States.CDK.TakingDamage == true
					if s71.AutoBuso == true and not t7 then
						local t2, t3 = pcall(s137)
						if not t2 and t6 - (s89.LastSettingsError or 0) >= 5 then
							s89.LastSettingsError = t6
							print("[Teddy Hub][ERROR][Setting][AutoBuso]\n" .. tostring(t3))
						end
					end
					local t13 = s75.Character
					if t13 then
						local t2_1 = t13:FindFirstChildOfClass("Humanoid")
						if t2_1 and t2_1.Health > 0 and not t7 and s71.TurnOnObservationHaki == true then
							local t3_1 = s38:FindFirstChild("Global")
							local t4, t5 = pcall(function()
								local u6 = t3_1
								if t3_1 then
									return (require(t3_1))
								end
								return u6
							end)
							if t4 and t5 then
								local t11 = t5.OM
								if t11 and not t11.active and not t13:FindFirstChild("KenDisabled") and s38:FindFirstChild("Remotes") then
									local t2_3 = s38.Remotes:FindFirstChild("CommE")
									if t2_3 and t2_3:IsA("RemoteEvent") then
										t11[nil --[[ constant not decoded ]]] = 0
										t11:setActive(true)
										t2_3:FireServer("Ken", true)
									end
								end
							end
						end
					end
					task.wait(0.75)
				end
			end)
			local s141 = function( k1 )if not( s94 ())then return false;end;if  s89 .FastAttackTargets then local  k2 =table.find( s89 .FastAttackTargets, k1 );return  k2 ~=nil;end;local  k3 = s89 .FastAttackTarget;return  k3 == k1 ;end
			local s142 = luraph_runtime5(table.pack(r141, r38, r18, r89), 2760640194, 1474788109, 3150350487)
			local s143 = function() s89 .CombatFollow=nil; s89 .FastAttackTarget=nil; s89 .FastAttackTargets=nil; s89 .ZombieBatch=nil; s89 .SwampBring=nil; s89 .SwampPreparation=nil;local  k1 , k2 =pairs, s89 .PuzzleCollision or{};for  k3 , k4  in  k1 ( k2 )do if  k3 .Parent then  k3 .CanCollide= k4 ;end;end; s89 .PuzzleCollision=nil;end
			local s144 = function( k1 ) s89 .FastAttackTarget= k1 ;if  s89 .FastAttackWorker then return;end; s89 .FastAttackWorker=true;task.spawn(function()while  s94 ()do local  k2 = s89 .FastAttackTarget;local  k3 = k2  and( k2 :FindFirstChildOfClass("Humanoid"));if  k2  then if  k2 .Parent then if  k3  then if not( k3 .Health>0)then  s89 .FastAttackTarget=nil;break;end;else  s89 .FastAttackTarget=nil;break;end;else  s89 .FastAttackTarget=nil;break;end;else  s89 .FastAttackTarget=nil;break;end;local  k4 , k5 =pcall( s142 , k2 );if not( k4 )then if os.clock()-( s89 .LastFastAttackError or 0)>=5 then  s89 .LastFastAttackError=os.clock(); s91 ("Fast attack failed: "..tostring( k5 ));end;end;task.wait(0.1);end;if  s89 .Generation== s90 then  s89 .FastAttackWorker=false;end;end);end
			local s145 = function( k1 )local  k2 = k1  and  k1 .Parent and  k1 :FindFirstChildOfClass("Humanoid");return  k2 ~=nil and  k2 .Health>0 and  k1 :FindFirstChild("HumanoidRootPart")~=nil;end
			local s8 = function(t8, t9, t10, t11, t12)
				local t22 = setmetatable({}, { __mode = "k" })
				local t24 = { Connections = {} }
				local t17 = function(u15)
					if u15:IsA("Model") and u15 then
						if u15:IsA("Model") then
							if u15:FindFirstChildOfClass("Humanoid") then
								t22[u15] = true
								return
							end
							if u15:FindFirstChild("HumanoidRootPart") then
								t22[u15] = true
							end
						end
					elseif u15:IsA("Humanoid") then
						u15 = u15.Parent
						if u15 and u15:IsA("Model") then
							if u15:FindFirstChildOfClass("Humanoid") then
								t22[u15] = true
								return
							end
							if u15:FindFirstChild("HumanoidRootPart") then
								t22[u15] = true
							end
						end
					elseif u15.Name == "HumanoidRootPart" then
						u15 = u15.Parent
						if u15 and u15:IsA("Model") then
							if u15:FindFirstChildOfClass("Humanoid") then
								t22[u15] = true
								return
							end
							if u15:FindFirstChild("HumanoidRootPart") then
								t22[u15] = true
							end
						end
					end
				end
				for _, t3 in ipairs({ t8, t9 }) do
					for _, t15 in ipairs(t3:GetDescendants()) do
						t17(t15)
					end
					t24.Connections[#t24.Connections + 1] = t3.DescendantAdded:Connect(t17)
					t24.Connections[#t24.Connections + 1] = t3.DescendantRemoving:Connect(function(u30)
						if u30:IsA("Model") then
							t22[u30] = nil
						end
					end)
				end
				t24.Valid = function(u30, u31)
					if u30 then
						if u30.Parent then
							if u30:IsA("Model") then
								local u34
								if u31 then
									u34 = t9 or t8
								else
									u34 = t8
								end
								if u30:IsDescendantOf(u34) then
									if t10:GetPlayerFromCharacter(u30) then
										return false
									end
									local u4 = u30.Parent
									if u4 then
										local exitTo
										while true do
											if u4 ~= u34 then
												local u2_1 = u4.Name:lower()
												if u2_1 ~= "npcs" then
													if u2_1 ~= "templates" then
														if u2_1 ~= "assets" then
															if u2_1 ~= "enemyspawns" then
																u4 = u4.Parent
																if u4 then
																	continue
																end
																exitTo = 1
																break
															end
															exitTo = 4
															break
														end
														exitTo = 3
														break
													end
													exitTo = 2
													break
												end
											else
												exitTo = 1
											end
											break
										end
										if exitTo ~= 1 then
											if exitTo == 2 then
												return false
											end
											if exitTo == 3 then
												return false
											end
											if exitTo == 4 then
												return false
											end
											return false
										end
									end
									local u32 = u30.Name:lower():gsub("%b[]", ""):gsub("[%s_%-]", "")
									if u32:find("boss", 1, true) then
										return false
									end
									if u32:find("friend", 1, true) then
										return false
									end
									if u32:find("wraith", 1, true) then
										return false
									end
									if u32:find("ripindra", 1, true) then
										return false
									end
									if u32 ~= "oni2" then
										local u35 = u30:FindFirstChildOfClass("Humanoid")
										local u36 = u30:FindFirstChild("HumanoidRootPart")
										local u3 = u35 ~= nil
										if u3 then
											u3 = u35.Health > 0
											if u3 then
												u3 = u35:GetState() ~= Enum.HumanoidStateType.Dead
												if u3 then
													u3 = u36 ~= nil
													if u3 then
														u3 = u36:IsA("BasePart")
														if u3 then
															return (u36.Position - t12).Magnitude <= 1000
														end
													end
												end
											end
										end
										return u3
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
				t24.Find = function(u26, u27)
					if u27 and t24.Valid(u27, u26) then
						return u27
					end
					local u8 = t11()
					local u6
					local u9
					for u3 in pairs(t22) do
						if t24.Valid(u3, u26) then
							local u1 = u3.HumanoidRootPart.Position
							local u10
							if u8 then
								u10 = u8.Position or t12
							else
								u10 = t12
							end
							local u1_1 = (u1 - u10).Magnitude
							if u6 then
								if u1_1 < u6 then
									u6 = u1_1
									u9 = u3
								end
							else
								u6 = u1_1
								u9 = u3
							end
						end
					end
					return u9
				end
				t24.Destroy = function()
					for _, u3 in ipairs(t24.Connections) do
						u3:Disconnect()
					end
					table.clear(t24.Connections)
					table.clear(t22)
				end
				return t24
			end
			if s71.__TeddyCastleRaidTracker then
				s71.__TeddyCastleRaidTracker.Destroy()
			end
			local s17 = s8(workspace, s38, s37, s18, s84.Castle.Position)
			s71.__TeddyCastleRaidTracker = s17
			local s146 = function()local  k1 = s89 .CombatFollow;if not( k1 )then return false;end;local  k2 = k1 .Target;if  s89 .ZombieBatch then if  s145 ( k2 )then else local  k3 , k4 , k5 =ipairs, s89 .ZombieBatch, k2 ;for  k6 , k7  in  k3 ( k4 )do if  s145 ( k7 )then  k1 .Target= k7 ; s89 .FastAttackTarget= k7 ; k5 = k7 ;break;end;end; k2 = k5 ;end;else end;local  k8 , k9 , k10 , k11 , k12 = k2 .Parent and  k2 :FindFirstChild("HumanoidRootPart"), k2 .Parent and  k2 :FindFirstChildOfClass("Humanoid"), s18 (), s75 .Character and  s75 .Character:FindFirstChildOfClass("Humanoid"), s94 ();if(if  k12  then  s89 .ActiveWorkflow~= k1 .Owner else not  k12 )or  k10 ~= k1 .Root or not  k11  or  k11 .Health<=0 or not  k8  or not  k9  or  k9 .Health<=0 then  s143 (); s117 ();return false;end; k1 = s108 ( k8 .CFrame)*CFrame.new( s77 .OrderOffset);if( k10 .Position- k1 .Position).Magnitude>150 then return false;end; s114 (); k10 .CFrame= k1 ; k10 .AssemblyLinearVelocity=Vector3.new(0.0,0.0,0.0); k10 .AssemblyAngularVelocity=Vector3.new(0.0,0.0,0.0);return true;end
			local s147 = function( k1 )if not( s94 ())then return;end;local  k2 , k3 , k4 = k1 :FindFirstChild("HumanoidRootPart"), k1 :FindFirstChildOfClass("Humanoid"), s18 ();if not( k2  and  k3  and  k3 .Health>0 and  k4 )then  s143 (); s117 ();return;end; k3 = s108 ( k2 .CFrame)*CFrame.new( s77 .OrderOffset); k2 =( k4 .Position- k3 .Position).Magnitude;if  k2 >150 then  s89 .CombatFollow=nil; s89 .FastAttackTarget=nil; s116 ( k3 ,true);return;end; s112 (true); s111 (true);if( s89 .ActiveWorkflow=="TTK"or  s89 .ActiveWorkflow=="CDK")and  s89 .TTKWeapon then assert( s100 ( s89 .TTKWeapon),"TTK training sword is unavailable: ".. s89 .TTKWeapon);else assert( s136 (),"No "..tostring( s71 .SelectedWeapon).." Tool is available in Character or Backpack");end;if  s71 .AutoBuso==true then  s137 ();end;if not( s94 ())then return;end; s89 .CombatFollow={Target= k1 ,Root= k4 ,Owner= s89 .ActiveWorkflow};if not( s146 ())then return;end; s144 ( k1 );end
			local s149 = function( k1 )return  s147 ( k1 );end
			local s2_13 = function(t33)
				return (tostring(t33):lower():gsub("%b[]", ""):gsub("_", " "):gsub("%s+", " "):match("^%s*(.-)%s*$"))
			end
			s86.Matches = function(t23, arg2)
				for _, t2 in ipairs(arg2.Names) do
					if s2_13(t23) ~= s2_13(t2) then
						continue
					end
					return true
				end
				return false
			end
			s86.SetStatus = function(t22)
				if s89.ActiveWorkflow ~= "PullLever" then
					if s89.ActiveWorkflow ~= "Ghoul" then
						if s89.BossStatus ~= t22 then
							s89.BossStatus = t22
							if s89.ActiveWorkflow == "Boss" then
								s96(t22)
							end
							if s86.StatusChanged then
								s86.StatusChanged(t22)
								return
							end
							return
						end
						return
					end
					s78.SetStatus(t22)
					return
				end
				s83.SetStatus(t22)
			end
			s86.CancelHop = function()
				if s89.BossRequest then
					s89.HopPending = false
				end
				s89.BossRequest = nil
				s89.BossMissingSince = nil
				s89.BossHopDelaySince = nil
				s89.BossNextHopAt = 0
				s89.BossHopMessage = nil
			end
			s86.Cancel = function()
				s86.ClearMirror()
				s86.CancelHop()
				if s89.ActiveWorkflow ~= "Boss" and s89.ActiveWorkflow ~= "Ghoul" then
					return
				end
				s143()
				s117()
			end
			s86.FindIn = function(t18, t19)
				if t19.CastleRaid then
					return s17.Find(t18 == s38)
				end
				if t18 then
					local t3 = s89.CombatFollow
					if t3 and t3.Owner == s89.ActiveWorkflow then
						local t3_1 = t3.Target
						if t3_1 and t3_1.Parent == t18 and s86.Matches(t3_1.Name, t19) then
							local t21 = t3_1:FindFirstChildOfClass("Humanoid")
							if t21 and t21.Health > 0 and t3_1:FindFirstChild("HumanoidRootPart") then
								return t3_1
							end
						end
					end
					local t7 = s18()
					local t6
					local t9
					for _, t3_2 in ipairs(t18:GetChildren()) do
						if t3_2:IsA("Model") and s86.Matches(t3_2.Name, t19) then
							local t21_1 = t3_2:FindFirstChildOfClass("Humanoid")
							local t22 = t3_2:FindFirstChild("HumanoidRootPart")
							if t21_1 and t21_1.Health > 0 and t22 then
								local t5
								if t7 then
									t5 = (t22.Position - t7.Position).Magnitude or 0
								else
									t5 = 0
								end
								if t6 then
									if t5 < t6 then
										t6 = t5
										t9 = t3_2
									end
								else
									t6 = t5
									t9 = t3_2
								end
							end
						end
					end
					return t9
				end
				return nil
			end
			s86.FindActive = function(t35)
				return s86.FindIn(workspace:FindFirstChild("Enemies"), t35)
			end
			s86.GetMirrorGate = function()
				local t8 = workspace:FindFirstChild("Map")
				if t8 then
					local t8_1 = t8:FindFirstChild("CakeLoaf")
					if t8_1 then
						local t8_2 = t8_1:FindFirstChild("BigMirror")
						if t8_2 then
							local t8_3 = t8_2:FindFirstChild("Main")
							if t8_3 and t8_3:IsA("BasePart") then
								return t8_3.CFrame, t8_3
							end
						end
					end
				end
				return CFrame.new(-2144.967041015625, 70.377159118652344, -12399.751953125), nil
			end
			s86.IsInMirrorDimension = function(t16)
				local t2 = workspace:FindFirstChild("Map")
				if t2 then
					t2 = t2:FindFirstChild("MirrorDimension")
					t2 = t2 and t2:FindFirstChild("MAIN")
				end
				local t4 = Vector3.new(-2089.866, 4536.924, -14800.007)
				if t2 then
					t4 = Vector3.new(-2089.866, 4536.924, -14800.007)
					if t2:IsA("BasePart") then
						t4 = t2.Position
					end
				end
				local t2_1 = (t16 - t4).Magnitude <= 2000
				if not t2_1 then
					t2_1 = t16.X >= -2700
					if t2_1 then
						t2_1 = t16.X <= -1400
						if t2_1 then
							t2_1 = t16.Y >= 4000
							if t2_1 then
								t2_1 = t16.Y <= 5800
								if t2_1 then
									t2_1 = t16.Z >= -15600
									if t2_1 then
										return t16.Z <= -14000
									end
								end
							end
						end
					end
				end
				return t2_1
			end
			s86.ReleaseMirrorTouch = function()
				local t2 = s89.BossMirrorTouch
				s89.BossMirrorTouch = nil
				if t2 and t2.Started and t2.Root.Parent and t2.Gate.Parent then
					local t2_1, t3 = pcall(t2.Fire, t2.Root, t2.Gate, 1)
					if t2_1 then
						return
					end
					s91("Mirror touch cleanup failed: " .. tostring(t3))
				end
			end
			s86.ClearMirror = function()
				s86.ReleaseMirrorTouch()
				s89.BossMirrorWaitUntil = nil
			end
			s86.CanEnterMirror = function(t33, t34)
				local t2 = s75.Character
				t2 = t2 and t2:FindFirstChildOfClass("Humanoid")
				local t1 = s93(t34 or "Boss")
				if t1 then
					t1 = t33 ~= nil
					if t1 then
						t1 = s18() == t33
						if t1 then
							t1 = t2 ~= nil
							if t1 then
								return t2.Health > 0
							end
						end
					end
				end
				return t1
			end
			s86.EnterMirror = function(arg1, t11)
				if arg1.Mirror then
					local t10 = s18()
					if s86.CanEnterMirror(t10, t11) then
						local t2 = s89.BossMirrorTouch
						if t2 then
							if os.clock() < t2.EndAt then
								return false
							end
							s86.ReleaseMirrorTouch()
							if not s86.CanEnterMirror(t10, t11) then
								return false
							end
						end
						if s86.IsInMirrorDimension(t10.Position) then
							s86.ClearMirror()
							return true
						end
						local t14 = s143
						s143()
						if s89.BossMirrorWaitUntil and os.clock() < s89.BossMirrorWaitUntil then
							s86.SetStatus("Waiting to enter Mirror Dimension")
							return false
						end
						local t2_1, t6 = s86.GetMirrorGate()
						if not ((t10.Position - t2_1.Position).Magnitude > 8) then
							s117()
							if t6 then
								s86.SetStatus("Touching Cake Island mirror")
								if s86.CanEnterMirror(t10, t11) then
									s89.BossMirrorWaitUntil = os.clock() + 1.5
									local t4 = s71.firetouchinterest or firetouchinterest
									if type(t4) == "function" then
										s89.BossMirrorTouch = {
											Root = t10,
											Gate = t6,
											Fire = t4,
											EndAt = os.clock() + 0.05,
											Started = true,
										}
										local t8, t9 = pcall(t4, t10, t6, 0)
										if not t8 then
											s86.ReleaseMirrorTouch()
											s91("Mirror touch failed: " .. tostring(t9))
											return false
										end
									end
									return false
								end
								return false
							end
							s86.SetStatus("Waiting for Cake Island mirror to load")
							return false
						end
						s86.SetStatus("Flying to Cake Island mirror")
						s116(t2_1)
						return false
					end
					return false
				end
				return true
			end
			s86.HasProtectedItem = function()
				for _, t3 in ipairs({
					"Fist of Darkness",
					"Core Brain",
					"Microchip",
					"God's Chalice",
					"Sweet Chalice",
					"Hallow Essence",
					"Hellfire Torch",
				}) do
					if s99(t3) then
						return true
					end
				end
				return false
			end
			s86.HopStillAllowed = function(t36)
				local t3 = s75.Character
				t3 = t3 and t3:FindFirstChildOfClass("Humanoid")
				local t2
				if t36.Owner ~= "Ghoul" then
					t2 = s93("Boss") and s71.autofarmbosshop == true and s71.selectedboss == t36.Selection
				else
					t2 = s78.HopAllowed()
				end
				local t6 = s89.Generation == s90
				if t6 then
					if not t2 then
						return t2
					end
					t6 = t3 ~= nil
					if t6 then
						t6 = t3.Health > 0
						if t6 then
							t6 = s18() ~= nil
							if t6 then
								t6 = s89.BossRequest == t36
								if t6 then
									t6 = game.PlaceId == t36.PlaceId
									if t6 then
										t6 = s104() == t36.Definition.Sea
										if t6 then
											local t2_1 = s86.HasProtectedItem()
											t6 = not t2_1
											if not t2_1 then
												local t2_2 = s86.FindActive(t36.Definition)
												t6 = not t2_2
												if not t2_2 then
													return not s86.FindIn(s38, t36.Definition)
												end
											end
										end
									end
								end
							end
						end
					end
				end
				return t6
			end
			s86.FetchServers = function()
				error("devirt: arith on <open upvalues> 1 (at 253:3)")
			end
			s86.SupportsApi = function(t11)
				if s86.ApiNames[t11] then
					return true
				end
				s70(s86.UnsupportedApiMessage, "api-unsupported-" .. tostring(t11), 15)
				return false
			end
			s86.SelectServer = function()
				error("devirt: arith on <open upvalues> 1 (at 253:570)")
			end
			s86.BeginHop = function(t28, t29)
				if s89.BossRequest then
					return
				end
				if s89.HopPending then
					return
				end
				t29 = t29 or "Boss"
				local t1 = { Owner = t29 }
				local t3
				if t29 ~= "Ghoul" then
					t3 = s71.selectedboss
				else
					t3 = "Cursed Captain"
				end
				t1.Selection = t3
				t1.Definition = t28
				t1.PlaceId = game.PlaceId
				t1.StartedAt = os.clock()
				t1.Phase = "Query"
				s89.BossRequest = t1
				s89.HopPending = true
				s89.BossNextHopAt = os.clock() + s86.RetrySeconds
				s86.SetStatus("Searching fresh API servers: " .. t1.Selection)
				task.spawn(function()
					local u2, u3 = xpcall(function()
						if s86.HopStillAllowed(t1) then
							local v7 = s86.FetchServers(t28.Slug)
							if s86.HopStillAllowed(t1) then
								local v9, v10 = s86.SelectServer(v7, t28)
								if v9 then
									local v11 = s38:FindFirstChild("__ServerBrowser")
									assert(v11 and v11:IsA("RemoteFunction"), "__ServerBrowser is unavailable")
									t1.JobId = v9
									s89.BossVisited[v9] = os.time()
									s89.BossVisited[game.JobId] = os.time()
									s105()
									if s86.HopStillAllowed(t1) then
										if s86.IsFreshServer(v10) then
											t1.Phase = "Teleport"
											t1.StartedAt = os.clock()
											s86.SetStatus("Hopping to " .. t1.Selection)
											assert(v11:InvokeServer("teleport", v9) ~= false, "Server rejected the teleport")
											return
										end
										return "API server expired; searching again in 3s"
									end
									return "Search cancelled"
								end
								return "No matching API server <120s; retrying in 3s"
							end
							return "Search cancelled"
						end
						return "Search cancelled"
					end, debug.traceback)
					if s89.Generation ~= s90 then
						return
					end
					if s89.BossRequest ~= t1 then
						return
					end
					if u2 and t1.Phase == "Teleport" then
						return
					end
					s89.BossRequest = nil
					s89.HopPending = false
					local u4 = s89
					local u8
					if u2 then
						u8 = u3 or "Search cancelled"
					else
						u8 = "Boss API/teleport failed"
					end
					u4.BossHopMessage = u8
					s89.BossNextHopAt = os.clock() + s86.RetrySeconds
					s86.SetStatus(s89.BossHopMessage)
					if u2 then
						return
					end
					local u4_1 = t1.Owner
					local u5
					if t1.Phase ~= "Teleport" then
						u5 = "APISearch"
					else
						u5 = "APITeleport"
					end
					s92(u3, u4_1, u5)
				end)
			end
			s86.Step = function()
				if s93("Boss") then
					local t10 = s86.Definitions[s71.selectedboss]
					if t10 then
						local t8 = s75.Character
						t8 = t8 and t8:FindFirstChildOfClass("Humanoid")
						if t8 and not (t8.Health <= 0) and s18() then
							if s103() then
								if s93("Boss") then
									if s104() ~= t10.Sea then
										s86.Cancel()
										s86.SetStatus(s71.selectedboss .. " requires Sea " .. t10.Sea)
										return
									end
									local t12 = s86.FindActive(t10)
									if t12 then
										if s89.BossRequest then
											s86.Cancel()
										end
										s89.BossMissingSince = nil
										s89.BossNextHopAt = 0
										if s86.EnterMirror(t10) then
											local t5 = t12.Parent and t12:FindFirstChildOfClass("Humanoid")
											if s93("Boss") then
												if t5 then
													if not (t5.Health <= 0) then
														local t5_1 = s86.SetStatus
														local t4_2
														if not ((t12.HumanoidRootPart.Position - s18().Position).Magnitude > 60) then
															t4_2 = "Fighting "
														else
															t4_2 = "Flying to "
														end
														t5_1(t4_2 .. s71.selectedboss)
														s147(t12)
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
									s143()
									local t4 = s86.FindIn(s38, t10)
									if t4 then
										if t10.Mirror then
											if s89.BossRequest then
												s86.Cancel()
											end
											s89.BossMissingSince = nil
											if not s86.EnterMirror(t10) then
												return
											end
										end
										if not ((t4.HumanoidRootPart.Position - s18().Position).Magnitude > 120) then
											if s89.BossRequest then
												s86.Cancel()
											end
											s117()
											s89.BossMissingSince = nil
											s86.SetStatus("Waiting for boss replication: " .. s71.selectedboss)
											return
										end
										if s89.BossRequest then
											s86.Cancel()
										end
										s89.BossMissingSince = nil
										s86.SetStatus("Approaching replicated boss: " .. s71.selectedboss)
										s116(t4.HumanoidRootPart.CFrame * CFrame.new(s77.OrderOffset))
										return
									end
									s86.ClearMirror()
									s117()
									s89.BossMissingSince = s89.BossMissingSince or os.clock()
									if not (os.clock() - s89.BossMissingSince < s86.MissingGrace) then
										if s71.autofarmbosshop ~= true then
											if s89.BossRequest then
												s86.Cancel()
											end
											s86.SetStatus("Waiting for " .. s71.selectedboss)
											return
										end
										if s86.HasProtectedItem() then
											s86.Cancel()
											s86.SetStatus("Hop paused: carrying a protected item")
											return
										end
										local t4_3 = s89.BossRequest
										if t4_3 then
											if not (s86.TeleportTimeout <= os.clock() - t4_3.StartedAt) then
												return
											end
											s89.BossRequest = nil
											s89.HopPending = false
											local t5_4 = s89
											local t4_7
											if t4_3.Phase ~= "Teleport" then
												t4_7 = "API request timed out"
											else
												t4_7 = "Teleport timed out"
											end
											t5_4.BossHopMessage = t4_7
											s89.BossNextHopAt = os.clock() + s86.RetrySeconds
											s86.SetStatus(s89.BossHopMessage)
											return
										end
										local t4_4 = os.clock()
										local t5_2 = s89.BossNextHopAt
										local t4_5
										if t5_2 then
											if not (t4_4 < t5_2) then
												t4_5 = s89.BossMissingSince
												if s89.BossHopDelaySince ~= t4_5 then
													s86.SetStatus("Boss spawn check complete; waiting 1.5s before hop")
													task.wait(1.5)
													if s93("Boss") then
														if s89.BossMissingSince ~= t4_5 then
															return
														end
														s89.BossHopDelaySince = t4_5
														return
													end
													return
												end
												s86.BeginHop(t10)
												return
											end
										elseif not (t4_4 < 0) then
											t4_5 = s89.BossMissingSince
											if s89.BossHopDelaySince ~= t4_5 then
												s86.SetStatus("Boss spawn check complete; waiting 1.5s before hop")
												task.wait(1.5)
												if s93("Boss") then
													if s89.BossMissingSince ~= t4_5 then
														return
													end
													s89.BossHopDelaySince = t4_5
													return
												end
												return
											end
											s86.BeginHop(t10)
											return
										end
										s86.SetStatus((s89.BossHopMessage or "Waiting for API retry") .. " (" .. math.ceil(s89.BossNextHopAt - os.clock()) .. "s)")
										return
									end
									s86.SetStatus("Checking boss spawn: " .. s71.selectedboss)
									return
								end
								return
							end
							return
						end
						s86.Cancel()
						s86.SetStatus("Waiting for character")
						return
					end
					s86.SetStatus("Invalid boss selection")
				end
			end
			local s150 = function()
				local t6 = s75:FindFirstChild("Data")
				t6 = t6 and t6:FindFirstChild("Fragments")
				assert(t6 and typeof(t6.Value) == "number", "Data.Fragments is unavailable")
				return t6.Value
			end
			local s151 = function()
				if s123() and s93("Cyborg") then
					if not (s150() < s77.MinLawFragments) then
						if not (os.clock() - (s89.LastRemote.BuyChip or 0) < 5) then
							s89.LastRemote.BuyChip = os.clock()
							local t5_1 = s98("BlackbeardReward", "Microchip", "2")
							s89.LastLawChipResponse = t5_1
							if s93("Cyborg") then
								if s99("Microchip") then
									s96("Cyborg: Law Microchip received; preparing summon")
									return
								end
								s96("Cyborg: waiting for Law Microchip (response " .. tostring(t5_1) .. ")")
								return
							end
							return
						end
						return
					end
					s70("Need at least 1000 Fragments; waiting before buying a Law Microchip.", "fragments", 5)
				end
			end
			local s152 = {
				Ectoplasm = {
					Sea = 2,
					Required = 250,
					Names = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" },
					Spawns = {
						CFrame.new(1198, 126, 32988),
						CFrame.new(917, 44, 32785),
						CFrame.new(916, 130, 33418),
						CFrame.new(917, 181, 33355),
					},
				},
				Bones = {
					Sea = 3,
					Required = 500,
					Names = { "Reborn Skeleton", "Demonic Soul", "Living Zombie", "Posessed Mummy" },
					Spawns = {
						CFrame.new(-8737, 143, 6035),
						CFrame.new(-9501, 172, 6036),
						CFrame.new(-10150, 140, 5930),
						CFrame.new(-9500, 6, 6100),
					},
				},
			}
			local s19 = { "Swamp", "Gravestones", "Ghost", "Trophies", "Pipes" }
			local s153 = {
				Grave = CFrame.new(-8654.314453125, 140.94990539550781, 6167.5283203125),
				Swamp = CFrame.new(-10171.7607421875, 138.62667846679688, 6008.0654296875),
				Gravestones = CFrame.new(-8761.4765625, 142.10487365722656, 6086.07861328125),
				Ghost = CFrame.new(-9755.6591796875, 271.06613159179688, 6290.61474609375),
				Lab = CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375),
			}
			local s20 = { "Segment6", "Segment2", "Segment8", "Segment9", "Segment5" }
			local s154 = {
				Segment1 = "Trophy1",
				Segment3 = "Trophy2",
				Segment4 = "Trophy3",
				Segment7 = "Trophy4",
				Segment10 = "Trophy5",
			}
			local s155 = {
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
			local s156 = function(arg1)
				return arg1:gsub(" %p?Lv%.? %d+%p?", ""):match("^%s*(.-)%s*$")
			end
			local s157 = function(t27)
				local t28 = workspace:FindFirstChild("Enemies")
				local t8 = s18()
				if t28 then
					if t8 then
						local t2 = s89.CombatFollow
						if t2 and t2.Owner == s89.ActiveWorkflow then
							local t2_1 = t2.Target
							if t2_1 and t2_1.Parent == t28 and s145(t2_1) and table.find(t27, s156(t2_1.Name)) then
								return t2_1
							end
						end
						local t6
						local t9
						for _, t2_2 in ipairs(t28:GetChildren()) do
							if s145(t2_2) and table.find(t27, s156(t2_2.Name)) then
								local t4 = (t2_2.HumanoidRootPart.Position - t8.Position).Magnitude
								if t6 then
									if t4 < t6 then
										t6 = t4
										t9 = t2_2
									end
								else
									t6 = t4
									t9 = t2_2
								end
							end
						end
						return t9
					end
					return nil
				end
				return nil
			end
			local s158
			local s159
			local s160 = function(arg1)
				if not arg1 and s89.InventoryCounts and os.clock() - (s89.InventoryReadAt or 0) < 1 then
					return s89.InventoryCounts
				end
				if not s158 then
					local t2_1 = s38:FindFirstChild("ItemReplicationService")
					local t3_1 = s38:FindFirstChild("ItemConfig")
					assert(t2_1 and t3_1, "ItemReplicationService/ItemConfig are unavailable")
					local t2_2 = require(t2_1)
					local t3_2 = require(t3_1)
					assert(type(t2_2.GetItems) == "function" and type(t2_2.KEYS) == "table" and type(t3_2.match) == "function", "Inventory API does not match the verified sources")
					s158 = t2_2
					s159 = t3_2
				end
				local t6 = s158:GetItems(s158.KEYS.QUANTITY)
				assert(type(t6) == "table", "ItemReplicationService:GetItems did not return a table")
				local t15 = {}
				for _, t3_3 in pairs(t6) do
					assert(type(t3_3.Value) == "number", "Inventory quantity is not numeric")
					if t3_3.Value > 0 then
						local t5_2, t6_1 = pcall(function()
							local u7 = s159.match(t3_3.ItemId)
							if type(u7) ~= "table" then
								return nil
							end
							if type(u7.asNullable) ~= "function" then
								if type(u7.unwrap) ~= "function" then
									return u7
								end
								return u7:unwrap()
							end
							return u7:asNullable()
						end)
						assert(t5_2 and type(t6_1) == "table", "Cannot resolve inventory ItemId " .. tostring(t3_3.ItemId))
						local t7_1
						if type(t6_1.Index) == "table" then
							t7_1 = t6_1.Index or {}
						else
							t7_1 = {}
						end
						local t8
						if type(t6_1.Display) == "table" then
							t8 = t6_1.Display or {}
						else
							t8 = {}
						end
						local t5_3 = { t7_1.StorageKey, t8.Name, t8.Title, t6_1.Name }
						local t6_2
						for t7_2 = 1, 4 do
							t6_2 = t5_3[t7_2]
							if type(t6_2) ~= "string" then
								t6_2 = nil
								continue
							end
							if t6_2 ~= "" then
								break
							end
							t6_2 = nil
						end
						assert(t6_2, "Inventory item name is unavailable for ItemId " .. tostring(t3_3.ItemId))
						t15[t6_2] = (t15[t6_2] or 0) + t3_3.Value
					end
				end
				s89.InventoryCounts = t15
				s89.InventoryReadAt = os.clock()
				return t15
			end
			s79.Canonical = function(t5)
				if type(t5) ~= "string" then
					return nil
				end
				local t5_1 = t5:gsub("^[Ss][Ww][Oo][Rr][Dd]%s*:%s*", ""):match("^%s*(.-)%s*$")
				if t5_1:lower() ~= "true triple katana" then
					if t5_1:lower() ~= "yama" then
						if t5_1:lower() ~= "tushita" then
							if t5_1:lower() ~= "cursed dual katana" then
								for t2_1, t3 in pairs(s79.Aliases) do
									if t2_1:lower() ~= t5_1:lower() then
										continue
									end
									return t3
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
			s79.SetStatus = function(t18)
				if s89.ActiveWorkflow ~= "CDK" then
					if s79.Status ~= t18 then
						s79.Status = t18
						print("[Teddy Hub][TTK] " .. t18)
						if s79.StatusChanged then
							s79.StatusChanged(t18)
							return
						end
						return
					end
					return
				end
				s85.SetStatus("CDK", t18)
			end
			s79.Cancel = function()
				s79.Epoch = s79.Epoch + 1
				if s79.Request then
					s89.HopPending = false
				end
				s79.Request = nil
				s79.NextHop = nil
				s79.WaitUntil = nil
				s89.TTKWeapon = nil
				if s89.ActiveWorkflow ~= "TTK" then
					return
				end
				s143()
				s117()
			end
			s79.Snapshot = function(arg1)
				local t1_1, t6_1, t7, exitTo, t8_1, t5_3, exitTo3, t5_2
				if arg1 or not s79.Cache then
					s79.Config = s79.Config or require(s38:WaitForChild("ItemConfig", 10))
					t1_1 = s38:FindFirstChild("Modules")
					if t1_1 then
						t1_1 = s38.Modules:FindFirstChild("Net")
						t1_1 = t1_1 and t1_1:FindFirstChild("RF/GetAllItemValues")
					end
					assert(t1_1 and t1_1:IsA("RemoteFunction"), "TTK inventory snapshot remote is unavailable")
					t6_1 = t1_1:InvokeServer()
					assert(type(t6_1) == "table", "TTK inventory snapshot is unavailable")
					t7 = { Owned = {}, Mastery = {}, Names = {} }
					exitTo = nil
					for _, t2_2 in pairs(t6_1) do
						if t2_2.Key == "IsOwned" or t2_2.Key == "Mastery" then
							exitTo = 1
							break
						end
					end
					if exitTo == 1 then
						t8_1 = s79.ItemNames[t2_2.ItemId]
						if t8_1 == nil then
							t5_3 = s79.Config.match(t2_2.ItemId):asNullable()
							t8_1 = t5_3 and t5_3.Index and t5_3.Index.StorageKey
							if s79.Canonical(t8_1) then
								t8_1 = t8_1 or false
							else
								t8_1 = false
							end
							s79.ItemNames[t2_2.ItemId] = t8_1
						end
						while true do
							exitTo3 = nil
							while true do
								t5_2 = s79.Canonical(t8_1)
								if t5_2 then
									t7.Names[t5_2] = t8_1
									if t2_2.Key == "IsOwned" and t2_2.Value == true then
										t7.Owned[t5_2] = true
									end
									if t2_2.Key ~= "Mastery" or type(t2_2.Value) ~= "number" then
										exitTo = nil
										for _, t2_2 in pairs(t6_1) do
											if t2_2.Key == "IsOwned" or t2_2.Key == "Mastery" then
												exitTo = 1
												break
											end
										end
										if exitTo == 1 then
											t8_1 = s79.ItemNames[t2_2.ItemId]
											if t8_1 ~= nil then
												continue
											end
											exitTo3 = 6
											break
										end
										exitTo3 = 5
										break
									end
									t7.Mastery[t5_2] = t2_2.Value
									exitTo = nil
									for _, t2_2 in pairs(t6_1) do
										if t2_2.Key == "IsOwned" or t2_2.Key == "Mastery" then
											exitTo = 1
											break
										end
									end
									if exitTo == 1 then
										t8_1 = s79.ItemNames[t2_2.ItemId]
										if t8_1 ~= nil then
											continue
										end
										exitTo3 = 4
										break
									end
									exitTo3 = 3
								else
									exitTo = nil
									for _, t2_2 in pairs(t6_1) do
										if t2_2.Key == "IsOwned" or t2_2.Key == "Mastery" then
											exitTo = 1
											break
										end
									end
									if exitTo == 1 then
										t8_1 = s79.ItemNames[t2_2.ItemId]
										if t8_1 ~= nil then
											continue
										end
										exitTo3 = 2
										break
									end
									exitTo3 = 1
								end
								break
							end
							if exitTo3 == 1 then
								s79.Cache = t7
								s79.ReadAt = os.clock()
								break
							end
							if exitTo3 == 2 then
								t5_3 = s79.Config.match(t2_2.ItemId):asNullable()
								t8_1 = t5_3 and t5_3.Index and t5_3.Index.StorageKey
								if s79.Canonical(t8_1) then
									t8_1 = t8_1 or false
								else
									t8_1 = false
								end
								s79.ItemNames[t2_2.ItemId] = t8_1
								continue
							end
							if exitTo3 == 3 then
								s79.Cache = t7
								s79.ReadAt = os.clock()
								break
							end
							if exitTo3 == 4 then
								t5_3 = s79.Config.match(t2_2.ItemId):asNullable()
								t8_1 = t5_3 and t5_3.Index and t5_3.Index.StorageKey
								if s79.Canonical(t8_1) then
									t8_1 = t8_1 or false
								else
									t8_1 = false
								end
								s79.ItemNames[t2_2.ItemId] = t8_1
								continue
							end
							if exitTo3 == 5 then
								s79.Cache = t7
								s79.ReadAt = os.clock()
								break
							end
							if exitTo3 ~= 6 then
								break
							end
							t5_3 = s79.Config.match(t2_2.ItemId):asNullable()
							t8_1 = t5_3 and t5_3.Index and t5_3.Index.StorageKey
							if s79.Canonical(t8_1) then
								t8_1 = t8_1 or false
							else
								t8_1 = false
							end
							s79.ItemNames[t2_2.ItemId] = t8_1
						end
					else
						s79.Cache = t7
						s79.ReadAt = os.clock()
					end
				elseif os.clock() - (s79.ReadAt or 0) >= 3 then
					s79.Config = s79.Config or require(s38:WaitForChild("ItemConfig", 10))
					t1_1 = s38:FindFirstChild("Modules")
					if t1_1 then
						t1_1 = s38.Modules:FindFirstChild("Net")
						t1_1 = t1_1 and t1_1:FindFirstChild("RF/GetAllItemValues")
					end
					assert(t1_1 and t1_1:IsA("RemoteFunction"), "TTK inventory snapshot remote is unavailable")
					t6_1 = t1_1:InvokeServer()
					assert(type(t6_1) == "table", "TTK inventory snapshot is unavailable")
					t7 = { Owned = {}, Mastery = {}, Names = {} }
					local exitTo2
					for _, t2_2 in pairs(t6_1) do
						if t2_2.Key == "IsOwned" or t2_2.Key == "Mastery" then
							t8_1 = s79.ItemNames[t2_2.ItemId]
							if t8_1 ~= nil then
								t5_2 = s79.Canonical(t8_1)
								if t5_2 then
									t7.Names[t5_2] = t8_1
									if t2_2.Key == "IsOwned" and t2_2.Value == true then
										t7.Owned[t5_2] = true
									end
									if t2_2.Key == "Mastery" and type(t2_2.Value) == "number" then
										t7.Mastery[t5_2] = t2_2.Value
									end
								end
							else
								t5_3 = s79.Config.match(t2_2.ItemId):asNullable()
								t8_1 = t5_3 and t5_3.Index and t5_3.Index.StorageKey
								if s79.Canonical(t8_1) then
									if t8_1 then
										s79.ItemNames[t2_2.ItemId] = t8_1
										t5_2 = s79.Canonical(t8_1)
										if t5_2 then
											t7.Names[t5_2] = t8_1
											if t2_2.Key == "IsOwned" and t2_2.Value == true then
												t7.Owned[t5_2] = true
											end
											if t2_2.Key == "Mastery" and type(t2_2.Value) == "number" then
												t7.Mastery[t5_2] = t2_2.Value
											end
										end
									else
										exitTo2 = 1
										break
									end
								else
									t8_1 = false
									s79.ItemNames[t2_2.ItemId] = t8_1
									t5_2 = s79.Canonical(t8_1)
									if t5_2 then
										t7.Names[t5_2] = t8_1
										if t2_2.Key == "IsOwned" and t2_2.Value == true then
											t7.Owned[t5_2] = true
										end
										if t2_2.Key == "Mastery" and type(t2_2.Value) == "number" then
											t7.Mastery[t5_2] = t2_2.Value
										end
									end
								end
							end
						end
					end
					if exitTo2 == 1 then
						t8_1 = false
						s79.ItemNames[t2_2.ItemId] = t8_1
						while true do
							exitTo3 = nil
							while true do
								t5_2 = s79.Canonical(t8_1)
								if t5_2 then
									t7.Names[t5_2] = t8_1
									if t2_2.Key == "IsOwned" and t2_2.Value == true then
										t7.Owned[t5_2] = true
									end
									if t2_2.Key ~= "Mastery" or type(t2_2.Value) ~= "number" then
										exitTo = nil
										for _, t2_2 in pairs(t6_1) do
											if t2_2.Key == "IsOwned" or t2_2.Key == "Mastery" then
												exitTo = 1
												break
											end
										end
										if exitTo == 1 then
											t8_1 = s79.ItemNames[t2_2.ItemId]
											if t8_1 ~= nil then
												continue
											end
											exitTo3 = 6
											break
										end
										exitTo3 = 5
										break
									end
									t7.Mastery[t5_2] = t2_2.Value
									exitTo = nil
									for _, t2_2 in pairs(t6_1) do
										if t2_2.Key == "IsOwned" or t2_2.Key == "Mastery" then
											exitTo = 1
											break
										end
									end
									if exitTo == 1 then
										t8_1 = s79.ItemNames[t2_2.ItemId]
										if t8_1 ~= nil then
											continue
										end
										exitTo3 = 4
										break
									end
									exitTo3 = 3
								else
									exitTo = nil
									for _, t2_2 in pairs(t6_1) do
										if t2_2.Key == "IsOwned" or t2_2.Key == "Mastery" then
											exitTo = 1
											break
										end
									end
									if exitTo == 1 then
										t8_1 = s79.ItemNames[t2_2.ItemId]
										if t8_1 ~= nil then
											continue
										end
										exitTo3 = 2
										break
									end
									exitTo3 = 1
								end
								break
							end
							if exitTo3 == 1 then
								s79.Cache = t7
								s79.ReadAt = os.clock()
								break
							end
							if exitTo3 == 2 then
								t5_3 = s79.Config.match(t2_2.ItemId):asNullable()
								t8_1 = t5_3 and t5_3.Index and t5_3.Index.StorageKey
								if s79.Canonical(t8_1) then
									t8_1 = t8_1 or false
								else
									t8_1 = false
								end
								s79.ItemNames[t2_2.ItemId] = t8_1
								continue
							end
							if exitTo3 == 3 then
								s79.Cache = t7
								s79.ReadAt = os.clock()
								break
							end
							if exitTo3 == 4 then
								t5_3 = s79.Config.match(t2_2.ItemId):asNullable()
								t8_1 = t5_3 and t5_3.Index and t5_3.Index.StorageKey
								if s79.Canonical(t8_1) then
									t8_1 = t8_1 or false
								else
									t8_1 = false
								end
								s79.ItemNames[t2_2.ItemId] = t8_1
								continue
							end
							if exitTo3 == 5 then
								s79.Cache = t7
								s79.ReadAt = os.clock()
								break
							end
							if exitTo3 ~= 6 then
								break
							end
							t5_3 = s79.Config.match(t2_2.ItemId):asNullable()
							t8_1 = t5_3 and t5_3.Index and t5_3.Index.StorageKey
							if s79.Canonical(t8_1) then
								t8_1 = t8_1 or false
							else
								t8_1 = false
							end
							s79.ItemNames[t2_2.ItemId] = t8_1
						end
					else
						s79.Cache = t7
						s79.ReadAt = os.clock()
					end
				end
				local t14 = s79.Cache
				for _, t6 in pairs({ Character = s75.Character, Backpack = s75:FindFirstChild("Backpack") }) do
					for _, t9 in ipairs(t6:GetChildren()) do
						if t9:IsA("Tool") then
							local t20_1 = s79.Canonical(t9.Name)
							if t20_1 then
								t14.Owned[t20_1] = true
								t14.Names[t20_1] = t9.Name
								local t21 = t9:FindFirstChild("Level")
								if t21 and type(t21.Value) == "number" then
									t14.Mastery[t20_1] = math.max(t21.Value, t14.Mastery[t20_1] or 0)
								end
							end
						end
					end
				end
				return t14
			end
			s79.PreferredTraining = function(t30)
				local t1 = s79.Training
				if t1 and t30.Owned[t1] and (t30.Mastery[t1] or 0) < s79.RequiredMastery then
					return t1
				end
				local t7 = s75.Character
				if t7 then
					local t7_1 = t7:FindFirstChildOfClass("Tool")
					if t7_1 then
						local t7_2 = s79.Canonical(t7_1.Name)
						if t7_2 and table.find(s79.Swords, t7_2) and t30.Owned[t7_2] and (t30.Mastery[t7_2] or 0) < s79.RequiredMastery then
							return t7_2
						end
					end
				end
			end
			s79.Plan = function(t18, t19, t20, t21)
				if t18.Owned["True Triple Katana"] then
					return "Complete"
				end
				for _, t2 in ipairs(s79.Swords) do
					if t18.Owned[t2] then
						continue
					end
					if not (t19 < s79.SwordPrice) then
						return "Buy", t2
					end
					return "Money", s79.SwordPrice
				end
				local t8 = {}
				for _, t5 in ipairs(s79.Swords) do
					if (t18.Mastery[t5] or 0) < s79.RequiredMastery then
						t8[#t8 + 1] = t5
					end
				end
				if not (#t8 > 0) then
					if not (t19 < s79.CraftPrice) then
						return "Craft"
					end
					return "Money", s79.CraftPrice
				end
				if table.find(t8, t20) then
					return "Mastery", t20
				end
				return "Mastery", t8[(t21 or math.random)(1, #t8)]
			end
			s79.SelectServer = function(t31, t32)
				local t6 = os.time()
				for t1, t2 in pairs(s89.BossVisited) do
					if type(t2) ~= "number" then
						s89.BossVisited[t1] = nil
					elseif s86.VisitedSeconds <= t6 - t2 then
						s89.BossVisited[t1] = nil
					end
				end
				for _, t5 in ipairs(t31) do
					if type(t5) ~= "table" then
						continue
					end
					local t3 = s79.Canonical(t5.name)
					local t7 = s86.ReadJobId(t5.Jobid or t5.Job_id or t5.jobId or t5.JobId or t5.jobid or t5.id)
					local t8 = tonumber(t5.place_id or t5.placeId or t5.PlaceId or t5.placeid)
					local t10 = tonumber(t5.playing)
					local t11 = tonumber(t5.maxPlayers)
					if type(t5.players) == "string" then
						local t33, t34 = t5.players:match("^(%d+)%s*/%s*(%d+)$")
						t10 = tonumber(t33) or t10
						t11 = tonumber(t34) or t11
					end
					if t3 and t3 ~= "True Triple Katana" and not t32.Owned[t3] and t7 and t7 ~= game.JobId and not s89.BossVisited[t7] then
						if t8 then
							if t8 ~= game.PlaceId then
								continue
							end
							if t10 then
								if t11 then
									if not (t10 < t11) then
										continue
									end
									return t7, t3
								end
								return t7, t3
							end
							return t7, t3
						end
						if t10 then
							if t11 then
								if not (t10 < t11) then
									continue
								end
								return t7, t3
							end
							return t7, t3
						end
						return t7, t3
					end
				end
			end
			s79.HopAllowed = function(t25)
				local t3 = s75.Character
				t3 = t3 and t3:FindFirstChildOfClass("Humanoid")
				local t1 = s93("TTK")
				if t1 then
					local t1_1 = t25.Epoch == s79.Epoch
					if t1_1 then
						local t1_2 = s79.Request == t25
						if t1_2 then
							local t1_3 = t25.PlaceId == game.PlaceId
							if t1_3 then
								local t1_4 = s104() == 2
								if t1_4 then
									if t3 then
										t3 = t3.Health > 0
										if t3 then
											t3 = s75.Data.Beli.Value >= s79.SwordPrice
											if t3 then
												return not s86.HasProtectedItem()
											end
										end
									end
									return t3
								end
								return t1_4
							end
							return t1_3
						end
						return t1_2
					end
					return t1_1
				end
				return t1
			end
			s79.Hop = function()
				if s86.SupportsApi("sword") then
					if s79.Request then
						if not (s86.TeleportTimeout <= os.clock() - s79.Request.Started) then
							return
						end
						s79.Epoch = s79.Epoch + 1
						s79.Request = nil
						s89.HopPending = false
						s79.NextHop = os.clock() + s86.RetrySeconds
						s79.SetStatus("Sword API/teleport timeout; retrying")
						return
					end
					local t1 = os.clock()
					local t2 = s79.NextHop
					if t2 then
						if t1 < t2 then
							return
						end
					elseif t1 < 0 then
						return
					end
					local t1_1 = { Epoch = s79.Epoch, PlaceId = game.PlaceId, Started = os.clock() }
					s79.Request = t1_1
					s89.HopPending = true
					s79.SetStatus("Searching sword API for missing legendary swords")
					task.spawn(function()
						local u2, u3 = xpcall(function()
							local v7 = s86.FetchServers("sword")
							if s79.HopAllowed(t1_1) then
								local v11 = s79.Snapshot(true)
								if s79.HopAllowed(t1_1) then
									local v9, v10 = s79.SelectServer(v7, v11)
									if v9 then
										local v6 = s79.Canonical(s98("LegendarySwordDealer", "1"))
										if v6 and not v11.Owned[v6] then
											return "Missing sword found in current server"
										end
										if s79.HopAllowed(t1_1) then
											local v11_1 = s38:FindFirstChild("__ServerBrowser")
											assert(v11_1 and v11_1:IsA("RemoteFunction"), "Sword server browser is unavailable")
											s89.BossVisited[v9] = os.time()
											s89.BossVisited[game.JobId] = os.time()
											s105()
											if s79.HopAllowed(t1_1) then
												t1_1.Teleport = true
												t1_1.Started = os.clock()
												s79.SetStatus("Hopping for " .. v10)
												assert(v11_1:InvokeServer("teleport", v9) ~= false, "Sword server teleport rejected")
												return
											end
											return "Sword search cancelled"
										end
										return "Sword search cancelled"
									end
									return "No API server for a missing sword; retrying"
								end
								return "Sword search cancelled"
							end
							return "Sword search cancelled"
						end, debug.traceback)
						if s89.Generation ~= s90 then
							return
						end
						if s79.Request ~= t1_1 then
							return
						end
						if u2 and t1_1.Teleport then
							return
						end
						s79.Request = nil
						s89.HopPending = false
						s79.NextHop = os.clock() + s86.RetrySeconds
						local u4 = s79.SetStatus
						local u5
						if u2 then
							u5 = u3 or "Sword search cancelled"
						else
							u5 = "Sword API error; see console"
						end
						u4(u5)
						if u2 then
							return
						end
						s92(u3, "TTK", "SwordHop")
					end)
					return
				end
				s79.SetStatus(s86.UnsupportedApiMessage)
			end
			s79.EnsureSword = function(arg1, t29)
				local t1 = arg1.Names[t29] or t29
				s89.TTKWeapon = t1
				if s99(t1) then
					return s100(t1)
				end
				s143()
				if os.clock() - (s79.LastLoad or 0) >= 2 then
					s79.LastLoad = os.clock()
					s98("LoadItem", t1)
				end
				s79.SetStatus("Loading mastery sword: " .. t1)
				return false
			end
			s79.BonesQuest = function(t36)
				if not (t36 >= 2050) then
					if not (t36 >= 2025) then
						if not (t36 >= 2000) then
							if not (t36 >= 1975) then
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
			s79.AcceptBonesQuest = function()
				local t10, t11, t13, t15 = s79.BonesQuest(s75.Data.Level.Value)
				if t10 then
					local t7_1 = s38:FindFirstChild("GuideModule")
					local t17, t17_1, t4_7, t9, t4_8, t4_2, t4_4, t4_5, t6_3
					if t7_1 then
						local t7_2 = t7_1:FindFirstChild("GuideData")
						if t7_2 then
							s79.GuideData = s79.GuideData or require(t7_2)
							assert(type(s79.GuideData.Data) == "table", "Native quest data is unavailable")
							local t4_3 = s79.GuideData.Data.QuestData
							t17 = t4_3 ~= nil
							if t17 then
								assert(type(t4_3) == "table" and type(t4_3.Info) == "table", "Native quest objective is unavailable")
								if t4_3.InternalQuestName ~= t10 then
									s143()
									if not (os.clock() - (s79.LastQuest or 0) >= 2) then
										return
									end
									s79.LastQuest = os.clock()
									s98("AbandonQuest")
									return
									t17_1 = s18()
									if t17_1 then
										t4_7 = workspace:FindFirstChild("NPCs")
										if t10 ~= "HauntedQuest2" then
											t9 = "Haunted Castle Quest Giver 1"
										else
											t9 = "Haunted Castle Quest Giver 2"
										end
										if t4_7 then
											t4_8 = t4_7:FindFirstChild(t9)
											if t4_8 and t4_8:IsA("Model") then
												t15 = t4_8:GetPivot() * CFrame.new(0, 0, -3)
											end
										end
										s79.SetStatus("Accepting Bones quest: " .. t13)
										if not ((t17_1.Position - t15.Position).Magnitude > 5) then
											s117()
											if not (os.clock() - (s79.LastQuest or 0) >= 2) then
												return
											end
											s79.LastQuest = os.clock()
											s98("StartQuest", t10, t11)
											return
										end
										s116(t15)
										return
									end
									return
								end
								if t4_3.Info.Name ~= t13 then
									if type(t4_3.Info.Task) ~= "table" or t4_3.Info.Task[t13] == nil then
										s143()
										if not (os.clock() - (s79.LastQuest or 0) >= 2) then
											return
										end
										s79.LastQuest = os.clock()
										s98("AbandonQuest")
										return
										t17_1 = s18()
										if t17_1 then
											t4_7 = workspace:FindFirstChild("NPCs")
											if t10 ~= "HauntedQuest2" then
												t9 = "Haunted Castle Quest Giver 1"
											else
												t9 = "Haunted Castle Quest Giver 2"
											end
											if t4_7 then
												t4_8 = t4_7:FindFirstChild(t9)
												if t4_8 and t4_8:IsA("Model") then
													t15 = t4_8:GetPivot() * CFrame.new(0, 0, -3)
												end
											end
											s79.SetStatus("Accepting Bones quest: " .. t13)
											if not ((t17_1.Position - t15.Position).Magnitude > 5) then
												s117()
												if not (os.clock() - (s79.LastQuest or 0) >= 2) then
													return
												end
												s79.LastQuest = os.clock()
												s98("StartQuest", t10, t11)
												return
											end
											s116(t15)
											return
										end
										return
									end
									return t13, t15
								end
								return t13, t15
							end
							s143()
							if t17 then
								if not (os.clock() - (s79.LastQuest or 0) >= 2) then
									return
								end
								s79.LastQuest = os.clock()
								s98("AbandonQuest")
								return
							end
							t17_1 = s18()
							if t17_1 then
								t4_7 = workspace:FindFirstChild("NPCs")
								if t10 ~= "HauntedQuest2" then
									t9 = "Haunted Castle Quest Giver 1"
								else
									t9 = "Haunted Castle Quest Giver 2"
								end
								if t4_7 then
									t4_8 = t4_7:FindFirstChild(t9)
									if t4_8 and t4_8:IsA("Model") then
										t15 = t4_8:GetPivot() * CFrame.new(0, 0, -3)
									end
								end
								s79.SetStatus("Accepting Bones quest: " .. t13)
								if not ((t17_1.Position - t15.Position).Magnitude > 5) then
									s117()
									if not (os.clock() - (s79.LastQuest or 0) >= 2) then
										return
									end
									s79.LastQuest = os.clock()
									s98("StartQuest", t10, t11)
									return
								end
								s116(t15)
								return
							end
							return
						end
						if s75:FindFirstChild("PlayerGui") then
							t4_2 = s75.PlayerGui:FindFirstChild("Main")
							if t4_2 then
								t4_4 = t4_2:FindFirstChild("Quest")
								if t4_4 then
									t17 = t4_4.Visible
									if t17 then
										t4_5 = t4_4:FindFirstChild("Container")
										if t4_5 then
											t4_5 = t4_5:FindFirstChild("QuestTitle")
											t4_5 = t4_5 and t4_5:FindFirstChild("Title")
										end
										if t4_5 and t4_5:IsA("TextLabel") then
											t6_3 = t4_5.Text:gsub("<[^>]*>", ""):lower()
											if t6_3 ~= "" then
												if t6_3:find(t13:lower(), 1, true) ~= nil then
													return t13, t15
												end
												s143()
												if not (os.clock() - (s79.LastQuest or 0) >= 2) then
													return
												end
												s79.LastQuest = os.clock()
												s98("AbandonQuest")
												return
												t17_1 = s18()
												if t17_1 then
													t4_7 = workspace:FindFirstChild("NPCs")
													if t10 ~= "HauntedQuest2" then
														t9 = "Haunted Castle Quest Giver 1"
													else
														t9 = "Haunted Castle Quest Giver 2"
													end
													if t4_7 then
														t4_8 = t4_7:FindFirstChild(t9)
														if t4_8 and t4_8:IsA("Model") then
															t15 = t4_8:GetPivot() * CFrame.new(0, 0, -3)
														end
													end
													s79.SetStatus("Accepting Bones quest: " .. t13)
													if not ((t17_1.Position - t15.Position).Magnitude > 5) then
														s117()
														if not (os.clock() - (s79.LastQuest or 0) >= 2) then
															return
														end
														s79.LastQuest = os.clock()
														s98("StartQuest", t10, t11)
														return
													end
													s116(t15)
													return
												end
												return
											end
											s79.SetStatus("Waiting for quest objective text")
											s143()
											return
										end
										s79.SetStatus("Waiting for quest objective UI")
										s143()
										return
									end
									s143()
									if t17 then
										if not (os.clock() - (s79.LastQuest or 0) >= 2) then
											return
										end
										s79.LastQuest = os.clock()
										s98("AbandonQuest")
										return
									end
									t17_1 = s18()
									if t17_1 then
										t4_7 = workspace:FindFirstChild("NPCs")
										if t10 ~= "HauntedQuest2" then
											t9 = "Haunted Castle Quest Giver 1"
										else
											t9 = "Haunted Castle Quest Giver 2"
										end
										if t4_7 then
											t4_8 = t4_7:FindFirstChild(t9)
											if t4_8 and t4_8:IsA("Model") then
												t15 = t4_8:GetPivot() * CFrame.new(0, 0, -3)
											end
										end
										s79.SetStatus("Accepting Bones quest: " .. t13)
										if not ((t17_1.Position - t15.Position).Magnitude > 5) then
											s117()
											if not (os.clock() - (s79.LastQuest or 0) >= 2) then
												return
											end
											s79.LastQuest = os.clock()
											s98("StartQuest", t10, t11)
											return
										end
										s116(t15)
										return
									end
									return
								end
							end
						end
						s79.SetStatus("Waiting for quest UI")
						return
					end
					if s75:FindFirstChild("PlayerGui") then
						t4_2 = s75.PlayerGui:FindFirstChild("Main")
						if t4_2 then
							t4_4 = t4_2:FindFirstChild("Quest")
							if t4_4 then
								t17 = t4_4.Visible
								if t17 then
									t4_5 = t4_4:FindFirstChild("Container")
									if t4_5 then
										t4_5 = t4_5:FindFirstChild("QuestTitle")
										t4_5 = t4_5 and t4_5:FindFirstChild("Title")
									end
									if t4_5 and t4_5:IsA("TextLabel") then
										t6_3 = t4_5.Text:gsub("<[^>]*>", ""):lower()
										if t6_3 ~= "" then
											if t6_3:find(t13:lower(), 1, true) ~= nil then
												return t13, t15
											end
											s143()
											if not (os.clock() - (s79.LastQuest or 0) >= 2) then
												return
											end
											s79.LastQuest = os.clock()
											s98("AbandonQuest")
											return
											t17_1 = s18()
											if t17_1 then
												t4_7 = workspace:FindFirstChild("NPCs")
												if t10 ~= "HauntedQuest2" then
													t9 = "Haunted Castle Quest Giver 1"
												else
													t9 = "Haunted Castle Quest Giver 2"
												end
												if t4_7 then
													t4_8 = t4_7:FindFirstChild(t9)
													if t4_8 and t4_8:IsA("Model") then
														t15 = t4_8:GetPivot() * CFrame.new(0, 0, -3)
													end
												end
												s79.SetStatus("Accepting Bones quest: " .. t13)
												if not ((t17_1.Position - t15.Position).Magnitude > 5) then
													s117()
													if not (os.clock() - (s79.LastQuest or 0) >= 2) then
														return
													end
													s79.LastQuest = os.clock()
													s98("StartQuest", t10, t11)
													return
												end
												s116(t15)
												return
											end
											return
										end
										s79.SetStatus("Waiting for quest objective text")
										s143()
										return
									end
									s79.SetStatus("Waiting for quest objective UI")
									s143()
									return
								end
								s143()
								if t17 then
									if not (os.clock() - (s79.LastQuest or 0) >= 2) then
										return
									end
									s79.LastQuest = os.clock()
									s98("AbandonQuest")
									return
								end
								t17_1 = s18()
								if t17_1 then
									t4_7 = workspace:FindFirstChild("NPCs")
									if t10 ~= "HauntedQuest2" then
										t9 = "Haunted Castle Quest Giver 1"
									else
										t9 = "Haunted Castle Quest Giver 2"
									end
									if t4_7 then
										t4_8 = t4_7:FindFirstChild(t9)
										if t4_8 and t4_8:IsA("Model") then
											t15 = t4_8:GetPivot() * CFrame.new(0, 0, -3)
										end
									end
									s79.SetStatus("Accepting Bones quest: " .. t13)
									if not ((t17_1.Position - t15.Position).Magnitude > 5) then
										s117()
										if not (os.clock() - (s79.LastQuest or 0) >= 2) then
											return
										end
										s79.LastQuest = os.clock()
										s98("StartQuest", t10, t11)
										return
									end
									s116(t15)
									return
								end
								return
							end
						end
					end
					s79.SetStatus("Waiting for quest UI")
					return
				end
				s79.SetStatus("Bones quests require level 1975 or higher")
			end
			s79.FarmBones = function(t28, t29, t30, t31, t32)
				local t7 = t31 or "TTK"
				local t3 = function()
					if t29 then
						if t32 ~= "Bones" then
							local u2 = s79.Snapshot()
							local u5
							if t7 ~= "CDK" then
								u5 = s79.RequiredMastery
							else
								u5 = s85.CDK.RequiredMastery or s79.RequiredMastery
							end
							return (tonumber(u2.Mastery[t29]) or 0) >= u5
						end
						return false
					end
					return false
				end
				if t3() then
					s143()
					s117()
					return
				end
				if s107() then
					if t29 and not s79.EnsureSword(t28, t29) then
						return
					end
					if s93(t7) then
						local t8 = s79.AcceptBonesQuest()
						if t8 and s93(t7) then
							if t3() then
								s143()
								s117()
								return
							end
							if t32 ~= "Bones" then
								if t29 then
									local t2 = s79.SetStatus
									local t6_1 = tostring(t28.Mastery[t29] or "?")
									local t10 = tostring
									local t11
									if t7 ~= "CDK" then
										t11 = 300
									else
										t11 = 350
									end
									t2("Bones mastery: " .. t29 .. " " .. t6_1 .. "/" .. t10(t11))
								else
									s79.SetStatus("Bones + quest Beli: " .. tostring(s75.Data.Beli.Value) .. "/" .. tostring(t30))
								end
							else
								s85.SetStatus(t7, "Evil trial 3: farming Bones for Hallow Essence")
							end
							local t2_1 = s157(s79.BonesMobs)
							if t2_1 then
								s147(t2_1)
								return
							end
							s143()
							s116(({
								["Reborn Skeleton"] = CFrame.new(-8737, 143, 6035),
								["Living Zombie"] = CFrame.new(-10150, 140, 5930),
								["Demonic Soul"] = CFrame.new(-9501, 172, 6036),
								["Posessed Mummy"] = CFrame.new(-9500, 6, 6100),
							})[t8] + Vector3.new(0, 18, 0))
						end
					end
				end
			end
			s79.Buy = function(t25)
				if not s106() then
					return
				end
				if s79.Request then
					s79.Hop(t25)
					return
				end
				if os.clock() - (s79.LastDealer or 0) < 2 then
					return
				end
				s79.LastDealer = os.clock()
				local t1_1 = s79.Canonical(s98("LegendarySwordDealer", "1"))
				if s93("TTK") then
					if t1_1 and t1_1 ~= "True Triple Katana" and not t25.Owned[t1_1] and s79.SwordPrice <= s75.Data.Beli.Value then
						s79.SetStatus("Buying missing legendary sword: " .. t1_1)
						local t1_2 = s98("LegendarySwordDealer", "2")
						print("[Teddy Hub][TTK] Dealer response: " .. tostring(t1_2))
						s79.ReadAt = -math.huge
						s79.WaitUntil = os.clock() + 4
						return
					end
					s79.Hop(t25)
				end
			end
			s79.Complete = function()
				s79.Cancel()
				s79.Training = nil
				s89.TTKCompleted = true
				s79.SetStatus("Completed: True Triple Katana owned")
			end
			s79.Step = function()
				if s93("TTK") then
					local t11 = s79.Snapshot()
					if s93("TTK") then
						local t7, t9 = s79.Plan(t11, s75.Data.Beli.Value, s79.PreferredTraining(t11))
						if t7 ~= "Complete" then
							if s79.WaitUntil and os.clock() < s79.WaitUntil then
								return
							end
							if s86.HasProtectedItem() then
								s79.SetStatus("Paused: carrying a protected item")
								s143()
								s117()
								return
							end
							local t4 = s18()
							local t3_1 = s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
							if t4 and t3_1 and not (t3_1.Health <= 0) then
								if t7 ~= "Mastery" then
									s89.TTKWeapon = nil
									s79.Training = nil
									if t7 ~= "Buy" then
										if s79.Request then
											s79.Cancel()
										end
										if t7 == "Money" then
											s79.FarmBones(t11, nil, t9)
											return
										end
									end
								else
									if s79.Request then
										s79.Cancel()
									end
									if t7 == "Money" then
										s79.FarmBones(t11, nil, t9)
										return
									end
								end
								if t7 ~= "Buy" then
									if t7 ~= "Mastery" then
										if t7 == "Craft" then
											s143()
											s117()
											if not s106() then
												return
											end
											if os.clock() - (s79.LastCraft or 0) < 5 then
												return
											end
											s79.LastCraft = os.clock()
											local t2_2 = s98("MysteriousMan", "1")
											if not s93("TTK") then
												return
											end
											if t2_2 == -1 then
												s79.Complete()
												return
											end
											if t2_2 ~= 0 then
												s79.ReadAt = -math.huge
												s79.SetStatus("Server has not confirmed TTK mastery requirements")
												return
											end
											if s75.Data.Beli.Value < s79.CraftPrice then
												return
											end
											s79.SetStatus("Crafting True Triple Katana")
											local t2_3 = s98("MysteriousMan", "2")
											print("[Teddy Hub][TTK] Craft response: " .. tostring(t2_3))
											s79.ReadAt = -math.huge
											s79.WaitUntil = os.clock() + 3
										end
										return
									end
									if s79.Training ~= t9 then
										s143()
										s117()
										s79.Training = t9
										s79.LastLoad = -math.huge
									end
									s79.FarmBones(t11, t9)
									return
								end
								s143()
								s117()
								s79.Buy(t11)
								return
							end
							s79.SetStatus("Waiting for character")
							return
						end
						s79.Complete()
					end
				end
			end
			s85.SetStatus = function(t10, t11)
				local t2 = s85.States[t10]
				if t2.Status ~= t11 then
					t2.Status = t11
					print("[Teddy Hub][" .. t10 .. "] " .. t11)
					if t2.StatusChanged then
						t2.StatusChanged(t11)
					end
				end
			end
			s85.Cancel = function(t14)
				local t2 = s85.States[t14]
				t2.Epoch = t2.Epoch + 1
				if t2.Request then
					s89.HopPending = false
				end
				t2.Request = nil
				t2.NextHop = nil
				t2.MissingSince = nil
				if t14 == "CDK" then
					s85.CDK.ClearDamage()
					t2.Final = nil
					s89.TTKWeapon = nil
				end
				if s89.ActiveWorkflow ~= t14 then
					return
				end
				s143()
				s117()
			end
			s85.Complete = function(t24)
				s85.Cancel(t24)
				s85.States[t24].Completed = true
				s85.SetStatus(t24, "Completed: " .. (s85.States[t24].InventoryKey or t24) .. " owned")
			end
			s85.FindLive = function(t31)
				local t1 = s157(t31)
				if t1 then
					return t1
				end
				local t1_1 = workspace:FindFirstChild("_WorldOrigin")
				local t4 = pairs
				local t5 = {
					Characters = workspace:FindFirstChild("Characters"),
					Origin = t1_1 and t1_1:FindFirstChild("Enemies"),
					World = workspace,
				}
				for _, t2 in t4(t5) do
					local t4_1 = s86.FindIn(t2, { Names = t31 })
					if t4_1 then
						return t4_1
					end
				end
			end
			s85.FindHint = function(arg1)
				return s86.FindIn(s38, { Names = arg1 })
			end
			s85.QuestData = function()
				local t6 = s38:FindFirstChild("GuideModule")
				t6 = t6 and t6:FindFirstChild("GuideData")
				assert(t6, "Native GuideData is unavailable")
				s79.GuideData = s79.GuideData or require(t6)
				assert(type(s79.GuideData.Data) == "table", "Native quest state is unavailable")
				return s79.GuideData.Data.QuestData
			end
			s85.QuestMatches = function(t32, t33)
				if type(t32) ~= "table" then
					return false
				end
				if type(t32.Info) ~= "table" then
					return false
				end
				local t6 = s156(t33):lower()
				if s156(tostring(t32.Info.Name or "")):lower() ~= t6 then
					local t4 = pairs
					local t5
					if type(t32.Info.Task) ~= "table" then
						t5 = {}
					else
						t5 = t32.Info.Task or {}
					end
					for t1_1 in t4(t5) do
						if s156(tostring(t1_1)):lower() ~= t6 then
							continue
						end
						return true
					end
					return false
				end
				return true
			end
			s85.EliteProgress = function(arg1)
				local t5 = s85.States.Yama
				local t1
				if arg1 or not t5.Progress then
					t1 = s98("EliteHunter", "Progress")
					assert(type(t1) == "number", "Elite Hunter progress is unavailable")
					t5.Progress = t1
					t5.ProgressAt = os.clock()
				elseif os.clock() - (t5.ProgressAt or 0) >= 2 then
					t1 = s98("EliteHunter", "Progress")
					assert(type(t1) == "number", "Elite Hunter progress is unavailable")
					t5.Progress = t1
					t5.ProgressAt = os.clock()
					return t5.Progress
				end
				return t5.Progress
			end
			s85.TushitaProgress = function(arg1)
				local t1 = s85.States.Tushita
				local t2
				if arg1 or not t1.Progress then
					t2 = s98("TushitaProgress")
					assert(type(t2) == "table" and type(t2.OpenedDoor) == "boolean" and type(t2.Torches) == "table", "Tushita progress is unavailable")
					t1.Progress = t2
					t1.ProgressAt = os.clock()
				elseif os.clock() - (t1.ProgressAt or 0) >= 2 then
					t2 = s98("TushitaProgress")
					assert(type(t2) == "table" and type(t2.OpenedDoor) == "boolean" and type(t2.Torches) == "table", "Tushita progress is unavailable")
					t1.Progress = t2
					t1.ProgressAt = os.clock()
				end
				return t1.Progress
			end
			s85.MapPart = function(t10, t11)
				local t17 = t10 .. ":" .. tostring(t11)
				local t2 = s85.PartCache[t17]
				if t2 and os.clock() - t2.At < 1 then
					return t2.Part
				end
				local t13 = workspace:FindFirstChild("Map")
				if t13 then
					for _, t3_1 in ipairs(t13:GetDescendants()) do
						if t3_1.Name ~= t10 or not (t3_1:IsA("BasePart") and (t3_1.Position - t11).Magnitude < 2) then
							continue
						end
						s85.PartCache[t17] = { Part = t3_1, At = os.clock() }
						return t3_1
					end
				end
				local t3 = s71.getnilinstances or getnilinstances
				if type(t3) == "function" then
					for _, t7 in ipairs(t3()) do
						if t7.Name ~= t10 or not (t7:IsA("BasePart") and (t7.Position - t11).Magnitude < 2) then
							continue
						end
						s85.PartCache[t17] = { Part = t7, At = os.clock() }
						return t7
					end
				end
				s85.PartCache[t17] = { At = os.clock() }
			end
			s85.CanHop = function(t25)
				local t3 = s85.States[t25.Owner]
				local t2 = s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
				local t1 = s93(t25.Owner)
				if t1 then
					local t1_1 = t3.Request == t25
					if t1_1 then
						local t1_2 = t3.Epoch == t25.Epoch
						if t1_2 then
							local t1_3 = game.PlaceId == t25.PlaceId
							if t1_3 then
								local t1_4 = s104() == 3
								if t1_4 then
									if t2 then
										t2 = t2.Health > 0
										if t2 then
											local t1_5 = s86.HasProtectedItem()
											t2 = not t1_5
											if not t1_5 then
												return not s99("Holy Torch")
											end
										end
									end
									return t2
								end
								return t1_4
							end
							return t1_3
						end
						return t1_2
					end
					return t1_1
				end
				return t1
			end
			s85.HopNeeded = function(t24)
				if t24.Owner ~= "CDK" then
					if t24.Mode ~= "Elite" then
						local t4 = s85.TushitaProgress(true)
						if t24.Mode ~= "Longma" then
							local t1_1 = s86.Definitions["Rip Indra"].Names
							local t2_1 = s85.States.Tushita.HydraReady
							if t2_1 then
								local t4_1 = t4.OpenedDoor
								t2_1 = not t4_1
								if not t4_1 then
									local t4_2 = s99("Holy Torch")
									t2_1 = not t4_2
									if not t4_2 then
										local t4_3 = s85.FindLive(t1_1)
										t2_1 = not t4_3
										if not t4_3 then
											return not s85.FindHint(t1_1)
										end
									end
								end
							end
							return t2_1
						end
						local t5 = t4.OpenedDoor
						if t5 then
							local t1_2 = s85.FindLive({ "Longma" })
							t5 = not t1_2
							if not t1_2 then
								return not s85.FindHint({ "Longma" })
							end
						end
						return t5
					end
					local t1 = s85.EliteProgress(true) < 30
					if t1 then
						local t2 = s85.FindLive(s85.Elites)
						t1 = not t2
						if not t2 then
							return not s85.FindHint(s85.Elites)
						end
					end
					return t1
				end
				return s85.CDK.HopNeeded(t24.Mode)
			end
			s85.PublicServer = function(t30, t31)
				local t1 = s86.ReadJobId(t30)
				if t1 and t1 ~= game.JobId then
					local t2 = s89.BossVisited[t1]
					if type(t2) ~= "number" or not (os.time() - t2 < s86.VisitedSeconds) then
						s89.BossVisited[t1] = nil
						if type(t31) == "table" then
							local t2_2 = tonumber(t31.playing or t31.Count or t31.PlayerCount)
							local t3_2 = tonumber(t31.maxPlayers or t31.MaxPlayers)
							if t2_2 and t3_2 and t3_2 <= t2_2 then
								return
							end
						end
						return t1
					end
				end
			end
			s85.PublicHopJob = function(t15, t16)
				for t9 = 1, 5 do
					if s85.CanHop(t16) then
						local t3, t2 = pcall(function()
							error("devirt: mode 60 selects no dispatch loop (at 60:1)")
						end)
						if s85.CanHop(t16) then
							if t3 and type(t2) == "table" and next(t2) ~= nil then
								for t3_1, t4_2 in pairs(t2) do
									local t6 = s85.PublicServer(type(t4_2) == "table" and (t4_2.id or t4_2.JobId or t3_1) or t3_1, t4_2)
									if t6 then
										return t6
									end
								end
								continue
							end
							break
						end
						return
					end
					return
				end
				local t21
				for t2_1 = 1, 10 do
					if s85.CanHop(t16) then
						local t4_1 = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
						if t21 then
							t4_1 ..= "&cursor=" .. s14:UrlEncode(t21)
						end
						local t5 = s14:JSONDecode(game:HttpGet(t4_1))
						if s85.CanHop(t16) then
							assert(type(t5) == "table" and type(t5.data) == "table", "Public server list is unavailable")
							for _, t19 in ipairs(t5.data) do
								local t2_4 = s85.PublicServer(t19.id, t19)
								if t2_4 then
									return t2_4
								end
							end
							t21 = t5.nextPageCursor
							if t21 then
								continue
							end
							return
						end
						return
					end
					return
				end
			end
			s85.Hop = function(t12, t13)
				local t1 = s85.States[t12]
				if t1.Request then
					if t1.Request.Mode ~= t13 or s86.TeleportTimeout <= os.clock() - t1.Request.Started then
						s85.Cancel(t12)
						t1.NextHop = os.clock() + s86.RetrySeconds
						s85.SetStatus(t12, "Server search/teleport timed out; retrying")
						return
					end
					return
				end
				if s86.HasProtectedItem() or s99("Holy Torch") then
					s85.SetStatus(t12, "Hop paused: carrying a protected item")
					return
				end
				t1.MissingSince = t1.MissingSince or os.clock()
				if not (os.clock() - t1.MissingSince < s86.MissingGrace) then
					local t5 = os.clock()
					local t7_1 = t1.NextHop
					local t5_1, t3, t7_2
					if t7_1 then
						if not (t5 < t7_1) then
							t5_1 = {
								Owner = t12,
								Mode = t13,
								Epoch = t1.Epoch,
								PlaceId = game.PlaceId,
								Started = os.clock(),
							}
							t1.Request = t5_1
							s89.HopPending = true
							t3 = s85.SetStatus
							if t13 ~= "Indra" then
								if t13 ~= "CastleRaid" then
									t7_2 = "Searching public servers for " .. t13
								else
									t7_2 = "Searching Castle Raid API"
								end
							else
								t7_2 = "Searching Rip Indra API"
							end
							t3(t12, t7_2)
							task.spawn(function()
								local u2, u3 = xpcall(function()
									local v8 = s38:FindFirstChild("__ServerBrowser")
									assert(v8 and v8:IsA("RemoteFunction"), "Server browser is unavailable")
									local v9
									if t13 ~= "Indra" then
										if t13 ~= "CastleRaid" then
											v9 = s85.PublicHopJob(v8, t5_1)
										else
											local v10_2 = s86.FetchServers("castleraid")
											if not s85.CanHop(t5_1) then
												return "Server search cancelled"
											end
											v9 = s86.SelectServer(v10_2, {
												Slug = "castleraid",
												Names = { "Raid Castle", "Castle Raid", "Pirate Raid", "Pirate / Castle Raid" },
											})
										end
									else
										local v10_1 = s86.FetchServers("ripindra")
										if not s85.CanHop(t5_1) then
											return "Server search cancelled"
										end
										v9 = s86.SelectServer(v10_1, s86.Definitions["Rip Indra"])
									end
									while true do
										if s85.CanHop(t5_1) then
											if v9 then
												local v6 = s79.Snapshot(true)
												local v7_1 = s85.CanHop(t5_1)
												if v8 then
													if v7_1 then
														if v6.Owned[t1.InventoryKey or t12] then
															return "Server search cancelled: sword owned or stopped"
														end
														if s85.HopNeeded(t5_1) then
															if s85.CanHop(t5_1) then
																s89.BossVisited[v9] = os.time()
																s89.BossVisited[game.JobId] = os.time()
																s105()
																if s85.CanHop(t5_1) then
																	t5_1.Teleport = true
																	t5_1.Started = os.clock()
																	s85.SetStatus(t12, "Hopping for " .. t13)
																	assert(v8:InvokeServer("teleport", v9) ~= false, "Server teleport was rejected")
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
												continue
											end
											return "No suitable server found; retrying"
										end
										break
									end
									return "Server search cancelled"
								end, debug.traceback)
								if s89.Generation ~= s90 then
									return
								end
								if t1.Request ~= t5_1 then
									return
								end
								if u2 and t5_1.Teleport then
									return
								end
								t1.Request = nil
								s89.HopPending = false
								t1.NextHop = os.clock() + s86.RetrySeconds
								local u4 = s85.SetStatus
								local u5
								if u2 then
									u5 = u3 or "Server search cancelled"
								else
									u5 = "Server search error; see console"
								end
								u4(t12, u5)
								if u2 then
									return
								end
								s92(u3, t12, "ServerHop")
							end)
							return
						end
					elseif not (t5 < 0) then
						t5_1 = { Owner = t12, Mode = t13, Epoch = t1.Epoch, PlaceId = game.PlaceId, Started = os.clock() }
						t1.Request = t5_1
						s89.HopPending = true
						t3 = s85.SetStatus
						if t13 ~= "Indra" then
							if t13 ~= "CastleRaid" then
								t7_2 = "Searching public servers for " .. t13
							else
								t7_2 = "Searching Castle Raid API"
							end
						else
							t7_2 = "Searching Rip Indra API"
						end
						t3(t12, t7_2)
						task.spawn(function()
							local u2, u3 = xpcall(function()
								local v8 = s38:FindFirstChild("__ServerBrowser")
								assert(v8 and v8:IsA("RemoteFunction"), "Server browser is unavailable")
								local v9
								if t13 ~= "Indra" then
									if t13 ~= "CastleRaid" then
										v9 = s85.PublicHopJob(v8, t5_1)
									else
										local v10_2 = s86.FetchServers("castleraid")
										if not s85.CanHop(t5_1) then
											return "Server search cancelled"
										end
										v9 = s86.SelectServer(v10_2, {
											Slug = "castleraid",
											Names = { "Raid Castle", "Castle Raid", "Pirate Raid", "Pirate / Castle Raid" },
										})
									end
								else
									local v10_1 = s86.FetchServers("ripindra")
									if not s85.CanHop(t5_1) then
										return "Server search cancelled"
									end
									v9 = s86.SelectServer(v10_1, s86.Definitions["Rip Indra"])
								end
								while true do
									if s85.CanHop(t5_1) then
										if v9 then
											local v6 = s79.Snapshot(true)
											local v7_1 = s85.CanHop(t5_1)
											if v8 then
												if v7_1 then
													if v6.Owned[t1.InventoryKey or t12] then
														return "Server search cancelled: sword owned or stopped"
													end
													if s85.HopNeeded(t5_1) then
														if s85.CanHop(t5_1) then
															s89.BossVisited[v9] = os.time()
															s89.BossVisited[game.JobId] = os.time()
															s105()
															if s85.CanHop(t5_1) then
																t5_1.Teleport = true
																t5_1.Started = os.clock()
																s85.SetStatus(t12, "Hopping for " .. t13)
																assert(v8:InvokeServer("teleport", v9) ~= false, "Server teleport was rejected")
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
											continue
										end
										return "No suitable server found; retrying"
									end
									break
								end
								return "Server search cancelled"
							end, debug.traceback)
							if s89.Generation ~= s90 then
								return
							end
							if t1.Request ~= t5_1 then
								return
							end
							if u2 and t5_1.Teleport then
								return
							end
							t1.Request = nil
							s89.HopPending = false
							t1.NextHop = os.clock() + s86.RetrySeconds
							local u4 = s85.SetStatus
							local u5
							if u2 then
								u5 = u3 or "Server search cancelled"
							else
								u5 = "Server search error; see console"
							end
							u4(t12, u5)
							if u2 then
								return
							end
							s92(u3, t12, "ServerHop")
						end)
						return
					end
				end
				s85.SetStatus(t12, "Waiting for " .. t13 .. " spawn / server retry")
			end
			s85.Yama = function()
				local t12 = s85.States.Yama
				local t9 = s85.EliteProgress()
				if s93("Yama") then
					local t10, t11, t13, t4_1
					if not (t9 < 30) then
						if t12.Request then
							s85.Cancel("Yama")
						end
						local t7 = workspace:FindFirstChild("Map")
						local t3_1, t7_3
						if t7 then
							local t7_1 = t7:FindFirstChild("Waterfall")
							if t7_1 then
								local t7_2 = t7_1:FindFirstChild("SealedKatana")
								if t7_2 then
									t3_1 = t7_2:FindFirstChild("Hitbox")
									if t3_1 then
										if t3_1:IsA("BasePart") then
											t7_3 = t3_1.CFrame or s85.YamaRoom
										else
											t7_3 = s85.YamaRoom
										end
									else
										t3_1 = s85.MapPart("Hitbox", s85.YamaRoom.Position)
										if t3_1 then
											if t3_1:IsA("BasePart") then
												t7_3 = t3_1.CFrame or s85.YamaRoom
											else
												t7_3 = s85.YamaRoom
											end
										else
											t7_3 = s85.YamaRoom
										end
									end
								else
									t3_1 = s85.MapPart("Hitbox", s85.YamaRoom.Position)
									if t3_1 then
										if t3_1:IsA("BasePart") then
											t7_3 = t3_1.CFrame or s85.YamaRoom
										else
											t7_3 = s85.YamaRoom
										end
									else
										t7_3 = s85.YamaRoom
									end
								end
							else
								t3_1 = s85.MapPart("Hitbox", s85.YamaRoom.Position)
								if t3_1 then
									if t3_1:IsA("BasePart") then
										t7_3 = t3_1.CFrame or s85.YamaRoom
									else
										t7_3 = s85.YamaRoom
									end
								else
									t7_3 = s85.YamaRoom
								end
							end
						else
							t3_1 = s85.MapPart("Hitbox", s85.YamaRoom.Position)
							if t3_1 then
								if t3_1:IsA("BasePart") then
									t7_3 = t3_1.CFrame or s85.YamaRoom
								else
									t7_3 = s85.YamaRoom
								end
							else
								t7_3 = s85.YamaRoom
							end
						end
						local t9_1 = s18()
						if not ((t9_1.Position - t7_3.Position).Magnitude > 40) then
							local t4_2 = s85.FindLive({ "Ghost" })
							if t4_2 and (t4_2.HumanoidRootPart.Position - t7_3.Position).Magnitude < 150 then
								s85.SetStatus("Yama", "Clearing Sealed Katana ghosts")
								s147(t4_2)
								return
							end
							s143()
							if not ((t9_1.Position - t7_3.Position).Magnitude > 8) then
								local t5_1 = s117
								s117()
								if t3_1 then
									t10 = t3_1
									local t3_3 = t3_1.FindFirstChildOfClass(t10, "ClickDetector")
									if t3_3 then
										local t4_3 = s71.fireclickdetector or fireclickdetector
										assert(type(t4_3) == "function", "Executor fireclickdetector is unavailable")
										s85.SetStatus("Yama", "Pulling Yama; waiting for inventory confirmation")
										local t7_4 = os.clock()
										t9 = t12.LastPull or 0
										local t7_5 = t7_4 - t9
										if not t5_1 then
											t11 = s85.FindHint(s85.Elites)
											if t10 then
												t13 = t10
												if t12.Request then
													s85.Cancel("Yama")
												end
												t12.MissingSince = nil
												t4_1 = s85.QuestData()
												if s85.QuestMatches(t4_1, t13.Name) then
													t12.Target = t10
													s85.SetStatus("Yama", "Elite " .. t9 .. "/30: fighting " .. s156(t10.Name))
													s147(t10)
													return
													s85.SetStatus("Yama", "Approaching Elite / waiting for replication")
													s116(s108(t11.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
													return
												end
												s143()
												s117()
												s85.SetStatus("Yama", "Accepting Elite quest: " .. s156(t13.Name) .. " (" .. t9 .. "/30)")
												if not (os.clock() - (t12.LastQuest or 0) >= 2) then
													return
												end
												t12.LastQuest = os.clock()
												if t4_1 then
													s98("AbandonQuest")
													return
												end
												s98("EliteHunter")
												return
											end
											t13 = t11
											if t13 then
												if t12.Request then
													s85.Cancel("Yama")
												end
												t12.MissingSince = nil
												t4_1 = s85.QuestData()
												if s85.QuestMatches(t4_1, t13.Name) then
													if t10 then
														t12.Target = t10
														s85.SetStatus("Yama", "Elite " .. t9 .. "/30: fighting " .. s156(t10.Name))
														s147(t10)
														return
													end
													s85.SetStatus("Yama", "Approaching Elite / waiting for replication")
													s116(s108(t11.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
													return
												end
												s143()
												s117()
												s85.SetStatus("Yama", "Accepting Elite quest: " .. s156(t13.Name) .. " (" .. t9 .. "/30)")
												if not (os.clock() - (t12.LastQuest or 0) >= 2) then
													return
												end
												t12.LastQuest = os.clock()
												if t4_1 then
													s98("AbandonQuest")
													return
												end
												s98("EliteHunter")
												return
											end
											s143()
											s117()
											s85.Hop("Yama", "Elite")
											return
										end
										if not (t7_5 >= 1) or not s93("Yama") then
											return
										end
										t12.LastPull = os.clock()
										t4_3(t3_3)
										s79.ReadAt = -math.huge
										return
									end
								end
								s85.SetStatus("Yama", "Waiting for Sealed Katana ClickDetector")
								return
							end
							s116(t7_3)
							return
						end
						s143()
						s85.SetStatus("Yama", "Elite 30/30: approaching Sealed Katana")
						s116(t7_3)
						return
					end
					if t12.Target and not s145(t12.Target) then
						t12.Target = nil
						t12.ProgressAt = -math.huge
						t12.RewardUntil = os.clock() + 2
					end
					local t3 = os.clock()
					local t4 = t12.RewardUntil
					if t4 then
						if not (t3 < t4) then
							t10 = s85.FindLive(s85.Elites)
							t11 = not t10
							if t10 then
								t13 = t10
								if t12.Request then
									s85.Cancel("Yama")
								end
								t12.MissingSince = nil
								t4_1 = s85.QuestData()
								if s85.QuestMatches(t4_1, t13.Name) then
									t12.Target = t10
									s85.SetStatus("Yama", "Elite " .. t9 .. "/30: fighting " .. s156(t10.Name))
									s147(t10)
									return
									s85.SetStatus("Yama", "Approaching Elite / waiting for replication")
									s116(s108(t11.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
									return
								end
								s143()
								s117()
								s85.SetStatus("Yama", "Accepting Elite quest: " .. s156(t13.Name) .. " (" .. t9 .. "/30)")
								if not (os.clock() - (t12.LastQuest or 0) >= 2) then
									return
								end
								t12.LastQuest = os.clock()
								if t4_1 then
									s98("AbandonQuest")
									return
								end
								s98("EliteHunter")
								return
							end
							t11 = s85.FindHint(s85.Elites)
							if t10 then
								t13 = t10
								if t12.Request then
									s85.Cancel("Yama")
								end
								t12.MissingSince = nil
								t4_1 = s85.QuestData()
								if s85.QuestMatches(t4_1, t13.Name) then
									t12.Target = t10
									s85.SetStatus("Yama", "Elite " .. t9 .. "/30: fighting " .. s156(t10.Name))
									s147(t10)
									return
									s85.SetStatus("Yama", "Approaching Elite / waiting for replication")
									s116(s108(t11.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
									return
								end
								s143()
								s117()
								s85.SetStatus("Yama", "Accepting Elite quest: " .. s156(t13.Name) .. " (" .. t9 .. "/30)")
								if not (os.clock() - (t12.LastQuest or 0) >= 2) then
									return
								end
								t12.LastQuest = os.clock()
								if t4_1 then
									s98("AbandonQuest")
									return
								end
								s98("EliteHunter")
								return
							end
							t13 = t11
							if t13 then
								if t12.Request then
									s85.Cancel("Yama")
								end
								t12.MissingSince = nil
								t4_1 = s85.QuestData()
								if s85.QuestMatches(t4_1, t13.Name) then
									if t10 then
										t12.Target = t10
										s85.SetStatus("Yama", "Elite " .. t9 .. "/30: fighting " .. s156(t10.Name))
										s147(t10)
										return
									end
									s85.SetStatus("Yama", "Approaching Elite / waiting for replication")
									s116(s108(t11.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
									return
								end
								s143()
								s117()
								s85.SetStatus("Yama", "Accepting Elite quest: " .. s156(t13.Name) .. " (" .. t9 .. "/30)")
								if not (os.clock() - (t12.LastQuest or 0) >= 2) then
									return
								end
								t12.LastQuest = os.clock()
								if t4_1 then
									s98("AbandonQuest")
									return
								end
								s98("EliteHunter")
								return
							end
							s143()
							s117()
							s85.Hop("Yama", "Elite")
							return
						end
					elseif not (t3 < 0) then
						t10 = s85.FindLive(s85.Elites)
						t11 = not t10
						if t10 then
							t13 = t10
							if t12.Request then
								s85.Cancel("Yama")
							end
							t12.MissingSince = nil
							t4_1 = s85.QuestData()
							if s85.QuestMatches(t4_1, t13.Name) then
								t12.Target = t10
								s85.SetStatus("Yama", "Elite " .. t9 .. "/30: fighting " .. s156(t10.Name))
								s147(t10)
								return
								s85.SetStatus("Yama", "Approaching Elite / waiting for replication")
								s116(s108(t11.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
								return
							end
							s143()
							s117()
							s85.SetStatus("Yama", "Accepting Elite quest: " .. s156(t13.Name) .. " (" .. t9 .. "/30)")
							if not (os.clock() - (t12.LastQuest or 0) >= 2) then
								return
							end
							t12.LastQuest = os.clock()
							if t4_1 then
								s98("AbandonQuest")
								return
							end
							s98("EliteHunter")
							return
						end
						t11 = s85.FindHint(s85.Elites)
						if t10 then
							t13 = t10
							if t12.Request then
								s85.Cancel("Yama")
							end
							t12.MissingSince = nil
							t4_1 = s85.QuestData()
							if s85.QuestMatches(t4_1, t13.Name) then
								t12.Target = t10
								s85.SetStatus("Yama", "Elite " .. t9 .. "/30: fighting " .. s156(t10.Name))
								s147(t10)
								return
								s85.SetStatus("Yama", "Approaching Elite / waiting for replication")
								s116(s108(t11.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
								return
							end
							s143()
							s117()
							s85.SetStatus("Yama", "Accepting Elite quest: " .. s156(t13.Name) .. " (" .. t9 .. "/30)")
							if not (os.clock() - (t12.LastQuest or 0) >= 2) then
								return
							end
							t12.LastQuest = os.clock()
							if t4_1 then
								s98("AbandonQuest")
								return
							end
							s98("EliteHunter")
							return
						end
						t13 = t11
						if t13 then
							if t12.Request then
								s85.Cancel("Yama")
							end
							t12.MissingSince = nil
							t4_1 = s85.QuestData()
							if s85.QuestMatches(t4_1, t13.Name) then
								if t10 then
									t12.Target = t10
									s85.SetStatus("Yama", "Elite " .. t9 .. "/30: fighting " .. s156(t10.Name))
									s147(t10)
									return
								end
								s85.SetStatus("Yama", "Approaching Elite / waiting for replication")
								s116(s108(t11.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
								return
							end
							s143()
							s117()
							s85.SetStatus("Yama", "Accepting Elite quest: " .. s156(t13.Name) .. " (" .. t9 .. "/30)")
							if not (os.clock() - (t12.LastQuest or 0) >= 2) then
								return
							end
							t12.LastQuest = os.clock()
							if t4_1 then
								s98("AbandonQuest")
								return
							end
							s98("EliteHunter")
							return
						end
						s143()
						s117()
						s85.Hop("Yama", "Elite")
						return
					end
					s143()
					s117()
				end
			end
			s85.TouchHydra = function(t7)
				local t4 = s85.States.Tushita
				local t6 = s18()
				local t10 = s71.firetouchinterest or firetouchinterest
				if type(t10) ~= "function" then
					return
				end
				if os.clock() - (t4.LastTouch or 0) < 1 then
					return
				end
				t4.LastTouch = os.clock()
				if s93("Tushita") then
					t10(t6, t7, 0)
					task.wait()
					local t4_1, t5_1 = pcall(t10, t6, t7, 1)
					if t4_1 then
						return
					end
					error(t5_1)
				end
			end
			s85.Tushita = function()
				local t11 = s85.States.Tushita
				local t7 = s85.TushitaProgress()
				if s93("Tushita") then
					if t7.OpenedDoor then
						if t11.Request and t11.Request.Mode ~= "Longma" then
							s85.Cancel("Tushita")
						end
						if t11.Target and not s145(t11.Target) then
							t11.Target = nil
							t11.RewardUntil = os.clock() + 5
							s79.ReadAt = -math.huge
						end
						local t4_1 = os.clock()
						local t5 = t11.RewardUntil
						local t6, t9_2
						if t5 then
							if not (t4_1 < t5) then
								t6 = s85.FindLive({ "Longma" })
								t9_2 = not t6
								if not t6 then
									t9_2 = s85.FindHint({ "Longma" })
									if not t9_2 then
										s143()
										if not ((s18().Position - s85.LongmaRoom.Position).Magnitude > 80) then
											s117()
											s85.Hop("Tushita", "Longma")
											return
										end
										s85.SetStatus("Tushita", "Door open: approaching Longma room")
										s116(s85.LongmaRoom)
										return
									end
								end
								if t11.Request then
									s85.Cancel("Tushita")
								end
								t11.MissingSince = nil
								if t6 then
									t11.Target = t6
									s85.SetStatus("Tushita", "Door open: fighting Longma")
									s147(t6)
									return
								end
								s85.SetStatus("Tushita", "Approaching Longma / waiting for replication")
								s116(t9_2.HumanoidRootPart.CFrame * CFrame.new(s77.OrderOffset))
								return
							end
						elseif not (t4_1 < 0) then
							t6 = s85.FindLive({ "Longma" })
							t9_2 = not t6
							if not t6 then
								t9_2 = s85.FindHint({ "Longma" })
								if not t9_2 then
									s143()
									if not ((s18().Position - s85.LongmaRoom.Position).Magnitude > 80) then
										s117()
										s85.Hop("Tushita", "Longma")
										return
									end
									s85.SetStatus("Tushita", "Door open: approaching Longma room")
									s116(s85.LongmaRoom)
									return
								end
							end
							if t11.Request then
								s85.Cancel("Tushita")
							end
							t11.MissingSince = nil
							if t6 then
								t11.Target = t6
								s85.SetStatus("Tushita", "Door open: fighting Longma")
								s147(t6)
								return
							end
							s85.SetStatus("Tushita", "Approaching Longma / waiting for replication")
							s116(t9_2.HumanoidRootPart.CFrame * CFrame.new(s77.OrderOffset))
							return
						end
						s143()
						s117()
						s85.SetStatus("Tushita", "Waiting for Tushita drop / inventory replication")
						return
					end
					if s99("Holy Torch") then
						if t11.Request then
							s85.Cancel("Tushita")
						end
						s143()
						assert(s100("Holy Torch"), "Holy Torch could not be equipped")
						local t9_1
						for t4_2 = 1, 5 do
							if t7.Torches[t4_2] ~= true then
								t9_1 = t4_2
								break
							end
							t9_1 = nil
						end
						if t9_1 then
							local t4_3 = s85.MapPart("Torch" .. t9_1, s85.Torches[t9_1].Position)
							local t4_4
							if t4_3 then
								t4_4 = t4_3.CFrame or s85.Torches[t9_1]
							else
								t4_4 = s85.Torches[t9_1]
							end
							s85.SetStatus("Tushita", "Lighting torch " .. t9_1 .. "/5")
							if (s18().Position - t4_4.Position).Magnitude > 8 then
								s116(t4_4)
								return
							end
							s117()
							if not (os.clock() - (t11.LastTorch or 0) >= 1) or not s93("Tushita") then
								return
							end
							t11.LastTorch = os.clock()
							s98("TushitaProgress", "Torch", t9_1)
							t11.ProgressAt = -math.huge
							return
						end
						s85.SetStatus("Tushita", "Torches 5/5: waiting for door confirmation")
						s117()
						return
					end
					local t9 = s85.MapPart("Hitbox", s85.HydraGate.Position)
					local t4
					if t9 then
						t4 = t9.CFrame or s85.HydraGate
					else
						t4 = s85.HydraGate
					end
					if not t11.HydraReady then
						s85.SetStatus("Tushita", "Approaching Hydra gate before Rip Indra search")
						if (s18().Position - t4.Position).Magnitude > 8 then
							s116(t4)
							return
						end
						t11.HydraReady = true
						s117()
					end
					local t5_1 = s86.Definitions["Rip Indra"].Names
					if s85.FindLive(t5_1) or s85.FindHint(t5_1) then
						if t11.Request then
							s85.Cancel("Tushita")
						end
						t11.MissingSince = nil
						s85.SetStatus("Tushita", "Rip Indra found: entering Hydra gate for Holy Torch")
						if not ((s18().Position - t4.Position).Magnitude > 3) then
							s117()
							if t9 and t9:FindFirstChild("TouchInterest") then
								s85.TouchHydra(t9)
								return
							end
							s85.SetStatus("Tushita", "Waiting for Hydra gate activation / replication")
							return
						end
						s116(t4)
						return
					end
					s143()
					s117()
					s85.Hop("Tushita", "Indra")
				end
			end
			s85.Step = function(t32)
				if s93(t32) then
					local t3 = s79.Snapshot()
					if s93(t32) then
						if t3.Owned[s85.States[t32].InventoryKey or t32] then
							s85.Complete(t32)
							return
						end
						local t2_1 = s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
						if s18() and t2_1 and not (t2_1.Health <= 0) then
							if t32 ~= "CDK" or t3.Owned.Yama and t3.Owned.Tushita then
								if t32 ~= "Tushita" or not (s75.Data.Level.Value < 2000) then
									if s107() then
										if t32 ~= "CDK" then
											if t32 ~= "Yama" then
												s85.Tushita()
												return
											end
											s85.Yama()
											return
										end
										s85.CDK.Step(t3)
										return
									end
									s85.SetStatus(t32, "Travelling to Sea 3")
									return
								end
								s85.SetStatus(t32, "Tushita requires level 2000 or higher")
								return
							end
							s85.CDK.Step(t3)
							return
						end
						s143()
						s117()
						s85.SetStatus(t32, "Waiting for character")
					end
				end
			end
			local s2_14 = s85.CDK
			local s3_10 = s85.States.CDK
			s2_14.Plan = function(t28, t29, t30, t31)
				if t28.Owned["Cursed Dual Katana"] then
					return "Complete"
				end
				for _, t2 in ipairs(s2_14.Swords) do
					if t28.Owned[t2] then
						continue
					end
					return "Missing", t2
				end
				local t27 = {}
				for _, t6 in ipairs(s2_14.Swords) do
					local exitTo
					while true do
						if not ((t28.Mastery[t6] or 0) < s2_14.RequiredMastery) then
							exitTo = 1
							break
						end
						t27[#t27 + 1] = t6
						local t20_25_1 = table.pack(f_1())
						if not t20_25_1[1] then
							break
						end
						t6 = t20_25_1[3]
					end
					if exitTo ~= 1 then
						break
					end
				end
				if #t27 ~= 0 then
					if table.find(t27, t29) then
						return "Mastery", t29
					end
					local t1_2 = ipairs
					t30 = t30 or {}
					for _, t11 in t1_2(t30) do
						if table.find(t27, t11) then
							return "Mastery", t11
						end
					end
					return "Mastery", t27[(t31 or math.random)(1, #t27)]
				end
				return "Trials"
			end
			s2_14.AvailableSwords = function()
				local t17 = {}
				local t11 = {}
				if s75.Character then
					t11[#t11 + 1] = s75.Character
				end
				local t7 = s75:FindFirstChild("Backpack")
				if t7 then
					t11[#t11 + 1] = t7
				end
				for _, t4 in ipairs(t11) do
					for _, t8 in ipairs(t4:GetChildren()) do
						local t13 = t8:IsA("Tool") and s79.Canonical(t8.Name)
						if table.find(s2_14.Swords, t13) and not table.find(t17, t13) then
							t17[#t17 + 1] = t13
						end
					end
				end
				return t17
			end
			s2_14.Progress = function(arg1, t37)
				local t1
				if arg1 or not s3_10.Progress then
					t1 = s98("CDKQuest", "Progress", t37 or "Good")
					assert(type(t1) == "table" and type(t1.Good) == "number" and type(t1.Evil) == "number", "CDK progress is unavailable")
					s3_10.Progress = t1
					s3_10.ProgressAt = os.clock()
				elseif os.clock() - (s3_10.ProgressAt or 0) >= 2 then
					t1 = s98("CDKQuest", "Progress", t37 or "Good")
					assert(type(t1) == "table" and type(t1.Good) == "number" and type(t1.Evil) == "number", "CDK progress is unavailable")
					s3_10.Progress = t1
					s3_10.ProgressAt = os.clock()
				end
				return s3_10.Progress
			end
			s2_14.Map = function(t28)
				local t1 = workspace:FindFirstChild("Map")
				if t28 ~= "Cursed" then
					if t1 then
						return (t1:FindFirstChild(t28))
					end
					return t1
				end
				if t1 then
					t1 = t1:FindFirstChild("Turtle")
					if t1 then
						return (t1:FindFirstChild("Cursed"))
					end
				end
				return t1
			end
			s2_14.Approach = function(t13, t14)
				if s93("CDK") then
					local t1 = (s18().Position - t13.Position).Magnitude
					if t14 then
						if not (t14 < t1) then
							s117()
							return true
						end
					elseif not (t1 > 8) then
						s117()
						return true
					end
					s116(t13)
					return false
				end
				return false
			end
			s2_14.Remote = function(t10, ...)
				if s93("CDK") then
					s3_10.Remotes = s3_10.Remotes or {}
					if not (os.clock() - (s3_10.Remotes[t10] or -math.huge) < 2) then
						s3_10.Remotes[t10] = os.clock()
						local t2_2 = s98(...)
						s3_10.ProgressAt = -math.huge
						return t2_2
					end
				end
			end
			s2_14.Prompt = function(t36)
				if t36 then
					if t36:IsA("BasePart") then
						if s2_14.Approach(t36.CFrame, 6) then
							local t37 = t36:FindFirstChildOfClass("ProximityPrompt")
							if t37 then
								if t37.Enabled then
									s3_10.PromptTimes = s3_10.PromptTimes or setmetatable({}, { __mode = "k" })
									if not (os.clock() - (s3_10.PromptTimes[t37] or -math.huge) < 1.5) then
										local t36_1 = s71.fireproximityprompt or fireproximityprompt
										assert(type(t36_1) == "function", "Executor fireproximityprompt is unavailable")
										s3_10.LastPrompt = os.clock()
										s3_10.PromptTimes[t37] = os.clock()
										if s93("CDK") then
											t36_1(t37, 2, true)
											s3_10.ProgressAt = -math.huge
											return true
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
			s2_14.Spawn = function(t12, t13)
				local t2 = workspace:FindFirstChild("_WorldOrigin")
				if t2 then
					local t2_1 = t2:FindFirstChild("EnemySpawns")
					if t2_1 then
						local t18
						local t20
						for _, t3 in ipairs(t2_1:GetChildren()) do
							if s86.Matches(t3.Name, { Names = { t12 } }) then
								local t6
								if t3:IsA("BasePart") then
									t6 = t3.CFrame or t3:IsA("Model") and t3:GetPivot()
								else
									t6 = t3:IsA("Model") and t3:GetPivot()
								end
								if t6 then
									local t7 = (s18().Position - t6.Position).Magnitude
									if t7 then
										if t18 then
											if t7 < t18 then
												t18 = t7
												t20 = t6
											end
										else
											t18 = t7
											t20 = t6
										end
									end
								end
							end
						end
						if t20 then
							return t20
						end
					end
				end
				return t13
			end
			s2_14.NearbyMob = function(t33, t34, t35, t36)
				local t6 = s18()
				local t2
				if t36 then
					t2 = s38 or workspace:FindFirstChild("Enemies")
				else
					t2 = workspace:FindFirstChild("Enemies")
				end
				local t5 = ipairs
				local t4
				if t2 then
					t4 = t2:GetChildren() or {}
				else
					t4 = {}
				end
				local t1, t2_1, t3 = t5(t4)
				local t4_1
				local t5_1
				for _, t2_2 in t1, t2_1, t3 do
					if not s145(t2_2) then
						continue
					end
					if not ((t2_2.HumanoidRootPart.Position - t33).Magnitude <= t34) then
						continue
					end
					local t7 = not t35
					if t35 then
						if not t35(t2_2) then
							continue
						end
					elseif not t7 then
						continue
					end
					local t7_1 = (t6.Position - t2_2.HumanoidRootPart.Position).Magnitude
					if t4_1 then
						if t7_1 < t4_1 then
							t4_1 = t7_1
							t5_1 = t2_2
						end
					else
						t4_1 = t7_1
						t5_1 = t2_2
					end
				end
				return t5_1
			end
			s2_14.InDimension = function(t15)
				local t9 = s2_14.Map(t15)
				if t9 then
					local t16 = t9:FindFirstChild("ActivePlayers")
					if t16 then
						local t7 = false
						for _, t2 in ipairs(t16:GetChildren()) do
							if t2:IsA("ValueBase") and (t2.Value == s75 or tostring(t2.Value) == s75.Name) then
								t7 = true
								break
							end
						end
						if not t7 then
							return
						end
					end
					local t1 = workspace:FindFirstChild("_WorldOrigin")
					local t3
					if t1 then
						local t1_1 = t1:FindFirstChild("Locations")
						if t1_1 then
							local t17 = t1_1
							local t2_1 = t1_1.FindFirstChild
							local t18
							if t15 ~= "HellDimension" then
								t18 = "Heavenly Dimension"
							else
								t18 = nil --[[ constant not decoded ]]
							end
							local t1_3 = t2_1(t17, t18)
							if t1_3 then
								t3 = t1_3.Position or t9:GetPivot().Position
							else
								t3 = t9:GetPivot().Position
							end
						else
							t3 = t9:GetPivot().Position
						end
					else
						t3 = t9:GetPivot().Position
					end
					if t3 and (s18().Position - t3).Magnitude < 1000 then
						return t9
					end
					return nil
				end
			end
			s2_14.ClearDamage = function()
				s3_10.TakingDamage = nil
				if s3_10.RestoreObservation then
					local t10 = s3_10.RestoreObservation
					s3_10.RestoreObservation = nil
					local t5, t6 = pcall(function()
						error("devirt: mode 12 selects no dispatch loop (at 12:1)")
					end)
					if not t5 then
						s92(t6, "CDK", "RestoreObservation")
					end
				end
			end
			s2_14.TakeDamage = function(t33, t34)
				s3_10.TakingDamage = true
				s143()
				s89.TTKWeapon = nil
				if t33 then
					s85.SetStatus("CDK", "Receiving damage from " .. s156(t33.Name) .. "; attacks paused")
					local t35 = s38:FindFirstChild("Global")
					if t35 then
						local t35_1 = require(t35).OM
						if t35_1 and t35_1.active then
							s3_10.RestoreObservation = t35_1
							t35_1:setActive(false)
							s38.Remotes.CommE:FireServer("Ken", false)
						end
					end
					s75.Character:FindFirstChildOfClass("Humanoid"):UnequipTools()
					s2_14.Approach(s108(t33.HumanoidRootPart.CFrame) * CFrame.new(0, 0, -3), 4)
					return
				end
				s2_14.Approach(t34, 12)
			end
			s2_14.OpenRoom = function(t24)
				if s3_10.DoorOpened then
					return true
				end
				s85.SetStatus("CDK", "Opening cursed room behind the mansion")
				local t1 = s2_14.Remote("CheckDoor", "CDKQuest", "OpenDoor")
				if s93("CDK") then
					if t1 ~= nil then
						s3_10.DoorCheck = t1
					end
					if s3_10.DoorCheck == "opened" then
						s3_10.DoorOpened = true
						return true
					end
					if s3_10.DoorCheck ~= "can" then
						s85.SetStatus("CDK", "Waiting for cursed room requirements / server confirmation")
						return false
					end
					local t2
					if workspace:FindFirstChild("NPCs") then
						local t1_2 = workspace.NPCs:FindFirstChild("Crypt Master")
						if t1_2 then
							t2 = t1_2:GetPivot() or s2_14.Manor
						else
							t2 = s2_14.Manor
						end
					else
						t2 = s2_14.Manor
					end
					s143()
					if s2_14.Approach(t2, 10) then
						if s79.EnsureSword(t24, "Tushita") then
							local t1_3 = s2_14.Remote("OpenDoor", "CDKQuest", "OpenDoor", true)
							if s93("CDK") then
								if t1_3 ~= true then
									if t1_3 == "opened" then
										s3_10.DoorOpened = true
									end
								else
									s3_10.DoorOpened = true
								end
								return s3_10.DoorOpened == true
							end
							return false
						end
						return false
					end
					return false
				end
				return false
			end
			s2_14.BeginTrial = function(t33)
				s143()
				local t1 = s2_14.Progress(true, t33)
				if s93("CDK") then
					if not (t1[t33] >= 0) or not (t1[t33] < 3) then
						if t1[t33] ~= 3 then
							return
						end
						local t2 = s2_14.Map("Cursed")
						if t2 then
							local t35 = t2
							local t1_1 = t2.FindFirstChild
							local t36
							if t33 ~= "Good" then
								t36 = "Pedestal2"
							else
								t36 = "Pedestal1"
							end
							t2 = t1_1(t35, t36)
						end
						s85.SetStatus("CDK", "Completing " .. t33 .. " scroll")
						local t1_2 = s2_14.Approach
						local t4
						if t2 then
							t4 = t2.CFrame or s2_14.Room
						else
							t4 = s2_14.Room
						end
						if t1_2(t4, 8) then
							s2_14.Prompt(t2)
							return
						end
						return
					end
					s117()
					s85.SetStatus("CDK", "Starting " .. t33 .. " trial remotely")
					s2_14.Remote("Start" .. t33, "CDKQuest", "StartTrial", t33)
				end
			end
			s2_14.Boats = function()
				s143()
				s3_10.Boats = s3_10.Boats or {}
				local t15 = {}
				local t3_1, t4, t5_1 = pairs({ World = workspace:FindFirstChild("NPCs"), Stored = s38:FindFirstChild("NPCs") })
				local t48_7_1 = table.pack(f_1())
				if t48_7_1[1] then
					local t4_1 = t48_7_1[3]
					while true do
						for _, t7 in ipairs(t4_1:GetChildren()) do
							local exitTo
							while true do
								if t7:IsA("Model") then
									if t7.Name:match("Boat Dealer$") then
										local t10_2 = t7:GetPivot()
										local t11 = tostring(t10_2.Position)
										if s3_10.Boats[t11] then
											exitTo = 1
											break
										end
										t15[#t15 + 1] = { NPC = t7, Position = t10_2, Key = t11 }
										local t20_34_1 = table.pack(f_2())
										if t20_34_1[1] then
											t7 = t20_34_1[3]
											continue
										end
									else
										exitTo = 1
										break
									end
								else
									exitTo = 1
								end
								break
							end
							if exitTo ~= 1 then
								break
							end
						end
						local t19_19_1 = table.pack(f_1())
						if not t19_19_1[1] then
							break
						end
						t4_1 = t19_19_1[3]
					end
				end
				table.sort(t15, function(arg1, u37)
					return (arg1.Position.Position - s18().Position).Magnitude < (u37.Position.Position - s18().Position).Magnitude
				end)
				local t10 = t15[1]
				s85.SetStatus("CDK", "Good trial 1: visiting boat dealers")
				if t10 then
					if s2_14.Approach(t10.Position, 8) then
						if os.clock() - (s3_10.LastBoat or -math.huge) < 2 then
							return
						end
						s3_10.LastBoat = os.clock()
						local t3_5 = s98("CDKQuest", "BoatQuest", t10.NPC, "Check")
						if s93("CDK") then
							if t3_5 then
								s98("CDKQuest", "BoatQuest", t10.NPC)
							end
							s3_10.Boats[t10.Key] = true
							s3_10.ProgressAt = -math.huge
							return
						end
						return
					end
					return
				end
				s3_10.BoatIndex = s3_10.BoatIndex or 1
				if s2_14.Approach(CFrame.new(s2_14.BoatSpawns[s3_10.BoatIndex]), 10) then
					s3_10.BoatWait = s3_10.BoatWait or os.clock()
					if os.clock() - s3_10.BoatWait >= 3 then
						s3_10.BoatIndex = s3_10.BoatIndex % #s2_14.BoatSpawns + 1
						s3_10.BoatWait = nil
						if s3_10.BoatIndex == 1 then
							s3_10.Boats = {}
						end
					end
				end
			end
			s2_14.CastleMob = function(arg1)
				return s17.Find(arg1, s3_10.CastleTarget)
			end
			s2_14.CastleRaid = function()
				s85.SetStatus("CDK", "Good trial 2: clearing Castle pirate raid")
				local t2 = s2_14.CastleMob()
				if t2 then
					if s3_10.Request then
						local t3 = s89.TTKWeapon
						s85.Cancel("CDK")
						s89.TTKWeapon = t3
					end
					s3_10.CastleTarget = t2
					s3_10.RaidWait = nil
					s3_10.MissingSince = nil
					s147(t2)
					return
				end
				s143()
				local t2_1 = s2_14.CastleMob(true)
				if t2_1 then
					if s3_10.Request then
						local t3_1 = s89.TTKWeapon
						s85.Cancel("CDK")
						s89.TTKWeapon = t3_1
					end
					s3_10.RaidWait = nil
					s3_10.MissingSince = nil
					s116(t2_1.HumanoidRootPart.CFrame)
					return
				end
				if s2_14.Approach(s2_14.Castle, 150) then
					s3_10.RaidWait = s3_10.RaidWait or os.clock()
					local t2_3 = 15 - (os.clock() - s3_10.RaidWait)
					if not (t2_3 > 0) then
						s3_10.MissingSince = s3_10.RaidWait
						s85.Hop("CDK", "CastleRaid")
						return
					end
					s85.SetStatus("CDK", "Waiting for Castle Raid pirates (" .. math.ceil(t2_3) .. "s before API hop)")
				end
			end
			s2_14.Dimension = function(t21)
				local t6 = s2_14.InDimension(t21)
				if t6 then
					s2_14.ClearDamage()
					local t7 = s3_10.DimensionState
					if not t7 or t7.Dimension ~= t6 or t7.Character ~= s75.Character or t7.Job ~= game.JobId then
						t7 = {
							Name = t21,
							Dimension = t6,
							Character = s75.Character,
							Job = game.JobId,
							Index = 1,
							Done = {},
						}
						s3_10.DimensionState = t7
					end
					local t22 = t6:FindFirstChild("Exit")
					local t2, t4, t5, t2_2, t4_2, t23, t2_3, t24, t2_4
					if t22 and t22:IsA("BasePart") then
						if not (#t22:GetChildren() >= 2) then
							local t2_1 = t22.BrickColor
							local t3 = BrickColor.new
							local t4_1
							if t21 ~= "HellDimension" then
								t4_1 = "Cloudy grey"
							else
								t4_1 = "Olivine"
							end
							if t2_1 ~= t3(t4_1) then
								t2 = s2_14.NearbyMob(s18().Position, 1200)
								t4 = t7.Attempt
								if t2 then
									if t4 then
										t4.SawMob = true
										t4.EmptyAt = nil
									end
									s85.SetStatus("CDK", t21 .. ": clearing trial enemies")
									s147(t2)
									return true
								end
								s143()
								t5 = os.clock()
								if t4 then
									t2_2 = t6:FindFirstChild("Torch" .. t4.Index)
									if t2_2 then
										t2_2 = t2_2:FindFirstChild("Particles")
										t2_2 = t2_2 and t2_2:FindFirstChild("Main")
									end
									if t4.SawMob then
										t4.EmptyAt = t4.EmptyAt or t5
										if t5 - t4.EmptyAt < 1 then
											s85.SetStatus("CDK", t21 .. ": confirming wave cleared at torch " .. t4.Index .. "/3")
											return true
										end
										t7.Done[t4.Index] = true
										t7.Index = t4.Index + 1
									elseif t2_2 and t2_2.Enabled and t5 - t4.At >= 5 then
										t7.Done[t4.Index] = true
										t7.Index = t4.Index + 1
									elseif t5 - t4.At < 5 then
										s85.SetStatus("CDK", t21 .. ": waiting for torch " .. t4.Index .. "/3 enemy wave")
										return true
									end
									t7.Attempt = nil
								end
								while true do
									if not (t7.Index <= 3) then
										if t22 and t22:IsA("BasePart") then
											s85.SetStatus("CDK", t21 .. ": torches 3/3; approaching exit")
											if s2_14.Approach(t22.CFrame, 1) then
												s85.SetStatus("CDK", t21 .. ": at exit; waiting to leave dimension")
											end
											return true
										end
										s85.SetStatus("CDK", t21 .. ": torches 3/3; waiting for Exit replication")
										return true
									end
									t4_2 = t7.Index
									t23 = t6:FindFirstChild("Torch" .. t4_2)
									if t23 then
										t2_3 = t23:FindFirstChild("Particles")
										t2_3 = t2_3 and t2_3:FindFirstChild("Main")
									else
										t2_3 = t23
									end
									if not (t7.Done[t4_2] or t2_3 and t2_3.Enabled) then
										break
									end
									t7.Done[t4_2] = true
									t7.Index = t7.Index + 1
								end
								t24 = t23 and t23:FindFirstChildOfClass("ProximityPrompt")
								if t24 and t24.Enabled then
									s85.SetStatus("CDK", t21 .. ": activating torch " .. t4_2 .. "/3")
									t2_4 = { Index = t4_2, At = t5 }
									t7.Attempt = t2_4
									if s2_14.Prompt(t23) or t7.Attempt ~= t2_4 then
										return true
									end
									t7.Attempt = nil
									return true
								end
								s85.SetStatus("CDK", t21 .. ": waiting for torch " .. t4_2 .. "/3 prompt")
								return true
							end
						end
						s143()
						s85.SetStatus("CDK", t21 .. ": leaving through exit")
						s2_14.Approach(t22.CFrame, 1)
						return true
					end
					t2 = s2_14.NearbyMob(s18().Position, 1200)
					t4 = t7.Attempt
					if t2 then
						if t4 then
							t4.SawMob = true
							t4.EmptyAt = nil
						end
						s85.SetStatus("CDK", t21 .. ": clearing trial enemies")
						s147(t2)
						return true
					end
					s143()
					t5 = os.clock()
					if t4 then
						t2_2 = t6:FindFirstChild("Torch" .. t4.Index)
						if t2_2 then
							t2_2 = t2_2:FindFirstChild("Particles")
							t2_2 = t2_2 and t2_2:FindFirstChild("Main")
						end
						if t4.SawMob then
							t4.EmptyAt = t4.EmptyAt or t5
							if t5 - t4.EmptyAt < 1 then
								s85.SetStatus("CDK", t21 .. ": confirming wave cleared at torch " .. t4.Index .. "/3")
								return true
							end
							t7.Done[t4.Index] = true
							t7.Index = t4.Index + 1
						elseif t2_2 and t2_2.Enabled and t5 - t4.At >= 5 then
							t7.Done[t4.Index] = true
							t7.Index = t4.Index + 1
						elseif t5 - t4.At < 5 then
							s85.SetStatus("CDK", t21 .. ": waiting for torch " .. t4.Index .. "/3 enemy wave")
							return true
						end
						t7.Attempt = nil
					end
					while true do
						if not (t7.Index <= 3) then
							if t22 and t22:IsA("BasePart") then
								s85.SetStatus("CDK", t21 .. ": torches 3/3; approaching exit")
								if s2_14.Approach(t22.CFrame, 1) then
									s85.SetStatus("CDK", t21 .. ": at exit; waiting to leave dimension")
								end
								return true
							end
							s85.SetStatus("CDK", t21 .. ": torches 3/3; waiting for Exit replication")
							return true
						end
						t4_2 = t7.Index
						t23 = t6:FindFirstChild("Torch" .. t4_2)
						if t23 then
							t2_3 = t23:FindFirstChild("Particles")
							t2_3 = t2_3 and t2_3:FindFirstChild("Main")
						else
							t2_3 = t23
						end
						if not (t7.Done[t4_2] or t2_3 and t2_3.Enabled) then
							break
						end
						t7.Done[t4_2] = true
						t7.Index = t7.Index + 1
					end
					t24 = t23 and t23:FindFirstChildOfClass("ProximityPrompt")
					if t24 and t24.Enabled then
						s85.SetStatus("CDK", t21 .. ": activating torch " .. t4_2 .. "/3")
						t2_4 = { Index = t4_2, At = t5 }
						t7.Attempt = t2_4
						if s2_14.Prompt(t23) or t7.Attempt ~= t2_4 then
							return true
						end
						t7.Attempt = nil
						return true
					end
					s85.SetStatus("CDK", t21 .. ": waiting for torch " .. t4_2 .. "/3 prompt")
					return true
				end
				if s3_10.DimensionState and s3_10.DimensionState.Name == t21 then
					s3_10.DimensionState = nil
					return false
				end
				return false
			end
			s2_14.Queen = function()
				if s2_14.Dimension("HeavenlyDimension") then
					return
				end
				local t10 = s85.FindLive({ "Cake Queen" })
				local t12 = not t10
				if not t10 then
					t12 = s85.FindHint({ "Cake Queen" })
					if not t12 then
						if s3_10.Target and not s145(s3_10.Target) then
							s3_10.Target = nil
							s3_10.DimensionWait = os.clock() + 8
						end
						s143()
						local t2 = os.clock()
						local t3 = s3_10.DimensionWait
						if t3 then
							if not (t2 < t3) then
								if s2_14.Approach(s2_14.Spawn("Cake Queen", s2_14.QueenSpawn), 100) then
									s85.Hop("CDK", "CakeQueen")
									return
								end
								return
							end
						elseif not (t2 < 0) then
							if s2_14.Approach(s2_14.Spawn("Cake Queen", s2_14.QueenSpawn), 100) then
								s85.Hop("CDK", "CakeQueen")
								return
							end
							return
						end
						s117()
						s85.SetStatus("CDK", "Waiting for Heavenly Dimension teleport")
						return
					end
				end
				if s3_10.Request then
					s85.Cancel("CDK")
				end
				s3_10.MissingSince = nil
				s85.SetStatus("CDK", "Good trial 3: defeating Cake Queen")
				if t10 then
					s3_10.Target = t10
					s147(t10)
					return
				end
				s116(t12.HumanoidRootPart.CFrame * CFrame.new(s77.OrderOffset))
			end
			s2_14.Haze = function()
				local t5 = s75:FindFirstChild("QuestHaze")
				if t5 then
					local t11 = {}
					for _, t3 in ipairs(t5:GetChildren()) do
						if t3:IsA("ValueBase") then
							local t5_1 = tonumber(t3.Value)
							if t5_1 and t5_1 > 0 then
								t11[#t11 + 1] = t3.Name
							end
						end
					end
					if #t11 ~= 0 then
						local t9 = s18()
						local t13 = { Names = t11 }
						local t2_1 = s2_14.NearbyMob(t9.Position, math.huge, function(u31)
							local u5 = s86.Matches(u31.Name, t13)
							if u5 then
								return u31:FindFirstChild("HazeESP") ~= nil
							end
							return u5
						end)
						if t2_1 then
							s85.SetStatus("CDK", "Evil trial 2: clearing nearest Haze enemy: " .. t2_1.Name)
							s147(t2_1)
							return
						end
						s143()
						local t2_2
						local t3_1
						local t4
						for _, t6 in ipairs(t11) do
							local t11_1 = s2_14.Spawn(t6)
							if t11_1 then
								local t15 = (t9.Position - t11_1.Position).Magnitude
								if t15 then
									if t2_2 then
										if t15 < t2_2 then
											t2_2 = t15
											t3_1 = t11_1
											t4 = t6
										end
									else
										t2_2 = t15
										t3_1 = t11_1
										t4 = t6
									end
								end
							end
						end
						if t3_1 then
							s85.SetStatus("CDK", "Approaching nearest Haze spawn: " .. t4)
							s116(t3_1 + Vector3.new(0, 18, 0))
							return
						end
						s117()
						s85.SetStatus("CDK", "Waiting for Haze enemy spawns")
						return
					end
					s143()
					s117()
					s3_10.ProgressAt = -math.huge
					return
				end
				s143()
				s117()
				s85.SetStatus("CDK", "Waiting for QuestHaze")
			end
			s2_14.Reaper = function(t36)
				if s2_14.Dimension("HellDimension") then
					return
				end
				local t1 = s85.FindLive({ "Soul Reaper" })
				if t1 then
					s2_14.TakeDamage(t1)
					return
				end
				s2_14.ClearDamage()
				s143()
				if s99("Hallow Essence") then
					local t1_1 = s85.MapPart("Detection", s2_14.Summoner.Position)
					local t3
					if t1_1 then
						t3 = t1_1.CFrame or s2_14.Summoner
					else
						t3 = s2_14.Summoner
					end
					local t6 = s85
					t6.SetStatus("CDK", "Evil trial 3: summoning Soul Reaper with Hallow Essence")
					if s2_14.Approach(t3, 3) then
						assert(s100("Hallow Essence"), "Hallow Essence disappeared before summon")
						local t2_1 = s71.firetouchinterest
						if t2_1 then
							repeat
								if not t1_1 then
									return
								end
								if type(t2_1) ~= "function" then
									return
								end
								if not (os.clock() - (s3_10.LastSummon or -math.huge) >= 2) then
									return
								end
								s3_10.LastSummon = os.clock()
								t2_1(s18(), t1_1, 0)
							until t6
						else
							t2_1 = firetouchinterest
							if t1_1 and type(t2_1) == "function" then
								if os.clock() - (s3_10.LastSummon or -math.huge) >= 2 then
									s3_10.LastSummon = os.clock()
									t2_1(s18(), t1_1, 0)
									if not t6 then
										repeat
											if type(t2_1) ~= "function" then
												return
											end
											if not (os.clock() - (s3_10.LastSummon or -math.huge) >= 2) then
												return
											end
											s3_10.LastSummon = os.clock()
											t2_1(s18(), t1_1, 0)
										until t6
									end
									t2_1(s18(), t1_1, 1)
								end
								return
							end
							return
						end
						t2_1(s18(), t1_1, 1)
						return
					end
					return
				end
				local t1_2 = s85.FindHint({ "Soul Reaper" })
				if t1_2 then
					s116(t1_2.HumanoidRootPart.CFrame)
					s85.SetStatus("CDK", "Waiting for Soul Reaper replication")
					return
				end
				if os.clock() - (s3_10.BonesAt or -math.huge) >= 2 then
					s3_10.Bones = s98("Bones", "Check")
					s3_10.BonesAt = os.clock()
				end
				local t1_4 = s3_10.Bones
				if s93("CDK") then
					if type(t1_4) ~= "number" or not (t1_4 >= 50) then
						s79.FarmBones(t36, "Yama", nil, "CDK", "Bones")
						return
					end
					s85.SetStatus("CDK", "Rolling Bones for Hallow Essence")
					s2_14.Remote("BonesRoll", "Bones", "Buy", 1, 1)
				end
			end
			s2_14.FinalReady = function(t18)
				local t1 = type(t18) == "table"
				if t1 then
					t1 = type(t18.Good) == "number"
					if t1 then
						t1 = type(t18.Evil) == "number"
						if t1 then
							t1 = t18.Good >= 3
							if t1 then
								return t18.Evil >= 3
							end
						end
					end
				end
				return t1
			end
			s2_14.FinalPartPosition = function(t37)
				if t37 then
					if t37:IsA("BasePart") then
						return t37.CFrame
					end
					if t37:IsA("Model") then
						return t37:GetPivot()
					end
					return
				end
				return nil
			end
			s2_14.FinalDialogue = function(t10)
				local t2 = os.clock()
				local t3 = t10.DialogueUntil
				if t3 then
					if t3 < t2 then
						return
					end
				elseif t2 > 0 then
					return
				end
				local t2_1 = os.clock()
				local t3_1 = t10.NextDialogue
				if t3_1 then
					if t2_1 < t3_1 then
						return
					end
				elseif t2_1 < 0 then
					return
				end
				local t2_2 = s75:FindFirstChild("PlayerGui")
				if t2_2 then
					local t2_3 = t2_2:FindFirstChild("Main")
					if t2_3 then
						local t2_4 = t2_3:FindFirstChild("Dialogue")
						if t2_4 and t2_4.Visible then
							t10.NextDialogue = os.clock() + 0.5
							local t12 = t2_4:FindFirstChild("TextFrame") or t2_4
							local t5 = t12.AbsolutePosition + t12.AbsoluteSize / 2
							local t12_1 = game:GetService("VirtualUser")
							t12_1:Button1Down(t5)
							t12_1:Button1Up(t5)
						end
					end
				end
			end
			s2_14.Final = function(t4, t5)
				if not s93("CDK") then
					return
				end
				if t4.Owned["Cursed Dual Katana"] then
					s85.Complete("CDK")
					return
				end
				local t17 = s75.Character
				local t19 = s18()
				local t21 = t17 and t17:FindFirstChildOfClass("Humanoid")
				if not t19 or not t21 then
					return
				end
				if t21.Health <= 0 then
					return
				end
				t5 = t5 or s2_14.Progress()
				if s93("CDK") and s2_14.FinalReady(t5) then
					local t3 = s3_10.Final
					local t22
					if t3 and t3.JobId == game.JobId and t3.Character == t17 and t3.Epoch == s3_10.Epoch then
						t22 = t3
					else
						s143()
						s117()
						local t3_1 = { JobId = game.JobId, Character = t17, Epoch = s3_10.Epoch, Stage = "Scrolls" }
						s3_10.Final = t3_1
						t22 = t3_1
					end
					local t15 = function()
						local u3 = s93("CDK")
						if u3 then
							u3 = s3_10.Final == t22
							if u3 then
								u3 = s3_10.Epoch == t22.Epoch
								if u3 then
									u3 = s75.Character == t17
									if u3 then
										u3 = s18() == t19
										if u3 then
											return t21.Health > 0
										end
									end
								end
							end
						end
						return u3
					end
					s2_14.FinalDialogue(t22)
					local t8 = s2_14.AvailableSwords()[1] or "Tushita"
					if s79.EnsureSword(t4, t8) and t15() then
						local t3_2 = s85.FindLive({ "Cursed Skeleton Boss" })
						if t3_2 then
							t22.Stage = "Fight"
							t22.Target = t3_2
							t22.BossSeen = true
							t22.MissingBossSince = nil
							s85.SetStatus("CDK", "Final: fighting Cursed Skeleton Boss with " .. t8)
							s147(t3_2)
							return
						end
						s143()
						local t4_1 = t22.Target and t22.Target:FindFirstChildOfClass("Humanoid")
						if t22.BossSeen and t4_1 and t4_1.Health <= 0 then
							t22.Target = nil
							t22.BossSeen = nil
							local t7 = os.clock()
							t22.Stage = "Reward"
							t22.RewardUntil = t7 + 5
							s79.ReadAt = -math.huge
						end
						if t22.BossSeen then
							t22.MissingBossSince = t22.MissingBossSince or os.clock()
							if os.clock() - t22.MissingBossSince < 10 then
								s117()
								s85.SetStatus("CDK", "Final: waiting for boss replication / reward confirmation")
								return
							end
							t22.Target = nil
							t22.BossSeen = nil
							t22.Stage = "Approach"
						end
						if t22.Stage == "Reward" then
							s117()
							s85.SetStatus("CDK", "Final: checking inventory for Cursed Dual Katana")
							if os.clock() < t22.RewardUntil then
								return
							end
							local t3_3 = s79.Snapshot(true)
							if not t15() then
								return
							end
							if t3_3.Owned["Cursed Dual Katana"] then
								s85.Complete("CDK")
								return
							end
							local t7_2 = os.clock()
							t22.Stage = "Approach"
							t22.NextStart = t7_2 + 3
						end
						local t23 = s2_14.Map("Cursed")
						if t23 then
							for _, t7_1 in ipairs({ "Good", "Evil" }) do
								local t12 = t23
								local t3_4 = t23.FindFirstChild
								local t13
								if t7_1 == "Good" then
									t13 = "Pedestal1"
								else
									t13 = "Pedestal2"
								end
								local t11 = t3_4(t12, t13, true)
								local t12_2 = t11 and t11:FindFirstChildOfClass("ProximityPrompt")
								if t5[t7_1] ~= 3 and not (t12_2 and t12_2.Enabled) then
									continue
								end
								t22.Stage = "Scrolls"
								local t3_6 = s85.SetStatus
								local t5_1
								if t7_1 ~= "Good" then
									t5_1 = "Yama"
								else
									t5_1 = "Tushita"
								end
								t3_6("CDK", "Final: claiming last " .. t5_1 .. " fragment at scroll pedestal")
								if s2_14.Approach(s2_14.FinalPartPosition(t11) or s2_14.Room, 6) then
									local t3_8 = os.clock()
									local t4_8 = t22.NextScroll
									if t4_8 then
										if t3_8 < t4_8 then
											return
										end
									elseif t3_8 < 0 then
										return
									end
									t22.NextScroll = os.clock() + 2
									local t5_2 = s2_14.Progress(true, t7_1)
									if t15() then
										if t5_2[t7_1] == 3 then
											if s2_14.Prompt(t11) then
												t22.DialogueUntil = os.clock() + 5
												s3_10.ProgressAt = -math.huge
												return
											end
										elseif t12_2 and t12_2.Parent and t12_2.Enabled and s2_14.Prompt(t11) then
											t22.DialogueUntil = os.clock() + 5
											s3_10.ProgressAt = -math.huge
											return
										end
										return
									end
									return
								end
								return
							end
							local t4_3 = s85.FindLive({ "Cursed Skeleton" })
							if t4_3 then
								local t12_1 = t4_3:FindFirstChild("HumanoidRootPart")
								if t12_1 and (t12_1.Position - s2_14.BossRoom.Position).Magnitude <= 200 then
									s85.SetStatus("CDK", "Final: clearing Cursed Skeletons in the boss chamber")
									s147(t4_3)
									return
								end
							end
							local t11_1 = t23:FindFirstChild("Pedestal3", true)
							local t4_5 = s2_14.FinalPartPosition(t11_1)
							if t22.Stage == "Scrolls" then
								t22.Stage = "Approach"
							end
							if t22.Stage == "Approach" then
								s85.SetStatus("CDK", "Final: approaching Alucard Gem pedestal")
								if not s2_14.Approach(t4_5 or s2_14.Room, 6) then
									return
								end
								if not t11_1 then
									s85.SetStatus("CDK", "Final: waiting for Pedestal3 replication")
									return
								end
								local t3_7 = os.clock()
								local t4_7 = t22.NextStart
								if t4_7 then
									if t3_7 < t4_7 then
										return
									end
								elseif t3_7 < 0 then
									return
								end
								local t12_4 = t11_1:FindFirstChildOfClass("ProximityPrompt")
								if t12_4 and t12_4.Enabled then
									s85.SetStatus("CDK", "Final: combining six fragments at Alucard Gem pedestal")
									local t3_10 = os.clock()
									local t4_9 = t22.NextMerge
									if t4_9 then
										if t4_9 <= t3_10 and s2_14.Prompt(t11_1) then
											t22.NextMerge = os.clock() + 2
											t22.DialogueUntil = os.clock() + 5
											s3_10.ProgressAt = -math.huge
											return
										end
									elseif t3_10 >= 0 and s2_14.Prompt(t11_1) then
										t22.NextMerge = os.clock() + 2
										t22.DialogueUntil = os.clock() + 5
										s3_10.ProgressAt = -math.huge
										return
									end
									return
								end
								local t3_9 = s2_14.Remote("BossTrial", "CDKQuest", "StartTrial", "Boss")
								if not t15() then
									return
								end
								t22.NextStart = os.clock() + 8
								if t3_9 == false then
									s85.SetStatus("CDK", "Final: boss trial rejected; rechecking scroll rewards")
									s3_10.ProgressAt = -math.huge
									return
								end
								local t6_5 = os.clock()
								t22.Stage = "WaitDoor"
								t22.StartedAt = t6_5
								t22.DialogueUntil = os.clock() + 5
							end
							local t11_2 = t23:FindFirstChild("PlacedGem", true)
							local t12_3
							if t11_2 then
								t12_3 = t11_2:IsA("BasePart") and t11_2.Transparency < 0.05
								if t11_2:IsA("Model") then
									for _, t4_10 in ipairs(t11_2:GetDescendants()) do
										if t4_10:IsA("BasePart") and t4_10.Transparency < 0.05 then
											t12_3 = true
											break
										end
									end
								end
							else
								t12_3 = t11_2
							end
							if t22.Stage ~= "WaitDoor" then
								s85.SetStatus("CDK", "Final: entering chamber / waiting for Cursed Skeleton Boss")
								if s2_14.Approach(s2_14.BossRoom, 5) then
									if t22.Stage == "Enter" then
										local t6_3 = os.clock()
										t22.Stage = "WaitBoss"
										t22.SpawnUntil = t6_3 + 20
									end
									local t3_13 = os.clock()
									local t4_11 = t22.SpawnUntil
									if t4_11 then
										if not (t4_11 <= t3_13) then
											return
										end
									elseif not (t3_13 >= 0) then
										return
									end
									local t6_4 = os.clock()
									t22.Stage = "Approach"
									t22.NextStart = t6_4 + 3
									return
								end
								return
							end
							s85.SetStatus("CDK", "Final: waiting for Alucard Gem / chamber opening")
							s117()
							if t12_3 then
								t22.Stage = "Enter"
								return
							end
							if not (t22.NextStart <= os.clock()) then
								return
							end
							t22.Stage = "Approach"
							return
						end
						s85.SetStatus("CDK", "Final: loading cursed room behind the mansion")
						if s2_14.Approach(s2_14.Room, 8) then
							local t3_5 = os.clock()
							local t4_4 = t22.NextStream
							if t4_4 then
								if not (t4_4 <= t3_5) then
									return
								end
							elseif not (t3_5 >= 0) then
								return
							end
							t22.NextStream = os.clock() + 8
							task.spawn(function()
								pcall(function()
									s75:RequestStreamAroundAsync(s2_14.Room.Position, 5)
								end)
							end)
						end
					end
				end
			end
			s2_14.HopNeeded = function(t20)
				local t1 = s2_14.Progress(true)
				if s2_14.InDimension("HellDimension") then
					return false
				end
				if s2_14.InDimension("HeavenlyDimension") then
					return false
				end
				if t20 ~= "CastleRaid" then
					local t3 = t20 == "CakeQueen"
					if t3 then
						t3 = t1.Good == -5
						if t3 then
							local t1_1 = s85.FindLive({ "Cake Queen" })
							t3 = not t1_1
							if not t1_1 then
								return not s85.FindHint({ "Cake Queen" })
							end
						end
					end
					return t3
				end
				local t2 = t1.Good == -4
				if t2 then
					local t3_1 = s2_14.CastleMob()
					t2 = not t3_1
					if not t3_1 then
						return not s2_14.CastleMob(true)
					end
				end
				return t2
			end
			s2_14.Step = function(t29)
				local t30, t2 = s2_14.Plan(t29, s3_10.Training, s2_14.AvailableSwords())
				if t30 ~= "Complete" then
					if t30 ~= "Missing" then
						if t30 ~= "Mastery" then
							s3_10.Training = nil
							if not (s75.Data.Level.Value < 2200) then
								if s2_14.OpenRoom(t29) then
									local t3 = s2_14.Progress()
									if s93("CDK") then
										local t2_1 = tostring(t3.Good) .. ":" .. tostring(t3.Evil)
										if s3_10.Phase ~= t2_1 then
											if s3_10.Request then
												s85.Cancel("CDK")
											end
											s2_14.ClearDamage()
											s3_10.Phase = t2_1
											s3_10.MissingSince = nil
											s3_10.Target = nil
											s3_10.DimensionWait = nil
											s3_10.RaidWait = nil
										end
										if s2_14.FinalReady(t3) then
											s2_14.ClearDamage()
											s2_14.Final(t29, t3)
											return
										end
										local t4
										if t3.Good ~= -2 and t3.Good < 4 then
											t4 = "Good"
										else
											t4 = "Evil"
										end
										local t2_2 = s79.EnsureSword
										local t32
										if t4 ~= "Good" then
											t32 = "Yama"
										else
											t32 = "Tushita"
										end
										if t2_2(t29, t32) then
											local t6 = t3[t4]
											if not (t6 >= -2) then
												if t4 ~= "Good" then
													if t6 == -3 then
														local t7 = s85.FindLive({ "Marine Commodore" })
														s85.SetStatus("CDK", "Evil trial 1: Pain and Suffering")
														s2_14.TakeDamage(t7, s2_14.Spawn("Marine Commodore", s2_14.PainSpawn))
														return
													end
													if t6 == -4 then
														s2_14.ClearDamage()
														s2_14.Haze()
														return
													end
													if t6 == -5 then
														s2_14.Reaper(t29)
														return
													end
												else
													s2_14.ClearDamage()
													if t6 == -3 then
														s2_14.Boats()
														return
													end
													if t6 == -4 then
														s2_14.CastleRaid()
														return
													end
													if t6 == -5 then
														s2_14.Queen()
														return
													end
												end
												return
											end
											s2_14.ClearDamage()
											s2_14.BeginTrial(t4)
											return
										end
										return
									end
									return
								end
								return
							end
							s85.SetStatus("CDK", "CDK trials require level 2200 or higher")
							return
						end
						s3_10.Training = t2
						s79.FarmBones(t29, t2, nil, "CDK")
						return
					end
					s143()
					s117()
					s85.SetStatus("CDK", "Requires " .. t2 .. "; obtain both Yama and Tushita first")
					s70("Auto Cursed Dual Katana requires Yama and Tushita.", "cdk-missing", 5)
					return
				end
				s85.Complete("CDK")
			end
			s80.SetStatus = function(t22)
				if s80.Status ~= t22 then
					s80.Status = t22
					print("[Teddy Hub][Haki] " .. t22)
				end
			end
			s80.Canonical = function(t25)
				if type(t25) ~= "string" then
					return
				end
				local t23 = t25:gsub("^[Hh][Aa][Kk][Ii]%s*:%s*", ""):match("^%s*(.-)%s*$")
				for _, t2 in ipairs(s80.Names) do
					if t23:lower() ~= t2:lower() then
						continue
					end
					return t2
				end
			end
			s80.Read = function(arg1)
				if not arg1 and s80.Owned and os.clock() - (s80.ReadAt or 0) < 1 then
					return s80.Owned
				end
				if not s158 then
					s158 = require(s38:WaitForChild("ItemReplicationService"))
					s159 = require(s38:WaitForChild("ItemConfig"))
				end
				local t6 = s158:GetItems(s158.KEYS.IS_OWNED)
				assert(type(t6) == "table", "Aura ownership inventory is unavailable")
				local t8 = {}
				for _, t3_1 in pairs(t6) do
					if t3_1.Value == true then
						local t10 = s159.match(t3_1.ItemId)
						if type(t10.asNullable) ~= "function" then
							if type(t10.unwrap) == "function" then
								t10 = t10:unwrap()
							end
						else
							t10 = t10:asNullable()
						end
						if type(t10) == "table" then
							local t5 = t10.Index or {}
							local t6_2 = t10.Display or {}
							if t5.IdType == "Skin" and t10.Skin and t10.Skin.Type == "Aura" then
								local t5_1 = s80.Canonical(t5.StorageKey)
								if not t5_1 then
									t5_1 = s80.Canonical(t6_2.Name)
									if not t5_1 then
										continue
									end
								end
								t8[t5_1] = true
							end
						end
					end
				end
				local t6_1 = os.clock()
				s80.Owned = t8
				s80.ReadAt = t6_1
				return t8
			end
			s80.ReadCrafting = function(arg1)
				if not arg1 and s80.Crafting and os.clock() - (s80.CraftingAt or 0) < 5 then
					return s80.Crafting
				end
				s80.JuiceRemote = s80.JuiceRemote or require(s38.Modules.Net):RemoteFunction("JuiceNetworkRF")
				local t17 = s80.JuiceRemote:InvokeServer({ Context = "GetRecipesAndMaterials" })
				assert(type(t17) == "table" and type(t17.Recipes) == "table" and type(t17.Materials) == "table", "Aura recipe/material inventory is unavailable")
				local t7_1 = os.clock()
				s80.Crafting = t17
				s80.CraftingAt = t7_1
				return t17
			end
			s80.Acquired = function(t15)
				local t10 = s80.Read(t15)
				local t11 = s80.ReadCrafting(t15)
				local t13 = {}
				for _, t3 in ipairs(s80.Names) do
					t13[t3] = t10[t3] or t11.Recipes[t3] == true
				end
				return t13
			end
			s80.NeedBerry = function(t18, t19)
				local t2 = require(s38.Definitions.Skin.Recipe).match(t18, "Skin")
				for t2_1, t3 in pairs(t2:unwrap().Ingredients) do
					local t5 = s159.match(t2_1):unwrap().Index.StorageKey
					local t6 = tonumber(t19.Materials[t5])
					if t6 then
						if not (t6 < t3) then
							continue
						end
						return t5, t3, t6
					end
					local t6_1 = 0
					if not (t6_1 < t3) then
						continue
					end
					return t5, t3, t6_1
				end
			end
			s80.SelectColor = function(t25, t26)
				local t2 = s80.Canonical(s80.Target)
				if t2 and not t25[t2] and t26.Recipes[t2] == true then
					return t2
				end
				local t7 = {}
				for _, t3 in ipairs(s80.Names) do
					if not t25[t3] and t26.Recipes[t3] == true then
						t7[#t7 + 1] = t3
					end
				end
				s80.Cancel()
				s114()
				local t2_2 = s80
				local t4
				if not (#t7 > 0) then
					t4 = nil
				else
					t4 = t7[math.random(#t7)]
					if not t4 then
						t4 = nil
						t2_2.Target = t4
						s71.__TeddyHubHakiTarget = s80.Target
						s80.BerryTarget = nil
						s80.EmptySince = nil
						s80.NextHop = nil
						return s80.Target
					end
				end
				t2_2.Target = t4
				s71.__TeddyHubHakiTarget = s80.Target
				s80.BerryTarget = nil
				s80.EmptySince = nil
				s80.NextHop = nil
				return s80.Target
			end
			s80.FindCraftNPC = function()
				local t11 = s18()
				local t2 = workspace:FindFirstChild("NPCs")
				if t11 and t2 then
					local t13
					local t15
					for _, t3 in ipairs(t2:GetChildren()) do
						if t3.Name == "Barista" and t3:IsA("Model") and t3:GetAttribute("NPCLoaded") == true then
							local t7 = t3:FindFirstChild("HumanoidRootPart")
							if not t7 then
								t7 = t3.PrimaryPart
								if not t7 then
									continue
								end
							end
							local t6 = (t11.Position - t7.Position).Magnitude
							if t13 then
								if t6 < t13 then
									t13 = t6
									t15 = t3
								end
							else
								t13 = t6
								t15 = t3
							end
						end
					end
					return t15
				end
			end
			s80.ApproachCrafter = function()
				local t12 = s18()
				local t6 = s80.FindCraftNPC()
				if t12 then
					if t6 then
						local t2 = t6:FindFirstChild("HumanoidRootPart") or t6.PrimaryPart
						if not ((t12.Position - t2.Position).Magnitude < 15) then
							s80.SetStatus("Approaching Barista to craft " .. s80.Target)
							s116(t2.CFrame * CFrame.new(0, 0, 5))
							return false
						end
						return true
					end
					local t14
					local t16
					for _, t3 in ipairs(s11:GetTagged("JuiceBar")) do
						local t5 = t3:FindFirstChild("StandPart")
						if t5 and t5:IsA("BasePart") then
							local t6_1 = (t12.Position - t5.Position).Magnitude
							if t14 then
								if t6_1 < t14 then
									t16 = t5.CFrame
									t14 = t6_1
								end
							else
								t16 = t5.CFrame
								t14 = t6_1
							end
						end
					end
					local t2_2 = s80.SetStatus
					local t3_1
					if t16 then
						t3_1 = "Approaching JuiceBar / waiting for Barista: " .. s80.Target or "Waiting for Barista / JuiceBar to load"
					else
						t3_1 = "Waiting for Barista / JuiceBar to load"
					end
					t2_2(t3_1)
					if t16 then
						s116(t16 + Vector3.new(0, 3, 0))
						return false
					end
					return false
				end
				return false
			end
			s80.Craft = function(arg1, t33)
				local t2 = s80.SelectColor(arg1, t33)
				if t2 then
					if s80.NeedBerry(t2, t33) then
						return false
					end
					s80.Cancel()
					s80.BerryTarget = nil
					local t3 = os.clock()
					local t5 = s80.NextCraft
					if t5 then
						if t3 < t5 then
							return true
						end
					elseif t3 < 0 then
						return true
					end
					if s93("Haki") then
						if s80.ApproachCrafter() then
							s117()
							local t32 = s80.ReadCrafting(true)
							if s93("Haki") then
								if s80.Read(true)[t2] then
									return true
								end
								if s80.NeedBerry(t2, t32) then
									return true
								end
								local t7 = s18()
								local t8 = s80.FindCraftNPC()
								t8 = t8 and (t8:FindFirstChild("HumanoidRootPart") or t8.PrimaryPart)
								local t5_1 = s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
								if t7 then
									if t8 then
										if t5_1 then
											if not (t5_1.Health <= 0) then
												if not ((t7.Position - t8.Position).Magnitude >= 15) then
													s80.NextCraft = os.clock() + 15
													s80.SetStatus("Crafting legendary Haki: " .. t2)
													local t31_1 = s80.JuiceRemote:InvokeServer({ Context = "Craft", StorageName = t2 })
													print("[Teddy Hub][Haki] Craft response: " .. tostring(t31_1))
													s80.ReadAt = -math.huge
													s80.CraftingAt = -math.huge
													if t31_1 then
														s80.ConfirmUntil = os.clock() + 35
														return true
													end
													s80.SetStatus("Craft rejected: " .. t2 .. "; retrying in 15 seconds")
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
			s80.BerryPosition = function(t31, t32, t33)
				if t31 then
					local t2 = t31.Parent
					if t2 then
						if t31:GetAttribute(t32) ~= t33 then
							return
						end
						local t33_1 = t2:GetAttribute("CFrame")
						local t29 = t2:GetAttribute(t32)
						if typeof(t33_1) ~= "CFrame" or typeof(t29) ~= "CFrame" then
							return
						end
						return t33_1:ToWorldSpace(t29)
					end
				end
			end
			s80.FindBerry = function(t30)
				local t12 = s18()
				if t12 then
					local t13
					local t15
					for _, t3 in ipairs(s11:GetTagged("BerryBush")) do
						for t7, t8 in pairs(t3:GetAttributes()) do
							if t8 == t30 and t7:match("^_BerryCFrame%d+$") then
								local t6 = s80.BerryIgnored[t3]
								local t27 = s80.BerryPosition(t3, t7, t30)
								if t27 then
									local t5 = not t6
									if t6 then
										if not (os.clock() >= (t6[t7] or 0)) then
											continue
										end
									elseif not t5 then
										continue
									end
									local t5_1 = (t12.Position - t27.Position).Magnitude
									local t6_2 = not t13
									if t13 then
										if not (t5_1 < t13) then
											continue
										end
									elseif not t6_2 then
										continue
									end
									t15 = { Bush = t3, Slot = t7, Berry = t30, Position = t27, Attempts = 0 }
									t13 = t5_1
								end
							end
						end
					end
					return t15
				end
			end
			s80.CollectBerry = function(t28, t29)
				local t27 = s80.SelectColor(t28, t29)
				if t27 then
					local t4, t2, t3 = s80.NeedBerry(t27, t29)
					if t4 then
						local t9 = s80.BerryTarget
						if t9 then
							if t9.Berry ~= t4 or not s80.BerryPosition(t9.Bush, t9.Slot, t4) then
								s114()
								s80.BerryTarget = nil
								t9 = s80.FindBerry(t4)
								s80.BerryTarget = t9
								if not t9 then
									s80.EmptySince = s80.EmptySince or os.clock()
									s114()
									if not (os.clock() - s80.EmptySince < 5) then
										s114()
										s80.Hop("berry", t4)
										return
									end
									s80.SetStatus("No " .. t4 .. " found; waiting for replication before API hop")
									return
								end
							end
						else
							t9 = s80.FindBerry(t4)
							s80.BerryTarget = t9
							if not t9 then
								s80.EmptySince = s80.EmptySince or os.clock()
								s114()
								if not (os.clock() - s80.EmptySince < 5) then
									s114()
									s80.Hop("berry", t4)
									return
								end
								s80.SetStatus("No " .. t4 .. " found; waiting for replication before API hop")
								return
							end
						end
						if s80.Request then
							s80.Cancel()
						end
						s80.EmptySince = nil
						s80.SetStatus("Collecting " .. t4 .. " " .. t3 .. "/" .. t2 .. " for " .. t27)
						if s116(t9.Position + Vector3.new(0, 2, 0)) then
							local t1_2 = os.clock()
							local t2_1 = s80.NextClaim
							if t2_1 then
								if t1_2 < t2_1 then
									return
								end
							elseif t1_2 < 0 then
								return
							end
							if s93("Haki") then
								local t1_3 = s80.BerryPosition(t9.Bush, t9.Slot, t4)
								if t1_3 then
									if not ((s18().Position - t1_3.Position).Magnitude > 15) then
										s80.NextClaim = os.clock() + 0.5
										s80.ClaimRemote = s80.ClaimRemote or require(s38.Modules.Net):RemoteFunction("ClaimBerry")
										local t30 = s80.ClaimRemote:InvokeServer(t9.Bush.Parent.Name, t9.Slot)
										s80.CraftingAt = -math.huge
										t9.Attempts = t9.Attempts + 1
										if t30 or t9.Attempts >= 3 then
											local t1_5 = s80.BerryIgnored[t9.Bush] or {}
											s80.BerryIgnored[t9.Bush] = t1_5
											local t2_3 = t9.Slot
											local t3_3 = os.clock()
											local t5
											if t30 then
												t5 = 5
											else
												t5 = 60
											end
											t1_5[t2_3] = t3_3 + t5
											s80.BerryTarget = nil
											if not t30 then
												print("[Teddy Hub][Haki] Berry claim rejected: " .. t4 .. "; skipping slot temporarily")
											end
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
						return
					end
					s80.Craft(t28, t29)
				end
			end
			s80.Complete = function(t29)
				for _, t2 in ipairs(s80.Names) do
					if t29[t2] then
						continue
					end
					return false
				end
				return true
			end
			s80.Cancel = function()
				s80.Epoch = s80.Epoch + 1
				if s80.Request then
					s89.HopPending = false
				end
				s80.Request = nil
			end
			s80.CanHop = function(t27)
				local t2 = s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
				local t29 = s75.Data:FindFirstChild("Fragments")
				local t1 = s93("Haki")
				if t1 then
					local t1_1 = s80.Request == t27
					if t1_1 then
						local t1_2 = s80.Epoch == t27.Epoch
						if t1_2 then
							if t27.Slug == "berry" then
								local t1_4 = s80.Target == t27.Target
								if not t1_4 then
									return t1_4
								end
							end
							local t1_3 = game.PlaceId == t27.PlaceId
							if t1_3 then
								if t2 then
									local t1_5 = t2.Health > 0
									if t1_5 then
										if t29 then
											t29 = t29.Value >= s80.Price
											if t29 then
												local t1_6 = s86.HasProtectedItem()
												t29 = not t1_6
												if not t1_6 then
													return not s99("Holy Torch")
												end
											end
										end
										return t29
									end
									return t1_5
								end
								return t2
							end
							return t1_3
						end
						return t1_2
					end
					return t1_1
				end
				return t1
			end
			s80.Hop = function(t17, t18)
				local t2 = t17 or "haki"
				if s86.SupportsApi(t2) then
					if s80.Request then
						if not (s86.TeleportTimeout <= os.clock() - s80.Request.Started) then
							return
						end
						s80.Cancel()
						s80.NextHop = os.clock() + s86.RetrySeconds
						s80.SetStatus("Haki API/teleport timed out; retrying")
						return
					end
					if os.clock() < (s80.NextHop or 0) then
						return
					end
					if s86.HasProtectedItem() or s99("Holy Torch") then
						s80.SetStatus("Hop paused: carrying a protected item")
						return
					end
					local t3_1 = {
						Epoch = s80.Epoch,
						PlaceId = game.PlaceId,
						Started = os.clock(),
						Slug = t2,
						Berry = t18,
						Target = s80.Target,
					}
					s80.Request = t3_1
					s89.HopPending = true
					local t4_1 = s80.SetStatus
					local t5
					if t2 == "berry" then
						t5 = "Searching Berry API: " .. t18 or "Searching Haki API for missing legendary colors"
					else
						t5 = "Searching Haki API for missing legendary colors"
						t4_1(t5)
						task.spawn(function()
							local u3, u4 = xpcall(function()
								local v12 = s86.FetchServers(t2)
								if s80.CanHop(t3_1) then
									local v21 = s80.Acquired(true)
									local v20 = {}
									local v22 = {}
									if t2 ~= "berry" then
										for _, v9 in ipairs(s80.Names) do
											local exitTo
											while true do
												if v21[v9] then
													exitTo = 1
												else
													v22[#v22 + 1] = v9
													v22[#v22 + 1] = "Haki: " .. v9
													local t110_26_1 = table.pack(f_1())
													if t110_26_1[1] then
														v9 = t110_26_1[3]
														continue
													end
												end
												break
											end
											if exitTo ~= 1 then
												break
											end
										end
										for _, v13_1 in ipairs(v12) do
											local exitTo2
											while true do
												if type(v13_1) == "table" then
													local v2_4 = s80.Canonical(v13_1.name)
													if v2_4 and not v21[v2_4] then
														v20[#v20 + 1] = v13_1
														local t116_47_1 = table.pack(f_1())
														if t116_47_1[1] then
															v13_1 = t116_47_1[3]
															continue
														end
													else
														exitTo2 = 1
														break
													end
												else
													exitTo2 = 1
												end
												break
											end
											if exitTo2 ~= 1 then
												break
											end
										end
									else
										v22 = { t18, "Berry: " .. t18 }
										for _, v3 in ipairs(v12) do
											local exitTo3
											while true do
												if type(v3) == "table" and type(v3.name) == "string" then
													local v9_1 = v3.name:gsub("^[Bb][Ee][Rr][Rr][Yy]%s*:%s*", ""):match("^%s*(.-)%s*$")
													if v9_1 and v9_1:lower() == t18:lower() then
														v20[#v20 + 1] = v3
														local t19_41_1 = table.pack(f_1())
														if t19_41_1[1] then
															v3 = t19_41_1[3]
															continue
														end
													else
														exitTo3 = 1
														break
													end
												else
													exitTo3 = 1
												end
												break
											end
											if exitTo3 ~= 1 then
												break
											end
										end
									end
									local v19 = s86.SelectServer(v20, { Slug = t2, Names = v22 })
									if v19 then
										if s80.CanHop(t3_1) then
											if t2 ~= "berry" then
												local v9_2 = s80.Acquired(true)
												if s80.Complete(v9_2) then
													return "All legendary recipes already learned"
												end
												local v2_3 = s80.Canonical(s98("ColorsDealer", "1"))
												if v2_3 and not v9_2[v2_3] then
													return "Missing recipe found in current server; staying"
												end
											else
												if s80.Read(true)[t3_1.Target] then
													return "Berry requirement already met; staying to craft"
												end
												if s80.NeedBerry(t3_1.Target, s80.ReadCrafting(true)) ~= t18 then
													return "Berry requirement already met; staying to craft"
												end
												if s80.FindBerry(t18) then
													return "Matching berry found in current server; staying"
												end
											end
											if s80.CanHop(t3_1) then
												local v20_1 = s38:FindFirstChild("__ServerBrowser")
												assert(v20_1 and v20_1:IsA("RemoteFunction"), "Server browser is unavailable")
												s89.BossVisited[v19] = os.time()
												s89.BossVisited[game.JobId] = os.time()
												s105()
												if s80.CanHop(t3_1) then
													t3_1.Teleport = true
													t3_1.Started = os.clock()
													local v2_6 = s80.SetStatus
													local v3_2
													if t2 ~= "berry" then
														v3_2 = "Hopping to a missing legendary Haki recipe"
													else
														v3_2 = "Hopping for " .. t18 .. " / " .. t3_1.Target
														if not v3_2 then
															v3_2 = "Hopping to a missing legendary Haki recipe"
															v2_6(v3_2)
															assert(v20_1:InvokeServer("teleport", v19) ~= false, "Haki server teleport was rejected")
															return
														end
													end
													v2_6(v3_2)
													assert(v20_1:InvokeServer("teleport", v19) ~= false, "Haki server teleport was rejected")
													return
												end
												return "Haki search cancelled"
											end
											return "Haki search cancelled"
										end
										return "Haki search cancelled"
									end
									return "No matching " .. t2 .. " API server; retrying"
								end
								return "Haki search cancelled"
							end, debug.traceback)
							if s89.Generation ~= s90 then
								return
							end
							if s80.Request ~= t3_1 then
								return
							end
							if u3 and t3_1.Teleport then
								return
							end
							s80.Request = nil
							s89.HopPending = false
							s80.NextHop = os.clock() + s86.RetrySeconds
							local u5 = s80.SetStatus
							local u6
							if u3 then
								u6 = u4 or "Haki search cancelled"
							else
								u6 = "Haki API error; see console"
							end
							u5(u6)
							if u3 then
								return
							end
							s92(u4, "Haki", "APIHop")
						end)
						return
					end
					t4_1(t5)
					task.spawn(function()
						local u3, u4 = xpcall(function()
							local v12 = s86.FetchServers(t2)
							if s80.CanHop(t3_1) then
								local v21 = s80.Acquired(true)
								local v20 = {}
								local v22 = {}
								if t2 ~= "berry" then
									for _, v9 in ipairs(s80.Names) do
										local exitTo
										while true do
											if v21[v9] then
												exitTo = 1
											else
												v22[#v22 + 1] = v9
												v22[#v22 + 1] = "Haki: " .. v9
												local t110_26_1 = table.pack(f_1())
												if t110_26_1[1] then
													v9 = t110_26_1[3]
													continue
												end
											end
											break
										end
										if exitTo ~= 1 then
											break
										end
									end
									for _, v13_1 in ipairs(v12) do
										local exitTo2
										while true do
											if type(v13_1) == "table" then
												local v2_4 = s80.Canonical(v13_1.name)
												if v2_4 and not v21[v2_4] then
													v20[#v20 + 1] = v13_1
													local t116_47_1 = table.pack(f_1())
													if t116_47_1[1] then
														v13_1 = t116_47_1[3]
														continue
													end
												else
													exitTo2 = 1
													break
												end
											else
												exitTo2 = 1
											end
											break
										end
										if exitTo2 ~= 1 then
											break
										end
									end
								else
									v22 = { t18, "Berry: " .. t18 }
									for _, v3 in ipairs(v12) do
										local exitTo3
										while true do
											if type(v3) == "table" and type(v3.name) == "string" then
												local v9_1 = v3.name:gsub("^[Bb][Ee][Rr][Rr][Yy]%s*:%s*", ""):match("^%s*(.-)%s*$")
												if v9_1 and v9_1:lower() == t18:lower() then
													v20[#v20 + 1] = v3
													local t19_41_1 = table.pack(f_1())
													if t19_41_1[1] then
														v3 = t19_41_1[3]
														continue
													end
												else
													exitTo3 = 1
													break
												end
											else
												exitTo3 = 1
											end
											break
										end
										if exitTo3 ~= 1 then
											break
										end
									end
								end
								local v19 = s86.SelectServer(v20, { Slug = t2, Names = v22 })
								if v19 then
									if s80.CanHop(t3_1) then
										if t2 ~= "berry" then
											local v9_2 = s80.Acquired(true)
											if s80.Complete(v9_2) then
												return "All legendary recipes already learned"
											end
											local v2_3 = s80.Canonical(s98("ColorsDealer", "1"))
											if v2_3 and not v9_2[v2_3] then
												return "Missing recipe found in current server; staying"
											end
										else
											if s80.Read(true)[t3_1.Target] then
												return "Berry requirement already met; staying to craft"
											end
											if s80.NeedBerry(t3_1.Target, s80.ReadCrafting(true)) ~= t18 then
												return "Berry requirement already met; staying to craft"
											end
											if s80.FindBerry(t18) then
												return "Matching berry found in current server; staying"
											end
										end
										if s80.CanHop(t3_1) then
											local v20_1 = s38:FindFirstChild("__ServerBrowser")
											assert(v20_1 and v20_1:IsA("RemoteFunction"), "Server browser is unavailable")
											s89.BossVisited[v19] = os.time()
											s89.BossVisited[game.JobId] = os.time()
											s105()
											if s80.CanHop(t3_1) then
												t3_1.Teleport = true
												t3_1.Started = os.clock()
												local v2_6 = s80.SetStatus
												local v3_2
												if t2 ~= "berry" then
													v3_2 = "Hopping to a missing legendary Haki recipe"
												else
													v3_2 = "Hopping for " .. t18 .. " / " .. t3_1.Target
													if not v3_2 then
														v3_2 = "Hopping to a missing legendary Haki recipe"
														v2_6(v3_2)
														assert(v20_1:InvokeServer("teleport", v19) ~= false, "Haki server teleport was rejected")
														return
													end
												end
												v2_6(v3_2)
												assert(v20_1:InvokeServer("teleport", v19) ~= false, "Haki server teleport was rejected")
												return
											end
											return "Haki search cancelled"
										end
										return "Haki search cancelled"
									end
									return "Haki search cancelled"
								end
								return "No matching " .. t2 .. " API server; retrying"
							end
							return "Haki search cancelled"
						end, debug.traceback)
						if s89.Generation ~= s90 then
							return
						end
						if s80.Request ~= t3_1 then
							return
						end
						if u3 and t3_1.Teleport then
							return
						end
						s80.Request = nil
						s89.HopPending = false
						s80.NextHop = os.clock() + s86.RetrySeconds
						local u5 = s80.SetStatus
						local u6
						if u3 then
							u6 = u4 or "Haki search cancelled"
						else
							u6 = "Haki API error; see console"
						end
						u5(u6)
						if u3 then
							return
						end
						s92(u4, "Haki", "APIHop")
					end)
					return
				end
				s80.SetStatus(s86.UnsupportedApiMessage)
			end
			s80.Step = function()
				if s93("Haki") then
					local t10 = s80.Read()
					if s80.Complete(t10) then
						s80.Cancel()
						s114()
						s80.Target = nil
						s71.__TeddyHubHakiTarget = nil
						s80.Completed = true
						s80.SetStatus("Completed: Pure Red, Winter Sky, Snow White owned")
						return
					end
					local t4 = os.clock()
					local t5 = s80.ConfirmUntil
					local t4_1, t9, t9_1, t8, t5_3, t4_2, t5_4, t4_3
					if t5 then
						if not (t4 < t5) then
							t4_1 = s75.Data:FindFirstChild("Fragments")
							if t4_1 then
								if not (t4_1.Value < s80.Price) then
									t9 = s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
									if s18() and t9 and not (t9.Health <= 0) then
										if s104() ~= 1 then
											if s104() ~= 2 and s104() ~= 3 then
												s80.SetStatus("Unsupported sea for Haki dealer")
												return
											end
											t9_1 = s80.ReadCrafting()
											if s93("Haki") then
												if s80.Complete(s80.Acquired()) then
													s80.CollectBerry(t10, t9_1)
													return
												end
												if os.clock() - (s80.DealerAt or -math.huge) >= 2 then
													s80.Dealer = s80.Canonical(s98("ColorsDealer", "1"))
													s80.DealerAt = os.clock()
												end
												if s93("Haki") then
													if s80.Dealer and not t10[s80.Dealer] and t9_1.Recipes[s80.Dealer] ~= true then
														s80.Cancel()
														if not (os.clock() - (s80.LastBuy or -math.huge) < 5) then
															t8 = s80.Canonical(s98("ColorsDealer", "1"))
															t5_3 = s80.Acquired(true)
															if s93("Haki") then
																if t8 then
																	if t5_3[t8] then
																		return
																	end
																	if not (t4_1.Value < s80.Price) then
																		s80.LastBuy = os.clock()
																		s80.SetStatus("Buying legendary Haki recipe: " .. t8)
																		t4_2 = s98("ColorsDealer", "2")
																		print("[Teddy Hub][Haki] Buy response: " .. tostring(t4_2))
																		s80.ReadAt = -math.huge
																		s80.CraftingAt = -math.huge
																		s80.DealerAt = -math.huge
																		if t4_2 ~= 1 and t4_2 ~= 2 then
																			if t4_2 ~= 0 then
																				s80.SetStatus("Dealer offer unavailable; checking again")
																				return
																			end
																			s80.SetStatus("Recipe purchase rejected: insufficient currency")
																			return
																		end
																		s80.ReadCrafting(true)
																		t5_4 = s80.SetStatus
																		if t4_2 ~= 2 then
																			t4_3 = "Recipe learned: " .. t8
																		else
																			t4_3 = "Recipe already learned: " .. t8
																			if not t4_3 then
																				t4_3 = "Recipe learned: " .. t8
																				t5_4(t4_3)
																				return
																			end
																		end
																		t5_4(t4_3)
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
													s80.Hop()
													return
												end
												return
											end
											return
										end
										s80.SetStatus("Traveling to Sea 2 for Legendary Haki")
										s106()
										return
									end
									s80.Cancel()
									s80.SetStatus("Waiting for character")
									return
								end
								s80.Cancel()
								s71.autohakilegendary = false
								s80.SetStatus("Stopped: insufficient fragments (need 7500)")
								s70("Auto Haki Legendary stopped: not enough fragments (need 7500).", "haki-fragments", 5)
								return
							end
							s80.SetStatus("Waiting for fragment data")
							return
						end
					elseif not (t4 < 0) then
						t4_1 = s75.Data:FindFirstChild("Fragments")
						if t4_1 then
							if not (t4_1.Value < s80.Price) then
								t9 = s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
								if s18() and t9 and not (t9.Health <= 0) then
									if s104() ~= 1 then
										if s104() ~= 2 and s104() ~= 3 then
											s80.SetStatus("Unsupported sea for Haki dealer")
											return
										end
										t9_1 = s80.ReadCrafting()
										if s93("Haki") then
											if s80.Complete(s80.Acquired()) then
												s80.CollectBerry(t10, t9_1)
												return
											end
											if os.clock() - (s80.DealerAt or -math.huge) >= 2 then
												s80.Dealer = s80.Canonical(s98("ColorsDealer", "1"))
												s80.DealerAt = os.clock()
											end
											if s93("Haki") then
												if s80.Dealer and not t10[s80.Dealer] and t9_1.Recipes[s80.Dealer] ~= true then
													s80.Cancel()
													if not (os.clock() - (s80.LastBuy or -math.huge) < 5) then
														t8 = s80.Canonical(s98("ColorsDealer", "1"))
														t5_3 = s80.Acquired(true)
														if s93("Haki") then
															if t8 then
																if t5_3[t8] then
																	return
																end
																if not (t4_1.Value < s80.Price) then
																	s80.LastBuy = os.clock()
																	s80.SetStatus("Buying legendary Haki recipe: " .. t8)
																	t4_2 = s98("ColorsDealer", "2")
																	print("[Teddy Hub][Haki] Buy response: " .. tostring(t4_2))
																	s80.ReadAt = -math.huge
																	s80.CraftingAt = -math.huge
																	s80.DealerAt = -math.huge
																	if t4_2 ~= 1 and t4_2 ~= 2 then
																		if t4_2 ~= 0 then
																			s80.SetStatus("Dealer offer unavailable; checking again")
																			return
																		end
																		s80.SetStatus("Recipe purchase rejected: insufficient currency")
																		return
																	end
																	s80.ReadCrafting(true)
																	t5_4 = s80.SetStatus
																	if t4_2 ~= 2 then
																		t4_3 = "Recipe learned: " .. t8
																	else
																		t4_3 = "Recipe already learned: " .. t8
																		if not t4_3 then
																			t4_3 = "Recipe learned: " .. t8
																			t5_4(t4_3)
																			return
																		end
																	end
																	t5_4(t4_3)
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
												s80.Hop()
												return
											end
											return
										end
										return
									end
									s80.SetStatus("Traveling to Sea 2 for Legendary Haki")
									s106()
									return
								end
								s80.Cancel()
								s80.SetStatus("Waiting for character")
								return
							end
							s80.Cancel()
							s71.autohakilegendary = false
							s80.SetStatus("Stopped: insufficient fragments (need 7500)")
							s70("Auto Haki Legendary stopped: not enough fragments (need 7500).", "haki-fragments", 5)
							return
						end
						s80.SetStatus("Waiting for fragment data")
						return
					end
					s80.SetStatus("Waiting for Haki inventory confirmation")
				end
			end
			s82.Ready = function(t19)
				local t3 = s75.Character
				t3 = t3 and t3:FindFirstChildOfClass("Humanoid")
				local t2 = s104()
				local t4 = s89.Generation == s90
				if t4 then
					t4 = s71[t19.Flag] == true
					if t4 then
						local t5 = s89.HopPending
						t4 = not t5
						if not t5 then
							t4 = s89.ActiveWorkflow ~= t19.Owner
							if t4 then
								local t5_1 = t19.Owner == "TTK" and s79.Request
								t4 = not t5_1
								if not t5_1 then
									local t5_2 = t19.Owner == "Haki" and s80.Request
									t4 = not t5_2
									if not t5_2 then
										t4 = t3 ~= nil
										if t4 then
											t4 = t3.Health > 0
											if t4 then
												t4 = t2 == 2
												if not t4 then
													t4 = t19.Owner == "Haki"
													if t4 then
														return t2 == 3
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
				return t4
			end
			s82.Step = function(t9)
				local t14 = s82.Entries[t9]
				if not s82.Ready(t14) then
					return
				end
				local t2 = os.clock()
				local t3 = t14.NextCheck
				if t3 then
					if t2 < t3 then
						return
					end
				elseif t2 < 0 then
					return
				end
				t14.NextCheck = os.clock() + 5
				local t16
				if t9 ~= "Sword" then
					t16 = s80
				else
					t16 = s79 or s80
				end
				if os.clock() - (t16.LastBuy or -math.huge) < 5 then
					return
				end
				local t2_2 = s98(t14.Command, "1")
				if s82.Ready(t14) then
					local t5
					if t9 ~= "Sword" then
						t5 = s80.Canonical(t2_2)
						if not t5 then
							return
						end
						if s80.Acquired()[t5] then
							return
						end
					else
						t5 = s79.Canonical(t2_2)
						if not t5 then
							return
						end
						if not table.find(s79.Swords, t5) then
							return
						end
						if s79.Snapshot().Owned[t5] then
							return
						end
					end
					local t2_3 = s75:FindFirstChild("Data")
					t2_3 = t2_3 and t2_3:FindFirstChild(t14.Currency)
					if t2_3 and not (t2_3.Value < t14.Price) then
						if s82.Ready(t14) then
							local t10 = s98(t14.Command, "1")
							if t9 ~= "Sword" then
								if s80.Canonical(t10) ~= t5 then
									return
								end
							else
								local t3_2 = s79.Canonical(t10)
								if t3_2 then
									if t3_2 ~= t5 then
										return
									end
								elseif s80.Canonical(t10) ~= t5 then
									return
								end
							end
							if s82.Ready(t14) then
								if not (t2_3.Value < t14.Price) then
									t16.LastBuy = os.clock()
									local t2_4 = s98(t14.Command, "2")
									print("[Teddy Hub][" .. t14.Title .. "] " .. t5 .. ": " .. tostring(t2_4))
									if t9 ~= "Sword" then
										s80.ReadAt = -math.huge
										s80.CraftingAt = -math.huge
										s80.DealerAt = -math.huge
										return
									end
									s79.ReadAt = -math.huge
									return
								end
								return
							end
							return
						end
						return
					end
					s70(t14.Title .. ": need " .. t14.Price .. " " .. t14.Currency .. ".", t14.Flag .. "-currency", 15)
				end
			end
			local s161 = function(t35)
				if s89.SoulGuitarOwned then
					s89.SoulGuitarOwned = true
					return true
				end
				if s99("Skull Guitar") then
					s89.SoulGuitarOwned = true
					return true
				end
				if s99("Soul Guitar") then
					s89.SoulGuitarOwned = true
					return true
				end
				local t1 = t35["Skull Guitar"]
				if t1 and t1 > 0 then
					s89.SoulGuitarOwned = true
					return true
				end
				local t1_1 = t35["Soul Guitar"]
				if t1_1 and t1_1 > 0 then
					s89.SoulGuitarOwned = true
					return true
				end
				if os.clock() - (s89.LastRemote.SoulOwnership or -math.huge) >= 5 then
					s89.LastRemote.SoulOwnership = os.clock()
					s89.LastSoulBuyCheck = s98("soulGuitarBuy", true)
					s89.SoulGuitarOwned = s89.LastSoulBuyCheck == "[You already own this item.]"
				end
				return s89.SoulGuitarOwned == true
			end
			local s162 = function(t12)
				if type(t12) ~= "table" then
					return false
				end
				for _, t3 in ipairs(s19) do
					if t12[t3] ~= true then
						return false
					end
				end
				return true
			end
			local s163 = function(arg1, t37, t38, t39)
				if arg1 then
					return "owned"
				end
				local t1 = t37["Dark Fragment"]
				if t1 then
					if not (t1 < 1) then
						local t1_1 = t37.Ectoplasm
						if t1_1 then
							if not (t1_1 < 250) then
								local t1_2 = t37.Bones
								if t1_2 then
									if not (t1_2 < 500) then
										if s162(t38) then
											if not (t39 < s77.MinSoulGuitarFragments) then
												return "buy"
											end
											return "fragments"
										end
										return "puzzle"
									end
									return "bones"
								end
								return "bones"
							end
							return "ectoplasm"
						end
						return "ectoplasm"
					end
					return "dark-fragment"
				end
				return "dark-fragment"
			end
			local s164 = function(t24)
				if s93("SoulGuitar") then
					if s104() ~= 3 then
						return false
					end
					local t6 = s75.Character
					if t6 then
						local t26 = t6
						local t25 = t6.FindFirstChildOfClass(t26, "Humanoid")
						if t25 then
							if not (t25.Health <= 0) then
								if s18() then
									local t2 = t24["Dark Fragment"]
									if not t2 then
										return false
									end
									if t2 < 1 then
										return false
									end
									local t2_1 = t24.Ectoplasm
									if not t2_1 then
										return false
									end
									if t2_1 < 250 then
										return false
									end
									local t2_2 = t24.Bones
									if not t2_2 then
										return false
									end
									if t2_2 < 500 then
										return false
									end
									if s150() < s77.MinSoulGuitarFragments then
										return false
									end
									if os.clock() - (s89.LastRemote.SoulBuy or -math.huge) < 5 then
										return false
									end
									s89.LastRemote.SoulBuy = os.clock()
									s96("Soul Guitar: checking purchase eligibility")
									s98("soulGuitarBuy", true)
									upv27[2290533849] = nil
									upv63[14] = nil
									upv222[""] = t26
								end
								return false
							end
							return false
						end
					end
					return false
				end
				return false
			end
			local s165 = function(arg1)
				if arg1 or not (s89.PuzzleReadAt and os.clock() - s89.PuzzleReadAt < 1) then
					local t2 = s98("GuitarPuzzleProgress", "Check")
					assert(t2 == nil or t2 == false or type(t2) == "table", "Unexpected GuitarPuzzleProgress Check response")
					s89.PuzzleProgress = t2
					s89.PuzzleReadAt = os.clock()
					return t2
				end
				return s89.PuzzleProgress
			end
			local s166 = function(t27)
				local t1 = s152[t27]
				if (t1.Sea ~= 2 or s106()) and (t1.Sea ~= 3 or s107()) then
					s96("farm " .. t27)
					local t2 = s157(t1.Names)
					if t2 then
						s147(t2)
						return
					end
					s143()
					local t2_1 = os.clock()
					if s89.MaterialName ~= t27 then
						s89.MaterialName = t27
						s89.MaterialSpawnIndex = 1
						s89.MaterialSpawnAt = t2_1
					elseif t2_1 - s89.MaterialSpawnAt > 12 then
						s89.MaterialSpawnIndex = s89.MaterialSpawnIndex % #t1.Spawns + 1
						s89.MaterialSpawnAt = t2_1
					end
					s116(t1.Spawns[s89.MaterialSpawnIndex] * CFrame.new(0, 20, 0))
				end
			end
			s78.Owned = function()
				local t6 = s75:FindFirstChild("Data")
				t6 = t6 and t6:FindFirstChild("Race")
				local t2 = t6 ~= nil
				if t2 then
					return t6.Value == "Ghoul"
				end
				return t2
			end
			s78.Trace = function(t30)
				if s89.GhoulPhase ~= t30 then
					s89.GhoulPhase = t30
				end
			end
			s78.CharacterReady = function()
				if s93("Ghoul") then
					local t10 = s75.Character
					t10 = t10 and t10:FindFirstChildOfClass("Humanoid")
					if s18() and t10 and t10.Health > 0 then
						return true
					end
					s86.Cancel()
					s78.Trace("WaitCharacter")
					s78.SetStatus("Waiting for character")
					return false
				end
				return false
			end
			s78.ReadEctoplasm = function(t9)
				s78.Trace("ReadEctoplasm")
				local t2 = s160(t9)
				if s78.CharacterReady() then
					local t2_1 = t2.Ectoplasm or 0
					assert(type(t2_1) == "number" and t2_1 >= 0, "Ectoplasm quantity is invalid")
					s89.GhoulCount = t2_1
					return t2_1
				end
				return nil
			end
			s78.FarmEctoplasm = function()
				if s78.CharacterReady() then
					s78.Trace("FarmEctoplasm")
					if s89.BossRequest then
						s86.Cancel()
					end
					s166("Ectoplasm")
					s78.SetStatus("Farming Ectoplasm " .. s89.GhoulCount .. "/" .. s77.GhoulEctoplasmTarget)
				end
			end
			s78.SetStatus = function(t36)
				if s89.GhoulStatus ~= t36 then
					s89.GhoulStatus = t36
					s91("Ghoul: " .. t36)
					if s78.StatusChanged then
						local t37, t38 = xpcall(function()
							s78.StatusChanged(t36)
						end, debug.traceback)
						if not t37 then
							s92(t38, "Ghoul", "UIStatus")
						end
					end
				end
			end
			s78.Complete = function()
				s78.Trace("Completed")
				s71.autoghoulrace = false
				s86.Cancel()
				s143()
				s117()
				s78.SetStatus("Ghoul Race acquired")
				s70("Ghoul Race acquired; workflow stopped.", "ghoul-owned", 5)
			end
			s78.HopAllowed = function()
				local t2 = s93("Ghoul")
				if t2 then
					t2 = s71.autofarmboss ~= true
					if t2 then
						local t4 = s78.Owned()
						t2 = not t4
						if not t4 then
							local t4_1 = s99("Hellfire Torch")
							t2 = not t4_1
							if not t4_1 then
								t2 = (s89.GhoulCount or 0) >= s77.GhoulEctoplasmTarget
								if t2 then
									return os.clock() >= (s89.GhoulRewardUntil or 0)
								end
							end
						end
					end
				end
				return t2
			end
			s78.CheckUnlocked = function()
				s78.Trace("CheckUnlock")
				if os.clock() - (s89.LastRemote.GhoulCheck or -math.huge) < 5 then
					return
				end
				local t2_1 = s98("Ectoplasm", "BuyCheck", 4)
				if s78.CharacterReady() then
					s89.LastRemote.GhoulCheck = os.clock()
					if s89.GhoulCheckResult ~= t2_1 then
						s91("Ghoul BuyCheck response: " .. tostring(t2_1))
					end
					s89.GhoulCheckResult = t2_1
					s89.GhoulUnlocked = t2_1 == 1
				end
			end
			s78.Exchange = function(t34)
				if not s78.CharacterReady() then
					return
				end
				s78.Trace("TravelToGhoulNPC")
				s143()
				if s89.BossRequest then
					s86.Cancel()
				end
				local t1 = s78.SetStatus
				local t2
				if t34 ~= "Change" then
					t2 = "Exchanging Hellfire Torch for Ghoul Race"
				else
					t2 = "Changing back to unlocked Ghoul Race"
				end
				t1(t2)
				if not s116(s78.NPC) then
					return
				end
				s117()
				if os.clock() - (s89.LastRemote.GhoulExchange or -math.huge) < 5 then
					return
				end
				local t3_1 = s18()
				local t2_2 = s75.Character
				t2_2 = t2_2 and t2_2:FindFirstChildOfClass("Humanoid")
				if not s93("Ghoul") then
					return
				end
				if not t3_1 then
					return
				end
				if not t2_2 then
					return
				end
				if t2_2.Health <= 0 then
					return
				end
				if (t3_1.Position - s78.NPC.Position).Magnitude > 8 then
					return
				end
				if t34 == "Buy" then
					local t1_1 = s78.ReadEctoplasm(true)
					if not t1_1 then
						return
					end
					if not s99("Hellfire Torch") then
						return
					end
					if t1_1 < s77.GhoulEctoplasmTarget then
						return
					end
				end
				if s18() ~= t3_1 then
					return
				end
				if t2_2.Health <= 0 then
					return
				end
				if (t3_1.Position - s78.NPC.Position).Magnitude > 8 then
					return
				end
				s89.LastRemote.GhoulExchange = os.clock()
				local t1_2 = s78.Trace
				local t2_3
				if t34 == "Buy" then
					t2_3 = "BuyGhoul"
				else
					t2_3 = nil --[[ constant not decoded ]]
				end
				t1_2(t2_3)
				local t1_3 = s98("Ectoplasm", t34, 4)
				if s93("Ghoul") then
					s89.InventoryReadAt = -math.huge
					if t34 == "Change" then
						s89.GhoulChangeAttempted = true
					end
					s89.GhoulExchangeAwaiting = os.clock() + 5
					s91("Ghoul " .. t34 .. " response: " .. tostring(t1_3))
					if s78.Owned() then
						s78.Complete()
						return
					end
					s78.SetStatus("Waiting for race confirmation / exchange retry")
				end
			end
			s78.Step = function()
				if s93("Ghoul") then
					s78.Trace("CheckRace")
					if s78.Owned() then
						s78.Complete()
						return
					end
					if s78.CharacterReady() then
						local t2 = os.clock()
						local t6 = s89.GhoulExchangeAwaiting
						local t2_1
						if t6 then
							if not (t2 < t6) then
								s78.Trace("TravelSea2")
								if s106() then
									s78.CheckUnlocked()
									if s78.CharacterReady() then
										if s78.Owned() then
											s78.Complete()
											return
										end
										if s89.GhoulUnlocked and not (s99("Hellfire Torch") or s89.GhoulChangeAttempted) then
											s78.Exchange("Change")
											return
										end
										t2_1 = s78.ReadEctoplasm()
										if t2_1 then
											if not (t2_1 < s77.GhoulEctoplasmTarget) then
												if s99("Hellfire Torch") then
													s78.Exchange("Buy")
													return
												end
												s78.FindTorch()
												return
											end
											s78.FarmEctoplasm()
											return
										end
										return
									end
									return
								end
								return
							end
						elseif not (t2 < 0) then
							s78.Trace("TravelSea2")
							if s106() then
								s78.CheckUnlocked()
								if s78.CharacterReady() then
									if s78.Owned() then
										s78.Complete()
										return
									end
									if s89.GhoulUnlocked and not (s99("Hellfire Torch") or s89.GhoulChangeAttempted) then
										s78.Exchange("Change")
										return
									end
									t2_1 = s78.ReadEctoplasm()
									if t2_1 then
										if not (t2_1 < s77.GhoulEctoplasmTarget) then
											if s99("Hellfire Torch") then
												s78.Exchange("Buy")
												return
											end
											s78.FindTorch()
											return
										end
										s78.FarmEctoplasm()
										return
									end
									return
								end
								return
							end
							return
						end
						s78.Trace("ConfirmRace")
						s143()
						s117()
						s78.SetStatus("Waiting for race confirmation")
					end
				end
			end
			s78.FindTorch = function()
				if s78.CharacterReady() then
					s78.Trace("FindCaptain")
					local t5 = s86.Definitions["Cursed Captain"]
					local t3 = s86.FindActive(t5)
					if t3 then
						if s89.BossRequest then
							s86.Cancel()
						end
						s89.BossMissingSince = nil
						s89.GhoulTarget = t3
						s78.Trace("FightCaptain")
						s78.SetStatus("Fighting Cursed Captain for Hellfire Torch")
						s147(t3)
						return
					end
					s143()
					if s89.GhoulTarget then
						s89.GhoulTarget = nil
						s89.GhoulRewardUntil = os.clock() + s78.RewardGrace
						s89.InventoryReadAt = -math.huge
					end
					local t3_1 = os.clock()
					local t4 = s89.GhoulRewardUntil
					local t3_2, t3_4, t4_1, t6_1, t3_5, t4_2
					if t4 then
						if not (t3_1 < t4) then
							t3_2 = s86.FindIn(s38, t5)
							if t3_2 then
								if s89.BossRequest then
									s86.Cancel()
								end
								s89.BossMissingSince = nil
								s78.Trace("WaitCaptainReplication")
								s78.SetStatus("Approaching Cursed Captain / waiting for replication")
								s116(s108(t3_2.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
								return
							end
							s117()
							s89.BossMissingSince = s89.BossMissingSince or os.clock()
							if not (os.clock() - s89.BossMissingSince < s86.MissingGrace) then
								if s86.HasProtectedItem() then
									s86.Cancel()
									s78.SetStatus("Hop paused: carrying a protected item")
									return
								end
								t3_4 = s89.BossRequest
								if t3_4 then
									t4_1 = s78.Trace
									if t3_4.Phase ~= "Teleport" then
										t6_1 = "APISearch"
									else
										t6_1 = "APITeleport"
									end
									t4_1(t6_1)
									if not (s86.TeleportTimeout <= os.clock() - t3_4.StartedAt) then
										return
									end
									s89.BossRequest = nil
									s89.HopPending = false
									s89.BossNextHopAt = os.clock() + s86.RetrySeconds
									s78.SetStatus("API / teleport timed out; waiting to retry")
									return
								end
								t3_5 = os.clock()
								t4_2 = s89.BossNextHopAt
								if t4_2 then
									if not (t3_5 < t4_2) then
										s78.Trace("APISearch")
										s86.BeginHop(t5, "Ghoul")
										return
									end
								elseif not (t3_5 < 0) then
									s78.Trace("APISearch")
									s86.BeginHop(t5, "Ghoul")
									return
								end
								s78.SetStatus(s89.BossHopMessage or "Waiting for API retry")
								return
							end
							s78.Trace("CheckCaptainSpawn")
							s78.SetStatus("Checking Cursed Captain spawn (" .. math.ceil(s86.MissingGrace - (os.clock() - s89.BossMissingSince)) .. "s)")
							return
						end
					elseif not (t3_1 < 0) then
						t3_2 = s86.FindIn(s38, t5)
						if t3_2 then
							if s89.BossRequest then
								s86.Cancel()
							end
							s89.BossMissingSince = nil
							s78.Trace("WaitCaptainReplication")
							s78.SetStatus("Approaching Cursed Captain / waiting for replication")
							s116(s108(t3_2.HumanoidRootPart.CFrame) * CFrame.new(s77.OrderOffset))
							return
						end
						s117()
						s89.BossMissingSince = s89.BossMissingSince or os.clock()
						if not (os.clock() - s89.BossMissingSince < s86.MissingGrace) then
							if s86.HasProtectedItem() then
								s86.Cancel()
								s78.SetStatus("Hop paused: carrying a protected item")
								return
							end
							t3_4 = s89.BossRequest
							if t3_4 then
								t4_1 = s78.Trace
								if t3_4.Phase ~= "Teleport" then
									t6_1 = "APISearch"
								else
									t6_1 = "APITeleport"
								end
								t4_1(t6_1)
								if not (s86.TeleportTimeout <= os.clock() - t3_4.StartedAt) then
									return
								end
								s89.BossRequest = nil
								s89.HopPending = false
								s89.BossNextHopAt = os.clock() + s86.RetrySeconds
								s78.SetStatus("API / teleport timed out; waiting to retry")
								return
							end
							t3_5 = os.clock()
							t4_2 = s89.BossNextHopAt
							if t4_2 then
								if not (t3_5 < t4_2) then
									s78.Trace("APISearch")
									s86.BeginHop(t5, "Ghoul")
									return
								end
							elseif not (t3_5 < 0) then
								s78.Trace("APISearch")
								s86.BeginHop(t5, "Ghoul")
								return
							end
							s78.SetStatus(s89.BossHopMessage or "Waiting for API retry")
							return
						end
						s78.Trace("CheckCaptainSpawn")
						s78.SetStatus("Checking Cursed Captain spawn (" .. math.ceil(s86.MissingGrace - (os.clock() - s89.BossMissingSince)) .. "s)")
						return
					end
					s78.Trace("WaitDrops")
					s117()
					s78.SetStatus("Waiting for Cursed Captain drops")
				end
			end
			local s167 = function()
				if s106() then
					local t2 = s157({ "Darkbeard" })
					if t2 then
						s89.DarkbeardTarget = t2
						s89.DarkbeardSummonUntil = nil
						s96("fight Darkbeard for Dark Fragment")
						s147(t2)
						return
					end
					s143()
					if s89.DarkbeardTarget then
						s89.DarkbeardTarget = nil
						s89.DarkbeardSummonUntil = os.clock() + 3
						s89.InventoryReadAt = -math.huge
					end
					if s89.DarkbeardSummonUntil and os.clock() < s89.DarkbeardSummonUntil then
						s96("wait for Darkbeard summon/reward")
						s117()
						return
					end
					if s99("Fist of Darkness") then
						s96("summon Darkbeard with Fist of Darkness")
						local t10 = workspace:FindFirstChild("Map")
						if t10 then
							local t10_1 = t10:FindFirstChild("DarkbeardArena")
							if t10_1 then
								local t10_2 = t10_1:FindFirstChild("Summoner")
								if t10_2 then
									local t10_3 = t10_2:FindFirstChild("Detection")
									if t10_3 then
										if s116(t10_3.CFrame) then
											if not (os.clock() - (s89.LastRemote.DarkbeardSummon or 0) < 3) then
												assert(s100("Fist of Darkness"), "Cannot equip Fist of Darkness for Darkbeard")
												task.wait(0.3)
												if s93("SoulGuitar") then
													local t8 = s75.Character
													if t8 then
														t8 = t8:FindFirstChild("Fist of Darkness")
														t8 = t8 and t8:FindFirstChild("Handle")
													end
													local t5 = s18()
													assert(t8 and t5, "Fist of Darkness Handle or character root is unavailable")
													local t15 = s71.firetouchinterest or _G.firetouchinterest
													assert(type(t15) == "function", "Executor firetouchinterest is unavailable")
													s89.LastRemote.DarkbeardSummon = os.clock()
													local t2_3, t3_2, t4 = ipairs({ t8, t5 })
													local t61_50_1 = table.pack(f_1())
													if t61_50_1[1] then
														local t3_3 = t61_50_1[3]
														while true do
															if s93("SoulGuitar") then
																t15(t3_3, t10_3, 0)
																t15(t3_3, t10_3, 1)
																local t75_54_3 = table.pack(f_1())
																if t75_54_3[1] then
																	t3_3 = t75_54_3[3]
																	continue
																end
																s89.DarkbeardSummonUntil = os.clock() + 10
																s89.InventoryReadAt = -math.huge
																return
															end
															break
														end
														return
													end
													s89.DarkbeardSummonUntil = os.clock() + 10
													s89.InventoryReadAt = -math.huge
													return
												end
												return
											end
											return
										end
										return
									end
								end
							end
						end
						s116(CFrame.new(3777.22266, 13.319315, -3496.96118))
						s70("Waiting for DarkbeardArena.Summoner.Detection to load.", "darkbeard-map", 5)
						return
					end
					s96("Soul Guitar: collect chests for Fist of Darkness")
					s134()
				end
			end
			local s168 = function()
				local t5 = game:GetService("Lighting")
				local t6 = t5:FindFirstChildOfClass("Sky")
				if t5:GetAttribute("MoonPhase") ~= 5 then
					if t6 then
						t6 = t6.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431"
						if t6 then
							t6 = t5.ClockTime > 16
							if not t6 then
								return t5.ClockTime < 5
							end
						end
					end
				else
					t6 = t5.ClockTime > 16
					if not t6 then
						return t5.ClockTime < 5
					end
				end
				return t6
			end
			local s169 = function(t36)
				assert(t36, "Required Haunted Castle puzzle part is unavailable")
				local t1 = t36:GetFullName()
				s89.LastPuzzleClick = s89.LastPuzzleClick or {}
				if os.clock() - (s89.LastPuzzleClick[t1] or 0) < 0.75 then
					return
				end
				if s93("SoulGuitar") then
					s122(t36)
					s89.LastPuzzleClick[t1] = os.clock()
					s89.PuzzleReadAt = -math.huge
				end
			end
			local s170 = luraph_runtime6(table.pack(r93, r145, r18, r89, r156, r96))
			local s171 = function(t23, t24)
				local t6 = s89.SwampPreparation
				if not t6 then
					t6 = { Phase = "Visit", Visited = {}, Count = 0 }
					s89.SwampPreparation = t6
				end
				if t6.Phase ~= "Fight" then
					local t5 = s18()
					if t5 then
						if t6.Phase == "Visit" then
							local t1 = t6.Target
							if t1 and (not s145(t1) or t6.StartedAt and os.clock() - t6.StartedAt >= 0.5) then
								t6.Visited[t1] = true
								t6.Count = t6.Count + 1
								t6.Target = nil
								t6.StartedAt = nil
								s89.CombatFollow = nil
								s89.FastAttackTarget = nil
								s89.FastAttackTargets = nil
							end
							if not t6.Target then
								local t4 = math.huge
								for _, t2 in ipairs(t23) do
									local exitTo
									while true do
										if t6.Visited[t2] then
											exitTo = 1
										else
											local t7 = (t2.HumanoidRootPart.Position - t5.Position).Magnitude
											if not (t7 < t4) then
												exitTo = 1
												break
											end
											t6.Target = t2
											t4 = t7
											local t53_46_1 = table.pack(g_1())
											if t53_46_1[1] then
												t2 = t53_46_1[3]
												continue
											end
										end
										break
									end
									if exitTo ~= 1 then
										break
									end
								end
							end
							if t6.Target then
								s96("Soul Guitar: visiting zombie " .. math.min(6, t6.Count + 1) .. "/6", true)
								s89.FastAttackTargets = { t6.Target }
								s147(t6.Target)
								if s89.CombatFollow and s89.CombatFollow.Target == t6.Target then
									if (t6.Target.HumanoidRootPart.Position - t5.Position).Magnitude <= 60 then
										t6.StartedAt = t6.StartedAt or os.clock()
									end
									return false
								end
								return false
							end
							t6.Phase = "Gather"
							s89.CombatFollow = nil
							s89.FastAttackTarget = nil
							s89.FastAttackTargets = nil
						end
						s96("Soul Guitar: returning to swamp centre to gather zombies", true)
						if not ((t5.Position - (t24 * CFrame.new(0, 20, 0)).Position).Magnitude > 10) then
							s114()
							s89.SwampBring = nil
							t6.Phase = "Fight"
							return true
						end
						s116(t24 * CFrame.new(0, 20, 0))
						return false
					end
					return false
				end
				return true
			end
			local s172 = function()
				local t16 = workspace:FindFirstChild("Enemies")
				local t30 = s18()
				if t16 and t30 then
					local t17 = s153.Swamp
					if s89.ZombieBatch or not ((t30.Position - t17.Position).Magnitude > 50) then
						local t24 = {}
						if s89.ZombieBatch then
							for _, t4 in ipairs(s89.ZombieBatch) do
								local exitTo
								while true do
									if t4.Parent ~= t16 or not s145(t4) then
										exitTo = 1
									else
										t24[#t24 + 1] = t4
										local t56_56_1 = table.pack(g_1())
										if t56_56_1[1] then
											t4 = t56_56_1[3]
											continue
										end
									end
									break
								end
								if exitTo ~= 1 then
									break
								end
							end
							if #t24 == 0 then
								s143()
								s117()
								s89.PuzzleReadAt = -math.huge
								return
							end
						else
							for _, t7 in ipairs(t16:GetChildren()) do
								if s145(t7) and s156(t7.Name) == "Living Zombie" and (t7.HumanoidRootPart.Position - t17.Position).Magnitude < 500 then
									t24[#t24 + 1] = t7
								end
							end
							if #t24 < 6 then
								s143()
								s117()
								s96("Soul Guitar: waiting for six zombies (" .. #t24 .. "/6)")
								s70("Swamp puzzle: waiting for six living zombies before attacking.", "swamp-zombies", 5)
								return
							end
							table.sort(t24, function(arg1, arg2)
								return arg1.Humanoid.Health > arg2.Humanoid.Health
							end)
							while #t24 > 6 do
								table.remove(t24)
							end
							s89.ZombieBatch = t24
						end
						if #t24 < 6 and not (s89.SwampBring and s89.SwampBring.Killing) then
							local t6_1 = {}
							local t19, t20, t21 = ipairs(t24)
							local t8_54_1 = table.pack(g_1())
							if t8_54_1[1] then
								local t10 = t8_54_1[3]
								while true do
									t6_1[t10] = true
									local t39_58_1 = table.pack(g_1())
									if not t39_58_1[1] then
										break
									end
									t10 = t39_58_1[3]
								end
							end
							for _, t13 in ipairs(t16:GetChildren()) do
								local t26 = t13:FindFirstChild("HumanoidRootPart")
								if #t24 < 6 and not t6_1[t13] and s145(t13) and t26 and s156(t13.Name) == "Living Zombie" and (t26.Position - t17.Position).Magnitude < 500 then
									t24[#t24 + 1] = t13
									t6_1[t13] = true
								end
							end
							s89.CombatFollow = nil
							s89.FastAttackTarget = nil
							s89.FastAttackTargets = nil
							if #t24 < 6 then
								s96("Soul Guitar: waiting for missing zombie to spawn (" .. #t24 .. "/6)", true)
								return
							end
							s89.ZombieBatch = t24
							s89.SwampBring = nil
							s89.SwampPreparation = nil
						end
						if s171(t24, t17) then
							s96("Soul Guitar: fighting swamp zombies (" .. #t24 .. nil --[[ constant not decoded ]], true)
							if s170(t24[1], t24, t17, true) then
								local t3_2
								local t4_1 = 60
								for _, t17_1 in ipairs(t24) do
									local exitTo2
									while true do
										local t5 = (t17_1.HumanoidRootPart.Position - t30.Position).Magnitude
										if not (t5 <= 60) then
											exitTo2 = 1
										elseif t3_2 then
											if not (t5 < t4_1) then
												exitTo2 = 1
												break
											end
											t3_2 = t17_1
											t4_1 = t5
											local t88_94_1 = table.pack(g_1())
											if t88_94_1[1] then
												t17_1 = t88_94_1[3]
												continue
											end
										else
											t3_2 = t17_1
											t4_1 = t5
											local t66_87_1 = table.pack(g_1())
											if t66_87_1[1] then
												t17_1 = t66_87_1[3]
												continue
											end
										end
										break
									end
									if exitTo2 ~= 1 then
										break
									end
								end
								if t3_2 then
									s89.FastAttackTargets = t24
									s147(t3_2)
									return
								end
								s89.CombatFollow = nil
								s89.FastAttackTarget = nil
								s89.FastAttackTargets = nil
								s96("Soul Guitar: waiting for zombies to gather at swamp centre", true)
								return
							end
							s89.CombatFollow = nil
							s89.FastAttackTarget = nil
							s89.FastAttackTargets = nil
							return
						end
						return
					end
					s143()
					s116(t17 * CFrame.new(0, 20, 0))
				end
			end
			local s173 = function(t8)
				if t8 then
					local t25
					for _, t10 in ipairs(s19) do
						if t8[t10] ~= true then
							t25 = t10
							break
						end
						t25 = nil
					end
					if t25 then
						if t25 ~= "Swamp" then
							s96("Soul Guitar puzzle: " .. t25)
							s143()
							if s116(s153[t25] or s153.Lab) then
								if os.clock() - (s89.LastRemote.PuzzleAdvance or 0) >= 3 and s93("SoulGuitar") then
									s89.LastRemote.PuzzleAdvance = os.clock()
									s98("GuitarPuzzleProgress", t25)
									s89.PuzzleReadAt = -math.huge
									local t6_3 = s165(true)
									if not s93("SoulGuitar") then
										return
									end
									if t6_3 and t6_3[t25] == true then
										return
									end
								end
								if t25 == "Ghost" then
									return
								end
								local t9_1 = workspace:FindFirstChild("Map")
								t9_1 = t9_1 and t9_1:FindFirstChild("Haunted Castle")
								assert(t9_1, "Map.Haunted Castle has not loaded at the puzzle location")
								if t25 ~= "Gravestones" then
									if t25 ~= "Trophies" then
										if t25 ~= "Pipes" then
											return
										end
										local t6_5 = t9_1:FindFirstChild("Lab Puzzle")
										if t6_5 then
											t6_5 = t6_5:FindFirstChild("ColorFloor")
											t6_5 = t6_5 and t6_5:FindFirstChild("Model")
										end
										assert(t6_5, "Haunted Castle Lab Puzzle.ColorFloor.Model is unavailable")
										for t17_1, t18_1 in pairs(s155) do
											local t14_1 = t6_5:FindFirstChild(t17_1)
											assert(t14_1, "Pipe floor tile is unavailable: " .. t17_1)
											if t14_1.BrickColor.Name ~= t18_1 then
												s169(t14_1)
												return
											end
										end
										return
									end
									local t17 = t9_1:FindFirstChild("Tablet")
									assert(t17, "Haunted Castle Tablet is unavailable")
									for _, t7_2 in ipairs(s20) do
										local t18 = t17:FindFirstChild(t7_2)
										local t19 = t18 and t18:FindFirstChild("Line")
										assert(t19, "Blank tablet Line is unavailable: " .. t7_2)
										if not (math.abs(t19.Position.X + 9707.86328125) > 0.05) then
											continue
										end
										s169(t18)
										return
									end
									local t6_8 = t9_1:FindFirstChild("Trophies")
									t6_8 = t6_8 and t6_8:FindFirstChild("Quest")
									assert(t6_8, "Haunted Castle Trophies.Quest is unavailable")
									for t14, t15 in pairs(s154) do
										local t7_3 = t6_8:FindFirstChild(t15)
										t7_3 = t7_3 and t7_3:FindFirstChild("Handle")
										local t11 = t17:FindFirstChild(t14)
										local t19_1 = t11 and t11:FindFirstChild("Line")
										assert(t7_3 and t19_1, "Trophy handle/tablet Line is unavailable: " .. t15)
										local t20, t21, t22, t23 = t7_3.CFrame:GetComponents()
										local t7_4
										if math.abs(t23) > 0.9 then
											t7_4 = 90
										else
											t7_4 = 0
										end
										if not (math.abs(t19_1.Rotation.Z % 180 - t7_4) > 0.1) then
											continue
										end
										s169(t11)
										return
									end
									return
								end
								local t10_1 = { "Right", "Right", "Left", "Right", "Left", "Left", "Left" }
								s89.PlacardIndex = s89.PlacardIndex or 1
								local t8_2 = s89.PlacardIndex
								local t6_6 = t9_1:FindFirstChild("Placard" .. t8_2)
								s169(t6_6 and t6_6:FindFirstChild(t10_1[t8_2]))
								s89.PlacardIndex = t8_2 % #t10_1 + 1
								return
							end
							return
						end
						s172()
						return
					end
					return
				end
				s143()
				if s168() then
					s96("start Soul Guitar gravestone event")
					if s116(s153.Grave) then
						if os.clock() - (s89.LastRemote.GravestoneStart or 0) >= 5 and s93("SoulGuitar") then
							s89.LastRemote.GravestoneStart = os.clock()
							s98("gravestoneEvent", 2)
							if s93("SoulGuitar") then
								s98("gravestoneEvent", 2, true)
								s89.PuzzleReadAt = -math.huge
								return
							end
							return
						end
						return
					end
					return
				end
				s117()
				s96("Soul Guitar: wait for full moon at night")
				s70("Soul Guitar puzzle needs a full moon at night; searching another server.", "soul-moon", 5)
				s132("moon")
			end
			local s174 = function()
				if s89.Busy then
					return
				end
				if not s93("Cyborg") then
					return
				end
				if s89.HopPending then
					if os.clock() - (s89.LastRemote.Hop or 0) < 20 then
						return
					end
					s89.HopPending = false
				end
				if os.clock() < s89.NextAction then
					return
				end
				s89.NextAction = os.clock() + s77.ActionDelay
				s89.Busy = true
				local t2_1, t3_1 = xpcall(function()
					local u3, u9 = s101()
					if s93("Cyborg") then
						if u3 then
							s89.CoreBrainSubmissionAwaiting = false
							s96("Cyborg already owned")
							s143()
							s117()
							s70("Cyborg Race is already owned.", "owned", 5)
							return
						end
						if u9 then
							s89.CoreBrainSubmissionAwaiting = false
							s89.CoreBrainSubmissionUntil = nil
						end
						local u10 = s75.Character
						local u3_1 = u10 and u10:FindFirstChildOfClass("Humanoid")
						if s18() and u3_1 and not (u3_1.Health <= 0) then
							if s89.CoreBrainSubmissionAwaiting then
								if not s99("Core Brain") and not (os.clock() >= (s89.CoreBrainSubmissionUntil or 0)) then
									s96("verify Core Brain submission")
									s143()
									;(nil)("Generation")
									error("devirt: corrupt/encrypted register index 2664 (at 88:345)")
								end
								s89.CoreBrainSubmissionAwaiting = false
								s89.CoreBrainSubmissionUntil = nil
								s89.LastRaceCheck = -math.huge
								s89.LastRaceCheckOk = false
								return
							end
							if u9 then
								s96("buy Cyborg Race")
								s143()
								s117()
								if s103() then
									if s106() then
										if not (s150() < s77.MinCyborgFragments) then
											s102()
											return
										end
										s70("Need at least 2500 Fragments to buy Cyborg Race.", "cyborg-fragments", 5)
										return
									end
									return
								end
								s96("join team")
								return
							end
							if s103() then
								if s106() then
									if s18() then
										if s75.Character:FindFirstChildOfClass("Humanoid") then
											local u4 = s121()
											if u4 then
												if s99("Core Brain") then
													s96("submit Core Brain and buy Cyborg")
													s143()
													s117()
													if not ((s18().Position - s16_1.Position).Magnitude > 14) then
														if not (os.clock() - (s89.LastRemote.Submit or 0) >= 1) then
															return
														end
														local u6_7 = s18()
														local u7_2 = game.JobId
														if s125("Core Brain") then
															task.wait(0.4)
															if s93("Cyborg") then
																if s75.Character ~= u10 then
																	return
																end
																if not (u3_1.Health <= 0) then
																	if s18() ~= u6_7 then
																		return
																	end
																	if game.JobId ~= u7_2 then
																		return
																	end
																	if s99("Core Brain") then
																		s91("Core Brain was not consumed by RaidSummon; will retry.")
																		return
																	end
																	s89.CoreBrainSubmissionAwaiting = true
																	s89.CoreBrainSubmissionUntil = os.clock() + 10
																	s89.LastRaceCheck = -math.huge
																	s89.LastRaceCheckOk = false
																	s89.LastRemote.Submit = os.clock()
																	s91("Core Brain consumed; waiting for CyborgTrainer Check=true.")
																	return
																end
																return
															end
															return
														end
														return
													end
													s116(s16_1)
													return
												end
												local u6_2 = s123()
												if s93("Cyborg") then
													if u6_2 then
														local u6_3 = s135()
														if u6_3 then
															s89.LawSummon = nil
															s89.LawRewardUntil = os.clock() + 3
															s96("fight Order for Core Brain")
															s149(u6_3)
															return
														end
														s143()
														s117()
														local u6_4 = s89.LawSummon
														if u6_4 and u6_4.JobId == game.JobId and u6_4.Character == u10 and os.clock() < u6_4.Until then
															s96("Cyborg: waiting for Order to spawn (" .. math.ceil(u6_4.Until - os.clock()) .. "s)")
															return
														end
														s89.LawSummon = nil
														local u5 = os.clock()
														local u6_5 = s89.LawRewardUntil
														local u12
														if u6_5 then
															if not (u5 < u6_5) then
																if s99("Microchip") then
																	s96("summon Order")
																	if not ((s18().Position - s16_1.Position).Magnitude > 14) then
																		if not (os.clock() - (s89.LastRemote.Summon or 0) >= 5) then
																			return
																		end
																		assert(s100("Microchip"), "Microchip could not be equipped")
																		task.wait(0.3)
																		u12 = s18()
																		if s93("Cyborg") then
																			if s75.Character ~= u10 then
																				return
																			end
																			if not (u3_1.Health <= 0) then
																				if u12 then
																					if s99("Microchip") then
																						if u10:FindFirstChild("Microchip") then
																							if not ((u12.Position - s16_1.Position).Magnitude > 14) then
																								s122(u4)
																								s89.LastRemote.Summon = os.clock()
																								s89.LawSummon = {
																									JobId = game.JobId,
																									Character = u10,
																									Until = os.clock() + 10,
																								}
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
																			return
																		end
																		return
																	end
																	s116(s16_1)
																	return
																end
																s96("buy Law Microchip")
																s151()
																return
															end
														elseif not (u5 < 0) then
															if s99("Microchip") then
																s96("summon Order")
																if not ((s18().Position - s16_1.Position).Magnitude > 14) then
																	if not (os.clock() - (s89.LastRemote.Summon or 0) >= 5) then
																		return
																	end
																	assert(s100("Microchip"), "Microchip could not be equipped")
																	task.wait(0.3)
																	u12 = s18()
																	if s93("Cyborg") then
																		if s75.Character ~= u10 then
																			return
																		end
																		if not (u3_1.Health <= 0) then
																			if u12 then
																				if s99("Microchip") then
																					if u10:FindFirstChild("Microchip") then
																						if not ((u12.Position - s16_1.Position).Magnitude > 14) then
																							s122(u4)
																							s89.LastRemote.Summon = os.clock()
																							s89.LawSummon = {
																								JobId = game.JobId,
																								Character = u10,
																								Until = os.clock() + 10,
																							}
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
																		return
																	end
																	return
																end
																s116(s16_1)
																return
															end
															s96("buy Law Microchip")
															s151()
															return
														end
														s96("Cyborg: waiting for Core Brain reward")
														return
													end
													if s89.LawFist and s89.LawFist.Pending() then
														s96("Cyborg: verifying Fist submission before buying Law chip")
														s143()
														s117()
														return
													end
													s143()
													s117()
													if s99("Fist of Darkness") then
														s96("submit Fist of Darkness")
														if not ((s18().Position - s16_1.Position).Magnitude > 14) then
															if not (os.clock() - (s89.LastRemote.Submit or 0) >= 1) or not s100("Fist of Darkness") then
																return
															end
															task.wait(0.3)
															if s93("Cyborg") then
																s124(u4, true)
																return
															end
															return
														end
														s116(s16_1)
														return
													end
													s96("collect chests for Fist of Darkness")
													s134()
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
								return
							end
							s96("join team")
							return
						end
						s143()
						s117()
						s89.LawSummon = nil
						s96("Cyborg: waiting for character respawn")
					end
				end, debug.traceback)
				if s89.Generation ~= s90 then
					return
				end
				s89.Busy = false
				if not t2_1 and os.clock() - (s89.LastErrorLog or 0) >= 5 then
					s89.LastErrorLog = os.clock()
					s91(t3_1)
					s70("Workflow error; see executor console.", "error", 5)
				end
			end
			local s175 = function()
				if s89.Busy then
					return
				end
				if not s93("SoulGuitar") then
					return
				end
				if s89.HopPending then
					if os.clock() - (s89.LastRemote.Hop or 0) < 20 then
						return
					end
					s89.HopPending = false
				end
				if os.clock() < s89.NextAction then
					return
				end
				s89.NextAction = os.clock() + s77.ActionDelay
				s89.Busy = true
				local t5_1, t6_1 = xpcall(function()
					if s89.SoulGuitarOwned or s99("Skull Guitar") or s99("Soul Guitar") then
						s89.SoulGuitarOwned = true
						s96("Soul Guitar already owned")
						s143()
						s117()
						s70("Soul Guitar is already owned; completed.", "soul-owned", 5)
						return
					end
					local u13 = s160()
					local u2 = s161(u13)
					local u14, u11
					if not s93 then
						if s107() then
							if s164(u13) then
								return
							end
							if s93("SoulGuitar") then
								u14 = s165()
								if s93("SoulGuitar") then
									u11 = s163(false, u13, u14, s150())
									if u11 ~= "puzzle" then
										s143()
										s117()
										if u11 ~= "fragments" then
											if u11 ~= "buy" then
												return
											end
											s96("Soul Guitar: verifying purchase; response " .. tostring(s89.LastSoulBuyResponse))
											return
										end
										s96("Soul Guitar: waiting for 5000 Fragments")
										s70("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
										return
									end
									s173(u14)
									return
								end
								return
							end
							return
						end
						return
					end
					if s93("SoulGuitar") then
						if u2 then
							s96("Soul Guitar already owned")
							s143()
							s117()
							s70("Soul Guitar is already owned; completed.", "soul-owned", 5)
							return
						end
						local u2_1 = os.clock()
						local u3 = s89.SoulPurchaseVerifyUntil
						local u9, u11_1, u2_2
						if u3 then
							if not (u2_1 < u3) then
								if s103() then
									u9 = s75.Character
									u9 = u9 and u9:FindFirstChildOfClass("Humanoid")
									if s18() and u9 and not (u9.Health <= 0) then
										u11_1 = s163(false, u13, nil, s150())
										if u11_1 ~= "dark-fragment" then
											if u11_1 ~= "ectoplasm" then
												if u11_1 ~= "bones" then
													u2_2 = s75:FindFirstChild("Data")
													u2_2 = u2_2 and u2_2:FindFirstChild("Level")
													assert(u2_2 and type(u2_2.Value) == "number", "Data.Level is unavailable")
													if not (u2_2.Value < s77.MinSoulGuitarLevel) then
														if s107() then
															if s164(u13) then
																return
															end
															if s93("SoulGuitar") then
																u14 = s165()
																if s93("SoulGuitar") then
																	u11 = s163(false, u13, u14, s150())
																	if u11 ~= "puzzle" then
																		s143()
																		s117()
																		if u11 ~= "fragments" then
																			if u11 ~= "buy" then
																				return
																			end
																			s96("Soul Guitar: verifying purchase; response " .. tostring(s89.LastSoulBuyResponse))
																			return
																		end
																		s96("Soul Guitar: waiting for 5000 Fragments")
																		s70("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
																		return
																	end
																	s173(u14)
																	return
																end
																return
															end
															return
														end
														return
													end
													s96("Soul Guitar: waiting for level 2300")
													s143()
													s117()
													s70("Soul Guitar puzzle requires level 2300; material farming is complete.", "soul-level", 5)
													return
												end
												s166("Bones")
												return
											end
											s166("Ectoplasm")
											return
										end
										s167()
										return
									end
									s143()
									s117()
									return
								end
								s96("join team")
								return
							end
						elseif not (u2_1 < 0) then
							if s103() then
								u9 = s75.Character
								u9 = u9 and u9:FindFirstChildOfClass("Humanoid")
								if s18() and u9 and not (u9.Health <= 0) then
									u11_1 = s163(false, u13, nil, s150())
									if u11_1 ~= "dark-fragment" then
										if u11_1 ~= "ectoplasm" then
											if u11_1 ~= "bones" then
												u2_2 = s75:FindFirstChild("Data")
												u2_2 = u2_2 and u2_2:FindFirstChild("Level")
												assert(u2_2 and type(u2_2.Value) == "number", "Data.Level is unavailable")
												if not (u2_2.Value < s77.MinSoulGuitarLevel) then
													if s107() then
														if s164(u13) then
															return
														end
														if s93("SoulGuitar") then
															u14 = s165()
															if s93("SoulGuitar") then
																u11 = s163(false, u13, u14, s150())
																if u11 ~= "puzzle" then
																	s143()
																	s117()
																	if u11 ~= "fragments" then
																		if u11 ~= "buy" then
																			return
																		end
																		s96("Soul Guitar: verifying purchase; response " .. tostring(s89.LastSoulBuyResponse))
																		return
																	end
																	s96("Soul Guitar: waiting for 5000 Fragments")
																	s70("Need at least 5000 Fragments to buy Soul Guitar.", "soul-fragments", 5)
																	return
																end
																s173(u14)
																return
															end
															return
														end
														return
													end
													return
												end
												s96("Soul Guitar: waiting for level 2300")
												s143()
												s117()
												s70("Soul Guitar puzzle requires level 2300; material farming is complete.", "soul-level", 5)
												return
											end
											s166("Bones")
											return
										end
										s166("Ectoplasm")
										return
									end
									s167()
									return
								end
								s143()
								s117()
								return
							end
							s96("join team")
							return
						end
						s96("Soul Guitar: waiting for purchase replication")
						s143()
						s117()
					end
				end, debug.traceback)
				if s89.Generation ~= s90 then
					return
				end
				s89.Busy = false
				if not t5_1 then
					s143()
					s117()
					if os.clock() - (s89.LastSoulErrorLog or 0) >= 5 then
						s89.LastSoulErrorLog = os.clock()
						s91(t6_1)
						s70("Soul Guitar workflow error; see executor console.", "soul-error", 5)
					end
				end
			end
			assert(type(s71) == "table", "getgenv() is unavailable")
			assert(type(loadstring) == "function", "Executor loadstring is unavailable")
			local s3_11 = os.clock() + 120
			repeat
				local s24 = s38:FindFirstChild("Remotes")
				if s24 and s24:FindFirstChild("CommF_") then
					s103()
				end
				if s89.Generation ~= s90 then
					return
				end
				if s75:FindFirstChild("DataLoaded") and s24 and s24:FindFirstChild("CommF_") then
					break
				end
				task.wait(0.5)
			until s3_11 <= os.clock()
			assert(s75:FindFirstChild("DataLoaded"), "LocalPlayer.DataLoaded did not appear within 120 seconds")
			assert(s38:FindFirstChild("Remotes"), "ReplicatedStorage.Remotes is unavailable")
			assert(s38.Remotes:FindFirstChild("CommF_"), "ReplicatedStorage.Remotes.CommF_ is unavailable")
			s71.TeddyHub = s71.TeddyHub or {}
			s71.TeddyHub.Run = s174
			s71.TeddyHub.Start = function()
				s71.cyborgrace = true
				s91("Cyborg workflow enabled.")
			end
			s71.TeddyHub.Stop = function()
				s71.cyborgrace = false
				if s89.ActiveWorkflow == "Cyborg" then
					s89.HopPending = false
					s143()
					s117()
				end
				s91("Cyborg workflow disabled.")
			end
			s71.SoulGuitarCodex = {
				Run = s175,
				Start = function()
					s71.autosoulguitar = true
					s91("Soul Guitar workflow enabled.")
				end,
				Stop = function()
					s71.autosoulguitar = false
					if s89.ActiveWorkflow == "SoulGuitar" then
						s89.HopPending = false
						s143()
						s117()
					end
					s91("Soul Guitar workflow disabled.")
				end,
			}
			s71.BossFarmCodex = {
				Run = s86.Step,
				Start = function()
					s71.autofarmboss = true
					s86.Cancel()
					s91("Boss farming enabled.")
				end,
				Stop = function()
					s71.autofarmboss = false
					if s89.ActiveWorkflow ~= "Ghoul" then
						s86.Cancel()
						s86.SetStatus("Idle")
					end
				end,
			}
			s71.GhoulCodex = {
				Run = s78.Step,
				Start = function()
					s71.autoghoulrace = true
					s89.GhoulChangeAttempted = false
					s89.GhoulExchangeAwaiting = nil
					s89.GhoulCheckResult = nil
					s89.LastRemote.GhoulCheck = nil
					s78.Trace("Queued")
					s78.SetStatus("Queued")
					s91("Ghoul workflow enabled.")
				end,
				Stop = function()
					s71.autoghoulrace = false
					if s89.ActiveWorkflow == "Ghoul" then
						s86.Cancel()
						s143()
						s117()
					end
					s78.Trace("Stopped")
					s78.SetStatus("Stopped")
					s91("Ghoul workflow disabled.")
				end,
			}
			s71.HakiCodex = {
				Run = s80.Step,
				Start = function()
					s71.autohakilegendary = true
					s80.Cancel()
					s80.Completed = false
					s80.ReadAt = -math.huge
					s80.DealerAt = -math.huge
					s80.CraftingAt = -math.huge
					s80.NextHop = nil
					s80.ConfirmUntil = nil
					s80.SetStatus("Queued")
				end,
				Stop = function()
					s71.autohakilegendary = false
					s80.Cancel()
					s80.SetStatus("Stopped")
				end,
			}
			s71.TTKCodex = {
				Run = s79.Step,
				Start = function()
					s71.autottk = true
					s79.Cancel()
					s79.ReadAt = -math.huge
					s89.TTKCompleted = false
					s79.SetStatus("Queued")
				end,
				Stop = function()
					s71.autottk = false
					s79.Cancel()
					s79.SetStatus("Stopped")
				end,
			}
			for s2_15, s3_13 in pairs(s85.States) do
				local s5 = s2_15
				local s6 = s3_13
				s71[s2_15 .. "Codex"] = {
					Run = function()
						s85.Step(s5)
					end,
					Start = function()
						s71[s6.Flag] = true
						s85.Cancel(s5)
						s6.Completed = false
						s6.RewardUntil = nil
						s6.Target = nil
						if s5 == "Tushita" then
							s6.HydraReady = false
						end
						s6.ProgressAt = -math.huge
						s79.ReadAt = -math.huge
						s85.SetStatus(s5, "Queued")
					end,
					Stop = function()
						s71[s6.Flag] = false
						s85.Cancel(s5)
						s85.SetStatus(s5, "Stopped")
					end,
				}
			end
			s84.SetStatus = function(t17, t18)
				local t1 = s84.States[t17]
				if t1.Status ~= t18 then
					t1.Status = t18
					s91(t17 .. ": " .. t18)
				end
			end
			s84.Cancel = function(arg1)
				local t1 = s84.States[arg1]
				t1.Epoch = t1.Epoch + 1
				if t1.Request then
					s89.HopPending = false
				end
				t1.Request = nil
				t1.WaitSince = nil
				t1.Character = nil
				t1.Target = nil
				t1.PickupSince = nil
				t1.RewardUntil = nil
				t1.NextHop = 0
			end
			s84.FruitKey = function(t13)
				if t13 then
					if t13:IsA("Tool") then
						if t13.Name:find("Fruit", 1, true) then
							local t16 = t13:GetAttribute("OriginalName")
							local t17 = t13:FindFirstChild("OriginalName")
							if type(t16) ~= "string" and t17 and t17:IsA("StringValue") then
								t16 = t17.Value
							end
							local t2_1, t3 = pcall(function()
								return require(s38.FruitInfo)
							end)
							if t2_1 then
								local t5 = t3.List
								if t5 then
									if type(t16) ~= "string" or not t5[t16] then
										local t17_1 = t13.Name:gsub(" Fruit$", "")
										local t2_2 = t17_1 .. "-" .. t17_1
										if t5[t2_2] and t2_2 then
											return t2_2
										end
										return nil
									end
									return t16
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
			s84.CarriedFruit = function()
				local t14 = {}
				for _, t3 in pairs({ s75.Character, s75:FindFirstChild("Backpack") }) do
					for _, t6 in ipairs(t3:GetChildren()) do
						if s84.FruitKey(t6) then
							t14[#t14 + 1] = t6
						end
					end
				end
				return t14
			end
			s84.StorageSnapshot = function(arg1)
				if not arg1 and s84.StorageCache and os.clock() - (s84.StorageAt or 0) < 1 then
					return s84.StorageCache
				end
				local t24, t25 = pcall(function()
					local u5 = require(s38.ItemReplicationService)
					local u8 = require(s38.ItemConfig)
					local u6 = u5:GetItems(u5.KEYS.QUANTITY)
					assert(type(u6) == "table", "Stored fruit quantities are unavailable")
					local u10 = {}
					for _, u3 in pairs(u6) do
						assert(type(u3.Value) == "number", "Stored fruit quantity is invalid")
						if u3.Value > 0 then
							local u5_1 = u8.match(u3.ItemId):asNullable()
							assert(type(u5_1) == "table", "Stored fruit item metadata is unavailable")
							if u5_1.State and u5_1.State.StorageMethod == "StoredFruits" then
								local u6_1 = u5_1.Index and u5_1.Index.StorageKey
								assert(type(u6_1) == "string", "Stored fruit key is unavailable")
								u10[u6_1] = (u10[u6_1] or 0) + u3.Value
							end
						end
					end
					local u2_1 = s75:FindFirstChild("Data")
					if u2_1 then
						u2_1 = u2_1:FindFirstChild("FruitCap")
						u2_1 = u2_1 and tonumber(u2_1.Value)
					end
					local u3_1 = { Counts = u10 }
					if not (u2_1 and u2_1 >= 1) then
						u2_1 = nil
					end
					u3_1.Limit = u2_1
					return u3_1
				end)
				if t24 then
					local t6 = os.clock()
					s84.StorageCache = t25
					s84.StorageAt = t6
					return t25
				end
				s84.StorageCache = nil
				if not (os.clock() - (s84.StorageErrorAt or -math.huge) >= 5) then
					return nil
				end
				s84.StorageErrorAt = os.clock()
				s92(t25, "FruitSafe", "Inventory")
				return nil
			end
			s84.PendingFruit = function(t8, t9)
				local t1 = s84.CarriedFruit()
				if #t1 ~= 0 then
					local t9_1 = s84.StorageSnapshot(t9)
					local t7 = s84.CarriedFruit()
					local t11 = {}
					for _, t2 in ipairs(t7) do
						local t5 = s84.FruitKey(t2)
						local t7_1 = t9_1 and t5 and t9_1.Counts[t5]
						local t5_1, t13
						if t8 == "Pirate" then
							t5_1 = t7_1
							if t5_1 then
								t5_1 = t7_1 >= 1
								t13 = t9_1.Limit and t7_1 >= t9_1.Limit
							else
								t13 = t7_1 and t9_1.Limit and t7_1 >= t9_1.Limit
							end
						else
							t5_1 = t8 == "Factory"
							if t5_1 then
								t5_1 = t7_1
								if t5_1 then
									t5_1 = t7_1 >= 1
									t13 = t9_1.Limit and t7_1 >= t9_1.Limit
								else
									t13 = t7_1 and t9_1.Limit and t7_1 >= t9_1.Limit
								end
							else
								t13 = t7_1 and t9_1.Limit and t7_1 >= t9_1.Limit
							end
						end
						if not t5_1 and not t13 then
							t11[#t11 + 1] = t2
						end
					end
					return t11
				end
				return t1
			end
			s84.StoreStep = function()
				if s71.AutoStoreFruit ~= true then
					return
				end
				if s89.Generation ~= s90 then
					return
				end
				local t10 = s84.StorageSnapshot()
				if t10 and t10.Limit then
					local exitTo
					local t13
					for _, t8 in ipairs(s84.CarriedFruit()) do
						t13 = s84.FruitKey(t8)
						if not t13 then
							continue
						end
						if t10.Limit <= (t10.Counts[t13] or 0) then
							continue
						end
						local t5_1 = os.clock()
						local t6 = s84.StoreRetry[t8]
						if t6 then
							if t6 <= t5_1 then
								exitTo = 1
								break
							end
						elseif t5_1 >= 0 then
							exitTo = 1
							break
						end
					end
					if exitTo == 1 then
						if s71.AutoStoreFruit ~= true then
							return
						end
						if s89.Generation ~= s90 then
							return
						end
						if t8.Parent ~= s75.Character and t8.Parent ~= s75:FindFirstChild("Backpack") then
							return
						end
						s84.StoreRetry[t8] = os.clock() + 15
						local t5_2 = s98("StoreFruit", t13, t8)
						s84.StorageCache = nil
						s91("Store Fruit: " .. t13 .. " | response " .. tostring(t5_2))
						if t8.Parent ~= s75.Character and t8.Parent ~= s75:FindFirstChild("Backpack") then
							return
						end
						s70("Store requested for " .. t13 .. "; waiting for inventory confirmation.", "fruit-store-" .. t13, 15)
					end
				end
			end
			s84.FindFruit = function()
				local t17 = s18()
				if t17 then
					local t11 = workspace:GetChildren()
					local t7 = workspace:FindFirstChild("Fruits")
					if t7 and t7:IsA("Folder") then
						for _, t3 in ipairs(t7:GetChildren()) do
							t11[#t11 + 1] = t3
						end
					end
					local t4
					local t19
					for _, t8 in ipairs(t11) do
						if (t8:IsA("Tool") or t8:IsA("Model")) and t8.Name:find("Fruit", 1, true) then
							local t2_2 = os.clock()
							local t3_1 = s84.FruitIgnored[t8]
							if t3_1 then
								if not (t3_1 <= t2_2) then
									continue
								end
							elseif not (t2_2 >= 0) then
								continue
							end
							local t12 = t8:FindFirstChild("Handle")
							if t12 and t12:IsA("BasePart") then
								local t2_3 = (t17.Position - t12.Position).Magnitude
								if t4 then
									if t2_3 < t4 then
										t4 = t2_3
										t19 = t8
									end
								else
									t4 = t2_3
									t19 = t8
								end
							end
						end
					end
					return t19
				end
				return nil
			end
			s84.FindTarget = function(t28)
				if t28 ~= "Fruit" then
					if t28 ~= "Berry" then
						if t28 ~= "Factory" then
							return s17.Find(false, s84.States.Pirate.Target)
						end
						return s86.FindIn(workspace:FindFirstChild("Enemies"), { Names = { "Core" } })
					end
					local t1 = s84.States.Berry.Target
					if t1 then
						return t1
					end
					return (s84.FindBerry(true))
				end
				return s84.FindFruit()
			end
			s84.FindBerry = function(t21)
				local t15 = s18()
				if t15 then
					local t16
					local t18
					for _, t3 in ipairs(s11:GetTagged("BerryBush")) do
						local exitTo2
						while true do
							if t3:IsDescendantOf(workspace) then
								for t8, t9 in pairs(t3:GetAttributes()) do
									local exitTo
									while true do
										if t8:match("^_BerryCFrame%d+$") and type(t9) == "string" and t9 ~= "" then
											local t11 = s80.BerryPosition(t3, t8, t9)
											local t5 = s84.BerryIgnored[t3]
											local t5_1
											if t5 then
												t5_1 = t5[t8] or 0
											else
												t5_1 = 0
											end
											if t11 then
												local t5_2, t6
												if t21 then
													t5_2 = (t15.Position - t11.Position).Magnitude
													t6 = not t16
													if t16 then
														if t5_2 < t16 then
															t18 = {
																Bush = t3,
																BushId = t3.Parent.Name,
																Slot = t8,
																Berry = t9,
																Position = t11,
																Attempts = 0,
															}
															t16 = t5_2
															local t35_33_1 = table.pack(f_2())
															if t35_33_1[1] then
																t8 = t35_33_1[2]
																t9 = t35_33_1[3]
																continue
															end
														else
															exitTo = 1
															break
														end
													elseif t6 then
														t18 = {
															Bush = t3,
															BushId = t3.Parent.Name,
															Slot = t8,
															Berry = t9,
															Position = t11,
															Attempts = 0,
														}
														t16 = t5_2
														local t35_33_1 = table.pack(f_2())
														if t35_33_1[1] then
															t8 = t35_33_1[2]
															t9 = t35_33_1[3]
															continue
														end
													else
														exitTo = 1
														break
													end
												elseif os.clock() >= t5_1 then
													t5_2 = (t15.Position - t11.Position).Magnitude
													t6 = not t16
													if t16 then
														if t5_2 < t16 then
															t18 = {
																Bush = t3,
																BushId = t3.Parent.Name,
																Slot = t8,
																Berry = t9,
																Position = t11,
																Attempts = 0,
															}
															t16 = t5_2
															local t35_33_1 = table.pack(f_2())
															if t35_33_1[1] then
																t8 = t35_33_1[2]
																t9 = t35_33_1[3]
																continue
															end
														else
															exitTo = 1
															break
														end
													elseif t6 then
														t18 = {
															Bush = t3,
															BushId = t3.Parent.Name,
															Slot = t8,
															Berry = t9,
															Position = t11,
															Attempts = 0,
														}
														t16 = t5_2
														local t35_33_1 = table.pack(f_2())
														if t35_33_1[1] then
															t8 = t35_33_1[2]
															t9 = t35_33_1[3]
															continue
														end
													else
														exitTo = 1
														break
													end
												else
													exitTo = 1
													break
												end
											else
												exitTo = 2
												break
											end
										else
											exitTo = 1
										end
										break
									end
									if exitTo == 1 then
										continue
									end
									if exitTo ~= 2 then
										break
									end
								end
								local t28_14_1 = table.pack(f_1())
								if t28_14_1[1] then
									t3 = t28_14_1[3]
									continue
								end
							else
								exitTo2 = 1
							end
							break
						end
						if exitTo2 ~= 1 then
							break
						end
					end
					return t18
				end
				return nil
			end
			s84.BerryStep = function()
				local t22 = s84.States.Berry
				local t20 = s18()
				if t20 and s93("Berry") then
					local t24 = t22.Target
					if not t24 then
						t24 = s84.FindBerry()
						t22.Target = t24
						if not t24 then
							s117()
							if s84.FindBerry(true) then
								t22.WaitSince = nil
								s84.SetStatus("Berry", "Waiting to retry uncollected berries")
								return
							end
							t22.WaitSince = t22.WaitSince or os.clock()
							if not (os.clock() - t22.WaitSince < 8) then
								s84.Hop("Berry")
								return
							end
							s84.SetStatus("Berry", "No berries found; waiting for replication")
							return
						end
					end
					t22.WaitSince = nil
					if t22.Request then
						s84.Cancel("Berry")
						t22.Target = t24
					end
					t24.BushId = t24.BushId or t24.Bush.Parent and t24.Bush.Parent.Name
					local t16 = t24.Bush
					if not t16:IsDescendantOf(workspace) then
						for _, t4_2 in ipairs(s11:GetTagged("BerryBush")) do
							if t4_2.Parent and t4_2.Parent.Name == t24.BushId and t4_2:IsDescendantOf(workspace) then
								t24.Bush = t4_2
								t16 = t4_2
								break
							end
						end
					end
					local t12 = t16:IsDescendantOf(workspace)
					if t12 then
						t12 = s80.BerryPosition(t16, t24.Slot, t24.Berry)
						if t12 then
							t24.Position = t12
						end
					end
					local t5 = t24.Position
					local t6 = (t20.Position - t5.Position).Magnitude
					if not (t6 > 10) then
						s117()
						while true do
							if t12 then
								t24.MissingSince = nil
								s84.SetStatus("Berry", "Collecting " .. t24.Berry)
								local t3_1 = os.clock()
								local t4_3 = t22.NextClaim
								if t4_3 then
									if t3_1 < t4_3 then
										return
									end
								elseif t3_1 < 0 then
									return
								end
								local t3_2 = os.clock()
								local t4_5 = t24.VerifyUntil
								if t4_5 then
									if t3_2 < t4_5 then
										return
									end
								elseif t3_2 < 0 then
									return
								end
								if not (t24.Attempts >= 3) then
									local t7 = t22.Epoch
									local t8 = s75.Character
									s84.ClaimRemote = s84.ClaimRemote or require(s38.Modules.Net):RemoteFunction("ClaimBerry")
									if s93("Berry") then
										if s18() ~= t20 then
											return
										end
										if t24.Bush.Parent then
											t22.NextClaim = os.clock() + 0.5
											t24.Attempts = t24.Attempts + 1
											local t17 = s84.ClaimRemote:InvokeServer(t24.BushId, t24.Slot)
											if s93("Berry") then
												if t22.Epoch ~= t7 then
													return
												end
												if s75.Character ~= t8 then
													return
												end
												t24.LastClaimSucceeded = t17 == true
												local t4_8 = os.clock()
												local t7_1
												if t17 then
													t7_1 = 2
												else
													t7_1 = 0.5
												end
												t24.VerifyUntil = t4_8 + t7_1
												return
											end
											return
										end
										return
									end
									return
								end
								local t3_5 = s84.BerryIgnored[t24.Bush] or {}
								s84.BerryIgnored[t24.Bush] = t3_5
								t3_5[t24.Slot] = os.clock() + 30
								t22.Target = nil
								s84.SetStatus("Berry", "Collection not confirmed; retrying this berry in 30 seconds")
								return
							end
							if t24.LastClaimSucceeded then
								t22.Target = nil
								return
							end
							if t24.Attempts > 0 then
								t20 = workspace
								if t16:IsDescendantOf(t20) then
									t20 = t24.Slot
									if t16:GetAttribute(t20) ~= t24.Berry then
										break
									end
								end
							end
							t24.MissingSince = t24.MissingSince or os.clock()
							if not t24.StreamRequested then
								t24.StreamRequested = true
								local t3_4 = task.spawn
								local t4_6 = (nil --[[ constant not decoded ]])(1859765278, table.pack(s75, r5, s93, s91), 3108302524, 1471074661)
								t3_4(t4_6)
							end
							local t3_3 = os.clock() - t24.MissingSince
							t6 = not (t6 > 10)
							if t6 then
								if not (t3_3 < 8) then
									s84.SetStatus("Berry", "Berry no longer present at destination; checking next target")
									t22.Target = nil
									return
								end
								s84.SetStatus("Berry", "At berry position; waiting for bush replication")
								return
							end
						end
						t22.Target = nil
						return
					end
					s84.SetStatus("Berry", "Flying to " .. t24.Berry)
					s116(t5 + Vector3.new(0, 2, 0))
				end
			end
			s84.RandomStep = function()
				if s71.AutoRandomFruit ~= true then
					return
				end
				if s89.Generation ~= s90 then
					return
				end
				if s89.HopPending then
					return
				end
				local t2 = os.clock()
				local t3 = s84.NextRandom
				if t3 then
					if t2 < t3 then
						return
					end
				elseif t2 < 0 then
					return
				end
				for _, t3_1 in pairs(s84.States) do
					if t3_1.Request then
						return
					end
				end
				local t4 = s75.Character
				if not t4 then
					return
				end
				local t6 = t4:FindFirstChildOfClass("Humanoid")
				if not t6 then
					return
				end
				if t6.Health <= 0 then
					return
				end
				if not s75.Team then
					return
				end
				s84.NextRandom = os.clock() + 15
				local t7 = s38.Controllers:FindFirstChild("BannerClient")
				local t11 = "ZiolesGacha"
				if t7 then
					local t2_2 = require(t7)
					if type(t2_2.TryGetBannerItemIfActiveAsync) == "function" then
						local t2_6 = t2_2.TryGetBannerItemIfActiveAsync()
						if type(t2_6) == "table" and type(t2_6.BoxName) == "string" then
							t11 = t2_6.BoxName
						end
					end
				end
				s84.GachaRemote = s84.GachaRemote or require(s38.Modules.Net):RemoteFunction("GachaNetworkRF")
				s84.RandomCloseUntil = os.clock() + 8
				local t2_3 = s84.GachaRemote
				local t8 = t2_3
				local t2_4 = t2_3.InvokeServer
				local t9 = { Context = "Check", BoxName = t11 }
				local t7_2
				if t11 ~= "ZiolesGacha" then
					t7_2 = nil
				else
					t7_2 = "Blox Fruit Gacha"
				end
				t9.SpokeNPC = t7_2
				local t7_3 = t2_4(t8, t9)
				if type(t7_3) ~= "table" then
					return
				end
				if t7_3.RequirementsMet ~= true then
					return
				end
				if s71.AutoRandomFruit ~= true then
					return
				end
				if s89.Generation ~= s90 then
					return
				end
				if s89.HopPending then
					return
				end
				if s75.Character ~= t4 then
					return
				end
				if t6.Health <= 0 then
					return
				end
				for _, t7_4 in pairs(s84.States) do
					if t7_4.Request then
						return
					end
				end
				s84.RandomCloseUntil = os.clock() + 8
				local t7_5 = s84.GachaRemote:InvokeServer({ Context = "Purchase", BoxName = t11 })
				if s89.Generation ~= s90 then
					return
				end
				s84.RandomCloseUntil = os.clock() + 8
				s84.CloseRandomUI()
				s91("Random Fruit: " .. t11 .. " | response " .. tostring(t7_5))
			end
			s84.Position = function(t9)
				local t12
				if type(t9) ~= "table" or not t9 then
					t12 = {}
				else
					t12 = t9
				end
				if type(t9) == "string" then
					local t2, t3, t4 = t9:gmatch("[^,%s]+")
					local t47_13_1 = table.pack(f_1())
					if t47_13_1[1] then
						local t2_1 = t47_13_1[2]
						local exitTo
						while true do
							local t5_1 = tonumber(t2_1)
							if not t5_1 then
								break
							end
							t12[#t12 + 1] = t5_1
							local t48_22_1 = table.pack(f_1())
							if t48_22_1[1] then
								t2_1 = t48_22_1[2]
							else
								exitTo = 1
								break
							end
						end
						if exitTo ~= 1 then
							return nil
						end
					end
				end
				if not (#t12 < 3) then
					local t3_1 = tonumber(t12[1])
					local t4_1 = tonumber(t12[2])
					local t5 = tonumber(t12[3])
					if t3_1 then
						if t4_1 then
							if t5 then
								if t3_1 ~= t3_1 then
									return nil
								end
								if t4_1 ~= t4_1 then
									return nil
								end
								if t5 ~= t5 then
									return nil
								end
								if not (math.abs(t3_1) > 1000000) then
									if not (math.abs(t4_1) > 1000000) then
										if not (math.abs(t5) > 1000000) then
											return CFrame.new(t3_1, t4_1, t5)
										end
										return nil
									end
									return nil
								end
								return nil
							end
							return nil
						end
						return nil
					end
					return nil
				end
				return nil
			end
			s84.SelectServer = function()
				error("devirt: arith on <open upvalues> 1 (at 253:7)")
			end
			s84.CanHop = function()
				error("devirt: arith on <open upvalues> 1 (at 253:2262)")
			end
			s84.Hop = function()
				error("devirt: arith on <open upvalues> 1 (at 253:1366)")
			end
			s84.Pickup = function(t35)
				local t9 = s84.States.Fruit
				local t8 = s18()
				if t35 then
					local t4 = t35:FindFirstChild("Handle")
					if t4 and t8 then
						if t9.Target ~= t35 then
							t9.Target = t35
							t9.PickupSince = nil
						end
						s84.SetStatus("Fruit", "Collecting " .. t35.Name)
						local t10 = (t8.Position - t4.Position).Magnitude
						if not (t10 > 8) then
							s117()
							t9.PickupSince = t9.PickupSince or os.clock()
							local t2 = s71.firetouchinterest or firetouchinterest
							local t3_2
							if type(t2) ~= "function" then
								if type(t2) ~= "function" and s75.Character then
									t3_2 = s75.Character:FindFirstChildOfClass("Humanoid")
									if t3_2 then
										t3_2:MoveTo(t4.Position)
									end
								end
							else
								local t3_1 = os.clock()
								local t5 = t9.NextTouch
								if t5 then
									if not (t5 <= t3_1) then
										if type(t2) ~= "function" and s75.Character then
											t3_2 = s75.Character:FindFirstChildOfClass("Humanoid")
											if t3_2 then
												t3_2:MoveTo(t4.Position)
											end
										end
									else
										t9.NextTouch = os.clock() + 1
										t2(t8, t4, 0)
										t2(t8, t4, 1)
									end
								elseif not (t3_1 >= 0) then
									if type(t2) ~= "function" and s75.Character then
										t3_2 = s75.Character:FindFirstChildOfClass("Humanoid")
										if t3_2 then
											t3_2:MoveTo(t4.Position)
										end
									end
								else
									t9.NextTouch = os.clock() + 1
									t2(t8, t4, 0)
									t2(t8, t4, 1)
								end
							end
							while true do
								local t2_1 = os.clock() - t9.PickupSince
								if not (t2_1 > 10) then
									return
								end
								local t3_3 = s84.FruitIgnored
								t4 = os.clock() + 30
								t3_3[t35] = t4
								t9.Target = nil
								t9.PickupSince = nil
								t2 = not (t2_1 < t10)
								if t2 then
									break
								end
								t9.NextTouch = os.clock() + 1
								t2(t8, t4, 0)
								t2(t8, t4, 1)
							end
							s84.SetStatus("Fruit", "Pickup not confirmed; retrying this fruit later")
							return
						end
						s116(t4.CFrame)
					end
				end
			end
			s84.FindIsland = function(arg1)
				local t11 = s84.States[arg1]
				local t2 = workspace:FindFirstChild("Map")
				if t2 then
					local t2_1 = t2:FindFirstChild(t11.Island)
					if t2_1 then
						return t2_1
					end
				end
				local t2_2 = workspace:FindFirstChild("_WorldOrigin")
				if t2_2 then
					t2_2 = t2_2:FindFirstChild("Locations")
					if t2_2 then
						return (t2_2:FindFirstChild(t11.Location))
					end
				end
				return t2_2
			end
			s84.IslandDestination = function(t18, t19)
				local t8 = s84.States[t18]
				local t21 = t19:GetAttribute("CFrame")
				if typeof(t21) ~= "CFrame" then
					if t19:IsA("Model") then
						t21 = t19:GetPivot()
					elseif t19:IsA("BasePart") then
						t21 = t19.CFrame
					end
				end
				if typeof(t21) ~= "CFrame" then
					return nil
				end
				if t18 ~= "Kitsune" then
					local t2 = workspace:FindFirstChild("NPCs")
					if t2 then
						local t2_1 = t2:FindFirstChild(t8.NPC)
						if t2_1 then
							local t2_3 = t2_1:FindFirstChild("HumanoidRootPart")
							if t2_3 and t2_3:IsA("BasePart") and (t2_3.Position - t21.Position).Magnitude < 2500 then
								return t2_3.CFrame * CFrame.new(0, 0, 6), true
							end
						end
					end
					local t23 = t19
					local t2_2 = t19.FindFirstChild
					local t24
					if t18 ~= "Volcanic" then
						t24 = t8.NPC
					else
						t24 = "FossilExpertSpawn"
					end
					local t22_2 = t2_2(t23, t24, true)
					if t22_2 and t22_2:IsA("BasePart") then
						return t22_2.CFrame + Vector3.new(0, 4, 0), true
					end
					return t21 + Vector3.new(0, 80, 0), false
				end
				local t22 = t19:FindFirstChild("ShrineDialogPart", true)
				if t22 and t22:IsA("BasePart") then
					return t22.CFrame + Vector3.new(0, 4, 0), true
				end
				local t22_1 = t19:FindFirstChild("ShrineInactive", true)
				if t22_1 and t22_1:IsA("Model") then
					return t22_1:GetPivot() + Vector3.new(0, 4, 0), true
				end
				return t21 + Vector3.new(0, 80, 0), false
			end
			s84.IslandStep = function(t30)
				local t3 = s84.FindIsland(t30)
				if t3 then
					local t1, t2 = s84.IslandDestination(t30, t3)
					local t3_1 = s18()
					if t1 and t3_1 then
						if not ((t3_1.Position - t1.Position).Magnitude > 8) then
							if t2 then
								s117()
								s84.SetStatus(t30, "Arrived at island")
								return
							end
							s114()
							s112(false)
							s111(true)
							s84.SetStatus(t30, "At island; waiting for target replication")
							return
						end
						local t3_2 = s84.SetStatus
						local t4
						if t2 then
							t4 = "Tweening to " .. (s84.States[t30].NPC or "Kitsune shrine") or "Approaching island; waiting for target replication"
						else
							t4 = "Approaching island; waiting for target replication"
							t3_2(t30, t4)
							s116(t1)
							return
						end
						t3_2(t30, t4)
						s116(t1)
						return
					end
					s117()
					s84.SetStatus(t30, "Waiting for island position replication")
					return
				end
				s117()
				s84.SetStatus(t30, "Waiting for island to spawn in this server")
			end
			s84.Step = function(t5)
				if s93(t5) then
					local t11 = s84.States[t5]
					local t13 = s75.Character
					local t6 = t13 and t13:FindFirstChildOfClass("Humanoid")
					if s18() then
						if t6 then
							if not (t6.Health <= 0) then
								if t11.Character ~= t13 then
									s84.Cancel(t5)
									t11.Character = t13
								end
								error("devirt: corrupt/encrypted register store 3101 (at 170:68)")
							end
							s84.Cancel(t5)
							return
						end
						s84.Cancel(t5)
						return
					end
					s84.Cancel(t5)
				end
			end
			s71.EventFarmCodex = s84
			s83.SetStatus = function(t17)
				if s83.Status ~= t17 then
					s83.Status = t17
					s91("Auto Pull Level: " .. t17)
				end
			end
			s83.RestoreCamera = function()
				local t2 = s83.Camera
				s83.Camera = nil
				s83.MoonSince = nil
				if t2 and t2.Instance.Parent then
					t2.Instance.CameraType = t2.Type
					local t10 = t2.Instance
					local t8
					if t2.Subject and t2.Subject.Parent then
						t8 = t2.Subject or s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
					else
						t8 = s75.Character and s75.Character:FindFirstChildOfClass("Humanoid")
					end
					t10.CameraSubject = t8
				end
			end
			s83.ClearFakeV3 = function()
				local t5 = s83.FakeV3Emitter
				s83.FakeV3Emitter = nil
				if t5 then
					t5:Destroy()
				end
			end
			s83.FakeV3 = function()
				if s93("PullLever") then
					local t10 = s18()
					if t10 then
						local t2 = t10:FindFirstChild("Agility")
						if t2 then
							return t2
						end
						s83.ClearFakeV3()
						local t12 = Instance.new("ParticleEmitter")
						t12.Acceleration = Vector3.zero
						t12.Archivable = true
						t12.Drag = 20
						t12.EmissionDirection = Enum.NormalId.Top
						t12.Enabled = true
						t12.Lifetime = NumberRange.new(0, 0)
						t12.LightInfluence = 0
						t12.LockedToPart = true
						t12.Name = "Agility"
						t12.Rate = 500
						t12.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 4) })
						t12.RotSpeed = NumberRange.new(9999, 99999)
						t12.Rotation = NumberRange.new(0, 0)
						t12.Speed = NumberRange.new(30, 30)
						t12.SpreadAngle = Vector2.new(0, 0)
						t12.Texture = "rbxassetid://243098098"
						t12.VelocityInheritance = 0
						t12.ZOffset = 2
						t12.Transparency = NumberSequence.new(0)
						t12.Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.new(0, 0, 0))
						s83.FakeV3Emitter = t12
						t12.Parent = t10
						return t12
					end
					return nil
				end
				return nil
			end
			s83.Cancel = function()
				s83.Epoch = s83.Epoch + 1
				if s83.Request then
					s89.HopPending = false
				end
				s83.Request = nil
				s83.WaitSince = nil
				s83.RewardUntil = nil
				s83.ActionPending = nil
				for _, t3 in pairs(s83.Calls) do
					if t3.Thread and not t3.Done then
						pcall(task.cancel, t3.Thread)
					end
				end
				s83.Calls = {}
				s83.RestoreCamera()
				s83.ClearFakeV3()
				s86.ClearMirror()
			end
			s83.Poll = function(t37, t38)
				if s93("PullLever") then
					local t5 = t37 .. ":" .. tostring(t38)
					local t6 = os.clock()
					local t7 = s83.Calls[t5]
					local t1
					if t7 then
						if not t7.Done and t6 - t7.At >= 8 then
							if t7.Thread then
								pcall(task.cancel, t7.Thread)
							end
							t7.Done = true
							t7.Ok = false
							t7.Error = nil --[[ constant not decoded ]] .. t5
							t7.FinishedAt = t6
							s92(t7.Error, "PullLever", "Remote")
						end
						if t7.Done then
							local t1_1 = t6 - t7.FinishedAt
							if t7.Ok then
								if not (t1_1 < 2) then
									t1 = { At = t6, Epoch = s83.Epoch }
									s83.Calls[t5] = t1
									t1.Thread = task.spawn(function()
										if s93("PullLever") then
											if t1.Epoch ~= s83.Epoch then
												return
											end
											local u2, u3 = pcall(function()
												if t38 ~= nil then
													return s98(t37, t38)
												end
												return s98(t37)
											end)
											if t1.Done then
												return
											end
											if s89.Generation ~= s90 then
												return
											end
											if t1.Epoch ~= s83.Epoch then
												return
											end
											if s83.Calls[t5] ~= t1 then
												return
											end
											local u17 = os.clock()
											t1.Done = true
											t1.Ok = u2
											t1.Value = u3
											t1.FinishedAt = u17
											if u2 then
												return
											end
											s92(u3, "PullLever", "Remote")
										end
									end)
									return false
								end
							elseif not (t1_1 < 5) then
								t1 = { At = t6, Epoch = s83.Epoch }
								s83.Calls[t5] = t1
								t1.Thread = task.spawn(function()
									if s93("PullLever") then
										if t1.Epoch ~= s83.Epoch then
											return
										end
										local u2, u3 = pcall(function()
											if t38 ~= nil then
												return s98(t37, t38)
											end
											return s98(t37)
										end)
										if t1.Done then
											return
										end
										if s89.Generation ~= s90 then
											return
										end
										if t1.Epoch ~= s83.Epoch then
											return
										end
										if s83.Calls[t5] ~= t1 then
											return
										end
										local u17 = os.clock()
										t1.Done = true
										t1.Ok = u2
										t1.Value = u3
										t1.FinishedAt = u17
										if u2 then
											return
										end
										s92(u3, "PullLever", "Remote")
									end
								end)
								return false
							end
							return t7.Ok, t7.Value
						end
						return false
					end
					t1 = { At = t6, Epoch = s83.Epoch }
					s83.Calls[t5] = t1
					t1.Thread = task.spawn(function()
						if s93("PullLever") then
							if t1.Epoch ~= s83.Epoch then
								return
							end
							local u2, u3 = pcall(function()
								if t38 ~= nil then
									return s98(t37, t38)
								end
								return s98(t37)
							end)
							if t1.Done then
								return
							end
							if s89.Generation ~= s90 then
								return
							end
							if t1.Epoch ~= s83.Epoch then
								return
							end
							if s83.Calls[t5] ~= t1 then
								return
							end
							local u17 = os.clock()
							t1.Done = true
							t1.Ok = u2
							t1.Value = u3
							t1.FinishedAt = u17
							if u2 then
								return
							end
							s92(u3, "PullLever", "Remote")
						end
					end)
					return false
				end
				return false
			end
			s83.Read = function()
				local t2, t3 = s83.Poll("RaceV4Progress", "Check")
				local t4, t5 = s83.Poll("CheckTempleDoor")
				if t2 and t4 and tonumber(t3) and type(t5) == "boolean" then
					return { Progress = tonumber(t3), Door = t5 }
				end
				s83.SetStatus("Waiting for verified RaceV4Progress / CheckTempleDoor")
				return nil
			end
			s83.Advance = function(t30)
				s143()
				s117()
				s83.ActionPending = t30
				s83.Poll("RaceV4Progress", t30)
			end
			s83.AwaitTransition = function()
				if s83.ActionPending then
					if s83.Poll("RaceV4Progress", s83.ActionPending) then
						s83.ActionPending = nil
						for _, t3 in ipairs({ "RaceV4Progress:Check", "CheckTempleDoor:nil" }) do
							local t5 = s83.Calls[t3]
							if t5 and t5.Thread and not t5.Done then
								pcall(task.cancel, t5.Thread)
							end
							s83.Calls[t3] = nil
						end
						return true
					end
					s83.SetStatus("Waiting for ancient tablet transition: " .. s83.ActionPending)
					return true
				end
				return false
			end
			s83.Items = function(arg1)
				if arg1 or not (s83.Inventory and os.clock() - s83.InventoryAt < 2) then
					local t12 = require(s38.ItemReplicationService)
					local t14 = require(s38.ItemConfig)
					local t16 = { Helm = false, Fractal = false }
					for _, t4 in ipairs({ t12.KEYS.IS_OWNED, t12.KEYS.QUANTITY }) do
						local t2 = t12:GetItems(t4)
						assert(type(t2) == "table", "Pull Level inventory is unavailable")
						for _, t7 in pairs(t2) do
							if not (t7.Value == true) then
								if type(t7.Value) ~= "number" then
									continue
								end
								if not (t7.Value > 0) then
									continue
								end
							end
							local t2_3 = t14.match(t7.ItemId):asNullable()
							assert(type(t2_3) == "table" and type(t2_3.Index) == "table", "Pull Level item metadata is unavailable")
							local t2_4 = t2_3.Index.StorageKey
							if t2_4 ~= "Valkyrie Helm" then
								if t2_4 == "Mirror Fractal" then
									t16.Fractal = true
								end
							else
								t16.Helm = true
							end
						end
					end
					local t6 = os.clock()
					s83.Inventory = t16
					s83.InventoryAt = t6
					return t16
				end
				return s83.Inventory
			end
			s83.Plan = function(t17, t18, t19, t20, arg5)
				if arg5 then
					return "Complete"
				end
				if not (t17 < 1500) then
					if t20 ~= true then
						if t18.Helm then
							if t18.Fractal then
								if t19 ~= 1 then
									if t19 ~= 2 then
										if t19 ~= 3 then
											if t19 ~= 4 then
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
			s83.Approach = function(t11, t12)
				local t4 = s18()
				if t4 then
					local t4_1 = (t4.Position - t11.Position).Magnitude
					if t12 then
						if not (t12 < t4_1) then
							s117()
							return true
						end
					elseif not (t4_1 > 8) then
						s117()
						return true
					end
					s116(t11, false, t12)
					return false
				end
				return false
			end
			s83.CanHop = function(t15)
				local t2 = s75.Character
				local t17 = t2 and t2:FindFirstChildOfClass("Humanoid")
				if s93("PullLever") then
					if s83.Request ~= t15 then
						return false
					end
					if s83.Epoch ~= t15.Epoch then
						return false
					end
					if game.JobId ~= t15.JobId then
						return false
					end
					if s104() ~= 3 then
						return false
					end
					if t2 ~= t15.Character then
						return false
					end
					if t17 then
						if not (t17.Health <= 0) then
							if s18() then
								if s86.HasProtectedItem() then
									return false
								end
								if s99("Holy Torch") then
									return false
								end
								if #s84.CarriedFruit() > 0 then
									return false
								end
								local t1 = s83.Items(true)
								if t15.Goal ~= "Helm" then
									if t15.Goal ~= "Fractal" then
										local t2_2 = s83.Calls["CheckTempleDoor:nil"]
										local t3_1 = s83.Calls["RaceV4Progress:Check"]
										local t5 = t1.Helm
										if t5 then
											local t1_1 = t1.Fractal
											if t1_1 then
												if t2_2 then
													local t1_2 = t2_2.Done
													if t1_2 then
														local t1_3 = t2_2.Ok
														if t1_3 then
															local t1_4 = t2_2.Value == false
															if t1_4 then
																if t3_1 then
																	local t1_5 = t3_1.Done
																	if not t1_5 then
																		return t1_5
																	end
																	local t1_6 = t3_1.Ok
																	if not t1_6 then
																		return t1_6
																	end
																	t3_1 = tonumber(t3_1.Value) == 4
																	if t3_1 then
																		return not s84.FindIsland("Mirage")
																	end
																end
																return t3_1
															end
															return t1_4
														end
														return t1_3
													end
													return t1_2
												end
												return t2_2
											end
											return t1_1
										end
										return t5
									end
									local t2_3 = t1.Helm
									if t2_3 then
										local t3_2 = t1.Fractal
										t2_3 = not t3_2
										if not t3_2 then
											return not s86.FindActive(s86.Definitions["Dough King"])
										end
									end
									return t2_3
								end
								local t2_1 = t1.Helm
								local t3 = not t2_1
								if t2_1 then
									return t3
								end
								return not s86.FindActive(s86.Definitions["Rip Indra"])
							end
							return false
						end
						return false
					end
					return false
				end
				return false
			end
			s83.Hop = function(t13, t14)
				if s83.Request then
					return
				end
				if s89.HopPending then
					return
				end
				local t1 = os.clock()
				local t2 = s83.NextHop
				if t2 then
					if t1 < t2 then
						return
					end
				elseif t1 < 0 then
					return
				end
				local t1_1 = { Goal = t13, Epoch = s83.Epoch, JobId = game.JobId, Character = s75.Character }
				s83.Request = t1_1
				s83.NextHop = os.clock() + 15
				s83.SetStatus("Searching " .. t14 .. " API")
				task.spawn(function()
					local u5, u6 = xpcall(function()
						if s83.CanHop(t1_1) then
							local v10 = s86.FetchServers(t14)
							if s83.CanHop(t1_1) then
								local v11
								if t13 ~= "Helm" then
									if t13 ~= "Fractal" then
										v11 = { Slug = "mirage", Names = { "Mirage", "Mirage Island" } }
									else
										v11 = s86.Definitions["Dough King"] or { Slug = "mirage", Names = { "Mirage", "Mirage Island" } }
									end
								else
									v11 = s86.Definitions["Rip Indra"]
									if not v11 then
										if t13 ~= "Fractal" then
											v11 = { Slug = "mirage", Names = { "Mirage", "Mirage Island" } }
										else
											v11 = s86.Definitions["Dough King"] or { Slug = "mirage", Names = { "Mirage", "Mirage Island" } }
										end
									end
								end
								local v9 = s86.SelectServer(v10, v11)
								if v9 then
									local v10_1 = s38:FindFirstChild("__ServerBrowser")
									assert(v10_1 and v10_1:IsA("RemoteFunction"), "__ServerBrowser is unavailable")
									local v6 = s89.BossVisited
									local v7_1 = s89.BossVisited
									local v8 = game.JobId
									local v11_2 = os.time()
									local v12 = os.time()
									v6[v9] = v11_2
									v7_1[v8] = v12
									s105()
									if s83.CanHop(t1_1) then
										t1_1.Teleporting = true
										s89.HopPending = true
										s83.SetStatus("Joining " .. t14 .. " server")
										assert(v10_1:InvokeServer("teleport", v9) ~= false, "Pull Level teleport rejected")
										task.delay(25, function()
											if s89.Generation ~= s90 or s83.Request ~= t1_1 then
												return
											end
											s83.Request = nil
											s89.HopPending = false
											s83.SetStatus("Transfer timed out; retrying")
										end)
										return
									end
									return
								end
								s83.SetStatus("No matching API server; retrying in 15s")
							end
						end
					end, debug.traceback)
					if s83.Request ~= t1_1 then
						if not u5 and s89.Generation == s90 then
							s92(u6, "PullLever", "APIHop")
						end
					elseif u5 then
						if not t1_1.Teleporting then
							s83.Request = nil
							s89.HopPending = false
						end
					else
						s83.Request = nil
						s89.HopPending = false
						if s89.Generation == s90 then
							s92(u6, "PullLever", "APIHop")
						end
					end
				end)
			end
			s83.Boss = function(t9)
				local t6
				if t9 ~= "Helm" then
					t6 = "Dough King"
				else
					t6 = "Rip Indra"
				end
				local t3 = s86.Definitions[t6]
				local t11 = s86.FindActive(t3)
				if t11 then
					s83.WaitSince = nil
					s83.RewardUntil = os.clock() + 5
					if s86.EnterMirror(t3, "PullLever") then
						local t2_1 = s83.SetStatus
						local t13
						if t9 ~= "Helm" then
							t13 = "Mirror Fractal"
						else
							t13 = "Valkyrie Helm"
						end
						t2_1("Fighting " .. t6 .. " for " .. t13)
						s147(t11)
						return
					end
					return
				end
				s143()
				local t2 = os.clock()
				local t4 = s83.RewardUntil
				local t2_2, t4_1, t6_1
				if t4 then
					if not (t2 < t4) then
						if t3.Mirror and s86.FindIn(s38, t3) then
							if s86.EnterMirror(t3, "PullLever") then
								s83.WaitSince = s83.WaitSince or os.clock()
								s83.SetStatus("Waiting for Dough King replication inside Mirror Dimension")
								if not (os.clock() - s83.WaitSince < 8) then
									s83.Hop(t9, t3.Slug)
									return
								end
								return
							end
							return
						end
						if t9 ~= "Helm" then
							t2_2 = s86.GetMirrorGate()
						else
							t2_2 = s84.Castle
							if not t2_2 then
								t2_2 = s86.GetMirrorGate()
								t4_1 = s83.SetStatus
								if t9 ~= "Helm" then
									t6_1 = "Cake Island gate"
								else
									t6_1 = "Castle gate"
								end
								t4_1("Approaching " .. t6_1)
								if s83.Approach(t2_2) then
									s83.WaitSince = s83.WaitSince or os.clock()
									if not (os.clock() - s83.WaitSince < 8) then
										s83.Hop(t9, t3.Slug)
										return
									end
									return
								end
								return
							end
						end
						t4_1 = s83.SetStatus
						if t9 ~= "Helm" then
							t6_1 = "Cake Island gate"
						else
							t6_1 = "Castle gate"
						end
						t4_1("Approaching " .. t6_1)
						if s83.Approach(t2_2) then
							s83.WaitSince = s83.WaitSince or os.clock()
							if not (os.clock() - s83.WaitSince < 8) then
								s83.Hop(t9, t3.Slug)
								return
							end
							return
						end
						return
					end
				elseif not (t2 < 0) then
					if t3.Mirror and s86.FindIn(s38, t3) then
						if s86.EnterMirror(t3, "PullLever") then
							s83.WaitSince = s83.WaitSince or os.clock()
							s83.SetStatus("Waiting for Dough King replication inside Mirror Dimension")
							if not (os.clock() - s83.WaitSince < 8) then
								s83.Hop(t9, t3.Slug)
								return
							end
							return
						end
						return
					end
					if t9 ~= "Helm" then
						t2_2 = s86.GetMirrorGate()
						t4_1 = s83.SetStatus
						if t9 ~= "Helm" then
							t6_1 = "Cake Island gate"
						else
							t6_1 = "Castle gate"
						end
						t4_1("Approaching " .. t6_1)
						if s83.Approach(t2_2) then
							s83.WaitSince = s83.WaitSince or os.clock()
							if not (os.clock() - s83.WaitSince < 8) then
								s83.Hop(t9, t3.Slug)
								return
							end
							return
						end
						return
					end
					t2_2 = s84.Castle
					if t2_2 then
						t4_1 = s83.SetStatus
						if t9 ~= "Helm" then
							t6_1 = "Cake Island gate"
						else
							t6_1 = "Castle gate"
						end
						t4_1("Approaching " .. t6_1)
						if s83.Approach(t2_2) then
							s83.WaitSince = s83.WaitSince or os.clock()
							if not (os.clock() - s83.WaitSince < 8) then
								s83.Hop(t9, t3.Slug)
								return
							end
							return
						end
						return
					end
					t2_2 = s86.GetMirrorGate()
					t4_1 = s83.SetStatus
					if t9 ~= "Helm" then
						t6_1 = "Cake Island gate"
					else
						t6_1 = "Castle gate"
					end
					t4_1("Approaching " .. t6_1)
					if s83.Approach(t2_2) then
						s83.WaitSince = s83.WaitSince or os.clock()
						if not (os.clock() - s83.WaitSince < 8) then
							s83.Hop(t9, t3.Slug)
							return
						end
						return
					end
					return
				end
				s83.SetStatus("Waiting for boss reward replication")
			end
			s83.FindGear = function(t10)
				for _, t6 in ipairs(t10:GetDescendants()) do
					if t6:IsA("MeshPart") and t6.MeshId:match("10153114969$") and t6.Transparency < 1 and not t6.CanCollide then
						return t6
					end
				end
			end
			s83.HighestPoint = function(t34)
				local t11
				local t12
				for _, t3 in ipairs(t34:GetDescendants()) do
					if t3:IsA("MeshPart") and t3.MeshId:match("6745037796$") then
						return t3.CFrame * CFrame.new(0, 211.88, 0)
					end
					if t3:IsA("Model") and t3.Name ~= "BiggTree" then
						local t5_1 = t3:GetPivot()
						if t11 then
							if t11 < t5_1.Y then
								t11 = t5_1.Y
								t12 = t5_1
							end
						else
							t11 = t5_1.Y
							t12 = t5_1
						end
					end
				end
				if t12 then
					return t12 + Vector3.new(0, 210, 0)
				end
				return t12
			end
			s83.MoonVisible = function()
				local t2 = game:GetService("Lighting")
				if not (t2.ClockTime >= 18) then
					local t6 = t2.ClockTime < 6
					if not t6 then
						return t6
					end
				end
				return t2:GetMoonDirection().Y > 0
			end
			s83.LookMoon = function()
				if s83.MoonVisible() then
					local t4 = workspace.CurrentCamera
					if t4 then
						if not s83.Camera then
							s83.Camera = { Instance = t4, Type = t4.CameraType, Subject = t4.CameraSubject }
							s83.MoonSince = os.clock()
							t4.CameraType = Enum.CameraType.Scriptable
						end
						s114()
						s112(false)
						s111(true)
						s83.SetStatus("Locking moon / activating Race V3")
						if not (os.clock() - s83.MoonSince < 3) then
							if not (os.clock() - (s83.LastV3 or -math.huge) < 40) then
								local t7
								for _, t5_1 in ipairs({
									"Last Resort",
									"Agility",
									"Water Body",
									"Heavenly Blood",
									"Energy Core",
									"Heightened Senses",
								}) do
									if s138(t5_1) then
										t7 = true
										break
									end
									t7 = nil
								end
								if t7 then
									s83.LastV3 = os.clock()
									s89.LastRaceV3Attempt = s83.LastV3
									s139(Enum.KeyCode.T)
									s83.FakeV3()
									return
								end
								s70("Auto Pull Level requires Race V3 ability.", "pull-v3-required", 5)
								return
							end
							return
						end
						return
					end
					return
				end
				s83.RestoreCamera()
				s83.SetStatus("Waiting for the moon on Mirage Island")
			end
			s83.Mirage = function()
				local t10 = s84.FindIsland("Mirage")
				if t10 then
					local t5 = s83.FindGear(t10)
					if t5 then
						s83.RestoreCamera()
						s83.ClearFakeV3()
						s83.SetStatus("Collecting Blue Gear; waiting for CheckTempleDoor confirmation")
						s116(t5.CFrame, false, 3)
						return
					end
					local t5_1 = s83.HighestPoint(t10)
					if t5_1 then
						if s18() and not ((s18().Position - t5_1.Position).Magnitude > 8) then
							s83.LookMoon()
							return
						end
						s83.RestoreCamera()
						s83.SetStatus("Tweening to highest Mirage point")
						s116(t5_1)
						return
					end
					s83.RestoreCamera()
					s84.IslandStep("Mirage")
					s83.SetStatus("Approaching Mirage / waiting for peak and gear replication")
					return
				end
				s83.RestoreCamera()
				s83.SetStatus("Approaching Tiki Outpost gate before Mirage API hop")
				if s83.Approach(s83.Tiki) then
					s83.Hop("Mirage", "mirage")
				end
			end
			s83.TempleMap = function()
				local t6 = workspace:FindFirstChild("Map")
				if t6 then
					local t6_1 = t6:FindFirstChild("Temple of Time")
					if t6_1 and not t6_1:GetAttribute("ClientBorrowed") then
						return t6_1
					end
				end
				return nil
			end
			s83.Pulled = function(t24)
				if t24 then
					local t24_1 = t24:FindFirstChild("Lever")
					if t24_1 then
						local t24_2 = t24_1:FindFirstChild("Lever")
						if t24_2 and t24_2:IsA("BasePart") then
							local t1 = math.abs(t24_2.Position.Z - s83.LeverClosedZ) <= 0.2
							if t1 then
								return t1
							end
						end
					end
				end
				return false
			end
			s83.Finish = function()
				s83.Completed = true
				s83.Cancel()
				s143()
				s117()
				s83.SetStatus("Completed: Temple lever pulled")
				s70("Auto Pull Level completed: Temple lever pulled.", "pull-level-complete", 5)
			end
			s83.CheckCompletion = function(t16)
				s83.RestoreCamera()
				s83.ClearFakeV3()
				s143()
				s117()
				local t1 = s83.TempleMap()
				if t16 and t16.Door == true and s83.Pulled(t1) then
					s83.Finish()
					return
				end
				local t2 = s83.SetStatus
				local t1_1
				if t1 then
					t1_1 = "Waiting for player to pull the lever; automatic pulling disabled"
				else
					t1_1 = "Gear unlocked; waiting for replicated player lever status; no automatic teleport or pull"
				end
				t2(t1_1)
			end
			s83.Step = function()
				if s93("PullLever") then
					local t6 = s75.Character
					if t6 then
						local t2 = t6:FindFirstChildOfClass("Humanoid")
						if t2 then
							if not (t2.Health <= 0) then
								if s18() then
									if s83.Character ~= t6 then
										s83.Cancel()
										s83.Character = t6
									end
									local t2_1 = s75:FindFirstChild("Data") and s75.Data:FindFirstChild("Level")
									if t2_1 and not (t2_1.Value < 1500) then
										if s104() ~= 3 then
											s83.SetStatus("Traveling to Sea 3")
											s107()
											return
										end
										if s89.HopPending then
											return
										end
										if s83.AwaitTransition() then
											return
										end
										local t11 = s83.Read()
										if t11 then
											if t11.Door ~= true or not s83.Pulled(s83.TempleMap()) then
												local t2_2 = s83.Plan(t2_1.Value, s83.Items(), t11.Progress, t11.Door, s83.Completed)
												if t2_2 ~= s83.Goal then
													s143()
													s117()
													s83.RestoreCamera()
													s83.Goal = t2_2
													s83.WaitSince = nil
													s83.RewardUntil = nil
												end
												if t2_2 ~= "Helm" then
													if t2_2 ~= "Fractal" then
														if t2_2 ~= "Begin" and t2_2 ~= "Continue" then
															if t2_2 ~= "Tree" then
																if t2_2 ~= "Mirage" then
																	if t2_2 ~= "Lever" then
																		s83.SetStatus("Unknown RaceV4Progress; no hop or trial action")
																	else
																		s83.CheckCompletion(t11)
																	end
																else
																	s83.Mirage()
																end
															else
																s83.SetStatus("Ancient tablet: approaching Great Tree")
																if s83.Approach(s83.Tree) then
																	s83.Advance("Teleport")
																end
															end
														else
															s83.SetStatus("Ancient tablet: RaceV4Progress " .. t2_2)
															s83.Advance(t2_2)
														end
													else
														s83.Boss(t2_2)
													end
													return
												end
												s83.Boss(t2_2)
												return
											end
											s83.Finish()
											return
										end
										return
									end
									s143()
									s117()
									s83.SetStatus("Stopped: requires level 1500+")
									s70("Auto Pull Level requires level 1500 or higher.", "pull-level-required", 5)
									return
								end
								s83.Cancel()
								return
							end
							s83.Cancel()
							return
						end
					end
					s83.Cancel()
				end
			end
			local s3_14 = s89.Connections
			local s4_4 = #s89.Connections + 1
			local s2_16 = s13.RenderStepped
			local s25 = s2_16.Connect
			local s27 = luraph_runtime7(2094002108, table.pack(r83, r93, r84), 3976999770)
			s3_14[s4_4] = s25(s2_16, s27)
			s71.PullLevelCodex = {
				Run = s83.Step,
				Start = function()
					s71.AutoPullLevel = true
					s83.Cancel()
					s83.Completed = false
					s83.NextHop = nil
					s83.Inventory = nil
					s83.SetStatus("Queued")
				end,
				Stop = function()
					s71.AutoPullLevel = false
					s83.Cancel()
					if s89.ActiveWorkflow == "PullLever" then
						s143()
						s117()
					end
					s83.SetStatus("Stopped")
				end,
			}
			local s176 = function()
				s89.LawSummon = nil
				s89.LawRewardUntil = nil
				s83.Cancel()
				s86.Cancel()
				s79.Cancel()
				s80.Cancel()
				for t2 in pairs(s84.States) do
					s84.Cancel(t2)
				end
				for t9 in pairs(s85.States) do
					s85.Cancel(t9)
				end
				s143()
				s117()
				s89.ActiveWorkflow = nil
				s89.Stage = nil
				s89.CurrentChest = nil
				s89.CurrentChestSince = nil
				s89.ZombieBatch = nil
				s89.PuzzleReadAt = nil
				s89.HopPending = false
				s89.BossSelection = nil
				s89.GhoulTarget = nil
				s89.GhoulRewardUntil = nil
				s89.GhoulExchangeAwaiting = nil
			end
			local s177 = {}
			local s178 = {
				isfolder = s71.isfolder or isfolder,
				makefolder = s71.makefolder or makefolder,
				isfile = s71.isfile or isfile,
				readfile = s71.readfile or readfile,
				writefile = s71.writefile or writefile,
			}
			s177.SetFolder = function(t37, t38)
				for _, t2 in ipairs({ "isfolder", "makefolder", "isfile", "readfile", "writefile" }) do
					assert(type(s178[t2]) == "function", "Executor " .. t2 .. " is unavailable; cannot save config")
				end
				t37.CurrentFolder = t38
				t37.AutoSave = t38 .. "/Main"
				t37.Config = t38 .. "/ConfigMain"
				t37.AutoLoad = t37.AutoSave .. "/" .. s75.Name .. ".txt"
				t37.AutoData = t37.Config .. "/" .. s75.Name .. ".json"
				t37.AutoConfig = t37.AutoData
				for _, t5 in ipairs({ t38, t37.AutoSave, t37.Config }) do
					if not s178.isfolder(t5) then
						s178.makefolder(t5)
					end
				end
				t37.Ready = true
			end
			s177.LoadAutoConfig = function(t27)
				assert(t27.Ready, "Config storage has not initialized")
				if s178.isfile(t27.AutoLoad) then
					local t1 = s178.readfile(t27.AutoLoad)
					assert(t1 == t27.AutoData, "Unexpected TeddyHub auto-load config path")
					t27.AutoConfig = t1
				else
					s178.writefile(t27.AutoLoad, t27.AutoData)
				end
				if s178.isfile(t27.AutoConfig) then
					local t25 = s14:JSONDecode(s178.readfile(t27.AutoConfig))
					assert(type(t25) == "table" and type(t25.Setting) == "table", "Invalid TeddyHub config schema")
					for _, t2_1 in ipairs({ "cyborgrace", "autosoulguitar" }) do
						assert(type(t25.Setting[t2_1]) == "boolean", "Config " .. t2_1 .. " must be boolean")
					end
					for _, t5 in ipairs({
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
						if t25.Setting[t5] == nil then
							t25.Setting[t5] = false
						end
						assert(type(t25.Setting[t5]) == "boolean", "Config " .. t5 .. " must be boolean")
					end
					if t25.Setting.SelectedWeapon == nil then
						t25.Setting.SelectedWeapon = "Melee"
					end
					t25.Setting.TweenSpeed = s73(t25.Setting.TweenSpeed)
					if t25.Setting.Team == nil then
						t25.Setting.Team = "Marines"
					end
					assert(t25.Setting.Team == "Pirates" or t25.Setting.Team == "Marines", "Config Team is invalid")
					assert(table.find({ "Melee", "Sword", "Fruit", "Gun" }, t25.Setting.SelectedWeapon), "Config SelectedWeapon is invalid")
					for _, t9 in ipairs({ "AutoBuso", "TurnOnRaceV3", "TurnOnRaceV4", "TurnOnObservationHaki", "AutoLoadScript" }) do
						if t25.Setting[t9] == nil then
							t25.Setting[t9] = t9 == "AutoBuso" or t9 == "AutoLoadScript"
						end
						assert(type(t25.Setting[t9]) == "boolean", "Config " .. t9 .. " must be boolean")
					end
					if t25.Setting.selectedboss == nil then
						t25.Setting.selectedboss = s86.List[1]
					end
					assert(s86.Definitions[t25.Setting.selectedboss], "Config selectedboss is invalid")
					return t25
				end
				return nil
			end
			s177.Save = function(t16)
				assert(t16.Ready, "Config storage is unavailable")
				assert(type(s71.cyborgrace) == "boolean" and type(s71.autosoulguitar) == "boolean", "Workflow flags must be boolean")
				assert(type(s71.autofarmboss) == "boolean" and type(s71.autofarmbosshop) == "boolean", "Boss flags must be boolean")
				assert(type(s71.autoghoulrace) == "boolean", "Ghoul flag must be boolean")
				assert(type(s71.autottk) == "boolean", "TTK flag must be boolean")
				assert(type(s71.autoyama) == "boolean" and type(s71.autotushita) == "boolean", "Sword workflow flags must be boolean")
				assert(type(s71.autocdk) == "boolean", "CDK flag must be boolean")
				assert(type(s71.autohakilegendary) == "boolean", "Haki flag must be boolean")
				for _, t6_3 in ipairs({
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
					assert(type(s71[t6_3]) == "boolean", t6_3 .. " must be boolean")
				end
				assert(s86.Definitions[s71.selectedboss], "Boss selection is invalid")
				assert(s71.Team == "Pirates" or s71.Team == "Marines", "Team selection is invalid")
				assert(table.find({ "Melee", "Sword", "Fruit", "Gun" }, s71.SelectedWeapon), "Weapon selection is invalid")
				for _, t9 in ipairs({ "AutoBuso", "TurnOnRaceV3", "TurnOnRaceV4", "TurnOnObservationHaki", "AutoLoadScript" }) do
					assert(type(s71[t9]) == "boolean", t9 .. " must be boolean")
				end
				s178.writefile(t16.AutoData, s14:JSONEncode({
					Setting = {
						Team = s71.Team,
						cyborgrace = s71.cyborgrace,
						autosoulguitar = s71.autosoulguitar,
						autoghoulrace = s71.autoghoulrace,
						autottk = s71.autottk,
						autoyama = s71.autoyama,
						autotushita = s71.autotushita,
						autocdk = s71.autocdk,
						autohakilegendary = s71.autohakilegendary,
						autofactoryhop = s71.autofactoryhop,
						autopirateraidhop = s71.autopirateraidhop,
						autofruithop = s71.autofruithop,
						AutoStoreFruit = s71.AutoStoreFruit,
						autoberryhop = s71.autoberryhop,
						AutoRandomFruit = s71.AutoRandomFruit,
						TeleportMirageIsland = s71.TeleportMirageIsland,
						TeleportVolcanicIsland = s71.TeleportVolcanicIsland,
						TeleportKitsuneIsland = s71.TeleportKitsuneIsland,
						AutoPullLevel = s71.AutoPullLevel,
						AutoBuySwordLegendary = s71.AutoBuySwordLegendary,
						AutoBuyHakiLegendary = s71.AutoBuyHakiLegendary,
						autofarmboss = s71.autofarmboss,
						autofarmbosshop = s71.autofarmbosshop,
						selectedboss = s71.selectedboss,
						SelectedWeapon = s71.SelectedWeapon,
						TweenSpeed = s73(s71.TweenSpeed),
						AutoBuso = s71.AutoBuso,
						TurnOnRaceV3 = s71.TurnOnRaceV3,
						TurnOnRaceV4 = s71.TurnOnRaceV4,
						TurnOnObservationHaki = s71.TurnOnObservationHaki,
						AutoLoadScript = s71.AutoLoadScript,
					},
				}))
				s178.writefile(t16.AutoLoad, t16.AutoData)
			end
			local s179
			local s180 = function( k1 )local  k2 , k3 , k4 = s71 .getthreadidentity or getthreadidentity or getidentity, s71 .setthreadidentity or setthreadidentity or setidentity;if  s179 then if  s179 .Identity then if type( k2 )=="function"then if type( k3 )=="function"then local  k5 = k2 (); k3 ( s179 .Identity); k4 = k5 ;else end;else end;else end;else end;local  k6 , k7 =xpcall( k1 ,debug.traceback);if  k4 ~=nil then  k3 ( k4 );end;if not( k6 )then error( k7 ,0);end;return  k7 ;end
			s84.CloseRandomUI = function()
				if s71.AutoRandomFruit ~= true then
					return
				end
				if s89.Generation ~= s90 then
					return
				end
				local t4 = os.clock()
				local t6 = s84.RandomCloseUntil
				if t6 then
					if t6 < t4 then
						return
					end
				elseif t4 > -math.huge then
					return
				end
				s180(function()
					local u2 = s38:FindFirstChild("Controllers")
					if u2 then
						local u2_1 = u2:FindFirstChild("UI")
						if u2_1 then
							s84.RandomUIControllers = s84.RandomUIControllers or {}
							for _, u5 in ipairs({ "GachaWindow", "Spinner" }) do
								local u7 = u2_1:FindFirstChild(u5)
								if u7 then
									local u9 = s84.RandomUIControllers[u5] or require(u7)
									s84.RandomUIControllers[u5] = u9
									if s71.AutoRandomFruit ~= true then
										return
									end
									if s89.Generation ~= s90 then
										return
									end
									if type(u9.IsOpen) == "function" and type(u9.Close) == "function" and u9:IsOpen() then
										if u5 ~= "GachaWindow" then
											u9:Close()
										else
											u9:Close(true)
										end
									end
								end
							end
						end
					end
				end)
			end
			local s181 = function()local  k1 , k2 =pcall(function() s177 :Save();end);if not( k1 )then  s91 ("Config save failed: "..tostring( k2 )); s70 ("Config save failed; see executor console.","config-save-error",5);end;return  k1 ;end
			local s183 = luraph_runtime8(3667598713, table.pack(r75, r182, r12, r13), 3708089256, 3279611329)
			local s184 = function()if  s179 then if  s179 .Fluent.Unloaded then return;end;else return;end;local  k1 =false; s179 .Syncing=true;local  k2 , k3 =xpcall(function() s180 (function()local  k4 , k5 =pairs, s179 .Toggles;for  k6 , k7  in  k4 ( k5 )do local  k8 = s71 [ k6 ]==true;if  k7 .Value~= k8  then  k7 :SetValue( k8 );end;if  s179 .LastFlags[ k6 ]~= k8  then  k1 =true;end; s179 .LastFlags[ k6 ]= k8 ;end;if  s179 .WeaponDropdown then if  s179 .WeaponDropdown.Value~= s71 .SelectedWeapon then  s179 .WeaponDropdown:SetValue( s71 .SelectedWeapon); k1 =true;end;end;if  s179 .TeamDropdown then if  s179 .TeamDropdown.Value~= s71 .Team then  s179 .TeamDropdown:SetValue( s71 .Team); k1 =true;end;end; k4 = s113 ( s71 .TweenSpeed);if  s179 .TweenSpeedSlider then if  s179 .TweenSpeedSlider.Value~= k4  then  s179 .TweenSpeedSlider:SetValue( k4 );end;end;if  s179 .LastTweenSpeed~= k4  then  k1 =true;end; s179 .LastTweenSpeed= k4 ;if  s179 .BossDropdown then if  s86 .Definitions[ s71 .selectedboss]then if  s179 .BossDropdown.Value~= s71 .selectedboss then  s179 .BossDropdown:SetValue( s71 .selectedboss);end;if  s179 .LastBoss~= s71 .selectedboss then  k1 =true;end; s179 .LastBoss= s71 .selectedboss;end;end;end);end,debug.traceback); s179 .Syncing=false;if not( k2 )then error( k3 );end;if  k1  then  s181 ();end;end
			s81.Duration = function(arg1)
				local t4_1 = math.max(0, math.floor(arg1 or 0))
				return string.format("%02d:%02d:%02d", math.floor(t4_1 / 3600), math.floor(t4_1 / 60) % 60, t4_1 % 60)
			end
			s81.ReadStatus = function()
				local t13 = workspace:FindFirstChild("_WorldOrigin")
				t13 = t13 and t13:FindFirstChild("Locations")
				local t9 = workspace:FindFirstChild("Map")
				local t10
				if t13 then
					t10 = nil
					for _, t4 in ipairs(t13:GetChildren()) do
						local t15_1 = t4:GetAttribute("TimeIn")
						if type(t15_1) == "number" then
							if t10 then
								if t15_1 < t10 then
									t10 = t15_1
								end
							else
								t10 = t15_1
							end
						end
					end
				end
				t10 = t10 and math.max(0, workspace:GetServerTimeNow() - t10)
				local t3_1 = game:GetService("Lighting"):FindFirstChildOfClass("Sky")
				local t22
				if t3_1 then
					t3_1 = t3_1.MoonTextureId:match("(%d+)$")
					if t3_1 ~= "9709149431" then
						if t3_1 ~= "9709149052" then
							t22 = "Other Phase"
						else
							t22 = "Next Night"
						end
					else
						t22 = "Full Moon"
					end
				elseif t3_1 ~= "9709149052" then
					t22 = "Other Phase"
				else
					t22 = "Next Night"
				end
				local t24 = game:GetService("Lighting").ClockTime
				local t3_3 = function(u35, u36)
					if u35 and u35:FindFirstChild(u36) then
						return "Present"
					end
					return "Not found"
				end
				local t11 = {}
				for _, t7 in ipairs(s85.Elites) do
					if s86.FindIn(workspace:FindFirstChild("Enemies"), { Names = { t7 } }) then
						t11[#t11 + 1] = t7
					end
				end
				local t16 = t9 and t9:FindFirstChild("TikiOutpost")
				local t8 = 0
				local t15_2 = 0
				for t5 = 1, 4 do
					if t16 then
						local t17 = t16:FindFirstChild("Eye" .. t5, true)
						if t17 and t17:IsA("BasePart") then
							t8 += 1
							if t17.Transparency == 1 then
								t15_2 += 1
							end
						end
					end
				end
				local t16_1 = { Timer = s81.Duration(os.clock() - s81.Started) }
				local t5_1
				if t10 then
					t5_1 = s81.Duration(t10) .. " (location estimate)" or "Unavailable"
				else
					t5_1 = "Unavailable"
				end
				t16_1.ServerTimer = t5_1
				local t5_2
				if t10 then
					t5_2 = s81.Duration(14400 - t10 % 14400) .. " (4-hour estimate)" or "Unavailable"
				else
					t5_2 = "Unavailable"
				end
				t16_1.NextSpawn = t5_2
				local t4_2
				if not (#t11 > 0) then
					t4_2 = "Not found"
				else
					t4_2 = table.concat(t11, ", ") or "Not found"
				end
				t16_1.Elite = t4_2
				local t5_3
				if s104() ~= 3 then
					t5_3 = "Sea 3 only"
				elseif not (t8 > 0) then
					t5_3 = "Island not loaded"
				else
					t5_3 = t15_2 .. "/4 eyes" or "Island not loaded"
				end
				t16_1.Tyrant = t5_3
				t16_1.CakePrince = "Sea 3 only"
				t16_1.Leviathan = "Sea 3 only"
				t16_1.AncientOne = "Sea 3 only"
				t16_1.Mirage = t3_3(t9, "MysticIsland")
				t16_1.Prehistoric = t3_3(t9, "PrehistoricIsland")
				t16_1.Frozen = t3_3(t13, "Frozen Dimension")
				local t8_1 = string.format
				local t5_4 = math.floor(t24)
				local t6_1 = math.floor(t24 % 1 * 60)
				local t7_1
				if not (t24 >= 18) and not (t24 < 5) then
					t7_1 = "Day"
				else
					t7_1 = "Night"
				end
				t16_1.Moon = t22 .. t8_1(" | %02d:%02d | %s", t5_4, t6_1, t7_1)
				t16_1.Server = string.format("Sea %s | %d players\nPlaceId: %s\nJobId: %s", tostring(s104()), #s37:GetPlayers(), tostring(game.PlaceId), game.JobId)
				if s104() == 3 then
					local t3_4, t7_2 = pcall(s98, "CakePrinceSpawner", true)
					local t4_4
					if t3_4 and type(t7_2) == "string" then
						if t7_2:match("%d+") then
							t4_4 = t7_2:match("%d+") .. " mobs remaining" or t7_2:gsub("<[^>]+>", "") or "Unavailable"
						else
							t4_4 = t7_2:gsub("<[^>]+>", "") or "Unavailable"
						end
					else
						t4_4 = "Unavailable"
					end
					t16_1.CakePrince = t4_4
					local t3_5, t4_5 = pcall(s98, "InfoLeviathan", "1")
					local t6_2
					if t3_5 then
						if t4_5 ~= 5 then
							if type(t4_5) ~= "number" then
								t6_2 = "Unavailable"
							elseif t4_5 ~= -1 then
								t6_2 = "Spy progress: " .. t4_5 .. "/5" or "Unavailable"
							else
								t6_2 = "Unavailable"
							end
						else
							t6_2 = "Ready to search"
						end
					else
						t6_2 = "Unavailable"
					end
					t16_1.Leviathan = t6_2
					local t3_6 = s75.Character
					t16_1.AncientOne = "Race V4 not unlocked"
					if t3_6 and t3_6:FindFirstChild("RaceTransformed") then
						local t3_7, t4_6, t5_5, t6_3 = pcall(s98, "UpgradeRace", "Check")
						if t3_7 then
							if t4_6 ~= 0 then
								if t4_6 ~= 2 and t4_6 ~= 4 and t4_6 ~= 7 then
									if t4_6 ~= 5 then
										if t4_6 ~= 8 then
											if t4_6 ~= 6 then
												t16_1.AncientOne = "More training required"
												return t16_1
											end
											local t4_7 = tostring
											t5_5 = t5_5 or 2
											t16_1.AncientOne = t4_7(t5_5 - 2) .. "/3 upgrades; train more"
											return t16_1
										end
										t16_1.AncientOne = tostring(math.max(0, 10 - (t5_5 or 0))) .. " training sessions remaining"
										return t16_1
									end
									t16_1.AncientOne = "Race upgrades completed"
									return t16_1
								end
								t16_1.AncientOne = "Can buy gear: " .. tostring(t6_3 or 0) .. " fragments"
								return t16_1
							end
							t16_1.AncientOne = "Ready for trial"
							return t16_1
						end
						t16_1.AncientOne = "Unavailable"
						return t16_1
					end
				end
				return t16_1
			end
			s81.RefreshStatus = function()
				local t2 = s81.ReadStatus()
				s180(function()
					for u2, u3 in pairs(t2) do
						local u10 = s81.Labels[u2]
						if u10 and s81.LastStatus[u2] ~= u3 then
							u10:SetDesc(u3)
							s81.LastStatus[u2] = u3
						end
					end
				end)
			end
			s81.Fetch = function(t28)
				if s81.Fetching then
					return
				end
				if not t28 and s81.Finished then
					return
				end
				local t1 = os.clock()
				local t2 = s81.RetryAt
				if t2 then
					if t1 < t2 then
						error("Server API cooldown; try again shortly")
					end
				elseif t1 < 0 then
					error("Server API cooldown; try again shortly")
				end
				s81.Fetching = true
				local t1_1, t2_1 = xpcall(function()
					local u3
					if s71.syn then
						u3 = s71.syn.request or s71.http_request or s71.request or http_request or request
					else
						u3 = s71.http_request or s71.request or http_request or request
					end
					local u6 = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
					if not t28 and s81.Cursor then
						u6 ..= "&cursor=" .. s14:UrlEncode(s81.Cursor)
					end
					local u7
					if type(u3) ~= "function" then
						u7 = game:HttpGet(u6)
					else
						local u2 = u3({ Url = u6, Method = "GET", Timeout = 10 })
						assert(type(u2) == "table", "Server API returned no response")
						local u3_2 = tonumber(u2.StatusCode or u2.Status)
						if u3_2 == 429 then
							s81.RetryAt = os.clock() + 30
						end
						local u4_1 = assert
						local u5_1 = not u3_2
						if u3_2 then
							u5_1 = u3_2 >= 200 and u3_2 < 300
						end
						u4_1(u5_1, "Server API HTTP " .. tostring(u3_2))
						u7 = u2.Body
					end
					local u5 = s14:JSONDecode(u7)
					assert(type(u5.data) == "table", "Invalid server API response")
					if s89.Generation ~= s90 then
						return
					end
					if t28 then
						s81.Servers = {}
						s81.Seen = {}
					end
					s81.Seen = s81.Seen or {}
					for _, u3_3 in ipairs(u5.data) do
						local u6_1 = tonumber(u3_3.playing)
						local u7_1 = tonumber(u3_3.maxPlayers)
						if s86.IsJobId(u3_3.id) and u3_3.id ~= game.JobId and u6_1 and u7_1 and u6_1 < u7_1 and not s81.Seen[u3_3.id] then
							u3_3.playing = u6_1
							u3_3.maxPlayers = u7_1
							s81.Seen[u3_3.id] = true
							s81.Servers[#s81.Servers + 1] = u3_3
						end
					end
					s81.Cursor = u5.nextPageCursor
					local u2_3 = s81
					local u4_3 = s81.Cursor
					local u5_2 = not u4_3
					if u4_3 then
						u5_2 = s81.Cursor == ""
					end
					u2_3.Finished = u5_2
					s81.RenderServers()
				end, debug.traceback)
				s81.Fetching = false
				if t1_1 then
					return
				end
				error(t2_1, 0)
			end
			s81.RenderServers = function()
				table.sort(s81.Servers, function(u31, u32)
					local u1
					if s81.Sort ~= "Lowest Ping" then
						u1 = u31.playing
					else
						u1 = tonumber(u31.ping) or math.huge
					end
					local u2
					if s81.Sort ~= "Lowest Ping" then
						u2 = u32.playing
					else
						u2 = tonumber(u32.ping) or math.huge
					end
					if u1 == u2 then
						local u3 = u31.id < u32.id
						if u3 then
							return u3
						end
					end
					return u1 < u2
				end)
				local t19 = {}
				local t21 = {}
				for t2, t3 in ipairs(s81.Servers) do
					if t2 > 50 then
						break
					end
					local t8 = string.format("%d/%d | %s ms | %s", t3.playing, t3.maxPlayers, tostring(t3.ping or "?"), t3.id:sub(1, 8))
					t19[#t19 + 1] = t8
					t21[t8] = t3.id
				end
				s81.Choices = t21
				s180(function()
					s81.Dropdown:SetValues(t19)
					local u7
					for u3, u4 in pairs(t21) do
						if u4 == s81.Selected then
							u7 = u3
						end
					end
					s81.Dropdown:SetValue(u7 or t19[1])
					local u5_1 = s81.BrowserLabel
					local u4_2 = u5_1
					local u3_2 = u5_1.SetDesc
					local u5_2 = #s81.Servers
					local u9
					if s81.Finished then
						u9 = "All pages loaded"
					else
						u9 = "More pages available"
					end
					u3_2(u4_2, u5_2 .. " available servers | " .. u9)
				end)
			end
			s81.Join = function()
				error("devirt: arith on <open upvalues> 1 (at 253:455)")
			end
			s81.Action = function(t10)
				task.spawn(function()
					if s89.Generation ~= s90 then
						return
					end
					local u5, u6 = xpcall(t10, debug.traceback)
					if u5 then
						return
					end
					s92(u6, "Server", "Action")
					s70("Server action failed; see console.", "server-action-error", 5)
				end)
			end
			s81.HopEvents = {
				{ "berry", "Berry", "cherry" },
				{ "prehistoric", "Prehistoric Island", "mountain" },
				{ "fullmoon", "Full Moon", "moon" },
				{ "nearmoon", "Near Full Moon", "moon" },
				{ "mirage", "Mirage Island", "compass" },
				{ "kitsune", "Kitsune Island", "flame" },
				{ "fruit", "Fruit Spawns", "apple" },
				{ "haki", "Legendary Haki", "sparkles" },
				{ "sword", "Legendary Sword", "swords" },
				{ "castleraid", "Castle Raid", "castle" },
				{ "factory", "Factory Raid", "factory" },
				{ "4hours", "Near 4 Hours", "clock" },
				{ "doughking", "Dough King", "crown" },
				{ "ripindra", "Rip Indra", "swords" },
				{ "cakeprince", "Cake Prince", "crown" },
				{ "cakequeen", "Cake Queen", "crown" },
				{ "oroshi", "Oroshi", "swords" },
				{ "saishi", "Saishi", "swords" },
				{ "shizu", "Shizu", "swords" },
				{ "soulreaper", "Soul Reaper", "skull" },
				{ "cursedcaptain", "Cursed Captain", "ship" },
				{ "tyrant", "Tyrant of the Skies", "bird" },
				{ "darkbeard", "Darkbeard", "skull" },
				{ "elite", "Elite Hunter", "swords" },
			}
			s81.HopLists = {}
			s81.NormalizeEventServers = function()
				error("devirt: arith on <open upvalues> 1 (at 253:3)")
			end
			s81.EventCheckpoint = function(t11)
				local t2 = os.clock()
				return function(u13)
					if s89.Generation ~= s90 then
						return false
					end
					if s179 ~= t11 then
						return false
					end
					if s179 then
						if s179.Fluent.Unloaded then
							return false
						end
						if u13 % 6 == 0 or os.clock() - t2 >= 0.003 then
							task.wait()
							t2 = os.clock()
						end
						local u1 = s89.Generation == s90
						if u1 then
							u1 = s179 == t11
							if u1 then
								u1 = s179 ~= nil
								if u1 then
									return not s179.Fluent.Unloaded
								end
							end
						end
						return u1
					end
					return false
				end
			end
			s81.RenderEventList = function(t2)
				if t2.Rendering then
					return false
				end
				t2.Rendering = true
				local t5, t6 = xpcall(function()
					local u6 = t2.Rows or {}
					local u8 = s81.EventCheckpoint(s179)
					local u3 = #u6
					for u2_1 = 1, u3 do
						if u8(u2_1) then
							local u4 = u6[u2_1]
							s180(function()
								local v4 = t2.Buttons[u2_1]
								local v8
								if v4 then
									if v4.Server and v4.Server.Title ~= u4.Title then
										v4.Button:SetTitle(u4.Title)
									end
									if not v4.Server or v4.Server.Description ~= u4.Description then
										v4.Button:SetDesc(u4.Description)
									end
									if not v4.Server then
										v4.Button:SetTitle(u4.Title)
									end
									v8 = v4
								else
									v8 = {}
									t2.Buttons[u2_1] = v8
									v8.Button = t2.Tab:AddButton({
										Title = u4.Title,
										Description = u4.Description,
										Callback = function()
											local w4 = v8.Server
											if w4 then
												s81.Action(function()
													if w4.JobId ~= game.JobId then
														s81.Join(w4.JobToken, w4.PlaceId)
														return
													end
													s70("You are already in this server.", "manual-hop-current", 3)
												end)
											end
										end,
									})
									v8.Button.DescLabel.RichText = true
									v8.Button.TitleLabel.RichText = false
								end
								v8.Server = u4
								v8.Button.Frame.Visible = true
							end)
							continue
						end
						return false
					end
					if u8(0) then
						s180(function()
							for v2 = u3 + 1, #t2.Buttons do
								t2.Buttons[v2].Server = nil
								t2.Buttons[v2].Button.Frame.Visible = false
							end
							t2.Tab.ContainerFrame.CanvasPosition = Vector2.zero
							t2.Status:SetDesc(string.format("%d servers | Showing %d | %d unsupported entries skipped", t2.Total or #u6, #u6, t2.Skipped or 0))
						end)
						return true
					end
					return false
				end, debug.traceback)
				t2.Rendering = false
				if t5 then
					return t6
				end
				error(t6, 0)
				return t6
			end
			s81.RefreshEvent = function(t23)
				if s86.SupportsApi(t23.Slug) then
					if t23.Busy then
						return
					end
					if t23.Rendering then
						return
					end
					local t1 = os.clock()
					local t2 = t23.NextRefresh
					if t2 then
						if t1 < t2 then
							return
						end
					elseif t1 < 0 then
						return
					end
					t23.Busy = true
					t23.NextRefresh = os.clock() + 3
					local t25, t26 = xpcall(function()
						s180(function()
							t23.Status:SetDesc("Loading server list...")
						end)
						local u10 = s81.EventCheckpoint(s179)
						local u8 = s86.FetchServers(t23.Slug)
						if u10(0) then
							local u6
							if t23.Slug ~= "4hours" and t23.Slug ~= "haki" then
								u6 = nil
							else
								u6 = tonumber(game.PlaceId) or nil
							end
							local u3, u4, u5 = s81.NormalizeEventServers(u8, u10, u6)
							if u3 and u10(0) then
								t23.Rows = u3
								t23.Skipped = u4
								t23.Total = u5
								if s81.RenderEventList(t23) then
									local u3_1
									if #u3 > 0 then
										u3_1 = string.format("Loaded %d servers for %s.", u5, t23.Title) or "No servers found for " .. t23.Title .. "."
									else
										u3_1 = "No servers found for " .. t23.Title .. "."
										s70(u3_1, "hop-list-" .. t23.Slug, 3)
										return
									end
									s70(u3_1, "hop-list-" .. t23.Slug, 3)
								end
							end
						end
					end, debug.traceback)
					t23.Busy = false
					if t25 or s89.Generation ~= s90 or not s179 or s179.Fluent.Unloaded then
						return
					end
					s180(function()
						t23.Status:SetDesc("Refresh failed. Previous list retained; see console.")
					end)
					s92(t26, "Server", t23.Slug)
					s70("Could not load " .. t23.Title .. " servers; see console.", "hop-list-error-" .. t23.Slug, 4)
					return
				end
				s180(function()
					t23.Status:SetDesc(s86.UnsupportedApiMessage)
				end)
			end
			s81.SetupHopTab = function(t14, t15, t16)
				local t5 = { Tab = t14, Slug = t15, Title = t16, Buttons = {} }
				s81.HopLists[t15] = t5
				t14:AddSection(t16 .. " - Server List")
				t14:AddButton({
					Title = "Refresh Server",
					Description = "Reload server list",
					Callback = function()
						s81.Action(function()
							s81.RefreshEvent(t5)
						end)
					end,
				})
				t5.Status = t14:AddParagraph({ Title = "Server List", Content = "Not loaded" })
				return t5
			end
			s81.BuildHopTabs = function(t23)
				for _, t2 in ipairs(s81.HopEvents) do
					s81.SetupHopTab(t23:AddTab({ Title = t2[2], Icon = "" }), t2[1], t2[2])
				end
			end
			s81.Build = function(arg1)
				local t26 = arg1:AddTab({ Title = "Status And Server", Icon = "server" })
				s81.Tab = t26
				s81.LastStatus = {}
				s81.Labels = {}
				t26:AddSection("Status")
				for _, t4 in ipairs({
					{ "Timer", "Session Timer" },
					{ "ServerTimer", "Server Timer" },
					{ "NextSpawn", "Next Fist of Darkness / God's Chalice" },
					{ "Elite", "Elite Hunter" },
					{ "Tyrant", "Tyrant Eyes" },
					{ "CakePrince", "Cake Prince" },
					{ "Leviathan", "Leviathan / Spy" },
					{ "Mirage", "Mirage Island" },
					{ "Prehistoric", "Prehistoric Island" },
					{ "Frozen", "Frozen Dimension" },
					{ "Moon", "Moon Phase" },
					{ "AncientOne", "Ancient One" },
				}) do
					s81.Labels[t4[1]] = t26:AddParagraph({ Title = t4[2], Content = "Loading..." })
				end
				t26:AddSection("Server")
				s81.Labels.Server = t26:AddParagraph({ Title = "Current Server", Content = "Loading..." })
				t26:AddInput("ServerJobId", {
					Title = "Input JobId",
					Default = "",
					Placeholder = "JobId",
					Finished = true,
					Callback = function(u13)
						s81.Input = tostring(u13):match("^%s*(.-)%s*$")
					end,
				})
				t26:AddButton({
					Title = "Join JobId",
					Callback = function()
						s81.Action(function()
							s81.Join(s81.Input)
						end)
					end,
				})
				t26:AddButton({
					Title = "Copy JobId",
					Callback = function()
						s81.Action(function()
							local v6 = s71.setclipboard or setclipboard or s71.toclipboard or toclipboard
							assert(type(v6) == "function", "Clipboard is unavailable")
							v6(game.JobId)
							s70("JobId copied.", "jobid-copied", 2)
						end)
					end,
				})
				t26:AddButton({
					Title = "Rejoin Server",
					Callback = function()
						s81.Action(function()
							s81.Join(game.JobId)
						end)
					end,
				})
				s81.BrowserLabel = t26:AddParagraph({ Title = "Server Browser", Content = "Not loaded" })
				local t27 = t26:AddDropdown("ServerSort", {
					Title = "Sort Servers",
					Values = { "Lowest Players", "Lowest Ping" },
					Multi = false,
					Default = "Lowest Players",
				})
				s81.Dropdown = t26:AddDropdown("ServerSelection", { Title = "Selected Server", Values = {}, Multi = false })
				s81.Dropdown:OnChanged(function(arg1)
					s81.Selected = s81.Choices[arg1]
				end)
				t27:OnChanged(function(arg1)
					s81.Sort = arg1
					s81.RenderServers()
				end)
				for _, t7 in ipairs({ { "Open Server Browser / Refresh", true }, { "Load More Servers", false } }) do
					local t5 = t7[2]
					t26:AddButton({
						Title = t7[1],
						Callback = function()
							s81.Action(function()
								s81.Fetch(t5)
							end)
						end,
					})
				end
				t26:AddButton({
					Title = "Join Selected Server",
					Callback = function()
						s81.Action(function()
							s81.Join(s81.Selected)
						end)
					end,
				})
				for _, t10 in ipairs({ "Hop Server", "Hop Server Less People" }) do
					local t5_1 = t10 == "Hop Server Less People"
					t26:AddButton({
						Title = t10,
						Callback = function()
							s81.Action(function()
								s81.Sort = "Lowest Players"
								s81.Fetch(true)
								assert(#s81.Servers > 0, "No available server found")
								local v2 = s81.Join
								local v4 = s81.Servers
								local v6
								if t5_1 then
									v6 = 1
								else
									v6 = math.random(#s81.Servers)
								end
								v2(v4[v6].id)
							end)
						end,
					})
				end
				task.spawn(function()
					while s89.Generation == s90 and s179 and not s179.Fluent.Unloaded do
						local u5, u6 = xpcall(s81.RefreshStatus, debug.traceback)
						if not u5 then
							s92(u6, "Status", "Refresh")
						end
						task.wait(5)
					end
				end)
			end
			local s6_1 = luraph_runtime10(table.pack(r177, r74, r71, r91, r70, r113, r7_1, r5, r179, r89, r90, r180, r92, r21, r81, r183, r181, r86, r82, r84, r143, r117, r176, r77, r103, r184))
			s71.TeddyHub.StopAll = function()
				s71.AutoBuySwordLegendary = false
				s71.AutoBuyHakiLegendary = false
				s71.cyborgrace = false
				s71.autosoulguitar = false
				s71.autoghoulrace = false
				s71.autottk = false
				s71.autoyama = false
				s71.autotushita = false
				s71.autocdk = false
				s71.autohakilegendary = false
				s71.autofarmboss = false
				s71.autofarmbosshop = false
				s71.autofactoryhop = false
				s71.autopirateraidhop = false
				s71.autofruithop = false
				s71.autoberryhop = false
				s71.AutoRandomFruit = false
				s71.AutoStoreFruit = false
				s71.AutoPullLevel = false
				s71.TeleportMirageIsland = false
				s71.TeleportVolcanicIsland = false
				s71.TeleportKitsuneIsland = false
				s89.Enabled = false
				s176()
			end
			s71.TeddyHub.Shutdown = function()
				s89.Enabled = false
				s89.Generation = s89.Generation + 1
				s176()
				for _, t3 in ipairs(s89.Connections) do
					t3:Disconnect()
				end
				s89.Connections = {}
				if s179 then
					local t2_1, t3_1 = pcall(function()
						s179.Fluent:Destroy()
					end)
					if not t2_1 then
						s91("Fluent cleanup failed: " .. tostring(t3_1))
					end
					if s179.StatusGui and s179.StatusGui.Parent then
						s179.StatusGui:Destroy()
					end
					if s179.ToggleGui then
						s179.ToggleGui:Destroy()
					end
					if s71.TeddyHubUI == s179 then
						s71.TeddyHubUI = nil
					end
				end
				r18()
			end
			s89.Connections[#s89.Connections + 1] = s13.Heartbeat:Connect(function()if  s89 .Generation~= s90  then return;end;if  s89 .ActiveWorkflow then if not( s93 ( s89 .ActiveWorkflow))then  s176 ();end;end;if  s89 .CombatFollow then local  k1 , k2 =pcall( s146 );if not( k1 )then  s143 (); s117 (); s92 ( k2 ,"Combat","Follow");end;end;end)
			local s2_17 = s71.__TeddyHubResume
			s71.__TeddyHubResume = false
			if s2_17 == true then
				s89.ChestCount = 0
				s89.SeenChests = {}
			end
			local s2_18, s3_20 = xpcall(s6_1, debug.traceback)
			if not s2_18 then
				if s179 then
					local s4_6, s5_2 = pcall(function()
						s179.Fluent:Destroy()
					end)
					if not s4_6 then
						s91("Fluent cleanup failed: " .. tostring(s5_2))
					end
					if s179.StatusGui and s179.StatusGui.Parent then
						s179.StatusGui:Destroy()
					end
					if s179.ToggleGui then
						s179.ToggleGui:Destroy()
					end
					if s71.TeddyHubUI == s179 then
						s71.TeddyHubUI = nil
					end
					s179 = nil
				end
				s91("Fluent UI startup failed: " .. tostring(s3_20))
				s70("Fluent UI failed to load; see executor console.", "ui-error", 5)
			end
			s89.Worker = true
			task.spawn(function()
				while s89.Generation == s90 do
					local t2, t3 = xpcall(function()
						local u16 = s71.cyborgrace == true
						local u17 = s71.autosoulguitar == true
						local u18 = s71.autofarmboss == true
						local u20 = s71.autoghoulrace == true
						local u21 = s71.autottk == true
						local u23 = s71.autoyama == true
						local u25 = s71.autotushita == true
						local u11 = s71.autocdk == true
						local u12 = s71.autohakilegendary == true
						local u2 = s89
						local u5
						if u16 then
							u5 = u16
						elseif u17 then
							u5 = u17
						elseif u18 then
							u5 = u18
						elseif u20 then
							u5 = u20
						else
							local u4_1, u4_2, u4_3, u4_4
							if u21 then
								local u4 = s89.TTKCompleted
								u5 = not u4
								if u4 then
									if u23 then
										u4_1 = s85.States.Yama.Completed
										u5 = not u4_1
										if u4_1 then
											if u25 then
												u4_2 = s85.States.Tushita.Completed
												u5 = not u4_2
												if u4_2 then
													if u11 then
														u4_3 = s85.States.CDK.Completed
														u5 = not u4_3
														if u4_3 then
															if u12 then
																u4_4 = s80.Completed
																u5 = not u4_4
																if u4_4 then
																	u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
																end
															else
																u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
															end
														end
													elseif u12 then
														u4_4 = s80.Completed
														u5 = not u4_4
														if u4_4 then
															u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
														end
													else
														u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
													end
												end
											elseif u11 then
												u4_3 = s85.States.CDK.Completed
												u5 = not u4_3
												if u4_3 then
													if u12 then
														u4_4 = s80.Completed
														u5 = not u4_4
														if u4_4 then
															u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
														end
													else
														u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
													end
												end
											elseif u12 then
												u4_4 = s80.Completed
												u5 = not u4_4
												if u4_4 then
													u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
												end
											else
												u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
											end
										end
									elseif u25 then
										u4_2 = s85.States.Tushita.Completed
										u5 = not u4_2
										if u4_2 then
											if u11 then
												u4_3 = s85.States.CDK.Completed
												u5 = not u4_3
												if u4_3 then
													if u12 then
														u4_4 = s80.Completed
														u5 = not u4_4
														if u4_4 then
															u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
														end
													else
														u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
													end
												end
											elseif u12 then
												u4_4 = s80.Completed
												u5 = not u4_4
												if u4_4 then
													u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
												end
											else
												u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
											end
										end
									elseif u11 then
										u4_3 = s85.States.CDK.Completed
										u5 = not u4_3
										if u4_3 then
											if u12 then
												u4_4 = s80.Completed
												u5 = not u4_4
												if u4_4 then
													u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
												end
											else
												u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
											end
										end
									elseif u12 then
										u4_4 = s80.Completed
										u5 = not u4_4
										if u4_4 then
											u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
										end
									else
										u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
									end
								end
							elseif u23 then
								u4_1 = s85.States.Yama.Completed
								u5 = not u4_1
								if u4_1 then
									if u25 then
										u4_2 = s85.States.Tushita.Completed
										u5 = not u4_2
										if u4_2 then
											if u11 then
												u4_3 = s85.States.CDK.Completed
												u5 = not u4_3
												if u4_3 then
													if u12 then
														u4_4 = s80.Completed
														u5 = not u4_4
														if u4_4 then
															u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
														end
													else
														u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
													end
												end
											elseif u12 then
												u4_4 = s80.Completed
												u5 = not u4_4
												if u4_4 then
													u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
												end
											else
												u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
											end
										end
									elseif u11 then
										u4_3 = s85.States.CDK.Completed
										u5 = not u4_3
										if u4_3 then
											if u12 then
												u4_4 = s80.Completed
												u5 = not u4_4
												if u4_4 then
													u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
												end
											else
												u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
											end
										end
									elseif u12 then
										u4_4 = s80.Completed
										u5 = not u4_4
										if u4_4 then
											u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
										end
									else
										u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
									end
								end
							elseif u25 then
								u4_2 = s85.States.Tushita.Completed
								u5 = not u4_2
								if u4_2 then
									if u11 then
										u4_3 = s85.States.CDK.Completed
										u5 = not u4_3
										if u4_3 then
											if u12 then
												u4_4 = s80.Completed
												u5 = not u4_4
												if u4_4 then
													u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
												end
											else
												u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
											end
										end
									elseif u12 then
										u4_4 = s80.Completed
										u5 = not u4_4
										if u4_4 then
											u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
										end
									else
										u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
									end
								end
							elseif u11 then
								u4_3 = s85.States.CDK.Completed
								u5 = not u4_3
								if u4_3 then
									if u12 then
										u4_4 = s80.Completed
										u5 = not u4_4
										if u4_4 then
											u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
										end
									else
										u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
									end
								end
							elseif u12 then
								u4_4 = s80.Completed
								u5 = not u4_4
								if u4_4 then
									u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
								end
							else
								u5 = s71.autofactoryhop == true or s71.autopirateraidhop == true or s71.autofruithop == true or s71.autoberryhop == true or s71.TeleportMirageIsland == true
							end
							u5 = u5 or s71.TeleportVolcanicIsland == true or s71.TeleportKitsuneIsland == true or s71.AutoPullLevel == true and not s83.Completed
						end
						u2.Enabled = u5
						if s71.AutoPullLevel == true and s83.Completed then
							s70("Auto Pull Level completed: Temple lever pulled.", "pull-level-complete", 5)
						end
						if u12 and s80.Completed then
							s70("Auto Haki Legendary completed: Pure Red, Winter Sky and Snow White are owned.", "haki-complete", 5)
						end
						if u21 and s89.TTKCompleted then
							s70("Auto Get TTK completed: True Triple Katana is owned.", "ttk-complete", 5)
						end
						for u2_1, u3 in pairs(s85.States) do
							local exitTo
							while true do
								local u5_1 = u3.InventoryKey or u2_1
								if s71[u3.Flag] == true and not u3.Completed and s79.Snapshot().Owned[u5_1] then
									s85.Complete(u2_1)
								end
								if s71[u3.Flag] ~= true or not u3.Completed then
									exitTo = 1
									break
								end
								s70("Completed: " .. u5_1 .. " is already owned.", u2_1 .. "-complete", 5)
								local t180_75_2 = table.pack(b_1())
								if not t180_75_2[1] then
									break
								end
								u2_1 = t180_75_2[2]
								u3 = t180_75_2[3]
							end
							if exitTo ~= 1 then
								break
							end
						end
						local u2_2 = s75:FindFirstChild("Data")
						u2_2 = u2_2 and u2_2:FindFirstChild("Race")
						local u5_2 = u2_2 ~= nil and u2_2.Value == "Cyborg"
						local u2_3 = s95(u16, u17, u5_2, u18, u20, u21, u23, u25, u11, u12)
						if u2_3 ~= s89.ActiveWorkflow or u2_3 == "Boss" and s89.BossSelection ~= s71.selectedboss then
							s176()
							s89.ActiveWorkflow = u2_3
							s89.NextAction = 0
							if u2_3 == "Boss" then
								s89.BossSelection = s71.selectedboss
							end
						end
						if s103() then
							if u16 and u5_2 then
								s70("Cyborg Race is already owned; completed.", "owned", 5)
							end
							if u20 then
								if u2_3 ~= "Ghoul" then
									s78.Trace("WaitingWorkflow")
									s78.SetStatus("Waiting for " .. tostring(u2_3) .. " workflow")
									if u2_3 ~= "Boss" and u2_3 ~= "Ghoul" then
										s86.SetStatus("Idle")
									end
								elseif u2_3 ~= "Ghoul" then
									s86.SetStatus("Idle")
								end
							elseif u2_3 ~= "Boss" and u2_3 ~= "Ghoul" then
								s86.SetStatus("Idle")
							end
							for u5_3, u6 in pairs(s85.States) do
								local exitTo2
								while true do
									if s71[u6.Flag] ~= true or u6.Completed or u2_3 == u5_3 then
										exitTo2 = 1
									else
										s85.SetStatus(u5_3, "Waiting for " .. tostring(u2_3) .. " workflow")
										local t104_127_3 = table.pack(b_1())
										if t104_127_3[1] then
											u5_3 = t104_127_3[2]
											u6 = t104_127_3[3]
											continue
										end
									end
									break
								end
								if exitTo2 ~= 1 then
									break
								end
							end
							for u8, u9 in pairs(s84.States) do
								local exitTo3
								while true do
									if s71[u9.Flag] ~= true or u2_3 == u8 then
										exitTo3 = 1
									else
										s84.SetStatus(u8, "Waiting for " .. tostring(u2_3) .. " workflow")
										local t42_140_3 = table.pack(b_1())
										if t42_140_3[1] then
											u8 = t42_140_3[2]
											u9 = t42_140_3[3]
											continue
										end
									end
									break
								end
								if exitTo3 ~= 1 then
									break
								end
							end
							if u2_3 ~= "PullLever" then
								if s84.States[u2_3] then
									s84.Step(u2_3)
									return
								end
								if u2_3 ~= "Haki" then
									if u2_3 ~= "Yama" then
										if u2_3 ~= "Tushita" then
											if u2_3 ~= "CDK" then
												if u2_3 ~= "TTK" then
													if u2_3 ~= "Boss" then
														if u2_3 ~= "Ghoul" then
															if u2_3 ~= "Cyborg" then
																if u2_3 == "SoulGuitar" then
																	s175()
																end
															else
																if u17 then
																	s70("Soul Guitar is waiting for the active Cyborg workflow.", "soul-priority", 5)
																end
																s174()
															end
														else
															s78.Step()
														end
													else
														s86.Step()
													end
												else
													s79.Step()
												end
											else
												s85.Step(u2_3)
											end
											return
										end
										s85.Step(u2_3)
										return
									end
									s85.Step(u2_3)
									return
								end
								s80.Step()
								return
							end
							s83.Step()
							return
						end
						if u2_3 ~= "Boss" then
							return
						end
						s86.SetStatus("Waiting to join " .. s77.Team)
					end, debug.traceback)
					if not t2 then
						s92(t3)
						local t2_1, t3_1 = pcall(function()
							s143()
							s117()
						end)
						if not t2_1 then
							print("[Teddy Hub][ERROR][Cleanup] " .. tostring(t3_1))
						end
						s70("Controller error; full traceback printed in console.", "controller-error", 5)
					end
					task.wait(s77.ActionDelay)
				end
				if s89.Generation ~= s90 then
					return
				end
				s89.Worker = false
			end)
			task.spawn(function()
				while s89.Generation == s90 do
					for _, t8 in ipairs({ "Sword", "Haki" }) do
						local t12, t13 = xpcall(function()
							s82.Step(t8)
						end, debug.traceback)
						if not t12 then
							s92(t13, "AutoBuy", t8)
						end
					end
					task.wait(1)
				end
			end)
			task.spawn(function()
				while s89.Generation == s90 do
					s84.RandomBusy = true
					local t6, t7 = xpcall(s84.RandomStep, debug.traceback)
					s84.RandomBusy = false
					if not t6 then
						s92(t7, "FruitSafe", "Random")
					end
					local t7_1, t8 = xpcall(s84.CloseRandomUI, debug.traceback)
					if not t7_1 then
						s92(t8, "FruitSafe", "RandomUI")
					end
					local t7_2, t8_1 = xpcall(s84.StoreStep, debug.traceback)
					if not t7_2 then
						s92(t8_1, "FruitSafe", "Store")
					end
					task.wait(1)
				end
			end)
			local s25_1 = game:GetService("Players")
			local s26_1 = game:GetService("ReplicatedStorage")
			local s27_1 = game:GetService("Workspace")
			local s28 = game:GetService("RunService")
			local s22 = s25_1.LocalPlayer
			local s29 = s27_1:WaitForChild("Enemies")
			local s30 = s27_1:WaitForChild("Characters")
			local s23_1 = s26_1.Modules.Net
			local s24_1 = s23_1["RE/RegisterAttack"]
			local s25_2 = s23_1["RE/RegisterHit"]
			local s39
			local s15
			local s5_1 = { s26_1.Util, s26_1.Common, s26_1.Remotes, s26_1.Assets, s26_1.FX }
			local t1702_2873_1 = table.pack(f_1())
			if t1702_2873_1[1] then
				s5_1 = t1702_2873_1[3]
				while true do
					for _, s8_3 in next, s5_1:GetChildren() do
						local exitTo
						while true do
							if s8_3:IsA("RemoteEvent") and s8_3:GetAttribute("Id") then
								s39 = s8_3
								s15 = s8_3:GetAttribute("Id")
								local t2178_2885_2 = table.pack(f_2())
								if t2178_2885_2[1] then
									s8_3 = t2178_2885_2[3]
									continue
								end
							else
								exitTo = 1
							end
							break
						end
						if exitTo ~= 1 then
							break
						end
					end
					s89.Connections[#s89.Connections + 1] = s5_1.ChildAdded:Connect(function(t33)
						if t33:IsA("RemoteEvent") and t33:GetAttribute("Id") then
							s39 = t33
							s15 = t33:GetAttribute("Id")
						end
					end)
					local t1851_2879_2 = table.pack(f_1())
					if not t1851_2879_2[1] then
						break
					end
					s5_1 = t1851_2879_2[3]
				end
			end
			;({
				Rate = 0.036,
				GetMob = function( k1 , k2 , k3 )local  k4 , k5 , k6 , k7 , k8 = k2 :GetPivot().Position,{},next, k3 :GetChildren();for  k9 , k10  in  k6 , k7 , k8  do  k9 , k2 = k10 :FindFirstChild("Humanoid"), k10 :FindFirstChild("HumanoidRootPart");if  s141 ( k10 )then if  k9  then if  k2  then if  k9 .Health>0 then if( k2 .Position- k4 ).Magnitude<=60 then  k5 [# k5 +1]= k10 ;end;end;end;end;end;end;return  k5 ;end,
				Collect = function( k1 , k2 )local  k3 , k4 , k5 ={}, k1 :GetMob( k2 , s29 ), k1 :GetMob( k2 , s30 );for  k6 =1,# k4 ,1 do  k3 [# k3 +1]= k4 [ k6 ];end;for  k7 =1,# k5 ,1 do  k3 [# k3 +1]= k5 [ k7 ];end;return  k3 ;end,
			}).Fast = luraph_runtime11(table.pack(r94, r22, r24, r3, r25))
			local s4_7 = luraph_runtime12(1694348823, 3258105276, table.pack(r94, r22, r141, r29, r30, r23, r24, r25, r39, r27, r15))
			local s2_19 = task.spawn
			local s6_2 = luraph_runtime13(117667793, table.pack(r89, r90, r3, r94, r5, r26, r91), 3185035973)
			s2_19(s6_2)
			local s6_3 = false
			local s7_1 = 0
			s89.Connections[#s89.Connections + 1] = s28.Heartbeat:Connect(function()if  s89 .Generation~= s90  then return;elseif  s94 ()then if  s89 .FastAttackTarget then if  s6_3 then return;elseif os.clock()< s7_1 then return;end;else return;end;else return;end; s6_3 =true; s7_1 =os.clock()+0.1;local  k1 , k2 =pcall( s4_7 ); s6_3 =false;if not( k1 )then if os.clock()-( s89 .LastSeedAttackError or 0)>=5 then  s89 .LastSeedAttackError=os.clock(); s91 ("Seed fast attack failed: "..tostring( k2 ));end;end;end)
			local s2_20 = task.spawn
			local s8_1 = luraph_runtime14(table.pack(r89, r90, r94, r22, r29, r141, r24, r25))
			s2_20(s8_1)
			assert(s71.TeddyHubUI and s71.TeddyHubUI.Toggles.TeleportMirageIsland and s71.TeddyHubUI.Toggles.TeleportVolcanicIsland and s71.TeddyHubUI.Toggles.TeleportKitsuneIsland and s71.TeddyHubUI.Toggles.AutoPullLevel and s71.TeddyHubUI.Toggles.autoberryhop and s71.TeddyHubUI.Toggles.AutoRandomFruit and s71.TeddyHubUI.Toggles.AutoBuySwordLegendary and s71.TeddyHubUI.Toggles.AutoBuyHakiLegendary, "IslandUpdated: Island / Pull Level / Berry / Random Fruit / Legendary Buy toggles failed to initialize; check UI startup errors")
		end, debug.traceback)
		if r8 then
			return
		end
		local r3_2 = r12.TeddyHub
		if r3_2 ~= r16 and type(r3_2) == "table" and type(r3_2.Shutdown) == "function" then
			pcall(r3_2.Shutdown)
		end
		r18()
		error(r9, 0)
		return
	end
	return
end
warn("[Teddy Hub] Source protection stopped startup: " .. tostring(r4_1))
