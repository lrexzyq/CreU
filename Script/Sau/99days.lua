-- discord.gg/syncrypt

local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

loadstring("    function LPH_NO_VIRTUALIZE(f) return f end;\n")()
shared.NightsInTheForest = true

if not getgenv().shared then
	getgenv().shared = {}
end

if getgenv().voidware_loaded then
	shared.LoadTries = shared.LoadTries or 0
	shared.LoadTries += 1
	task.spawn(function()
		pcall(function()
			shared.Voidware_NightsInTheForest_Library:Unload()
		end)
	end)
else
	getgenv().voidware_loaded = true
end

shared.LoadTries = 0

do
	pcall(function()
		if shared.ACTIVE_LOADER then
			return
		end

		local TweenService = game:GetService("TweenService")
		local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
		local t1

		t1 = {
			Colors = {
				Highlight = Color3.fromRGB(255, 149, 0)
			},
			Theme = {
				Gradient = nil,
				SolidColor = nil
			},
			SetTheme = function(p1, p2)
				p1.Theme.Gradient = p2.Gradient
				p1.Theme.SolidColor = p2.SolidColor
			end,
			SetGradient = function(p3, p4, p5)
				local UIGradient = Instance.new("UIGradient")

				UIGradient.Color = ColorSequence.new(p5)
				UIGradient.Rotation = 0
				UIGradient.Parent = p4

				return UIGradient
			end,
			_Animation = function(p6, p7, p8, p9)
				local tween = TweenService:Create(p7, p8 or TweenInfo.new(0.25), p9)

				tween:Play()

				return tween
			end,
			_RandomString = function()
				return "CK=" .. string.char(math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102))
			end,
			Loader = function(p10, p11, p12)
				local ScreenGui = Instance.new("ScreenGui")

				ScreenGui.Name = t1:_RandomString()
				ScreenGui.Parent = PlayerGui
				ScreenGui.Enabled = true
				ScreenGui.ResetOnSpawn = false
				ScreenGui.IgnoreGuiInset = true
				ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

				local Frame = Instance.new("Frame")
				local ImageLabel = Instance.new("ImageLabel")
				local ImageLabel2 = Instance.new("ImageLabel")
				local TextLabel = Instance.new("TextLabel")

				Frame.Name = t1:_RandomString()
				Frame.Parent = ScreenGui
				Frame.AnchorPoint = Vector2.new(0.5, 0.5)
				Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BackgroundTransparency = 1
				Frame.BorderSizePixel = 0
				Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
				Frame.Size = UDim2.new(1, 0, 1, 0)
				ImageLabel.Name = t1:_RandomString()
				ImageLabel.Parent = Frame
				ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
				ImageLabel.BackgroundTransparency = 1
				ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
				ImageLabel.Size = UDim2.new(0, 750, 0, 750)
				ImageLabel.ZIndex = 100
				ImageLabel.Image = p11 or "rbxassetid://109622127856677"
				ImageLabel.ImageTransparency = 1
				ImageLabel2.Name = t1:_RandomString()
				ImageLabel2.Parent = Frame
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Size = UDim2.new(1, 0, 1, 0)
				ImageLabel2.Image = "rbxassetid://18720640102"
				ImageLabel2.ImageColor3 = t1.Colors.Highlight
				ImageLabel2.ImageTransparency = 1
				ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
				ImageLabel2.Position = UDim2.fromScale(0.5, 0.5)

				if t1.Theme.Gradient then
					t1:SetGradient(ImageLabel2, t1.Theme.Gradient)
				elseif t1.Theme.SolidColor then
					Frame.BackgroundColor3 = t1.Theme.SolidColor
				else
					Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				end

				TextLabel.Name = t1:_RandomString()
				TextLabel.Parent = Frame
				TextLabel.AnchorPoint = Vector2.new(0.5, 0)
				TextLabel.Position = UDim2.new(0.5, 0, 0.7, 0)
				TextLabel.BackgroundTransparency = 1
				TextLabel.Text = "💬 discord.gg/voidware\n🌐 vapevoidware.xyz"
				TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.TextTransparency = 1
				TextLabel.TextSize = 26
				TextLabel.ZIndex = 101
				TextLabel.Font = Enum.Font.GothamMedium
				TextLabel.Visible = false
				TextLabel.TextYAlignment = Enum.TextYAlignment.Top
				t1:_Animation(Frame, TweenInfo.new(0.55, Enum.EasingStyle.Quint), {
					BackgroundTransparency = 0.5
				})

				local BindableEvent = Instance.new("BindableEvent")

				task.delay(0.5, function()
					t1:_Animation(ImageLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint), {
						ImageTransparency = 0.01,
						Size = UDim2.new(0, 200, 0, 200)
					})
					task.delay(0.25, function()
						t1:_Animation(ImageLabel2, TweenInfo.new(5), {
							ImageTransparency = 0.2
						})
						task.delay(1.5, function()
							t1:_Animation(TextLabel, TweenInfo.new(1.5, Enum.EasingStyle.Quint), {
								TextTransparency = 0
							})
						end)
						task.wait(p12 or 4.5)
						t1:_Animation(ImageLabel2, TweenInfo.new(3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
							Size = UDim2.new(2, 0, 2, 0)
						})
						t1:_Animation(ImageLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
							ImageTransparency = 1
						})
						t1:_Animation(TextLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint), {
							TextTransparency = 1
						})
						t1:_Animation(Frame, TweenInfo.new(1.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
							BackgroundTransparency = 1
						})
						task.delay(0.1, function()
							t1:_Animation(ImageLabel2, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
								ImageTransparency = 1
							})
							task.wait(0.2)
							task.delay(3, function()
								ScreenGui:Destroy()
							end)
						end)
						task.delay(0.6, function()
							BindableEvent:Fire()
						end)
					end)
				end)

				return {
					yield = function()
						return BindableEvent.Event:Wait()
					end
				}
			end,
			SetColor = function(p13, p14)
				p13.Colors.Highlight = p14
			end
		}
		Themes = {}
		Themes.Default = {
			SolidColor = Color3.fromRGB(0, 0, 0)
		}
		Themes.Christmas = {
			Gradient = {
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 0)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
			}
		}
		Themes.Halloween = {
			Gradient = {
				ColorSequenceKeypoint.new(0, Color3.fromHex("#2e1408")),
				ColorSequenceKeypoint.new(0.5, Color3.fromHex("#ff7518")),
				ColorSequenceKeypoint.new(1, Color3.fromHex("#ffb66a"))
			}
		}
		t1.Colors.Gradient = {
			ColorSequenceKeypoint.new(0, Color3.fromHex("#ffd6e8")),
			ColorSequenceKeypoint.new(0.5, Color3.fromHex("#ff8fab")),
			ColorSequenceKeypoint.new(1, Color3.fromHex("#ff477e"))
		}
		t1:Loader(nil, 1).yield()
	end)
end

do
	task.spawn(function()
		pcall(function()
			if not isfile("Local_VW_Update_Log.json") then
				shared.UpdateLogBypass = true
			end

			loadstring(game:HttpGet("https://files.vapevoidware.xyz/VapeVoidware/VWExtra/main/VWUpdateLog.lua", true))()
			shared.UpdateLogBypass = nil
		end)
	end)
end

local u15 = false
local t2 = {
	"Obsidian",
	"LinoriaLib",
	"Wind"
}

pcall(function()
	u15 = tostring(shared.VOIDWARE_SCRIPT_TYPE):lower():find("7z")
end)

local s1 = "This function requires VW Private - to buy go to store.vapevoidware.xyz"

if u15 then
	t2 = { "Wind" }
	shared.VoidwareCSInit = true
	s1 = "This function requires Pedrin Hub Premium - to buy go the discord server"
end

getLibrary = function()
	local s2 = "Wind"

	if isfile("Voidware_NightsInTheForest_Library_Choice.txt") then
		local ok, result = pcall(function()
			return readfile("Voidware_NightsInTheForest_Library_Choice.txt")
		end)

		if ok then
			s2 = tostring(result)
		end
	else
		writefile("Voidware_NightsInTheForest_Library_Choice.txt", s2)
	end

	if not table.find(t2, s2) then
		s2 = defaut
	end

	writefile("Voidware_NightsInTheForest_Library_Choice.txt", s2)

	return s2
end

local ok2, changedFrom = pcall(getLibrary)

if not ok2 then
	changedFrom = "Wind"
end

local lib
local v24, t3, t4, Options, Toggles

do
	local t5 = {
		LinoriaLib = shared.CustomLinoriaLibCommit or "main",
		Obsidian = shared.CustomObsidianCommit or "main"
	}

	v24 = function(p15, p16, p17)
		local u30
		local u31

		task.spawn(function()
			local ok, result = pcall(function()
				return p15()
			end)

			u30 = ok
			u31 = result
		end)

		local v34 = p16 or 5
		local now = tick()

		while true do
			task.wait()

			if u30 ~= nil then
				break
			elseif v34 <= tick() - now then
				break
			end
		end

		if u30 == nil then
			u30 = false
			u31 = "TIMEOUT_EXCEEDED"
		end

		if not u30 then
			warn(debug.traceback(u31))
		end

		if p17 == nil then
			return u30, u31
		end

		return p17(u30, u31)
	end
	vwdebug = function(p18)
		if not shared.VOIDWARE_LOADING_DEBUG then
			return
		end

		warn("[VOIDWARE DEBUG]: " .. tostring(p18))
	end
	vwdebug("Library: " .. tostring(changedFrom))

	if changedFrom == "Wind" or changedFrom == "WindUI" or changedFrom == "Compkiller" then
		if changedFrom == "Wind" or changedFrom == "WindUI" then
			vwdebug("Check 1")

			local u36 = false
			local u37

			for i = 1, 5 do
				v24(function()
					return game:HttpGet("https://files.vapevoidware.xyz/VapeVoidware/VWExtra/main/Helper.lua", true)
				end, 10, function(p19, p20)
					u36 = p19
					u37 = p19 and p20
				end)

				if not u36 then
					task.wait(1)

					continue
				end

				break
			end

			vwdebug("Checking loading: " .. tostring(u36))

			if not u37 then
				getgenv().voidware_loaded = false
			end

			vwdebug("Load " .. tostring(loadstring(u37)))
			lib = shared.VoidDev and isfolder("vwdev") and isfile("vwdev/newinkgame.lua") and loadstring(readfile("vwdev/newinkgame.lua"))() or loadstring(u37)()
		end

		t3 = {
			SetLibrary = function()
			end,
			SetFolder = function()
			end,
			ApplyToTab = function()
			end,
			IgnoreThemeSettings = function()
			end,
			SetIgnoreIndexes = function()
			end
		}
		t4 = {
			SetLibrary = function()
			end,
			SetFolder = function()
			end,
			BuildConfigSection = function()
			end,
			IgnoreThemeSettings = function()
			end,
			SetIgnoreIndexes = function()
			end,
			Save = function()
			end,
			LoadAutoloadConfig = function()
			end
		}
		Options = getgenv().Options
		Toggles = getgenv().Toggles
	else
		local v39 = (changedFrom == "Obsidian" and "https://files.vapevoidware.xyz/VapeVoidware/" or "http://raw.githubusercontent.com/mstudio45/") .. tostring(changedFrom) .. "/" .. tostring(t5[changedFrom] or "main") .. "/"

		if changedFrom == "LinoriaLib" and shared.VoidDev and shared.LinoriaDevMode and isfolder("vwdev") and isfile("vwdev/linoriadev.lua") then
			warn("Loading Linoria Library Dev")
			lib = loadstring(readfile("vwdev/linoriadev.lua"))()
		elseif changedFrom == "Obsidian" and shared.VoidDev and shared.ObsidianDevMode and isfolder("vwdev") and isfile("vwdev/obsidiandev.lua") then
			warn("Loading Obsidian Library Dev")
			lib = loadstring(readfile("vwdev/obsidiandev.lua"))()
		else
			lib = loadstring(game:HttpGet(v39 .. "Library.lua"))()
		end

		if not lib then
			for i = 1, 10 do
				warn("NO LIBRARY")
			end

			return
		end

		t3 = loadstring(game:HttpGet(v39 .. "addons/ThemeManager.lua"))()
		t4 = loadstring(game:HttpGet(v39 .. "addons/SaveManager.lua"))()

		if changedFrom == "Obsidian" then
			Options = getgenv().Library.Options
			Toggles = getgenv().Library.Toggles
		else
			Options = getgenv().Linoria.Options
			Toggles = getgenv().Linoria.Toggles
		end
	end
end

shared.Voidware_NightsInTheForest_Library = lib
assert(lib ~= nil and type(lib) == "table" and lib.CreateWindow ~= nil and type(lib.CreateWindow) == "function", "Main Failure with loading Library!")

local t6

do
	local targetLanguage = shared.TargetLanguage and tostring(shared.TargetLanguage) or v24(function()
		return readfile("voidware_translations/lang.txt")
	end, 10, function(p21, p22)
		if not p21 then
			pcall(function()
				if not isfolder("voidware_translations") then
					makefolder("voidware_translations")
				end

				writefile("voidware_translations/lang.txt", "en")
			end)

			return "en"
		end

		return p22
	end)

	populateLanguages = function(p23)
		if tostring(shared.environment) == "translator_env" and shared.language ~= nil and type(shared.language) == "table" then
			for k, v in shared.language, nil, nil do
				p23[k] = v
			end
		end

		return p23
	end
	shared.TargetLanguage = targetLanguage
	t6 = {
		lang = targetLanguage,
		languages = v24(function()
			return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://files.vapevoidware.xyz/VapeVoidware/translations/main/Languages.json", true))
		end, 10, function(p24, p25)
			if not p24 or p25 == nil or type(p25) ~= "table" then
				local function v45()
					return game:GetService("HttpService"):JSONDecode(readfile("voidware_translations/Languages.json"))
				end
				local function v46(p26, p27)
					if p26 and p27 ~= nil then
						if type(p27) == "table" then
							return populateLanguages(p27)
						end
					end

					return populateLanguages({ "en" })
				end

				return v24(v45, 10, v46)
			end

			v24(function()
				if not isfolder("voidware_translations") then
					makefolder("voidware_translations")
				end

				writefile("voidware_translations/Languages.json", game:GetService("HttpService"):JSONEncode(p25))
			end, 5)

			return populateLanguages(p25)
		end),
		data = v24(function()
			if targetLanguage == "en" then
				return {}
			end

			return game:GetService("HttpService"):JSONDecode(game:HttpGet(("https://files.vapevoidware.xyz/VapeVoidware/translations/main/locales/%*.json"):format(targetLanguage), true))
		end, 10, function(p28, p29)
			if p28 and p29 ~= nil then
				if type(p29) == "table" then
					v24(function()
						if not isfolder("voidware_translations") then
							makefolder("voidware_translations")
						end

						writefile(("voidware_translations/%*.json"):format(targetLanguage), game:GetService("HttpService"):JSONEncode(p29))
					end, 5)

					return p29
				end
			end

			local function v47()
				local HttpService = game:GetService("HttpService")
				local v49 = HttpService
				local JSONDecode = HttpService.JSONDecode
				local v51 = ("voidware_translations/%*.json"):format(targetLanguage)

				return JSONDecode(v49, readfile(v51))
			end
			local function v52(p30, p31)
				if p30 and p31 ~= nil then
					if type(p31) == "table" then
						return p31
					end
				end

				return {}
			end

			return v24(v47, 10, v52)
		end)
	}
end

shared.REVERT_TRANSLATION_META = {}
lib.GetTranslation = function(p32, p33)
	if p33 == "Information" then
		return "Information"
	end

	if t6.lang == "en" then
		return p33
	end

	local data = t6.data or {}
	local v54 = data[p33]

	if not v54 then
		local t7 = {}

		for match in string.gmatch(p33, "%S+") do
			table.insert(t7, data[match] or match)
		end

		v54 = table.concat(t7, " ")
	end

	shared.REVERT_TRANSLATION_META[v54] = p33

	return v54
end
shared.TRANSLATION_FUNCTION = function(p34)
	return lib:GetTranslation(p34)
end
customHook = function(p35, p36, p37)
	local function v57(...)
		local v58 = p36(unpack({ ... }))
		local v59 = p35(unpack(v58))

		if p37 then
			pcall(p37, v59)
		end

		return v59
	end

	return v57
end
lib.CreateWindow = customHook(lib.CreateWindow, function(p38, p39)
	p39.Title = p38:GetTranslation(p39.Title)
	p39.Footer = p38:GetTranslation(p39.Footer)

	return {
		p38,
		p39
	}
end)

local t8

do
	local t9 = {
		Title = "Voidware",
		Footer = "discord.gg/voidware",
		Center = true,
		AutoShow = true,
		Resizable = true,
		ShowCustomCursor = true,
		HideSearchBar = false,
		TabPadding = 2,
		MenuFadeTime = 0,
		UserEnabled = true
	}

	if u15 then
		for k, v in {
			Title = "Pedrin Hub",
			Footer = "youtube.com/@PedrinTravasOFC",
			Icon = "rbxassetid://112092059649589"
		}, nil, nil do
			t9[k] = v
		end
	end

	local v64 = lib:CreateWindow(t9)

	v64.AddTab = customHook(v64.AddTab, function(p40, p41, p42)
		return {
			p40,
			lib:GetTranslation(p41),
			p42
		}
	end)
	t8 = {
		Main = v64:AddTab("Main", "gamepad-2"),
		Other = v64:AddTab("Other", "settings"),
		Misc = v64:AddTab("Misc", "wrench"),
		Visuals = v64:AddTab("Visuals", "eye"),
		["UI Settings"] = v64:AddTab("UI Settings", "sliders-horizontal")
	}
end

do
	for _, v in t8, nil, nil do
		for _, v3 in {
			"AddLeftGroupbox",
			"AddRightGroupbox"
		}, nil, nil do
			v[v3] = customHook(v[v3], function(p43, p44, p45)
				return {
					p43,
					lib:GetTranslation(p44),
					p45
				}
			end, function(p46)
				p46.AddToggle = customHook(p46.AddToggle, function(p47, p48, p49)
					if p49.Name then
						p49.Name = lib:GetTranslation(p49.Name)
					elseif p49.Text then
						p49.Text = lib:GetTranslation(p49.Text)
					end

					return {
						p47,
						p48,
						p49
					}
				end)
				p46.AddButton = customHook(p46.AddButton, function(p50, p51, p52, p53, p54, p55)
					local translation = lib:GetTranslation(p51)

					if p53 then
						local v70 = tostring(p53)

						p53 = lib:GetTranslation(v70)
					end

					return {
						p50,
						translation,
						p52,
						p53,
						p54,
						p55
					}
				end)
				p46.AddLabel = customHook(p46.AddLabel, function(p56, p57)
					local translation = lib:GetTranslation(p57)

					return {
						p56,
						translation
					}
				end)
				p46.AddDropdown = customHook(p46.AddDropdown, function(p58, p59, p60)
					if p60.Text then
						p60.Text = lib:GetTranslation(p60.Text)
					elseif p60.Name then
						p60.Name = lib:GetTranslation(p60.Name)
					end

					return {
						p58,
						p59,
						p60
					}
				end)
				p46.AddSlider = customHook(p46.AddSlider, function(p61, p62, p63)
					if p63.Text then
						p63.Text = lib:GetTranslation(p63.Text)
					elseif p63.Name then
						p63.Name = lib:GetTranslation(p63.Name)
					end

					return {
						p61,
						p62,
						p63
					}
				end)
			end)
		end
	end
end

lib.Notify = customHook(lib.Notify, function(p64, p65, ...)
	return {
		p64,
		p65 and lib:GetTranslation(p65),
		...
	}
end)

local t10 = {}

t10.__index = t10
t10.new = function()
	return setmetatable({
		Tasks = {}
	}, t10)
end
t10.Add = function(p66, p67)
	if typeof(p67) == "RBXScriptConnection" then
		table.insert(p66.Tasks, p67)

		return p67
	elseif typeof(p67) == "Instance" and p67.Destroy or typeof(p67) == "function" then
		table.insert(p66.Tasks, p67)
	end

	return p67
end
t10.Clean = function(p68)
	local v73, v74, v75 = ipairs(p68.Tasks)
	local v76 = geniter(v73, v74, v75)
	local v77 = table.pack(v76())

	if v77[1] then
		local v78 = v77[3]

		while true do
			pcall(function()
				if typeof(v78) == "RBXScriptConnection" then
					v78:Disconnect()
				elseif typeof(v78) == "Instance" then
					v78:Destroy()
				elseif typeof(v78) == "function" then
					v78()
				end
			end)

			local v79 = table.pack(v76())

			if not v79[1] then
				break
			end

			v78 = v79[3]
		end
	end

	table.clear(p68.Tasks)
	p68.Tasks = {}
end

do
	local t11 = {
		GetBoosts = function(p69, p70)
			local Boosts = p69 and p69:FindFirstChild("Boosts")

			if Boosts then
				local v82 = Boosts:FindFirstChild(p70)

				if v82 then
					if p70 == "Faster Sprint" then
						return 1.5 * v82.Value
					end

					if p70 == "Damage Boost" then
						return 0.1 * v82.Value
					end

					return 0.1 * v82.Value
				end
			end

			return 0
		end,
		Invisible = function(p71, p72, p73)
			for _, descendant in ipairs(p71:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
					if p72 == 1 then
						descendant.Transparency = 1
					else
						descendant.Transparency = 1
					end

					if p73 then
						descendant.CanCollide = false
					end
				end
			end
		end,
		CreateFolder = function(p74, p75, p76, p77)
			local Folder = Instance.new("Folder")

			Folder.Name = p75

			if p77 then
				if p77.ObjectValue then
					Folder.Value = p77.ObjectValue
				end

				if p77.Attributes then
					for k, attribute in pairs(p77.Attributes) do
						Folder:SetAttribute(k, attribute)
					end
				end
			end

			Folder.Parent = p74

			if p76 then
				task.delay(p76, function()
					if Folder and Folder.Parent then
						Folder:Destroy()
					end
				end)
			end

			return Folder
		end
	}
end

local obj = setmetatable({}, {
	__index = function(p78, p79)
		local ok, result = pcall(game.GetService, game, p79)

		if ok and result then
			p78[p79] = result

			return result
		end

		local v91 = ("[Services] Warning: \"%*\" is not a valid Roblox service."):format(p79)

		warn(v91)

		return nil
	end
})
local Players = obj.Players
local Lighting = obj.Lighting
local RunService = obj.RunService
local HttpService = obj.HttpService
local TweenService = obj.TweenService
local TeleportService = obj.TeleportService
local UserInputService = obj.UserInputService
local ReplicatedStorage = obj.ReplicatedStorage
local CollectionService = obj.CollectionService
local ProximityPromptService = obj.ProximityPromptService
local LocalPlayer = Players.LocalPlayer
local v103 = LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local BindableEvent = Instance.new("BindableEvent")

collection = function(p80, p81, p82)
	local v106 = typeof(p80) ~= "table" and { p80 } or p80
	local t12 = {}
	local t13 = {}
	local v109 = false

	if p82 ~= nil and type(p82) ~= "function" and p82 == true then
		v109 = true
		p82 = nil
	end

	for _, v in v106, nil, nil do
		table.insert(t13, CollectionService:GetInstanceAddedSignal(v):Connect(function(p83)
			if p81 then
				p81(t12, p83, v)

				if v109 then
					return
				end

				table.insert(t12, p83)

				return
			end

			if not v109 then
				table.insert(t12, p83)
			end
		end))
		table.insert(t13, CollectionService:GetInstanceRemovedSignal(v):Connect(function(p84)
			if p82 then
				p82(t12, p84, v)
			end

			local v112 = table.find(t12, p84)

			if v112 then
				table.remove(t12, v112)
			end
		end))

		for _, v3 in CollectionService:GetTagged(v) do
			if p81 then
				p81(t12, v3, v)
			end

			if not v109 then
				table.insert(t12, v3)
			end
		end
	end

	local function v115()
		for _, v in t13, nil, nil do
			v:Disconnect()
		end

		table.clear(t13)
		table.clear(t12)
	end

	BindableEvent.Event:Connect(v115)

	return t12, v115
end

local voidwareInternal = {
	GameStateChanged = Instance.new("BindableEvent"),
	GameState = "unknown",
	Services = obj,
	Maid = t10.new(),
	Connections = {},
	Functions = {},
	ESPTable = {
		Player = {}
	},
	Temp = {}
}

if shared.VoidDev then
	shared.VOIDWARE_INTERNAL = voidwareInternal
end

local v119

do
	local obj2 = setmetatable({
		__events = {}
	}, {
		__call = function(p85, p86)
			if p85.__events[p86] then
				return p85.__events[p86]
			end

			local obj2 = setmetatable({
				__signals = {}
			}, {
				__index = function(p87, p88)
					if tostring(p88) == "Connect" then
						local function v122(p89, ...)
							return table.insert(p89.__signals, ...)
						end

						return v122
					end

					if tostring(p88) == "Event" then
						return p87
					end

					if tostring(p88) ~= "Fire" then
						return
					end

					local function v123(p90, ...)
						for _, signal in pairs(p90.__signals) do
							pcall(signal, ...)
						end
					end

					return v123
				end
			})

			p85.__events[p86] = obj2

			return obj2
		end
	})

	v119 = function()
	end
	v119 = setmetatable({
		__monitors = {}
	}, {
		__call = function(p91, p92)
			if p91.__monitors[p92] then
				return p91.__monitors[p92]
			end

			local function v126(p93, p94)
				if p94 == "Added" or p94 == "Removed" then
					return obj2(p94)
				end

				if p94 ~= "addMiddleware" then
					return
				end

				local function v127(p95, p96)
					local v128 = v119(p95)

					p93.Added:Connect(function(p97)
						local ok, result = pcall(p96, p97)

						if ok then
							if result then
								v128[#v128 + 1] = p97
							end
						else
							warn(tostring(p95) .. " __middleware ran into an err on checkFunc: " .. tostring(result))
						end
					end)
					p93.Removed:Connect(function(p98)
						local v131 = table.find(v128, p98)

						if v131 then
							table.remove(v128, v131)
						end
					end)

					return v128
				end

				return v127
			end

			p91.__monitors[p92] = setmetatable({}, {
				__index = v126,
				__newindex = function(p99, p100, p101)
					local value = rawget(p99, p100)

					rawset(p99, p100, p101)

					if p101 == nil then
						if value ~= nil and p101 == nil then
							p99.Removed:Fire(value)
						end
					else
						p99.Added:Fire(p101)
					end
				end
			})

			return p91.__monitors[p92]
		end
	})
end

do
	v24(function()
		lib:GiveSignal(workspace:WaitForChild("Items").ChildAdded:Connect(function(R)pcall(function()R.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end))
		lib:GiveSignal(workspace:WaitForChild("Map"):WaitForChild("Landmarks").ChildAdded:Connect(function(R)pcall(function()R.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end))
	end, 10, function()
	end)
end

do
	v24(function()
		workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire").ModelStreamingMode = Enum.ModelStreamingMode.Persistent
		;(function()for R,R in workspace:WaitForChild("Ite\x6Ds"):GetChildren()do pcall(function()R.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end;end)()
		;(function()for R,R in workspace:WaitForChild('M\97p'):WaitForChild('\x4Can\dmark\zs'):GetChildren()do pcall(function()R.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end;end)()
	end, 10, function()
	end)
end

local t14 = {
	"Bolt",
	"Tyre",
	"Sheet Metal",
	"Old Radio",
	"Broken Fan",
	"Broken Microwave",
	"Washing Machine",
	"Old Car Engine",
	"UFO Scrap",
	"UFO Component",
	"UFO Junk",
	"Cultist Gem",
	"Gem of the Forest"
}
local t15 = {
	"Crossbow Cultist",
	"Cultist",
	"Sapling",
	"Feather",
	"Alien",
	"Log",
	"Chair",
	"Coal",
	"Fuel Canister",
	"Oil Barrel",
	"Biofuel"
}
local t16 = {
	"Carrot",
	"Mackerel",
	"Salmon",
	"Berry",
	"Ribs",
	"Stew",
	"Steak Dinner",
	"Morsel",
	"Steak",
	"Corn",
	"Cooked Morsel",
	"Cooked Steak",
	"Bandage",
	"MedKit",
	"Chilli",
	"Apple",
	"Cake"
}
local t17 = {
	"Infernal Sword",
	"Morningstar",
	"Crossbow",
	"Laser Sword",
	"Raygun",
	"Ice Axe",
	"Ice Sword",
	"Chainsaw",
	"Strong Axe",
	"Spear",
	"Good Axe",
	"Revolver",
	"Rifle",
	"Tactical Shotgun",
	"Revolver Ammo",
	"Rifle Ammo",
	"Alien Armour",
	"Frog Boots",
	"Leather Body",
	"Iron Body",
	"Thorn Body",
	"Riot Shield"
}
local t18 = {
	"Purple Fur Tuft",
	"Feather",
	"Wildfire",
	"Sacrifice Totem",
	"Old Rod",
	"Flower",
	"Coin Stack",
	"Giant Sack",
	"Good Sack",
	"Seed Box",
	"Chainsaw",
	"Old Flashlight",
	"Strong Flashlight",
	"Bunny Foot",
	"Wolf Pelt",
	"Bear Pelt",
	"Arctic Fox Pelt",
	"Alpha Wolf Pelt",
	"Polar Bear Pelt",
	"Bear Corpse",
	"Gem of the Forest Fragment",
	"Diamond",
	"Defense Blueprint"
}
local t19 = {
	"Frog",
	"Scorpion",
	"Hellephant",
	"Ram",
	"Naill",
	"FrogBlue",
	"FrogPurple",
	"Wolf",
	"Bear",
	"Bunny",
	"Arctic Fox",
	"Mammoth",
	"Cultist",
	"Crossbow Cultist",
	"Juggernaut Cultist",
	"Polar Bear",
	"Alpha Wolf",
	"Alien",
	"Alien Elite"
}
local t20 = {
	"White Lily",
	"Blue Orchid",
	"Purple Carnation",
	"Red Rose",
	"Yellow Peony",
	"Pink Tulip"
}
local t21 = { "Basic Egg" }
local t22 = {
	"Ram",
	"Deer",
	"Owl"
}
local t23 = {
	"Jungle Cultist",
	"Darkstring Cultist",
	"Shadow Cultist",
	"Brutal Cultist",
	"Crossbow Cultist",
	"Juggernaut Cultist"
}

Check_Meta_Table = function(p102)
	return p102 ~= nil and type(p102) == "table"
end
updateMeta = function(p103)
	if Check_Meta_Table(p103.Characters) then
		t19 = p103.Characters
	end

	if Check_Meta_Table(p103.Others) then
		t18 = p103.Others
	end

	if Check_Meta_Table(p103.Guns_Armor) then
		t17 = p103.Guns_Armor
	end

	if Check_Meta_Table(p103.Food_Healing) then
		t16 = p103.Food_Healing
	end

	if Check_Meta_Table(p103.Fuel) then
		t15 = p103.Fuel
	end

	if Check_Meta_Table(p103.Gears) then
		t14 = p103.Gears
	end

	if Check_Meta_Table(p103.Flowers) then
		t20 = p103.Flowers
	end

	if Check_Meta_Table(p103.MonstersMeta) then
		t22 = p103.MonstersMeta
	end

	if Check_Meta_Table(p103.CultistMeta) then
		t23 = p103.CultistMeta
	end

	if Check_Meta_Table(p103.Eggs) then
		t21 = p103.Eggs
	end
end

do
	v24(function()
		return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://files.vapevoidware.xyz/VapeVoidware/VWMeta/main/NightsInTheForest.json", true))
	end, 10, function(p104, p105)
		if not p104 or p105 == nil or type(p105) ~= "table" then
			local function v147()
				return game:GetService("HttpService"):JSONDecode(readfile("voidware_meta/NightsInTheForest.json"))
			end
			local function v148(p106, p107)
				if p106 and p107 ~= nil then
					if type(p107) == "table" then
						updateMeta(p107)
					end
				end
			end

			return v24(v147, 10, v148)
		end

		v24(function()
			if not isfolder("voidware_meta") then
				makefolder("voidware_meta")
			end

			writefile("voidware_meta/NightsInTheForest.json", game:GetService("HttpService"):JSONEncode(p105))
		end, 5)
		updateMeta(p105)
	end)
end

do
	voidwareInternal.Children = collection("ChildNPC")
	voidwareInternal.CoinStacks = collection("Coins")
	voidwareInternal.Flowers = collection("Flower")
	voidwareInternal.Chests = collection("Chest", function(p108, p109)
		if p109:IsDescendantOf(workspace) and p109:IsA("Model") then
			table.insert(p108, p109)
		end
	end, true)
	voidwareInternal.Monsters = {}

	for _, v in t22, nil, nil do
		voidwareInternal.Monsters[tostring(v)] = {}
		voidwareInternal[tostring(v) .. "_MonsterCollection"] = collection(v, function(p110, p111)
			if not table.find(voidwareInternal.Monsters[tostring(v)], p111) then
				table.insert(voidwareInternal.Monsters[tostring(v)], p111)
			end
		end, function(p112, p113)
			local v151 = table.find(voidwareInternal.Monsters[tostring(v)], p113)

			if v151 then
				table.remove(voidwareInternal.Monsters[tostring(v)], v151)
			end
		end)
	end

	voidwareInternal.WebBalls = collection("WebBall", function(p114, p115)
		if tostring(p115) ~= "WebBall" and tostring(p115) ~= "CobwebDoor" then
			return
		end

		if table.find(p114, p115) then
			return
		end

		table.insert(p114, p115)
	end, true)
end

voidwareInternal.Functions.FetchMonsterMetaObjects = function(p116)
	return voidwareInternal.Monsters[tostring(p116)]
end
voidwareInternal.Functions.FetchSearchedMonsters = function()
	return (function()
		local R = Options.AutoStunChoiceDropdown and Options.AutoStunChoiceDropdown.Value or {}
		local y = {}
		local k = 0

		for l, l in R do
			local R = voidwareInternal.Monsters[l]

			if not R then
				continue
			end

			for m, m in R do
				k = k + 1
				y[k] = m
			end
		end

		return y
	end)()
end
voidwareInternal.Functions.StunEntity = function(p117)
	local MonsterHitByTorch = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("MonsterHitByTorch")

	if not MonsterHitByTorch then
		return
	end

	local ok = pcall(function()
		MonsterHitByTorch:InvokeServer(p117)
	end)

	if ok then
		voidwareInternal.Functions.Alert2("Auto Stun", "Stunned " .. tostring(p117) .. "!")
	end
end
voidwareInternal.Functions.StunFunction = function()
	return (function()
		if not LocalPlayer.Character then
			return
		end

		local R = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		if not R then
			return
		end

		local y = Options.AutoStunRange and Options.AutoStunRange.Value or 50

		y = tonumber(y)

		local m = voidwareInternal.Functions.FetchSearchedMonsters()

		for l, l in pairs(m) do
			if not l.PrimaryPart then
				continue
			end

			local m = l.PrimaryPart and l:GetPrimaryPartCFrame().p

			if m and (R.Position - m).Magnitude <= y then
				voidwareInternal.Functions.StunEntity(l)
			end
		end
	end)()
end
createChildrenMonitor = function(p118, p119, p120)
	game:GetService("RunService")
	;(function()
		local R = p118:GetChildren()

		for m, s in pairs(R) do
			game:GetService("RunService").Heartbeat:Wait()

			if shared.VoidwareLoadingDebug then
				print(tostring(m) .. "/" .. tostring(#R) .. " | " .. tostring(s))
			end

			if table.find(p119, s) then
				continue
			end

			if tostring(s) == "Snare Trap" then
				pcall(function()
				end)
			end

			if p120 then
				pcall(p120, s)
			end

			if voidwareInternal[tostring(s)] and not table.find(voidwareInternal[tostring(s)], s) and s.ClassName == "Model" then
				table.insert(voidwareInternal[tostring(s)], s)
			end

			p119[#p119 + 1] = s
		end
	end)()

	local connection = p118.ChildAdded:Connect(function(R)
		p119[#p119 + 1] = R

		if p120 then
			pcall(p120, R)
		end

		if tostring(R) == "Snare Trap" then
			pcall(function()
			end)
		end

		if voidwareInternal[tostring(R)] and not table.find(voidwareInternal[tostring(R)], R) and R.ClassName == "Model" then
			table.insert(voidwareInternal[tostring(R)], R)
		end
	end)

	table.insert(voidwareInternal.Connections, connection)

	local connection2 = p118.ChildRemoved:Connect(function(R)
		local k = table.find(p119, R)

		if k then
			table.remove(p119, k)
		end

		if p120 then
			pcall(p120, R)
		end
	end)

	table.insert(voidwareInternal.Connections, connection2)

	return {
		added = connection,
		removed = connection2
	}
end

do
	local t24 = {
		AUTOMATICALLY_BRING_LOGS_TO_FIRE = false
	}

	voidwareInternal.Landmarks = v119("Landmarks")
	voidwareInternal.Items = v119("Items")

	for _, v in pairs({
		t14,
		t15,
		t16,
		t17,
		t18,
		t20,
		t21
	}) do
		for _, v3 in pairs(v) do
			if not voidwareInternal[v3] then
				voidwareInternal[v3] = {}
			end
		end
	end

	voidwareInternal.Sapling = {}
	voidwareInternal.Craters = {}
	task.spawn(function()
		task.spawn(createChildrenMonitor, workspace:WaitForChild("Map"):WaitForChild("Landmarks"), voidwareInternal.Landmarks, function(R)
			if R.ClassName ~= "Model" then
				return
			end

			local k = voidwareInternal[tostring(R)]

			if k and not table.find(k, R) then
				table.insert(k, R)

				if tostring(R) == "Snare Trap" then
					pcall(function()
					end)
				end

				if tostring(R) == "Log" and t24.AUTOMATICALLY_BRING_LOGS_TO_FIRE then
					local y = R

					if y and y.Parent and y:IsDescendantOf(workspace) and y.PrimaryPart then
						local k = voidwareInternal.Functions.RequestDrag(y)

						if not k then
							return
						end

						y:PivotTo(workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame())
						y.PrimaryPart.Anchored = true
						task.delay(0.1, function()
							if y and y.Parent then
								y.PrimaryPart.Anchored = false
							end
						end)
						voidwareInternal.Functions.StopDrag(y)
					end
				end
			else
				if string.find(string.lower(tostring(R)), "crater") then
					if R.ClassName == "Model" and R.PrimaryPart ~= nil and R:FindFirstChild("OreNodes") and not table.find(voidwareInternal.Craters, R) then
						table.insert(voidwareInternal.Craters, R)
					end
				end
			end
		end)
		task.spawn(createChildrenMonitor, workspace:WaitForChild("Items"), voidwareInternal.Items, function(R)
			if R.ClassName ~= "Model" then
				return
			end

			local k = voidwareInternal[tostring(R)]

			if k and not table.find(k, R) then
				table.insert(k, R)

				if tostring(R) == "Snare Trap" then
					pcall(function()
					end)
				end

				if tostring(R) == "Log" and t24.AUTOMATICALLY_BRING_LOGS_TO_FIRE then
					local y = R

					if y and y.Parent and y:IsDescendantOf(workspace) and y.PrimaryPart then
						local R = voidwareInternal.Functions.RequestDrag(y)

						if not R then
							return
						end

						y:PivotTo(workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame())
						y.PrimaryPart.Anchored = true
						task.delay(0.1, function()
							if y and y.Parent then
								y.PrimaryPart.Anchored = false
							end
						end)
						voidwareInternal.Functions.StopDrag(y)
					end
				end
			end
		end)
		voidwareInternal.SmallTrees = {}
		voidwareInternal.SnowyTrees = {}
		voidwareInternal.LightTrees = {}
		voidwareInternal.BigTrees = {}
		handleTree = function(p121)
			if p121.ClassName == "Model" and p121.PrimaryPart ~= nil then
				if string.find(string.lower(tostring(p121)), "treebig") and not table.find(voidwareInternal.BigTrees, p121) then
					table.insert(voidwareInternal.BigTrees, p121)
				elseif p121.Name ~= "Small Tree" or table.find(voidwareInternal.SmallTrees, p121) then
					if not (p121.Name ~= "Snowy Small Tree" and p121.Name ~= "Northern Pine" or table.find(voidwareInternal.SnowyTrees, p121)) then
						table.insert(voidwareInternal.SnowyTrees, p121)

						if p121:GetAttribute("HasLights") then
							table.insert(voidwareInternal.LightTrees, p121)
						end
					end
				else
					table.insert(voidwareInternal.SmallTrees, p121)
				end
			end
		end

		local Foliage = workspace:WaitForChild("Map"):WaitForChild("Foliage")

		lib:GiveSignal(Foliage.ChildAdded:Connect(handleTree))

		for _, child in pairs(Foliage:GetChildren()) do
			handleTree(child)
		end

		lib:GiveSignal(Foliage.ChildRemoved:Connect(function(child)
			if child.ClassName == "Model" then
				if string.find(string.lower(tostring(child)), "treebig") and table.find(voidwareInternal.BigTrees, child) then
					table.remove(voidwareInternal.BigTrees, table.find(voidwareInternal.BigTrees, child))
				elseif child.Name == "Small Tree" and table.find(voidwareInternal.SmallTrees, child) then
					table.remove(voidwareInternal.SmallTrees, table.find(voidwareInternal.SmallTrees, child))
				elseif child.Name == "Snowy Small Tree" and table.find(voidwareInternal.SnowyTrees, child) then
					table.remove(voidwareInternal.SnowyTrees, table.find(voidwareInternal.SnowyTrees, child))
				end
			end
		end))
	end)
	voidwareInternal.Store = {
		Wood = 0,
		Gems = 0,
		Candy = 0,
		Scraps = 0
	}
	voidwareInternal.StoreChanged = {
		__conns = {},
		Connect = function(p122, p123, p124)
			if not p122.__conns[p123] then
				p122.__conns[p123] = {}
			end

			assert(p124 ~= nil and type(p124) == "function", "req not met")
			table.insert(p122.__conns[p123], p124)
		end,
		Fire = function(p125, p126, p127)
			if not p125.__conns[p126] then
				return
			end

			for _, v in p125.__conns[p126], nil, nil do
				pcall(v, p127)
			end
		end
	}
	hookItemCount = function(p128, p129)
		voidwareInternal.Store[p129] = voidwareInternal.Store[p129] or 0
		voidwareInternal.Store[p129] = p128.Text ~= nil and tonumber(p128.Text) ~= nil and tonumber(p128.Text) or 0
		lib:GiveSignal(p128:GetPropertyChangedSignal("Text"):Connect(function()
			local Store = voidwareInternal.Store
			local v192 = p129
			local v193 = p128.Text ~= nil and tonumber(p128.Text) ~= nil

			Store[v192] = v193 and tonumber(p128.Text) or 0
			voidwareInternal.StoreChanged:Fire(p129, voidwareInternal.Store[p129])
			print("change", voidwareInternal.Store[p129], p129)
		end))
		print(voidwareInternal.Store[p129], p129)
	end
	handlePcall = function(p130, p131, p132)
		local v194 = p132 or ""

		if not p130 then
			warn(debug.traceback("[" .. tostring(v194) .. "] Pcall Error: " .. tostring(p131)))
		end
	end
	task.spawn(function()
		handlePcall(pcall(function()
			local Materials = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CraftingTable"):WaitForChild("Materials")

			handlePcall(pcall(hookItemCount, Materials:WaitForChild("GemAmount"), "Gems"), "GemItemCountHook")
			handlePcall(pcall(hookItemCount, Materials:WaitForChild("WoodAmount"), "Wood"), "WoodItemCountHook")
			handlePcall(pcall(hookItemCount, Materials:WaitForChild("ScrapAmount"), "Scraps"), "ScrapsItemCountHook")
		end), "CoreItemCountHook")
	end)
end

task.spawn(function()
	handlePcall(pcall(hookItemCount, LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CandyCount"):WaitForChild("Count"), "Candy"), "CandyCountHook")
end)
voidwareInternal.Functions.Alert = function(p133, p134)
	local v196 = lib
	local Notify = lib.Notify
	local v198 = p133
	local v199 = p134

	Notify(v196, v198, v199 or 5)

	local Sound = Instance.new("Sound", workspace)

	Sound.SoundId = "rbxassetid://4590662766"
	Sound.Volume = 2
	Sound.PlayOnRemove = true
	Sound:Destroy()
end
voidwareInternal.Functions.Alert2 = function(p135, p136, p137)
	if changedFrom ~= "Wind" and changedFrom ~= "WindUI" then
		return voidwareInternal.Functions.Alert(p136, p137)
	end

	lib:Notify(p135, p136, p137 or 5, true)

	local Sound = Instance.new("Sound", workspace)

	Sound.SoundId = "rbxassetid://4590662766"
	Sound.Volume = 2
	Sound.PlayOnRemove = true
	Sound:Destroy()
end
voidwareInternal.Functions.Warn = function(p138)
	warn("WARN - voidware:", p138)
end

do
	local t25 = {
		["Water Hole1"] = "Water Hole"
	}

	voidwareInternal.Functions.ESP = function(p139)
		if not p139.Object then
			return voidwareInternal.Functions.Warn("ESP Object is nil")
		end

		local t26 = {
			Object = p139.Object,
			Text = p139.Text or "No Text",
			TextParent = p139.TextParent
		}

		t26.Color = p139.Color or Color3.new()
		t26.Offset = p139.Offset or Vector3.zero
		t26.IsEntity = p139.IsEntity or false
		t26.Type = p139.Type or "None"
		t26.Highlights = {}
		t26.Humanoid = nil
		t26.RSConnection = nil
		t26.Connections = {}
		t26.Text = t25[t26.Text] or t26.Text

		local v204 = #voidwareInternal.ESPTable[t26.Type] + 1

		if t26.IsEntity and t26.Object.PrimaryPart.Transparency == 1 then
			t26.Object:SetAttribute("Transparency", t26.Object.PrimaryPart.Transparency)
			t26.Humanoid = Instance.new("Humanoid", t26.Object)
			t26.Object.PrimaryPart.Transparency = 0.99
		end

		local Highlight = Instance.new("Highlight")

		Highlight.Adornee = t26.Object
		Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		Highlight.FillColor = t26.Color
		Highlight.FillTransparency = Options.ESPFillTransparency.Value
		Highlight.OutlineColor = t26.Color
		Highlight.OutlineTransparency = Options.ESPOutlineTransparency.Value
		Highlight.Enabled = Toggles.ESPHighlight.Value
		Highlight.Parent = t26.Object
		table.insert(t26.Highlights, Highlight)

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Adornee = t26.TextParent or t26.Object
		BillboardGui.AlwaysOnTop = true
		BillboardGui.ClipsDescendants = false
		BillboardGui.Size = UDim2.new(0, 1, 0, 1)
		BillboardGui.StudsOffset = t26.Offset
		BillboardGui.Parent = t26.TextParent or t26.Object

		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.Font = Enum.Font.Oswald
		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.Text = t26.Text
		TextLabel.TextColor3 = t26.Color
		TextLabel.TextSize = Options.ESPTextSize.Value
		TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
		TextLabel.TextStrokeTransparency = 0.75
		TextLabel.Parent = BillboardGui
		t26.SetColor = function(p140)
			t26.Color = p140

			for _, highlight in pairs(t26.Highlights) do
				highlight.FillColor = p140
				highlight.OutlineColor = p140
			end

			TextLabel.TextColor3 = p140
		end
		t26.Destroy = function()
			if t26.RSConnection then
				pcall(function()
					t26.RSConnection:Disconnect()
				end)
			end

			if t26.IsEntity and t26.Object then
				if t26.Object.PrimaryPart then
					t26.Object.PrimaryPart.Transparency = t26.Object.PrimaryPart:GetAttribute("Transparency")
				end

				if t26.Humanoid then
					t26.Humanoid:Destroy()
				end
			end

			for _, highlight in pairs(t26.Highlights) do
				highlight:Destroy()
			end

			if BillboardGui then
				BillboardGui:Destroy()
			end

			if voidwareInternal.ESPTable[t26.Type][v204] then
				voidwareInternal.ESPTable[t26.Type][v204] = nil
			end

			for _, connection in pairs(t26.Connections) do
				pcall(function()
					connection:Disconnect()
				end)
			end

			t26.Connections = {}
		end
		t26.RSConnection = RunService.RenderStepped:Connect(function()
			if not t26.Object or not t26.Object:IsDescendantOf(workspace) then
				t26.Destroy()

				return
			end

			for R, R in pairs(t26.Highlights) do
				R.Enabled = Toggles.ESPHighlight.Value
				R.FillTransparency = Options.ESPFillTransparency.Value
				R.OutlineTransparency = Options.ESPOutlineTransparency.Value
			end

			TextLabel.TextSize = Options.ESPTextSize.Value

			if Toggles.ESPDistance.Value then
				TextLabel.Text = string.format("%s\n[%s]", t26.Text, math.floor(voidwareInternal.Functions.DistanceFromCharacter(t26.Object)))
			else
				TextLabel.Text = t26.Text
			end
		end)
		t26.GiveSignal = function(p141)
			table.insert(t26.Connections, p141)
		end
		voidwareInternal.ESPTable[t26.Type][v204] = t26

		return t26
	end
end

do
	voidwareInternal.Functions.PlayerESP = function(p142)
		if p142.Character then
			if p142.Character.PrimaryPart then
				if p142.Character:FindFirstChild("Humanoid") and p142.Character.Humanoid.Health > 0 then
					local v216 = voidwareInternal.Functions.ESP({
						Type = "Player",
						Object = p142.Character,
						Text = string.format("%s [%s]", p142.DisplayName, math.floor(p142.Character.Humanoid.Health)),
						TextParent = p142.Character.PrimaryPart,
						Color = Options.PlayerEspColor.Value
					})

					v216.GiveSignal(p142.Character.Humanoid.HealthChanged:Connect(function(health)
						if health > 0 then
							v216.Text = string.format("%s [%s]", p142.DisplayName, math.floor(health))
						else
							v216.Destroy()
						end
					end))

					return
				end
			end
		end
	end
end

voidwareInternal.Functions.SafeRequire = function(p143)
	if voidwareInternal.Temp[tostring(p143)] then
		return voidwareInternal.Temp[tostring(p143)]
	end

	local ok, result = pcall(function()
		return require(p143)
	end)

	if ok then
		voidwareInternal.Temp[tostring(p143)] = result
	else
		warn("[SafeRequire]: Failure loading " .. tostring(p143) .. " (" .. tostring(result) .. ")")
	end

	local v219 = ok and result

	return v219
end

local v220 = voidwareInternal.Functions.SafeRequire(LocalPlayer:WaitForChild("PlayerScripts", 10) and LocalPlayer:WaitForChild("PlayerScripts", 10):WaitForChild("Client", 10))
local t27

do
	local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents", 15)
	local obj2 = setmetatable({}, {
		__index = function(p144, p145)
			if not RemoteEvents then
				return
			end

			local v224 = RemoteEvents:FindFirstChild(p145)

			if not v224 then
				return v224
			end

			rawset(p144, p145, v224)

			return rawget(p144, p145)
		end
	})

	t27 = {
		CheckCollectCurrency = function(p146)
			p146:GetAttribute("QueuedToTake")

			if p146:HasTag("Coins") then
				obj2.RequestCollectCoints:InvokeServer(p146)

				return true
			end

			if p146:HasTag("Flower") then
				obj2.RequestPickFlower:InvokeServer(p146)

				return "flower"
			end

			if not p146:GetAttribute("Diamonds") then
				return
			end

			obj2.RequestTakeDiamonds:FireServer(p146)

			return true
		end
	}

	if not v220 then
		warn("GameClient failed to init")

		local function v225(p147, p148)
			return table.find(p147, p148) and true or false
		end
		local function v226(p149, p150)
			for i = 1, #p149 do
				if p149[i] ~= p150 then
					continue
				end

				table.remove(p149, i)

				return
			end
		end

		local t28 = {}
		local t29 = {
			GetAnimationLength = function(p151)
				local AnimationId = p151.AnimationId

				if t28[AnimationId] then
					return t28[AnimationId]
				end

				local keyframeSequenceAsync = game:GetService("KeyframeSequenceProvider"):GetKeyframeSequenceAsync(AnimationId)
				local keyframes = keyframeSequenceAsync:GetKeyframes()
				local n1 = 0

				for i = 1, #keyframes do
					local Time = keyframes[i].Time

					if n1 < Time then
						n1 = Time
					end
				end

				keyframeSequenceAsync:Destroy()
				t28[AnimationId] = n1

				return n1
			end
		}
		local FlowerAmount = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface").FlowerAmount
		local CoinAmount = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface").CoinAmount
		local Animation = Instance.new("Animation")

		Animation.AnimationId = "rbxassetid://105026852273857"

		local u239 = t29.GetAnimationLength(Animation) / 2

		v_u_11 = Instance.new("Animation")
		v_u_11.AnimationId = "rbxassetid://83991600543889"

		local n2 = 0
		local n3 = 0

		UpdateFlowers = function(p152, p153)
			if p153 then
				FlowerAmount.FlowerLabel.Size = UDim2.new(0.524, 0, 1.358, 0)
				TweenService:Create(FlowerAmount.FlowerLabel, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
					Size = UDim2.new(0.385, 0, 1, 0)
				}):Play()
			end

			n2 += 1

			local v242 = n2

			FlowerAmount:WaitForChild("TextLabel").Text = p152
			FlowerAmount.Visible = true
			v220.Interface.Flower.FlowerAmount.Text = p152

			if p152 <= 0 then
				FlowerAmount.Visible = false
			end

			task.spawn(function()
				wait(10)

				if n2 == v242 then
					FlowerAmount.Visible = false
					FlowerAmount.TextLabel.Text = v_u_4:GetAttribute("Coins") or 0
				end
			end)
		end
		UpdateCoins = function(p154, p155)
			if p155 then
				CoinAmount.CoinLabel.Size = UDim2.new(0.524, 0, 1.358, 0)
				TweenService:Create(CoinAmount.CoinLabel, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
					Size = UDim2.new(0.385, 0, 1, 0)
				}):Play()
			end

			n3 += 1

			local v243 = n3

			CoinAmount.TextLabel.Text = p154
			CoinAmount.Visible = true

			if p154 <= 0 then
				CoinAmount.Visible = false
			end

			task.spawn(function()
				wait(10)

				if n3 == v243 then
					CoinAmount.Visible = false
				end
			end)
		end
		v220 = {
			Events = obj2,
			Sound = {
				Play = function()
				end
			},
			FlowerAndCoinsClient = {
				FlowerAmount = tonumber(FlowerAmount.TextLabel.Text),
				CoinAmount = tonumber(CoinAmount.TextLabel.Text),
				PullFlower = function(p156)
					local FlowerAndCoinsClient = v220.FlowerAndCoinsClient

					task.spawn(function()
						if p156 then
							local clone = p156:Clone()

							clone:RemoveTag("Interaction")
							clone.Parent = p156.Parent

							if clone then
								if clone.Parent and clone:FindFirstChild("AnimationController") then
									clone.AnimationController.Animator:LoadAnimation(Animation):Play(0.1, 1, 2)
									wait(u239)
									v220.Sound.Play("FlowerPick", {
										Duplicate = true
									})
									FlowerAndCoinsClient.FlowerAmount += 1
									UpdateFlowers(FlowerAndCoinsClient.FlowerAmount, true)
									clone:Destroy()
								end
							end
						end
					end)
				end,
				PickupCoins = function(p157)
					local FlowerAndCoinsClient = v220.FlowerAndCoinsClient

					task.spawn(function()
						if p157 then
							local attribute = p157:GetAttribute("CoinAmount")
							local clone = p157:Clone()

							clone:RemoveTag("Interaction")
							pcall(function()
								clone.PrimaryPart = clone.HumanoidRootPart
							end)
							clone:RemoveTag("Coins")
							clone.PrimaryPart.Anchored = true
							clone.Parent = p157.Parent

							if p157 then
								p157:Destroy()
							end

							if clone and clone.Parent and clone:FindFirstChild("AnimationController") then
								clone.AnimationController.Animator:LoadAnimation(v_u_11):Play(0.1, 1, 2)
								task.spawn(function()
									local mossyCoin3 = clone["Mossy Coin3"]

									wait()

									for _, child in pairs(mossyCoin3:GetChildren()) do
										if child:IsA("BasePart") then
											TweenService:Create(child, TweenInfo.new(0.13, Enum.EasingStyle.Linear), {
												Transparency = 1
											}):Play()
										end
									end
								end)
								task.spawn(function()
									local mossyCoin4 = clone["Mossy Coin4"]

									wait(0.05)

									for _, child in pairs(mossyCoin4:GetChildren()) do
										if child:IsA("BasePart") then
											TweenService:Create(child, TweenInfo.new(0.16, Enum.EasingStyle.Linear), {
												Transparency = 1
											}):Play()
										end
									end
								end)
								task.spawn(function()
									local mossyCoin5 = clone["Mossy Coin5"]

									wait(0.1)

									for _, child in pairs(mossyCoin5:GetChildren()) do
										if child:IsA("BasePart") then
											TweenService:Create(child, TweenInfo.new(0.21, Enum.EasingStyle.Linear), {
												Transparency = 1
											}):Play()
										end
									end
								end)
								task.spawn(function()
									local mossyCoin2 = clone["Mossy Coin2"]

									wait(0.2)

									for _, child in pairs(mossyCoin2:GetChildren()) do
										if child:IsA("BasePart") then
											TweenService:Create(child, TweenInfo.new(0.17, Enum.EasingStyle.Linear), {
												Transparency = 1
											}):Play()
										end
									end
								end)
								task.spawn(function()
									local mossyCoin = clone["Mossy Coin"]

									wait(0.3)

									for _, child in pairs(mossyCoin:GetChildren()) do
										if child:IsA("BasePart") then
											TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
												Transparency = 1
											}):Play()
										end
									end
								end)
								v220.Sound.Play("CoinPickup", {
									Duplicate = true
								})
								wait(0.5)
								FlowerAndCoinsClient.CoinAmount += attribute
								UpdateCoins(FlowerAndCoinsClient.CoinAmount, true)
								clone:Destroy()

								local response = v220.Events.RequestCollectCoints:InvokeServer(p157)

								if not response or not response.Success then
									FlowerAndCoinsClient.CoinAmount -= attribute
								end
							end
						end
					end)
				end
			},
			InteractionHandler = {
				CheckCollectCurrency = function(p158)
					p158:GetAttribute("QueuedToTake")

					if p158:HasTag("Coins") then
						task.spawn(function()
							obj2.RequestCollectCoints:InvokeServer(p158)
						end)

						return true
					end

					if p158:HasTag("Flower") then
						obj2.RequestPickFlower:InvokeServer(p158)

						return "flower"
					end

					if not p158:GetAttribute("Diamonds") then
						return
					end

					obj2.RequestTakeDiamonds:FireServer(p158)

					return true
				end,
				PlayerHandler = setmetatable({}, {
					__index = function(p159, p160)
						if p160 == "Alive" then
							return LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") and LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Health > 0
						end
					end
				}),
				PopUpUI = {
					AddPopUp = function(p161, p162, p163, p164)
						local Background

						task.spawn(function()
							Background = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("NotificationsMenu").NotificationsMenu.NotificationsMenu.Background
						end)
						task.spawn(function()
							p164 = p164 or {}

							if p162 == "note" then
								if v225(v_u_12, p161) then
									return
								end

								table.insert(v_u_12, p161)
								task.spawn(function()
									wait(20)
									v226(v_u_12, p161)
								end)

								local clone = Background.NoteTemplate:Clone()

								v_u_11 += 1
								clone.Name = "MessageToDestroy"
								clone.LayoutOrder = v_u_11
								clone.TextLabel.Text = p161
								clone.TextLabel.MaxVisibleGraphemes = 0
								clone.ImageLabel.ImageTransparency = 1
								clone.ImageLabel.MouseButton1Down:Connect(function()
									if clone then
										clone:Destroy()
									end
								end)
								clone.Visible = true
								clone.Parent = Background
								TweenService:Create(clone.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
									ImageTransparency = 0.3
								}):Play()
								task.spawn(function()
									wait(0.3)

									if clone then
										local v267 = #clone.TextLabel.Text
										local clone2 = FlowerAmount.Core.Sounds.Typewriter:Clone()

										clone2.Parent = FlowerAmount.Core.Sounds

										for i = 1, v267 do
											if clone and clone.Parent then
												clone.TextLabel.MaxVisibleGraphemes = i
												clone2:Resume()

												local v270 = string.sub(clone.TextLabel.Text, i, i)

												if v270 == "." then
													clone2:Pause()
													task.wait(1)
												elseif v270 == "," then
													clone2:Pause()
													task.wait(0.5)
												else
													task.wait(0.03)
												end
											end
										end

										clone2:Pause()
										wait(p163 or 8.5)

										if clone and clone.Parent then
											clone:Destroy()
										end

										if clone2 then
											clone2:Destroy()
										end
									end
								end)
							else
								local clone = Background.Template:Clone()

								clone.Name = "MessageToDestroy"

								if p162 and p162 == "warning" then
									v220.Sound.Play("Error")
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 12, 0)
								elseif p162 and p162 == "night" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(72, 48, 120)
								elseif p162 and p162 == "yellow" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 217, 0)
								elseif p162 and p162 == "green" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
								elseif p162 and p162 == "diamond" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
								elseif p162 and p162 == "alien" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
								elseif p162 and p162 == "blue" then
									v220.Sound.Play("Error")
									clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
								elseif p162 and p162 == "orange" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
								end

								clone.TextLabel.Text = p161
								clone.Visible = true
								clone.Parent = Background
								wait(p163 or 6.5)

								if clone then
									clone:Destroy()
								end
							end
						end)
					end
				},
				AttemptPlantSeeds = function(p165)
					v220.Events.RequestPlantSeeds:InvokeServer(p165)
				end,
				CameraCutscenesClient = {
					OpenSeedBox = function(p166)
						local t30 = {
							Berries = {
								image = "rbxassetid://127897066286794",
								seedColour = Color3.fromRGB(255, 102, 204)
							},
							Chillis = {
								image = "rbxassetid://98791318764973",
								seedColour = Color3.fromRGB(255, 0, 0)
							},
							Fireflies = {
								image = "rbxassetid://132715578501814",
								seedColour = Color3.fromRGB(255, 245, 112),
								seedMaterial = Enum.Material.Neon
							},
							Flowers = {
								image = "rbxassetid://98690991388845",
								seedColour = Color3.fromRGB(255, 102, 204)
							}
						}

						task.spawn(function()
							local clone = ReplicatedStorage.Assets.Seeds.SeedBox:Clone()

							if t30[p166] then
								clone.Back.Decal.Texture = t30[p166].image
								clone.Body.Decal.Texture = t30[p166].image

								for i = 1, 5 do
									clone:FindFirstChild("Seed" .. i).Color = t30[p166].seedColour

									if t30[p166].seedMaterial then
										clone:FindFirstChild("Seed" .. i).Material = t30[p166].seedMaterial
									end
								end
							end

							t29.GetAnimationLength(clone.Animation)
							clone.Parent = workspace
							u239 += 1

							local v275 = u239
							local connection
							local u277
							local v278 = clone.AnimationController.Animator:LoadAnimation(clone.Animation)

							task.spawn(function()
								wait(1.4)
								v220.Sound.Play("SeedBox", {
									Duplicate = true
								})
							end)
							task.spawn(function()
								connection = RunService.Heartbeat:Connect(function()
									if u239 ~= v275 then
										if clone then
											clone:Destroy()
										else
											connection:Disconnect()
										end

										return
									end

									clone:PivotTo(workspace.CurrentCamera.CFrame * CFrame.new(0.00186538696, 0.00748920441, -0.145399094, -1, -0, -0, 0, 1, 0, -0, -0, -1))
								end)
								u277 = workspace.CurrentCamera.Changed:connect(function()
									if clone then
										clone:PivotTo(workspace.CurrentCamera.CFrame * CFrame.new(0.00186538696, 0.00748920441, -0.145399094, -1, -0, -0, 0, 1, 0, -0, -0, -1))
									end
								end)
							end)
							v278:Play()
							task.spawn(function()
								wait(2.65)

								if clone and clone:FindFirstChild("Top") then
									clone.Top.Transparency = 1
								end

								wait(3)

								if u239 == v275 then
									workspace.CurrentCamera.CameraType = v_u_11
								end

								if u239 == v275 then
									u239 += 1
								end

								if clone then
									clone:Destroy()
								end

								u277:Disconnect()
							end)
						end)
					end
				}
			}
		}
	end
end

voidwareInternal.HooksData = {}
voidwareInternal.HooksData.CoreIndexHook = function()
	return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
end
voidwareInternal.HooksData.CoreNewIndexHook = function()
	return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
end
voidwareInternal.HooksData.CoreNamecallHook = function()
	if not (getnamecallmethod and getnamecallmethod()) then
	end

	return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
end
voidwareInternal.Functions.InitHooks = function()
end

do
	voidwareInternal.Functions.GetAmountOfItemsInBag = function()
		return LocalPlayer:FindFirstChild("ItemBag") and #LocalPlayer.ItemBag:GetChildren() or 0
	end
end

do
	local function getCurrentSackCapacity()
		local v280 = voidwareInternal.Functions.GetSack()

		if v280 then
			return v280:GetAttribute("Capacity")
		end

		return 0
	end

	voidwareInternal.Functions.GetCurrentSackCapacity = getCurrentSackCapacity
end

voidwareInternal.Functions.OpenChest = function(p167, p168)
	local t31 = { p167 }

	if p168 then
		voidwareInternal.Functions.Alert("Opened " .. tostring(p167), 1)
	end

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestOpenItemChest"):FireServer(unpack(t31))
end
voidwareInternal.Functions.IsChestOpened = function(p169)
	for k in p169:GetAttributes(), nil, nil do
		if string.find(tostring(k), "Opened") then
			return true
		end
	end

	return false
end
voidwareInternal.Functions.IsSackFull = function()
	return voidwareInternal.Functions.GetAmountOfItemsInBag() >= voidwareInternal.Functions.GetCurrentSackCapacity()
end
voidwareInternal.Functions.SearchClosestItem = function(p170, p171, p172, p173)
	local v283 = p173 or 5

	if not p170 or not p170.Position then
		return nil
	end

	local Position = p170.Position
	local t32 = {
		Vector3.new(1, 0, 0),
		Vector3.new(-1, 0, 0),
		Vector3.new(0, 0, 1),
		Vector3.new(0, 0, -1),
		Vector3.new(1, 0, 1).Unit,
		Vector3.new(-1, 0, 1).Unit,
		Vector3.new(1, 0, -1).Unit,
		Vector3.new(-1, 0, -1).Unit,
		Vector3.new(0, 1, 0),
		Vector3.new(0, -1, 0)
	}
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
	raycastParams.FilterDescendantsInstances = { p170.Parent }

	local n4 = 0

	while n4 <= p172 do
		for _, v in ipairs(t32) do
			local hit = workspace:Raycast(Position, v * v283, raycastParams)

			if not hit or not hit.Instance then
				continue
			end

			local v291 = p171(hit.Instance)

			if v291 then
				return v291
			end
		end

		n4 += v283
		Position += Vector3.new(0, 0, 0)
	end

	return nil
end

do
	voidwareInternal.Functions.VerifyAsInteraction = function(p174, p175)
		if type(p175) ~= "table" then
			return tostring(p174:GetAttribute("Interaction")) == p175
		end

		for _, v in p175, nil, nil do
			if tostring(p174:GetAttribute("Interaction")) == v then
				return true
			end
		end
	end
end

voidwareInternal.Functions.GetDropsFromChest = function(p176)
	local t33 = {}
	local v295 = voidwareInternal.Functions.GetCurrentSackCapacity()
	local ItemDrop = p176 ~= nil and p176:IsA("Model") and p176:FindFirstChild("ItemDrop")

	if not ItemDrop then
		return t33
	end

	for i = 1, 20 do
		local v298 = voidwareInternal.Functions.SearchClosestItem(ItemDrop, function(p177)
			local Parent

			if voidwareInternal.Functions.VerifyAsInteraction(p177, {
				"Item",
				"Tool"
			}) then
				Parent = p177
			elseif voidwareInternal.Functions.VerifyAsInteraction(p177.Parent, {
					"Item",
					"Tool"
				}) then
				Parent = p177.Parent
			elseif voidwareInternal.Functions.VerifyAsInteraction(p177.Parent.Parent, {
					"Item",
					"Tool"
				}) then
				Parent = p177.Parent.Parent
			end

			if Parent ~= nil and tostring(Parent:GetAttribute("Interaction")) == "Tool" then
				voidwareInternal.Functions.PickupStoreItem(Parent)
				Parent = nil
			end

			return Parent
		end, 35, 5)

		if not v298 then
			continue
		elseif not table.find(t33, v298) and v295 > #t33 then
			table.insert(t33, v298)
			task.wait()

			continue
		end

		break
	end

	return t33
end
voidwareInternal.Functions.DropSackItem = function(p178)
	local v300 = voidwareInternal.Functions.GetSack()

	if not v300 then
		return
	end

	local v301 = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(1, 0, -3)

	p178:SetAttribute("LastOwner", LocalPlayer.UserId)
	p178:SetAttribute("LastDropTime", time())
	p178:PivotTo(v301)
	p178.Parent = workspace.Items

	local t34 = {
		v300,
		p178,
		voidwareInternal.Functions.GetAmountOfItemsInBag() <= 1
	}

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBagDropItem"):FireServer(unpack(t34))
end
voidwareInternal.Functions.DropAllSackItems = function()
	local ItemBag = LocalPlayer:WaitForChild("ItemBag")

	for _, v in ItemBag:GetChildren() do
		voidwareInternal.Functions.DropSackItem(v)
	end
end
voidwareInternal.Functions.LootChest = function(p179, p180)
	if p179 ~= nil and p179:IsA("Model") then
		if p179.PrimaryPart ~= nil then
			local Sack, v307 = voidwareInternal.Functions.GetEquippedTool("Sack")

			if v307 ~= "Sack" then
				voidwareInternal.Functions.Alert("Please equip your sack before looting this chest")

				return
			end

			voidwareInternal.Functions.ToggleNoclip(false)
			LocalPlayer.Character:PivotTo(p179:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			if not voidwareInternal.Functions.IsChestOpened(p179) then
				voidwareInternal.Functions.OpenChest(p179)
			end

			local v308 = voidwareInternal.Functions.GetDropsFromChest(p179)

			if #v308 > 0 then
				for _, v in v308, nil, nil do
					if not voidwareInternal.Functions.IsSackFull() then
						voidwareInternal.Functions.SackItem(v, Sack)

						continue
					end

					break
				end
			end

			voidwareInternal.Functions.ToggleNoclip(false)
			LocalPlayer.Character:PivotTo(p180)
			voidwareInternal.Functions.DropAllSackItems()

			return
		end
	end
end
shared.LootChestFunction = voidwareInternal.Functions.LootChest

do
	voidwareInternal.Functions.OnLoad = function()
		task.spawn(function()
			pcall(function()
				getItemBagAmount = function()
					return voidwareInternal.Functions.GetAmountOfItemsInBag()
				end
				updateBagLabel = function()
					local ToolHandle = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("ToolHandle")

					if ToolHandle then
						task.spawn(function()
							local Sack = ToolHandle:FindFirstChild("Sack")

							if Sack then
								Sack:WaitForChild("BagAmount", 10):WaitForChild("TextLabel", 10).Text = tostring(getItemBagAmount()) .. "/" .. tostring(ToolHandle:GetAttribute("Capacity"))
							end
						end)
					end
				end
				lib:GiveSignal(LocalPlayer:WaitForChild("ItemBag").ChildAdded:Connect(updateBagLabel))
				lib:GiveSignal(LocalPlayer:WaitForChild("ItemBag").ChildRemoved:Connect(updateBagLabel))
			end)
		end)
	end
end

voidwareInternal.Functions.GetRootPart = function()
	if LocalPlayer.Character then
		return (LocalPlayer.Character:WaitForChild("HumanoidRootPart", 10))
	end
end
voidwareInternal.Functions.GetHumanoid = function()
	if LocalPlayer.Character then
		return (LocalPlayer.Character:WaitForChild("Humanoid", 10))
	end
end
voidwareInternal.Functions.JoinDiscordServer = function()
	getInviteCode = function(p181)
		for i = #p181, 1, -1 do
			if p181:sub(i, i) == "/" then
				return p181:sub(i + 1, #p181)
			end
		end

		return p181
	end
	getInviteData = function(p182)
		local ok, failedToGetInviteData = pcall(function()
			return HttpService:JSONDecode(request({
				Url = "https://ptb.discord.com/api/invites/" .. getInviteCode(p182),
				Method = "GET"
			}).Body)
		end)

		if ok then
			return ok, failedToGetInviteData
		end

		warn("Failed to get invite data:\n" .. failedToGetInviteData)
	end

	local voidware, v317 = getInviteData("https://discord.com/invite/voidware")

	if voidware and v317 then
		request({
			Url = "http://127.0.0.1:6463/rpc?v=1",
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json",
				Origin = "https://discord.com"
			},
			Body = HttpService:JSONEncode({
				cmd = "INVITE_BROWSER",
				args = {
					code = v317.code
				},
				nonce = HttpService:GenerateGUID(false)
			})
		})
	end

	pcall(function()
		setclipboard("discord.gg/voidware")
	end)
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "Voidware Discord - discord.gg/voidware",
		Text = "Copied to clipboard (discord.gg/voidware)",
		Duration = 10
	})
end
voidwareInternal.Functions.DistanceFromCharacter = function(p183)
	if typeof(p183) == "Instance" then
		p183 = p183:GetPivot().Position
	end

	if alive then
		return (rootPart.Position - p183).Magnitude
	end

	return (CurrentCamera.CFrame.Position - p183).Magnitude
end

do
	voidwareInternal.Functions.FixCamera = function()
		local Camera

		if workspace.CurrentCamera then
			pcall(function()
				workspace.CurrentCamera:Destroy()
			end)
			Camera = Instance.new("Camera")
			Camera.Parent = workspace
			workspace.CurrentCamera = Camera
			Camera.CameraType = Enum.CameraType.Custom
		else
			Camera = Instance.new("Camera")
			Camera.Parent = workspace
			workspace.CurrentCamera = Camera
			Camera.CameraType = Enum.CameraType.Custom
		end

		Camera.CameraSubject = LocalPlayer.Character.Humanoid
	end
end

voidwareInternal.Functions.SetupOtherPlayerConnection = function(p184)
	if p184.Character and Toggles.PlayerESP.Value then
		voidwareInternal.Functions.PlayerESP(p184)
	end

	lib:GiveSignal(p184.CharacterAdded:Connect(function()
		task.delay(0.1, function()
			if Toggles.PlayerESP.Value then
				voidwareInternal.Functions.PlayerESP(p184)
			end
		end)
	end))
end

do
	voidwareInternal.Functions.FailSafeTP = function(p185)
		if not LocalPlayer.Character then
			return
		end

		local Value = Toggles.AntiFlingToggle.Value

		voidwareInternal.Functions.DisableAntiFling()
		LocalPlayer.Character:PivotTo(CFrame.new(p185))

		if Value then
			task.delay(0.5, voidwareInternal.Functions.EnableAntiFling)
		end
	end
end

do
	RevealMap2 = function()
		local t35 = {}

		for i = 0, 69 do
			for i2 = 0, 69 do
				table.insert(t35, {
					CellId = i .. "_" .. i2
				})
			end
		end

		local UpdateMapCells = ReplicatedStorage:FindFirstChild("RemoteEvents") and ReplicatedStorage.RemoteEvents:FindFirstChild("UpdateMapCells")

		if UpdateMapCells and UpdateMapCells:IsA("RemoteEvent") then
			UpdateMapCells:FireServer(t35)
		else
			warn("UpdateMapCells RemoteEvent not found at ReplicatedStorage.RemoteEvents.UpdateMapCells")
		end

		local Landmarks = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Landmarks")

		if Landmarks then
			local Radar = ReplicatedStorage:FindFirstChild("Shops") and ReplicatedStorage.Shops:FindFirstChild("Radar")

			if Radar then
				for k in pairs(Landmarks:GetAttributes()) do
					local v327 = k

					if type(v327) == "string" then
						if v327:sub(1, 7) == "Static_" then
							v327 = v327:sub(8)
						elseif v327:sub(1, 8) == "Dynamic_" then
							v327 = v327:sub(9)
						end

						local v328 = string.gsub(v327, " ", "_")

						if v328 and v328 ~= "" then
							Radar:SetAttribute(v328, true)
						end
					end
				end
			else
				warn("Shops.Radar not found")
			end
		else
			warn("Map.Landmarks not found")
		end
	end
end

voidwareInternal.Functions.RevealMap = function()
	game:GetService("ReplicatedStorage")

	local Client = require(game.Players.LocalPlayer.PlayerScripts.Client)
	local t36 = {}

	for i = 0, 69 do
		for i2 = 0, 69 do
			table.insert(t36, {
				CellId = i .. "_" .. i2
			})
		end
	end

	pcall(RevealMap2)
	Client.Events.UpdateMapCells:Fire(nil, t36)
end

local u333

do
	local function v334(...)
		if shared.EquippedToolDebug then
			warn(...)
		end
	end

	u333 = true
	voidwareInternal.Functions.FetchItemType = function(p186)
		return (p186:GetAttribute("WeaponDamage") ~= nil or p186:GetAttribute("WeaponResourceDamage") ~= nil) and "MeleeWeapon" or p186:GetAttribute("Capacity") and "Sack" or "Unknown"
	end
	voidwareInternal.Functions.ForceEquipTool = function(p187)
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer("FireAllClients", p187)

		return p187
	end
	voidwareInternal.Functions.ForceFindTool = function(p188)
		if shared.VoidDev and shared.ForceFindDebug then
			print("forcefind", p188)
		end

		local v335
		local n5 = 0
		local Inventory = LocalPlayer:WaitForChild("Inventory")
		local exitTo
		local v339

		for _, v in Inventory:GetChildren() do
			if voidwareInternal.Functions.FetchItemType(v) == p188 then
				if p188 ~= "MeleeWeapon" then
					v339 = v
					exitTo = 1

					break
				end

				local attribute = v:GetAttribute("WeaponDamage")
				local v343 = attribute and tonumber(attribute)

				if v343 and n5 < v343 then
					n5 = v343
					v335 = v
				end
			end
		end

		if exitTo == 1 then
			v335 = v339

			if v335 ~= nil then
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer("FireAllClients", v335)

				if shared.VoidDev and shared.ForceFindDebug then
					print("forcefind FOUND", v335, p188)
				end
			end
		elseif v335 ~= nil then
			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer("FireAllClients", v335)

			if shared.VoidDev and shared.ForceFindDebug then
				print("forcefind FOUND", v335, p188)
			end
		end

		return v335, p188
	end
	voidwareInternal.Functions.GetEquippedTool = function(p189)
		if not LocalPlayer.Character then
			return
		end

		if shared.VoidDev and shared.ForceFindDebug then
			print("forcefind", u333)
		end

		local ToolHandle = LocalPlayer.Character:FindFirstChild("ToolHandle")

		if not ToolHandle then
			v334("exit1")

			if not u333 then
				return
			end
		end

		if ToolHandle and ToolHandle.ClassName ~= "Model" then
			v334("exit 2")

			if not u333 then
				return
			end
		end

		local OriginalItem = ToolHandle and ToolHandle:FindFirstChild("OriginalItem")

		if not OriginalItem then
			v334("exit 3")

			if not u333 then
				return
			end
		end

		if OriginalItem and not OriginalItem.Value then
			v334("exit 4")

			if not u333 then
				return
			end
		end

		local Value, v347

		if ToolHandle == nil or OriginalItem == nil then
			if not p189 then
				return
			end

			Value, v347 = voidwareInternal.Functions.ForceFindTool(p189)

			if shared.VoidDev and shared.ForceFindDebug then
				print("forcefind result", Value, v347)
			end
		else
			local v348 = (ToolHandle:GetAttribute("WeaponDamage") ~= nil or ToolHandle:GetAttribute("WeaponResourceDamage") ~= nil) and "MeleeWeapon" or ToolHandle:GetAttribute("Capacity") and "Sack" or "Unknown"

			if p189 == nil or v348 == p189 then
				Value = OriginalItem.Value
				v347 = v348
			else
				Value, v347 = voidwareInternal.Functions.ForceFindTool(p189)
			end
		end

		return Value, v347
	end
end

do
	local n6 = 0
	local t37 = {
		tool = nil,
		toolType = nil
	}

	voidwareInternal.Functions.GetInventoryTool = function()
		local now = tick()

		if now - n6 >= 1 or not t37.tool then
			n6 = now

			local MeleeWeapon, v353 = voidwareInternal.Functions.GetEquippedTool("MeleeWeapon")

			t37.tool = MeleeWeapon
			t37.toolType = v353
		end

		return t37.tool, t37.toolType
	end
end

voidwareInternal.Functions.GetSack = function()
	local Inventory = LocalPlayer:WaitForChild("Inventory")

	for _, child in pairs(Inventory:GetChildren()) do
		if string.find(child.Name, "Sack") then
			return child
		end
	end
end
voidwareInternal.Functions.FindFromInventory = function(p190, p191)
	local v357 = tostring(p190)
	local Inventory = LocalPlayer:WaitForChild("Inventory")

	for _, child in pairs(Inventory:GetChildren()) do
		if p191 and child.Name == v357 then
			return child
		end

		if string.find(child.Name, v357) then
			return child
		end
	end
end
voidwareInternal.Functions.SackItem = function(p192, p193)
	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBagStoreItem"):InvokeServer(unpack({
		p193,
		p192
	}))
end

do
	voidwareInternal.Functions.GetFireStatus = function()
		local MainFire = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire")

		return tonumber(math.floor(MainFire:GetAttribute("FuelRemaining") / MainFire:GetAttribute("FuelTarget") * 100))
	end
end

local Information

do
	local t38 = {
		en = "🇺🇸",
		["en-GB"] = "🇬🇧",
		["en-CA"] = "🇨🇦",
		fr = "🇫🇷",
		["fr-CA"] = "🇨🇦",
		es = "🇪🇸",
		["es-CA"] = "🇪🇸",
		ca = "🇪🇸",
		da = "🇩🇰",
		["es-MX"] = "🇲🇽",
		pt = "🇵🇹",
		["pt-BR"] = "🇧🇷",
		de = "🇩🇪",
		it = "🇮🇹",
		nl = "🇳🇱",
		ru = "🇷🇺",
		uk = "🇺🇦",
		pl = "🇵🇱",
		cs = "🇨🇿",
		sk = "🇸🇰",
		sl = "🇸🇮",
		hr = "🇭🇷",
		sr = "🇷🇸",
		bs = "🇧🇦",
		mk = "🇲🇰",
		bg = "🇧🇬",
		ro = "🇷🇴",
		hu = "🇭🇺",
		tr = "🇹🇷",
		el = "🇬🇷",
		he = "🇮🇱",
		ar = "🇸🇦",
		fa = "🇮🇷",
		ur = "🇵🇰",
		hi = "🇮🇳",
		bn = "🇧🇩",
		ta = "🇮🇳",
		te = "🇮🇳",
		ml = "🇮🇳",
		kn = "🇮🇳",
		pa = "🇮🇳",
		gu = "🇮🇳",
		ne = "🇳🇵",
		si = "🇱🇰",
		th = "🇹🇭",
		lo = "🇱🇦",
		km = "🇰🇭",
		vi = "🇻🇳",
		id = "🇮🇩",
		ms = "🇲🇾",
		fil = "🇵🇭",
		zh = "🇨🇳",
		["zh-CN"] = "🇨🇳",
		["zh-Hans"] = "🇨🇳",
		["zh-TW"] = "🇹🇼",
		["zh-HK"] = "🇭🇰",
		ja = "🇯🇵",
		ko = "🇰🇷",
		mn = "🇲🇳",
		am = "🇪🇹",
		sw = "🇰🇪",
		zu = "🇿🇦",
		xh = "🇿🇦",
		st = "🇿🇦",
		af = "🇿🇦",
		yo = "🇳🇬",
		ig = "🇳🇬",
		ha = "🇳🇬",
		so = "🇸🇴",
		no = "🇳🇴"
	}

	Information = t8.Main:AddRightGroupbox("Information", "info")

	if not (changedFrom ~= "Wind" or u15) then
		Information:AddButton("Join Discord Server", voidwareInternal.Functions.JoinDiscordServer)
	end

	if u15 then
		Information:AddLabel("Welcome to Pedrin Hub!")
	else
		Information:AddLabel("Welcome to Voidware!")
		Information:AddLabel("Make sure to join our discord \n server for updates!")
	end

	if changedFrom ~= "Wind" then
		Information:AddLabel("")
	end

	if changedFrom ~= "Wind" and not u15 then
		Information:AddButton("Join Discord Server", voidwareInternal.Functions.JoinDiscordServer)
	end

	Information:AddButton("Unload", function()
		lib:Unload()
	end)

	local t39 = {}
	local t40 = {}

	pcall(function()
		for k, language in pairs(t6.languages) do
			local v368 = tostring(k)
			local v369 = v368
			local v370 = t38[v368]

			if v370 then
				v369 ..= " " .. tostring(v370)
			end

			if language.EnglishName then
				v369 ..= " (" .. tostring(language.EnglishName) .. ")"
			end

			t40[v369] = v368
			table.insert(t39, v369)
		end
	end)
	Information:AddDivider()
	Information:AddDropdown("LanguageChoice", {
		Text = "Language Choice",
		Values = t39,
		Default = tostring(t6.lang) .. " " .. tostring(t38[tostring(t6.lang)])
	})
	Options.LanguageChoice:OnChanged(function(p194)
		if t40[p194] then
			if shared.TargetLanguage ~= t40[p194] then
				voidwareInternal.Functions.Alert("Restart the script for the language to change", 3)
			end

			shared.TargetLanguage = t40[p194]
			pcall(function()
				if not isfolder("voidware_translations") then
					makefolder("voidware_translations")
				end

				writefile("voidware_translations/lang.txt", tostring(shared.TargetLanguage))
			end)
		end
	end)
	Information:AddDivider()
	Information:AddDropdown("LibraryChoice", {
		Text = "Library Choice",
		Values = t2,
		Default = changedFrom
	})

	local n7 = 0

	Options.LibraryChoice:OnChanged(function(p195)
		if p195 == changedFrom then
			return
		end

		if shared.ChangedFrom == p195 then
			return
		end

		if p195 ~= changedFrom and n7 < 1 then
			n7 += 1
			voidwareInternal.Functions.Alert("Tap again to switch to " .. tostring(p195) .. " library")

			return
		end

		shared.ChangedFrom = changedFrom
		writefile("Voidware_NightsInTheForest_Library_Choice.txt", p195)
		lib:Unload()

		if shared.VoidDev then
			if not isfile("vwdev/NightsInTheForest.lua") then
				loadstring(game:HttpGet("https://files.vapevoidware.xyz/VapeVoidware/VW-Add/main/nightsintheforest.lua", true))()

				return
			end

			loadstring(readfile("vwdev/NightsInTheForest.lua"))()
		else
			loadstring(game:HttpGet("https://files.vapevoidware.xyz/VapeVoidware/VW-Add/main/nightsintheforest.lua", true))()
		end
	end)
end

Options.LibraryChoice:SetValue(changedFrom)
Information:AddDivider()

do
	createExplorationUI = function()
		local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

		pcall(function()
			PlayerGui:FindFirstChild("ExplorationProgressUI"):Destroy()
		end)

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "ExplorationProgressUI"
		ScreenGui.Parent = PlayerGui
		ScreenGui.ResetOnSpawn = false

		local Frame = Instance.new("Frame")

		Frame.Size = UDim2.new(0.25, 0, 0.05, 0)
		Frame.Position = UDim2.new(0.375, 0, 0.9, 0)
		Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		Frame.BackgroundTransparency = 0.3
		Frame.BorderSizePixel = 0
		Frame.AnchorPoint = Vector2.new(0, 0)
		Frame.Parent = ScreenGui
		Frame.AutomaticSize = Enum.AutomaticSize.None
		Frame.Visible = true

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 10)
		UICorner.Parent = Frame

		local Frame2 = Instance.new("Frame")

		Frame2.Size = UDim2.new(0, 0, 1, 0)
		Frame2.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
		Frame2.BorderSizePixel = 0
		Frame2.Parent = Frame

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0, 10)
		UICorner2.Parent = Frame2

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = "Exploration: 0%"
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.TextScaled = true
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.Parent = Frame

		local UIStroke = Instance.new("UIStroke")

		UIStroke.Thickness = 2
		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIStroke.Transparency = 0.7
		UIStroke.Parent = TextLabel

		return TextLabel, ScreenGui, Frame2
	end
end

local handlers

do
	local u381
	local u382
	local u383
	local thread
	local v385 = math.rad(360)
	local HumanoidRootPart
	local vector3

	updateProgressGUI = function(p196)
		local v388 = math.clamp(p196, 0, 100)

		u383:TweenSize(UDim2.new(v388 / 100, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.2, true)
		u381.Text = string.format("Exploration: %d%%", v388)
	end
	smoothMove = function(p197, p198)
		local CFrame_ = HumanoidRootPart.CFrame
		local n8 = 1
		local v391 = p198
		local v392, v393

		if n8 <= v391 then
			v392 = n8

			while true do
				HumanoidRootPart.CFrame = CFrame_:Lerp(p197, v392 / p198)
				game:GetService("RunService").Heartbeat:Wait()
				v393 += nil

				if not (nil <= 0) then
					if v393 <= nil then
						v392 = v393

						continue
					end

					break
				end

				if v393 >= nil then
					v392 = v393

					continue
				end

				break
			end
		end
	end
	CleanExplorationUI = function()
		if thread then
			pcall(function()
				task.cancel(thread)
			end)
			thread = nil
		end

		pcall(function()
			u382:Destroy()
		end)
		u382 = nil
		u381 = nil
		u383 = nil
	end
	handlers = {
		Fire = function()
			return workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame()
		end,
		Workbench = function()
			return workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
		end
	}
	ExploreMap = function()
		CleanExplorationUI()

		local v394, v395, v396 = createExplorationUI()

		u381 = v394
		u382 = v395
		u383 = v396

		local n9 = 50
		local n10 = 0
		local v399 = math.floor(16)
		local n11 = 0

		pcall(function()
			if Options.BringSettingsLocation then
				if Options.BringSettingsLocation.Value ~= "Fire" then
					Options.BringSettingsLocation:SetValue("Fire")
				end
			end

			if Toggles.NoBringLimit and not Toggles.NoBringLimit.Value then
				Toggles.NoBringLimit:SetValue(true)
			end

			if Toggles.AutoCampfireToggle and not Toggles.AutoCampfireToggle.Value then
				Toggles.AutoCampfireToggle:SetValue(true)
			end
		end)
		thread = task.spawn(function()
			while n9 <= 800 do
				HumanoidRootPart = LocalPlayer.Character:WaitForChild("HumanoidRootPart")

				if not HumanoidRootPart then
					break
				end

				vector3 = Vector3.new(0, HumanoidRootPart.Position.Y + 45, 0)

				for i = 1, 15 do
					local v402 = n10 + i / 15 * v385
					local v403 = vector3 + Vector3.new(math.cos(v402) * n9, 0, math.sin(v402) * n9)

					smoothMove(CFrame.lookAt(v403, v403 + Vector3.new(-math.sin(v402), 0, math.cos(v402))), 10, 0.001)
					task.wait(0.001)
				end

				n9 += 50
				n10 += v385 / 2
				n11 += 1
				updateProgressGUI(n11 / v399 * 100)
			end

			updateProgressGUI(100)
			u381.Text = "✅ Exploration Complete!"
			u383.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
			pcall(function()
				voidwareInternal.Functions.Alert("Successfully revealed all places on the map ✅")
			end)

			local function v404()
				LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
			end

			pcall(v404)
			task.delay(0.5, function()
				pcall(CleanExplorationUI)
			end)
		end)
	end
end

do
	local Fun = t8.Main:AddLeftGroupbox("Fun", "star")

	Fun:AddButton("Reveal Map", function()
		local ok = pcall(function()
			ExploreMap()
		end)

		if ok then
			if Toggles.AutoTPTargets and Toggles.AutoTPTargets.Value then
				Toggles.AutoTPTargets:SetValue(false)
			end

			if Toggles.AutoCampfireToggle and Toggles.AutoCampfireToggle.Value then
				Toggles.AutoCampfireToggle:SetValue(false)
			end

			voidwareInternal.Functions.Alert("Successfully started the reveal map process ✅")
		else
			voidwareInternal.Functions.Alert("Failed to reveal all places on the map ❌ (most likely executor issue)")
		end
	end, "Loops you in circle around the map to let everything load 🔥 \nMust upgrade the fire constantly or the map won't load!")
	Fun:AddButton("Teleport All Trees", function()
		for _, child in pairs(game.workspace.Map.Foliage:GetChildren()) do
			if string.find(child.Name, "Small Tree") and child.PrimaryPart then
				child:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end

		for _, child in pairs(game.workspace.Map.Landmarks:GetChildren()) do
			if string.find(child.Name, "Small Tree") and child.PrimaryPart then
				child:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end
	end, nil, nil, true)
	Fun:AddButton("Teleport All BIG Trees", function()
		for _, child in pairs(game.workspace.Map.Foliage:GetChildren()) do
			if string.find(child.Name, "TreeBig") and child.ClassName == "Model" and child.PrimaryPart then
				child:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end

		for _, child in pairs(game.workspace.Map.Landmarks:GetChildren()) do
			if string.find(child.Name, "TreeBig") and child.ClassName == "Model" and child.PrimaryPart then
				child:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end
	end, nil, nil, true)
	Fun:AddButton("Teleport All Chests", function()
		for _, chest in pairs(voidwareInternal.Chests) do
			if string.find(chest.Name, "Chest") and chest.ClassName == "Model" then
				chest:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end
	end)
	Fun:AddButton("Teleport All Children [BETA]", function()
		local children = game.workspace.Characters:GetChildren()
		local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
		local _, v421 = voidwareInternal.Functions.GetEquippedTool("Sack")
		local v422 = voidwareInternal.Functions.GetSack()

		if v421 ~= "Sack" or not v422 then
			voidwareInternal.Functions.Alert("Please equip your sack before using this!")

			return
		end

		for _, child in pairs(children) do
			if string.find(child.Name, "Child") then
				pcall(function()
					child.PrimaryPart.Anchored = true
					LocalPlayer.Character:PivotTo(child:GetPrimaryPartCFrame() + Vector3.new(-10, 5, 0))
					voidwareInternal.Functions.SackItem(child, v422)
					LocalPlayer.Character:PivotTo(primaryPartCFrame)
				end)
			end
		end
	end)
	Fun:AddDropdown("TPCharacters", {
		Text = "Teleport Entities",
		Values = t19,
		Multi = true
	})
	Fun:AddButton("Teleport The Entities", function()
		local children = game.workspace.Characters:GetChildren()
		local t41 = {}

		if table.find(Options.TPCharacters.Value, "Alien") then
			for _, child in pairs(workspace.Items:GetChildren()) do
				table.insert(children, child)
			end
		end

		for _, child in pairs(children) do
			if string.find(child.Name, "Child") and table.find(Options.TPCharacters.Value, "Children") then
				pcall(function()
					child.PrimaryPart.Anchored = true
					child:PivotTo(game.Players.LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
				end)
				t41[child.Name] = t41[child.Name] or 0

				local Name = child.Name

				t41[Name] += 1
			elseif table.find(Options.TPCharacters.Value, child.Name) and child.PrimaryPart then
				pcall(function()
					child.PrimaryPart.Anchored = true
					child:PivotTo(game.Players.LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
				end)
				t41[child.Name] = t41[child.Name] or 0

				local Name = child.Name

				t41[Name] += 1
			end
		end

		for k, v in pairs(t41) do
			voidwareInternal.Functions.Alert("Brought " .. tostring(v) .. " " .. tostring(k) .. "!")
		end
	end, nil, nil, true)
	Fun:AddDropdown("FreezeCharacters", {
		Text = "Freeze the movement of something :3",
		Values = t19,
		Multi = true
	})
	Fun:AddButton("Freeze The Thingys", function()
		local children = game.workspace.Characters:GetChildren()
		local t42 = {}

		for _, child in pairs(children) do
			if string.find(child.Name, "Child") and table.find(Options.FreezeCharacters.Value, "Children") then
				pcall(function()
					child.PrimaryPart.Anchored = true
				end)
				t42[child.Name] = t42[child.Name] or 0

				local Name = child.Name

				t42[Name] += 1
			elseif table.find(Options.FreezeCharacters.Value, child.Name) and child.PrimaryPart then
				pcall(function()
					child.PrimaryPart.Anchored = true
				end)
				t42[child.Name] = t42[child.Name] or 0

				local Name = child.Name

				t42[Name] += 1
			end
		end

		for k, v in pairs(t42) do
			voidwareInternal.Functions.Alert("Freezed " .. tostring(v) .. " " .. tostring(k) .. "!")
		end
	end)
	Fun:AddButton("UnFreeze The Thingys", function()
		local children = game.workspace.Characters:GetChildren()
		local t43 = {}

		for _, child in pairs(children) do
			if string.find(child.Name, "Child") and table.find(Options.FreezeCharacters.Value, "Children") then
				pcall(function()
					child.PrimaryPart.Anchored = true
				end)
				t43[child.Name] = t43[child.Name] or 0

				local Name = child.Name

				t43[Name] += 1
			elseif table.find(Options.FreezeCharacters.Value, child.Name) and child.PrimaryPart then
				pcall(function()
					child.PrimaryPart.Anchored = true
				end)
				t43[child.Name] = t43[child.Name] or 0

				local Name = child.Name

				t43[Name] += 1
			end
		end

		for k, v in pairs(t43) do
			voidwareInternal.Functions.Alert("UnFreezed " .. tostring(v) .. " " .. tostring(k) .. "!")
		end
	end)
end

splitIntoBatches = function(p199, p200)
	local t44 = {}
	local v452 = math.ceil(#p199 / p200)

	for i = 1, p200 do
		local t45 = {}

		for i2 = 1, v452 do
			local v456 = (i - 1) * v452 + i2

			if v456 <= #p199 then
				table.insert(t45, p199[v456])
			end
		end

		table.insert(t44, t45)
	end

	return t44
end
cleanupLogs = function()
	local t46 = {}

	for _, child in pairs(workspace.Items:GetChildren()) do
		if child.Name == "Log" and child.ClassName == "Model" and child.PrimaryPart ~= nil then
			table.insert(t46, child)
		end
	end

	local primaryPartCFrame = voidwareInternal.Functions.GetBringLocation()

	if not primaryPartCFrame then
		return
	end

	scrap = function(p201)
		local t47 = {
			workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"),
			p201
		}

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestScrapItem"):InvokeServer(unpack(t47))
	end
	fire = function(p202)
		local t48 = {
			workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"),
			p202
		}

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBurnItem"):FireServer(unpack(t48))
	end

	if Options.BringSettingsLocation.Value == "Workbench" then
		primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
	elseif Options.BringSettingsLocation.Value == "Fire" then
		primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame()
	end

	processBatch = function(p203)
		for _, v in ipairs(p203) do
			if v and v.Parent and v:IsDescendantOf(workspace) and v.PrimaryPart then
				RunService.Heartbeat:Wait()

				if voidwareInternal.Functions.RequestDrag(v2) then
					RunService.Heartbeat:Wait()
					v:PivotTo(primaryPartCFrame)
					RunService.Heartbeat:Wait()
					voidwareInternal.Functions.StopDrag(v)
					RunService.Heartbeat:Wait()

					if Options.BringSettingsLocation.Value == "Workbench" then
						scrap(v)
					elseif Options.BringSettingsLocation.Value == "Fire" then
						fire(v)
					end
				end
			end
		end
	end

	local Value = Options.LogCleanupBatches and Options.LogCleanupBatches.Value
	local v467 = splitIntoBatches(t46, Value and tonumber(Options.LogCleanupBatches.Value) or 5)
	local t49 = {}

	for i, v in ipairs(v467) do
		t49[i] = coroutine.create(function()
			processBatch(v)
		end)
	end

	Options.BringSettingsLocation = Options.BringSettingsLocation or {
		Value = "Workbench"
	}

	if Options.BringSettingsLocation.Value == "Player" then
		Options.BringSettingsLocation:SetValue("Workbench")
		primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
	end

	voidwareInternal.Functions.Alert("Cleaning up " .. tostring(#t46) .. " logs to " .. tostring(Options.BringSettingsLocation.Value) .. "!", 5)

	for _, v in ipairs(t49) do
		coroutine.resume(v)
	end
end

do
	getModelCenter = function(p204)
		local t50 = {}

		for _, descendant in pairs(p204:GetDescendants()) do
			if descendant:IsA("BasePart") then
				table.insert(t50, descendant)
			end
		end

		if #t50 == 0 then
			return nil
		end

		local vector3 = Vector3.new(0, 0, 0)

		for _, v in pairs(t50) do
			vector3 += v.Position
		end

		return vector3 / #t50
	end
end

local t51

do
	local TweenService2 = game:GetService("TweenService")

	t51 = {
		tweens = {},
		tweenstwo = {},
		Tween = function(p205, p206, p207, p208, p209)
			local tweens = p209 or p205.tweens

			if tweens[p206] then
				tweens[p206]:Cancel()
			end

			if p206.Parent then
				tweens[p206] = TweenService2:Create(p206, p207, p208)
				tweens[p206].Completed:Once(function()
					if tweens then
						tweens[p206] = nil
						tweens = nil
					end
				end)
				tweens[p206]:Play()
			else
				for k, v in p208, nil, nil do
					p206[k] = v
				end
			end
		end,
		Cancel = function(p210, p211)
			if p210.tweens[p211] then
				p210.tweens[p211]:Cancel()
				p210.tweens[p211] = nil
			end
		end
	}
end

voidwareInternal.Temp.SaplingCache = {
	Saplings = {},
	LastUpdate = 0,
	CacheTimeout = 180,
	CurrentIndex = 1,
	CurrentRadius = 0
}
voidwareInternal.Functions.PlantSapling = function(p212, p213)
	local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

	if not alecCircle then
		voidwareInternal.Functions.Alert("AlecCircle not found!", 5)

		return
	end

	if p213 ~= nil then
		if typeof(p213) == "Vector3" then
			plantPos = p213
		else
			p213 = nil
		end
	end

	local v485 = getModelCenter(alecCircle)

	if not v485 then
		voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)

		return
	end

	local v486 = shared.ISE_ACTIVE and voidwareInternal.Functions.ISEFunction ~= nil

	if v486 then
		p212 = {
			Parent = true,
			PrimaryPart = true,
			Name = "Sapling",
			ClassName = "Model"
		}
	end

	if not ((v486 or p212) and not (not p212.Parent or not p212.PrimaryPart or p212.Name ~= "Sapling" or p212.ClassName ~= "Model")) then
		voidwareInternal.Functions.Alert("Invalid sapling provided!", 5)

		return
	end

	local v487 = Options.InitialRadius and Options.InitialRadius.Value and tonumber(Options.InitialRadius.Value)

	v487 = v487 or 130

	local v488 = math.pi / (180 / (Options.AngleIncrement and Options.AngleIncrement.Value and tonumber(Options.AngleIncrement.Value) or 2))
	local v489 = v487 + 100
	local t52 = {
		__index = task
	}
	local obj2 = setmetatable({
		wait = function()
		end
	}, t52)
	local CurrentIndex = voidwareInternal.Temp.SaplingCache.CurrentIndex
	local CurrentRadius = voidwareInternal.Temp.SaplingCache.CurrentRadius > 0 and voidwareInternal.Temp.SaplingCache.CurrentRadius or v487

	if v489 < CurrentRadius then
		voidwareInternal.Functions.Alert("Reached maximum radius for planting!", 5)

		return
	end

	local v494 = p213 and LocalPlayer.Character ~= nil and LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character:FindFirstChild("Humanoid").Health > 0
	local n12, n13, n14, Position

	if v494 then
		Position = LocalPlayer.Character.HumanoidRootPart.Position
		n12 = 1
		n14 = 1
		n13 = 1
	else
		local v499 = CurrentIndex * v488

		n12 = v485.X + CurrentRadius * math.cos(v499)
		n13 = v485.Z + CurrentRadius * math.sin(v499)
		n14 = v485.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0)
		Position = Vector3.new(n12, n14, n13)
	end

	if p213 ~= nil then
		if type(p213) ~= "boolean" and type(p213) == "vector" then
			Position = p213
		end
	end

	if v486 then
		voidwareInternal.Functions.ISEFunction(Position)
	else
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({
			p212,
			Position
		}))
	end

	warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n12, n14, n13), 3)
	obj2.spawn(function()
		local Part = Instance.new("Part")

		Part.Shape = Enum.PartType.Ball
		Part.Size = Vector3.new(3, 3, 3)
		Part.Anchored = true
		Part.CanCollide = false
		Part.Material = Enum.Material.Neon
		Part.Color = Color3.fromRGB(0, 255, 0)
		Part.Transparency = 0.2
		Part.CFrame = CFrame.new(Position + Vector3.new(0, 2, 0))
		Part.Parent = workspace
		t51:Tween(Part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Transparency = 1
		})
		obj2.wait(1)

		if Part then
			Part:Destroy()
		end
	end)

	if not v494 then
		voidwareInternal.Temp.SaplingCache.CurrentIndex = CurrentIndex + 1

		local CurrentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

		if math.floor(6.2831853071795862 / v488) <= CurrentIndex2 then
			voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
			voidwareInternal.Temp.SaplingCache.CurrentRadius = CurrentRadius + 10
		end
	end

	obj2.wait(0.1)
end
voidwareInternal.Functions.PlantSaplingsSpiral = function(p214)
	local TweenService2 = game:GetService("TweenService")

	Options = Options or {}
	voidwareInternal.Temp = voidwareInternal.Temp or {}
	voidwareInternal.Temp.SaplingCache = voidwareInternal.Temp.SaplingCache or {
		Saplings = {},
		CurrentIndex = 1,
		CurrentRadius = 0,
		LastUpdate = 0,
		CacheTimeout = 6
	}

	local SaplingCache = voidwareInternal.Temp.SaplingCache
	local v504 = tonumber(Options.PlantLimit and Options.PlantLimit.Value or 250) or 250
	local Value = Options.PlantMethod and Options.PlantMethod.Value or "Circle"
	local alecCircle = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Campground") and workspace.Map.Campground:FindFirstChild("alecCircle")

	if not alecCircle then
		voidwareInternal.Functions.Alert("AlecCircle not found!", 5)

		return
	end

	getModelCenter = function(p215)
		if not p215 then
			return nil
		end

		local t53 = {}

		for _, descendant in pairs(p215:GetDescendants()) do
			if descendant:IsA("BasePart") then
				t53[#t53 + 1] = descendant
			end
		end

		if #t53 == 0 then
			return nil
		end

		local vector3 = Vector3.new(0, 0, 0)

		for _, v in pairs(t53) do
			vector3 += v.Position
		end

		return vector3 / #t53
	end

	local v513 = getModelCenter(alecCircle)

	if not v513 then
		voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)

		return
	end

	local v514 = shared and shared.ISE_ACTIVE and voidwareInternal.Functions and type(voidwareInternal.Functions.ISEFunction) == "function"
	local now = tick()

	if not v514 then
		if (SaplingCache.CacheTimeout or 6) <= now - SaplingCache.LastUpdate or #SaplingCache.Saplings == 0 then
			SaplingCache.Saplings = {}
			SaplingCache.CurrentIndex = 1
			SaplingCache.CurrentRadius = 0
			SaplingCache.LastUpdate = now

			local pairs_ = pairs
			local Items = workspace:WaitForChild("Items")

			for _, child in pairs_(Items:GetChildren()) do
				if child.Name == "Sapling" and child:IsA("Model") and child.PrimaryPart then
					table.insert(SaplingCache.Saplings, child)

					if v504 <= #SaplingCache.Saplings then
						voidwareInternal.Functions.Alert("Limit reached while gathering saplings; stopping collection.", 5)

						break
					end
				end
			end
		end
	end

	local Saplings = SaplingCache.Saplings

	if not (v514 or #Saplings ~= 0) then
		voidwareInternal.Functions.Alert("No saplings found to plant!", 5)

		return
	end

	local v521 = tonumber(Options.AngleIncrement and Options.AngleIncrement.Value or 2) or 2
	local v522 = math.rad(v521)
	local v523 = tonumber(Options.RadiusIncrementPerRevolution and Options.RadiusIncrementPerRevolution.Value or Options.RadiusIncrement and Options.RadiusIncrement.Value or 10) or 10
	local v524 = v523
	local v525 = tonumber(Options.InitialRadius and Options.InitialRadius.Value or 130) or 130
	local v526 = v525 + (tonumber(Options.MaxExtraRadius and Options.MaxExtraRadius.Value or 100) or 100)
	local v527 = tonumber(Options.DelayBetweenPlants and Options.DelayBetweenPlants.Value or 0.1) or 0.1
	local v528 = tonumber(Options.LoopDelay and Options.LoopDelay.Value or 0.05) or 0.05

	voidwareInternal.Functions.Alert("Planting " .. tostring(v514 and v504 or #Saplings) .. " saplings in " .. Value .. " pattern...", 5)

	if v514 and v504 < 300 then
		voidwareInternal.Functions.Alert("[INF SAPLINGS] Consider increasing PlantLimit for better spread.", 3)
	end

	local n15 = 0
	local t54 = {
		__index = task
	}
	local obj2 = setmetatable({
		wait = function()
		end
	}, t54)

	obj2.spawn(function()
		local _
		local state = 1
		local CurrentIndex, CurrentRadius, v552, currentRadius, v554, v555, Y, PlantHeight, vector3, v559, v560, v561, v562, forIter, forState, forControl, v566, v567, v568, v569, n16, v571, v572, v573, v574, Y2, PlantHeight2, n_0_, P_0_, I_0_, v580, n17, v582, v583, v584, v585, Y3, PlantHeight3, forIndex, forLimit, forStep, v591, n18, v593, v594, v595, Y4, PlantHeight4, forIndex2, forLimit2, forStep2, v601, v602, n19, v604, v605, v606, Y5, PlantHeight5, forIndex3, forLimit3, forStep3, v612, v613, v614, forIter2, forState2, forControl2, v618, Character, v620

		while true do
			if state <= 3 then
				if state == 1 then
					if Value == "Circle" then
						state = 2
					else
						state = 31
					end
				elseif state == 2 then
					CurrentIndex = SaplingCache.CurrentIndex

					if CurrentIndex then
						state = 3
					else
						state = 4
					end
				elseif state == 3 then
					CurrentIndex = math.max(1, SaplingCache.CurrentIndex)
					state = 4
				end
			elseif state <= 6 then
				if state == 4 then
					if CurrentIndex then
						state = 6
					else
						state = 5
					end
				elseif state == 5 then
					CurrentIndex = 1
					state = 6
				elseif state == 6 then
					CurrentRadius = SaplingCache.CurrentRadius

					if CurrentRadius then
						state = 7
					else
						state = 8
					end
				end
			elseif state <= 9 then
				if state == 7 then
					CurrentRadius = SaplingCache.CurrentRadius > 0
					state = 8
				elseif state == 8 then
					if CurrentRadius then
						state = 9
					else
						state = 10
					end
				elseif state == 9 then
					CurrentRadius = SaplingCache.CurrentRadius
					state = 10
				end
			elseif state <= 12 then
				if state == 10 then
					if CurrentRadius then
						state = 12
					else
						state = 11
					end
				elseif state == 11 then
					state = 12
				elseif state == 12 then
					if lib.Unloaded or (not v514 or not (n15 < v504)) and (v514 or not (#Saplings > 0)) or lib.Unloaded then
						state = 131
					else
						state = 13
					end
				end
			elseif state <= 15 then
				if state == 13 then
					v552 = (CurrentIndex - 1) * v522
					currentRadius = v525 + v552 / 6.2831853071795862 * v523

					if v526 < currentRadius then
						state = 131
					else
						state = 14
					end
				elseif state == 14 then
					v554 = v513.X + math.cos(v552) * currentRadius
					v555 = v513.Z + math.sin(v552) * currentRadius
					Y = v513.Y
					PlantHeight = Options.PlantHeight

					if PlantHeight then
						state = 15
					else
						state = 16
					end
				elseif state == 15 then
					PlantHeight = tonumber(Options.PlantHeight.Value)
					state = 16
				end
			elseif state <= 18 then
				if state == 16 then
					if PlantHeight then
						state = 18
					else
						state = 17
					end
				elseif state == 17 then
					PlantHeight = 0
					state = 18
				elseif state == 18 then
					vector3 = Vector3.new(v554, Y + PlantHeight, v555)

					if v514 then
						state = 19
					else
						state = 20
					end
				end
			elseif state <= 21 then
				if state == 19 then
					pcall(function()
						voidwareInternal.Functions.PlantSapling(nil, vector3)
					end)
					n15 += 1
					state = 22
				elseif state == 20 then
					v559 = table.remove(Saplings, 1)

					if v559 and v559.Parent and v559.PrimaryPart then
						state = 21
					else
						state = 22
					end
				elseif state == 21 then
					pcall(function()
						voidwareInternal.Functions.PlantSapling(v559, vector3)
					end)
					n15 += 1
					state = 22
				end
			elseif state <= 24 then
				if state == 22 then
					obj2.spawn(function()
						local Part = Instance.new("Part")

						Part.Shape = Enum.PartType.Ball
						Part.Size = Vector3.new(2.2, 2.2, 2.2)
						Part.Anchored = true
						Part.CanCollide = false
						Part.Material = Enum.Material.Neon
						Part.Color = Color3.fromRGB(0, 255, 0)
						Part.Transparency = 0.25
						Part.CFrame = CFrame.new(vector3 + Vector3.new(0, 1.5, 0))
						Part.Parent = workspace

						local tweenInfo = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
						local t55 = {
							Transparency = 1
						}

						pcall(function()
							local tween = TweenService2:Create(Part, tweenInfo, t55)

							tween:Play()
							tween.Completed:Wait()
						end)

						if Part and Part.Parent then
							Part:Destroy()
						end
					end)
					obj2.wait(v527)

					if not v514 and #Saplings == 0 and tick() - SaplingCache.LastUpdate < SaplingCache.CacheTimeout then
						state = 23
					else
						state = 29
					end
				elseif state == 23 then
					v560, v561, v562 = pairs(workspace.Items:GetChildren())
					state = 24
				elseif state == 24 then
					forIter, forState, forControl = v560, v561, v562

					if type(forIter) == 'table' then
						local forMeta = getmetatable(forIter)

						if type(forMeta) == 'table' and forMeta['__iter'] then
							forIter, forState, forControl = (forMeta['__iter'](forIter))
						else
							forIter, forState, forControl = next, forIter, nil
						end
					end

					state = 25
				end
			elseif state <= 27 then
				if state == 25 then
					local v626

					v626, v566 = (forIter(forState, forControl))

					if v626 == nil then
						state = 28
					else
						forControl = v626
						state = 26
					end
				elseif state == 26 then
					if v566.Name == "Sapling" and v566:IsA("Model") and v566.PrimaryPart then
						state = 27
					else
						state = 25
					end
				elseif state == 27 then
					table.insert(Saplings, v566)

					if v504 <= #Saplings then
						state = 28
					else
						state = 25
					end
				end
			elseif state <= 30 then
				if state == 28 then
					state = 29
				elseif state == 29 then
					CurrentIndex += 1
					SaplingCache.CurrentIndex = CurrentIndex
					SaplingCache.CurrentRadius = currentRadius

					if v514 and v504 <= n15 or not v514 and #Saplings == 0 then
						state = 131
					else
						state = 30
					end
				elseif state == 30 then
					obj2.wait(v528)
					state = 12
				end
			elseif state <= 33 then
				if state == 31 then
					if Value == "Square" then
						state = 32
					else
						state = 115
					end
				elseif state == 32 then
					v567 = v525
					state = 33
				elseif state == 33 then
					if v567 <= v526 and not lib.Unloaded and (v514 and n15 < v504 or not v514 and #Saplings > 0) then
						state = 34
					else
						state = 131
					end
				end
			elseif state <= 36 then
				if state == 34 then
					v568 = v567 * 2
					v569 = math.max(2, math.floor(v568 / (v525 * (math.pi / (180 / v521)))))
					doPlant = function(p216)
						n15 += 1

						if v514 then
							pcall(function()
								voidwareInternal.Functions.PlantSapling(sapling, p216)
							end)
						else
							local v627 = table.remove(Saplings, 1)

							if v627 and v627.Parent and v627.PrimaryPart then
								pcall(function()
									voidwareInternal.Functions.PlantSapling(v627, p216)
								end)
							end
						end

						obj2.spawn(function()
							local Part = Instance.new("Part")

							Part.Shape = Enum.PartType.Ball
							Part.Size = Vector3.new(2.2, 2.2, 2.2)
							Part.Anchored = true
							Part.CanCollide = false
							Part.Material = Enum.Material.Neon
							Part.Color = Color3.fromRGB(0, 255, 0)
							Part.Transparency = 0.25
							Part.CFrame = CFrame.new(p216 + Vector3.new(0, 1.5, 0))
							Part.Parent = workspace

							local tweenInfo = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
							local t56 = {
								Transparency = 1
							}

							pcall(function()
								local tween = TweenService2:Create(Part, tweenInfo, t56)

								tween:Play()
								tween.Completed:Wait()
							end)

							if Part and Part.Parent then
								Part:Destroy()
							end
						end)
					end
					n16 = 0
					v571 = v569
					state = 37
				elseif state == 35 then
					if n16 >= v571 then
						state = 36
					else
						state = 54
					end
				elseif state == 36 then
					v572 = n16
					state = 39
				end
			elseif state <= 39 then
				if state == 37 then
					if n16 <= v571 then
						state = 38
					else
						state = 54
					end
				elseif state == 38 then
					v572 = n16
					state = 39
				elseif state == 39 then
					if lib.Unloaded or not v514 and #Saplings == 0 then
						state = 54
					else
						state = 40
					end
				end
			elseif state <= 42 then
				if state == 40 then
					state = 41
				elseif state == 41 then
					v573 = v513.X - v567 + v572 / math.max(1, v569) * v568
					v574 = v513.Z - v567
					Y2 = v513.Y
					PlantHeight2 = Options.PlantHeight

					if PlantHeight2 then
						state = 42
					else
						state = 43
					end
				elseif state == 42 then
					PlantHeight2 = tonumber(Options.PlantHeight.Value)
					state = 43
				end
			elseif state <= 45 then
				if state == 43 then
					if PlantHeight2 then
						state = 45
					else
						state = 44
					end
				elseif state == 44 then
					PlantHeight2 = 0
					state = 45
				elseif state == 45 then
					doPlant(Vector3.new(v573, Y2 + PlantHeight2, v574))
					obj2.wait(v527)

					if v514 and v504 <= n15 then
						state = 52
					else
						state = 46
					end
				end
			elseif state <= 48 then
				if state == 46 then
					P_0_ += n_0_

					if n_0_ <= 0 then
						state = 47
					else
						state = 49
					end
				elseif state == 47 then
					if P_0_ >= I_0_ then
						state = 48
					else
						state = 52
					end
				elseif state == 48 then
					v572 = P_0_
					state = 51
				end
			elseif state <= 51 then
				if state == 49 then
					if P_0_ <= I_0_ then
						state = 50
					else
						state = 52
					end
				elseif state == 50 then
					v572 = P_0_
					state = 51
				elseif state == 51 then
					if lib.Unloaded or not v514 and #Saplings == 0 then
						state = 52
					else
						state = 41
					end
				end
			elseif state <= 54 then
				if state == 52 then
					if v514 and v504 <= n15 or not v514 and #Saplings == 0 then
						state = 131
					else
						state = 53
					end
				elseif state == 53 then
					v580 = v569 - 1
					state = 66
				elseif state == 54 then
					if v514 and v504 <= n15 or not v514 and #Saplings == 0 then
						state = 131
					else
						state = 55
					end
				end
			elseif state <= 57 then
				if state == 55 then
					n17 = 1
					v582 = v569 - 1
					state = 58
				elseif state == 56 then
					if n17 >= v582 then
						state = 57
					else
						state = 71
					end
				elseif state == 57 then
					v583 = n17
					state = 60
				end
			elseif state <= 60 then
				if state == 58 then
					if n17 <= v582 then
						state = 59
					else
						state = 71
					end
				elseif state == 59 then
					v583 = n17
					state = 60
				elseif state == 60 then
					if lib.Unloaded or not v514 and #Saplings == 0 then
						state = 71
					else
						state = 61
					end
				end
			elseif state <= 63 then
				if state == 61 then
					v584 = v513.Z - v567 + v583 / math.max(1, v569) * v568
					v585 = v513.X + v567
					Y3 = v513.Y
					PlantHeight3 = Options.PlantHeight

					if PlantHeight3 then
						state = 62
					else
						state = 63
					end
				elseif state == 62 then
					PlantHeight3 = tonumber(Options.PlantHeight.Value)
					state = 63
				elseif state == 63 then
					if PlantHeight3 then
						state = 65
					else
						state = 64
					end
				end
			elseif state <= 66 then
				if state == 64 then
					PlantHeight3 = 0
					state = 65
				elseif state == 65 then
					doPlant(Vector3.new(v585, Y3 + PlantHeight3, v584))
					obj2.wait(v527)

					if v514 and v504 <= n15 then
						state = 69
					else
						state = 66
					end
				elseif state == 66 then
					forIndex, forLimit, forStep = 1, v580, 1

					if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
						v583 = forIndex
						state = 68
					else
						state = 69
					end
				end
			elseif state <= 69 then
				if state == 67 then
					forIndex += forStep

					if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
						v583 = forIndex
						state = 68
					else
						state = 69
					end
				elseif state == 68 then
					if lib.Unloaded or not v514 and #Saplings == 0 then
						state = 69
					else
						state = 61
					end
				elseif state == 69 then
					if v514 and v504 <= n15 or not v514 and #Saplings == 0 then
						state = 131
					else
						state = 70
					end
				end
			elseif state <= 72 then
				if state == 70 then
					local n20 = -1

					state = 83
				elseif state == 71 then
					if v514 and v504 <= n15 or not v514 and #Saplings == 0 then
						state = 131
					else
						state = 72
					end
				elseif state == 72 then
					v591 = v569
					n18 = 0
					state = 73
				end
			elseif state <= 75 then
				if state == 73 then
					if v591 >= n18 then
						state = 74
					else
						state = 88
					end
				elseif state == 74 then
					v593 = v591
					state = 77
				elseif state == 75 then
					if v591 <= n18 then
						state = 76
					else
						state = 88
					end
				end
			elseif state <= 78 then
				if state == 76 then
					v593 = v591
					state = 77
				elseif state == 77 then
					if lib.Unloaded or not v514 and #Saplings == 0 then
						state = 88
					else
						state = 78
					end
				elseif state == 78 then
					v594 = v513.X - v567 + (v569 - v593) / math.max(1, v569) * v568
					v595 = v513.Z + v567
					Y4 = v513.Y
					PlantHeight4 = Options.PlantHeight

					if PlantHeight4 then
						state = 79
					else
						state = 80
					end
				end
			elseif state <= 81 then
				if state == 79 then
					PlantHeight4 = tonumber(Options.PlantHeight.Value)
					state = 80
				elseif state == 80 then
					if PlantHeight4 then
						state = 82
					else
						state = 81
					end
				elseif state == 81 then
					PlantHeight4 = 0
					state = 82
				end
			elseif state <= 84 then
				if state == 82 then
					doPlant(Vector3.new(v594, Y4 + PlantHeight4, v595))
					obj2.wait(v527)

					if v514 and v504 <= n15 then
						state = 86
					else
						state = 83
					end
				elseif state == 83 then
					forIndex2, forLimit2, forStep2 = v569, 0, -1

					if forStep2 > 0 and forIndex2 <= forLimit2 or forStep2 <= 0 and forIndex2 >= forLimit2 then
						v593 = forIndex2
						state = 85
					else
						state = 86
					end
				elseif state == 84 then
					forIndex2 += forStep2

					if forStep2 > 0 and forIndex2 <= forLimit2 or forStep2 <= 0 and forIndex2 >= forLimit2 then
						v593 = forIndex2
						state = 85
					else
						state = 86
					end
				end
			elseif state <= 87 then
				if state == 85 then
					if lib.Unloaded or not v514 and #Saplings == 0 then
						state = 86
					else
						state = 78
					end
				elseif state == 86 then
					if v514 and v504 <= n15 or not v514 and #Saplings == 0 then
						state = 131
					else
						state = 87
					end
				elseif state == 87 then
					v601 = v569 - 1

					local n21 = -1

					state = 102
				end
			elseif state <= 90 then
				if state == 88 then
					if v514 and v504 <= n15 or not v514 and #Saplings == 0 then
						state = 131
					else
						state = 89
					end
				elseif state == 89 then
					v602 = v569 - 1
					n19 = 1
					state = 90
				elseif state == 90 then
					if v602 >= n19 then
						state = 91
					else
						state = 107
					end
				end
			elseif state <= 93 then
				if state == 91 then
					v604 = v602
					state = 94
				elseif state == 92 then
					if v602 <= n19 then
						state = 93
					else
						state = 107
					end
				elseif state == 93 then
					v604 = v602
					state = 94
				end
			elseif state <= 96 then
				if state == 94 then
					if lib.Unloaded then
						state = 107
					else
						state = 95
					end
				elseif state == 95 then
					if v514 or #Saplings ~= 0 then
						state = 96
					else
						state = 106
					end
				elseif state == 96 then
					state = 97
				end
			elseif state <= 99 then
				if state == 97 then
					v605 = v513.Z - v567 + (v569 - v604) / math.max(1, v569) * v568
					v606 = v513.X - v567
					Y5 = v513.Y
					PlantHeight5 = Options.PlantHeight

					if PlantHeight5 then
						state = 98
					else
						state = 99
					end
				elseif state == 98 then
					PlantHeight5 = tonumber(Options.PlantHeight.Value)
					state = 99
				elseif state == 99 then
					if PlantHeight5 then
						state = 101
					else
						state = 100
					end
				end
			elseif state <= 102 then
				if state == 100 then
					PlantHeight5 = 0
					state = 101
				elseif state == 101 then
					doPlant(Vector3.new(v606, Y5 + PlantHeight5, v605))
					obj2.wait(v527)

					if v514 and v504 <= n15 then
						state = 107
					else
						state = 102
					end
				elseif state == 102 then
					forIndex3, forLimit3, forStep3 = v601, 1, -1

					if forStep3 > 0 and forIndex3 <= forLimit3 or forStep3 <= 0 and forIndex3 >= forLimit3 then
						v604 = forIndex3
						state = 104
					else
						state = 107
					end
				end
			elseif state <= 105 then
				if state == 103 then
					forIndex3 += forStep3

					if forStep3 > 0 and forIndex3 <= forLimit3 or forStep3 <= 0 and forIndex3 >= forLimit3 then
						v604 = forIndex3
						state = 104
					else
						state = 107
					end
				elseif state == 104 then
					if lib.Unloaded then
						state = 107
					else
						state = 105
					end
				elseif state == 105 then
					if v514 or #Saplings ~= 0 then
						state = 97
					else
						state = 106
					end
				end
			elseif state <= 108 then
				if state == 106 then
					state = 107
				elseif state == 107 then
					P_0_ = P_0
					I_0_ = I_0
					n_0_ = n_0

					if not v514 and #Saplings == 0 and tick() - SaplingCache.LastUpdate < SaplingCache.CacheTimeout then
						state = 108
					else
						state = 114
					end
				elseif state == 108 then
					v612, v613, v614 = pairs(workspace.Items:GetChildren())
					state = 109
				end
			elseif state <= 111 then
				if state == 109 then
					forIter2, forState2, forControl2 = v612, v613, v614

					if type(forIter2) == 'table' then
						local forMeta2 = getmetatable(forIter2)

						if type(forMeta2) == 'table' and forMeta2['__iter'] then
							forIter2, forState2, forControl2 = (forMeta2['__iter'](forIter2))
						else
							forIter2, forState2, forControl2 = next, forIter2, nil
						end
					end

					state = 110
				elseif state == 110 then
					local v635

					v635, v618 = (forIter2(forState2, forControl2))

					if v635 == nil then
						state = 113
					else
						forControl2 = v635
						state = 111
					end
				elseif state == 111 then
					if v618.Name == "Sapling" and v618:IsA("Model") and v618.PrimaryPart then
						state = 112
					else
						state = 110
					end
				end
			elseif state <= 114 then
				if state == 112 then
					table.insert(Saplings, v618)

					if v504 <= #Saplings then
						state = 113
					else
						state = 110
					end
				elseif state == 113 then
					P_0_ = P_0
					I_0_ = I_0
					n_0_ = n_0
					state = 114
				elseif state == 114 then
					v567 += v524
					obj2.wait(v528)
					state = 33
				end
			elseif state <= 117 then
				if state == 115 then
					if Value == "One Place" then
						state = 116
					else
						state = 130
					end
				elseif state == 116 then
					if not lib.Unloaded and (v514 and n15 < v504 or not v514 and #Saplings > 0) then
						state = 117
					else
						state = 131
					end
				elseif state == 117 then
					n15 += 1
					Character = LocalPlayer

					if Character then
						state = 118
					else
						state = 119
					end
				end
			elseif state <= 120 then
				if state == 118 then
					Character = LocalPlayer.Character
					state = 119
				elseif state == 119 then
					if Character then
						state = 120
					else
						state = 121
					end
				elseif state == 120 then
					Character = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					state = 121
				end
			elseif state <= 123 then
				if state == 121 then
					if Character then
						state = 122
					else
						state = 123
					end
				elseif state == 122 then
					Character = LocalPlayer.Character.HumanoidRootPart.Position
					state = 123
				elseif state == 123 then
					if Character then
						state = 125
					else
						state = 124
					end
				end
			elseif state <= 126 then
				if state == 124 then
					Character = p214
					state = 125
				elseif state == 125 then
					if v514 then
						state = 126
					else
						state = 127
					end
				elseif state == 126 then
					pcall(function()
						voidwareInternal.Functions.PlantSapling(nil, Character)
					end)
					state = 129
				end
			elseif state <= 129 then
				if state == 127 then
					v620 = table.remove(Saplings, 1)

					if v620 and v620.Parent and v620.PrimaryPart then
						state = 128
					else
						state = 129
					end
				elseif state == 128 then
					pcall(function()
						voidwareInternal.Functions.PlantSapling(v620, Character)
					end)
					state = 129
				elseif state == 129 then
					obj2.wait(v527)
					state = 116
				end
			elseif state <= 132 then
				if state == 130 then
					voidwareInternal.Functions.Alert("Unknown planting method: " .. tostring(Value), 5)
					state = 131
				elseif state == 131 then
					if v514 and v504 <= n15 then
						state = 132
					else
						state = 134
					end
				elseif state == 132 then
					voidwareInternal.Functions.Alert("[INF Saplings] Planting limit reached (" .. tostring(v504) .. ")", 5)
					state = 133
				end
			elseif not (state <= 135) then
				if state == 136 then
					return
				end

				if state == 137 then
					voidwareInternal.Functions.Alert("Planting finished. Planted: " .. tostring(n15), 4)
					state = 138
				elseif state == 138 then
					return
				end
			elseif state == 133 then
				return
			elseif state == 134 then
				if v514 or #Saplings ~= 0 then
					state = 137
				else
					state = 135
				end
			elseif state == 135 then
				voidwareInternal.Functions.Alert("No more saplings to plant!", 5)
				state = 136
			end
		end
	end)
end

local u636

do
	local n22 = 0
	local n23 = 0

	PickupFlowers = function(p217)
		print("[Flower Pickup] Starting collection...")

		if not LocalPlayer or not LocalPlayer.Character then
			voidwareInternal.Functions.Alert("Error: Player not found!", 3)

			return
		end

		pickup = function(p218)
			return t27.CheckCollectCurrency(p218)
		end

		local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
		local u640 = true
		local n24 = 0
		local n25 = 0
		local t57 = {}
		local Position = LocalPlayer.Character.PrimaryPart.Position

		for _, flower in pairs(voidwareInternal.Flowers) do
			if flower.PrimaryPart then
				local Position2 = flower:GetPrimaryPartCFrame().Position

				table.insert(t57, {
					flower = flower,
					distance = (Position - Position2).Magnitude,
					position = Position2
				})
			end
		end

		table.sort(t57, function(p219, p220)
			return p219.distance < p220.distance
		end)
		n23 = #t57

		if n23 == 0 then
			voidwareInternal.Functions.Alert("No flowers found to collect!", 3)

			return
		end

		print(string.format("[Flower Pickup] Found %d flowers, sorting by distance...", n23))
		voidwareInternal.Functions.Alert(string.format("Found %d flowers to collect", n23), 2)
		voidwareInternal.Functions.ToggleNoclip(false)

		local v648 = voidwareInternal.Functions.CreateStopButton(function(p221)
			u640 = false

			if p221 then
				print("[Flower Pickup] Stopped by user")
				voidwareInternal.Functions.Alert("Flower pickup stopped!", 3)

				if p217 ~= nil and Toggles[p217] ~= nil then
					p217 = Toggles[p217]
					p217:SetValue(false)
				end
			end
		end)

		u636 = function()
			if not u640 then
				return
			end

			u640 = false
			v648:Clean()
			voidwareInternal.Functions.ToggleNoclip(false)
			LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
			u636 = nil
			n22 = 0
		end

		for i, v in ipairs(t57) do
			if u640 then
				local flower = v.flower
				local distance = v.distance

				n22 = i / n23 * 100
				LocalPlayer.Character:PivotTo(CFrame.new(flower:GetPrimaryPartCFrame().Position + Vector3.new(0, 5, 0)))
				task.wait(0.15)

				if pickup(flower) then
					n24 += 1
				else
					n25 += 1
				end

				task.wait(0.1)

				if i % 10 == 0 or i == n23 then
					local v653 = math.floor(i / n23 * 100)

					voidwareInternal.Functions.Alert(string.format("Progress: %d/%d flowers (%.1f%%)", i, n23, v653), 2)
				end

				if i % 25 == 0 then
					print(string.format("[Flower Pickup] Collected %d flowers, current distance: %.1f studs", n24, distance))
				end
			else
				print("[Flower Pickup] Process interrupted")

				break
			end
		end

		v648:Clean()
		voidwareInternal.Functions.ToggleNoclip(false)
		LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))

		local v654 = math.floor(n24 / n23 * 100)

		if n25 > 0 then
			voidwareInternal.Functions.Alert(string.format("Pickup finished! Collected: %d/%d flowers (%.1f%% success rate)", n24, n23, v654), 4)
		else
			voidwareInternal.Functions.Alert(string.format("Pickup finished! Successfully collected all %d flowers!", n24), 4)
		end

		print(string.format("[Flower Pickup] Completed! Collected: %d, Failed: %d, Success Rate: %.1f%%", n24, n25, v654))
		u636 = nil
		n22 = 0
	end
	GetPickupProgress = function()
		return n22, n23
	end
end

do
	ResumePickup = function(p222)
		if not u636 then
			PickupFlowers(p222)

			return
		end

		voidwareInternal.Functions.Alert("Already running! Use stop button to cancel first.", 3)
	end
end

local u655

CollectGoldStacks = function(p223)
	pickup = function(p224)
		return t27.CheckCollectCurrency(p224)
	end

	local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()

	voidwareInternal.Functions.ToggleNoclip(false)

	local v657 = voidwareInternal.Functions.CreateStopButton(function(p225)
		if p225 and p223 ~= nil and Toggles[p223] ~= nil then
			p223 = Toggles[p223]
			p223:SetValue(false)
		end
	end)

	u655 = function()
		v657:Clean()
		voidwareInternal.Functions.ToggleNoclip(false)
		LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
		u655 = nil
	end

	for _, coinStack in pairs(voidwareInternal.CoinStacks) do
		if coinStack.PrimaryPart then
			LocalPlayer.Character:PivotTo(coinStack:GetPrimaryPartCFrame())
			pickup(coinStack)
		end
	end

	v657:Clean()
	voidwareInternal.Functions.ToggleNoclip(false)
	LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
	u655 = nil
end

do
	createCustomSignal = function(p226, p227)
		local v660 = p226 or "Unknown"
		local v661 = p227 or 0

		return {
			__conns = {},
			__args = true,
			__delay = v661,
			__lastFire = nil,
			Connect = function(p228, p229)
				if lib.Unloaded then
					return
				end

				assert(p229 ~= nil and type(p229) == "function", "req not met")
				table.insert(p228.__conns, p229)

				return p228
			end,
			Fire = function(p230, p231, p232)
				if lib.Unloaded then
					return
				end

				if not p230.__conns then
					return
				end

				if not p230.__args then
					p232 = p231
				end

				local __delay = p230.__delay

				if not p232 and p230.__lastFire ~= nil and tick() - p230.__lastFire < __delay then
					if shared.VoidDev and shared.VoidwareNetworkingDebug then
						local warn_ = warn
						local v664 = ("[Events]: Fire dropped for %*!"):format(tostring(v660))

						warn_(v664)
					end

					return
				end

				p230.__lastFire = tick()

				if #p230.__conns < 1 and shared.VoidDev then
					local warn_ = warn
					local v666 = ("[Events]: Fired with no conns for %*!"):format(tostring(v660))

					warn_(v666)
				end

				for _, v in p230.__conns, nil, nil do
					pcall(v, p231)
				end

				return p230
			end,
			SetCooldown = function(p233, p234)
				p233.__delay = p234

				return p233
			end,
			ArgCheck = function(p235, p236)
				if p236 == nil then
					p236 = not p235.__args
				end

				p235.__args = p236

				return p235
			end
		}
	end
end

mprint = function(p237, p238, p239)
	local v669 = p238 or 0
	local v670 = p239 or {}

	if v670[p237] then
		print(string.rep(" ", v669) .. "<Cyclic Reference>")

		return
	end

	v670[p237] = true

	for k, v in pairs(p237) do
		local v673 = string.rep(" ", v669)

		if type(v) == "table" then
			print(v673 .. tostring(k) .. " = {")
			mprint(v, v669 + 4, v670)
			print(v673 .. "}")
		else
			print(v673 .. tostring(k) .. " = " .. tostring(v))
		end
	end

	local v674 = getmetatable(p237)

	if v674 then
		print(string.rep(" ", v669) .. "Metatable:")

		if type(v674) == "table" then
			for k, v in pairs(v674) do
				local v677 = string.rep(" ", v669 + 4)

				if type(v) == "function" then
					print(v677 .. tostring(k) .. " = <function>")
				elseif type(v) == "table" then
					print(v677 .. tostring(k) .. " = {")
					mprint(v, v669 + 8, v670)
					print(v677 .. "}")
				else
					print(v677 .. tostring(k) .. " = " .. tostring(v))
				end
			end
		else
			print(string.rep(" ", v669) .. "Metatable is not a table: " .. tostring(v674))
		end
	end
end

local u678 = true

do
	local t58 = {
		InventoryChanged = 0.1
	}

	voidwareInternal.Events = setmetatable({}, {
		__index = function(p240, p241, p242)
			p240[p241] = createCustomSignal(p241, p242 or t58[tostring(p241)])

			return p240[p241]
		end
	})
end

do
	local v680 = t8.Main:AddLeftGroupbox("Infintie Saplings", "sprout")
	local t59
	local iseActive = false

	checkSapling = function(p243, p244)
		if not u678 then
			return
		end

		shared.ISE_ACTIVE = iseActive

		if not p244 and iseActive then
			return
		end

		if p243.Name == "Sapling" and p243.ClassName == "Model" then
			if not t59 then
				voidwareInternal.Functions.Alert("You can now place as many saplings as you want with the \n Plant Stuff menu!", 3)
			end

			t59 = { p243 }
			iseActive = true
			shared.ISE_ACTIVE = iseActive
			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(p243, LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 100, 0))

			return true
		end
	end
	lib:GiveSignal(workspace.Items.ChildAdded:Connect(checkSapling))
	v680:AddToggle("INFSaplings", {
		Text = "Infinite Saplings Exploit!",
		Default = false
	}):OnChanged(function(p245)
		if p245 then
			if not u678 then
				voidwareInternal.Functions.Alert(s1, 3)
				pcall(function()
					setclipboard("https://store.vapevoidware.xyz")
				end)
				Toggles.InfiniteSaplings:SetValue(false)

				return
			end

			for _, v in workspace.Items:GetChildren() do
				if checkSapling(v) then
					break
				end
			end

			if iseActive then
				voidwareInternal.Functions.Alert("You can now place as many saplings as you want with the \n Plant Stuff menu!", 3)
			else
				voidwareInternal.Functions.Alert("Break 1 tree for this to work!", 10)
			end

			voidwareInternal.Functions.ISEFunction = function(p246)
				if iseActive then
					game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(t59[1], p246)
				end
			end
		end
	end)

	local thread

	v680:AddToggle("StartSpamPlanting", {
		Text = "Spam Plant",
		Default = false
	}):OnChanged(function(p247)
		if p247 then
			if not Toggles.INFSaplings or not Toggles.INFSaplings.Value then
				voidwareInternal.Functions.Alert("The INF Saplings Exploit needs to be toggled on before this!", 3)
				Toggles.StartSpamPlanting:SetValue(false)

				return
			end

			for _, v in workspace.Items:GetChildren() do
				if checkSapling(v, true) then
					break
				end
			end

			thread = task.spawn(function()
				repeat
					task.wait(0.01)

					if LocalPlayer.Character == nil then
						return
					end

					if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") == nil then
						return
					end

					if LocalPlayer.Character:FindFirstChild("Humanoid") == nil then
						return
					end

					if not (LocalPlayer.Character:FindFirstChild("Humanoid").Health > 0) then
						return
					end

					voidwareInternal.Functions.ISEFunction(LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 1, 0))
				until lib.Unloaded or not Toggles.INFSaplings.Value or not Toggles.StartSpamPlanting.Value
			end)
		else
			pcall(function()
				task.cancel(thread)
			end)
			thread = nil
		end
	end)
	v680:AddButton("Restart Exploit", function()
		if Toggles.INFSaplings then
			if Toggles.INFSaplings.Value then
				for _, v in workspace.Items:GetChildren() do
					if checkSapling(v, true) then
						break
					end
				end

				return
			end
		end

		voidwareInternal.Functions.Alert("The INF Saplings Exploit needs to be toggled on before this!", 3)
	end, "This fixes most bugs in case the inf saplings bugs out :D")
end

voidwareInternal.Functions.OpenGameInterfaceUI = function(p248)
	local v690 = tostring(p248)
	local ok, result = pcall(function()
		LocalPlayer.PlayerGui.Interface[v690].Visible = true
	end)

	if ok then
		voidwareInternal.Functions.Alert("Successfully opened UI!")
	else
		warn(v690, result)
	end
end

do
	local Auto = t8.Main:AddLeftGroupbox("Auto", "refresh-cw")

	Auto:AddButton("Open Santa's Shop (working!)", function()
		voidwareInternal.Functions.OpenGameInterfaceUI("SantaSack")
	end)
	Auto:AddButton("Open Halloween Costume Picker", function()
		voidwareInternal.Functions.OpenGameInterfaceUI("HalloweenCostumesFrame")
	end)
	Auto:AddDivider()
	Auto:AddButton("Pickup All Flowers", function()
		local ok, result = pcall(PickupFlowers)

		warn(ok, result)
	end)
	Auto:AddButton("Collect All Gold Stacks", function()
		CollectGoldStacks()
	end)
end

voidwareInternal.Functions.ClaimAllGoldStacks = CollectGoldStacks
voidwareInternal.Functions.CreateCustomDropdown = function(p249, p250, p251, p252)
	if not p251.Multi then
		return p249:AddDropdown(p250, p251)
	end

	if type(p251.Values) == "function" then
		warn("Forgot to execute the function for values in " .. tostring(p250) .. "?")
		p251.Values = p251.Values()
	end

	if p252 ~= nil and type(p252) ~= "function" then
		local warn_ = warn
		local v697 = ("resMiddleware can only be function got %* for %*}!"):format(tostring(type(p252)), tostring(p250))

		warn_(v697)
		p252 = nil
	end

	local function v698(p253)
		if p252 then
			p253 = p252(p253)
		end

		Options[p250] = p253
	end

	Options[p250] = {
		Value = {}
	}

	local v699 = table.clone(p251.Values)

	p251.Values = { {
		Title = "All",
		Icon = "circle-check"
	} }

	for _, v in v699, nil, nil do
		table.insert(p251.Values, v)
	end

	if p251.Default and p251.Default == "ALL_OPTIONS" then
		p251.Default = v699
	end

	local v702 = p249:AddDropdown(p250 .. "_CUSTOM", {
		Text = p251.Text,
		Values = p251.Values,
		Multi = p251.Multi,
		Default = p251.Default
	})

	if p251.Default then
		v698({
			Value = p251.Default
		})
	end

	local t60 = {}

	v702:OnChanged(function(p254)
		local v704 = false

		for _, v in p254, nil, nil do
			if type(v) == "table" then
				v704 = true
				v698({
					Value = v699
				})

				break
			else
				v698({
					Value = p254
				})
			end
		end

		if v704 then
			if not t60 or #t60 < #p254 then
				voidwareInternal.Functions.Alert("All items successfully selected in " .. tostring(p251.Text) .. " dropdown!", 1.5)
			end

			t60 = p254
		else
			t60 = {}
		end
	end)

	return v702
end

local t61

do
	t61 = {
		CROCKPOT_FUNCTION = function()
			print("crockpot old func :c")
		end,
		CLEANUP_BIG_TREES = function()
			print("cleanup big trees old func :c")
		end,
		FIND_NEARBY_TREES = function()
			print("find nearby trees old func :c")
		end,
		DAMAGE_CHARACTER = function()
			print("damage character old func :c")
		end
	}
end

do
	local v708 = t8.Main:AddRightGroupbox("Auto Stun", "flashlight")

	v708:AddSlider("AutoStunRange", {
		Text = "Range",
		Default = 50,
		Min = 1,
		Max = 300,
		Rounding = 1
	})
	voidwareInternal.Functions.CreateCustomDropdown(v708, "AutoStunChoiceDropdown", {
		Text = "Monster Choice",
		Values = t22,
		Multi = true,
		Default = "ALL_OPTIONS"
	})

	local thread

	v708:AddToggle("AutoStunToggle", {
		Text = "Enable",
		Default = false
	}):OnChanged(function(p255)
		if thread ~= nil then
			pcall(function()
				task.cancel(thread)
			end)
			thread = nil
		end

		if p255 then
			task.wait()
			thread = task.spawn(function()
				repeat
					task.wait(0.5)
					voidwareInternal.Functions.StunFunction()
				until lib.Unloaded or not Toggles.AutoStunToggle.Value
			end)
		end
	end)
	v708:AddButton("Bring Flashlights", function()
		voidwareInternal.Functions.BringItems("AutoStunBring", {
			"Old Flashlight",
			"Strong Flashlight"
		}, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)
end

do
	local v710 = t8.Main:AddLeftGroupbox("Auto Crock Pot", "cooking-pot")

	v710:AddDropdown("CrockPotFoodDropdown", {
		Text = "Food Choice",
		Values = {
			"Carrot",
			"Apple",
			"Cake",
			"Mackerel",
			"Ribs"
		},
		Multi = true,
		Default = {
			"Carrot",
			"Apple",
			"Cake"
		}
	})

	local v711 = t10.new()
	local t62 = {
		Cooking = false,
		Done = false,
		Ingredients = false,
		Pot = workspace:WaitForChild("Structures"):FindFirstChild("Crock Pot")
	}

	initAttribute = function(p256, p257, p258, p259)
		if p256:GetAttribute(p257) ~= nil then
			t62[p258] = p259 ~= nil and p259(p256:GetAttribute(p257)) or p256:GetAttribute(p257)
		end

		v711:Add(p256:GetAttributeChangedSignal(p257):Connect(function()
			t62[p258] = p259 ~= nil and p259(p256:GetAttribute(p257)) or p256:GetAttribute(p257)

			local v713 = t62[p258]

			warn("[STATUS CHANGED | " .. tostring(p258) .. "]: " .. tostring(v713) .. " (type: " .. tostring(type(v713)) .. ")")
		end))
	end
	initStatus = function(p260)
		v711:Clean()
		t62.Pot = p260
		initAttribute(p260, "CanTake", "Done")
		initAttribute(p260, "Cooking", "Cooking")
		initAttribute(p260, "Ingredients", "Ingredients", function(p261)
			return tonumber(p261)
		end)
		warn("[STATUS INIT FOR CROCK POT]")

		for k, v in pairs(t62) do
			warn("[STATUS | " .. tostring(k) .. "]: " .. tostring(v) .. " (type: " .. tostring(type(v)) .. ")")
		end
	end

	if t62.Pot then
		initStatus(t62.Pot)
	end

	lib:GiveSignal(workspace:WaitForChild("Structures").ChildAdded:Connect(function(R)if R.Name=='\u{043}ro\x63k \80o\116'and R:IsA('\x4D\111del')then initStatus(R);end;end))

	local function crockpotFunction()
		if shared.VoidDev then
			print("crockpot func", t62.Pot)
		end

		if t62.Pot then
			voidwareInternal.Functions.BringItems(nil, Options.CrockPotFoodDropdown.Value, nil, nil, nil, CFrame.new(t62.Pot.TouchZone.Position))

			return
		end

		if not nodebug then
			voidwareInternal.Functions.Alert("Crock Pot not found", 3)
		end
	end

	t61.CROCKPOT_FUNCTION = crockpotFunction
	v710:AddButton("Bring Food To Cook Pot", crockpotFunction)
end

local cleanup_

do
	local v718 = t8.Main:AddRightGroupbox("Auto Campfire", "fire-extinguisher")

	v718:AddDropdown("BringFuelDropdown2", {
		Text = "Fuel Type",
		Values = t15,
		Multi = true,
		Default = {
			"Coal",
			"Biofuel",
			"Oil Barrel",
			"Fuel Canister"
		}
	})
	v718:AddToggle("AutoCampfireToggle", {
		Text = "Auto Fill Campfire",
		Default = false
	})
	v718:AddSlider("AutoCampfireSlider", {
		Text = "Start Fueling when (Fire HP)",
		Default = 50,
		Min = 1,
		Max = 100,
		Rounding = 1
	})

	local thread

	v718:AddToggle("AutoScrapLogsToggle", {
		Text = "Auto Scrap Logs",
		Default = false
	}):OnChanged(function(p262)
		if p262 then
			thread = task.spawn(function()
				while true do
					task.wait(1)
					;(function()
						local R = {}

						if not voidwareInternal["Log"] then
							warn("Not found: " .. tostring("Log"))

							return
						end

						for k, k in pairs(voidwareInternal["Log"]) do
							if k and k.Parent and k:IsDescendantOf(workspace) and k.PrimaryPart then
								table.insert(R, k)
							end
						end

						if #R > 0 then
							voidwareInternal.Functions.BringItems("AutoScrapLogs", { "Log" }, nil, nil, function()
							end, handlers.Workbench())
						end
					end)()

					if lib.Unloaded then
						break
					elseif not Toggles.AutoScrapLogsToggle.Value then
						break
					end
				end
			end)
		else
			pcall(function()
				task.cancel(thread)
			end)
			thread = nil
		end
	end)

	local thread2

	v718:AddToggle("AutoScrapGearsToggle", {
		Text = "Auto Scrap Gears",
		Default = false
	}):OnChanged(function(p263)
		if p263 then
			thread2 = task.spawn(function()
				while true do
					task.wait(1)
					;(function()
						local R = {}

						for l, l in t14 do
							if not voidwareInternal[l] then
								warn("Not found: " .. tostring(l))

								continue
							end

							for s, s in pairs(voidwareInternal[l]) do
								if s and s.Parent and s:IsDescendantOf(workspace) and s.PrimaryPart then
									table.insert(R, s)
								end
							end
						end

						if #R > 0 then
							voidwareInternal.Functions.BringItems("AutoScrapGears", t14, nil, nil, function()
							end, handlers.Workbench())
						end
					end)()

					if lib.Unloaded then
						break
					elseif not Toggles.AutoScrapGearsToggle.Value then
						break
					end
				end
			end)
		else
			if thread2 then
				pcall(function()
					task.cancel(thread2)
				end)
			end

			thread2 = nil
		end
	end)

	local function u729()
	end

	local u730 = false

	Toggles.AutoCampfireToggle:OnChanged(function(p264)
		if p264 then
			if Options.BringSettingsLocation and Options.BringSettingsLocation.Value ~= "Fire" then
				Options.BringSettingsLocation:SetValue("Fire")
			end

			u730 = true
			task.spawn(function()
				repeat
					task.wait(1)

					if not Toggles.AutoCampfireToggle.Value or lib.Unloaded then
						return
					end

					task.spawn(function()
						local v731 = voidwareInternal.Functions.GetFireStatus()

						if cleanup_ and u729 then
							if (Options.AutoCampfireSlider and Options.AutoCampfireSlider.Value and tonumber(Options.AutoCampfireSlider.Value) or 50) <= v731 then
								pcall(u729)
							end

							return
						end

						if shared.FireTesting then
							print("CurrentFire: " .. tostring(v731) .. " | Target: " .. tostring(Options.AutoCampfireSlider and Options.AutoCampfireSlider.Value and tonumber(Options.AutoCampfireSlider.Value) or 50))
						end

						if v731 < (Options.AutoCampfireSlider and Options.AutoCampfireSlider.Value and tonumber(Options.AutoCampfireSlider.Value) or 50) then
							u729 = voidwareInternal.Functions.BringItems("Fuel", Options.BringFuelDropdown2.Value, nil, true, function()
								u730 = false
							end)
						end
					end)
				until not Toggles.AutoCampfireToggle.Value or lib.Unloaded or not u730

				if not u730 and Toggles.AutoCampfireToggle.Value then
					Toggles.AutoCampfireToggle:SetValue(false)
				end
			end)
		else
			pcall(u729)
		end
	end)
end

voidwareInternal.Functions.InitiateAutoCollect = function(p265, p266, p267)
	pickup = function(p268)
		return t27.CheckCollectCurrency(p268)
	end

	local connection = p266.ChildAdded:Connect(function(child)
		if not p267(child) then
			return
		end

		local Character = LocalPlayer.Character

		if not Character or not Character.PrimaryPart then
			return
		end

		local primaryPartCFrame = Character:GetPrimaryPartCFrame()

		Character:PivotTo(child:GetPrimaryPartCFrame())

		local ok, result = pcall(pickup, child)

		Character:PivotTo(primaryPartCFrame)

		if not ok then
			warn("Error collecting " .. p265 .. ": " .. tostring(result))
		end
	end)

	collectInitial = function()
		local t63 = {}

		for _, descendant in pairs(p266:GetDescendants()) do
			if p267(descendant) then
				table.insert(t63, descendant)
			end
		end

		if #t63 > 0 then
			voidwareInternal.Functions.Alert("Collecting " .. #t63 .. " " .. p265 .. tostring(#t63 > 1 and "s" or ""))

			local Character = LocalPlayer.Character

			if not Character or not Character.PrimaryPart then
				return
			end

			local primaryPartCFrame = Character:GetPrimaryPartCFrame()

			for _, v in pairs(t63) do
				if p265 == "Flower" and (not Toggles.AutoCollectFlowers or not Toggles.AutoCollectFlowers.Value) or p265 == "Coin Stack" and (not Toggles.AutoCollectGoldStacks or not Toggles.AutoCollectGoldStacks.Value) then
					break
				end

				if v.Parent then
					if v.PrimaryPart then
						Character:PivotTo(v:GetPrimaryPartCFrame())

						local ok, result = pcall(pickup, v)

						if not ok then
							warn("Error collecting " .. p265 .. ": " .. tostring(result))
						end

						task.wait(0.1)
					end
				end
			end

			Character:PivotTo(primaryPartCFrame)
		end
	end
	task.spawn(collectInitial)

	local function v746()
		if connection then
			connection:Disconnect()
			connection = nil
		end
	end

	return v746
end

local function v747()
end
local function v748()
end
local function v749()
end
local function u750()
end

local v751, v752

do
	local Players2 = game:GetService("Players")
	local RunService2 = game:GetService("RunService")
	local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
	local Workspace_ = game:GetService("Workspace")
	local LocalPlayer2 = Players2.LocalPlayer
	local RemoteEvents = ReplicatedStorage2:WaitForChild("RemoteEvents")
	local ScriptAutoItemHandler_ = ScriptAutoItemHandler or {}

	ScriptAutoItemHandler_.Functions = ScriptAutoItemHandler_.Functions or {}
	ScriptAutoItemHandler_.Store = {
		Wood = 0,
		Gems = 0,
		Scraps = 0
	}
	ScriptAutoItemHandler_.Functions.Alert = function()
	end
	ScriptAutoItemHandler_.Functions.GetBringLocation = function()
		if LocalPlayer2.Character and LocalPlayer2.Character.PrimaryPart then
			return LocalPlayer2.Character.PrimaryPart.CFrame
		end

		return nil
	end
	ScriptAutoItemHandler_.Functions.BringItems = function(p269, p270, p271, p272, p273, p274)
		if not p270 or #p270 == 0 then
			ScriptAutoItemHandler_.Functions.Alert("No items to bring for category " .. tostring(p269))

			return
		end

		local v760 = p274 or ScriptAutoItemHandler_.Functions.GetBringLocation()

		if v760 then
			task.spawn(function()
				for _, v in ipairs(p270) do
					if shared.VoidDev then
						local warn_ = warn
						local v764 = ("Bringing Item: %* | Category: %* | Fuel: %*"):format(tostring(v), tostring(p269), tostring(p272))

						warn_(v764)
					end

					if v and v:IsDescendantOf(Workspace_) and v.PrimaryPart then
						pcall(function()
							RemoteEvents:WaitForChild("RequestStartDraggingItem"):FireServer(v)
							v:PivotTo(v760)
							RunService2.Heartbeat:Wait()
						end)
						task.wait(0.05)
					end
				end
			end)

			return
		end

		ScriptAutoItemHandler_.Functions.Alert("Failed to get bring location")
	end

	local vector3 = Vector3.new(0, 20, 0)
	local t64 = {
		Fire = function()
			return Workspace_:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame() + vector3
		end,
		Workbench = function()
			return Workspace_:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame() + vector3
		end
	}

	isLog = function(p275)
		return p275:IsA("Model") and p275.PrimaryPart and p275.Name:lower():find("log") and true
	end
	isFuel = function(p276)
		if not p276:IsA("Model") or not p276.PrimaryPart then
			return false
		end

		if isLog(p276) then
			return false
		end

		local attribute = p276:GetAttribute("BurnFuel")

		if attribute == nil then
			return false
		end

		return tonumber(attribute) ~= nil
	end
	isScrap = function(p277)
		if not p277:IsA("Model") or not p277.PrimaryPart then
			return false
		end

		if isLog(p277) then
			return true
		end

		if table.find(t14, tostring(p277)) then
			return true
		end

		local attribute = p277:GetAttribute("Scrappable")

		if attribute == nil then
			return false
		end

		return tonumber(attribute) ~= nil
	end
	shouldIgnore = function(p278)
		if not p278.Name then
			return false
		end

		local v769 = p278.Name:lower()

		return v769:find("sapling") or v769:find("sampling")
	end
	hookItemCount = function(p279, p280)
		ScriptAutoItemHandler_.Store[p280] = p279.Text ~= nil and tonumber(p279.Text) or 0
		lib:GiveSignal(p279:GetPropertyChangedSignal("Text"):Connect(function()
			local Store = ScriptAutoItemHandler_.Store
			local v771 = p280
			local v772 = p279.Text ~= nil and tonumber(p279.Text)

			Store[v771] = v772 or 0
		end))
	end
	handlePcall = function(p281, p282, p283)
		local v773 = p283 or ""

		if not p281 then
			warn(debug.traceback("[" .. tostring(v773) .. "] Pcall Error: " .. tostring(p282)))
		end
	end
	task.spawn(function()
		handlePcall(pcall(function()
			local Materials = LocalPlayer2:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CraftingTable"):WaitForChild("Materials")

			handlePcall(pcall(hookItemCount, Materials:WaitForChild("GemAmount"), "Gems"), "GemItemCountHook")
			handlePcall(pcall(hookItemCount, Materials:WaitForChild("WoodAmount"), "Wood"), "WoodItemCountHook")
			handlePcall(pcall(hookItemCount, Materials:WaitForChild("ScrapAmount"), "Scraps"), "ScrapsItemCountHook")
		end), "CoreItemCountHook")
	end)

	local Items = Workspace_:WaitForChild("Items")
	local t65 = {}

	local function v777()
		for _, v in ipairs(t65) do
			v:Disconnect()
		end

		table.clear(t65)
	end

	processItem = function(p284)
		if not p284 or not p284.Parent then
			return
		end

		if shouldIgnore(p284) then
			return
		end

		pcall(function()
			p284.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
		end)

		local t66 = {}
		local t67 = {}
		local t68 = {}

		if not isFuel(p284) then
			if isScrap(p284) then
				table.insert(t68, p284)
			end
		elseif isLog(p284) then
			table.insert(t67, p284)
		else
			table.insert(t66, p284)
		end

		if #t66 + #t67 + #t68 == 0 then
			return
		end

		if shared.VoidDev then
			local print_ = print
			local v784 = ("Processing Item: %* | Type: %*"):format(p284.Name, isFuel(p284) and "Fuel" or isLog(p284) and "Log" or isScrap(p284) and "Scrap" or "Unknown")

			print_(v784)
		end

		task.spawn(function()
			if #t66 > 0 then
				pcall(function()
					ScriptAutoItemHandler_.Functions.BringItems("Fuel", t66, true, true, nil, t64.Fire())
				end)
			end

			if #t67 > 0 then
				pcall(function()
					ScriptAutoItemHandler_.Functions.BringItems("Log", t67, true, true, nil, t64.Fire())
				end)
			end

			if #t68 > 0 then
				pcall(function()
					ScriptAutoItemHandler_.Functions.BringItems("Scrap", t68, true, true, nil, t64.Workbench())
				end)
			end

			task.wait(0.5)
		end)
	end
	v751 = function()
		pcall(function()
			task.cancel(newTask)
		end)
		newTask = task.spawn(function()
			(function()
				for R, R in ipairs(Items:GetChildren()) do
					task.spawn(pcall, processItem, R)
				end
			end)()
		end)
	end
	v752 = function()
		v777()
		u750()
		table.insert(t65, Items.ChildAdded:Connect(function(child)
			task.defer(processItem, child)
		end))
		ScriptAutoItemHandler_.Functions.Alert("Item watcher started (auto bring with ULTRA + height offset)")

		local thread = task.spawn(function()
		end)

		task.spawn(function()
		end)

		local thread2 = task.spawn(function()
			repeat
				v751()
				task.wait(10)
			until lib.Unloaded

			if lib.Unloaded then
				v777()
			end
		end)

		u750 = function()
			local function v789()
				task.cancel(thread2)
			end

			pcall(v789)
			pcall(function()
				task.cancel(thread)
			end)
		end
	end
end

voidwareInternal.Functions.TakeDiamond = function(p285)
	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeDiamonds"):FireServer(unpack({ p285 }))
end

if changedFrom == "Wind" then
	t8.Main:AddLeftGroupbox("Update Focused", "ghost")
end

local u790

do
	local function u791()
	end
	local function u792()
	end

	local parts = tostring("11"):split("")
	local v794, v795

	if parts[1] == "1" then
		v794 = t8.Main:AddLeftGroupbox("Day Farm", "sun")
		v795 = t8.Main:AddLeftGroupbox("Auto Stronghold", "castle")
	else
		local obj2

		obj2 = setmetatable({}, {
			__index = function()
				return obj2
			end,
			__call = function()
				return obj2
			end
		})
		v794 = obj2
		v795 = obj2
	end

	voidwareInternal.Events.WhitelistEvent:SetCooldown(0):ArgCheck(false)
	;(tostring(parts[2]) == "1" and v24 or task.spawn)(function()
		if tostring(parts[2]) ~= "1" then
			while true do
				task.wait(1)

				if u678 then
					break
				elseif lib.Unloaded then
					break
				end
			end
		end

		if lib.Unloaded then
			return
		end

		local v797 = v794:AddLabel("🌅 Day Statistics")

		local function v798()
			return workspace:GetAttribute("StoryDayCounter") or "?"
		end
		local function v799()
			return workspace:GetAttribute("RealDayCounter") or "?"
		end
		local function v800()
			return workspace:GetAttribute("Biome") or "Unknown"
		end
		local function v801()
			return workspace:GetAttribute("CultistAttackDay") and "⚔️ Yes" or "🕊️ No"
		end
		local function v802()
			return workspace:GetAttribute("SecondsLeft") or 0
		end
		local function v803()
			return workspace:GetAttribute("State") or "?"
		end
		local function v804()
			return workspace:GetAttribute("Weather") or "?"
		end

		local t69 = {
			["📅 Day"] = v798(),
			["🗓️ Real Day"] = v799(),
			["🕒 Cycle"] = v803(),
			["🕒 Time"] = v802(),
			["⚔️ Cultist Attack"] = v801(),
			["🌦️ Weather"] = v804(),
			["��������������������������������������� Biome"] = v800()
		}

		local function v806()
			local t70 = {}

			for k, v in pairs(t69) do
				table.insert(t70, string.format("%s: %s", k, tostring(v)))
			end

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v797:SetDesc(table.concat(t70, "\n"))
			else
				v797:SetText(table.concat(t70, "\n"))
			end
		end
		local function v810(p286, p287)
			if t69[p286] then
				t69[p286] = p287
				v806()

				return
			end

			warn("[updateDesc] Invalid key:", p286)
		end
		local function v811(p288)
			return string.format("%02is", p288 % 60)
		end
		local function v812(p289)
			return string.format("%02im %02is", p289 / 60 % 60, p289 % 60)
		end
		local function v813()
			local v814 = v803()
			local v815 = v802()
			local t71 = {
				["📅 Day"] = v798(),
				["🗓️ Real Day"] = v799()
			}

			t71[(v814 == "Day" and "☀️" or "🌙") .. " Cycle"] = v814
			t71["🕒 Time"] = v815 < 60 and v811(v815) or v812(v815)
			t71["⚔️ Cultist Attack"] = v801()
			t71["🌦️ Weather"] = v804()
			t71["🌍 Biome"] = v800()
			t69 = t71
			v806()
		end

		pcall(function()
			v806()

			for _, v in {
				"StoryDayCounter",
				"Biome",
				"CultistAttackDay",
				"SecondsLeft",
				"State",
				"Weather"
			}, nil, nil do
				lib:GiveSignal(workspace:GetAttributeChangedSignal(v):Connect(v813))
			end
		end)

		local v819

		if changedFrom == "Wind" then
			v819 = v794:AddLabel("Day Farm Status")
		end

		local n26 = 0
		local t72 = {
			"◰",
			"◳",
			"◲",
			"◱"
		}
		local t73 = {
			"✦",
			"✧",
			"✦",
			"✧"
		}

		local function v823()
			n26 = n26 % #t72 + 1

			return t72[n26]
		end
		local function v824()
			n26 = n26 % #t73 + 1

			return t73[n26]
		end
		local function v825(p290, p291)
			local v826 = p291 or 30
			local v827 = math.floor(p290 / 100 * v826)
			local v828 = v826 - v827
			local s3 = ""

			for i = 1, v827 do
				if i == v827 and p290 < 100 then
					s3 ..= "▓"
				elseif i < v827 * 0.3 then
					s3 ..= "█"
				elseif i < v827 * 0.6 then
					s3 ..= "▓"
				else
					s3 ..= "▒"
				end
			end

			if v828 > 0 then
				s3 ..= string.rep("░", v828)
			end

			return s3
		end
		local function u831(p292, p293, p294)
			if changedFrom ~= "Wind" then
				return
			end

			local t74 = {
				{
					icon = "🗺️",
					title = "MAP EXPLORATION",
					desc = "Scanning terrain and revealing hidden areas",
					color = "🔵"
				},
				{
					icon = "🧒",
					title = "RESCUE KIDS",
					desc = "Locating and retrieving lost children",
					color = "🟡"
				},
				{
					icon = "🔄",
					title = "SECONDARY SWEEP",
					desc = "Ensuring no child is left behind",
					color = "🟠"
				},
				{
					icon = "🛏️",
					title = "BASE CONSTRUCTION",
					desc = "Deploying shelter infrastructure",
					color = "🟣"
				},
				{
					icon = "⚡",
					title = "LIGHTNING PROTECTION",
					desc = "Places Lightning Rods",
					color = "🔴"
				},
				{
					icon = "🥘 ",
					title = "Crock Pot",
					desc = "Automating food supply",
					color = "🟤"
				},
				{
					icon = "🧹 ",
					title = "Map Cleanup",
					desc = "Cleans up the map",
					color = "⚪"
				},
				{
					icon = "✅",
					title = "MISSION COMPLETE",
					desc = "All objectives accomplished!",
					color = "🟢"
				}
			}
			local v833 = v824()
			local v834 = "\n" .. string.format("    ║  %s  ✨ DAY FARM | Voidware ✨  %s  ║\n", v833, v833)
			local v835 = (p292 - 1) / #t74 * 100

			if p294 and p292 <= #t74 then
				v835 = (p292 - 1) / #t74 * 100 + p294 / #t74
			end

			local v836 = v834 .. string.format("    │ OVERALL PROGRESS: %s %3d%% │\n", v825(v835, 30), math.floor(v835))

			for i, v in ipairs(t74) do
				if i < p292 then
					v836 = (v836 .. string.format("    %s ✓ %s  %s\n", v.color, v.icon, v.title)) .. string.format("        └─ %s ✓\n\n", v.desc)
				elseif i == p292 then
					v836 = (v836 .. string.format("    │ %s %s %s  %s\n", v823(), v.color, v.icon, v.title)) .. string.format("    │ ├─ %s\n", v.desc)

					if p293 then
						v836 ..= string.format("    │ ├─ Status: %s\n", p293)
					end

					if p294 then
						v836 ..= string.format("    │ └─ Progress: %s %3d%%\n", v825(p294, 35), math.floor(p294))
					end
				else
					v836 = (v836 .. string.format("    ○ %s  %s\n", v.icon, v.title)) .. string.format("        └─ %s\n\n", v.desc)
				end
			end

			local v839 = v836 .. "    ────────────────────────────────────────────────────────\n"
			local v840 = v839 .. string.format("    Status: %s  |  Step: %d/%d  |  Time: %s\n", p292 <= #t74 and "🟢 RUNNING" or "✅ COMPLETE", math.min(p292, #t74), #t74, os.date("%H:%M:%S"))

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v819:SetDesc(v840)
			else
				v819:SetText("Autofarm Status \n " .. tostring(v840))
			end
		end

		local t75 = {
			translation = {
				DinoKid = "Lost Child",
				KoalaKid = "Lost Child4",
				KrakenKid = "Lost Child2",
				SquidKid = "Lost Child3"
			},
			tracker = {
				DinoKid = false,
				KoalaKid = false,
				KrakenKid = false,
				SquidKid = false
			},
			locations = {}
		}

		local function v842(...)
			if shared.AUTOFARM_DEBUG_MODE then
				print("[LostKidsDebug]:", ...)
			end
		end
		local function v843()
			for k in pairs(t75.translation) do
				local ok, result = pcall(function()
					return workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("MissingKids") and workspace.Map.MissingKids:GetAttribute(k)
				end)

				t75.locations[k] = ok and result or nil
			end
		end
		local function v847()
			for k in pairs(t75.tracker) do
				local Map = workspace:FindFirstChild("Map")
				local MissingKidTracker = Map and Map:FindFirstChild("Campground") and Map.Campground:FindFirstChild("NoticeBoard") and Map.Campground.NoticeBoard:FindFirstChild("MissingKidTracker") and Map.Campground.NoticeBoard.MissingKidTracker:FindFirstChild(tostring(k))

				t75.tracker[k] = MissingKidTracker and MissingKidTracker:GetAttribute("Found") or false
			end
		end
		local function v851()
			local Inventory = LocalPlayer:WaitForChild("Inventory")

			for _, child in pairs(Inventory:GetChildren()) do
				if not string.find(child.Name, "Sack") then
					continue
				end

				v842("Found sack:", child.Name)

				return child
			end

			v842("No sack found")

			return nil
		end
		local function v855(p295)
			ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer("FireAllClients", p295)
		end
		local function v856(p296)
			local v857 = v851()

			assert(v857 ~= nil, "sack not found :c")
			v855(v857)
			v842("Invoking RequestBagStoreItem for:", p296.Name)
			ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("RequestBagStoreItem"):InvokeServer(v857, p296)
		end
		local function v858()
			return LocalPlayer:FindFirstChild("ItemBag") and #LocalPlayer.ItemBag:GetChildren() or 0
		end
		local function v859(p297)
			local v860 = v851()

			assert(v860 ~= nil, "sack not found :c")
			v842("Dropping item:", p297.Name)
			p297:SetAttribute("LastOwner", LocalPlayer.UserId)
			p297:SetAttribute("LastDropTime", time())
			p297:PivotTo(LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(1, 0, -3))
			p297.Parent = workspace:FindFirstChild("Items") or workspace
			ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("RequestBagDropItem"):FireServer(v860, p297, v858() <= 1)
		end
		local function v861(p298)
			if not p298 then
				return
			end

			p298.HoldDuration = 0

			if typeof(p298.InputHoldBegin) == "function" then
				p298:InputHoldBegin()
				v842("Triggered ProximityPrompt:", p298.Name)
			else
				v842("No InputHoldBegin on prompt:", p298.Name)
			end
		end
		local function v862(p299)
			if not p299 then
				return
			end

			local Head = p299:FindFirstChild("Head")

			if Head and Head:FindFirstChild("ProximityAttachment") then
				if not Head.ProximityAttachment:FindFirstChild("ProximityInteraction") then
					v842("Storing via store_item() for:", p299.Name)
					v856(p299)

					return
				end

				v842("Using proximity prompt to store:", p299.Name)
				v861(Head.ProximityAttachment.ProximityInteraction)
			else
				v842("Storing via store_item() for:", p299.Name)
				v856(p299)
			end
		end
		local function v864(p300)
			if workspace:FindFirstChild("Map") then
				if workspace.Map:FindFirstChild("Characters") then
					local v865 = workspace.Map.Characters:FindFirstChild(p300)

					if v865 then
						return v865
					end
				end
			end

			if LocalPlayer:FindFirstChild("ItemBag") then
				local v866 = LocalPlayer.ItemBag:FindFirstChild(p300)

				if v866 then
					return v866
				end
			end

			return nil
		end
		local function v867()
			local MainFire = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Campground") and workspace.Map.Campground:FindFirstChild("MainFire")

			if not MainFire then
				v842("MainFire not found")

				return
			end

			LocalPlayer.Character:PivotTo((MainFire:GetPrimaryPartCFrame() and MainFire:GetPrimaryPartCFrame() or MainFire.PrimaryPart and MainFire.PrimaryPart.CFrame) + Vector3.new(0, 15, 0))
		end
		local function v869(p301)
			if not p301 then
				return
			end

			if LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
					LocalPlayer.Character:PivotTo(p301)

					return
				end
			end

			v842("Player character missing; cannot teleport")
		end
		local function v870(p302)
			local v871 = v864(p302)

			if not v871 then
				v842("tp_to_kid: kid not found in world or bag:", p302)

				return false
			end

			if v871.Parent == LocalPlayer.ItemBag then
				v842(p302, "is already in bag.")

				return true
			end

			if v871:GetPrimaryPartCFrame() then
				LocalPlayer.Character:PivotTo(v871:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
			else
				local PrimaryPart = v871.PrimaryPart

				if not PrimaryPart then
					v842("kid model has no primary part:", p302)

					return false
				end

				LocalPlayer.Character:PivotTo(PrimaryPart.CFrame + Vector3.new(0, 5, 0))
			end

			v842("Teleported to kid:", p302)

			return true
		end
		local function v873(p303, p304)
			pcall(v843)

			local v874 = t75.locations[p303]
			local cFrame

			if typeof(v874) == "Vector3" then
				cFrame = CFrame.new(v874)
			elseif typeof(v874) == "CFrame" then
				cFrame = v874
			else
				local MissingKids = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("MissingKids")
				local v877 = MissingKids and MissingKids:FindFirstChild(p303)

				if v877 then
					if v877:IsA("BasePart") then
						cFrame = v877.CFrame
					elseif v877.PrimaryPart then
						cFrame = v877.PrimaryPart.CFrame
					elseif v877.GetPrimaryPartCFrame then
						pcall(function()
							cFrame = v877:GetPrimaryPartCFrame()
						end)
					end
				end
			end

			if not cFrame then
				v842("No usable saved location found for", p303, "- cannot force teleport.")

				return false
			end

			v842("Attempting backup teleports to find missing", p303, "(", p304, ")")

			local v878 = false

			for i = 1, 30 do
				local cFrame2 = CFrame.new(cFrame.Position + Vector3.new(math.random(-10, 10), 5, math.random(-10, 10)))

				v869(cFrame2)
				v842(string.format("[Attempt %d/30] Teleported near backup location for %s", i, p304))
				task.wait(0.3)

				local Characters = workspace:FindFirstChild("Characters") and workspace.Characters:FindFirstChild(p304) or workspace:FindFirstChild("Items") and workspace.Items:FindFirstChild(p304)

				if Characters and Characters:FindFirstChild("HumanoidRootPart") then
					v842("Kid has spawned in workspace:", p304)
					LocalPlayer.Character:PivotTo(Characters:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
					task.wait(0.5)
					v862(Characters)
					v878 = true

					break
				end
			end

			if v878 then
				return v878
			end

			if not (LocalPlayer:FindFirstChild("ItemBag") and LocalPlayer.ItemBag:FindFirstChild(p304)) then
				v842("Failed to find", p304, "after 30 teleports around backup location.")

				return false
			end

			v842(p304, "was already in sack after attempts.")

			return true
		end

		local t76 = {
			SEARCH = 1,
			KIDS = 2,
			REPEAT_KIDS = 3,
			BEDS = 4,
			LIGHTNING = 5,
			CROCKPOT = 6,
			CLEANUP = 7,
			FINAL = 8
		}
		local AUTOFARM_IGNORED_STEPS = shared.AUTOFARM_IGNORED_STEPS or {}

		local function v884(p305)
			local REPEAT_KIDS = p305 and t76.REPEAT_KIDS or t76.KIDS

			u831(REPEAT_KIDS, "Initializing rescue operation...", 0)

			if table.find(AUTOFARM_IGNORED_STEPS, REPEAT_KIDS) then
				u831(REPEAT_KIDS, "[SKIPPED]", 100)

				return
			end

			task.wait(0.5)
			v843()
			v847()
			v842("Starting retrieval routine for missing kids...")

			local n27 = 0
			local n28 = 0

			for _, v in pairs(t75.tracker) do
				if not v then
					n27 += 1
				end
			end

			for k, v in pairs(t75.tracker) do
				local v892 = t75.translation[k]

				if v892 then
					if v then
						v842("Skipping", k, "->", v892, "because it was already found.")
					else
						n28 += 1

						local v893 = n28 / math.max(n27, 1) * 100

						u831(REPEAT_KIDS, string.format("Rescuing: %s", v892), v893)
						v842("Processing:", k, "->", v892, " FoundTracker:", tostring(v))

						local v894 = v864(v892)

						if v894 then
							v842("Kid present (world or bag):", v894.Name)

							if v894.Parent == LocalPlayer.ItemBag then
								v842("Kid already in bag:", v892)
							else
								v842("Teleporting to kid and trying to store:", v892)
								v870(v892)
								task.wait(0.8)

								local v895 = v864(v892)

								if not v895 or v895.Parent == LocalPlayer.ItemBag then
									v842("Kid already stored after teleport or disappeared:", v892)
								else
									v862(v895)
									task.wait(0.8)
								end
							end
						else
							v842("Kid not found normally. Attempting forceful retrieval for:", k)

							if not v873(k, v892) then
								v842("Failed to retrieve", v892, "after force attempts.")
							end
						end
					end
				else
					v842("No translation/name for", k, "- skipping")
				end
			end

			u831(REPEAT_KIDS, "Returning rescued kids to camp...", 100)
			v842("Attempting to teleport to fire and drop collected kids...")
			v867()
			task.wait(1.4)

			if LocalPlayer:FindFirstChild("ItemBag") then
				for _, child in pairs(LocalPlayer.ItemBag:GetChildren()) do
					if type(child.Name) == "string" and string.find(child.Name, "Lost Child") then
						v842("Dropping at fire:", child.Name)
						v859(child)
						task.wait(0.8)
					end
				end
			else
				v842("No ItemBag found on player; nothing to drop.")
			end

			u831(REPEAT_KIDS, "All kids safely returned!", 100)
			v842("Retrieval routine complete.")
			task.wait(1)
		end

		local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
		local Inventory = LocalPlayer:WaitForChild("Inventory")
		local t77 = {}

		local function v901(p306, p307)
			local BEDS = t76.BEDS

			local function v903(p308)
				for _, v in p306, nil, nil do
					if v.id == nil or v.id ~= p308 then
						continue
					end

					return v
				end

				return {}
			end

			for i = 1, 5 do
				for _, v in p306, nil, nil do
					if not v.ignore and not v.bought and (v.gem == nil or not (voidwareInternal.Store.Gems < v.gem)) and (v.wood == nil or not (voidwareInternal.Store.Wood < v.wood)) then
						if v.gear == nil or not (voidwareInternal.Store.Scraps < v.gear) then
							v.bought = true
							t77[tostring(v.item)] = true
							RemoteEvents.CraftItem:InvokeServer(v.item)
						end
					end
				end
			end

			task.wait(0.5)

			if not p307 then
				u831(BEDS, "Preparing bed placement...", 20)
			end

			local function v909(p309)
				RemoteEvents.EquipItemHandle:FireServer("FireAllClients", p309)
			end

			local t78 = {
				{
					item = "Old Bed Blueprint",
					cframe = CFrame.new(5.24, 3.2, 23.57)
				},
				{
					item = "Good Bed Blueprint",
					cframe = CFrame.new(12.17, 3.4, 37.38)
				},
				{
					item = "Regular Bed Blueprint",
					cframe = CFrame.new(-2.73, 3.2, 35.47)
				},
				{
					item = "Giant Bed Blueprint",
					cframe = CFrame.new(-6.47, 3.3, 20.27)
				}
			}

			for i, v in ipairs(t78) do
				local VItem = Inventory:FindFirstChild(v.item)

				if VItem then
					local v918 = 20 + i / #t78 * 80

					if not p307 then
						u831(BEDS, string.format("Placing bed %d/%d", i, #t78), v918)
					end

					v909(VItem)
					RemoteEvents.RequestPlaceStructure:InvokeServer(VItem, {
						Valid = true,
						CFrame = v.cframe,
						Position = v.cframe.Position
					}, CFrame.new())
					task.wait(1)
				end
			end
		end
		local function v919(p310, p311)
			local LIGHTNING = t76.LIGHTNING

			local function v921(p312)
				for _, v in p310, nil, nil do
					if v.id == nil then
						continue
					end

					if v.id == p312 then
						return v
					end
				end

				return {}
			end

			for i = 1, 5 do
				for _, v in p310, nil, nil do
					if not v.ignore and not v.bought and (v.gem == nil or not (voidwareInternal.Store.Gems < v.gem)) and (v.wood == nil or not (voidwareInternal.Store.Wood < v.wood)) and (v.gear == nil or not (voidwareInternal.Store.Scraps < v.gear)) then
						v.bought = true
						t77[tostring(v.item)] = true
						RemoteEvents.CraftItem:InvokeServer(v.item)
					end
				end
			end

			task.wait(0.5)

			if not p311 then
				u831(LIGHTNING, "Preparing lightning protection placement...", 20)
			end

			local function v927(p313)
				RemoteEvents.EquipItemHandle:FireServer("FireAllClients", p313)
			end

			local t83 = {
				{
					item = "Lightning Rod Blueprint",
					cframe = CFrame.new(11.3, 1.3, -22.4)
				},
				{
					item = "Lightning Rod Blueprint",
					cframe = CFrame.new(-9, 1, -12)
				},
				{
					item = "Lightning Rod Blueprint",
					cframe = CFrame.new(-12.536, 1.2, 22.6)
				}
			}

			for i, v in ipairs(t83) do
				local VItem = Inventory:FindFirstChild(v.item)

				if VItem then
					local v935 = 20 + i / #t83 * 80

					if not p311 then
						u831(LIGHTNING, string.format("Placing Lightning Rod %d/%d", i, #t83), v935)
					end

					v927(VItem)
					RemoteEvents.RequestPlaceStructure:InvokeServer(VItem, {
						Valid = true,
						CFrame = v.cframe,
						Position = v.cframe.Position
					}, CFrame.new())
					task.wait(1)
				end
			end
		end
		local function v936(p314, p315)
			local CROCKPOT = t76.CROCKPOT

			if p314.wood ~= nil and voidwareInternal.Store.Wood < p314.wood then
				return
			end

			if p314.gear ~= nil and voidwareInternal.Store.Scraps < p314.gear then
				return
			end

			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("CraftItem"):InvokeServer("Crock Pot")

			local CrockPotBlueprint = Inventory:FindFirstChild("Crock Pot Blueprint")

			if CrockPotBlueprint then
				if not p315 then
					u831(CROCKPOT, "Placing Crockpot", 20)
				end

				local t87 = {
					CrockPotBlueprint,
					{
						Valid = true,
						CFrame = CFrame.new(31.1170654296875, 3.174515962600708, 24.953088760375977, 0.31138080358505249, 0, 0.95028519630432129, 0, 1, 0, -0.95028519630432129, 0, 0.31138080358505249),
						Position = vector.create(31.1170654296875, 1.0745160579681396, 24.953088760375977)
					},
					CFrame.new(0, 0, 0, 0.31138080358505249, 0, 0.95028519630432129, 0, 1, 0, -0.95028519630432129, 0, 0.31138080358505249)
				}

				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(t87))
				task.wait(1)

				if not p315 then
					u831(CROCKPOT, "Teleporting food", 50)
				end

				t61.CROCKPOT_FUNCTION()
			end
		end

		local u940

		local function checkFireAutoFarmGroup(p316, p317)
			local SEARCH = t76.SEARCH

			if p316 ~= nil then
				u831 = p316
				AUTOFARM_IGNORED_STEPS = {}
			end

			local v943 = voidwareInternal.Functions.GetFireStatus()

			u831(SEARCH, "Checking fire status [" .. tostring(v943) .. "/100]")

			if v943 < 100 then
				u831(SEARCH, "Opening all chests...")
				pcall(function()
					if not Toggles.AutoChestToggle then
						return
					end

					if Toggles.AutoChestToggle.Value then
						Toggles.AutoChestToggle:SetValue(false)
					end

					Toggles.AutoChestToggle:SetValue(true)
					task.wait(0.5)
					Toggles.AutoChestToggle:SetValue(false)
					task.wait(5)
				end)

				local u944 = false

				u831(SEARCH, "Initiating map exploration")
				pcall(function()
				end)

				local v945 = math.rad(360)
				local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return
				end

				local vector3 = Vector3.new(0, HumanoidRootPart.Position.Y + 45, 0)

				local function v948(p318, p319)
					local CFrame_ = HumanoidRootPart.CFrame

					for i = 1, p319 do
						if u944 or revealStopped then
							return
						end

						HumanoidRootPart.CFrame = CFrame_:Lerp(p318, i / p319)
						RunService.Heartbeat:Wait()
					end
				end
				local function v951()
					local n29 = 50
					local n30 = 0
					local v954 = math.floor(16)
					local n31 = 0

					while n29 <= 800 and not u944 do
						for i = 1, 35 do
							if u944 then
								break
							end

							local v957 = n30 + i / 35 * v945
							local v958 = vector3 + Vector3.new(math.cos(v957) * n29, 0, math.sin(v957) * n29)

							v948(CFrame.lookAt(v958, v958 + Vector3.new(-math.sin(v957), 0, math.cos(v957))), 10, 0.001)
							task.wait(0.001)
						end

						n29 += 50
						n30 += v945 / 2
						n31 += 1
						u831(SEARCH, string.format("Scanning sector %d/%d", n31, v954), n31 / v954 * 100)
					end

					if not u944 or p317 then
						u831(SEARCH, "Map fully revealed!", 100)
					else
						u831(SEARCH, "Map reveal canceled due to excessive pauses.", 100)
					end
				end

				voidwareInternal.Functions.CHECK_FIRE_STOP_FUNCTION = function()
					u944 = true
				end

				if not table.find(AUTOFARM_IGNORED_STEPS, SEARCH) or p317 then
					v951()
					task.wait(1)
					voidwareInternal.Functions.CHECK_FIRE_STOP_FUNCTION = nil
				else
					u831(SEARCH, "[SKIPPED]", 100)
				end
			end
		end

		voidwareInternal.Functions.CheckFireAutoFarmGroup = checkFireAutoFarmGroup

		local thread
		local u960

		local function v961()
			LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
			pcall(voidwareInternal.Functions.BringItems, "Fuel", t15, nil, nil, nil, handlers.Fire() + Vector3.new(0, 10, 0))
		end

		u791 = function()
			pcall(function()
				task.cancel(thread)
			end)

			local function v962()
				task.cancel(u960)
			end

			pcall(v962)
			pcall(function()
				u940:Disconnect()
				u940 = nil
			end)
			thread = task.spawn(function()
				if u678 then
					task.spawn(function()
						pcall(function()
							voidwareInternal.Functions.Alert2("Entity Godmode", "Entity Godmode enabled by Auto Farm ✅", 3)

							local ClientTriggerNPCAttack = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("ClientTriggerNPCAttack")

							if ClientTriggerNPCAttack then
								ClientTriggerNPCAttack:Destroy()
							end

							local NPCProjectileDamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("NPCProjectileDamagePlayer")

							if NPCProjectileDamagePlayer then
								NPCProjectileDamagePlayer:Destroy()
							end
						end)
					end)
				end

				v752()
				pcall(function()
					if Toggles.AutoChopTrees and not Toggles.AutoChopTrees.Value then
						Toggles.AutoChopTrees:SetValue(true)
					end
				end)
				checkFireAutoFarmGroup()
				v961()
				task.spawn(pcall, v751)
				task.wait(3)
				v884(false)
				task.wait(1)
				v884(true)
				task.wait(1)
				u831(t76.BEDS, "Crafting beds...", 0)
				v901({
					{
						item = "Crafting Bench 2",
						wood = 5,
						id = 1
					},
					{
						item = "Crafting Bench 3",
						wood = 15,
						id = 2,
						required = 1
					},
					{
						item = "Crafting Bench 4",
						wood = 30,
						gear = 20,
						gem = 2,
						id = 3,
						required = 2
					},
					{
						item = "Old Bed",
						wood = 20
					},
					{
						item = "Regular Bed",
						gear = 5,
						required = 1
					},
					{
						item = "Good Bed",
						wood = 10,
						gear = 10,
						required = 2
					},
					{
						item = "Giant Bed",
						wood = 30,
						gear = 20,
						gem = 1,
						required = 3
					},
					{
						item = "Crock Pot",
						wood = 15,
						gear = 10,
						ignore = true
					}
				})
				u831(t76.BEDS, "All beds placed successfully!", 100)
				task.wait(1)
				u831(t76.LIGHTNING, "Crafting Lightning Rods", 0)
				v919({
					{
						item = "Lightning Rod",
						id = 1,
						gear = 8
					},
					{
						item = "Lightning Rod",
						id = 2,
						gear = 8
					},
					{
						item = "Lightning Rod",
						id = 3,
						gear = 8
					}
				})
				u831(t76.LIGHTNING, "All Lightning Rods placed successfully!", 100)
				task.wait(1)
				u831(t76.CROCKPOT, "Buying crockpot", 10)
				v936({
					item = "Crock Pot",
					wood = 15,
					gear = 10,
					ignore = true
				})
				u831(t76.CROCKPOT, "Done ✅", 100)
				task.wait(1)
				u831(t76.CLEANUP, "Cleaning up big trees..", 50)
				t61.CLEANUP_BIG_TREES()
				u831(t76.CLEANUP, "Cleaned up all big trees!", 100)
				task.wait(1)
				pcall(function()
					if Toggles.AutoCampfireToggle and Toggles.AutoCampfireToggle.Value then
						Toggles.AutoCampfireToggle:SetValue(false)
					end
				end)
				pcall(function()
					if Toggles.AutoScrapLogsToggle and Toggles.AutoScrapLogsToggle.Value then
						Toggles.AutoScrapLogsToggle:SetValue(false)
					end
				end)
				pcall(function()
					if Toggles.AutoScrapGearsToggle and Toggles.AutoScrapGearsToggle.Value then
						Toggles.AutoScrapGearsToggle:SetValue(false)
					end
				end)
				pcall(function()
					if Toggles.AutoChopTrees and Toggles.AutoChopTrees.Value then
						Toggles.AutoChopTrees:SetValue(false)
					end
				end)
				pcall(function()
					if Toggles.AutoChestToggle.Value then
						Toggles.AutoChestToggle:SetValue(false)
					end
				end)
				pcall(function()
					workspace.Map.Boundaries.Fog:Destroy()
					game:GetService("Lighting").Sky:Destroy()
				end)
				pcall(function()
					u750()
				end)
				u831(t76.FINAL, "Mission accomplished! 🎉", 100)
				voidwareInternal.Functions.Alert("Auto Farm finished :D", 10)
				task.spawn(u792)
				voidwareInternal.Functions.Alert2("Auto Stronghold", "Enabled by Auto Farm ✅", 10)

				if u678 then
					voidwareInternal.Functions.Alert2("Entity Godmode", "Entity Godmode enabled by Auto Farm ✅", 3)

					local ClientTriggerNPCAttack = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("ClientTriggerNPCAttack")

					if ClientTriggerNPCAttack then
						ClientTriggerNPCAttack:Destroy()
					end

					local NPCProjectileDamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("NPCProjectileDamagePlayer")

					if NPCProjectileDamagePlayer then
						NPCProjectileDamagePlayer:Destroy()
					end
				end

				pcall(function()
					if not Toggles.AutoEat.Value then
						Toggles.AutoEat:SetValue(true)
						voidwareInternal.Functions.Alert2("Day Farm", "Enabled Auto Eat ✅", 3)
					end
				end)
				thread = nil
				shared.AUTO_FARM_TASK = nil
			end)
			shared.AUTO_FARM_TASK = thread
		end

		local t88 = {
			SEARCH = "Map Exploration",
			KIDS = "Children Rescue",
			REPEAT_KIDS = "Children Rescue v2",
			BEDS = "Buy 3 beds",
			LIGHTNING = "Buy 3 Lightning Rods",
			CROCKPOT = "Buy Crockpot",
			CLEANUP = "Clean up the Map"
		}
		local v968 = v794
		local AddDropdown = v794.AddDropdown

		local function v970()
			local t89 = {}

			for k, v in t76, nil, nil do
				if tostring(k) ~= "FINAL" then
					k = t88[tostring(k)] or k
					t89[v] = tostring(k)
				end
			end

			return t89
		end

		AddDropdown(v968, "SkippedStepsAutoFarm", {
			Text = "Skipped Steps",
			Values = v970(),
			Default = {},
			Multi = true
		}):OnChanged(function()
			local Value = Options.SkippedStepsAutoFarm and Options.SkippedStepsAutoFarm.Value or {}
			local t90 = {}

			for _, v in Value, nil, nil do
				local v978 = t76[tostring(v)]

				if not v978 then
					for k, v3 in t88, nil, nil do
						if v3 == tostring(v) then
							v = tostring(k)
							v978 = t76[tostring(v)]

							break
						end
					end
				end

				if v978 then
					table.insert(t90, t76[tostring(v)])
				end
			end

			AUTOFARM_IGNORED_STEPS = t90
		end)
		v794:AddButton("Start Day Farm", u791)
		v794:AddButton("Stop Find Task", function()
			pcall(function()
				task.cancel(thread)
			end)

			local function v981()
				task.cancel(u960)
			end

			pcall(v981)
			pcall(function()
				if Toggles.AutoChestToggle.Value then
					Toggles.AutoChestToggle:SetValue(false)
				end
			end)
			pcall(function()
				u750()
			end)
			pcall(function()
				u940:Disconnect()
				u940 = nil
			end)

			for _, v in t76, nil, nil do
				u831(v, "[Auto Farm Stopped]", 100)
			end

			u960 = nil
			thread = nil
			v961()
		end)

		local function v984(p320)
			return string.format("%02is", p320 % 60)
		end
		local function v985(p321)
			return string.format("%02im %02is", p321 / 60 % 60, p321 % 60)
		end
		local function v986(p322, p323, p324)
			if u790 ~= nil and u790:FindFirstChild("Functional") then
				if u790:FindFirstChild("Functional"):GetAttribute("OpenTime") ~= nil then
					if tonumber(u790:FindFirstChild("Functional"):GetAttribute("OpenTime")) ~= nil then
						local v987 = tonumber(u790:FindFirstChild("Functional"):GetAttribute("OpenTime"))

						if p322 then
							return v987
						end

						if p323 then
							v987 -= workspace:GetServerTimeNow()
						end

						if p324 then
							return v987
						end

						if v987 < 60 then
							return v985(v987)
						end

						return v985(v987)
					end
				end
			end

			if p322 then
				return workspace:GetServerTimeNow() + 10000000
			end

			return "[Stronghold not found yet :c]"
		end

		local v988 = v795:AddLabel("Stronghold Statistics")
		local t91 = {
			Tracking = "❌",
			Status = "[Stronghold not found yet :c]",
			Level = "[Stronghold not found yet :c]",
			["Time till open"] = tostring(v986())
		}

		local function v990()
			local v991 = string.format("Tracking: %s\nStatus: %s\nLevel: %s\nTime till open: %s", t91.Tracking, t91.Status, t91.Level, t91["Time till open"])

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v988:SetDesc(v991)
			else
				v988:SetText("Autofarm Status \n " .. tostring(v991))
			end
		end

		local BindableEvent2 = Instance.new("BindableEvent")

		local function v993(p325, p326)
			if t91[p325] == nil then
				warn("[updateDesc] Invalid key:", p325)

				return
			end

			if t91[p325] ~= p326 then
				BindableEvent2:Fire(p325, p326)
			end

			t91[p325] = p326
			v990()
		end

		v990()

		local v994 = v795:AddLabel("Auto Stronghold Status")

		if changedFrom == "Wind" or changedFrom == "WindUI" then
			v994:SetDesc("Waiting...")
		else
			v994:SetText("Waiting...")
		end

		local n32 = 0
		local t92 = {
			"◰",
			"◳",
			"◲",
			"◱"
		}
		local t93 = {
			"✦",
			"✧",
			"✦",
			"✧"
		}

		local function v998()
			n32 = n32 % #t92 + 1

			return t92[n32]
		end
		local function v999()
			n32 = n32 % #t93 + 1

			return t93[n32]
		end
		local function v1000(p327, p328)
			local v1001 = p328 or 30
			local v1002 = math.floor(p327 / 100 * v1001)
			local v1003 = v1001 - v1002
			local s4 = ""

			for i = 1, v1002 do
				if i == v1002 and p327 < 100 then
					s4 ..= "▓"
				elseif i < v1002 * 0.3 then
					s4 ..= "█"
				elseif i < v1002 * 0.6 then
					s4 ..= "▓"
				else
					s4 ..= "▒"
				end
			end

			if v1003 > 0 then
				s4 ..= string.rep("░", v1003)
			end

			return s4
		end

		local t94 = {
			{
				icon = "🗺️",
				title = "STRONGHOLD SEARCH",
				desc = "Finding the location of the stronghold",
				color = "🔵"
			},
			{
				icon = "✅",
				title = "MISSION COMPLETE",
				desc = "All objectives accomplished!",
				color = "🟢"
			}
		}

		local function v1007(p329, p330, p331)
			pcall(function()
				if not Toggles.KillAuraToggle.Value then
					Toggles.KillAuraToggle:SetValue(true)
				end
			end)

			local v1008 = v999()
			local v1009 = "\n" .. string.format("    ║  %s  🦌 AUTO STRONGHOLD | Voidware - LIVE OPERATIONS 🔥  %s  ║\n", v1008, v1008)
			local v1010 = (p329 - 1) / #t94 * 100

			if p331 and p329 <= #t94 then
				v1010 = (p329 - 1) / #t94 * 100 + p331 / #t94
			end

			local v1011 = v1009 .. string.format("    │ OVERALL PROGRESS: %s %3d%% │\n", v1000(v1010, 30), math.floor(v1010))

			for i, v in ipairs(t94) do
				if i < p329 then
					v1011 = (v1011 .. string.format("    %s ✓ %s  %s\n", v.color, v.icon, v.title)) .. string.format("        └─ %s ✓\n\n", v.desc)
				elseif i == p329 then
					v1011 = (v1011 .. string.format("    │ %s %s %s  %s\n", v998(), v.color, v.icon, v.title)) .. string.format("    │ ├─ %s\n", v.desc)

					if p330 then
						v1011 ..= string.format("    │ ├─ Status: %s\n", p330)
					end

					if p331 then
						v1011 ..= string.format("    │ └─ Progress: %s %3d%%\n", v1000(p331, 35), math.floor(p331))
					end
				else
					v1011 = (v1011 .. string.format("    ○ %s  %s\n", v.icon, v.title)) .. string.format("        └─ %s\n\n", v.desc)
				end
			end

			local v1014 = (v1011 .. "    ────────────────────────────────────────────────────────\n") .. string.format("    Status: %s  |  Step: %d/%d  |  Time: %s\n", p329 <= #t94 and "🟢 RUNNING" or "✅ COMPLETE", math.min(p329, #t94), #t94, os.date("%H:%M:%S"))

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v994:SetDesc(v1014)
			else
				v994:SetText("Auto Stronghold Status \n " .. tostring(v1014))
			end
		end
		local function v1015(p332)
			local t95 = {
				"FireAllClients",
				p332:WaitForChild("Functional"):WaitForChild("EntryDoors"),
				true
			}

			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("ToggleDoor"):FireServer(unpack(t95))
		end
		local function v1017(p333)
			Functional = p333:WaitForChild("Functional")

			for _, v in Functional:GetChildren() do
				if string.find(v.Name, "EnemyWave") and v:FindFirstChild("Wave1") then
					local TriggerZone = v:FindFirstChild("Wave1"):FindFirstChild("TriggerZone")

					if TriggerZone ~= nil and TriggerZone:FindFirstChildOfClass("TouchTransmitter") then
						TriggerZone.Size = Vector3.new(1000, 2048, 2048)

						local Position = LocalPlayer.Character.HumanoidRootPart.Position

						LocalPlayer.Character:PivotTo(CFrame.new(TriggerZone.Position) + Vector3.new(0, 10, 0))
						task.wait(0.3)
						LocalPlayer.Character:PivotTo(CFrame.new(Position) + Vector3.new(0, 10, 0))
					end
				end
			end
		end
		local function v1022()
			LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
			pcall(voidwareInternal.Functions.BringItems, "Fuel", t15, nil, nil, nil, handlers.Fire() + Vector3.new(0, 10, 0))
		end
		local function v1023(p334, p335)
			if not p334 then
				if not workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
					return
				end
			end

			if p334 then
				if not workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
					workspace.Items:WaitForChild("Stronghold Diamond Chest")
				end
			end

			repeat
				task.wait()
			until workspace.Items:FindFirstChild("Stronghold Diamond Chest").PrimaryPart ~= nil

			local vector3 = p335 and Vector3.new(0, 10, 0) or Vector3.new(50, 80, -5)

			LocalPlayer.Character:PivotTo(workspace.Items["Stronghold Diamond Chest"]:GetPrimaryPartCFrame() + vector3)

			local StrongholdDiamondChest = workspace.Items:FindFirstChild("Stronghold Diamond Chest")

			if not StrongholdDiamondChest then
				return
			end

			if StrongholdDiamondChest:GetAttribute("LocalOpened") then
				return
			end
		end
		local function v1026()
			if not u790 then
				return
			end

			local ok = pcall(function()
				LocalPlayer.Character:PivotTo(CFrame.new(workspace.Map.Landmarks.Stronghold.Building.Floor3.Part.Position) + Vector3.new(0, 60, 0))
			end)

			if not ok then
				LocalPlayer.Character:PivotTo(u790:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
			end
		end
		local function v1029()
			local Diamond = workspace.Items:FindFirstChild("Diamond")

			if not Diamond then
				return
			end

			voidwareInternal.Functions.TakeDiamond(Diamond)
		end
		local function v1031()
			local StrongholdDiamondChest = workspace.Items:FindFirstChild("Stronghold Diamond Chest")

			if not StrongholdDiamondChest then
				return
			end

			if StrongholdDiamondChest:GetAttribute("Locked") then
				return
			end

			if StrongholdDiamondChest:GetAttribute("LocalOpened") then
				return
			end

			v1023(nil, true)
			voidwareInternal.Functions.OpenChest(StrongholdDiamondChest, true)
			task.delay(0.5, function()
				for i = 1, 10 do
					v1029()
					task.wait(0.1)
				end

				task.spawn(function()
					pcall(function()
						game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("InsideToggle"):FireServer(false)
					end)
				end)
				pcall(v1022)
			end)
		end
		local function v1034()
			pcall(function()
				local Status = t91.Status

				if string.find(Status, "✅") then
					v1015(u790)
					task.wait(0.5)
					v1017(u790)
					task.spawn(v1026, true)
				elseif string.find(Status, "❌") then
					voidwareInternal.Functions.Alert("Waiting for next Stronghold wave [Level: " .. tostring(t91.Level) .. "]", 15)
					voidwareInternal.Functions.Alert("Next wave in " .. tostring(t91["Time till open"]), 15)
					pcall(v1022)
				end
			end)
			pcall(function()
				lib:GiveSignal(BindableEvent2.Event:Connect(function(p336, p337)
					if p336 == "Status" then
						if string.find(p337, "✅") then
							v1015(u790)
							task.wait(0.5)
							v1017(u790)
							task.spawn(v1026, true)
						elseif string.find(p337, "❌") then
							voidwareInternal.Functions.Alert("Waiting for next Stronghold wave [Level: " .. tostring(t91.Level) .. "]", 15)
							voidwareInternal.Functions.Alert("Next wave in " .. tostring(t91["Time till open"]), 15)
							pcall(v1022)
						end
					end
				end))
			end)
			task.spawn(function()
				local ok, result = pcall(function()
					repeat
						task.wait(1)
						pcall(v1029)
						pcall(v1031)
						v993("Tracking", u790 ~= nil and u790:FindFirstChild("Functional") and "✅" or "❌")
						v993("Time till open", u790 ~= nil and u790:FindFirstChild("Functional") and tostring(v986(nil, true)) or "[Stronghold not found yet :c]")
						v993("Level", u790 ~= nil and u790:FindFirstChild("Functional") and u790:FindFirstChild("Functional"):GetAttribute("Level") or "[Stronghold not found yet :c]")

						local v1038 = v993
						local s5 = "Status"
						local Functional_ = u790 ~= nil and u790:FindFirstChild("Functional")

						if Functional_ then
							Functional_ = v986(true) - workspace:GetServerTimeNow() <= 0 and "✅ [Opened!]" or "❌ [Not open :c]"
						end

						v1038(s5, Functional_ or "[Stronghold not found yet :c]")
					until lib.Unloaded
				end)

				if not ok then
					warn(result)
				end
			end)
		end

		local u1041 = false

		u792 = function()
			if changedFrom == "Wind" or changedFrom == "WindUI" then
				pcall(function()
					local v1042 = lib

					if v1042._win then
						for k, tab in pairs(v1042._win.TabModule.Tabs) do
							if tab.Title == "Auto Stronghold" then
								v1042._win:SelectTab(k)

								break
							end
						end
					end
				end)
			end

			pcall(function()
				task.cancel(shared.AUTO_STRONGHOLD_TASK)
			end)

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v994:SetDesc("Waiting...")
			else
				v994:SetText("Waiting...")
			end

			shared.AUTO_STRONGHOLD_TASK = task.spawn(function()
				collection("Stronghold", function(p338, p339)
					u790 = p339
					table.insert(p338, p339)
				end)
				v1007(1, "Searching...", 10)

				if not (u790 or voidwareInternal.Functions.CheckFireAutoFarmGroup == nil) then
					task.spawn(voidwareInternal.Functions.CheckFireAutoFarmGroup, v1007, true)
				end

				while true do
					task.wait(1)

					if u790 ~= nil then
						break
					elseif lib.Unloaded then
						break
					end
				end

				if voidwareInternal.Functions.CHECK_FIRE_STOP_FUNCTION then
					pcall(voidwareInternal.Functions.CHECK_FIRE_STOP_FUNCTION)
				end

				v1007(1, "Found Stronghold ✅", 100)
				v1034()

				if not u1041 then
					u1041 = true
					v795:AddButton("Teleport to Stronghold", v1026)
					v795:AddButton("Teleport to Camp", function()
						LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
					end)
				end

				task.wait(1)
				v1007(2, "Mission accomplished! 🎉", 100)
			end)
		end
		v795:AddButton("Enable Auto Stronghold", function()
			u792()
		end)
		v795:AddButton("Stop Auto Stronghold Task", function()
			pcall(function()
				task.cancel(shared.AUTO_STRONGHOLD_TASK)
			end)

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v994:SetDesc("Waiting...")
			else
				v994:SetText("Waiting...")
			end
		end)
	end)
end

do
	local v1045 = t8.Main:AddLeftGroupbox("Auto Collect", "baggage-claim")

	v1045:AddToggle("AutoCollectFlowers", {
		Text = "Auto Pickup Flowers",
		Default = false
	}):OnChanged(function(p340)
		if p340 then
			task.spawn(function()
				repeat
					task.wait(1)

					if not u636 and #voidwareInternal.Flowers > 3 then
						PickupFlowers("AutoCollectFlowers")
					end
				until lib.Unloaded or not Toggles.AutoCollectFlowers.Value
			end)
		elseif u636 then
			pcall(u636)
		end
	end)
	v1045:AddToggle("AutoCollectGoldStacks", {
		Text = "Auto Collect Coin Stacks",
		Default = false
	}):OnChanged(function(p341)
		if p341 then
			task.spawn(function()
				repeat
					task.wait(1)

					if not u655 and #voidwareInternal.CoinStacks > 3 then
						CollectGoldStacks("AutoCollectGoldStacks")
					end
				until lib.Unloaded or not Toggles.AutoCollectGoldStacks.Value
			end)
		elseif u655 then
			pcall(u655)
		end
	end)
end

local v1046 = t8.Main:AddLeftGroupbox("Auto Open Seed Boxes", "boxes")

openbox = function(p342)
	return v220.InteractionHandler.AttemptPlantSeeds(p342)
end
v1046:AddToggle("AutoOpenSeedBox", {
	Text = "Auto Open Seed Boxes",
	Default = false
}):OnChanged(function(p343)
	if p343 then
		local t96 = {}

		for _, child in pairs(workspace.Items:GetChildren()) do
			if child.Name == "Seed Box" and child.ClassName == "Model" and child.PrimaryPart ~= nil then
				table.insert(t96, child)
			end
		end

		if #t96 > 0 then
			voidwareInternal.Functions.Alert("Opening " .. tostring(#t96) .. " seed boxes!")

			local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()

			for _, v in pairs(t96) do
				LocalPlayer.Character:PivotTo(v:GetPrimaryPartCFrame())
				openbox(v)
				openbox(v)
				task.wait(0.1)
			end

			LocalPlayer.Character:PivotTo(primaryPartCFrame)
		end

		voidwareInternal.Connections.AutoPlantBoxes = workspace:WaitForChild("Items").ChildAdded:Connect(function(R)
			if not Toggles.AutoOpenSeedBox.Value then
				return
			end

			if R.Name == "Seed Box" and R.ClassName == "Model" and R.PrimaryPart ~= nil then
				local m = LocalPlayer.Character:GetPrimaryPartCFrame()

				LocalPlayer.Character:PivotTo(R:GetPrimaryPartCFrame())
				openbox(R)
				openbox(R)
				LocalPlayer.Character:PivotTo(m)
			end
		end)
	elseif voidwareInternal.Connections.AutoPlantBoxes then
		pcall(function()
			voidwareInternal.Connections.AutoPlantBoxes:Disconnect()
			voidwareInternal.Connections.AutoPlantBoxes = nil
		end)
	end
end)
getMethod = function()
	local Value = Options.BringMethodValue and Options.BringMethodValue.Value or "New"

	if Value == "Ultra Fast" then
		return "ULTRA"
	end

	if Value == "Fast" then
		return "FAST"
	end

	return Value
end

do
	local v1055 = t8.Main:AddLeftGroupbox("Auto Chest", "inbox")

	v1055:AddDropdown("AutoChestLocation", {
		Text = "Bring Location",
		Values = {
			"Player",
			"Workbench"
		},
		Default = "Player"
	})
	v1055:AddDropdown("AutoChestMode", {
		Text = "Loot Mode",
		Values = {
			"Simple",
			"Safe"
		},
		Default = "Safe"
	})
	v1055:AddSlider("AutoChestRadius", {
		Text = "Loot Radius",
		Default = 5,
		Min = 3,
		Max = 10,
		Rounding = 1
	})
	v1055:AddSlider("AutoChestDelay", {
		Text = "Chest Delay (sec)",
		Default = 0.1,
		Min = 0.05,
		Max = 1,
		Rounding = 2
	})
	v1055:AddButton("Open All Chests (no tp)", function()
		for _, chest in pairs(voidwareInternal.Chests) do
			if chest and chest:IsA("Model") and chest.PrimaryPart and not voidwareInternal.Functions.IsChestOpened(chest) then
				voidwareInternal.Functions.OpenChest(chest, true)
				task.wait(0.1)
			end
		end
	end, "Opens all chests without teleporting to them")
	v1055:AddToggle("AutoChestToggle", {
		Text = "Enabled",
		Default = false
	}):OnChanged(function(p344)
		if p344 then
			task.wait()

			local primaryPartCFrame

			if LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
					if Options.AutoChestLocation.Value == "Player" then
						primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
					elseif Options.AutoChestLocation.Value == "Workbench" then
						primaryPartCFrame = handlers.Workbench
					end

					task.spawn(function()
						while Toggles.AutoChestToggle.Value and not lib.Unloaded do
							local Character = LocalPlayer.Character
							local Humanoid = Character and Character:FindFirstChild("Humanoid")

							if not Humanoid or Humanoid.Health <= 0 then
								voidwareInternal.Functions.Alert("Player died, disabling AutoChest", 3)
								Toggles.AutoChestToggle:SetValue(false)

								break
							end

							if Options.AutoChestMode.Value == "Simple" then
								for _, chest in pairs(voidwareInternal.Chests) do
									if not chest or not chest:IsA("Model") or not chest.PrimaryPart or voidwareInternal.Functions.IsChestOpened(chest) then
										continue
									end

									voidwareInternal.Functions.LootChest_Simple(chest, primaryPartCFrame, tonumber(Options.AutoChestRadius.Value))
									task.wait(Options.AutoChestDelay.Value)

									if not Toggles.AutoChestToggle.Value then
										break
									end
								end
							elseif Options.AutoChestMode.Value == "Safe" then
								for _, chest in pairs(voidwareInternal.Chests) do
									if chest and chest:IsA("Model") and chest.PrimaryPart then
										if not voidwareInternal.Functions.IsChestOpened(chest) then
											voidwareInternal.Functions.Alert("[Auto Chest]: Looting " .. tostring(chest), 1)
											voidwareInternal.Functions.OpenChest(chest)
											task.wait(0.1)
										end
									end
								end

								task.wait(1)
								voidwareInternal.Functions.CollectItems(primaryPartCFrame, tonumber(Options.AutoChestRadius.Value))
							end

							task.wait(1)
						end
					end)

					return
				end
			end

			voidwareInternal.Functions.Alert("Player not alive, cannot start AutoChest!", 3)
			Toggles.AutoChestToggle:SetValue(false)

			return
		else
			local primaryPartCFrame

			if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
				if Options.AutoChestLocation.Value == "Player" then
					primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
				elseif Options.AutoChestLocation.Value == "Workbench" then
					primaryPartCFrame = handlers.Workbench
				end

				if primaryPartCFrame then
					LocalPlayer.Character:PivotTo(primaryPartCFrame)
				end
			end
		end
	end)
	voidwareInternal.Functions.SafePivot = function(p345, p346)
		pcall(function()
			if p345:IsA("Model") then
				p345:PivotTo(p346)
			elseif p345:IsA("BasePart") then
				p345.CFrame = p346
			end
		end)
	end
	voidwareInternal.Functions.GetPosition = function(p347)
		if p347:IsA("Model") then
			local ok, result = pcall(function()
				return p347:GetPivot()
			end)

			if ok and result then
				return result.p
			end

			local BasePart = p347:FindFirstChildWhichIsA("BasePart", true)

			if BasePart then
				return BasePart.Position
			end
		elseif p347:IsA("BasePart") then
			return p347.Position
		end

		return nil
	end
	voidwareInternal.Functions.GetCFrame = function(p348)
		if p348:IsA("Model") then
			local ok, result = pcall(function()
				return p348:GetPivot()
			end)

			if ok and result then
				return result
			end

			local BasePart = p348:FindFirstChildWhichIsA("BasePart", true)

			if BasePart then
				return BasePart.CFrame
			end
		elseif p348:IsA("BasePart") then
			return p348.CFrame
		end

		return nil
	end
	voidwareInternal.Functions.LootChest_Simple = function(p349, p350, p351)
		voidwareInternal.Functions.Alert("[Auto Chest]: Looting " .. tostring(p349), 1)

		local LocalPlayer2 = game:GetService("Players").LocalPlayer
		local HumanoidRootPart = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		local CFrame_ = HumanoidRootPart.CFrame

		getMethod()

		if p349.PrimaryPart then
			HumanoidRootPart.CFrame = p349.PrimaryPart.CFrame + Vector3.new(0, 20, 0)
			voidwareInternal.Functions.OpenChest(p349)
			task.wait(0.1)
		end

		local ItemDrop = p349:FindFirstChild("ItemDrop")

		if ItemDrop and ItemDrop:IsA("BasePart") then
			for _, child in ipairs(workspace.Items:GetChildren()) do
				if not child.Name:lower():find("chest") then
					local v1078 = voidwareInternal.Functions.GetPosition(child)

					if v1078 and (v1078 - ItemDrop.Position).Magnitude <= p351 then
						pcall(function()
							game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(child)
						end)
						task.wait(0.1)
						voidwareInternal.Functions.SafePivot(child, p350)
						HumanoidRootPart.CFrame = CFrame_
						voidwareInternal.Functions.StopDrag(child)
					end
				end
			end
		end

		HumanoidRootPart.CFrame = CFrame_
	end
	voidwareInternal.Functions.CollectItems = function(p352, p353)
		local LocalPlayer2 = game:GetService("Players").LocalPlayer
		local HumanoidRootPart = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		local CFrame_ = HumanoidRootPart.CFrame
		local RequestStartDraggingItem = game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem

		getMethod()

		for _, child in ipairs(workspace.Items:GetChildren()) do
			if not child.Name:lower():find("chest") and (child:IsA("Model") or child:IsA("BasePart")) then
				local v1085 = voidwareInternal.Functions.GetPosition(child)

				if v1085 then
					local v1086
					local huge = math.huge

					for _, child2 in ipairs(workspace.Items:GetChildren()) do
						if child2:IsA("Model") then
							if child2.Name:lower():find("chest") then
								local ItemDrop = child2:FindFirstChild("ItemDrop")

								if ItemDrop and ItemDrop:IsA("BasePart") then
									local Magnitude = (v1085 - ItemDrop.Position).Magnitude

									if Magnitude < huge then
										v1086 = ItemDrop
										huge = Magnitude
									end
								end
							end
						end
					end

					if v1086 and huge <= p353 then
						local v1092 = voidwareInternal.Functions.GetCFrame(child)

						if v1092 then
							HumanoidRootPart.CFrame = v1092 * CFrame.new(0, 3, 0)
							task.wait(0.05)
							pcall(function()
								RequestStartDraggingItem:FireServer(child)
							end)
							task.wait(0.2)
							HumanoidRootPart.CFrame = CFrame_ * CFrame.new(0, 3, 0)
							task.spawn(function()
								voidwareInternal.Functions.SafePivot(child, p352)
								voidwareInternal.Functions.StopDrag(child)
							end)
							task.wait(0.1)
						end
					end
				end
			end
		end
	end
end

do
	voidwareInternal.Functions.CreateSliderInputMiddleware = function(p354, p355)
		local metaName = p355.metaName
		local name = p355.name
		local default = p355.default
		local t97 = {}
		local obj2 = setmetatable({
			__listeners = {},
			Value = 0
		}, {
			__index = function(p356, p357)
				if p357 == "OnChanged" then
					local function v1098(p358, p359)
						table.insert(p358.__listeners, p359)
						p359(p358.Value)
					end

					return v1098
				end

				if p357 ~= "SetValue" then
					return
				end

				local function v1099(p360, p361)
					return t97:SetValue(p361)
				end

				return v1099
			end,
			__call = function(p362, p363)
				if not tonumber(p363) then
					voidwareInternal.Functions.Alert("Invalid value for " .. tostring(name))
					p362:SetValue(p362.Value)

					return
				end

				local v1100 = tonumber(p363)

				if p355.max ~= nil and tonumber(p355.max) ~= nil and p355.max < v1100 then
					voidwareInternal.Functions.Alert("Its not recommended for the value to be over " .. tostring(p355.max) .. "!")
				end

				for _, listener in pairs(p362.__listeners) do
					pcall(listener, v1100)
				end
			end
		})

		t97 = p354:AddInput(metaName, {
			Text = name,
			Default = tostring(default)
		}):OnChanged(function(p364)
			obj2(p364)
		end)

		return obj2
	end
end

do
	local v1103 = t8.Main:AddLeftGroupbox("Plant & Build Stuff", "leaf")
	local TweenService2 = game:GetService("TweenService")
	local t98 = {}
	local n33 = 300

	initializeParts = function()
		for i = 1, n33 do
			if n33 <= #t98 then
				break
			end

			local Part = Instance.new("Part")

			Part.Name = "BlueprintVisualizer"
			Part.Size = Vector3.new(2, 0.5, 2)
			Part.Color = Color3.fromRGB(0, 255, 0)
			Part.Material = Enum.Material.Neon
			Part.Anchored = true
			Part.CanCollide = false
			Part.Transparency = 1
			Part.Parent = workspace
			table.insert(t98, Part)
		end
	end
	cleanVisualiser = function(p365)
		for _, v in ipairs(t98) do
			if v then
				if p365 then
					v:Destroy()
				else
					TweenService2:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
						Transparency = 1
					}):Play()
				end
			end
		end

		if p365 then
			t98 = {}
		end
	end
	voidwareInternal.Temp.cleanVisualiser = cleanVisualiser
	movePart = function(p366, p367)
		TweenService2:Create(p366, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
			CFrame = CFrame.new(p367),
			Transparency = 0.3
		}):Play()
	end

	local n34 = 1

	createVisPart = function(p368)
		if n34 > #t98 then
			return
		end

		local v1112 = t98[n34]

		n34 += 1
		movePart(v1112, p368)
	end
	visualisePlacement = function()
		if #t98 == 0 then
			initializeParts()
		end

		cleanVisualiser()
		n34 = 1

		local v1113 = shared.ISE_ACTIVE and voidwareInternal.Functions.ISEFunction ~= nil
		local Value = Options.PlantMethod and Options.PlantMethod.Value or "Circle"
		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if not alecCircle then
			return
		end

		local v1116 = getModelCenter(alecCircle)

		if not v1116 then
			return
		end

		local v1117 = Options.PlantHeight and tonumber(Options.PlantHeight.Value) or 0
		local t99 = {
			X = v1116.X,
			Y = v1116.Y + v1117 + (v1117 < 1 and 1 or 0),
			Z = v1116.Z
		}
		local v1119 = Options.InitialRadius and tonumber(Options.InitialRadius.Value) or 130
		local v1120 = v1119 + 100
		local v1121 = math.pi / (180 / (Options.AngleIncrement and tonumber(Options.AngleIncrement.Value) or 2))
		local v1122 = v1119 * v1121
		local n35 = 0

		if v1113 then
			n35 = tonumber(Options.PlantLimit.Value)
		else
			for _, child in pairs(workspace.Items:GetChildren()) do
				if child.Name == "Sapling" then
					if child:IsA("Model") and child.PrimaryPart then
						n35 += 1
					end
				end
			end
		end

		local v1126 = math.min(n35 > tonumber(Options.PlantLimit.Value) and n35 or tonumber(Options.PlantLimit.Value), n33)
		local n36 = 0

		if Value == "Circle" then
			local v1128 = v1119

			while v1128 <= v1120 and n36 < v1126 do
				for i = 1, math.floor(6.2831853071795862 / v1121) do
					if v1126 <= n36 then
						break
					end

					local v1130 = i * v1121
					local vector3 = Vector3.new(t99.X + v1128 * math.cos(v1130), t99.Y, t99.Z + v1128 * math.sin(v1130))

					n36 += 1
					createVisPart(vector3)
				end

				v1128 += 10
			end
		elseif Value == "Square" then
			local v1132 = v1119

			while v1132 <= v1120 and n36 < v1126 do
				local v1133 = v1132 * 2
				local v1134 = math.max(2, math.floor(v1133 / v1122))

				for i = 1, v1134 do
					if v1126 <= n36 then
						break
					end

					createVisPart(Vector3.new(t99.X - v1132 + (i - 1) / (v1134 - 1) * v1133, t99.Y, t99.Z - v1132))
					n36 += 1
				end

				for i = 1, v1134 - 1 do
					if v1126 <= n36 then
						break
					end

					createVisPart(Vector3.new(t99.X + v1132, t99.Y, t99.Z - v1132 + (i - 1) / (v1134 - 2) * v1133))
					n36 += 1
				end

				for i = v1134, 1, -1 do
					if v1126 <= n36 then
						break
					end

					createVisPart(Vector3.new(t99.X - v1132 + (v1134 - i) / (v1134 - 1) * v1133, t99.Y, t99.Z + v1132))
					n36 += 1
				end

				for i = v1134 - 1, 2, -1 do
					if v1126 <= n36 then
						break
					end

					createVisPart(Vector3.new(t99.X - v1132, t99.Y, t99.Z - v1132 + (v1134 - i) / (v1134 - 2) * v1133))
					n36 += 1
				end

				v1132 += 10
			end
		end
	end
	v1103:AddSlider("InitialRadius", {
		Text = "Plant/Build Radius",
		Default = 130,
		Min = 10,
		Max = 300,
		Rounding = 1
	}):OnChanged(function()
		if Toggles.ShowBlueprint and Toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)
	v1103:AddSlider("AngleIncrement", {
		Text = "Angle Increment",
		Default = 2,
		Min = 1,
		Max = 180,
		Rounding = 1
	}):OnChanged(function()
		if Toggles.ShowBlueprint and Toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)
	v1103:AddSlider("PlantHeight", {
		Text = "Plant Height",
		Default = 0,
		Min = 0,
		Max = 50,
		Rounding = 1
	}):OnChanged(function()
		if Toggles.ShowBlueprint then
			if Toggles.ShowBlueprint.Value then
				cleanVisualiser()
				task.delay(0.1, visualisePlacement)
			end
		end
	end)
	voidwareInternal.Functions.CreateSliderInputMiddleware(v1103, {
		metaName = "PlantLimit",
		name = "Plant/Build Limit",
		default = 250,
		max = 1000
	}):OnChanged(function()
		n33 = tonumber(Options.PlantLimit.Value)

		if Toggles.ShowBlueprint then
			if Toggles.ShowBlueprint.Value then
				cleanVisualiser(true)
				task.delay(0.1, visualisePlacement)
			end
		end
	end)
	n33 = tonumber(Options.PlantLimit.Value)
	v1103:AddToggle("ShowBlueprint", {
		Text = "Show Blueprint",
		Default = false,
		Type = "Checkbox"
	})
	Toggles.ShowBlueprint:OnChanged(function(p369)
		if p369 then
			visualisePlacement()
		else
			cleanVisualiser()
		end
	end)
	v1103:AddDropdown("PlantMethod", {
		Text = "Placement Method",
		Default = "Circle",
		Values = {
			"Circle",
			"Square",
			"One Place"
		},
		Multi = false
	}):OnChanged(function()
		if Toggles.ShowBlueprint and Toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)
	v1103:AddButton("Plant Saplings", function()
		voidwareInternal.Functions.PlantSaplingsSpiral((Options.PlantMethod and Options.PlantMethod.Value or "Circle") == "One Place")
	end)

	local function v1139()
		local Inventory = game.Players.LocalPlayer:WaitForChild("Inventory")
		local v1141 = Options.PlantLimit ~= nil and Options.PlantLimit.Value and tonumber(Options.PlantLimit.Value) or 250

		ensureWallBlueprint = function()
			local t100 = {}

			for _, child in pairs(Inventory:GetChildren()) do
				if (child.Name == "Log Wall Blueprint" or child.Name == "Farm Plot Blueprint") and child.ClassName == "Model" and child.PrimaryPart then
					table.insert(t100, child)

					if v1141 <= #t100 then
						voidwareInternal.Functions.Alert("Limit reached! Stopping the gathering of blueprints...")

						break
					end
				end
			end

			return t100
		end

		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if not alecCircle then
			voidwareInternal.Functions.Alert("AlecCircle not found!", 5)

			return
		end

		local v1146 = getModelCenter(alecCircle)

		if not v1146 then
			voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)

			return
		end

		local v1147 = Options.InitialRadius and Options.InitialRadius.Value and tonumber(Options.InitialRadius.Value)

		v1147 = v1147 or 80

		if v1147 > 80 then
			voidwareInternal.Functions.Alert("Set initial radius to 80 (Max)", 3)
			v1147 = 80
		end

		local v1148 = v1147 + 100

		placeWall = function(p370, p371, p372)
			print("Attempting to place at", p371)

			local t101 = {
				p370,
				{
					Valid = true,
					CFrame = CFrame.new(p371) * p372,
					Position = Vector3.new(p371.X, p371.Y, p371.Z)
				},
				p372
			}
			local response = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(t101))

			if response and response.Success then
				warn(string.format("Placed wall at (%.1f, %.1f, %.1f)", p371.X, p371.Y, p371.Z))
			else
				warn("Failed to place wall: " .. (response and response.Error or "Unknown error"))
			end
		end

		local u1151 = ensureWallBlueprint()

		voidwareInternal.Functions.Alert("Placing " .. tostring(#u1151) .. " blueprints in square...")
		task.spawn(function()
			local v1152 = v1147

			while v1152 <= v1148 and not lib.Unloaded do
				if #u1151 == 0 then
					voidwareInternal.Functions.Alert("No Log Wall Blueprints available!", 5)

					break
				end

				local v1153 = v1152 * 2
				local v1154 = math.floor(v1153 / 10)

				if v1154 < 2 then
					v1154 = 2
				end

				local vector3 = Vector3.new(0, 0, -1)
				local cFrame = CFrame.lookAlong(Vector3.new(0, 0, 0), vector3)

				for i = 1, v1154 do
					local v1158 = v1146.Z - v1152
					local vector32 = Vector3.new(v1146.X - v1152 + (i - 1) / (v1154 - 1) * v1153, v1146.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1158)
					local v1160 = table.remove(u1151, 1)

					if v1160 and v1160.Parent and v1160.PrimaryPart then
						placeWall(v1160, vector32, cFrame)
						task.wait(0.1)

						if #u1151 == 0 then
							u1151 = ensureWallBlueprint()

							if #u1151 == 0 then
								voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

								break
							end
						end
					end
				end

				local vector32 = Vector3.new(1, 0, 0)
				local cFrame2 = CFrame.lookAlong(Vector3.new(0, 0, 0), vector32)

				for i = 1, v1154 - 1 do
					local v1164 = v1146.Z - v1152 + (i - 1) / (v1154 - 2) * v1153
					local vector33 = Vector3.new(v1146.X + v1152, v1146.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1164)
					local v1166 = table.remove(u1151, 1)

					if v1166 and v1166.Parent and v1166.PrimaryPart then
						placeWall(v1166, vector33, cFrame2)
						task.wait(0.1)

						if #u1151 == 0 then
							u1151 = ensureWallBlueprint()

							if #u1151 == 0 then
								voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

								break
							end
						end
					end
				end

				local vector33 = Vector3.new(0, 0, 1)
				local cFrame3 = CFrame.lookAlong(Vector3.new(0, 0, 0), vector33)

				for i = v1154, 2, -1 do
					local v1170 = v1146.Z + v1152
					local vector34 = Vector3.new(v1146.X - v1152 + (v1154 - i) / (v1154 - 1) * v1153, v1146.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1170)
					local v1172 = table.remove(u1151, 1)

					if v1172 and v1172.Parent and v1172.PrimaryPart then
						placeWall(v1172, vector34, cFrame3)
						task.wait(0.1)

						if #u1151 == 0 then
							u1151 = ensureWallBlueprint()

							if #u1151 == 0 then
								voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

								break
							end
						end
					end
				end

				local vector34 = Vector3.new(-1, 0, 0)
				local cFrame4 = CFrame.lookAlong(Vector3.new(0, 0, 0), vector34)

				for i = v1154 - 1, 2, -1 do
					local v1176 = v1146.Z - v1152 + (v1154 - i) / (v1154 - 2) * v1153
					local vector35 = Vector3.new(v1146.X - v1152, v1146.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1176)
					local v1178 = table.remove(u1151, 1)

					if v1178 and v1178.Parent and v1178.PrimaryPart then
						placeWall(v1178, vector35, cFrame4)
						task.wait(0.1)

						if #u1151 == 0 then
							u1151 = ensureWallBlueprint()

							if #u1151 == 0 then
								voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

								break
							end
						end
					end
				end

				v1152 += 10
				task.wait(1)
			end

			if v1148 < v1152 then
				voidwareInternal.Functions.Alert("Reached maximum radius for placing walls!", 5)
			end
		end)
	end
	local function v1179()
		if (Options.PlantMethod and Options.PlantMethod.Value or "Circle") == "Square" then
			v1139()

			return
		end

		local Inventory = game.Players.LocalPlayer:WaitForChild("Inventory")
		local v1181 = Options.PlantLimit ~= nil and Options.PlantLimit.Value and tonumber(Options.PlantLimit.Value) or 250

		ensureWallBlueprint = function()
			local t102 = {}

			for _, child in pairs(Inventory:GetChildren()) do
				if (child.Name == "Log Wall Blueprint" or child.Name == "Farm Plot Blueprint") and child.ClassName == "Model" and child.PrimaryPart then
					table.insert(t102, child)

					if v1181 <= #t102 then
						voidwareInternal.Functions.Alert("Limit reached! Stopping the gathering of blueprints...")

						break
					end
				end
			end

			return t102
		end

		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if not alecCircle then
			voidwareInternal.Functions.Alert("AlecCircle not found!", 5)

			return
		end

		local v1186 = getModelCenter(alecCircle)

		if not v1186 then
			voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)

			return
		end

		local Value = Options.InitialRadius and Options.InitialRadius.Value

		Value = Value and tonumber(Options.InitialRadius.Value) or 80

		if Value > 80 then
			voidwareInternal.Functions.Alert("Set initial radius to 80 (Max)", 3)
			Value = 80
		end

		local v1188 = Value + 100

		placeWall = function(p373, p374, p375)
			print("Attempting to place at", p374)

			local t103 = {
				p373,
				{
					Valid = true,
					CFrame = CFrame.new(p374) * p375,
					Position = vector.create(p374.X, p374.Y, p374.Z)
				},
				p375
			}
			local response = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(t103))

			if response and response.Success then
				warn(string.format("Placed wall at (%.1f, %.1f, %.1f)", p374.X, p374.Y, p374.Z))
			else
				warn("Failed to place wall: " .. (response and response.Error or "Unknown error"))
			end
		end

		local u1191 = ensureWallBlueprint()

		voidwareInternal.Functions.Alert("Placing " .. tostring(#u1191) .. " blueprints...")
		task.spawn(function()
			local v1192 = Value

			while v1192 <= v1188 and not lib.Unloaded do
				if #u1191 == 0 then
					voidwareInternal.Functions.Alert("No Log Wall Blueprints available!", 5)

					break
				end

				local v1193 = math.floor(6.2831853071795862 * v1192 / 10)
				local v1194 = 6.2831853071795862 / v1193

				for i = 1, v1193 do
					local v1196 = i * v1194
					local v1197 = v1186.X + v1192 * math.cos(v1196)
					local v1198 = v1186.Z + v1192 * math.sin(v1196)
					local vector3 = Vector3.new(v1197, v1186.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1198)

					if vector3 then
						local v1200 = table.remove(u1191, 1)

						if v1200 and v1200.Parent and v1200.PrimaryPart then
							local Unit = (Vector3.new(v1197, 0, v1198) - Vector3.new(v1186.X, 0, v1186.Z)).Unit
							local cFrame = CFrame.lookAlong(Vector3.new(0, 0, 0), Unit)

							placeWall(v1200, vector3, cFrame)
							task.wait(0.1)

							if #u1191 == 0 then
								u1191 = ensureWallBlueprint()

								if #u1191 == 0 then
									voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

									break
								end
							end
						end
					else
						voidwareInternal.Functions.Alert(string.format("Invalid ground at (%.1f, %.1f, %.1f)", v1197, v1186.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1198), 3)
					end
				end

				v1192 += 10
				task.wait(1)
			end

			if v1188 < v1192 then
				voidwareInternal.Functions.Alert("Reached maximum radius for placing walls!", 5)
			end
		end)
	end

	v1103:AddButton("Build Log Walls in Circle", function()
		v1179()
	end)
end

local v1203 = t8.Main:AddLeftGroupbox("Bring Settings", "settings")

v1203:AddToggle("UseFreecamForBring", {
	Text = "Use Freecam for Bring Items",
	Default = true
})
v1203:AddToggle("DontStopDrag", {
	Text = "Untouchable by Others",
	Default = false,
	Desc = "Makes the brought items untouchable by other players"
})
v1203:AddDropdown("BringMethodValue", {
	Text = "Bring Method",
	Default = "Ultra Fast",
	Values = {
		"Slow",
		"Fast",
		"Ultra Fast"
	},
	Multi = false
})
v1203:AddDropdown("BringSettingsLocation", {
	Text = "Bring Location",
	Values = {
		"Player",
		"Workbench",
		"Fire"
	},
	Default = "Player"
})
voidwareInternal.Functions.CreateBringSettingsDropdown = function()
end
voidwareInternal.Functions.CreateSliderInputMiddleware(v1203, {
	metaName = "MaxPerItem",
	name = "Max Per Item",
	default = 100,
	max = 500
})
voidwareInternal.Functions.CreateSliderInputMiddleware(v1203, {
	metaName = "BringCooldown",
	name = "Bring Cooldown",
	default = 1,
	max = 10
})
v1203:AddToggle("NoBringLimit", {
	Text = "No Bring Amount Limit",
	Default = false
}):OnChanged(function(p376)
	if p376 then
		voidwareInternal.Functions.Alert("Warning this might result into lag spikes/fps drops!", 3)
	end
end)
voidwareInternal.Functions.CreateSliderInputMiddleware(v1203, {
	metaName = "BringHeight",
	name = "Bring Height",
	default = 20,
	max = 100
})
voidwareInternal.Functions.GetNetworkStatus = function(p377)
	local ok, result = pcall(function()
		if p377.PrimaryPart then
			return isnetworkowner(p377.PrimaryPart)
		end

		return false
	end)
	local v1206 = ok and result

	return v1206
end
voidwareInternal.Functions.RequestDrag = function(p378)
	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(p378)

	local ok, result = pcall(function()
		if p378.PrimaryPart then
			return isnetworkowner(p378.PrimaryPart)
		end

		return false
	end)

	if ok then
		task.spawn(function()
			for i = 1, 30 do
				task.wait(0.1)
				pcall(function()
					game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(p378)
				end)
			end
		end)

		return result
	end

	print(p378, result)

	return true
end
voidwareInternal.Functions.StopDrag = function(p379)
	if Toggles.DontStopDrag ~= nil and Toggles.DontStopDrag.Value then
		return
	end

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(p379)
end

do
	voidwareInternal.Functions.GetBringLocation = function()
		local Value = Options.BringSettingsLocation and Options.BringSettingsLocation.Value

		Value = Value or "Player"

		local v1211

		if Value == "Player" then
			v1211 = LocalPlayer.Character and LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0) or CurrentCamera.CFrame + Vector3.new(0, 10, 0)
		else
			v1211 = handlers[Value]()

			if v1211 then
				v1211 += Vector3.new(0, Options.BringHeight and Options.BringHeight.Value and tonumber(Options.BringHeight.Value) or 0, 0)
			end
		end

		if v1211 then
			return v1211
		end

		voidwareInternal.Functions.Alert("Critical error in finding a location to bring the items â��")
	end
end

do
	translate = function(p380)
		return lib.GetTranslation ~= nil and type(lib.GetTranslation) == "function" and lib:GetTranslation(p380) or p380
	end
end

local u1212

voidwareInternal.Functions.CreateStopButton = function(p381)
	if u1212 then
		pcall(function()
			u1212:Clean()
		end)
	end

	assert(p381 ~= nil and type(p381) == "function", "cancelFunc not set or not 'function'")

	local LocalPlayer2 = Players.LocalPlayer
	local v1214 = t10.new()

	pcall(function()
		for _, v in LocalPlayer2.PlayerGui:GetChildren() do
			if v.Name == "StopButtonGUI" then
				v:Destroy()
			end
		end
	end)

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "StopButtonGUI"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = LocalPlayer2:WaitForChild("PlayerGui")

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 100, 0, 40)
	TextButton.Position = UDim2.new(0.5, 0, 1, -60)
	TextButton.AnchorPoint = Vector2.new(0.5, 1)
	TextButton.Text = translate("Stop")
	TextButton.TextSize = 24
	TextButton.Font = Enum.Font.FredokaOne
	TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	TextButton.BorderSizePixel = 0

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 12)
	UICorner.Parent = TextButton
	TextButton.Parent = ScreenGui

	if not UserInputService.TouchEnabled or UserInputService.MouseEnabled then
		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(0, 24, 0, 24)
		TextLabel.Position = UDim2.new(1, -12, 0, -12)
		TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel.Text = "P"
		TextLabel.TextSize = 18
		TextLabel.Font = Enum.Font.FredokaOne
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0.5, 0)
		UICorner2.Parent = TextLabel
		TextLabel.Parent = TextButton
	end

	u1212 = v1214
	v1214:Add(function()
		pcall(p381)
	end)
	v1214:Add(function()
		pcall(function()
			for _, v in LocalPlayer2.PlayerGui:GetChildren() do
				if v.Name == "StopButtonGUI" then
					v:Destroy()
				end
			end
		end)
	end)
	v1214:Add(TextButton.Activated:Connect(function()
		local ok, result = pcall(function()
			ScreenGui:Destroy()
		end)

		if not ok then
			warn(result)
		end

		v1214:Clean()
		pcall(p381, true)
		u1212 = nil
		pcall(function()
			for _, v in LocalPlayer2.PlayerGui:GetChildren() do
				if v.Name == "StopButtonGUI" then
					v:Destroy()
				end
			end
		end)
		voidwareInternal.Functions.Alert("Process stopped by Stop button!", 3)
	end))
	v1214:Add(UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not (gameProcessed or input.KeyCode ~= Enum.KeyCode.P) then
			pcall(function()
				ScreenGui:Destroy()
			end)
			v1214:Clean()
			pcall(p381, true)
			u1212 = nil
			pcall(function()
				for _, v in LocalPlayer2.PlayerGui:GetChildren() do
					if v.Name == "StopButtonGUI" then
						v:Destroy()
					end
				end
			end)
			voidwareInternal.Functions.Alert("Process stopped by keybind (P)!", 3)
		end
	end))
	v1214:Add(function()
		pcall(function()
			ScreenGui:Destroy()
		end)
	end)

	return v1214
end

local UserInputService2 = game:GetService("UserInputService")
local Players2 = game:GetService("Players")
local RunService2 = game:GetService("RunService")
local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
local RemoteEvents = ReplicatedStorage2:WaitForChild("RemoteEvents")

voidwareInternal.Functions.BringItems = function(p382, p383, p384, p385, p386, p387)
	if cleanup_ then
		cleanup_()
	end

	local LocalPlayer2 = game.Players.LocalPlayer
	local t104 = {}
	local v1237 = tonumber(Options.MaxPerItem and Options.MaxPerItem.Value or 10)

	if p384 or Toggles.NoBringLimit.Value then
		v1237 = math.huge
	end

	local v1238 = tonumber(Options.BringCooldown and Options.BringCooldown.Value or 1) / 10
	local v1239 = p387 or voidwareInternal.Functions.GetBringLocation()

	if not v1239 then
		voidwareInternal.Functions.Alert("Critical error in finding a location to bring the items!", 5)

		local function v1240()
		end

		return v1240
	end

	local Value = Options.BringSettingsLocation and Options.BringSettingsLocation.Value or "Player"
	local v1242 = getMethod()

	if p385 and LocalPlayer2.Character then
		if LocalPlayer2.Character:FindFirstChildOfClass("Humanoid") and LocalPlayer2.Character.Humanoid.Health == 0 then
			voidwareInternal.Functions.Alert("Cannot bring fuel items while dead!", 5)

			local function v1243()
			end

			return v1243
		end
	end

	local t105 = {}

	for _, v in pairs(p383) do
		if voidwareInternal[v] then
			t105[v] = t105[v] or 0

			for _, v3 in pairs(voidwareInternal[v]) do
				if v1237 <= t105[v] then
					break
				end

				if v3 and v3.Parent and v3:IsDescendantOf(workspace) then
					if v3.PrimaryPart and v3:GetAttribute("LockedMessage") == nil then
						t105[v] += 1
						table.insert(t104, v3)
					end
				end
			end
		else
			warn("Not found: " .. tostring(v))
		end
	end

	if #t104 == 0 then
		if not p386 then
			voidwareInternal.Functions.Alert("No items found to bring! Try exploring the map and try again :D", 5)
		end

		local function v1249()
		end

		return v1249
	end

	local HumanoidRootPart = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart and #t104 < 200 then
		if p385 then
			table.sort(t104, function(p388, p389)
				return (tonumber(p388:GetAttribute("BurnFuel")) or 0) > (tonumber(p389:GetAttribute("BurnFuel")) or 0)
			end)
		else
			table.sort(t104, function(p390, p391)
				return (p390.PrimaryPart.Position - HumanoidRootPart.Position).Magnitude < (p391.PrimaryPart.Position - HumanoidRootPart.Position).Magnitude
			end)
		end

		local v1251 = v1237

		if v1251 < #t104 then
			t104 = table.move(t104, 1, v1251, 1, {})
		end
	end

	if not (Options.LogCleanupBatches and Options.LogCleanupBatches.Value) then
	end

	local v1252 = splitIntoBatches(t104, v1242 == "ULTRA" and 10 or 1)
	local u1253
	local u1254 = false
	local n37 = 50
	local n38 = 0.1
	local vector3 = Vector3.new()
	local vector2 = Vector2.new()
	local cFrame = LocalPlayer2.Character and LocalPlayer2.Character:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0)
	local v1260 = t10.new()
	local u1261 = true
	local v1262 = voidwareInternal.Functions.CreateStopButton(function(p392)
		u1261 = false

		if p392 and p386 and type(p386) == "function" then
			pcall(p386)
		end

		v1260:Clean()
	end)

	v1260:Add(function()
		v1262:Clean()
	end)
	EnableFreecam = function()
		if not Toggles.UseFreecamForBring.Value or u1254 then
			return
		end

		u1254 = true
		workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
		workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame
		u1253 = v1260:Add(RunService2.RenderStepped:Connect(function(R)
			local M = Vector3.new((UserInputService2:IsKeyDown(Enum.KeyCode.D) and 1 or 0) - (UserInputService2:IsKeyDown(Enum.KeyCode.A) and 1 or 0), (UserInputService2:IsKeyDown(Enum.KeyCode.E) and 1 or 0) - (UserInputService2:IsKeyDown(Enum.KeyCode.Q) and 1 or 0), (UserInputService2:IsKeyDown(Enum.KeyCode.S) and 1 or 0) - (UserInputService2:IsKeyDown(Enum.KeyCode.W) and 1 or 0))

			vector3 = M * n37

			local y = UserInputService2:GetMouseDelta() * n38

			vector2 = vector2 - Vector2.new(y.X, y.Y)

			local y = math.rad(vector2.X)
			local k = math.clamp(math.rad(vector2.Y), -math.pi / 2, math.pi / 2)
			local s = CFrame.Angles(0, y, 0) * CFrame.Angles(k, 0, 0)

			workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position) * s
			workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame + (s * vector3 * R)
		end))
		UserInputService2.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
		voidwareInternal.Functions.Alert("Freecam enabled for item bringing", 3)
	end
	DisableFreecam = function()
		if not u1254 then
			return
		end

		u1254 = false

		if u1253 then
			u1253:Disconnect()
		end

		workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
		workspace.CurrentCamera.CameraSubject = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("Humanoid") or workspace.CurrentCamera.CameraSubject
		UserInputService2.MouseBehavior = Enum.MouseBehavior.Default
		voidwareInternal.Functions.Alert("Freecam disabled", 3)
	end

	local Character = LocalPlayer2.Character
	local HumanoidRootPart2 = Character and Character:FindFirstChild("HumanoidRootPart")
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

	processBatch = function(p393)
		for _, v in ipairs(p393) do
			if not u1261 or not v or not v.Parent or not v:IsDescendantOf(workspace) or not v.PrimaryPart then
				continue
			end

			if v1242 ~= "ULTRA" and (not HumanoidRootPart2 or not Humanoid) then
				voidwareInternal.Functions.Alert("Player character or humanoid not found!", 3)

				continue
			end

			if v1242 ~= "ULTRA" then
				Humanoid.PlatformStand = true
			end

			local primaryPartCFrame = v:GetPrimaryPartCFrame()
			local v1274 = primaryPartCFrame.Position + Vector3.new(0, 10, 0)

			pcall(function()
				if v1242 ~= "ULTRA" then
					HumanoidRootPart2.CFrame = CFrame.new(v1274)
				end
			end)
			RunService2.Heartbeat:Wait()

			local v1275 = v1242 == "FAST" and {
				0,
				90,
				180,
				270
			} or {
				0,
				45,
				90,
				135,
				180,
				225,
				270,
				315
			}

			if v1242 ~= "ULTRA" then
				for i = 1, 1 do
					for _, v3 in ipairs(v1275) do
						if not u1261 then
							break
						end

						local v1279 = math.rad(v3)
						local vector32 = Vector3.new(math.cos(v1279) * 5, 10, math.sin(v1279) * 5)

						pcall(function()
							HumanoidRootPart2.CFrame = CFrame.new(primaryPartCFrame.Position + vector32)
						end)
						RunService2.Heartbeat:Wait()
					end
				end
			end

			if not u1261 then
				return
			end

			if pcall(function()
				RemoteEvents:WaitForChild("RequestStartDraggingItem"):FireServer(v)
			end) then
				pcall(function()
					if v1242 ~= "ULTRA" then
						HumanoidRootPart2.CFrame = CFrame.new(v1239.Position + Vector3.new(0, 10, 0))
					end
				end)
				RunService2.Heartbeat:Wait()
				pcall(function()
					if not (v1242 ~= "ULTRA" or Value ~= "Player" or p387) then
						local Position = v1239.Position
						local v1282 = #p393
						local v1283 = (table.find(p393, v) or 1) / v1282 * math.pi * 2

						v:PivotTo(CFrame.new(Position + Vector3.new(math.cos(v1283) * 7, 0, math.sin(v1283) * 7)))
					else
						v:PivotTo(v1239)
					end
				end)
				RunService2.Heartbeat:Wait()

				if v1242 ~= "ULTRA" then
					Humanoid.PlatformStand = false
				end

				pcall(voidwareInternal.Functions.StopDrag, v)
			else
				voidwareInternal.Functions.Alert("Failed to drag " .. v.Name, 3)
				Humanoid.PlatformStand = false
			end
		end
	end
	voidwareInternal.Functions.Alert("Bringing " .. #t104 .. " items to " .. tostring(Options.BringSettingsLocation.Value) .. "!", 5)

	if v1242 ~= "ULTRA" then
		EnableFreecam()
	end

	local t106 = {}

	for i, v in ipairs(v1252) do
		t106[i] = coroutine.create(function()
			processBatch(v)
		end)
	end

	for _, v in ipairs(t106) do
		coroutine.resume(v)
	end

	v1260:Add(task.spawn(function()
		for _, v in ipairs(t106) do
			while coroutine.status(v) ~= "dead" do
				task.wait()
			end
		end

		DisableFreecam()

		if LocalPlayer2.Character then
			if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
				pcall(function()
					if v1242 ~= "ULTRA" then
						LocalPlayer2.Character.HumanoidRootPart.CFrame = cFrame
					end
				end)
			end
		end

		pcall(function()
			LocalPlayer2.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
		end)
		u1261 = false
		cleanup_ = nil
		v1260:Clean()
	end))
	cleanup = function()
		u1261 = false
		v1260:Clean()
		DisableFreecam()

		if LocalPlayer2.Character then
			if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
				if LocalPlayer2.Character:FindFirstChildOfClass("Humanoid") then
					pcall(function()
						if v1242 ~= "ULTRA" then
							LocalPlayer2.Character.HumanoidRootPart.CFrame = cFrame
						end

						LocalPlayer2.Character.Humanoid.PlatformStand = false
					end)
				end
			end
		end

		cleanup_ = nil

		if not p386 then
			voidwareInternal.Functions.Alert("Bring Items process stopped!", 3)
		end
	end
	cleanup_ = cleanup

	return cleanup
end

local v1291 = t8.Main:AddLeftGroupbox("Bring Cultists", "person-standing")

voidwareInternal.Functions.CreateCustomDropdown(v1291, "BringCultistDropdown", {
	Text = "Cultist Choice",
	Values = t23,
	Multi = true,
	Default = "ALL_OPTIONS"
})
v1291:AddButton("Bring Cultists", function()
	voidwareInternal.Functions.BringItems("Cultists", Options.BringCultistDropdown.Value)
end)

local v1292 = t8.Main:AddLeftGroupbox("Bring Meteor Items", "asterisk")

voidwareInternal.Functions.CreateCustomDropdown(v1292, "MeteorItemsDropdown", {
	Text = "Items Choice",
	Values = {
		"Raw Obsidiron Ore",
		"Gold Shard",
		"Meteor Shard",
		"Scalding Obsidiron Ingot"
	},
	Multi = true,
	Default = {
		"Raw Obsidiron Ore",
		"Meteor Shard",
		"Scalding Obsidiron Ingot"
	}
})
v1292:AddButton("Bring Meteor Items", function()
	voidwareInternal.Functions.BringItems("MeteorItems", Options.MeteorItemsDropdown.Value)
end)

do
	local v1293 = t8.Main:AddLeftGroupbox("Bring Fuel [BETA]", "flame")

	voidwareInternal.Functions.CreateBringSettingsDropdown(v1293)
	voidwareInternal.Functions.CreateCustomDropdown(v1293, "BringFuelDropdown", {
		Text = "Fuel",
		Values = t15,
		Multi = true,
		Default = {
			"Coal",
			"Biofuel",
			"Oil Barrel",
			"Fuel Canister",
			"Log",
			"Chair"
		}
	})
	v1293:AddButton("Bring Fuel [BETA]", function()
		voidwareInternal.Functions.BringItems("Fuel", Options.BringFuelDropdown.Value, nil, true)
	end)
	v1293:AddButton("Bring Logs [BETA]", function()
		voidwareInternal.Functions.BringItems("Fuel", { "Log" }, true)
	end)
end

do
	local v1294 = t8.Main:AddLeftGroupbox("Bring Food", "carrot")

	voidwareInternal.Functions.CreateBringSettingsDropdown(v1294)

	local v1295 = t16

	pcall(function()
		table.remove(v1295, table.find(v1295, "MedKit"))
		table.remove(v1295, table.find(v1295, "Bandage"))
	end)
	voidwareInternal.Functions.CreateCustomDropdown(v1294, "BringFoodDropdown", {
		Text = "Food",
		Values = v1295,
		Multi = true,
		Default = {
			"Carrot",
			"Apple",
			"Cake"
		}
	})
	v1294:AddButton("Bring Food", function()
		voidwareInternal.Functions.BringItems("Food", Options.BringFoodDropdown.Value)
	end)
end

do
	local v1296 = t8.Main:AddLeftGroupbox("Bring Healing", "cross")

	voidwareInternal.Functions.CreateBringSettingsDropdown(v1296)
	voidwareInternal.Functions.CreateCustomDropdown(v1296, "BringHealingDropdown", {
		Text = "Healing",
		Values = {
			"MedKit",
			"Bandage"
		},
		Multi = true,
		Default = {}
	})
	v1296:AddButton("Bring Healing", function()
		voidwareInternal.Functions.BringItems("Healing", Options.BringHealingDropdown.Value)
	end)
end

local v1297 = t8.Main:AddLeftGroupbox("Bring Gears", "cog")

voidwareInternal.Functions.CreateBringSettingsDropdown(v1297)
voidwareInternal.Functions.CreateCustomDropdown(v1297, "BringGearsDropdown", {
	Text = "Gears",
	Values = t14,
	Multi = true,
	Default = t14
})
v1297:AddButton("Bring Gears", function()
	voidwareInternal.Functions.BringItems("Gears", Options.BringGearsDropdown.Value)
end)

local v1298 = t8.Main:AddLeftGroupbox("Bring Guns & Armor", "biceps-flexed")

voidwareInternal.Functions.CreateBringSettingsDropdown(v1298)
voidwareInternal.Functions.CreateCustomDropdown(v1298, "BringGunsArmorDropdown", {
	Text = "Guns & Armor",
	Values = t17,
	Multi = true,
	Default = {
		"Laser Sword",
		"Raygun",
		"Ice Axe",
		"Ice Sword",
		"Chainsaw",
		"Strong Axe",
		"Good Axe",
		"Spear",
		"Leather Body",
		"Iron Body",
		"Riot Shield"
	}
})
v1298:AddButton("Bring Guns & Armor", function()
	voidwareInternal.Functions.BringItems("Guns & Armor", Options.BringGunsArmorDropdown.Value)
end)

local v1299 = t8.Main:AddLeftGroupbox("Bring Others", "circle-question-mark")

voidwareInternal.Functions.CreateBringSettingsDropdown(v1299)
voidwareInternal.Functions.CreateCustomDropdown(v1299, "BringOthersDropdown", {
	Text = "Others",
	Values = t18,
	Multi = true,
	Default = {
		"Diamond",
		"Gem of the Forest Fragment"
	}
})
v1299:AddButton("Bring Others", function()
	voidwareInternal.Functions.BringItems("Others", Options.BringOthersDropdown.Value)
end)

do
	local v1300 = t8.Main:AddLeftGroupbox("Entity Godmode", "brick-wall-shield")

	v1300:AddButton("Become Invincible", function()
		if not u678 then
			voidwareInternal.Functions.Alert(s1, 3)

			return
		end

		voidwareInternal.Functions.Alert("You are now invincible 🔥", 3)

		local ClientTriggerNPCAttack = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("ClientTriggerNPCAttack")

		if ClientTriggerNPCAttack then
			ClientTriggerNPCAttack:Destroy()
		end

		local NPCProjectileDamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("NPCProjectileDamagePlayer")

		if NPCProjectileDamagePlayer then
			NPCProjectileDamagePlayer:Destroy()
		end
	end, "Makes you unhitable by other entities 🔥")
	v1300:AddToggle("EntityGodmode", {
		Text = "Enabled",
		Default = false
	})
	v1300:AddSlider("HipHeightChanger", {
		Text = "Hip Height Changer",
		Default = 20,
		Min = 1,
		Max = 50,
		Rounding = 1
	})
	Toggles.EntityGodmode:OnChanged(function(p394)
		if p394 then
			voidwareInternal.Functions.Alert("Its recommended for the hip height to be at least 25", 2)
			lib:GiveSignal(LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):GetPropertyChangedSignal("HipHeight"):Connect(function()
				if not Toggles.EntityGodmode or not Toggles.EntityGodmode.Value then
					return
				end

				LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(Options.HipHeightChanger.Value)
			end))
			LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(Options.HipHeightChanger.Value)
		else
			pcall(function()
				task.canel(nil)
			end)
			LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = 0
		end
	end)
	Options.HipHeightChanger:OnChanged(function()
		if not Toggles.EntityGodmode.Value then
			return
		end

		LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(Options.HipHeightChanger.Value)
	end)
end

local t107 = {
	"Small Tree",
	"Snowy Small Tree",
	"Corrupted Small Tree",
	"Fairy Small Tree",
	"Small Apple Tree",
	"Northern Pine",
	"Dead Tree",
	"Small Webbed Tree"
}
local Value = t19

do
	local Aura = t8.Main:AddLeftGroupbox("Aura", "sword")

	Aura:AddToggle("KillAuraToggle", {
		Text = "Kill Aura",
		Default = false
	})
	Aura:AddToggle("IceAuraToggle", {
		Text = "Ice Aura",
		Default = false
	})
	Aura:AddToggle("OreAuraToggle", {
		Text = "Ore Aura",
		Default = false
	})
	Aura:AddToggle("RangeCircleToggle", {
		Text = "Range Circle",
		Default = false
	}):AddColorPicker("RangeCircleColor", {
		Default = Color3.fromRGB(255, 149, 0)
	})

	local MeshPart

	createRangeCircle = function()
		local function v1307()
			MeshPart = Instance.new("MeshPart")
			MeshPart.Name = "RangeCircle"
			MeshPart.MeshId = "rbxassetid://3726303797"
			MeshPart.Color = Color3.fromRGB(255, 255, 255)
			MeshPart.CanCollide = false
			MeshPart.CanQuery = false
			MeshPart.Anchored = true
			MeshPart.Material = Enum.Material.Neon
			MeshPart.Size = Vector3.new(0.7, 0.01, 0.7)
			MeshPart.Parent = CurrentCamera
		end

		local ok = pcall(v1307)

		if not ok then
			pcall(function()
				if MeshPart then
					MeshPart:Destroy()
					MeshPart = nil
				end

				voidwareInternal.Functions.Alert("There was an error creating the circle. Disabling...", 2)
			end)
		end

		return ok, MeshPart
	end

	local t108 = {
		Range = 10,
		RangeType = "Aura",
		Object = MeshPart,
		Color = Color3.fromRGB(255, 255, 255),
		update = function(p395, p396)
			(function()
				if p396 ~= nil and p396 == true and not (p395.Object ~= nil and p395.Object.Parent ~= nil) and not (MeshPart ~= nil and MeshPart.Parent ~= nil) and not CurrentCamera:FindFirstChild("RangeCircle") then
					print("creation")

					local R, s = createRangeCircle()

					if R then
						p395.Object = s
						MeshPart = s
					end
				elseif p396 == false then
					p395.Object = nil
					pcall(function()
						MeshPart:Destroy()
					end)
				else
					p395.Object = p395.Object or CurrentCamera:FindFirstChild("RangeCircle")
					MeshPart = p395.Object
				end

				if not MeshPart then
					return
				end

				p395:colorSync()
				MeshPart.Color = p395.Color
				p395:syncRangeType()
				p395:rangeSync()
				p395:syncLocation(true)
			end)()
		end,
		syncRangeType = function(p397)
			if Toggles.AutoChopTrees and Toggles.AutoChopTrees.Value then
				p397.RangeType = "TreeFarm"
			elseif Toggles.KillAuraToggle and Toggles.KillAuraToggle.Value then
				p397.RangeType = "Aura"
			else
				p397.RangeType = ""
			end
		end,
		syncLocation = function(p398, p399)
			if LocalPlayer.Character == nil then
				return warn("[syncLocation]: Ignoring due to no character!")
			end

			if MeshPart == nil or MeshPart.Parent == nil then
				if not p399 then
					warn("[syncLocation]: Ignoring due to no circle part!")
				end

				return
			end

			local HumanoidRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local Humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")

			if HumanoidRootPart == nil or Humanoid == nil then
				return warn("[syncLocation]: Ignoring due to no hrp/hum!")
			end

			MeshPart.Parent = CurrentCamera
			t51:Tween(MeshPart, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Position = HumanoidRootPart.Position - Vector3.new(0, Humanoid.HipHeight, 0),
				Size = Vector3.new(p398.Range * 0.7, 0.01, p398.Range * 0.7)
			})
		end,
		rangeSync = function(p400)
			if p400.RangeType ~= "TreeFarm" or Options.AutoChopTreesRange == nil then
				if p400.RangeType ~= "Aura" or Options.KillAuraRange == nil then
					p400.Range = 0
				else
					p400.Range = tonumber(Options.KillAuraRange.Value)
				end
			else
				p400.Range = tonumber(Options.AutoChopTreesRange.Value)
			end

			p400.Range /= 3
		end,
		colorSync = function(p401)
			if not Options.RangeCircleColor then
				return
			end

			p401.Color = Options.RangeCircleColor.Value
		end
	}

	voidwareInternal.Other = voidwareInternal.Other or {}
	lib:GiveSignal(RunService2.Heartbeat:Connect(function()
		if Toggles.RangeCircleToggle and Toggles.RangeCircleToggle.Value and MeshPart ~= nil then
			t108:update()
		end
	end))
	lib:GiveSignal(LocalPlayer.CharacterAdded:Connect(function()
		if Toggles.RangeCircleToggle and Toggles.RangeCircleToggle.Value then
			Toggles.RangeCircleToggle:SetValue(false)
			task.wait(1)
			Toggles.RangeCircleToggle:SetValue(true)
		end
	end))
	lib:GiveSignal(LocalPlayer.CharacterRemoving:Connect(function()
		t108:update(false)
	end))
	Toggles.RangeCircleToggle:OnChanged(function(p402)
		t108:update(p402)
	end)
	Aura:AddDropdown("KillauraEntities", {
		Text = "Killaura Targets",
		Values = t19,
		Multi = true,
		Default = t19
	}):OnChanged(function()
		Value = Options.KillauraEntities.Value
	end)
	Aura:AddSlider("KillAuraRange", {
		Text = "Aura Range",
		Default = 200,
		Min = 1,
		Max = 2000,
		Rounding = 1
	})
	Aura:AddToggle("RequireTool", {
		Text = "Require Hand Check",
		Default = false,
		Desc = "If disabled, it will let all Auras to work without you holding any tool 🔥"
	}):OnChanged(function(p403)
		u333 = not p403
	end)
	Aura:AddToggle("AutoTPTargets", {
		Text = "Auto TP to Targets",
		Default = false,
		Desc = "Automatically teleports to targets when they are out of range (200 Studs). \nThis is because the 99 Nights devs patched higher range :c"
	})
	Toggles.OreAuraToggle:OnChanged(function(p404)
		if p404 then
			voidwareInternal.Functions.Alert("Ore Aura Enabled! Make sure to equip a tool", 3)

			local Landmarks = workspace:WaitForChild("Map"):WaitForChild("Landmarks")

			for _, v in Landmarks:GetChildren() do
				(function(R)
					if string.find(string.lower(tostring(R)), "crater") then
						if R.ClassName == "Model" and R.PrimaryPart ~= nil and R:FindFirstChild("OreNodes") and not table.find(voidwareInternal.Craters, R) then
							table.insert(voidwareInternal.Craters, R)
						end
					end
				end)(v)
			end
		else
			voidwareInternal.Functions.Alert("Ore Aura Disabled", 3)
		end
	end)

	local v1318 = t8.Main:AddRightGroupbox("Tree Farm", "pickaxe")

	v1318:AddToggle("AutoChopTrees", {
		Text = "Auto Chop Trees",
		Default = false
	})
	v1318:AddDropdown("AutoChopTreeType", {
		Text = "Auto Chop Tree Type",
		Values = {
			"Small Tree",
			"Dead Tree",
			"Big Tree",
			"Snowy Small Tree",
			"Corrupted Small Tree",
			"Small Apple Tree",
			"Fairy Small Tree",
			"Northern Pine",
			"Small Webbed Tree"
		},
		Multi = true,
		Default = {
			"Small Tree",
			"Snowy Small Tree",
			"Northern Pine",
			"Corrupted Small Tree",
			"Small Apple Tree",
			"Fairy Small Tree",
			"Dead Tree",
			"Small Webbed Tree"
		}
	}):OnChanged(function()
		t107 = Options.AutoChopTreeType.Value
	end)
	v1318:AddSlider("AutoChopTreesRange", {
		Text = "Auto Chop Trees Range",
		Default = 200,
		Min = 1,
		Max = 2000,
		Rounding = 1
	})
	v1318:AddToggle("AutoPlantSaplingsToggle", {
		Text = "Auto Plant Saplings",
		Default = false
	})
	v1318:AddToggle("AutoChopTreesVisualiser", {
		Text = "Chop Status Visualiser",
		Default = true
	})
	Toggles.AutoPlantSaplingsToggle:OnChanged(function(p405)
		if p405 then
			voidwareInternal.Temp.SaplingsConnection = workspace.Items.ChildAdded:Connect(function(R)
				if R.Name == "Sapling" and R.ClassName == "Model" and R.PrimaryPart ~= nil then
					voidwareInternal.Functions.PlantSapling(R)
				end
			end)
			voidwareInternal.Functions.PlantSaplingsSpiral()
		elseif voidwareInternal.Temp.SaplingsConnection then
			pcall(function()
				voidwareInternal.Temp.SaplingsConnection:Disconnect()
			end)
			voidwareInternal.Temp.SaplingsConnection = nil
		end
	end)
end

modifyconstant = function(p406, p407, p408)
	local v1319 = table.find(debug.getconstants(p406), p407)

	if v1319 then
		debug.setconstant(p406, v1319, p408)
	else
		warn("Not found " .. tostring(p407))
	end
end

do
	addModify = function(p409, p410, p411, p412, p413, p414, p415)
		local u1320
		local t109 = {}

		local function v1322(p416)
			if p416 then
				local ok, result = pcall(function()
					return require(p409)
				end)

				if not ok then
					if not p415 then
						voidwareInternal.Functions.Alert("Your executor doesn't support this function :c")
						Toggles[p410]:SetValue(false)

						return
					end

					if p415 == "fishing" then
						local Bar = LocalPlayer.PlayerGui.Interface.FishingCatchFrame.TimingBar.Bar

						t109.BarYScale = Bar.Size.Y.Scale
						t109.BarYOffset = Bar.Size.Y.Offset
						u1320 = function()
							Bar.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, t109.BarYScale, t109.BarYOffset)
						end
						Bar.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, 1, 100)

						return
					end

					if p415 == "taming" then
						local Bar = player.PlayerGui.Interface.TamingFluteFrame.TimingBar.Bar

						t109.BarYScale = Bar.Size.Y.Scale
						t109.BarYOffset = Bar.Size.Y.Offset

						local function v1327()
							Bar.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, t109.BarYScale, t109.BarYOffset)
						end

						u1320 = v1327
						Bar.Size = UDim2.new(bar.Size.X.Scale, bar.Size.X.Offset, 1, 100)

						return
					end
				end

				local ok3, result2 = pcall(modifyconstant, p411(result), p413, p412)

				if not ok3 then
					voidwareInternal.Functions.Alert("Your executor doesn't support this function :c")
					warn("[" .. tostring(p410) .. "]: " .. tostring(result2))
					Toggles[p410]:SetValue(false)

					return
				end
			else
				if p414 then
					return
				end

				if u1320 then
					pcall(u1320)
					u1320 = nil

					return
				end

				local ok, result = pcall(function()
					return require(p409)
				end)

				if not ok then
					return
				end

				pcall(modifyconstant, p411(result), p412, p413)
			end
		end

		return v1322
	end
end

voidwareInternal.Functions.SetBringLocationToPlayer = function()
	pcall(function()
		if Options.BringSettingsLocation and Options.BringSettingsLocation.Value ~= "Player" then
			Options.BringSettingsLocation:SetValue("Player")
		end
	end)
end
voidwareInternal.Functions.EquipClass = function(p417, p418, p419)
	if not p417 then
		return
	end

	local v1332 = p418 or 3

	LocalPlayer:SetAttribute("Class", p417)
	LocalPlayer:SetAttribute("ClassLevel", v1332)

	if p419 then
		voidwareInternal.Functions.Alert("Successfully equipped " .. tostring(p417) .. " class ✅ ", 2)
	end
end

local function v1333()
	return HttpService:GenerateGUID(false):gsub("%W", ""):sub(1, 3):upper()
end

voidwareInternal.Functions.ToggleFlowersCreatorWindow = function()
	local TweenService2 = game:GetService("TweenService")
	local LocalPlayer2 = game:GetService("Players").LocalPlayer
	local t110 = {
		Tween = function(p420, p421, p422, p423)
			local tween = TweenService2:Create(p421, p422, p423)

			tween:Play()

			return tween
		end
	}
	local t111 = {
		["Red Rose"] = "rbxassetid://74850453428265",
		["White Lily"] = "rbxassetid://97449418297003",
		["Yellow Peony"] = "rbxassetid://109537225830309",
		["Blue Orchid"] = "rbxassetid://111883309492014",
		["Pink Tulip"] = "rbxassetid://70630447811145",
		["Purple Carnation"] = "rbxassetid://135701551067511"
	}
	local t112 = {}
	local t113 = {}

	local function v1341(p424, p425, p426)
		task.spawn(function()
			if p425 == true and p424.TextTransparency == 0 then
				t110:Tween(p424, TweenInfo.new(0.1), {
					TextTransparency = 1
				}).Completed:Wait()
			end

			if p426 ~= nil then
				p424.Text = p426
			end

			t110:Tween(p424, TweenInfo.new(0.1), {
				TextTransparency = p425 and 0 or 1
			}).Completed:Wait()
		end)
	end

	local UserInputService3 = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	local UIScale

	local function v1345(p427, p428)
		p427.InputBegan:Connect(function(input)
			if p428 and not p428.Visible then
				return
			end

			if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and (input.Position.Y - p427.AbsolutePosition.Y < 40 or p428) then
				local u1346 = Vector2.new(p427.AbsolutePosition.X - input.Position.X, p427.AbsolutePosition.Y - input.Position.Y + GuiService:GetGuiInset().Y) / UIScale.Scale
				local connection = UserInputService3.InputChanged:Connect(function(input2)
					if input2.UserInputType == (input.UserInputType == Enum.UserInputType.MouseButton1 and Enum.UserInputType.MouseMovement or Enum.UserInputType.Touch) then
						local Position = input2.Position

						if UserInputService3:IsKeyDown(Enum.KeyCode.LeftShift) then
							u1346 = u1346 // 3 * 3
							Position = Position // 3 * 3
						end

						p427.AnchorPoint = Vector2.new(0, 0)
						p427.Position = UDim2.fromOffset(Position.X / UIScale.Scale + u1346.X, Position.Y / UIScale.Scale + u1346.Y)
					end
				end)
				local connection2

				connection2 = UserInputService3.InputEnded:Connect(function(input2)
					if input2 == input then
						if input.UserInputState == Enum.UserInputState.End then
							if connection then
								connection:Disconnect()
							end

							if connection2 then
								connection2:Disconnect()
							end
						end
					end
				end)
			end
		end)
	end
	local function v1350(p429, p430, p431)
		if not p429:IsA("ImageLabel") then
			return
		end

		local v1351 = p430 or 0.4
		local v1352 = p431 or 0.1
		local now = tick()
		local UIScale2 = p429:FindFirstChild("UIScale") or Instance.new("UIScale", p429)

		task.spawn(function()
			t110:Tween(UIScale2, TweenInfo.new(v1352), {
				Scale = 1.2
			})

			while tick() - now < v1351 do
				p429.ImageColor3 = Color3.fromRGB(200, 200, 200)
				task.wait(v1352)
				p429.ImageColor3 = Color3.fromRGB(255, 255, 255)
				task.wait(v1352)
			end

			t110:Tween(UIScale2, TweenInfo.new(v1352), {
				Scale = 1
			})
		end)
	end

	if LocalPlayer2:WaitForChild("PlayerGui"):FindFirstChild("BouquetCreatorGui") then
		LocalPlayer2:WaitForChild("PlayerGui"):FindFirstChild("BouquetCreatorGui"):Destroy()
	end

	local ScreenGui = Instance.new("ScreenGui", LocalPlayer2:WaitForChild("PlayerGui"))

	ScreenGui.Name = "BouquetCreatorGui"

	local Frame = Instance.new("Frame", ScreenGui)

	Frame.Size = UDim2.new(0, 450, 0, 580)
	Frame.Position = UDim2.new(0.5, -225, 0.5, -290)
	Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 15)

	local UIStroke = Instance.new("UIStroke", Frame)
	local Border = Enum.ApplyStrokeMode.Border

	UIStroke.Thickness = 4
	UIStroke.ApplyStrokeMode = Border
	UIScale = Instance.new("UIScale")
	UIScale.Scale = 1
	UIScale.Parent = Frame

	local TextLabel = Instance.new("TextLabel", Frame)
	local uDim2 = UDim2.new(1, 0, 0, 60)
	local FredokaOne = Enum.Font.FredokaOne

	TextLabel.Size = uDim2
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = FredokaOne
	TextLabel.Text = "Bouquet Creator"
	TextLabel.TextSize = 32
	v1345(Frame)

	local TextButton = Instance.new("TextButton", Frame)
	local uDim22 = UDim2.new(0, 35, 0, 35)
	local uDim23 = UDim2.new(1, -45, 0, 10)
	local color3 = Color3.fromRGB(255, 80, 80)
	local color32 = Color3.fromRGB(255, 255, 255)

	TextButton.Size = uDim22
	TextButton.Position = uDim23
	TextButton.BackgroundColor3 = color3
	TextButton.Text = "X"
	TextButton.TextColor3 = color32
	TextButton.Font = Enum.Font.FredokaOne
	TextButton.TextSize = 18
	Instance.new("UICorner", TextButton)
	TextButton.MouseButton1Click:Connect(function()
		ScreenGui:Destroy()
	end)

	local Frame2 = Instance.new("Frame", Frame)

	Frame2.Size = UDim2.new(0.9, 0, 0, 60)
	Frame2.Position = UDim2.new(0.05, 0, 0, 385)
	Frame2.BackgroundTransparency = 1

	local TextLabel2 = Instance.new("TextLabel", Frame2)

	TextLabel2.Size = UDim2.new(1, 0, 1, 0)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Font = Enum.Font.FredokaOne
	TextLabel2.Text = "Click on a flower to start"
	TextLabel2.TextColor3 = Color3.fromRGB(100, 100, 100)
	TextLabel2.TextSize = 18
	TextLabel2.TextWrapped = true
	TextLabel2.AutomaticSize = Enum.AutomaticSize.Y

	local Frame3 = Instance.new("Frame", Frame)
	local uDim24 = UDim2.new(0, 400, 0, 280)
	local uDim25 = UDim2.new(0.5, -200, 0, 80)

	Frame3.Size = uDim24
	Frame3.Position = uDim25
	Frame3.BackgroundTransparency = 1

	local UIGridLayout = Instance.new("UIGridLayout", Frame3)
	local uDim26 = UDim2.new(0, 12, 0, 12)
	local uDim27 = UDim2.new(0, 120, 0, 130)
	local Center = Enum.HorizontalAlignment.Center

	UIGridLayout.CellPadding = uDim26
	UIGridLayout.CellSize = uDim27
	UIGridLayout.HorizontalAlignment = Center

	local function v1376()
		v1341(TextLabel2, true, #t112 == 0 and "Click on a flower to start" or table.concat(t112, " + "))

		local t114 = {}

		for _, v in pairs(t112) do
			t114[v] = (t114[v] or 0) + 1
		end

		for k, v in pairs(t113) do
			v.CountLabel.Visible = t114[k] ~= nil
			v.CountLabel.Text = "x" .. (t114[k] or 0)
			v.BackgroundColor3 = t114[k] and Color3.fromRGB(220, 255, 220) or Color3.fromRGB(255, 255, 255)
		end
	end

	for k, v in pairs(t111) do
		local TextButton2 = Instance.new("TextButton", Frame3)

		TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton2.Text = ""
		t113[k] = TextButton2
		Instance.new("UICorner", TextButton2)

		local UIStroke2 = Instance.new("UIStroke", TextButton2)
		local Border2 = Enum.ApplyStrokeMode.Border

		UIStroke2.Thickness = 2
		UIStroke2.ApplyStrokeMode = Border2

		local ImageLabel = Instance.new("ImageLabel", TextButton2)
		local uDim28 = UDim2.new(0.65, 0, 0.65, 0)
		local uDim29 = UDim2.new(0.175, 0, 0.1, 0)

		ImageLabel.Size = uDim28
		ImageLabel.Position = uDim29
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Image = v

		local TextLabel3 = Instance.new("TextLabel", TextButton2)
		local uDim210 = UDim2.new(1, 0, 0, 20)
		local uDim211 = UDim2.new(0, 0, 1, -25)
		local FredokaOne2 = Enum.Font.FredokaOne
		local color33 = Color3.fromRGB(0, 120, 0)

		TextLabel3.Name = "CountLabel"
		TextLabel3.Size = uDim210
		TextLabel3.Position = uDim211
		TextLabel3.BackgroundTransparency = 1
		TextLabel3.Font = FredokaOne2
		TextLabel3.TextSize = 16
		TextLabel3.TextColor3 = color33
		TextLabel3.Visible = false
		TextButton2.MouseButton1Click:Connect(function()
			if not (#t112 >= 4) then
				table.insert(t112, k)
				v1350(ImageLabel)
				v1376()

				return
			end

			v1341(TextLabel2, true, "A bouquet can only have 4 flowers!")
			TextButton2.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
			task.delay(0.6, function()
				v1376()
			end)
		end)
	end

	local Frame4 = Instance.new("Frame", Frame)

	Frame4.Size = UDim2.new(1, 0, 0, 70)
	Frame4.Position = UDim2.new(0, 0, 1, -85)
	Frame4.BackgroundTransparency = 1

	local TextButton2 = Instance.new("TextButton", Frame4)

	TextButton2.Size = UDim2.new(0, 180, 0, 55)
	TextButton2.Position = UDim2.new(0.5, -190, 0, 0)
	TextButton2.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
	TextButton2.Font = Enum.Font.FredokaOne
	TextButton2.Text = "CRAFT"
	TextButton2.TextSize = 22
	Instance.new("UICorner", TextButton2)

	local UIStroke2 = Instance.new("UIStroke", TextButton2)
	local Border2 = Enum.ApplyStrokeMode.Border

	UIStroke2.Thickness = 3
	UIStroke2.ApplyStrokeMode = Border2

	local TextButton3 = Instance.new("TextButton", Frame4)

	TextButton3.Size = UDim2.new(0, 180, 0, 55)
	TextButton3.Position = UDim2.new(0.5, 10, 0, 0)
	TextButton3.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
	TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton3.Font = Enum.Font.FredokaOne
	TextButton3.Text = "RESET"
	TextButton3.TextSize = 22
	Instance.new("UICorner", TextButton3)

	local UIStroke3 = Instance.new("UIStroke", TextButton3)
	local Border3 = Enum.ApplyStrokeMode.Border

	UIStroke3.Thickness = 3
	UIStroke3.ApplyStrokeMode = Border3
	TextButton3.MouseButton1Click:Connect(function()
		t112 = {}
		v1376()
		v1341(TextLabel2, true, "Selection cleared!")
		task.delay(0.5, v1376())
	end)

	local Players3 = game:GetService("Players")
	local RunService3 = game:GetService("RunService")
	local RemoteEvents2 = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents")
	local LocalPlayer3 = Players3.LocalPlayer
	local obj2 = setmetatable({}, {
		__index = function(p432, p433)
			if p433 == "isAlive" then
				return LocalPlayer3.Character and LocalPlayer3.Character:FindFirstChildOfClass("Humanoid") and LocalPlayer3.Character:FindFirstChildOfClass("Humanoid").Health > 0
			end

			if p433 == "character" then
				return LocalPlayer3.Character
			end
		end
	})

	local function v1407(p434, p435)
		print(p434, p435)

		if not obj2.isAlive then
			return
		end

		local Items = workspace:FindFirstChild("Items")

		if not Items then
			return
		end

		local v1409 = p435 or 1
		local n39 = 0

		for _, v in Items:GetChildren() do
			if v1409 <= n39 then
				break
			end

			if tostring(v) == p434 and n39 < v1409 then
				n39 += 1

				local RequestStartDraggingItem = RemoteEvents2:FindFirstChild("RequestStartDraggingItem")

				if RequestStartDraggingItem then
					RequestStartDraggingItem:FireServer(v)
					RunService3.Heartbeat:Wait()
					v:PivotTo(CFrame.new(LocalPlayer3.Character.HumanoidRootPart.Position + Vector3.new(0, 5, 0)))
					task.delay(1.5, function()
						RemoteEvents2:WaitForChild("StopDraggingItem"):FireServer(v)
					end)

					if LocalPlayer3:WaitForChild("Inventory"):FindFirstChild("Bouquet") then
						local t115 = {
							"FireAllClients",
							LocalPlayer3:WaitForChild("Inventory"):WaitForChild("Bouquet")
						}

						game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack(t115))

						local t116 = {
							LocalPlayer3:WaitForChild("Inventory"):WaitForChild("Bouquet"),
							v
						}

						game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestAddFlower"):InvokeServer(unpack(t116))
					end
				end
			end
		end
	end

	TextButton2.Activated:Connect(function()
		if #t112 == 0 then
			return
		end

		if not LocalPlayer3:WaitForChild("Inventory"):FindFirstChild("Bouquet") then
			pcall(function()
				local Position = LocalPlayer3.Character.HumanoidRootPart.Position

				LocalPlayer3.Character:PivotTo(workspace.Map.Landmarks:FindFirstChild("Valentines Popup"):GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
				task.wait(0.1)
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeBouquet"):FireServer()
				task.wait(0.1)
				LocalPlayer3.Character:PivotTo(CFrame.new(Position) + Vector3.new(0, 5, 0))
			end)
		end

		local t117 = {}

		for _, v in ipairs(t112) do
			t117[v] = (t117[v] or 0) + 1
		end

		t112 = {}
		v1376()

		for k, v in pairs(t117) do
			task.spawn(function()
				v1407(k, v)
			end)
		end

		v1341(TextLabel2, true, "Crafting Bouquet...")
		task.delay(1, v1376)
	end)
end
voidwareInternal.Functions.SetupStatusLabel = function(p436, p437)
	local v1422 = p436:AddLabel(p437.title)
	local default = p437.default

	local function v1424()
		local t118 = {}

		for k, v in pairs(default) do
			table.insert(t118, string.format("%s: %s", k, tostring(v)))
		end

		if changedFrom == "Wind" or changedFrom == "WindUI" then
			v1422:SetDesc(table.concat(t118, "\n"))
		else
			v1422:SetText(table.concat(t118, "\n"))
		end
	end

	return {
		refresh = v1424,
		update = function(p438, p439)
			if not default[p438] then
				warn("[updateDesc] Invalid key:", p438)

				return
			end

			default[p438] = p439
			v1424()
		end,
		label = v1422,
		status = default
	}
end
voidwareInternal.Functions.TeleportToPlace = function(p440, p441)
	local v1428 = tostring(p440)
	local v1429 = p441 or 5
	local v1430 = workspace.Map.Landmarks:FindFirstChild(v1428)

	if not v1430 then
		voidwareInternal.Functions.Alert(tostring(v1428) .. " structure hasn't spawned on the map yet! Try exploring the map :D", 3)

		return
	end

	LocalPlayer.Character:PivotTo(v1430:GetPrimaryPartCFrame() + Vector3.new(0, v1429, 0))
	voidwareInternal.Functions.Alert("Successfully teleported to " .. tostring(v1428) .. "!", 3)
end

do
	voidwareInternal.Functions.DisableJungleTraps = function(p442, p443)
		local n40 = 0

		for _, v in p442, nil, nil do
			pcall(function()
				local TouchZone = v:FindFirstChild("TouchZone")

				if not TouchZone then
					return
				end

				local TouchTransmitter = TouchZone:FindFirstChildOfClass("TouchTransmitter")

				if TouchTransmitter then
					pcall(function()
						TouchTransmitter:Destroy()
					end)
					n40 += 1
					pcall(function()
						voidwareInternal.Functions.Alert("Disabled " .. tostring(p443) .. " -> " .. tostring(v.Parent.Parent.Parent.Name), 3)
					end)
				end
			end)
		end

		if n40 == 0 then
			voidwareInternal.Functions.Alert("All " .. tostring(p443) .. "s have already been disabled :D", 3)
		end
	end
end

do
	voidwareInternal.Functions.DisableJungleArrowTraps = function(p444)
		id = "Arrow Trap"

		local n41 = 0

		for _, v in p444, nil, nil do
			pcall(function()
				local ArrowTrapFolder = v:FindFirstChild("ArrowTrapFolder")

				if not ArrowTrapFolder then
					return
				end

				local PressurePlate = ArrowTrapFolder:FindFirstChild("PressurePlate")

				if not PressurePlate then
					return
				end

				local TouchTransmitter = PressurePlate:FindFirstChildOfClass("TouchTransmitter")

				if TouchTransmitter then
					pcall(function()
						TouchTransmitter:Destroy()
					end)
					n41 += 1
					pcall(function()
						voidwareInternal.Functions.Alert("Disabled " .. tostring(id) .. " -> " .. tostring(v.Parent.Parent.Parent.Parent.Parent.Name), 3)
					end)
				end
			end)
		end

		pcall(function()
			ReplicatedStorage2.RemoteEvents.FireArrowTrap:Destroy()
		end)

		if n41 == 0 then
			voidwareInternal.Functions.Alert("All " .. tostring(id) .. "s have already been disabled :D", 3)
		end
	end
end

local function v1442(p445)
	if typeof(p445) == "string" then
		return (p445:gsub("%s+With%s+Happy's%s+.*$", ""))
	end

	return p445
end

local v1443 = t8.Main:AddLeftGroupbox("Halloween Update", "ghost")

do
	if changedFrom == "Wind" or changedFrom == "WindUI" then
		local ok, result = pcall(function()
			v1443:AddTag({
				Text = "NEW",
				Color = "Accent"
			})
		end)

		if not ok then
			warn(result)
		end
	end

	local RunService3 = game:GetService("RunService")

	local function v1447(...)
		if shared.VoidDev then
			print("[AutoHalloween]:", ...)
		end
	end
	local function v1448(p446)
		if not p446 then
			return
		end

		p446.HoldDuration = 0

		if typeof(p446.InputHoldBegin) == "function" then
			p446:InputHoldBegin()
			v1447("Triggered ProximityPrompt:", p446.Name)
		else
			v1447("No InputHoldBegin on prompt:", p446.Name)
		end
	end
	local function v1449(p447, p448)
		local v1450 = p448 or 3
		local t119 = {}
		local n42 = 1
		local v1453 = #p447

		while n42 <= v1453 do
			if p447:sub(n42, n42) ~= "." then
				if p447:sub(n42, n42) ~= "[" then
					local v1454 = n42

					while v1454 <= v1453 and p447:sub(v1454, v1454) ~= "." and p447:sub(v1454, v1454) ~= "[" do
						v1454 += 1
					end

					table.insert(t119, p447:sub(n42, v1454 - 1))
					n42 = v1454

					continue
				end

				local v1455 = p447:sub(n42 + 1, n42 + 1)

				if v1455 ~= "'" and v1455 ~= "\"" then
					warn("waitWorkspaceObject: Expected quote after '[' in path: " .. p447)

					return nil
				end

				local v1456 = n42 + 2
				local v1457
				local v1458 = v1456

				while v1458 <= v1453 do
					if p447:sub(v1458, v1458) == v1455 and p447:sub(v1458 + 1, v1458 + 1) == "]" then
						v1457 = v1458

						break
					else
						v1458 += 1
					end
				end

				if v1457 then
					table.insert(t119, p447:sub(v1456, v1457 - 1))
					n42 = v1457 + 2

					continue
				end

				warn("waitWorkspaceObject: Unclosed bracket in path: " .. p447)

				return nil
			end

			n42 += 1
		end

		local game_ = game
		local n43 = 1

		if t119[1] == "game" then
			n43 = 2
		end

		for i = n43, #t119 do
			local v1462 = t119[i]
			local u1463

			if pcall(function()
				u1463 = game_[v1462]
			end) and u1463 ~= nil and typeof(u1463) == "Instance" then
				game_ = u1463
			else
				local ok, result = pcall(function()
					return game_:WaitForChild(v1462, v1450)
				end)

				if not ok or not result then
					local v1466 = table.concat(t119, ".", n43, i)

					warn(string.format("waitWorkspaceObject: Failed to find '%s' at segment %d (path: %s)", v1462, i, v1466))

					return nil
				end

				game_ = result
			end
		end

		return game_
	end

	local t120 = {
		FindScythePrompt = function()
			return v1449("game.Workspace.Map.Landmarks['Help Happy Halloween'].Functional.StartQuest[\"Happy's Scythe\"].ScytheHandle.ProximityAttachment.ProximityInteraction")
		end,
		FindScythe = function()
			local v1468 = v1449("game.Workspace.Map.Landmarks['Help Happy Halloween'].Functional.StartQuest[\"Happy's Scythe\"].ScytheHandle")

			return v1468 and v1468.Parent
		end,
		CloseDialogue = function()
			local v1469 = v1449("game.Players.LocalPlayer.PlayerGui.Interface.HalloweenDialogueFrame")

			if v1469 then
				v1469.Visible = false
			end
		end,
		ResolveScythe = function()
			return LocalPlayer:WaitForChild("Inventory"):FindFirstChild("Happy's Scythe")
		end,
		FinishTorsoFree = function()
			voidwareInternal.Functions.BringItems("Pumpkins", { "Pumpkin" }, nil, nil, nil, game.workspace.Map.Landmarks.HappyHalloweenPlot5.Functional.Cart:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
		end
	}

	voidwareInternal.Functions.ResolveHalloweenScythe = t120.ResolveScythe
	t120.InitEvent = function()
		if t120.ResolveScythe() then
			return true
		end

		local v1470 = t120.FindScythe()

		if not v1470 then
			return false, "No Scythe"
		end

		LocalPlayer.Character:PivotTo(v1470:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
		task.wait(0.5)

		local v1471 = t120.FindScythePrompt()

		if not v1471 then
			return false, "No Scythe Prompt"
		end

		v1448(v1471)
		task.wait(0.5)
		t120.CloseDialogue()

		if t120.ResolveScythe() then
			return true
		end

		return false, "couldn't resolve scythe"
	end
	t120.FindHalloweenEnemies = function()
		local t121 = {}
		local Characters = workspace:FindFirstChild("Characters")

		if not Characters then
			return t121
		end

		for _, child in ipairs(Characters:GetChildren()) do
			pcall(function()
				if child == LocalPlayer.Character then
					return
				end

				if not child:IsA("Model") then
					return
				end

				if not child.PrimaryPart then
					return
				end

				if child:GetAttribute("NotAttackable") then
					return
				end

				if not child.Name:match("%s+With%s+Happy's%s+%S+$") then
					return
				end

				local Name = table.find(Value, child.Name) and child.Name or v1442(child.Name)

				if not (table.find(Value, Name) or string.find(Name, "Child")) then
					return
				end

				table.insert(t121, child)
			end)
		end

		return t121
	end
	t120.ForceEquipScythe = function()
		local v1477 = t120.ResolveScythe()

		if not v1477 then
			return nil
		end

		pcall(function()
			if v1477:IsA("Tool") then
				local Character = LocalPlayer.Character

				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")

					if Humanoid then
						Humanoid:EquipTool(v1477)
					end
				end
			end
		end)

		return v1477
	end
	t120.RevealMap = function(p449, p450)
		local _
		local state = 1
		local v1484, v1485, v1486, v1487, v1488, Character, t122, u1491, vector3, v1493, STEP_RADIUS, n44, v1496, n45, n46, ARC_SEGMENTS, v1500, forIndex, forLimit, forStep

		while true do
			if state == 1 then
				local v1504 = p449

				v1484 = p450
				v1485 = v1504

				if v1485 then
					state = 3
				else
					state = 2
				end
			elseif state == 2 then
				v1485 = function()
				end
				state = 3
			elseif state == 3 then
				v1486 = v1485
				v1487 = v1484

				if v1487 then
					state = 5
				else
					state = 4
				end
			elseif state == 4 then
				v1487 = function()
					return false
				end
				state = 5
			elseif state == 5 then
				v1488 = v1487

				if LocalPlayer and LocalPlayer.Character then
					state = 6
				else
					state = 26
				end
			elseif state == 6 then
				Character = LocalPlayer.Character

				if Character.PrimaryPart then
					state = 8
				else
					state = 7
				end
			else
				if state == 7 then
					return false, "no-primarypart"
				end

				if state == 8 then
					t122 = {
						MAX_RADIUS = 800,
						STEP_RADIUS = 50,
						ARC_SEGMENTS = 30,
						ARC_ANGLE = math.rad(360),
						ELEVATION = 45,
						WAIT_TIME = 0.005,
						MOVE_STEPS = 8
					}
					u1491 = false
					t120._StopRevealMap = function()
						u1491 = true
					end
					vector3 = Vector3.new(0, Character.PrimaryPart.Position.Y + t122.ELEVATION, 0)
					v1493 = function(p451)
						local pivot = Character:GetPivot()

						for i = 1, t122.MOVE_STEPS do
							if u1491 or lib.Unloaded or v1488() then
								return
							end

							Character:PivotTo(pivot:Lerp(p451, i / t122.MOVE_STEPS))
							RunService3.Heartbeat:Wait()
						end
					end
					STEP_RADIUS = t122.STEP_RADIUS
					n44 = 0
					v1496 = math.floor(t122.MAX_RADIUS / t122.STEP_RADIUS)
					n45 = 0
					state = 9
				elseif state == 9 then
					if not (STEP_RADIUS <= t122.MAX_RADIUS) or u1491 or lib.Unloaded or v1488() then
						state = 21
					else
						state = 10
					end
				elseif state == 10 then
					n46 = 1
					ARC_SEGMENTS = t122.ARC_SEGMENTS
					state = 13
				elseif state == 11 then
					if n46 >= ARC_SEGMENTS then
						state = 12
					else
						state = 25
					end
				elseif state == 12 then
					v1500 = n46
					state = 15
				elseif state == 13 then
					if n46 <= ARC_SEGMENTS then
						state = 14
					else
						state = 25
					end
				elseif state == 14 then
					v1500 = n46
					state = 15
				elseif state == 15 then
					if u1491 or lib.Unloaded or v1488() then
						state = 25
					else
						state = 16
					end
				elseif state == 16 then
					local v1507 = n44 + v1500 / t122.ARC_SEGMENTS * t122.ARC_ANGLE
					local v1508 = vector3 + Vector3.new(math.cos(v1507) * STEP_RADIUS, 0, math.sin(v1507) * STEP_RADIUS)
					local cFrame = CFrame.new(v1508, v1508 + Vector3.new(-math.sin(v1507), 0, math.cos(v1507)))

					v1493(cFrame)
					task.wait(t122.WAIT_TIME)
					state = 17
				elseif state == 17 then
					forIndex, forLimit, forStep = 1, t122.ARC_SEGMENTS, 1

					if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
						v1500 = forIndex
						state = 19
					else
						state = 20
					end
				elseif state == 18 then
					forIndex += forStep

					if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
						v1500 = forIndex
						state = 19
					else
						state = 20
					end
				elseif state == 19 then
					if u1491 or lib.Unloaded or v1488() then
						state = 20
					else
						state = 16
					end
				elseif state == 20 then
					STEP_RADIUS += t122.STEP_RADIUS
					n44 += t122.ARC_ANGLE / 2
					n45 += 1
					pcall(v1486, n45, v1496, n45 / v1496 * 100)

					if not (STEP_RADIUS <= t122.MAX_RADIUS) or u1491 or lib.Unloaded or v1488() then
						state = 21
					else
						state = 24
					end
				elseif state == 21 then
					t120._StopRevealMap = nil

					if u1491 or lib.Unloaded or v1488() then
						state = 23
					else
						state = 22
					end
				else
					if state == 22 then
						return true
					end

					if state == 23 then
						return false, "stopped"
					end

					if state == 24 then
						state = 18
					elseif state == 25 then
						STEP_RADIUS += t122.STEP_RADIUS
						n44 += t122.ARC_ANGLE / 2
						n45 += 1
						pcall(v1486, n45, v1496, n45 / v1496 * 100)
						state = 9
					elseif state == 26 then
						return false, "no-character"
					end
				end
			end
		end
	end

	local t123 = {
		currentStep = 0,
		progressText = "",
		progressPct = 0,
		lastRefreshTime = 0
	}
	local u1511 = false
	local u1512
	local t124 = {
		{
			id = 1,
			icon = "🧹",
			title = "PREPARING",
			desc = "Waiting for game to settle"
		},
		{
			id = 2,
			icon = "🗡️",
			title = "GET SCYTHE",
			desc = "Repeatedly triggering quest event"
		},
		{
			id = 3,
			icon = "🛡️",
			title = "ENTITY GODMODE",
			desc = "Removing NPC attack remotes"
		},
		{
			id = 4,
			icon = "🗺️",
			title = "MAP EXPLORATION",
			desc = "Auto campfire + spiral reveal"
		},
		{
			id = 5,
			icon = "🎒",
			title = "BRING ITEMS",
			desc = "Teleporting Halloween items to Happy"
		},
		{
			id = 6,
			icon = "🎃",
			title = "PUMPKIN CART",
			desc = "Bringing pumpkins until torso accepted"
		},
		{
			id = 7,
			icon = "⚔️",
			title = "KILL AURA",
			desc = "Killing enemies (HP-watched)"
		},
		{
			id = 8,
			icon = "✅",
			title = "FINAL BRING",
			desc = "Final item delivery to Happy"
		},
		{
			id = 9,
			icon = "🧠",
			title = "PLACE HEAD",
			desc = "Placing Happy's head on the model"
		},
		{
			id = 10,
			icon = "🏆",
			title = "COMPLETE",
			desc = "All objectives accomplished!"
		}
	}
	local v1514 = v1443:AddLabel("🎃 Auto Finish Happy Status")
	local t125 = {
		"◰",
		"◳",
		"◲",
		"◱"
	}
	local t126 = {
		"✦",
		"✧",
		"✦",
		"✧"
	}
	local n47 = 0

	local function v1518()
		n47 = n47 % #t125 + 1

		return t125[n47]
	end
	local function v1519()
		n47 = n47 % #t126 + 1

		return t126[n47]
	end
	local function v1520(p452, p453)
		local v1521 = p453 or 30
		local v1522 = math.floor(math.clamp(p452, 0, 100) / 100 * v1521)
		local v1523 = v1521 - v1522
		local s6 = ""

		for i = 1, v1522 do
			if i == v1522 and p452 < 100 then
				s6 ..= "▓"
			elseif i < v1522 * 0.3 then
				s6 ..= "█"
			elseif i < v1522 * 0.6 then
				s6 ..= "▓"
			else
				s6 ..= "▒"
			end
		end

		if v1523 > 0 then
			s6 ..= string.rep("░", v1523)
		end

		return s6
	end
	local function v1526(p454)
		local now = tick()

		if not p454 and now - t123.lastRefreshTime < 0.2 then
			return
		end

		t123.lastRefreshTime = now

		local currentStep = t123.currentStep
		local v1529 = v1519()
		local v1530 = v1518()
		local v1531 = u1511
		local v1532 = "\n" .. string.format("    ║  %s  🎃 AUTO FINISH HAPPY | Voidware %s  ║\n", v1529, v1529)
		local v1533 = #t124
		local v1534 = math.max(currentStep - 1, 0) / v1533 * 100

		if currentStep > 0 and currentStep <= #t124 then
			v1534 = (currentStep - 1) / #t124 * 100 + t123.progressPct / #t124
		end

		local v1535 = v1532 .. string.format("    │ OVERALL: %s %3d%% │\n", v1520(v1534, 30), math.floor(v1534))

		for i, v in ipairs(t124) do
			if i < currentStep then
				v1535 = (v1535 .. string.format("    ✓ %s %s\n", v.icon, v.title)) .. string.format("        └─ %s ✓\n\n", v.desc)
			elseif i == currentStep then
				local v1538 = (v1535 .. string.format("    │ %s %s %s\n", v1531 and v1530 or "⏸️", v.icon, v.title)) .. string.format("    │ ├─ %s\n", v.desc)

				if t123.progressText ~= "" then
					v1538 ..= string.format("    │ ├─ Status: %s\n", t123.progressText)
				end

				if t123.progressPct > 0 then
					v1538 ..= string.format("    │ └─ Progress: %s %3d%%\n", v1520(t123.progressPct, 35), math.floor(t123.progressPct))
				end

				v1535 = v1538 .. "\n"
			else
				v1535 = (v1535 .. string.format("    ○ %s %s\n", v.icon, v.title)) .. string.format("        └─ %s\n\n", v.desc)
			end
		end

		local v1539 = (v1535 .. "    ────────────────────────────────────────────────────────\n") .. string.format("    Status: %s  |  Step: %d/%d  |  Time: %s\n", v1531 and "🟢 RUNNING" or currentStep >= #t124 and "✅ COMPLETE" or "⏸️ IDLE", math.min(currentStep, #t124), #t124, os.date("%H:%M:%S"))

		pcall(function()
			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v1514:SetDesc(v1539)
			else
				v1514:SetText("Auto Finish Happy\n" .. v1539)
			end
		end)
	end
	local function v1540(p455, p456, p457, p458)
		t123.currentStep = p455
		t123.progressText = p456 or ""
		t123.progressPct = p457 or 0
		v1526(p458)
	end
	local function v1541()
		pcall(function()
			if Toggles.AutoCampfireToggle then
				if not Toggles.AutoCampfireToggle.Value then
					Toggles.AutoCampfireToggle:SetValue(true)
				end
			end
		end)
		pcall(function()
			if Options.AutoCampfireSlider then
				if tonumber(Options.AutoCampfireSlider.Value) < 99 then
					Options.AutoCampfireSlider:SetValue(99)
				end
			end
		end)
	end
	local function v1542()
		pcall(function()
			if Toggles.AutoCampfireToggle and Toggles.AutoCampfireToggle.Value then
				Toggles.AutoCampfireToggle:SetValue(false)
			end
		end)
	end

	t120.AutoFinishHappy = function()
		local t127 = {
			INITIAL_WAIT = 1.5,
			SCYTHE_MAX_ATTEMPTS = 10,
			SCYTHE_RETRY_WAIT = 1,
			PUMPKIN_BRING_ATTEMPTS = 5,
			PUMPKIN_RETRY_WAIT = 1.5,
			KILL_TIMEOUT_PER_ENEMY = 15,
			KILLAURA_SETTLE_WAIT = 1.5,
			FINAL_BRING_RETRIES = 5,
			FINAL_BRING_WAIT = 1.5
		}

		local function v1544(p459, ...)
			print("[AutoFinishHappy]: " .. (select("#", ...) > 0 and string.format(p459, ...) or p459))
		end
		local function v1545()
			return lib.Unloaded or not u1511
		end
		local function v1546()
			local Items = workspace:FindFirstChild("Items")

			if Items then
				return Items:FindFirstChild("Happy's Torso")
			end

			return nil
		end
		local function v1548()
			return v1449("game.Workspace.Map.Landmarks['Help Happy Halloween']", 1)
		end
		local function v1549()
			local v1550 = v1546()

			if v1550 then
				return v1550:GetAttribute("LockedMessage") == nil
			end

			return true
		end
		local function v1551(p460)
			if not p460 or not p460.Parent then
				return true
			end

			local attribute = p460:GetAttribute("Health")

			if attribute == nil then
				return false
			end

			return tonumber(attribute) <= 0
		end

		v1540(1, "Settling...", 0, true)
		v1544("Waiting %.1fs before starting...", t127.INITIAL_WAIT)
		task.wait(t127.INITIAL_WAIT)

		if v1545() then
			return false
		end

		v1540(2, "Acquiring scythe...", 0, true)

		local v1553

		for i = 1, t127.SCYTHE_MAX_ATTEMPTS do
			if not v1545() then
				v1553 = t120.ResolveScythe()

				if v1553 then
					break
				end

				local v1555 = i / t127.SCYTHE_MAX_ATTEMPTS * 100

				v1540(2, string.format("Attempt %d/%d...", i, t127.SCYTHE_MAX_ATTEMPTS), v1555, true)

				local v1556, v1557 = t120.InitEvent()

				if v1556 then
					v1553 = t120.ResolveScythe()

					if v1553 then
						break
					end
				else
					v1544("InitEvent failed: %s", tostring(v1557))
				end

				task.wait(t127.SCYTHE_RETRY_WAIT)

				continue
			end

			return false
		end

		if not v1553 then
			voidwareInternal.Functions.Alert("❌ Failed to get scythe!", 5)
			v1540(2, "❌ Failed", 100, true)

			return false
		end

		pcall(function()
			game:GetService("ReplicatedStorage").RemoteEvents.RequestStartHelpHappyQuest:FireServer()
			v1544("Fired RequestStartHelpHappyQuest")
		end)
		v1540(2, "Scythe acquired!", 100, true)
		v1540(3, "Removing NPC remotes...", 50, true)
		pcall(function()
			local ClientTriggerNPCAttack = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("ClientTriggerNPCAttack")

			if ClientTriggerNPCAttack then
				ClientTriggerNPCAttack:Destroy()
			end

			local NPCProjectileDamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("NPCProjectileDamagePlayer")

			if NPCProjectileDamagePlayer then
				NPCProjectileDamagePlayer:Destroy()
			end
		end)
		v1540(3, "Entity godmode enabled ✅", 100, true)
		v1540(4, "Enabling auto campfire...", 0, true)
		v1544("Step 4 start")
		v1541()
		task.wait(0.6)
		v1544("Auto campfire enabled")
		v1540(4, "Auto campfire enabled 🔥", 5, true)
		task.wait(0.3)

		if v1545() then
			v1544("Stopped after campfire")
			v1542()

			return false
		end

		if not LocalPlayer or not LocalPlayer.Character then
			v1544("No character — aborting reveal")
			v1540(4, "❌ No character", 100, true)
			v1542()

			return false
		end

		if not LocalPlayer.Character.PrimaryPart then
			v1544("No PrimaryPart — aborting reveal")
			v1540(4, "❌ No PrimaryPart", 100, true)
			v1542()

			return false
		end

		v1544("Calling RevealMap")

		local u1560 = false
		local u1561 = false
		local u1562

		task.spawn(function()
			local ok, result, result2 = pcall(t120.RevealMap, function(p461, p462, p463)
				v1540(4, string.format("Scanning ring %d/%d...", p461, p462), p463)
			end, function()
				return lib.Unloaded or not u1511
			end)

			if ok then
				u1561 = result
				u1562 = result2
			else
				u1561 = false
				u1562 = "errored: " .. tostring(result)
			end

			u1560 = true
		end)

		local now = tick()

		while not (u1560 or v1545()) do
			task.wait(0.5)

			if (tick() - now) % 5 < 0.5 then
				v1544("RevealMap still running (%.1fs)", tick() - now)
			end
		end

		if not u1560 then
			if t120._StopRevealMap then
				t120._StopRevealMap()
			end

			local n48 = 0

			while not u1560 and n48 < 3 do
				task.wait(0.1)
				n48 += 0.1
			end
		end

		v1542()

		if not u1561 then
			local v1568 = tostring(u1562 or "unknown")

			if v1568 ~= "stopped" then
				voidwareInternal.Functions.Alert("❌ Map exploration failed: " .. v1568, 4)
				v1540(4, "❌ Failed: " .. v1568, 100, true)

				return false
			end

			v1540(4, "⏹️ Stopped during exploration", 100, true)

			return false
		end

		v1540(4, "Map fully revealed ✅", 100, true)
		v1544("Step 4 complete")

		if v1545() then
			return false
		end

		v1540(5, "Teleporting to Happy...", 0, true)

		local v1569 = v1548()
		local primaryPartCFrame

		if v1569 and v1569.PrimaryPart then
			primaryPartCFrame = v1569:GetPrimaryPartCFrame()
			LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 4, 0))
			task.wait(0.8)
		end

		local t128 = {
			"Happy's Left Arm",
			"Happy's Hat",
			"Happy's Left Leg",
			"Happy's Right Leg",
			"Happy's Torso",
			"Happy's Right Arm"
		}
		local v1572 = primaryPartCFrame and primaryPartCFrame + Vector3.new(0, 4, 0) or LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0)
		local v1573, v1574, v1575 = ipairs(t128)
		local v1576 = geniter(v1573, v1574, v1575)

		while true do
			local v1577 = table.pack(v1576())

			if not v1577[1] then
				break
			end

			local v1578 = v1577[2]
			local v1579 = v1577[3]

			if v1545() then
				break
			end

			if voidwareInternal[v1579] and #voidwareInternal[v1579] > 0 then
				v1540(5, string.format("Bringing %s (%d/%d)", v1579, v1578, #t128), v1578 / #t128 * 100, true)

				if primaryPartCFrame then
					pcall(function()
						LocalPlayer.Character:PivotTo(v1572)
					end)
					task.wait(0.3)
				end

				voidwareInternal.Functions.BringItems(v1579, { v1579 }, true, nil, nil, v1572)
				task.wait(0.5)
			end
		end

		v1540(5, "All items brought ✅", 100, true)
		v1540(6, "Locating cart + torso...", 0, true)

		local VOIDWARE_INTERNAL = shared.VOIDWARE_INTERNAL or voidwareInternal

		local function v1581()
			local Items = workspace:FindFirstChild("Items")

			if not Items then
				v1544("countWorkspacePumpkins: no workspace.Items")

				return 0
			end

			local n49 = 0

			for _, child in ipairs(Items:GetChildren()) do
				if typeof(child) == "Instance" and child:IsA("Model") then
					if child.Name:find("Pumpkin") and child.PrimaryPart and child:GetAttribute("LockedMessage") == nil then
						n49 += 1
					end
				end
			end

			return n49
		end
		local function v1586()
			if not VOIDWARE_INTERNAL then
				return -1, "no-Script"
			end

			if not VOIDWARE_INTERNAL.Pumpkins then
				return -1, "Script.Pumpkins-nil"
			end

			if type(VOIDWARE_INTERNAL.Pumpkins) == "table" then
				return #VOIDWARE_INTERNAL.Pumpkins, "ok"
			end

			return -1, "Script.Pumpkins-not-table"
		end

		for i = 1, t127.PUMPKIN_BRING_ATTEMPTS do
			if v1545() then
				break
			end

			if v1549() then
				v1540(6, string.format("Torso accepted after %d attempt(s)!", i - 1), 100, true)

				break
			end

			local v1588 = i / t127.PUMPKIN_BRING_ATTEMPTS * 100

			v1540(6, string.format("Pumpkin attempt %d/%d...", i, t127.PUMPKIN_BRING_ATTEMPTS), v1588, true)

			local v1589 = v1546()
			local primaryPartCFrame2 = v1589 and v1589:GetPrimaryPartCFrame()
			local Position = v1589 and v1589.PrimaryPart and v1589.PrimaryPart.Position
			local primaryPartCFrame3
			local u1593

			pcall(function()
				u1593 = v1449("game.Workspace.Map.Landmarks.HappyHalloweenPlot5.Functional.Cart", 1)
			end)

			if u1593 and u1593.PrimaryPart then
				primaryPartCFrame3 = u1593:GetPrimaryPartCFrame()
			end

			local v1594 = v1581()
			local v1595, v1596 = v1586()

			v1544("=== Pumpkin attempt %d diagnostics ===", i)
			v1544("  torso exists: %s", tostring(v1589 ~= nil))
			v1544("  torso.PrimaryPart: %s", tostring(v1589 and v1589.PrimaryPart ~= nil))
			v1544("  torso lock attr: %s", tostring(v1589 and v1589:GetAttribute("LockedMessage")))
			v1544("  torso pos: %s", tostring(Position))
			v1544("  cart exists: %s", tostring(u1593 ~= nil))
			v1544("  cart.PrimaryPart: %s", tostring(u1593 and u1593.PrimaryPart ~= nil))
			v1544("  workspace pumpkins: %d", v1594)
			v1544("  Script.Pumpkins count: %d (%s)", v1595, v1596)
			v1544("  VW reference ok: %s", tostring(VOIDWARE_INTERNAL ~= nil))
			v1544("  BringItems present: %s", tostring(VOIDWARE_INTERNAL and type(VOIDWARE_INTERNAL.Functions) == "table" and type(VOIDWARE_INTERNAL.Functions.BringItems) == "function"))

			if primaryPartCFrame2 then
				pcall(function()
					LocalPlayer.Character:PivotTo(primaryPartCFrame2 + Vector3.new(0, 5, 0))
				end)
				task.wait(0.5)
			else
				v1544("  torso missing -> falling back to Happy or cart for player position")

				if primaryPartCFrame then
					pcall(function()
						LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
					end)
					task.wait(0.4)
				elseif primaryPartCFrame3 then
					pcall(function()
						LocalPlayer.Character:PivotTo(primaryPartCFrame3 + Vector3.new(0, 5, 0))
					end)
					task.wait(0.4)
				end
			end

			if primaryPartCFrame3 then
				local BringItems = VOIDWARE_INTERNAL and VOIDWARE_INTERNAL.Functions and VOIDWARE_INTERNAL.Functions.BringItems

				if type(BringItems) == "function" then
					local v1598 = v1594

					v1544("  calling BringItems('Pumpkins', {'Pumpkin'}, nil, nil, nil, cartCF+5)")

					local ok, result = pcall(function()
						BringItems("Pumpkins", { "Pumpkin" }, nil, nil, nil, primaryPartCFrame3 + Vector3.new(0, 5, 0))
					end)

					if ok then
						task.wait(1)

						local v1601 = v1581()

						v1544("  BringItems returned. Workspace pumpkins: %d -> %d", v1598, v1601)
					else
						v1544("  BringItems ERRORED: %s", tostring(result))
					end
				else
					v1544("  BringItems not callable!")
				end
			else
				v1544("  cart CF unresolved -> cannot bring pumpkins this attempt")
			end

			task.wait(t127.PUMPKIN_RETRY_WAIT)
		end

		v1540(6, "Bringing torso + all items again...", 100, true)

		local v1602 = v1548()

		if v1602 and v1602.PrimaryPart then
			primaryPartCFrame = v1602:GetPrimaryPartCFrame()
			LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 4, 0))
			task.wait(0.8)
		end

		local v1603, v1604, v1605 = ipairs(t128)
		local v1606 = geniter(v1603, v1604, v1605)

		while true do
			local v1607 = table.pack(v1606())

			if not v1607[1] then
				break
			end

			local v1608 = v1607[3]

			if v1545() then
				break
			end

			if voidwareInternal[v1608] and #voidwareInternal[v1608] > 0 then
				local v1609 = primaryPartCFrame and primaryPartCFrame + Vector3.new(0, 4, 0) or LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0)

				pcall(function()
					LocalPlayer.Character:PivotTo(v1609)
				end)
				task.wait(0.3)
				voidwareInternal.Functions.BringItems(v1608, { v1608 }, true, nil, nil, v1609)
				task.wait(0.5)
			end
		end

		if v1545() then
			return false
		end

		v1540(7, "Force-equipping scythe...", 0, true)

		local v1610 = t120.ForceEquipScythe()

		v1544("Force-equipped scythe: %s", tostring(v1610))
		task.wait(0.5)
		pcall(function()
			if Toggles.KillAuraToggle then
				Toggles.KillAuraToggle:SetValue(true)
			end
		end)
		pcall(function()
			if Toggles.AutoTPTargets then
				Toggles.AutoTPTargets:SetValue(true)
			end
		end)
		pcall(function()
			if Toggles.WebBallAuraToggle then
				Toggles.WebBallAuraToggle:SetValue(true)
			end
		end)

		local v1611 = t120.FindHalloweenEnemies()

		v1544("Step 7: %d enemies to kill", #v1611)

		local v1612, v1613, v1614 = ipairs(v1611)
		local v1615 = geniter(v1612, v1613, v1614)

		while true do
			local v1616 = table.pack(v1615())

			if not v1616[1] then
				break
			end

			local v1617 = v1616[2]
			local v1618 = v1616[3]

			if v1545() then
				break
			end

			if v1618.Parent then
				local Name = v1618.Name
				local now2 = tick()

				v1540(7, string.format("Killing %s (%d/%d)", Name, v1617, #v1611), v1617 / math.max(#v1611, 1) * 100, true)
				v1544("  Target: %s | hp=%s", Name, tostring(v1618:GetAttribute("Health")))
				pcall(function()
					LocalPlayer.Character:PivotTo(v1618:GetPivot() + Vector3.new(0, 4, 0))
				end)
				task.wait(0.15)

				while not v1551(v1618) and tick() - now2 < t127.KILL_TIMEOUT_PER_ENEMY and not v1545() and v1618.Parent do
					pcall(function()
						LocalPlayer.Character:PivotTo(v1618:GetPivot() + Vector3.new(0, 4, 0))
						task.wait(0.05)

						if damageCharacter then
							damageCharacter(v1618, nil, v1611)
						end
					end)
					RunService3.Heartbeat:Wait()
				end

				v1544("  %s finished. hp=%s, elapsed=%.1fs", Name, tostring(v1618.Parent and v1618:GetAttribute("Health") or "gone"), tick() - now2)
			end
		end

		local v1621 = t120.FindHalloweenEnemies()

		v1544("Step 7 sweep: %d survivors", #v1621)

		local v1622, v1623, v1624 = ipairs(v1621)

		for _, v in v1622, v1623, v1624 do
			if v1545() then
				break
			end

			local Name = v.Name
			local now2 = tick()

			v1544("  Sweep target: %s | hp=%s", Name, tostring(v:GetAttribute("Health")))

			while not v1551(v) and tick() - now2 < t127.KILL_TIMEOUT_PER_ENEMY and not v1545() and v.Parent do
				pcall(function()
					LocalPlayer.Character:PivotTo(v:GetPivot() + Vector3.new(0, 4, 0))
					task.wait(0.05)

					if damageCharacter then
						damageCharacter(v, nil, v1621)
					end
				end)
				RunService3.Heartbeat:Wait()
			end

			v1544("  Sweep %s finished. hp=%s", Name, tostring(v.Parent and v:GetAttribute("Health") or "gone"))
		end

		task.wait(t127.KILLAURA_SETTLE_WAIT)
		pcall(function()
			if Toggles.KillAuraToggle then
				Toggles.KillAuraToggle:SetValue(false)
			end
		end)
		pcall(function()
			if Toggles.WebBallAuraToggle then
				Toggles.WebBallAuraToggle:SetValue(false)
			end
		end)
		v1540(7, "Enemies cleared ✅", 100, true)

		if v1545() then
			return false
		end

		v1540(8, "Final delivery...", 0, true)

		local v1629 = v1548()

		if v1629 and v1629.PrimaryPart then
			primaryPartCFrame = v1629:GetPrimaryPartCFrame()
			LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 4, 0))
			task.wait(0.8)
		end

		local v1630 = primaryPartCFrame and primaryPartCFrame + Vector3.new(0, 4, 0) or LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0)

		for i = 1, t127.FINAL_BRING_RETRIES do
			if v1545() then
				break
			end

			local v1632 = i / t127.FINAL_BRING_RETRIES * 100

			v1540(8, string.format("Final retry %d/%d...", i, t127.FINAL_BRING_RETRIES), v1632)

			local v1633 = false

			for _, v in ipairs(t128) do
				if voidwareInternal[v] and #voidwareInternal[v] > 0 then
					pcall(function()
						LocalPlayer.Character:PivotTo(v1630)
					end)
					task.wait(0.3)
					voidwareInternal.Functions.BringItems(v, { v }, true, nil, nil, v1630)
					v1633 = true
					task.wait(0.5)
				end
			end

			if voidwareInternal.Pumpkins and #voidwareInternal.Pumpkins > 0 then
				pcall(function()
					LocalPlayer.Character:PivotTo(v1630)
				end)
				task.wait(0.3)
				voidwareInternal.Functions.BringItems("Pumpkins", { "Pumpkin" }, true, nil, nil, v1630)
				v1633 = true
			end

			if v1633 then
				task.wait(t127.FINAL_BRING_WAIT)

				continue
			end

			v1540(8, "Nothing left to bring ✅", 100, true)

			break
		end

		v1540(9, "Locating RebuildHalloweenGuy...", 0, true)
		v1544("Step 9: Placing Happy's head")

		local u1636

		pcall(function()
			u1636 = v1449("game.Workspace.Map.Landmarks['Help Happy Halloween'].Functional.RebuildHalloweenGuy", 2)
		end)

		if u1636 then
			if LocalPlayer and LocalPlayer.Character then
				local pivot

				if not pcall(function()
					pivot = u1636:GetPivot()
				end) or not pivot then
					local PrimaryPart = u1636.PrimaryPart or u1636:FindFirstChildWhichIsA("BasePart", true)

					if PrimaryPart then
						pivot = PrimaryPart.CFrame
					end
				end

				if pivot then
					pcall(function()
						LocalPlayer.Character:PivotTo(pivot + Vector3.new(0, 3, 0))
					end)
					task.wait(0.6)
					v1540(9, "Adjacent to model — firing remote...", 60, true)
				else
					v1540(9, "Couldn't resolve model position — firing anyway...", 60, true)
				end

				local u1639 = false

				pcall(function()
					game:GetService("ReplicatedStorage").RemoteEvents.RequestPlaceHappyHead:FireServer(u1636)
					u1639 = true
					v1544("Fired RequestPlaceHappyHead with %s", u1636:GetFullName())
				end)

				if u1639 then
					task.wait(0.5)
					v1540(9, "Happy's head placed ✅", 100, true)
				else
					v1544("RequestPlaceHappyHead call failed")
					v1540(9, "❌ Failed to fire remote", 100, true)
				end
			else
				v1544("No character — cannot place head")
				v1540(9, "⚠️ No character", 100, true)
			end
		else
			v1544("RebuildHalloweenGuy not found — skipping head placement")
			v1540(9, "⚠️ RebuildHalloweenGuy not found", 100, true)
		end

		v1540(10, "Complete! 🎉", 100, true)
		voidwareInternal.Functions.Alert("✅ Auto Finish Happy complete! 🎉", 5)
		v1544("Auto Finish Happy complete!")
		u1511 = false
		u1512 = nil

		return true
	end
	v1443:AddDivider()

	local AutoFinishHappyToggle_ = v1443:AddToggle("AutoFinishHappyToggle", {
		Text = "🎃 Auto Finish Happy",
		Default = false,
		Callback = function(p464)
			if p464 then
				if u1511 then
					return
				end

				u1511 = true
				pcall(v1526, true)
				task.spawn(function()
					local ok, result = pcall(t120.AutoFinishHappy)

					if not ok then
						voidwareInternal.Functions.Alert("❌ Auto Finish Happy error: " .. tostring(result), 4)
						warn("[AutoFinishHappy] Error: " .. tostring(result))
					end

					u1511 = false
					pcall(v1526, true)

					if AutoFinishHappyToggle and AutoFinishHappyToggle.SetValue then
						pcall(function()
							AutoFinishHappyToggle:SetValue(false)
						end)
					end
				end)
			else
				u1511 = false

				if t120._StopRevealMap then
					t120._StopRevealMap()
				end

				v1542()

				if u1512 then
					u1512()
					u1512 = nil
				end

				pcall(v1526, true)
				voidwareInternal.Functions.Alert("⏸️ Auto Finish Happy paused", 2)
			end
		end
	})

	v1443:AddButton("▶️ Run Auto Finish Happy Now", function()
		if not u1511 then
			u1511 = true
			pcall(v1526, true)
			task.spawn(function()
				local ok, result = pcall(t120.AutoFinishHappy)

				if not ok then
					voidwareInternal.Functions.Alert("❌ Auto Finish Happy error: " .. tostring(result), 4)
					warn("[AutoFinishHappy] Error: " .. tostring(result))
				end

				u1511 = false
				pcall(v1526, true)
			end)

			return
		end

		voidwareInternal.Functions.Alert("⚠️ Already running!", 3)
	end, [[Runs the full Happy quest flow:
1. Get scythe + start quest
2. Entity godmode
3. Auto campfire + map exploration
4. Bring items
5. Pumpkin cart loop
6. HP-watched enemy killing (15s/target)
7. Final delivery
8. Place Happy's head]])
	v1443:AddButton("⏹️ Stop Auto Finish Happy", function()
		if not u1511 then
			voidwareInternal.Functions.Alert("⚠️ Not running!", 2)

			return
		end

		u1511 = false

		if t120._StopRevealMap then
			pcall(t120._StopRevealMap)
		end

		v1542()

		if u1512 then
			pcall(u1512)
			u1512 = nil
		end

		if AutoFinishHappyToggle_ and AutoFinishHappyToggle_.SetValue then
			pcall(function()
				AutoFinishHappyToggle_:SetValue(false)
			end)
		end

		local currentStep = t123.currentStep

		if currentStep >= 1 and currentStep <= #t124 then
			v1540(currentStep, "⏹️ Stopped by user", 0, true)
		end

		pcall(v1526, true)
		voidwareInternal.Functions.Alert("⏹️ Auto Finish Happy stopped!", 3)
	end, "Aborts the Auto Finish Happy routine at any step")
	v1443:AddDivider()

	local t129 = {
		HappyHalloweenPlot5 = "Plot 5",
		HappyHalloweenPlot4 = "Plot 4",
		HappyHalloweenPlot3 = "Plot 3",
		HappyHalloweenPlot2 = "Plot 2",
		HappyHalloweenPlot1 = "Plot 1"
	}
	local t130 = {}

	t120.ResolveTranslation = function(p465)
		local v1648 = tostring(p465)

		for k, v in t129, nil, nil do
			if v == v1648 then
				return k
			end
		end
	end

	local HappyHalloweenPlaceTPOption = v1443:AddDropdown("HappyHalloweenPlaceTPOption", {
		Text = "🚀 Halloween Structure Teleport",
		Values = {},
		Multi = false,
		Default = nil
	})

	v1443:AddButton("Teleport to Halloween Structure", function()
		if Options.HappyHalloweenPlaceTPOption == nil or Options.HappyHalloweenPlaceTPOption.Value == nil then
			voidwareInternal.Functions.Alert("No Structure Selected!", 3)

			return
		end

		local v1652 = t120.ResolveTranslation(Options.HappyHalloweenPlaceTPOption.Value)

		if v1652 then
			voidwareInternal.Functions.TeleportToPlace(v1652)

			return
		end

		voidwareInternal.Functions.Alert("Something went wrong, please choose different structure!", 3)
	end)

	local t131 = {}
	local HappyHalloweenEnemyTPOption = v1443:AddDropdown("HappyHalloweenEnemyTPOption", {
		Text = "🚀 Halloween Enemy Teleport",
		Values = {},
		Multi = false,
		Default = nil
	})

	v1443:AddButton("Teleport to Halloween Enemy", function()
		local Value2 = Options.HappyHalloweenEnemyTPOption and Options.HappyHalloweenEnemyTPOption.Value

		if not Value2 then
			voidwareInternal.Functions.Alert("No Enemy Selected!", 3)

			return
		end

		local v1656 = t131[Value2]

		if not v1656 or not v1656.Parent then
			local Characters = workspace:FindFirstChild("Characters")

			if Characters then
				for _, child in ipairs(Characters:GetChildren()) do
					if child.Name == Value2 then
						v1656 = child
						t131[Value2] = child

						break
					end
				end
			end
		end

		if not v1656 or not v1656.Parent then
			voidwareInternal.Functions.Alert("Enemy no longer exists!", 3)

			return
		end

		if not LocalPlayer or not LocalPlayer.Character then
			voidwareInternal.Functions.Alert("No character!", 3)

			return
		end

		local pivot

		if not pcall(function()
			pivot = v1656:GetPivot()
		end) or not pivot then
			local PrimaryPart = v1656.PrimaryPart or v1656:FindFirstChildWhichIsA("BasePart", true)

			if not PrimaryPart then
				voidwareInternal.Functions.Alert("Couldn't resolve enemy position!", 3)

				return
			end

			pivot = PrimaryPart.CFrame
		end

		LocalPlayer.Character:PivotTo(pivot + Vector3.new(0, 3, 0))
		voidwareInternal.Functions.Alert("Teleported to " .. tostring(Value2), 2)
	end)
	v1443:AddButton("Teleport to Campfire", function()
		voidwareInternal.Functions.TeleportToPlace("Help Happy Halloween")
	end)
	t120.HandleObject = function(p466)
		t130[p466.Name] = p466

		local t132 = {}

		for k in t130, nil, nil do
			local v1664 = t129[k]

			if v1664 then
				if not table.find(t132, v1664) then
					table.insert(t132, v1664)
				end
			else
				warn("Invalid halloween object", k)
			end
		end

		HappyHalloweenPlaceTPOption:SetValues(t132)
	end
	task.spawn(function()
		lib:GiveSignal(workspace:WaitForChild("Map"):WaitForChild("Landmarks").ChildAdded:Connect(function(R)
			task.delay(0.3, function()
				if lib.Unloaded then
					return
				end

				if not (R ~= nil and R.Parent ~= nil and R:IsA("Model")) then
					return
				end

				if t129[R.Name] ~= nil then
					t120.HandleObject(R)
				end
			end)
		end))

		for R, R in workspace:WaitForChild("Map"):WaitForChild("Landmarks"):GetChildren() do
			if lib.Unloaded then
				break
			end

			task.wait(0.1)

			if not (R ~= nil and R.Parent ~= nil and R:IsA("Model")) then
				return
			end

			if t129[R.Name] ~= nil then
				t120.HandleObject(R)
			end
		end
	end)

	local function v1667(p467)
		if typeof(p467) == "string" then
			return p467:match("%s+With%s+Happy's%s+%S+$") ~= nil
		end

		return false
	end

	task.spawn(function()
		lib:GiveSignal(workspace:WaitForChild("Characters").ChildAdded:Connect(function(R)
			task.delay(0.3, function()
				if lib.Unloaded then
					return
				end

				if not (R ~= nil and R.Parent ~= nil and R:IsA("Model")) then
					return
				end

				local t = R
				local w = LocalPlayer.Character ~= t and (table.find(Value, t.Name) and t.Name or v1442(t.Name)) or "none"

				if v1667(R.Name) and t ~= LocalPlayer.Character and (table.find(Value, w) or string.find(w, "Child")) and not t:GetAttribute("NotAttackable") then
					t131[R.Name] = R

					local R = {}

					for t in t131 do
						if table.find(R, t) then
							continue
						end

						table.insert(R, t)
					end

					HappyHalloweenEnemyTPOption:SetValues(R)
				end
			end)
		end))

		for R, R in workspace:WaitForChild("Characters"):GetChildren() do
			if lib.Unloaded then
				break
			end

			task.wait(0.1)

			if not (R ~= nil and R.Parent ~= nil and R:IsA("Model")) then
				return
			end

			local t = R

			if v1667(R.Name) then
				local w = LocalPlayer.Character ~= t and (table.find(Value, t.Name) and t.Name or v1442(t.Name)) or "none"

				if t ~= LocalPlayer.Character and (table.find(Value, w) or string.find(w, "Child")) and not t:GetAttribute("NotAttackable") then
					t131[R.Name] = R

					local R = {}

					for y in t131 do
						if table.find(R, y) then
							continue
						end

						table.insert(R, y)
					end

					HappyHalloweenEnemyTPOption:SetValues(R)
				end
			end
		end

		lib:GiveSignal(workspace:WaitForChild("Characters").ChildRemoved:Connect(function(R)
			task.delay(0.3, function()
				if lib.Unloaded then
					return
				end

				if not (R ~= nil and R.Parent ~= nil and R:IsA("Model")) then
					return
				end

				local y = R

				if v1667(R.Name) then
					t131[R.Name] = nil

					local R = {}

					for y in t131 do
						if table.find(R, y) then
							continue
						end

						table.insert(R, y)
					end

					HappyHalloweenEnemyTPOption:SetValues(R)
				end
			end)
		end))
	end)
	v1443:AddDivider()

	local t133 = {
		"Happy's Left Arm",
		"Happy's Hat",
		"Happy's Left Leg",
		"Happy's Right Leg",
		"Happy's Torso",
		"Happy's Right Arm"
	}

	voidwareInternal.Functions.CreateCustomDropdown(v1443, "HalloweenBringOption", {
		Text = "Bring Choice",
		Values = t133,
		Default = t133,
		Multi = true
	})
	v1443:AddButton("Bring Selected Items", function()
		local Value2 = Options.HalloweenBringOption and Options.HalloweenBringOption.Value or {}

		if not (#Value2 < 1) then
			voidwareInternal.Functions.BringItems("HalloweenBring", Value2, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			return
		end

		voidwareInternal.Functions.Alert("No options selected!", 1.5)
	end)
	v1443:AddButton("Bring Pumpkins", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Pumpkins", { "Pumpkin" }, nil, nil, nil, game.workspace.Items["Happy's Torso"]:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)
	v1443:AddDivider()
	v1443:AddToggle("WebBallAuraToggle", {
		Text = "WebBall Aura",
		Default = false
	})
	Toggles.WebBallAuraToggle:OnChanged(function(p468)
		if p468 then
			voidwareInternal.Functions.Alert("WebBall Aura Enabled!", 3)
		else
			voidwareInternal.Functions.Alert("WebBall Aura Disabled", 3)
		end
	end)
	v1443:AddButton("Get Scythe", function()
		local v1683 = false

		for i = 1, 5 do
			v1683 = t120.InitEvent()

			if not v1683 then
				task.wait(1)
			end
		end

		if v1683 then
			voidwareInternal.Functions.Alert("Scythe gotten!", 3)
			task.spawn(function()
				game:GetService("ReplicatedStorage").RemoteEvents.RequestStartHelpHappyQuest:FireServer()
			end)
		else
			voidwareInternal.Functions.Alert("Couldn't get the scythe :C", 3)
		end
	end)
end

v1443:AddDivider()
v1443:AddButton("Become Invincible", function()
	if not u678 then
		voidwareInternal.Functions.Alert(s1, 3)

		return
	end

	voidwareInternal.Functions.Alert("You are now invincible 🔥", 3)

	local ClientTriggerNPCAttack = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("ClientTriggerNPCAttack")

	if ClientTriggerNPCAttack then
		ClientTriggerNPCAttack:Destroy()
	end

	local NPCProjectileDamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("NPCProjectileDamagePlayer")

	if NPCProjectileDamagePlayer then
		NPCProjectileDamagePlayer:Destroy()
	end
end, "Makes you unhitable by other entities \n Helpful for the autofarm")

local v1687 = t8.Main:AddLeftGroupbox("Bee Update", "chess-queen")

do
	local t134 = {}
	local n50 = 0
	local u1690 = false
	local u1691 = false
	local u1692
	local s7 = "⏸️ Idle"
	local s8 = "⏸️ Idle"
	local t135 = {}
	local n51 = 0
	local n52 = 0

	voidwareInternal.Functions.ResolvePollenCountFromGui = function(p469)
		local ok, result = pcall(function()
			return tonumber(p469.Text)
		end)

		if ok == nil or ok ~= true or result == nil or type(result) ~= "number" then
			warn("Couldn't resolve pollen count from gui!")

			return 0, false
		end

		return result, true
	end

	local function v1700()
		local ok, result = pcall(function()
			return LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("PollenAmount"):WaitForChild("TextLabel")
		end)

		if ok and result and result.Parent then
			if result.ClassName == "TextLabel" then
				local v1703, v1704 = voidwareInternal.Functions.ResolvePollenCountFromGui(result)

				if v1704 then
					return v1703
				end
			end
		end

		return n52
	end

	voidwareInternal.Functions.ResolveFlowerCountFromGui = function(p470)
		local ok, result = pcall(function()
			return tonumber(p470.Text)
		end)

		if ok ~= nil and ok == true and result ~= nil and type(result) == "number" then
			return result, true
		end

		warn("Couldn't resolve flower count from gui!")

		return 0, false
	end
	task.spawn(function()
		local ok, result = pcall(function()
			return LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("FlowerAmount"):WaitForChild("TextLabel")
		end)

		if ok == nil or ok ~= true or result == nil or result.Parent == nil or result.ClassName ~= "TextLabel" then
			warn("Couldn't set up FlowerCount connection!")
		end

		local ResolveFlowerCountFromGui = voidwareInternal.Functions.ResolveFlowerCountFromGui

		if n50 < 0 then
			n50 = 0
		end

		if n50 == 0 then
			n50 = ResolveFlowerCountFromGui(result)
		end

		lib:GiveSignal(result:GetPropertyChangedSignal("Text"):Connect(function()
			task.wait(0.1)

			local v1710, v1711 = ResolveFlowerCountFromGui(result)

			if not v1711 then
				return
			end

			task.wait(0.1)

			if not result.Parent.Visible then
				return
			end

			n50 = v1710
		end))
	end)

	local v1712 = v1687:AddLabel("🐝 Beehives Status")
	local t136 = {}

	local function v1714()
		local n53 = 0
		local n54 = 0
		local n55 = 0
		local n56 = 0
		local v1719 = u1690 and "🟢" or "⏸️"
		local t137 = { string.format("🌾 Auto-Pollinate: %s %s", u1691 and "🟢" or "⏸️", s8) }

		table.insert(t137, string.format("🤖 Auto-Farm: %s %s", v1719, s7))
		table.insert(t137, "─────────────────────────────────────")

		if next(t136) == nil then
			table.insert(t137, "🐝 No Beehives Found!")
			table.insert(t137, "⚪ Waiting for beehives to appear...")
		else
			for k, v in pairs(t136) do
				n56 += 1
				table.insert(t137, "🏠 " .. tostring(k))

				for k2, v3 in pairs(v) do
					local s9 = "🍯"
					local s10 = ""

					if k2 == "Honey" then
						n53 += tonumber(v3) or 0
					elseif k2 == "HoneyPerMinute" then
						k2 = "Honey/Min"
						s9 = "⚡"
						n54 += tonumber(v3) or 0
					elseif k2 == "Level" then
						s9 = "⭐"

						local v1727 = tonumber(v3) or 0

						if v1727 >= 3 then
							n55 += 1
						end

						s10 = " " .. string.rep("★", math.min(v1727, 3)) .. string.rep("☆", math.max(0, 3 - math.min(v1727, 3)))
					end

					local v1728 = tostring(v3)

					if type(v3) == "number" then
						if k2 == "Honey/Min" or k2 == "Honey" then
							v1728 = tostring(math.floor(v3))
						else
							v1728 = tostring(math.floor(v3))
						end
					end

					table.insert(t137, string.format("  %s %s: %s%s", s9, k2, v1728, s10))
				end
			end

			table.insert(t137, "")
			table.insert(t137, "══════════════════════════════════════════")
			n52 = n53
			table.insert(t137, string.format("📊 TOTAL: 🍯 %s  |  ⚡ %s/min", tostring(math.floor(n53)), tostring(math.floor(n54))))

			local n57 = 0

			for _ in t136, nil, nil do
				n57 += 1
			end

			table.insert(t137, string.format("%s Active Beehives: %s", n57 >= 5 and "🟢" or n57 >= 3 and "🟡" or "🔴", n57))

			if n56 > 0 then
				local v1731 = math.floor(n55 / n56 * 100)

				table.insert(t137, string.format("🎯 Max Level (%d★): %d/%d (%.1f%%)", 3, n55, n56, v1731))
			end
		end

		table.insert(t137, "")
		table.insert(t137, "🌸 Flowers: " .. n50)
		table.insert(t137, "🌾 Pollen: " .. math.floor(n52) .. string.format(" (Threshold: %d)", 70))
		table.insert(t137, string.format("⏱️ Cooldown: %ds", math.max(0, 5 - (os.time() - n51))))
		table.insert(t137, string.format("🎯 Target per cycle: %s flowers", 30))

		if changedFrom == "Wind" or changedFrom == "WindUI" then
			v1712:SetDesc(table.concat(t137, "\n"))
		else
			v1712:SetText(table.concat(t137, "\n"))
		end
	end
	local function v1732()
		if not u1691 then
			return false
		end

		local now = os.time()

		if now - n51 < 5 then
			s8 = string.format("⏳ Cooldown: %ds", 5 - (now - n51))
			pcall(v1714)

			return false
		end

		local v1734 = n52

		if v1734 < 70 then
			s8 = string.format("🌾 Need %d more pollen (have %d/%d)", 70 - v1734, v1734, 70)
			pcall(v1714)

			return false
		end

		print("[Pollination] Firing server pollination event... (Pollen: " .. v1734 .. ")")
		s8 = "🌾 Pollinating server..."
		pcall(v1714)

		local ok, result = pcall(function()
			game:GetService("ReplicatedStorage").RemoteEvents.RequestPollinateServer:FireServer()
		end)

		if not ok then
			voidwareInternal.Functions.Alert("❌ Failed to pollinate server: " .. tostring(result), 3)
			print("[Pollination] Error: " .. tostring(result))
			s8 = "❌ Error pollinating"
			pcall(v1714)

			return false
		end

		n51 = os.time()
		voidwareInternal.Functions.Alert(string.format([[🌾🌾🌾 SERVER POLLINATED! 🌾🌾🌾
💪 All beehives reset and boosted!
⏱️ Next pollination in %ds]], 5), 5)
		print("[Pollination] Server pollinated successfully!")
		s8 = "✅ Pollinated! Waiting for cooldown..."
		pcall(v1714)

		for k in pairs(t135) do
			t135[k].currentLevel = 0
		end

		return true
	end
	local function v1738()
		print("[Auto-Pollinate] Starting auto-pollinate loop...")
		u1691 = true
		s8 = "🔄 Starting..."
		pcall(v1714)

		while u1691 do
			if v1732() then
				local now = os.time()

				while u1691 and os.time() - now < 5 do
					s8 = string.format("⏳ Cooldown: %ds remaining", math.max(0, 5 - (os.time() - now)))
					pcall(v1714)
					task.wait(1)
				end
			else
				task.wait(2)
			end

			if u1691 and os.time() - n51 >= 5 then
				local v1740 = n52

				if v1740 < 70 then
					s8 = string.format("🌾 Need %d more pollen (have %d/%d)", 70 - v1740, v1740, 70)
				else
					s8 = string.format("🌾 Ready to pollinate! (have %d/%d)", v1740, 70)
				end

				pcall(v1714)
			end
		end

		s8 = "⏸️ Stopped"
		pcall(v1714)
		print("[Auto-Pollinate] Loop ended")
	end

	local t138 = {}
	local t139 = {}
	local t140 = {
		"Honey",
		"HoneyPerMinute",
		"Level"
	}

	voidwareInternal.Functions.InitAttributeForBeehiveStatusWithId = function(p471, p472, p473)
		t136[p472] = t136[p472] or {}

		local attribute = p471:GetAttribute(p473)

		t136[p472][p473] = attribute or "Unknown"

		if p473 == "Level" then
			t135[p472] = t135[p472] or {
				currentLevel = 0,
				name = p471.Name
			}

			local currentLevel = t135[p472].currentLevel or 0
			local currentLevel2 = tonumber(attribute) or 0

			if currentLevel < currentLevel2 and currentLevel2 > 0 then
				local v1747 = string.format("🎉 %s leveled up to Level %d! %s", p471.Name, currentLevel2, string.rep("⭐", currentLevel2))

				voidwareInternal.Functions.Alert(v1747, 4)
				print("[Beehive] " .. v1747)

				if currentLevel2 >= 3 then
					local v1748 = string.format("🏆 %s has reached MAX LEVEL %d! %s", p471.Name, 3, string.rep("👑", 3))

					voidwareInternal.Functions.Alert(v1748, 4)
					print("[Beehive] " .. v1748)
				end

				t135[p472].currentLevel = currentLevel2
				pcall(v1714)
			end

			t135[p472].currentLevel = currentLevel2
		end

		pcall(v1714)
		lib:GiveSignal(p471:GetAttributeChangedSignal(p473):Connect(function()
			local attribute2 = p471:GetAttribute(p473)

			t136[p472][p473] = attribute2 or "Unknown"

			if p473 == "Level" then
				local currentLevel = t135[p472] and t135[p472].currentLevel or 0
				local currentLevel2 = tonumber(attribute2) or 0

				if currentLevel < currentLevel2 and currentLevel2 > 0 then
					local v1752 = string.format("🎉 %s leveled up to Level %d! %s", p471.Name, currentLevel2, string.rep("⭐", currentLevel2))

					voidwareInternal.Functions.Alert(v1752, 4)
					print("[Beehive] " .. v1752)

					if currentLevel2 >= 3 then
						local v1753 = string.format("🏆 %s has reached MAX LEVEL %d! %s", p471.Name, 3, string.rep("👑", 3))

						voidwareInternal.Functions.Alert(v1753, 4)
						print("[Beehive] " .. v1753)
						CheckAllMaxLevel()
					end

					t135[p472].currentLevel = currentLevel2
				end

				t135[p472].currentLevel = currentLevel2
				pcall(v1714)
			end

			pcall(v1714)
		end))
	end
	voidwareInternal.Functions.InitBeehiveStatus = function(p474)
		local v1754
		local v1755 = geniter(t139, nil, nil)

		while true do
			local v1756 = table.pack(v1755())

			if not v1756[1] then
				break
			end

			local v1757 = v1756[2]

			if v1756[3] == p474 then
				v1754 = tostring(v1757)

				break
			end
		end

		v1754 = v1754 or "Beehive_" .. v1333()
		t136[v1754] = t136[v1754] or {}
		t135[v1754] = {
			currentLevel = 0,
			name = p474.Name
		}

		for _, v in t140, nil, nil do
			voidwareInternal.Functions.InitAttributeForBeehiveStatusWithId(p474, v1754, v)
		end

		pcall(v1714)
	end
	voidwareInternal.Functions.ResolveBeehiveData = function(p475)
		local t141 = {}

		for _, v in t140, nil, nil do
			t141[v] = p475:GetAttribute(v)
		end

		return t141
	end
	voidwareInternal.Functions.DepositFlowerToBeehive = function(p476)
		game:GetService("ReplicatedStorage").RemoteEvents.RequestPlantBeehiveFlower:InvokeServer(p476)
	end

	local function v1763()
		local v1764 = true
		local n58 = 0
		local n59 = 0

		for _, v in pairs(t136) do
			n58 += 1

			if (tonumber(v.Level) or 0) >= 3 then
				n59 += 1
			else
				v1764 = false
			end
		end

		if not v1764 or not (n58 > 0) then
			return false
		end

		local v1769 = string.format("🏆🎉 ALL BEEHIVES HAVE REACHED MAX LEVEL %d! 🎉🏆\n%s", 3, string.rep("👑", 10))

		voidwareInternal.Functions.Alert(v1769, 5)
		print("[Auto-Farm] " .. v1769)

		return true
	end
	local function v1770()
		for _, v in pairs(t136) do
			if (tonumber(v.Level) or 0) < 3 then
				return true
			end
		end

		return false
	end
	local function v1773()
		local v1774
		local huge = math.huge

		for _, v in pairs(t134) do
			if v and v.Parent and v.PrimaryPart then
				local attribute = v:GetAttribute("Level") or 0

				if attribute < 3 and attribute < huge then
					huge = attribute
					v1774 = v
				end
			end
		end

		return v1774
	end
	local function v1779(p477, p478)
		local n60 = 0
		local t142 = {}
		local Position = LocalPlayer.Character.PrimaryPart.Position

		for _, flower in pairs(voidwareInternal.Flowers) do
			if flower and flower.PrimaryPart then
				local Position2 = flower:GetPrimaryPartCFrame().Position

				table.insert(t142, {
					flower = flower,
					distance = (Position - Position2).Magnitude,
					position = Position2
				})
			end
		end

		table.sort(t142, function(p479, p480)
			return p479.distance < p480.distance
		end)

		if #t142 == 0 then
			return 0
		end

		for _, v in ipairs(t142) do
			if not p478() or p477 <= n60 then
				break
			end

			local flower = v.flower

			LocalPlayer.Character:PivotTo(CFrame.new(flower:GetPrimaryPartCFrame().Position + Vector3.new(0, 5, 0)))
			task.wait(0.15)

			if t27.CheckCollectCurrency(flower) then
				n60 += 1
			end

			task.wait(0.1)

			if n60 % 5 == 0 then
				s7 = string.format("🔄 Collecting: %d/%d flowers", n60, p477)
				pcall(v1714)
			end
		end

		return n60
	end
	local function v1789(p481, p482, p483)
		local n61 = 0

		if not p481 then
			return 0
		end

		LocalPlayer.Character:PivotTo(CFrame.new(p481:GetPrimaryPartCFrame().Position + Vector3.new(0, 5, 0)))
		task.wait(0.3)

		for i = 1, math.ceil(p482 / 10) do
			if p483() then
				local v1792 = math.min(10, p482 - (i - 1) * 10)

				if not (v1792 <= 0) then
					for i2 = 1, v1792 do
						if not p483() then
							break
						end

						voidwareInternal.Functions.DepositFlowerToBeehive(p481)
						task.wait(0.05)
						n61 += 1
					end

					s7 = string.format("🏠 Depositing: %d/%d flowers to %s (Level %d)", n61, p482, p481.Name, p481:GetAttribute("Level") or 0)
					pcall(v1714)
					task.wait(0.2)

					continue
				end
			end

			break
		end

		return n61
	end
	local function v1794(p484)
		print("[Auto-Farm] Starting flower collection and deposit...")
		u1690 = true
		s7 = "🔄 Starting..."
		pcall(v1714)

		if not LocalPlayer or not LocalPlayer.Character then
			voidwareInternal.Functions.Alert("❌ Player not found!", 3)
			u1690 = false
			s7 = "❌ Error"
			pcall(v1714)

			return
		end

		local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
		local u1796 = true
		local n62 = 0
		local n63 = 0
		local n64 = 0
		local n65 = 0
		local v1801 = false
		local v1802 = voidwareInternal.Functions.CreateStopButton(function(p485)
			u1796 = false
			u1690 = false
			s7 = "⏹️ Stopped"

			if p485 then
				print("[Auto-Farm] Stopped by user")
				voidwareInternal.Functions.Alert("⏹️ Auto-farm stopped!", 3)
				pcall(v1714)

				if p484 ~= nil and Toggles[p484] ~= nil then
					p484 = Toggles[p484]
					p484:SetValue(false)
				end
			end
		end)

		local function v1803()
			return u1796 and u1690
		end
		local function v1804()
			if not u1796 then
				return
			end

			u1796 = false
			u1690 = false
			s7 = "⏸️ Stopped"
			v1802:Clean()
			voidwareInternal.Functions.ToggleNoclip(false)
			LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
			pcall(v1714)
		end

		u1692 = v1804

		while v1803() do
			if not v1770() then
				if not v1801 then
					v1801 = true

					local v1805 = string.format([[🏆🎉 ALL BEEHIVES AT MAX LEVEL %d! 🎉🏆
%s
⏸️ Auto-farm paused until a beehive needs leveling.]], 3, string.rep("👑", 10))

					voidwareInternal.Functions.Alert(v1805, 5)
					print("[Auto-Farm] " .. v1805)
				end

				s7 = "⏸️ All beehives at max level! Waiting..."
				pcall(v1714)
				task.wait(3)

				continue
			end

			v1801 = false
			n65 += 1
			task.wait(0.3)

			local v1806 = n50
			local v1807 = 30 - v1806

			if v1806 >= 30 then
				s7 = string.format("✅ Cycle %d - Already have %d flowers, skipping collection", n65, v1806)
				pcall(v1714)
				voidwareInternal.Functions.Alert(string.format("✅ Already have %d flowers, depositing directly!", v1806), 2)
				v1807 = 0
			else
				s7 = string.format("🔄 Cycle %d - Need %d more flowers (have %d/%d)", n65, v1807, v1806, 30)
				pcall(v1714)
			end

			local v1808, v1809, attribute, v1811, v1812, attribute2

			if v1807 > 0 then
				local v1814 = v1779(v1807, v1803)

				if v1803() then
					if v1814 == 0 then
						s7 = "⏳ No flowers found, waiting..."
						pcall(v1714)
						voidwareInternal.Functions.Alert("⏳ No flowers available, waiting...", 2)
						task.wait(2)

						continue
					end

					n62 += v1814
					voidwareInternal.Functions.Alert(string.format("🌸 Collected %d flowers! (Total: %d)", v1814, n50), 2)
					task.wait(0.5)

					if not v1803() then
						if v1803() then
							s7 = string.format("🔄 Cycle %d complete. Starting next cycle...", n65)
							pcall(v1714)
							task.wait(0.5)
						end

						continue
					end

					task.wait(0.3)
					v1808 = math.min(n50, 30)

					if not (v1808 > 0) then
						s7 = "⏳ No flowers to deposit"
						pcall(v1714)
						task.wait(1)

						if v1803() then
							s7 = string.format("🔄 Cycle %d complete. Starting next cycle...", n65)
							pcall(v1714)
							task.wait(0.5)
						end

						continue
					end

					v1809 = v1773()

					if not v1809 then
						s7 = "⚠️ No beehives below max level available!"
						voidwareInternal.Functions.Alert("⚠️ All beehives at max level or none found!", 3)
						pcall(v1714)
						task.wait(2)

						if v1803() then
							s7 = string.format("🔄 Cycle %d complete. Starting next cycle...", n65)
							pcall(v1714)
							task.wait(0.5)
						end

						continue
					end

					attribute = v1809:GetAttribute("Level") or 0
					s7 = string.format("🏠 Cycle %d - Depositing %d flowers to %s (Level %d/%d)", n65, v1808, v1809.Name, attribute, 3)
					pcall(v1714)
					v1811 = v1789(v1809, v1808, v1803)

					if v1803() then
						if v1811 > 0 then
							n63 += v1811
							task.wait(0.3)
							v1812 = v1808 - n50

							if v1812 <= 0 then
								v1812 = v1811
							end

							attribute2 = v1809:GetAttribute("Level") or 0

							if v1812 > 0 then
								voidwareInternal.Functions.Alert(string.format("✅ Deposited %d flowers to %s (Level %d→%d)", v1812, v1809.Name, attribute, attribute2), 2)
							end

							if attribute2 >= 3 then
								voidwareInternal.Functions.Alert(string.format("🏆 %s reached MAX LEVEL %d! %s", v1809.Name, 3, string.rep("👑", 3)), 4)
							end
						else
							n64 += v1808
							voidwareInternal.Functions.Alert("⚠️ Failed to deposit flowers!", 3)
						end

						if v1803() then
							s7 = string.format("🔄 Cycle %d complete. Starting next cycle...", n65)
							pcall(v1714)
							task.wait(0.5)
						end

						continue
					end
				end
			else
				if not v1803() then
					if v1803() then
						s7 = string.format("🔄 Cycle %d complete. Starting next cycle...", n65)
						pcall(v1714)
						task.wait(0.5)
					end

					continue
				end

				task.wait(0.3)
				v1808 = math.min(n50, 30)

				if not (v1808 > 0) then
					s7 = "⏳ No flowers to deposit"
					pcall(v1714)
					task.wait(1)

					if v1803() then
						s7 = string.format("🔄 Cycle %d complete. Starting next cycle...", n65)
						pcall(v1714)
						task.wait(0.5)
					end

					continue
				end

				v1809 = v1773()

				if not v1809 then
					s7 = "⚠️ No beehives below max level available!"
					voidwareInternal.Functions.Alert("⚠️ All beehives at max level or none found!", 3)
					pcall(v1714)
					task.wait(2)

					if v1803() then
						s7 = string.format("🔄 Cycle %d complete. Starting next cycle...", n65)
						pcall(v1714)
						task.wait(0.5)
					end

					continue
				end

				attribute = v1809:GetAttribute("Level") or 0
				s7 = string.format("🏠 Cycle %d - Depositing %d flowers to %s (Level %d/%d)", n65, v1808, v1809.Name, attribute, 3)
				pcall(v1714)
				v1811 = v1789(v1809, v1808, v1803)

				if v1803() then
					if v1811 > 0 then
						n63 += v1811
						task.wait(0.3)
						v1812 = v1808 - n50

						if v1812 <= 0 then
							v1812 = v1811
						end

						attribute2 = v1809:GetAttribute("Level") or 0

						if v1812 > 0 then
							voidwareInternal.Functions.Alert(string.format("✅ Deposited %d flowers to %s (Level %d→%d)", v1812, v1809.Name, attribute, attribute2), 2)
						end

						if attribute2 >= 3 then
							voidwareInternal.Functions.Alert(string.format("🏆 %s reached MAX LEVEL %d! %s", v1809.Name, 3, string.rep("👑", 3)), 4)
						end
					else
						n64 += v1808
						voidwareInternal.Functions.Alert("⚠️ Failed to deposit flowers!", 3)
					end

					if v1803() then
						s7 = string.format("🔄 Cycle %d complete. Starting next cycle...", n65)
						pcall(v1714)
						task.wait(0.5)
					end

					continue
				end
			end

			break
		end

		v1804()

		if n62 > 0 or n63 > 0 then
			local v1815 = string.format([[📊 Auto-Farm Complete!
🌸 Collected: %d
🏠 Deposited: %d
❌ Failed: %d
🔄 Cycles: %d]], n62, n63, n64, n65)

			voidwareInternal.Functions.Alert(v1815, 4)
			print("[Auto-Farm] " .. string.gsub(v1815, "\n", " | "))
		end

		if v1763() then
			voidwareInternal.Functions.Alert(string.format("🏆 ALL BEEHIVES REACHED LEVEL %d! 🏆\n%s", 3, string.rep("🎉", 10)), 5)
		end
	end

	v1687:AddDivider()
	v1687:AddButton("Teleport to Giant Beehive", function()
		voidwareInternal.Functions.TeleportToPlace("Giant Beehive", 15)
	end)
	v1687:AddDivider()
	v1687:AddButton("Become Invincible", function()
		if not u678 then
			voidwareInternal.Functions.Alert(s1, 3)

			return
		end

		voidwareInternal.Functions.Alert("You are now invincible 🔥", 3)

		local ClientTriggerNPCAttack = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("ClientTriggerNPCAttack")

		if ClientTriggerNPCAttack then
			ClientTriggerNPCAttack:Destroy()
		end

		local NPCProjectileDamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("NPCProjectileDamagePlayer")

		if NPCProjectileDamagePlayer then
			NPCProjectileDamagePlayer:Destroy()
		end
	end, "Makes you unhitable by other entities \n Helpful for the autofarm")
	v1687:AddDivider()
	v1687:AddToggle("AutoPollinateToggle", {
		Text = "🌾 Auto-Pollinate Server (70+ pollen)",
		Default = false,
		Callback = function(p486)
			if p486 then
				u1691 = true
				task.spawn(function()
					v1738()
				end)
				voidwareInternal.Functions.Alert("🌾 Auto-pollinate started! Will pollinate at 70+ pollen", 3)
			else
				u1691 = false
				s8 = "⏸️ Paused"
				pcall(v1714)
				voidwareInternal.Functions.Alert("⏸️ Auto-pollinate paused", 2)
			end
		end
	})
	v1687:AddButton("🌾 Manual Pollinate Server Now", function()
		if not LocalPlayer or not LocalPlayer.Character then
			voidwareInternal.Functions.Alert("❌ Player not found!", 3)

			return
		end

		local now = os.time()

		if now - n51 < 5 then
			local v1819 = 5 - (now - n51)

			voidwareInternal.Functions.Alert(string.format("⏳ Please wait %ds before pollinating again!", math.floor(v1819)), 3)

			return
		end

		if n52 < 70 then
			voidwareInternal.Functions.Alert(string.format("🌾 Need %d more pollen! (have %d/%d)", 70 - n52, n52, 70), 3)

			return
		end

		local ok, result = pcall(function()
			local RequestPollinateServer = game:GetService("ReplicatedStorage").RemoteEvents.RequestPollinateServer

			RequestPollinateServer:FireServer()
		end)

		if ok then
			n51 = os.time()
			voidwareInternal.Functions.Alert("🌾🌾🌾 SERVER POLLINATED! 🌾🌾🌾\n💪 All beehives reset and boosted!", 5)
			print("[Pollination] Manual server pollinated!")
			pcall(v1714)
		else
			voidwareInternal.Functions.Alert("❌ Failed to pollinate server: " .. tostring(result), 3)
		end
	end)
	v1687:AddDivider()
	v1687:AddToggle("AutoFarmToggle", {
		Text = "🤖 Auto-Farm Flowers to Beehives",
		Default = false,
		Callback = function(p487)
			if p487 then
				task.spawn(function()
					v1794(AutoFarmToggle)
				end)
			else
				if u1692 then
					u1692()
					u1692 = nil
				end

				u1690 = false
				s7 = "⏸️ Paused"
				pcall(v1714)
				voidwareInternal.Functions.Alert("⏸️ Auto-farm paused", 2)
			end
		end
	})
	v1687:AddButton("🌺 Deposit All Flowers to Best Beehive", function()
		if not LocalPlayer or not LocalPlayer.Character then
			voidwareInternal.Functions.Alert("❌ Player not found!", 3)

			return
		end

		local v1823 = v1773()

		if not v1823 then
			voidwareInternal.Functions.Alert("❌ No beehives below max level found!", 3)

			return
		end

		local v1824 = n50

		if v1824 <= 0 then
			voidwareInternal.Functions.Alert("🌸 No flowers to deposit!", 3)

			return
		end

		LocalPlayer.Character:PivotTo(CFrame.new(v1823:GetPrimaryPartCFrame().Position + Vector3.new(0, 5, 0)))
		task.wait(0.3)

		local n66 = 0
		local v1826 = math.min(v1824, 50)
		local v1827 = math.ceil(v1824 / v1826)
		local attribute = v1823:GetAttribute("Level") or 0

		for i = 1, v1827 do
			local v1830 = math.min(v1826, v1824 - (i - 1) * v1826)

			if v1830 <= 0 then
				break
			end

			for i2 = 1, v1830 do
				voidwareInternal.Functions.DepositFlowerToBeehive(v1823)
				task.wait(0.05)
				n66 += 1
			end

			voidwareInternal.Functions.Alert(string.format("🌺 Deposited %d/%d flowers to %s (Level %d)", n66, v1824, v1823.Name, v1823:GetAttribute("Level") or 0), 2)
			task.wait(0.2)
		end

		local attribute2 = v1823:GetAttribute("Level") or 0

		voidwareInternal.Functions.Alert(string.format("✅ Successfully deposited %d flowers! %s Level: %d → %d", n66, v1823.Name, attribute, attribute2), 3)

		if attribute2 >= 3 then
			voidwareInternal.Functions.Alert(string.format("🏆 %s reached MAX LEVEL %d! 🎉", v1823.Name, 3), 4)
		end
	end)
	v1687:AddDivider()

	local BeehiveTPOption = v1687:AddDropdown("BeehiveTPOption", {
		Text = "🚀 Beehive Teleport",
		Values = {},
		Multi = false,
		Default = nil
	})

	v1687:AddButton("🧭 Teleport To Chosen Beehive", function()
		if voidwareInternal.Functions.CheckBeehiveDropdownTranslations() then
			voidwareInternal.Functions.Alert("❌ Issue teleporting, please try again", 3)

			return
		end

		if not voidwareInternal.Functions.IsBeehiveDropdownValue() then
			if #t138 > 0 then
				voidwareInternal.Functions.Alert("⚠️ Please choose a beehive from the dropdown!", 3)
			else
				voidwareInternal.Functions.Alert("😅 No Beehives found!", 3)
			end

			return
		end

		if not voidwareInternal.Functions.TeleportToBeehiveFromDropdownValue() then
			voidwareInternal.Functions.Alert("❌ Unable to teleport!", 3)

			return
		end

		voidwareInternal.Functions.Alert("✅ Teleported successfully! 🎉", 2)
	end)
	voidwareInternal.Functions.TeleportToBeehiveFromDropdownValue = function()
		local BeehiveTPOption2 = Options.BeehiveTPOption

		BeehiveTPOption2 = BeehiveTPOption2 and Options.BeehiveTPOption.Value

		if not BeehiveTPOption2 then
			return
		end

		local v1835 = t139[tostring(BeehiveTPOption2)]

		if not v1835 then
			return
		end

		if not v1835.Parent then
			return
		end

		if not v1835.PrimaryPart then
			return
		end

		if LocalPlayer.Character then
			LocalPlayer.Character:PivotTo(v1835:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			return true
		end
	end
	voidwareInternal.Functions.IsBeehiveDropdownValue = function()
		local Value2 = Options.BeehiveTPOption and Options.BeehiveTPOption.Value

		if Value2 then
			return t139[tostring(Value2)] ~= nil
		end

		return false
	end
	voidwareInternal.Functions.RefreshBeehiveDropdown = function()
		local t143 = {}

		for k in t139, nil, nil do
			local v1839 = tostring(k)

			if not t143[v1839] then
				table.insert(t143, v1839)
			end
		end

		t138 = t143
		BeehiveTPOption:SetValues(t138)
	end
	voidwareInternal.Functions.CheckBeehiveDropdownTranslations = function()
		local v1840 = false

		for k, v in t139, nil, nil do
			if v == nil or v.Parent == nil or v.PrimaryPart == nil then
				t139[k] = nil
				v1840 = true
			end
		end

		if v1840 then
			voidwareInternal.Functions.RefreshBeehiveDropdown()
		end

		return v1840
	end
	voidwareInternal.Functions.ModifyBeehiveDropdown = function(p488)
		if p488 ~= nil and p488.Parent ~= nil then
			if p488:IsA("Model") then
				if table.find(t139, p488) then
					return
				end

				t139[p488.Name .. "_" .. v1333()] = p488

				if not voidwareInternal.Functions.CheckBeehiveDropdownTranslations() then
					voidwareInternal.Functions.RefreshBeehiveDropdown()
				end

				return
			end
		end
	end

	local function v1843(p489)
		if p489 == nil or p489.Parent == nil or not p489:IsA("Model") then
			return
		end

		print(p489)

		if table.find({
			"Beehive Birch Tree",
			"Beehive"
		}, p489.Name) then
			pcall(voidwareInternal.Functions.ModifyBeehiveDropdown, p489)
		end
	end

	v24(function()
		t134 = collection("Beehive", function(p490, p491)
			task.spawn(function()
				if p491 ~= nil then
					if p491.Parent ~= nil and p491:IsA("Model") then
						table.insert(p490, p491)
						task.wait(0.15)
						pcall(function()
							p491.Destroying:Connect(function()
								local v1844 = table.find(t134, p491)

								if v1844 then
									table.remove(t134, v1844)
								end
							end)
						end)
						v1843(p491)
						task.delay(0.15, function()
							voidwareInternal.Functions.InitBeehiveStatus(p491)
						end)

						return
					end
				end
			end)
		end)
	end, 5)
	pcall(v1714)
end

do
	local v1845 = t8.Main:AddLeftGroupbox("Alien Update", "life-buoy")

	v1845:AddDropdown("AlienUpdateTPOptions", {
		Text = "Location TP",
		Values = {
			"Crashed UFO Repairable",
			"Alien Water Hole"
		},
		Multi = false,
		Default = "Crashed UFO Repairable",
		SearchBarEnabled = true
	})
	v1845:AddButton("Teleport to location", function()
		local Value2 = Options.AlienUpdateTPOptions.Value
		local v1847 = workspace.Map.Landmarks:FindFirstChild(tostring(Value2))

		if v1847 == nil then
			voidwareInternal.Functions.Alert(tostring(Value2) .. " structure hasn't spawned on the map yet! Try exploring the map :D")
		else
			if v1847.Parent == nil or v1847.ClassName ~= "Model" or v1847.PrimaryPart == nil then
				voidwareInternal.Functions.Alert(tostring(Value2) .. " structure hasn't spawned on the map yet! Try exploring the map :D")

				return
			end

			LocalPlayer.Character:PivotTo(v1847:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)
	v1845:AddDivider()
	v1845:AddButton("Become Invincible", function()
		if not u678 then
			voidwareInternal.Functions.Alert(s1, 3)

			return
		end

		voidwareInternal.Functions.Alert("You are now invincible 🔥", 3)

		local ClientTriggerNPCAttack = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("ClientTriggerNPCAttack")

		if ClientTriggerNPCAttack then
			ClientTriggerNPCAttack:Destroy()
		end

		local NPCProjectileDamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("NPCProjectileDamagePlayer")

		if NPCProjectileDamagePlayer then
			NPCProjectileDamagePlayer:Destroy()
		end
	end, "Makes you unhitable by other entities 🔥")
	v1845:AddDivider()
	v1845:AddButton("Bring Alien Batteries", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("AlienUpdate", { "Alien Battery" })
	end)
	v1845:AddDivider()
	v1845:AddButton("Max Upgrade Sonar Scanner", function()
		local ok, result = pcall(function()
			return workspace.Map.Landmarks["Crashed UFO Repairable"].Functional["Sonar Scanner"]
		end)

		if ok == nil or ok ~= true or result == nil or result.Parent == nil then
			voidwareInternal.Functions.Alert("Couldn't find the Sonar Scanner on the map :C", 3)

			return
		end

		result:SetAttribute("Level", 5)
		voidwareInternal.Functions.Alert("Successfully upgraded Sonar Scanner to Lvl 5 ✅!")
	end)
	v1845:AddDivider()

	local t144 = {}
	local t145 = {}
	local AlienCommanderTPOption = v1845:AddDropdown("AlienCommanderTPOption", {
		Text = "Alien Commander Teleport",
		Values = {},
		Multi = false,
		Default = nil
	})

	v1845:AddButton("Teleport To Chosen Alien Commander", function()
		if voidwareInternal.Functions.CheckAlienDropdownTranslations() then
			voidwareInternal.Functions.Alert("There was an issue teleporting, please try again", 3)

			return
		end

		if not voidwareInternal.Functions.IsAlienCommanderDropdownValue() then
			if #t144 > 0 then
				voidwareInternal.Functions.Alert("Invalid Dropdown Choice, Please choose an alien commander to teleport to \n from the dropdown!", 3)
			else
				voidwareInternal.Functions.Alert("No Alien Commanders found :C", 3)
			end

			return
		end

		if voidwareInternal.Functions.TeleportToAlienFromDropdownValue() then
			return
		end

		voidwareInternal.Functions.Alert("Unable to teleport to Alien Commander :c Try again with different alien commander", 3)
	end)
	voidwareInternal.Functions.TeleportToAlienFromDropdownValue = function()
		local Value2 = Options.AlienCommanderTPOption and Options.AlienCommanderTPOption.Value

		if not Value2 then
			return
		end

		local v1856 = t145[tostring(Value2)]

		if not v1856 then
			return
		end

		if not v1856.Parent then
			return
		end

		if not v1856.PrimaryPart then
			return
		end

		if LocalPlayer.Character then
			LocalPlayer.Character:PivotTo(v1856:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			return true
		end
	end
	voidwareInternal.Functions.IsAlienCommanderDropdownValue = function()
		local Value2 = Options.AlienCommanderTPOption and Options.AlienCommanderTPOption.Value

		if Value2 then
			return t145[tostring(Value2)] ~= nil
		end

		return false
	end
	voidwareInternal.Functions.RefreshAlienCommanderDropdown = function()
		local t146 = {}

		for k in t145, nil, nil do
			local v1860 = tostring(k)

			if not t146[v1860] then
				table.insert(t146, v1860)
			end
		end

		t144 = t146
		AlienCommanderTPOption:SetValues(t144)
	end
	voidwareInternal.Functions.CheckAlienDropdownTranslations = function()
		local v1861 = false

		for k, v in t145, nil, nil do
			if v == nil or v.Parent == nil or v.PrimaryPart == nil then
				t145[k] = nil
				v1861 = true
			end
		end

		if v1861 then
			voidwareInternal.Functions.RefreshAlienCommanderDropdown()
		end

		return v1861
	end
	voidwareInternal.Functions.ModifyAlienCommanderDropdown = function(p492)
		if p492 ~= nil and p492.Parent ~= nil then
			if p492:IsA("Model") then
				if table.find(t145, p492) then
					return
				end

				t145[p492.Name .. "_" .. v1333()] = p492

				if not voidwareInternal.Functions.CheckAlienDropdownTranslations() then
					voidwareInternal.Functions.RefreshAlienCommanderDropdown()
				end

				return
			end
		end
	end

	local function v1864(child)
		if child ~= nil and child.Parent ~= nil then
			if child:IsA("Model") then
				if table.find({ "Alien Commander" }, child.Name) then
					pcall(voidwareInternal.Functions.ModifyAlienCommanderDropdown, child)
				end

				return
			end
		end
	end

	task.spawn(function()
		local Characters = workspace:WaitForChild("Characters")

		for _, v in Characters:GetChildren() do
			if lib.Unloaded then
				break
			end

			task.wait(0.1)
			pcall(v1864, v)
		end

		lib:GiveSignal(workspace:WaitForChild("Characters").ChildAdded:Connect(v1864))
	end)
	v1845:AddDivider()
	v1845:AddButton("Bring Alien Bodies", function()
		voidwareInternal.Functions.BringItems("Aliens", { "Alien" })
	end)
end

do
	local v1868 = t8.Main:AddLeftGroupbox("Easter Update", "egg")

	voidwareInternal.Functions.RetrieveEasterBasket = function()
		voidwareInternal.Functions.TeleportToPlace("Easter Bunny House", 15)
		task.wait(0.1)
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeEasterBasket"):FireServer()
		task.wait(0.2)

		return LocalPlayer:WaitForChild("Inventory"):FindFirstChild("Egg Basket") ~= nil
	end
	voidwareInternal.Functions.CreateCustomDropdown(v1868, "EasterEggTPDropdown", {
		Text = "Easter Egg Choice",
		Values = t21,
		Multi = true,
		Default = "ALL_OPTIONS"
	})
	v1868:AddButton("Bring Easter Eggs", function()
		voidwareInternal.Functions.BringItems("EasterEggs", Options.EasterEggTPDropdown.Value)
	end)
	v1868:AddDivider()
	v1868:AddButton("Enable Egg Hunter Class", function()
		voidwareInternal.Functions.EquipClass("Egg Hunter", 3, true)
	end)
	voidwareInternal.Functions.TeleportToEggDeposit = function()
		local ok, result = pcall(function()
			local EasterEggZone = workspace:WaitForChild("Map"):WaitForChild("Landmarks"):WaitForChild("Easter Bunny House"):WaitForChild("Functional"):WaitForChild("EasterEggZone")

			return LocalPlayer.Character:PivotTo(EasterEggZone:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
		end)

		if not ok then
			warn(result)
		end

		return ok
	end
	voidwareInternal.Functions.DepositEgg = function(p493)
		local t147 = {
			p493,
			workspace:WaitForChild("Map"):WaitForChild("Landmarks"):WaitForChild("Easter Bunny House"):WaitForChild("Functional"):WaitForChild("EasterEggZone")
		}
		local ok, result = pcall(function()
			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestGiveEasterEgg"):InvokeServer(unpack(t147))
		end)

		if not ok then
			warn(result)
		end

		return ok
	end
	voidwareInternal.Functions.DepositAllEasterEggs = function()
		local EggBasket = LocalPlayer:WaitForChild("Inventory"):FindFirstChild("Egg Basket")

		if not EggBasket then
			local ok, result = pcall(voidwareInternal.Functions.RetrieveEasterBasket)

			if ok ~= true or result ~= true then
				voidwareInternal.Functions.Alert("Failed to retrieve Egg Basket :c", 3)

				return
			end

			voidwareInternal.Functions.Alert("Successfully retrieved Egg Basket! Depositing All Eggs now", 3)
		end

		if not voidwareInternal.Functions.TeleportToEggDeposit() then
			voidwareInternal.Functions.Alert("Failed to tp to Egg Deposit Place :c", 3)

			return
		end

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack({
			"FireAllClients",
			EggBasket
		}))

		local EggBasket2 = LocalPlayer:FindFirstChild("EggBasket")

		if not EggBasket2 then
			voidwareInternal.Functions.Alert("Egg Basket not found in inventory :c", 3)

			return
		end

		for _, v in EggBasket2:GetChildren() do
			if v and v.PrimaryPart then
				voidwareInternal.Functions.DepositEgg(v)
			end
		end

		task.wait(0.3)
	end
	v1868:AddDivider()
	v1868:AddButton("Deposit All Easter Eggs", voidwareInternal.Functions.DepositAllEasterEggs)

	local t148 = {}
	local t149 = { "Basketball Egg" }

	voidwareInternal.Functions.IsBlacklistedEgg = function(p494)
		for _, v in t149, nil, nil do
			if string.find(string.lower(tostring(p494)), tostring(v)) then
				return true
			end
		end

		return false
	end
	voidwareInternal.Functions.GetEasterBasketEggsCount = function()
		local EggBasket = LocalPlayer:FindFirstChild("EggBasket")

		if not EggBasket then
			return 12
		end

		local n67 = 0

		for _, v in EggBasket:GetChildren() do
			if v and v.PrimaryPart then
				n67 += 1
			end
		end

		return n67
	end
	v1868:AddButton("Fill Up Egg Basket", function()
		local EggBasket = LocalPlayer:WaitForChild("Inventory"):FindFirstChild("Egg Basket")

		if not EggBasket then
			local ok, result = pcall(voidwareInternal.Functions.RetrieveEasterBasket)

			if ok ~= true or result ~= true then
				voidwareInternal.Functions.Alert("Failed to retrieve Egg Basket :c", 3)

				return
			end

			voidwareInternal.Functions.Alert("Successfully retrieved Egg Basket! Filling it up now :D", 3)
		end

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack({
			"FireAllClients",
			EggBasket
		}))

		for _, v in t148, nil, nil do
			if not v or not v.Parent or not v.PrimaryPart or voidwareInternal.Functions.IsBlacklistedEgg(v) or tostring(v.Parent.Name) ~= "Items" then
				continue
			end

			if not (voidwareInternal.Functions.GetEasterBasketEggsCount() > 12) then
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack({
					"FireAllClients",
					EggBasket
				}))
				LocalPlayer.Character:PivotTo(v:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
				task.wait(0.15)

				local t150 = {
					game:GetService("Players").LocalPlayer:WaitForChild("Inventory"):WaitForChild("Egg Basket"),
					v
				}
				local ok, result = pcall(function()
					return game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBagStoreItem"):InvokeServer(unpack(t150))
				end)

				if ok then
					voidwareInternal.Functions.Alert("Added " .. tostring(v.Name) .. " to Egg Basket! 🥚", 2)
				else
					if shared.VoidDev then
						voidwareInternal.Functions.Alert("Failed to add " .. tostring(v.Name) .. " to Egg Basket :c Try again!", 3)
					end

					warn("Failed to add egg to basket: " .. tostring(result))
				end

				task.wait(0.15)

				continue
			end

			break
		end

		if count == 0 then
			voidwareInternal.Functions.Alert("No Easter Eggs found to put in the basket :c Try exploring the map!", 3)
		else
			voidwareInternal.Functions.Alert("Filled Egg Basket with " .. tostring(count) .. " eggs! Happy Easter! 🐰", 3)
		end

		voidwareInternal.Functions.DepositAllEasterEggs()
		task.wait(0.1)
		voidwareInternal.Functions.TeleportToPlace("Easter Bunny House", 15)
	end)
	v1868:AddDivider()
	v1868:AddButton("Teleport To Easter Bunny House", function()
		voidwareInternal.Functions.TeleportToPlace("Easter Bunny House", 15)
	end)
	v1868:AddDivider()

	local t151 = {}
	local t152 = {}
	local EasterEggTPOption = v1868:AddDropdown("EasterEggTPOption", {
		Text = "Easter Egg Teleport",
		Values = {},
		Multi = false,
		Default = nil,
		SearchBarEnabled = true
	})

	v1868:AddButton("Teleport To Chosen Easter Egg", function()
		local ok, result = pcall(function()
			if voidwareInternal.Functions.CheckEasterEggTranslations() then
				voidwareInternal.Functions.Alert("There was an issue teleporting, please try again", 3)

				return
			end

			if voidwareInternal.Functions.IsEasterEggDropdownValueValid() then
				if voidwareInternal.Functions.TeleportToEasterEggFromDropdownValue() then
					return
				end

				voidwareInternal.Functions.Alert("Unable to teleport to Easter Egg :c Try again with different Easter Egg", 3)

				return
			end

			if #t151 > 0 then
				voidwareInternal.Functions.Alert("Invalid Dropdown Choice, Please choose an elf to teleport to \n from the dropdown!", 3)
			else
				voidwareInternal.Functions.Alert("No Easter Eggs found :C", 3)
			end
		end)

		if not ok then
			warn(result)
		end
	end)
	voidwareInternal.Functions.TeleportToEasterEggFromDropdownValue = function()
		local Value2 = Options.EasterEggTPOption and Options.EasterEggTPOption.Value

		if not Value2 then
			return
		end

		local v1903 = t152[tostring(Value2)]

		if not v1903 then
			return
		end

		if not v1903.Parent then
			return
		end

		if not v1903.PrimaryPart then
			return
		end

		if LocalPlayer.Character then
			LocalPlayer.Character:PivotTo(v1903:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			return true
		end
	end
	voidwareInternal.Functions.IsEasterEggDropdownValueValid = function()
		local Value2 = Options.EasterEggTPOption and Options.EasterEggTPOption.Value

		if Value2 then
			return t152[tostring(Value2)] ~= nil
		end

		return false
	end
	voidwareInternal.Functions.RefreshEasterEggDropdown = function()
		local t153 = {}

		for k in t152, nil, nil do
			local v1907 = tostring(k)

			if not t153[v1907] then
				table.insert(t153, v1907)
			end
		end

		t151 = t153
		EasterEggTPOption:SetValues(t151)
	end
	voidwareInternal.Functions.CheckEasterEggTranslations = function()
		local v1908 = false

		for k, v in t152, nil, nil do
			if v ~= nil then
				if v.Parent ~= nil and v.PrimaryPart ~= nil then
					continue
				end
			end

			t152[k] = nil
			v1908 = true
		end

		if v1908 then
			voidwareInternal.Functions.RefreshEasterEggDropdown()
		end

		return v1908
	end
	voidwareInternal.Functions.ModifyEasterEggDropdown = function(p495)
		if p495 == nil or p495.Parent == nil or not p495:IsA("Model") then
			return
		end

		if table.find(t152, p495) then
			return
		end

		t152[p495.Name .. "_" .. v1333()] = p495

		if not voidwareInternal.Functions.CheckEasterEggTranslations() then
			voidwareInternal.Functions.RefreshEasterEggDropdown()
		end
	end

	local function v1911(p496)
		if lib.Unloaded then
			return
		end

		if p496 ~= nil and p496.Parent ~= nil then
			if p496:IsA("Model") then
				local ok, result = pcall(voidwareInternal.Functions.ModifyEasterEggDropdown, p496)

				if not ok then
					local warn_ = warn
					local v1915 = ("EasterEgg Dropdown: %*"):format(tostring(result))

					warn_(v1915)
				end

				return
			end
		end

		local v1916 = ("EasterEgg Dropdown Handler: %* -> Main requirement not met!"):format(tostring(p496))

		warn(v1916)
	end

	task.spawn(function()
		t148 = collection("EasterEgg", function(p497, p498)
			task.spawn(function()
				if p498 == nil or p498.Parent == nil or not p498:IsA("Model") then
					return
				end

				table.insert(p497, p498)
				task.wait(0.15)
				pcall(function()
					p498.Destroying:Connect(function()
						local v1917 = table.find(t148, p498)

						if v1917 then
							table.remove(t148, v1917)
						end
					end)
				end)
				v1911(p498)
			end)
		end)
	end)
end

do
	local v1918 = t8.Main:AddLeftGroupbox("Jungle Update", "trees")
	local DroppingTile = collection("DroppingTile")
	local JungleSpikeTrap = collection("JungleSpikeTrap")
	local ArrowTrap = collection("ArrowTrap")

	v1918:AddButton("Bring Skull Keys (bypasses all temples)", function()
		if u678 then
			voidwareInternal.Functions.SetBringLocationToPlayer()
			voidwareInternal.Functions.BringItems("JungleUpdateSkullKeys", { "Crystal Skull Key" })

			return
		end

		voidwareInternal.Functions.Alert(s1, 3)
		pcall(function()
			setclipboard("https://store.vapevoidware.xyz")
		end)
	end)
	v1918:AddLabel("Useful for the jungle mini temples!")
	v1918:AddButton("[OP] Disable ALL temple spikes!", function()
		if u678 then
			voidwareInternal.Functions.DisableJungleTraps(DroppingTile, "Dropping Tile")
			voidwareInternal.Functions.DisableJungleArrowTraps(ArrowTrap, "Arrow Trap")
			voidwareInternal.Functions.DisableJungleTraps(JungleSpikeTrap, "Jungle Spike")

			return
		end

		voidwareInternal.Functions.Alert(s1, 3)
		pcall(function()
			setclipboard("https://store.vapevoidware.xyz")
		end)
	end)
	v1918:AddDivider()
	v1918:AddButton("[OP] Disable Arrow Traps", function()
		if u678 then
			voidwareInternal.Functions.DisableJungleArrowTraps(ArrowTrap, "Arrow Trap")

			return
		end

		voidwareInternal.Functions.Alert(s1, 3)
		pcall(function()
			setclipboard("https://store.vapevoidware.xyz")
		end)
	end)
	v1918:AddButton("[FREE] Disable Dropping Tiles", function()
		voidwareInternal.Functions.DisableJungleTraps(DroppingTile, "Dropping Tile")
	end)
	v1918:AddButton("[OP] Disable Spike Traps", function()
		if u678 then
			voidwareInternal.Functions.DisableJungleTraps(JungleSpikeTrap, "Jungle Spike")

			return
		end

		voidwareInternal.Functions.Alert(s1, 3)
		pcall(function()
			setclipboard("https://store.vapevoidware.xyz")
		end)
	end)
	v1918:AddDivider()

	local t154 = {}
	local connection

	voidwareInternal.Functions.PatchQuicksand = function(p499)
		if not p499 then
			return
		end

		local Position = p499.Position
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = {
			workspace.Items,
			workspace.Particles,
			workspace.Characters,
			workspace.Map.Blockers,
			workspace.Map.Water
		}

		local hit = workspace:Raycast(Position, Vector3.new(0, -5, 0), raycastParams)

		if not hit then
		end

		if hit then
			if hit.Instance:GetAttribute("Quicksand") then
				local Instance_ = hit.Instance

				if not Instance_ then
					return
				end

				if not table.find(t154, Instance_) then
					table.insert(t154, Instance_)
				end

				Instance_:SetAttribute("Quicksand", false)
			end
		end
	end
	v1918:AddToggle("DisableQuickSandToggle", {
		Text = "Disable Quicksand slowmode [FREE]",
		Default = false
	}):OnChanged(function(p500)
		if p500 then
			if not LocalPlayer.Character then
				voidwareInternal.Functions.Alert("You must be alive to use this!", 3)
				Toggles.DisableQuickSandToggle:Toggle()

				return
			end

			local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

			if not Humanoid then
				voidwareInternal.Functions.Alert("Couldn't enable this :c Make sure your character is loaded!", 3)
				Toggles.DisableQuickSandToggle:Toggle()

				return
			end

			connection = Humanoid:GetPropertyChangedSignal("FloorMaterial"):Connect(function()
				voidwareInternal.Functions.PatchQuicksand(LocalPlayer.Character:FindFirstChild("HumanoidRootPart"))
			end)
		else
			for _, v in t154, nil, nil do
				pcall(function()
					v:SetAttribute("Quicksand", true)
				end)
			end

			t154 = {}

			if connection then
				pcall(function()
					connection:Disconnect()
				end)
				connection = nil
			end
		end
	end)
	v1918:AddDivider()

	local t155 = {
		["Jungle Temple"] = "Jungle Temple",
		["Mini Jungle Temple 1"] = "Jungle MiniTemple1",
		["Mini Jungle Temple 2"] = "Jungle MiniTemple2",
		["Mini Jungle Temple 3"] = "Jungle MiniTemple3",
		["Mini Jungle Temple 4"] = "Jungle MiniTemple4"
	}

	local function v1932()
		local t156 = {}

		for k in t155, nil, nil do
			if not table.find(t156, tostring(k)) then
				table.insert(t156, tostring(k))
			end
		end

		return t156
	end

	v1918:AddDropdown("StructureChoiceJungleUpdate", {
		Text = "TP Choice",
		Values = v1932(),
		Default = "Jungle Temple"
	})
	v1918:AddButton("Teleport to selected structure", function()
		voidwareInternal.Functions.TeleportToPlace(Options.StructureChoiceJungleUpdate and Options.StructureChoiceJungleUpdate.Value)
	end)
	v1918:AddDivider()
	v1918:AddToggle("JungleUpdateChest", {
		Text = "Instant Open Chests",
		Default = false
	}):OnChanged(function(p501)
		if Toggles.NoInteractDelay then
			if Toggles.NoInteractDelay.Value ~= p501 then
				Toggles.NoInteractDelay:SetValue(p501)
			end
		else
			task.spawn(function()
				task.wait(5)

				if Toggles.NoInteractDelay then
					return
				end
			end)
		end
	end)
end

do
	local v1935 = t8.Main:AddLeftGroupbox("Valentines Update", "heart")

	v1935:AddButton("Open Bouquet Creator", voidwareInternal.Functions.ToggleFlowersCreatorWindow)
	v1935:AddDivider()
	voidwareInternal.Functions.CreateCustomDropdown(v1935, "ValentinesUpdateBringOption", {
		Text = "Bring Choice",
		Values = t20,
		Default = t20,
		Multi = true
	})
	v1935:AddButton("Bring Selected Items", function()
		local Value2 = Options.ValentinesUpdateBringOption and Options.ValentinesUpdateBringOption.Value or {}

		if #Value2 < 1 then
			voidwareInternal.Functions.Alert("No options selected!", 1.5)

			return
		end

		voidwareInternal.Functions.BringItems("ValentinesBring", Value2, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)
	v1935:AddToggle("ValentinesInstantPickup", {
		Text = "Instant Take Flower",
		Default = false
	}):OnChanged(function(p502)
		if Toggles.NoInteractDelay then
			if Toggles.NoInteractDelay.Value ~= p502 then
				Toggles.NoInteractDelay:SetValue(p502)
			end
		else
			task.spawn(function()
				task.wait(5)

				if Toggles.NoInteractDelay then
					return
				end
			end)
		end
	end)
	v1935:AddDivider()

	local handlers2 = {
		Fairy = function()
			return workspace.Map.Landmarks:FindFirstChild("Fairy House")
		end,
		["Pelt Trader"] = function()
			return workspace.Characters["Pelt Trader"]
		end,
		["Valentines Place"] = function()
			return workspace.Map.Landmarks:FindFirstChild("Valentines Popup")
		end,
		["Furniture Trader"] = function()
			return workspace.Characters["Furniture Trader"]
		end
	}

	v1935:AddDropdown("ValentinesTPOption", {
		Text = "Teleport To",
		Values = {
			"Fairy",
			"Pelt Trader",
			"Valentines Place",
			"Furniture Trader"
		},
		Multi = false,
		Default = "Valentines Place"
	})
	v1935:AddButton("Teleport to selected place", function()
		local ok, result = pcall(function()
			local Value2 = Options.ValentinesTPOption.Value
			local v1941 = handlers2[Value2]()

			if not v1941 then
				voidwareInternal.Functions.Alert(tostring(Value2) .. " structure hasn't spawned on the map yet! Try exploring the map :D", 3)

				return
			end

			LocalPlayer.Character:PivotTo(v1941:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
			voidwareInternal.Functions.Alert("Successfully teleported to " .. tostring(Value2) .. "!", 3)
		end)

		if not ok then
			warn(result)
		end
	end)
end

do
	local v1942 = t8.Main:AddRightGroupbox("Hard Mode Update", "sword")
	local v1943 = v1942:AddLabel("🌀 Hard Mode Status")

	local function v1944()
		return math.ceil((workspace:GetAttribute("CorruptionLevel") or 0) * 10) / 10
	end
	local function v1945()
		return workspace:GetAttribute("NumberRifts") or 0
	end

	local t157 = {
		["💀 Corruption"] = v1944() .. "%",
		["🌀 Rifts"] = v1945()
	}

	local function v1947()
		local t158 = {}

		for k, v in pairs(t157) do
			table.insert(t158, string.format("%s: %s", k, tostring(v)))
		end

		if changedFrom == "Wind" or changedFrom == "WindUI" then
			v1943:SetDesc(table.concat(t158, "\n"))
		else
			v1943:SetText(table.concat(t158, "\n"))
		end
	end
	local function v1951(p503, p504)
		if not t157[p503] then
			warn("[updateDesc] Invalid key:", p503)

			return
		end

		t157[p503] = p504
		v1947()
	end
	local function v1952()
		t157 = {
			["💀 Corruption"] = v1944() .. "%",
			["🌀 Rifts"] = v1945()
		}
		v1947()
	end

	pcall(function()
		v1947()
		lib:GiveSignal(workspace:GetAttributeChangedSignal("CorruptionLevel"):Connect(v1952))
		lib:GiveSignal(workspace:GetAttributeChangedSignal("NumberRifts"):Connect(v1952))
	end)
	task.spawn(function()
		v1952()
	end)
	v1942:AddButton("Teleport to Research Outpost", function()
		local v1953 = workspace.Map.Landmarks:FindFirstChild(tostring("Research Outpost"))

		if v1953 == nil or v1953.Parent == nil or v1953.ClassName ~= "Model" or v1953.PrimaryPart == nil then
			voidwareInternal.Functions.Alert(tostring("Research Outpost") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
		else
			LocalPlayer.Character:PivotTo(v1953:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)

	local t159 = {}
	local t160 = {}
	local RiftTPOption = v1942:AddDropdown("RiftTPOption", {
		Text = "Rift Teleport",
		Values = {},
		Multi = false,
		Default = nil
	})

	v1942:AddButton("Teleport To Chosen Rift", function()
		local ok, result = pcall(function()
			if voidwareInternal.Functions.CheckRiftTranslations() then
				voidwareInternal.Functions.Alert("There was an issue teleporting, please try again", 3)

				return
			end

			if not voidwareInternal.Functions.IsRiftDropdownValueValid() then
				if #t159 > 0 then
					voidwareInternal.Functions.Alert("Invalid Dropdown Choice, Please choose an elf to teleport to \n from the dropdown!", 3)
				else
					voidwareInternal.Functions.Alert("No Rifts found :C", 3)
				end

				return
			end

			if voidwareInternal.Functions.TeleportToRiftFromDropdownValue() then
				return
			end

			voidwareInternal.Functions.Alert("Unable to teleport to Rift :c Try again with different Rift", 3)
		end)

		print(ok, result)
	end)
	v1942:AddButton("Teleport to Camp", function()
		LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
	end)
	v1942:AddButton("FullBright", function()
		if not Toggles.FullbrightToggle then
			return
		end

		if not Toggles.FullbrightToggle.Value then
			Toggles.FullbrightToggle:SetValue(true)
		end
	end, "Useful for dark places")

	for k, v in {
		Killaura = "KillAuraToggle",
		TreeAura = "AutoChopTrees"
	}, nil, nil do
		v1942:AddToggle(("HardModeModuleToggle_%*"):format(tostring(k)), {
			Text = tostring(k),
			Default = Toggles[v] ~= nil and Toggles[v].Value or false
		}):OnChanged(function(p505)
			if not Toggles[v] then
				return
			end

			if Toggles[v].Value ~= p505 then
				Toggles[v]:SetValue(p505)
			end
		end)

		if tostring(k) == "TreeAura" then
			v1942:AddLabel("Corrupted Big Trees are targeted automatically :D")
		end
	end

	v1942:AddButton("Open All Chests via Auto Chest", function()
		if not Toggles.AutoChestToggle then
			return
		end

		if Toggles.AutoChestToggle.Value then
			Toggles.AutoChestToggle:SetValue(false)
		end

		Toggles.AutoChestToggle:SetValue(true)
		task.wait(0.5)
		Toggles.AutoChestToggle:SetValue(false)
	end, "By opening all chests you have a chance of getting Chainsaw to help you with the trees 🌳")
	voidwareInternal.Functions.TeleportToRiftFromDropdownValue = function()
		local Value2 = Options.RiftTPOption and Options.RiftTPOption.Value

		if not Value2 then
			return
		end

		local v1962 = t160[tostring(Value2)]

		if not v1962 then
			return
		end

		if not v1962.Parent then
			return
		end

		if not v1962.PrimaryPart then
			return
		end

		if LocalPlayer.Character then
			LocalPlayer.Character:PivotTo(v1962:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			return true
		end
	end
	voidwareInternal.Functions.IsRiftDropdownValueValid = function()
		local Value2 = Options.RiftTPOption and Options.RiftTPOption.Value

		if Value2 then
			return t160[tostring(Value2)] ~= nil
		end

		return false
	end
	voidwareInternal.Functions.RefreshRiftDropdown = function()
		local t161 = {}

		for k in t160, nil, nil do
			local v1966 = tostring(k)

			if not t161[v1966] then
				table.insert(t161, v1966)
			end
		end

		t159 = t161
		RiftTPOption:SetValues(t159)
	end
	voidwareInternal.Functions.CheckRiftTranslations = function()
		local v1967 = false

		for k, v in t160, nil, nil do
			if v == nil or v.Parent == nil or v.PrimaryPart == nil then
				t160[k] = nil
				v1967 = true
			end
		end

		if v1967 then
			voidwareInternal.Functions.RefreshRiftDropdown()
		end

		return v1967
	end
	voidwareInternal.Functions.ModifyRiftDropdown = function(p506)
		if p506 == nil or p506.Parent == nil or not p506:IsA("Model") then
			return
		end

		if table.find(t160, p506) then
			return
		end

		t160[p506.Name .. "_" .. v1333()] = p506

		if not voidwareInternal.Functions.CheckRiftTranslations() then
			voidwareInternal.Functions.RefreshRiftDropdown()
		end
	end

	local function v1970(p507)
		if lib.Unloaded then
			return
		end

		if p507 == nil or p507.Parent == nil or not p507:IsA("Model") then
			return
		end

		if not table.find({
			"Corrupted Tree Rift",
			"Corrupted Wolf Rift"
		}, p507.Name) then
			return
		end

		voidwareInternal.Functions.Alert2("Voidware | Hard Mode Update", ("Detected rift! %*"):format(tostring(p507.Name)), 5)

		local ok, result = pcall(voidwareInternal.Functions.ModifyRiftDropdown, p507)

		if not ok then
			local warn_ = warn
			local v1974 = ("Rift Dropdown: %*"):format(tostring(result))

			warn_(v1974)
		end
	end

	task.spawn(function()
		lib:GiveSignal(workspace:WaitForChild("Map"):WaitForChild("Landmarks").ChildAdded:Connect(function(R)
			task.delay(0.3, function()
				local k, l = pcall(v1970, R)

				if not k then
					warn(`Rift Handler (Child Added): {tostring(R)} -> {tostring(l)}`)
				end
			end)
		end))

		for R, R in workspace:WaitForChild("Map"):WaitForChild("Landmarks"):GetChildren() do
			if lib.Unloaded then
				break
			end

			task.wait(0.1)

			local m, k = pcall(v1970, R)

			if not m then
				warn(`Rift Handler: {tostring(R)} -> {tostring(k)}`)
			end
		end
	end)
end

local v1981 = t8.Main:AddLeftGroupbox("Fairy Update", "nut")

v1981:AddButton("Teleport to Fairy Tree", function()
	local v1982 = workspace.Map.Landmarks:FindFirstChild(tostring("Fairy Tree"))

	if v1982 == nil or v1982.Parent == nil or v1982.ClassName ~= "Model" or v1982.PrimaryPart == nil then
		voidwareInternal.Functions.Alert(tostring("Fairy Tree") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
	else
		LocalPlayer.Character:PivotTo(v1982:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
	end
end)
voidwareInternal.Functions.CreateCustomDropdown(v1981, "FairyUpdateBringOption", {
	Text = "Bring Choice",
	Values = { "Acorn" },
	Default = { "Acorn" },
	Multi = true
})
v1981:AddButton("Bring Selected Items", function()
	local Value2 = Options.FairyUpdateBringOption and Options.FairyUpdateBringOption.Value or {}

	if #Value2 < 1 then
		voidwareInternal.Functions.Alert("No options selected!", 1.5)

		return
	end

	voidwareInternal.Functions.BringItems("FairyUpdateBring", Value2, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
end)

do
	local Christmas = t8.Main:AddRightGroupbox("Christmas", "tree-pine")

	Christmas:AddButton("Teleport to random christmas present", function()
		local tagged = CollectionService:GetTagged("ChristmasPresent")

		if #tagged < 1 then
			voidwareInternal.Functions.Alert("No presents found on the map! Try exploring :D", 3)

			return
		end

		local v1986 = tagged[math.random(1, #tagged)]

		if v1986 and v1986.Parent and v1986.PrimaryPart then
			LocalPlayer.Character:PivotTo(v1986:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		else
			voidwareInternal.Functions.Alert("Failed to teleport to a present! Try again :D", 3)
		end
	end, "Amazing for farming those presents :D")
	voidwareInternal.Functions.PresentAutoFarmFunction = function()
		local tagged = CollectionService:GetTagged("ChristmasPresent")

		if #tagged < 1 then
			return
		end

		for _, v in tagged, nil, nil do
			LocalPlayer.Character:PivotTo(v:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
			voidwareInternal.Functions.Alert(("Opening up %*!"):format(tostring(v)), 1.5)
			pcall(function()
				fireproximityprompt(v:FindFirstChild("Main"):FindFirstChild("ProximityAttachment"):FindFirstChildOfClass("ProximityPrompt"))
			end)
			task.wait(0.5)
		end
	end

	local thread

	Christmas:AddToggle("AutoClaimPresents", {
		Text = "Presents Farm",
		Default = false
	}):OnChanged(function(p508)
		if p508 then
			pcall(function()
				task.cancel(thread)
			end)
			thread = task.spawn(function()
				while true do
					task.wait(1)
					pcall(voidwareInternal.Functions.PresentAutoFarmFunction)

					if not Toggles.AutoClaimPresents.Value then
						break
					elseif lib.Unloaded then
						break
					end
				end
			end)
		end
	end)
	Christmas:AddButton("Bring All Christmas Lights", function()
		voidwareInternal.Functions.BringItems("ChristmasLights", { "Christmas Lights" }, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end, "Perfect for decorating pines :D")
	voidwareInternal.Functions.FetchLightableTrees = function()
		local tagged = CollectionService:GetTagged("ChristmasDecor")

		if #tagged < 1 then
			return {}
		end

		local t162 = {}
		local Landmarks = workspace:WaitForChild("Map"):WaitForChild("Landmarks")

		for _, v in tagged, nil, nil do
			if v.ClassName == "Model" and v.Parent == Landmarks then
				table.insert(t162, v)
			end
		end

		return t162
	end
	Christmas:AddButton("Teleport to Random Tree with Lights", function()
		local LightTrees = voidwareInternal.LightTrees

		if not LightTrees or #LightTrees < 1 then
			voidwareInternal.Functions.Alert("Failure finding a tree :c Try exploring the map", 3)

			return
		end

		local function v1997()
			for _, v in LightTrees, nil, nil do
				if v.PrimaryPart and v.Parent == workspace.Map.Foliage then
					return v
				end
			end
		end

		local v2000 = v1997()

		if v2000 then
			LocalPlayer.Character:PivotTo(v2000:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Failure finding a tree :c Try exploring the map", 3)
	end, "Use this to get Christmas Lights")
	Christmas:AddButton("Light Random Christmas Pine", function()
		local ok, result = pcall(function()
			local v2003 = voidwareInternal.Functions.FetchLightableTrees()

			if #v2003 < 1 then
				voidwareInternal.Functions.Alert("Couldn't find a christmas pine to light :c Try exploring the map", 3)

				return
			end

			local v2004 = v2003[1]

			if not v2004 then
				return
			end

			if not LocalPlayer.Inventory:FindFirstChild("Christmas Lights") then
				voidwareInternal.Functions.Alert("Couldn't find christmas lights in your inventory :c Try breaking a tree with christmas lights", 5)

				return
			end

			LocalPlayer.Character:PivotTo(v2004:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			local response = ReplicatedStorage2.RemoteEvents.RequestChristmasDecorate:InvokeServer(v2004, LocalPlayer.Inventory:FindFirstChild("Christmas Lights"))

			if select(2, pcall(function()
				return response.Success
			end)) then
				voidwareInternal.Functions.Alert(("Successfully lit %*!"):format(tostring(v2004)), 3)
				v2004:RemoveTag("ChristmasDecor")
			end
		end)

		if not ok then
			voidwareInternal.Functions.Alert2("Light Pine", ("Error: %*"):format(tostring(result)), 3)
		end
	end, "Use this with christmas lights :D")
	Christmas:AddButton("Teleport to Santa's Sack", function()
		local v2006 = workspace.Map.Landmarks:FindFirstChild(tostring("Santa's Sack"))

		if v2006 == nil or v2006.Parent == nil or v2006.ClassName ~= "Model" or v2006.PrimaryPart == nil then
			voidwareInternal.Functions.Alert(tostring("Santa's Sack") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
		else
			LocalPlayer.Character:PivotTo(v2006:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)
	Christmas:AddButton("Teleport to Santa's Workshop", function()
		local v2007 = workspace.Map.Landmarks:FindFirstChild(tostring("Workshop Foundations"))

		if v2007 == nil or v2007.Parent == nil or v2007.ClassName ~= "Model" then
			voidwareInternal.Functions.Alert(tostring("Workshop Foundations") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
		else
			if v2007.PrimaryPart == nil then
				voidwareInternal.Functions.Alert(tostring("Workshop Foundations") .. " structure hasn't spawned on the map yet! Try exploring the map :D")

				return
			end

			LocalPlayer.Character:PivotTo(v2007:GetPrimaryPartCFrame() + Vector3.new(0, 20, 0))
		end
	end)
	Christmas:AddButton("Claim All Gold Stacks", function()
		voidwareInternal.Functions.ClaimAllGoldStacks()
	end, "Automatically claims all gold stacks over the map!")

	local t163 = {}
	local t164 = {}
	local ElfTPOption = Christmas:AddDropdown("ElfTPOption", {
		Text = "Elf Teleport",
		Values = {},
		Multi = false,
		Default = nil
	})

	Christmas:AddButton("Teleport To Chosen Elf", function()
		if voidwareInternal.Functions.CheckElfDropdownTranslations() then
			voidwareInternal.Functions.Alert("There was an issue teleporting, please try again", 3)

			return
		end

		if not voidwareInternal.Functions.IsElfDropdownValueValid() then
			if #t163 > 0 then
				voidwareInternal.Functions.Alert("Invalid Dropdown Choice, Please choose an elf to teleport to \n from the dropdown!", 3)
			else
				voidwareInternal.Functions.Alert("No Elfs for saving found :C", 3)
			end

			return
		end

		if voidwareInternal.Functions.TeleportToElfFromDropdownValue() then
			return
		end

		voidwareInternal.Functions.Alert("Unable to teleport to Elf :c Try again with different elf", 3)
	end)
	voidwareInternal.Functions.TeleportToElfFromDropdownValue = function()
		local Value2 = Options.ElfTPOption and Options.ElfTPOption.Value

		if not Value2 then
			return
		end

		local v2012 = t164[tostring(Value2)]

		if not v2012 then
			return
		end

		if not v2012.Parent then
			return
		end

		if not v2012.PrimaryPart then
			return
		end

		if not LocalPlayer.Character then
			return
		end

		LocalPlayer.Character:PivotTo(v2012:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

		return true
	end
	voidwareInternal.Functions.IsElfDropdownValueValid = function()
		local Value2 = Options.ElfTPOption and Options.ElfTPOption.Value

		if Value2 then
			return t164[tostring(Value2)] ~= nil
		end

		return false
	end
	voidwareInternal.Functions.RefreshChristmasElfDropdown = function()
		local t165 = {}

		for k in t164, nil, nil do
			local v2016 = tostring(k)

			if not t165[v2016] then
				table.insert(t165, v2016)
			end
		end

		t163 = t165
		ElfTPOption:SetValues(t163)
	end
	voidwareInternal.Functions.CheckElfDropdownTranslations = function()
		local v2017 = false

		for k, v in t164, nil, nil do
			if v == nil or v.Parent == nil or v.PrimaryPart == nil then
				t164[k] = nil
				v2017 = true
			end
		end

		if v2017 then
			voidwareInternal.Functions.RefreshChristmasElfDropdown()
		end

		return v2017
	end
	voidwareInternal.Functions.ModifyChristmasElfDropdown = function(p509)
		if p509 ~= nil and p509.Parent ~= nil then
			if p509:IsA("Model") then
				if table.find(t164, p509) then
					return
				end

				t164[p509.Name .. "_" .. v1333()] = p509

				if not voidwareInternal.Functions.CheckElfDropdownTranslations() then
					voidwareInternal.Functions.RefreshChristmasElfDropdown()
				end

				return
			end
		end
	end

	local function v2020(child)
		if child == nil or child.Parent == nil or not child:IsA("Model") then
			return
		end

		if table.find({
			"Stuck Elf",
			"Fallen Elf"
		}, child.Name) then
			pcall(voidwareInternal.Functions.ModifyChristmasElfDropdown, child)
		end
	end

	voidwareInternal.Functions.HookChristmasLocation = function(p510)
		if p510 ~= nil and p510.Parent ~= nil then
			if p510:IsA("Model") then
				local Functional_ = p510:WaitForChild("Functional", 5)

				if not Functional_ then
					return
				end

				if Functional_.ClassName ~= "Folder" then
					return
				end

				for _, v in Functional_:GetChildren() do
					pcall(v2020, v)
				end

				lib:GiveSignal(Functional_.ChildAdded:Connect(v2020))

				return
			end
		end
	end

	local function v2024(child)
		if child == nil or child.Parent == nil or not child:IsA("Model") then
			return
		end

		if table.find({
			"Elf Ice Lake",
			"Elf Tree",
			"Elf In Snow"
		}, child.Name) then
			pcall(voidwareInternal.Functions.HookChristmasLocation, child)
		end
	end

	task.spawn(function()
		for R, R in workspace:WaitForChild("Map"):WaitForChild("Landmarks"):GetChildren() do
			if lib.Unloaded then
				break
			end

			pcall(v2024, R)
			task.wait(0.1)
		end

		lib:GiveSignal(workspace:WaitForChild("Map"):WaitForChild("Landmarks").ChildAdded:Connect(v2024))
	end)
	voidwareInternal.Functions.GetShovel = function()
		if LocalPlayer:FindFirstChild("Inventory") then
			return LocalPlayer:FindFirstChild("Inventory"):FindFirstChild("Snow Shovel")
		end
	end
	voidwareInternal.Functions.FetchShovelPosition = function()
		if not LocalPlayer.Character then
			return
		end

		if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
			return (LocalPlayer.Character:FindFirstChild("HumanoidRootPart").CFrame * CFrame.new(0, 0, -4) + Vector3.new(0, 4, 0)).Position
		end
	end

	local thread2

	Christmas:AddToggle("SpamShovelToggle", {
		Text = "Spam Use Shovel",
		Default = false
	}):OnChanged(function(p511)
		if p511 then
			task.wait(0.1)

			local RequestSnowShovelDig = ReplicatedStorage2.RemoteEvents:FindFirstChild("RequestSnowShovelDig")

			if not RequestSnowShovelDig then
				voidwareInternal.Functions.Alert("Remote for shovel not found :c", 3)
				Toggles.SpamShovelToggle:SetValue(false)

				return
			end

			local v2029 = voidwareInternal.Functions.GetShovel()

			if not v2029 then
				voidwareInternal.Functions.Alert("Please get a shovel from Santa's sack first!", 3)
				Toggles.SpamShovelToggle:SetValue(false)

				return
			end

			if thread2 then
				pcall(function()
					task.cancel(thread2)
				end)
				thread2 = nil
			end

			thread2 = task.spawn(function()
				while true do
					task.wait(0.5)

					local ok, result = pcall(voidwareInternal.Functions.FetchShovelPosition)

					print(ok, result)

					if ok then
						pcall(function()
							RequestSnowShovelDig:InvokeServer(v2029, result)
						end)

						if not Toggles.SpamShovelToggle.Value or lib.Unloaded then
							return
						end
					else
						break
					end
				end

				return task.wait(1)
			end)
		elseif thread2 then
			pcall(function()
				task.cancel(thread2)
			end)
			thread2 = nil
		end
	end)
end

local Classes = t8.Main:AddLeftGroupbox("Classes", "lasso")

Classes:AddLabel("No idea what else to add to this empty update :/")
Classes:AddButton("Enable Explorer Class", function()
	LocalPlayer:SetAttribute("ClassLevel", 3)
	LocalPlayer:SetAttribute("Class", "Explorer")
end, "This enables the explorer class' functions for FREE!")

do
	local Thanksgiving = t8.Main:AddLeftGroupbox("Thanksgiving", "drumstick")

	Thanksgiving:AddButton("Teleport to Thanksgiving Plot", function()
		local v2034 = workspace.Map.Landmarks:FindFirstChild(tostring("Thanksgiving Plot"))

		if v2034 == nil or v2034.Parent == nil or v2034.ClassName ~= "Model" or v2034.PrimaryPart == nil then
			voidwareInternal.Functions.Alert(tostring("Thanksgiving Plot") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
		else
			LocalPlayer.Character:PivotTo(v2034:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)
	voidwareInternal.Functions.CreateCustomDropdown(Thanksgiving, "ThanksgivingBringOption", {
		Text = "Bring Choice",
		Values = {
			"Stuffing",
			"Sweet Potato",
			"Ribs",
			"Turkey Leg",
			"Chilli"
		},
		Default = {
			"Stuffing",
			"Sweet Potato",
			"Ribs",
			"Turkey Leg",
			"Chilli"
		},
		Multi = true
	})
	Thanksgiving:AddButton("Bring Selected Items", function()
		local Value2 = Options.ThanksgivingBringOption and Options.ThanksgivingBringOption.Value or {}

		if #Value2 < 1 then
			voidwareInternal.Functions.Alert("No options selected!", 1.5)

			return
		end

		voidwareInternal.Functions.BringItems("ThanksgivingBring", Value2, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)
	Thanksgiving:AddLabel("You can also use the Fishing exploits by searching for the 'Fishing' tab :D")
end

do
	local v2036 = t8.Main:AddLeftGroupbox("Injured Deer", "bone")

	v2036:AddLabel("No idea what else to add to this empty update ._.")
	v2036:AddButton("Teleport All Food", function()
		local v2037 = t16

		local function v2038()
			table.remove(v2037, table.find(v2037, "MedKit"))
			table.remove(v2037, table.find(v2037, "Bandage"))
		end

		pcall(v2038)
		voidwareInternal.Functions.BringItems("Food", v2037, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)
	v2036:AddButton("Bring Fur Tuft", function()
		voidwareInternal.Functions.BringItems("TurfDeer", { "Purple Fur Tuft" }, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)
end

do
	local v2039 = t8.Main:AddLeftGroupbox("Candy Farm", "candy")

	findTargets = function(p512, p513)
		if p513 > 3 then
			return {}
		end

		local t166 = {}

		for _, child in ipairs(p512:GetChildren()) do
			if child:IsA("BasePart") then
				table.insert(t166, child)
			end

			for _, v in ipairs(findTargets(child, p513 + 1)) do
				table.insert(t166, v)
			end
		end

		return t166
	end

	if changedFrom == "Wind" then
		v2039:Section({
			Title = "The most op candy farm ever 🍬 !",
			TextSize = 18,
			TextTransparency = 0.35,
			FontWeight = Enum.FontWeight.Medium
		})
	end

	Toggles.INFCANDY = {
		Value = false
	}

	local thread

	v2039:AddButton("Infinite Candy 🍬 🍭", function()
		pcall(function()
			task.cancel(thread)
			thread = nil
		end)
		thread = task.spawn(function()
			Toggles.INFCANDY.Value = true

			local t167 = {}

			for _, v in ipairs({
				workspace.Map,
				workspace.Items,
				workspace.Characters
			}) do
				for _, v3 in ipairs(findTargets(v, 0)) do
					table.insert(t167, v3)
				end
			end

			for i, v in ipairs(t167) do
				task.spawn(pcall, function()
					ReplicatedStorage2.RemoteEvents.CarnivalCompleteShootingGallery:FireServer(v)
				end)

				if not Toggles.INFCANDY.Value or lib.Unloaded then
					break
				end

				if i % 100 == 0 then
					task.wait(0.05)
				end
			end

			voidwareInternal.Functions.Alert("Candy process done ✅", 0.5)
			Toggles.INFCANDY.Value = false
		end)
	end)
	voidwareInternal.StoreChanged:Connect("Candy", function(p514)
		if Toggles.INFCANDY.Value then
			voidwareInternal.Functions.Alert("Candy reached " .. tostring(p514) .. "!", 0.5)

			return
		end
	end)
	v2039:AddButton("Server Hop", function()
		voidwareInternal.Functions.Alert("Found server ✅ teleporting...", 3)

		local s11 = [[			repeat task.wait() until game:IsLoaded()
			local lplr = game:GetService("Players").LocalPlayer
			if tostring(game.PlaceId) ~= "126509999114328" then
				pcall(function() queue_on_teleport("loadstring(readfile("teleport_script.txt"))()) end)
				game:GetService("TeleportService"):Teleport(126509999114328)
			end
		]]

		if shared.VoidDev then
			s11 = "shared.VoidDev = true\n" .. s11
		end

		pcall(function()
			writefile("teleport_script.txt", s11)
		end)

		local u2054

		LocalPlayer.OnTeleport:Connect(function()
			if not u2054 then
				u2054 = true
				pcall(function()
					queue_on_teleport(s11)
				end)
			end
		end)

		local ok, result = pcall(function()
			TeleportService:Teleport(126509999114328)
		end)

		if not ok then
			voidwareInternal.Functions.Alert("Couldn't teleport to the server :c Try again in 1-2 minutes", 1.5)
			warn("Teleport Error: " .. tostring(result))
		end
	end, "Use this to get as much candy as possible from different games as fast as possible 🍭 !")
end

do
	local Main = t8.Main

	Main:AddLeftGroupbox("Maze", "milestone"):AddButton("TP to end", function()
		local ok, result = pcall(function()
			return workspace.HalloweenMazeStuff.HalloweenMaze.Misc["Halloween Maze Chest"]
		end)

		if ok and result.PrimaryPart then
			LocalPlayer.Character:PivotTo(result:GetPrimaryPartCFrame() + Vector3.new(0, 15, 0))
		else
			voidwareInternal.Functions.Alert("Unable to locate the end chest :c", 2)
		end
	end)
end

do
	local Halloween = t8.Main:AddRightGroupbox("Halloween", "ghost")

	Halloween:AddButton("Equip Vampire Class", function()
		voidwareInternal.Functions.EquipClass("Vampire", 3, true)
	end)
	Halloween:AddButton("Bring Pumpkins", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Pumpkins", { "Pumpkin" })
	end)
	Halloween:AddButton("Bring Candles", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Candles", { "Halloween Candle" })
	end)
	Halloween:AddButton("Open All Chests via Auto Chest", function()
		if not Toggles.AutoChestToggle then
			return
		end

		if Toggles.AutoChestToggle.Value then
			Toggles.AutoChestToggle:SetValue(false)
		end

		Toggles.AutoChestToggle:SetValue(true)
		task.wait(0.5)
		Toggles.AutoChestToggle:SetValue(false)
	end, "By opening all chests you have a bigger chance of bringing a lot of halloween candles 🕯️")

	if changedFrom == "Wind" then
		Halloween:Section({
			Title = "Halloween House TP",
			TextXAlignment = "Left",
			TextSize = 17,
			Icon = "telescope"
		})
	end

	local t168 = {}
	local t169 = {}

	CleanTable = function(p515)
		local t170 = {}

		for _, v in p515, nil, nil do
			if not table.find(t169, tostring(v)) and not table.find(t170, tostring(v)) then
				table.insert(t170, tostring(v))
			end
		end

		return t170
	end
	Halloween:AddDropdown("HalloweenHouseChoice", {
		Text = "Halloween House Choice",
		Values = t168,
		Default = nil
	})
	t168 = collection("HalloweenHouse", function(p516, p517)
		Options.HalloweenHouseChoice:SetValues(CleanTable(t168))
		table.insert(p516, p517)
	end)
	pcall(function()
		Options.HalloweenHouseChoice:SetValues(CleanTable(t168))
	end)
	Halloween:AddButton("Teleport to Halloween House", function()
		if not Options.HalloweenHouseChoice.Value then
			voidwareInternal.Functions.Alert("You must choose a house to tp to first!", 3)

			return
		end

		for _, v in t168, nil, nil do
			if tostring(v) ~= Options.HalloweenHouseChoice.Value then
				continue
			end

			if v.PrimaryPart then
				LocalPlayer.Character:PivotTo(v:GetPrimaryPartCFrame() + Vector3.new(0, 50, 0))
				voidwareInternal.Functions.Alert("Successfully teleported to " .. tostring(Options.HalloweenHouseChoice.Value) .. "! Good luck 👻", 3)

				continue
			end

			table.insert(t169, tostring(Options.HalloweenHouseChoice.Value))
			voidwareInternal.Functions.Alert("Unable to teleport to " .. tostring(Options.HalloweenHouseChoice.Value) .. "! Try another one :c", 5)
			pcall(function()
				Options.HalloweenHouseChoice:SetValues(CleanTable(t168))
			end)

			return
		end
	end)
	Halloween:AddButton("Refresh Halloween House List", function()
		Options.HalloweenHouseChoice:SetValues(CleanTable(t168))
	end)
end

do
	local Taming = t8.Main:AddLeftGroupbox("Taming", "land-plot")

	Taming:AddButton("Equip Zookeeper class", function()
		voidwareInternal.Functions.EquipClass("Zookeeper", 3, true)
	end)
	Taming:AddButton("Bring Carrots", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Carrots", { "Carrot" })
	end)
	Taming:AddButton("Bring Steak", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Steak", {
			"Steak",
			"Morsel",
			"Cooked Morsel",
			"Cooked Steak"
		})
	end)

	local t171 = {}
	local u2070

	Taming:AddToggle("TameMinigameSuccessRate", {
		Text = "100% Taming Success Rate",
		Default = false
	}):OnChanged(function(p518)
		if p518 then
			local ok = pcall(function()
				local module = require(game.ReplicatedStorage.Tools["Taming Flute"])
				local v2074 = table.clone(debug.getupvalue(module.StartTamingMinigame, 1))

				for _, v in pairs(v2074) do
					v.ZoneSize = 1
					v.Gravity = 0.1
					v.LossRate = 0.1
					v.MaxBarMovement = 0
				end

				debug.setupvalue(module.StartTamingMinigame, 1, v2074)
			end)

			if not ok then
				local result2

				ok, result2 = pcall(function()
					local Bar = player.PlayerGui.Interface.TamingFluteFrame.TimingBar.Bar

					t171.BarYScale = Bar.Size.Y.Scale
					t171.BarYOffset = Bar.Size.Y.Offset
					u2070 = function()
						Bar.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, t171.BarYScale, t171.BarYOffset)
					end
					Bar.Size = UDim2.new(bar.Size.X.Scale, bar.Size.X.Offset, 1, 100)
				end)
			end

			if not ok then
				voidwareInternal.Functions.Alert("There was an error :c Your executor might not support this", 3)
			end
		elseif u2070 then
			pcall(u2070)
			u2070 = nil

			return
		end
	end)
	Taming:AddToggle("InstantTameMinigame", {
		Text = "Instant Taming Minigame",
		Default = false
	}):OnChanged(function(p519)
		if p519 then
			local ok = pcall(function()
				local module = require(game.ReplicatedStorage.Tools["Taming Flute"])
				local v2082 = table.clone(debug.getupvalue(module.StartTamingMinigame, 1))

				for _, v in pairs(v2082) do
					v.TameDuration = 0.1
					v.Gravity = 0.1
					v.LossRate = 0.1
					v.MaxBarMovement = 0
				end

				debug.setupvalue(module.StartTamingMinigame, 1, v2082)
			end)

			if not ok then
				voidwareInternal.Functions.Alert("There was an error :c Your executor might not support this", 3)
			end
		end
	end)
end

local Fishing = t8.Main:AddLeftGroupbox("Fishing", "fish")

Fishing:AddButton("Teleport to Fishing Hut", function()
	if not workspace.Map.Landmarks:FindFirstChild("Fishing Hut") then
		voidwareInternal.Functions.Alert("Fishing Hut not spawned on the map :c")

		return
	end

	LocalPlayer.Character:PivotTo(workspace.Map.Landmarks["Fishing Hut"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
end)
Fishing:AddToggle("FullSuccessRate", {
	Text = "100% Fishing Success Rate",
	Default = false
}):OnChanged(addModify(ReplicatedStorage2:WaitForChild("Tools")["Fishing Rod"], "FullSuccessRate", function(p520)
	return p520.Pull
end, "X", "Y", nil, "fishing"))
Fishing:AddToggle("InstantCatch", {
	Text = "Instant Catch Fish",
	Default = false
}):OnChanged(addModify(ReplicatedStorage2:WaitForChild("Tools")["Fishing Rod"], "InstantCatch", function(p521)
	return p521.Pull
end, "CatchGoal", "CatchProgress", true))
voidwareInternal.Functions.FindMapTargets = function(p522)
	local t172 = {}

	check = function(p523)
		if type(p522) == "function" then
			return p522(p523)
		end

		if type(p522) == "table" then
			return table.find(p522, tostring(p523))
		end

		warn("Invalid verify passed!", p523)

		return true
	end

	for _, child in pairs(workspace.Map.Foliage:GetChildren()) do
		local ok, result = pcall(function()
			if check(child) then
				table.insert(t172, child)
			end
		end)

		if not ok then
			warn(result)
		end
	end

	for _, child in pairs(workspace.Map.Landmarks:GetChildren()) do
		local ok, result = pcall(function()
			if check(child) then
				table.insert(t172, child)
			end
		end)

		if not ok then
			warn(result)
		end
	end

	return t172
end

do
	local Performance = t8.Main:AddRightGroupbox("Performance", "gauge")

	Performance:AddToggle("LowGFX", {
		Text = "Low GFX",
		Default = false
	}):OnChanged(function(p524)
		if p524 then
			voidwareInternal.Temp.LowGFX_Originals = voidwareInternal.Temp.LowGFX_Originals or {}

			local Terrain = workspace:FindFirstChildOfClass("Terrain")

			if Terrain then
				voidwareInternal.Temp.LowGFX_Originals.Terrain = {
					WaterWaveSize = Terrain.WaterWaveSize,
					WaterWaveSpeed = Terrain.WaterWaveSpeed,
					WaterReflectance = Terrain.WaterReflectance,
					WaterTransparency = Terrain.WaterTransparency
				}
				Terrain.WaterWaveSize = 0
				Terrain.WaterWaveSpeed = 0
				Terrain.WaterReflectance = 0
				Terrain.WaterTransparency = 1
			end

			voidwareInternal.Temp.LowGFX_Originals.Lighting = {
				GlobalShadows = Lighting.GlobalShadows,
				FogEnd = Lighting.FogEnd,
				FogStart = Lighting.FogStart
			}
			Lighting.GlobalShadows = false
			Lighting.FogEnd = 9e9
			Lighting.FogStart = 9e9
			pcall(function()
				voidwareInternal.Temp.LowGFX_Originals.QualityLevel = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = 1
			end)
			voidwareInternal.Temp.LowGFX_Originals.BaseParts = {}

			for _, descendant in pairs(game:GetDescendants()) do
				if descendant:IsA("BasePart") then
					voidwareInternal.Temp.LowGFX_Originals.BaseParts[descendant] = {
						Material = descendant.Material,
						Reflectance = descendant.Reflectance,
						BackSurface = descendant.BackSurface,
						BottomSurface = descendant.BottomSurface,
						FrontSurface = descendant.FrontSurface,
						LeftSurface = descendant.LeftSurface,
						RightSurface = descendant.RightSurface,
						TopSurface = descendant.TopSurface
					}
					descendant.Material = "Plastic"
					descendant.Reflectance = 0
					descendant.BackSurface = "SmoothNoOutlines"
					descendant.BottomSurface = "SmoothNoOutlines"
					descendant.FrontSurface = "SmoothNoOutlines"
					descendant.LeftSurface = "SmoothNoOutlines"
					descendant.RightSurface = "SmoothNoOutlines"
					descendant.TopSurface = "SmoothNoOutlines"
				elseif descendant:IsA("Decal") then
					voidwareInternal.Temp.LowGFX_Originals[descendant] = descendant.Transparency
					descendant.Transparency = 1
				elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
					voidwareInternal.Temp.LowGFX_Originals[descendant] = descendant.Lifetime
					descendant.Lifetime = NumberRange.new(0)
				end
			end

			voidwareInternal.Temp.LowGFX_Originals.PostEffects = {}

			for _, descendant in pairs(Lighting:GetDescendants()) do
				if descendant:IsA("PostEffect") then
					voidwareInternal.Temp.LowGFX_Originals.PostEffects[descendant] = descendant.Enabled
					descendant.Enabled = false
				end
			end

			voidwareInternal.Temp.LowGFX_DescendantConn = workspace.DescendantAdded:Connect(function(descendant)
				task.spawn(function()
					if descendant:IsA("ForceField") or descendant:IsA("Sparkles") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Beam") then
						RunService2.Heartbeat:Wait()
						descendant:Destroy()
					end
				end)
			end)
		else
			local Terrain = workspace:FindFirstChildOfClass("Terrain")

			if Terrain and voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.Terrain then
				Terrain.WaterWaveSize = voidwareInternal.Temp.LowGFX_Originals.Terrain.WaterWaveSize
				Terrain.WaterWaveSpeed = voidwareInternal.Temp.LowGFX_Originals.Terrain.WaterWaveSpeed
				Terrain.WaterReflectance = voidwareInternal.Temp.LowGFX_Originals.Terrain.WaterReflectance
				Terrain.WaterTransparency = voidwareInternal.Temp.LowGFX_Originals.Terrain.WaterTransparency
			end

			if voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.Lighting then
				Lighting.GlobalShadows = voidwareInternal.Temp.LowGFX_Originals.Lighting.GlobalShadows
				Lighting.FogEnd = voidwareInternal.Temp.LowGFX_Originals.Lighting.FogEnd
				Lighting.FogStart = voidwareInternal.Temp.LowGFX_Originals.Lighting.FogStart
			end

			pcall(function()
				if voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.QualityLevel then
					settings().Rendering.QualityLevel = voidwareInternal.Temp.LowGFX_Originals.QualityLevel
				end
			end)

			if voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.BaseParts then
				for k, basePart in pairs(voidwareInternal.Temp.LowGFX_Originals.BaseParts) do
					if k and k.Parent then
						k.Material = basePart.Material
						k.Reflectance = basePart.Reflectance
						k.BackSurface = basePart.BackSurface
						k.BottomSurface = basePart.BottomSurface
						k.FrontSurface = basePart.FrontSurface
						k.LeftSurface = basePart.LeftSurface
						k.RightSurface = basePart.RightSurface
						k.TopSurface = basePart.TopSurface
					end
				end
			end

			if voidwareInternal.Temp.LowGFX_Originals then
				for k, lowGFXOriginal in pairs(voidwareInternal.Temp.LowGFX_Originals) do
					if typeof(k) == "Instance" and k:IsA("Decal") then
						k.Transparency = lowGFXOriginal
					elseif typeof(k) == "Instance" and (k:IsA("ParticleEmitter") or k:IsA("Trail")) then
						k.Lifetime = lowGFXOriginal
					end
				end
			end

			if voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.PostEffects then
				for k, postEffect in pairs(voidwareInternal.Temp.LowGFX_Originals.PostEffects) do
					if k and k.Parent then
						k.Enabled = postEffect
					end
				end
			end

			if voidwareInternal.Temp.LowGFX_DescendantConn then
				voidwareInternal.Temp.LowGFX_DescendantConn:Disconnect()
				voidwareInternal.Temp.LowGFX_DescendantConn = nil
			end

			voidwareInternal.Temp.LowGFX_Originals = nil
		end
	end)

	local function cleanupBigTrees()
		local v2109 = voidwareInternal.Functions.FindMapTargets(function(p525)
			return string.find(string.lower(tostring(p525.Name)), "treebig")
		end)

		if #v2109 < 1 then
			voidwareInternal.Functions.Alert("No big trees for cleanup :c", 1)

			return
		end

		for _, v in v2109, nil, nil do
			pcall(function()
				if LocalPlayer.Character ~= nil and LocalPlayer.Character == v then
					return
				end

				v:Destroy()
			end)
		end

		voidwareInternal.Functions.Alert("Cleaned up " .. tostring(#v2109) .. " big trees!", 1)
	end

	t61.CLEANUP_BIG_TREES = cleanupBigTrees
	Performance:AddButton("Cleanup Big Trees", cleanupBigTrees)
	Performance:AddButton("Cleanup Logs", function()
		local v2112 = voidwareInternal.Functions.FindMapTargets({ "Log" })

		if #v2112 < 1 then
			voidwareInternal.Functions.Alert("No logs for cleanup :c", 1)

			return
		end

		for _, v in v2112, nil, nil do
			pcall(function()
				if LocalPlayer.Character ~= nil and LocalPlayer.Character == v then
					return
				end

				v:Destroy()
			end)
		end

		voidwareInternal.Functions.Alert("Cleaned up " .. tostring(#v2112) .. " big trees!", 1)
	end, "This delets ALL logs from the map PERMANENTLY!")
end

do
	local t173

	t173 = {
		createElement = function(p526, p527, p528)
			local t174 = {
				Type = p526,
				Props = p527 or {},
				Children = p528 or {}
			}

			if p527 and p527[t173.Ref] then
				t174.Ref = p527[t173.Ref]
				p527[t173.Ref] = nil
			end

			return t174
		end,
		Ref = function()
			return {
				Value = nil,
				getValue = function(p529)
					return p529.Value
				end
			}
		end
	}
	applyProps = function(p530, p531)
		for k, v in next, p531, nil do
			if k ~= "Parent" and k ~= "Adornee" then
				p530[k] = v
			end
		end

		if p531.Adornee then
			p530.Adornee = p531.Adornee
		end

		if p531.Parent then
			p530.Parent = p531.Parent
		end
	end
	createInstanceFromElement = function(p532)
		local BillboardGui

		if p532.Type == "BillboardGui" then
			BillboardGui = Instance.new("BillboardGui")
		elseif p532.Type == "Frame" then
			BillboardGui = Instance.new("Frame")
		elseif p532.Type == "UICorner" then
			BillboardGui = Instance.new("UICorner")
		else
			if p532.Type ~= "TextLabel" then
				return nil
			end

			BillboardGui = Instance.new("TextLabel")
		end

		applyProps(BillboardGui, p532.Props)

		if p532.Ref then
			p532.Ref.Value = BillboardGui
		end

		for _, v in next, p532.Children, nil do
			local v2122 = createInstanceFromElement(v)

			if v2122 then
				v2122.Parent = BillboardGui
			end
		end

		return BillboardGui
	end
	t173.mount = function(p533, p534)
		local v2123 = createInstanceFromElement(p533)

		if v2123 then
			v2123.Parent = p534
		end

		return {
			Instance = v2123
		}
	end
	t173.unmount = function(p535)
		if p535 and p535.Instance then
			p535.Instance:Destroy()
		end
	end

	local t175 = {
		healthbarMaid = {
			_tasks = {},
			DoCleaning = function(p536)
				for _, task_ in pairs(p536._tasks) do
					if type(task_) == "function" then
						pcall(task_)
					end
				end

				table.clear(p536._tasks)
			end,
			GiveTask = function(p537, p538)
				table.insert(p537._tasks, p538)
			end
		},
		healthbarPart = nil,
		healthbarBlockRef = nil,
		healthbarProgressRef = t173.Ref(),
		resourceHealthCache = {},
		customHealthbar = function(p539, p540, p541, p542, p543)
			local v2127 = tostring(p540)

			if not p539.resourceHealthCache[v2127] then
				p539.resourceHealthCache[v2127] = p542 or p540:GetAttribute("Health") or 50
			end

			local v2128 = p539.resourceHealthCache[v2127]
			local v2129 = p540:GetPrimaryPartCFrame().p / 3
			local healthbarBlockRef = {
				blockPosition = v2129
			}

			if not p539.healthbarPart or not p539.healthbarBlockRef or p539.healthbarBlockRef.blockPosition ~= healthbarBlockRef.blockPosition then
				p539.healthbarBlockRef = healthbarBlockRef

				local v2131 = math.clamp(p541 / v2128, 0, 1)
				local u2132 = true
				local Part = Instance.new("Part")

				Part.Size = Vector3.one
				Part.CFrame = CFrame.new(v2129 * 3)
				Part.Transparency = 1
				Part.Anchored = true
				Part.CanCollide = false
				Part.Parent = Workspace
				p539.healthbarPart = Part

				local v2134 = t173.mount(t173.createElement("BillboardGui", {
					Size = UDim2.fromOffset(160, 50),
					StudsOffset = Vector3.new(0, 3, 0),
					Adornee = Part,
					MaxDistance = 500,
					AlwaysOnTop = true
				}, { t173.createElement("Frame", {
					Size = UDim2.fromOffset(160, 50),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BackgroundTransparency = 0.5
				}, {
					t173.createElement("UICorner", {
						CornerRadius = UDim.new(0, 5)
					}),
					t173.createElement("TextLabel", {
						Size = UDim2.fromOffset(145, 14),
						Position = UDim2.fromOffset(7, 5),
						BackgroundTransparency = 1,
						Text = p540.Name,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top,
						TextColor3 = Color3.new(1, 1, 1),
						TextScaled = true,
						Font = Enum.Font.Arial
					}),
					t173.createElement("Frame", {
						Size = UDim2.fromOffset(138, 4),
						Position = UDim2.fromOffset(11, 30),
						BackgroundColor3 = Color3.fromRGB(100, 100, 100)
					}, {
						t173.createElement("UICorner", {
							CornerRadius = UDim.new(1, 0)
						}),
						t173.createElement("Frame", {
							[t173.Ref] = p539.healthbarProgressRef,
							Size = UDim2.fromScale(v2131, 1),
							BackgroundColor3 = Color3.fromHSV(math.clamp(v2131 / 2.5, 0, 1), 0.89, 0.75)
						}, { t173.createElement("UICorner", {
							CornerRadius = UDim.new(1, 0)
						}) })
					})
				}) }), Part)

				p539.healthbarMaid:GiveTask(function()
					u2132 = false
					p539.healthbarBlockRef = nil
					t173.unmount(v2134)

					if p539.healthbarPart then
						p539.healthbarPart:Destroy()
						p539.healthbarPart = nil
					end

					p539.resourceHealthCache[v2127] = nil
				end)
				task.spawn(function()
					task.wait(5)

					if u2132 then
						p539.healthbarMaid:DoCleaning()
					end
				end)
			end

			local v2135 = math.clamp((p541 - p543) / v2128, 0, 1)

			if p539.healthbarProgressRef:getValue() then
				TweenService:Create(p539.healthbarProgressRef:getValue(), TweenInfo.new(0.3), {
					Size = UDim2.fromScale(v2135, 1),
					BackgroundColor3 = Color3.fromHSV(math.clamp(v2135 / 2.5, 0, 1), 0.89, 0.75)
				}):Play()
			end
		end
	}
	local n68 = 1

	generateSessionID = function()
		local v2137 = n68 .. "_" .. math.abs(LocalPlayer.UserId)

		n68 += 1

		return v2137
	end

	local t176 = {
		tree = nil,
		char = nil
	}

	smoothMove = function(p544, p545)
		local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		local CFrame_ = HumanoidRootPart.CFrame

		for i = 1, p545 do
			HumanoidRootPart.CFrame = CFrame_:Lerp(p544, i / p545)
			RunService2.Heartbeat:Wait()
		end
	end
	damageCharacter = function(p546, p547, p548)
		if not p546 then
			return
		end

		local ToolDamageObject = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("ToolDamageObject")
		local v2143 = p548 or {}
		local v2144, v2145, v2146, v2147, Character, HumanoidRootPart, PrimaryPart, tree, Magnitude, Magnitude2, v2154, v2155, PrimaryPart2, t177, v2158, v2159, v2160, CFrame_, attribute, ok3, result, attribute2

		if not Toggles.WebBallAuraToggle or not Toggles.WebBallAuraToggle.Value then
			v2144, v2145 = voidwareInternal.Functions.GetInventoryTool()
			v2146 = v2144
			v2147 = v2145

			if shared.KillauraDebug then
				print("damagechar", p546, tostring(v2146), tostring(v2147))
			end

			if not v2146 or v2147 ~= "MeleeWeapon" then
				return
			end

			Character = LocalPlayer.Character

			if not Character or not Character:FindFirstChild("HumanoidRootPart") then
				return
			end

			t176 = {
				tree = nil,
				char = nil
			}
			HumanoidRootPart = Character.HumanoidRootPart
			PrimaryPart = p546.PrimaryPart or p546:FindFirstChild("HumanoidRootPart")

			if Toggles.AutoTPTargets ~= nil and Toggles.AutoTPTargets.Value and PrimaryPart then
				tree = p547 and t176.tree ~= nil and t176.tree.Parent ~= nil and t176.tree or t176.char ~= nil and t176.char.Parent ~= nil and t176.char
				Magnitude = nil

				if tree then
					Magnitude = (HumanoidRootPart.Position - tree.Position).Magnitude
				end

				Magnitude2 = (HumanoidRootPart.Position - PrimaryPart.Position).Magnitude

				if tree and Magnitude > 200 or not tree and Magnitude2 > 200 then
					v2154 = false
					v2155 = nil

					for _, v in pairs(v2143) do
						PrimaryPart2 = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart")

						if PrimaryPart2 and (HumanoidRootPart.Position - PrimaryPart2.Position).Magnitude <= 200 then
							v2154 = true
							v2155 = PrimaryPart2

							break
						end
					end

					if v2154 and v2155 ~= nil then
						if p547 then
							t176.tree = v2155
						else
							t176.char = v2155
						end

						smoothMove(CFrame.new(v2155.Position) + Vector3.new(0, 40, 0), 10, 0.1)

						if shared.KillauraDebug then
							print("�� Teleported to distant target:", p546, "Distance:", Magnitude2)
						end
					end
				end
			end

			t177 = {}
			v2158 = p546
			v2159 = v2146
			v2160 = generateSessionID()
			CFrame_ = HumanoidRootPart and HumanoidRootPart.CFrame
			t177[1] = v2158
			t177[2] = v2159
			t177[3] = v2160
			t177[4] = CFrame_
			attribute = p546:GetAttribute("Health") or 50
			ok3, result = pcall(function()
				return ToolDamageObject:InvokeServer(unpack(t177))
			end)

			if ok3 and result == ToolDamageObject then
				result = {
					Success = true
				}
			end

			if ok3 and result and result.Success and (p547 and Toggles.AutoChopTreesVisualiser and Toggles.AutoChopTreesVisualiser.Value or tostring(p546) == "IceBlock" or string.find(tostring(p546), "Node")) then
				attribute2 = p546:GetAttribute("Health") or attribute
				pcall(function()
					if tostring(p546) == "WebBall" then
						p546.PrimaryPart = p546:FindFirstChild("Part")
					end
				end)
				t175:customHealthbar(p546, attribute2, nil, attribute - attribute2)
			end

			return
		end

		local v2168

		if p546:FindFirstChild("cobwebclump") then
			if voidwareInternal.Functions.ResolveHalloweenScythe == nil or type(voidwareInternal.Functions.ResolveHalloweenScythe) ~= "function" then
				v2144, v2145 = voidwareInternal.Functions.GetInventoryTool()
				v2146 = v2144
				v2147 = v2145

				if shared.KillauraDebug then
					print("damagechar", p546, tostring(v2146), tostring(v2147))
				end

				if not v2146 or v2147 ~= "MeleeWeapon" then
					return
				end

				Character = LocalPlayer.Character

				if not Character or not Character:FindFirstChild("HumanoidRootPart") then
					return
				end

				t176 = {
					tree = nil,
					char = nil
				}
				HumanoidRootPart = Character.HumanoidRootPart
				PrimaryPart = p546.PrimaryPart or p546:FindFirstChild("HumanoidRootPart")

				if Toggles.AutoTPTargets ~= nil and Toggles.AutoTPTargets.Value and PrimaryPart then
					tree = p547 and t176.tree ~= nil and t176.tree.Parent ~= nil and t176.tree or t176.char ~= nil and t176.char.Parent ~= nil and t176.char
					Magnitude = nil

					if tree then
						Magnitude = (HumanoidRootPart.Position - tree.Position).Magnitude
					end

					Magnitude2 = (HumanoidRootPart.Position - PrimaryPart.Position).Magnitude

					if tree and Magnitude > 200 or not tree and Magnitude2 > 200 then
						v2154 = false
						v2155 = nil

						for _, v in pairs(v2143) do
							PrimaryPart2 = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart")

							if PrimaryPart2 and (HumanoidRootPart.Position - PrimaryPart2.Position).Magnitude <= 200 then
								v2154 = true
								v2155 = PrimaryPart2

								break
							end
						end

						if v2154 and v2155 ~= nil then
							if p547 then
								t176.tree = v2155
							else
								t176.char = v2155
							end

							smoothMove(CFrame.new(v2155.Position) + Vector3.new(0, 40, 0), 10, 0.1)

							if shared.KillauraDebug then
								print("�� Teleported to distant target:", p546, "Distance:", Magnitude2)
							end
						end
					end
				end

				t177 = {}
				v2158 = p546
				v2159 = v2146
				v2160 = generateSessionID()
				CFrame_ = HumanoidRootPart and HumanoidRootPart.CFrame
				t177[1] = v2158
				t177[2] = v2159
				t177[3] = v2160
				t177[4] = CFrame_
				attribute = p546:GetAttribute("Health") or 50
				ok3, result = pcall(function()
					return ToolDamageObject:InvokeServer(unpack(t177))
				end)

				if ok3 and result == ToolDamageObject then
					result = {
						Success = true
					}
				end

				if ok3 and result and result.Success and (p547 and Toggles.AutoChopTreesVisualiser and Toggles.AutoChopTreesVisualiser.Value or tostring(p546) == "IceBlock" or string.find(tostring(p546), "Node")) then
					attribute2 = p546:GetAttribute("Health") or attribute
					pcall(function()
						if tostring(p546) == "WebBall" then
							p546.PrimaryPart = p546:FindFirstChild("Part")
						end
					end)
					t175:customHealthbar(p546, attribute2, nil, attribute - attribute2)
				end

				return
			end

			v2168 = voidwareInternal.Functions.ResolveHalloweenScythe()

			if not v2168 then
				return
			end

			v2146 = voidwareInternal.Functions.ForceEquipTool(v2168)
			v2147 = "MeleeWeapon"

			if shared.KillauraDebug then
				print("damagechar", p546, tostring(v2146), tostring(v2147))
			end

			if not v2146 or v2147 ~= "MeleeWeapon" then
				return
			end

			Character = LocalPlayer.Character

			if not Character or not Character:FindFirstChild("HumanoidRootPart") then
				return
			end

			t176 = {
				tree = nil,
				char = nil
			}
			HumanoidRootPart = Character.HumanoidRootPart
			PrimaryPart = p546.PrimaryPart or p546:FindFirstChild("HumanoidRootPart")

			if Toggles.AutoTPTargets ~= nil and Toggles.AutoTPTargets.Value and PrimaryPart then
				tree = p547 and t176.tree ~= nil and t176.tree.Parent ~= nil and t176.tree or t176.char ~= nil and t176.char.Parent ~= nil and t176.char
				Magnitude = nil

				if tree then
					Magnitude = (HumanoidRootPart.Position - tree.Position).Magnitude
				end

				Magnitude2 = (HumanoidRootPart.Position - PrimaryPart.Position).Magnitude

				if tree and Magnitude > 200 or not tree and Magnitude2 > 200 then
					v2154 = false
					v2155 = nil

					for _, v in pairs(v2143) do
						PrimaryPart2 = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart")

						if PrimaryPart2 and (HumanoidRootPart.Position - PrimaryPart2.Position).Magnitude <= 200 then
							v2154 = true
							v2155 = PrimaryPart2

							break
						end
					end

					if v2154 and v2155 ~= nil then
						if p547 then
							t176.tree = v2155
						else
							t176.char = v2155
						end

						smoothMove(CFrame.new(v2155.Position) + Vector3.new(0, 40, 0), 10, 0.1)

						if shared.KillauraDebug then
							print("�� Teleported to distant target:", p546, "Distance:", Magnitude2)
						end
					end
				end
			end

			t177 = {}
			v2158 = p546
			v2159 = v2146
			v2160 = generateSessionID()
			CFrame_ = HumanoidRootPart and HumanoidRootPart.CFrame
			t177[1] = v2158
			t177[2] = v2159
			t177[3] = v2160
			t177[4] = CFrame_
			attribute = p546:GetAttribute("Health") or 50
			ok3, result = pcall(function()
				return ToolDamageObject:InvokeServer(unpack(t177))
			end)

			if ok3 and result == ToolDamageObject then
				result = {
					Success = true
				}
			end

			if ok3 and result and result.Success and (p547 and Toggles.AutoChopTreesVisualiser and Toggles.AutoChopTreesVisualiser.Value or tostring(p546) == "IceBlock" or string.find(tostring(p546), "Node")) then
				attribute2 = p546:GetAttribute("Health") or attribute
				pcall(function()
					if tostring(p546) == "WebBall" then
						p546.PrimaryPart = p546:FindFirstChild("Part")
					end
				end)
				t175:customHealthbar(p546, attribute2, nil, attribute - attribute2)
			end

			return
		end

		local ok = p546.Parent == nil or p546.Parent.Parent == nil

		if not ok then
			ok = not tostring(p546.Parent.Parent):lower():find("happyhalloween")
		end

		if ok or voidwareInternal.Functions.ResolveHalloweenScythe == nil or type(voidwareInternal.Functions.ResolveHalloweenScythe) ~= "function" then
			v2146, v2147 = voidwareInternal.Functions.GetInventoryTool()

			if shared.KillauraDebug then
				print("damagechar", p546, tostring(v2146), tostring(v2147))
			end

			if not v2146 or v2147 ~= "MeleeWeapon" then
				return
			end

			Character = LocalPlayer.Character

			if not Character or not Character:FindFirstChild("HumanoidRootPart") then
				return
			end

			t176 = {
				tree = nil,
				char = nil
			}
			HumanoidRootPart = Character.HumanoidRootPart
			PrimaryPart = p546.PrimaryPart or p546:FindFirstChild("HumanoidRootPart")

			if Toggles.AutoTPTargets ~= nil and Toggles.AutoTPTargets.Value and PrimaryPart then
				tree = p547 and t176.tree ~= nil and t176.tree.Parent ~= nil and t176.tree or t176.char ~= nil and t176.char.Parent ~= nil and t176.char
				Magnitude = nil

				if tree then
					Magnitude = (HumanoidRootPart.Position - tree.Position).Magnitude
				end

				Magnitude2 = (HumanoidRootPart.Position - PrimaryPart.Position).Magnitude

				if tree and Magnitude > 200 or not tree and Magnitude2 > 200 then
					v2154 = false
					v2155 = nil

					for _, v in pairs(v2143) do
						PrimaryPart2 = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart")

						if PrimaryPart2 and (HumanoidRootPart.Position - PrimaryPart2.Position).Magnitude <= 200 then
							v2154 = true
							v2155 = PrimaryPart2

							break
						end
					end

					if v2154 and v2155 ~= nil then
						if p547 then
							t176.tree = v2155
						else
							t176.char = v2155
						end

						smoothMove(CFrame.new(v2155.Position) + Vector3.new(0, 40, 0), 10, 0.1)

						if shared.KillauraDebug then
							print("�� Teleported to distant target:", p546, "Distance:", Magnitude2)
						end
					end
				end
			end

			t177 = {}
			v2158 = p546
			v2159 = v2146
			v2160 = generateSessionID()
			CFrame_ = HumanoidRootPart and HumanoidRootPart.CFrame
			t177[1] = v2158
			t177[2] = v2159
			t177[3] = v2160
			t177[4] = CFrame_
			attribute = p546:GetAttribute("Health") or 50
			ok3, result = pcall(function()
				return ToolDamageObject:InvokeServer(unpack(t177))
			end)

			if ok3 and result == ToolDamageObject then
				result = {
					Success = true
				}
			end

			if ok3 and result and result.Success and (p547 and Toggles.AutoChopTreesVisualiser and Toggles.AutoChopTreesVisualiser.Value or tostring(p546) == "IceBlock" or string.find(tostring(p546), "Node")) then
				attribute2 = p546:GetAttribute("Health") or attribute
				pcall(function()
					if tostring(p546) == "WebBall" then
						p546.PrimaryPart = p546:FindFirstChild("Part")
					end
				end)
				t175:customHealthbar(p546, attribute2, nil, attribute - attribute2)
			end

			return
		end

		v2168 = voidwareInternal.Functions.ResolveHalloweenScythe()

		if not v2168 then
			return
		end

		v2146 = voidwareInternal.Functions.ForceEquipTool(v2168)
		v2147 = "MeleeWeapon"

		if shared.KillauraDebug then
			print("damagechar", p546, tostring(v2146), tostring(v2147))
		end

		if not v2146 or v2147 ~= "MeleeWeapon" then
			return
		end

		Character = LocalPlayer.Character

		if not Character or not Character:FindFirstChild("HumanoidRootPart") then
			return
		end

		t176 = {
			tree = nil,
			char = nil
		}
		HumanoidRootPart = Character.HumanoidRootPart
		PrimaryPart = p546.PrimaryPart or p546:FindFirstChild("HumanoidRootPart")

		if Toggles.AutoTPTargets ~= nil and Toggles.AutoTPTargets.Value and PrimaryPart then
			tree = p547 and t176.tree ~= nil and t176.tree.Parent ~= nil and t176.tree or t176.char ~= nil and t176.char.Parent ~= nil and t176.char
			Magnitude = nil

			if tree then
				Magnitude = (HumanoidRootPart.Position - tree.Position).Magnitude
			end

			Magnitude2 = (HumanoidRootPart.Position - PrimaryPart.Position).Magnitude

			if tree and Magnitude > 200 or not tree and Magnitude2 > 200 then
				v2154 = false
				v2155 = nil

				local exitTo

				for _, v in pairs(v2143) do
					PrimaryPart2 = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart")

					if PrimaryPart2 and (HumanoidRootPart.Position - PrimaryPart2.Position).Magnitude <= 200 then
						exitTo = 1

						break
					end
				end

				if exitTo == 1 then
					v2154 = true
					v2155 = PrimaryPart2

					if v2154 and v2155 ~= nil then
						if p547 then
							t176.tree = v2155
						else
							t176.char = v2155
						end

						smoothMove(CFrame.new(v2155.Position) + Vector3.new(0, 40, 0), 10, 0.1)

						if shared.KillauraDebug then
							print("�� Teleported to distant target:", p546, "Distance:", Magnitude2)
						end
					end
				elseif v2154 and v2155 ~= nil then
					if p547 then
						t176.tree = v2155
					else
						t176.char = v2155
					end

					smoothMove(CFrame.new(v2155.Position) + Vector3.new(0, 40, 0), 10, 0.1)

					if shared.KillauraDebug then
						print("�� Teleported to distant target:", p546, "Distance:", Magnitude2)
					end
				end
			end
		end

		t177 = {}
		v2158 = p546
		v2159 = v2146
		v2160 = generateSessionID()
		CFrame_ = HumanoidRootPart and HumanoidRootPart.CFrame
		t177[1] = v2158
		t177[2] = v2159
		t177[3] = v2160
		t177[4] = CFrame_
		attribute = p546:GetAttribute("Health") or 50
		ok3, result = pcall(function()
			return ToolDamageObject:InvokeServer(unpack(t177))
		end)

		if ok3 and result == ToolDamageObject then
			result = {
				Success = true
			}
		end

		if ok3 and result and result.Success and (p547 and Toggles.AutoChopTreesVisualiser and Toggles.AutoChopTreesVisualiser.Value or tostring(p546) == "IceBlock" or string.find(tostring(p546), "Node")) then
			attribute2 = p546:GetAttribute("Health") or attribute
			pcall(function()
				if tostring(p546) == "WebBall" then
					p546.PrimaryPart = p546:FindFirstChild("Part")
				end
			end)
			t175:customHealthbar(p546, attribute2, nil, attribute - attribute2)
		end
	end
end

do
	local t178 = {}
	local n69 = 0
	local n70 = 1
	local IceBlock = collection("IceBlock")
	local Turret = collection("Turret", function(p549, p550)
		if p550.Parent == workspace.Structures or p550:GetAttribute("EnemyTurret") and p550:IsDescendantOf(workspace) then
			table.insert(p549, p550)
		end
	end)

	findNearbyTargets = function(p551)
		return (function()
			p551 = tonumber(p551)

			if not p551 then
				return {}
			end

			local R = tick()

			if R - n69 < n70 then
				return t178
			end

			n69 = R
			t178 = {}

			local R = LocalPlayer.Character

			if not (R and R:FindFirstChild("HumanoidRootPart")) then
				return t178
			end

			local m = R.HumanoidRootPart

			if Toggles.KillAuraToggle and Toggles.KillAuraToggle.Value then
				for R, R in pairs(workspace.Characters:GetChildren()) do
					local K, d = pcall(function()
						local X = LocalPlayer.Character ~= R and (table.find(Value, R.Name) and R.Name or v1442(R.Name)) or "none"

						if R ~= LocalPlayer.Character and (table.find(Value, X) or string.find(X, "Child")) and not R:GetAttribute("NotAttackable") then
							local s = R.PrimaryPart and R:GetPrimaryPartCFrame().p

							if s and (m.Position - s).Magnitude <= p551 then
								table.insert(t178, R)
							end
						end
					end)

					if not K then
						warn(d)
					end
				end
			end

			pcall(function()
				if table.find(Value, "Turret") then
					for R, R in Turret do
						local s = R:GetPrimaryPartCFrame().p

						if s and (m.Position - s).Magnitude <= p551 then
							table.insert(t178, R)
						end
					end
				end
			end)

			if table.find(Value, "Alien") then
				for R, R in pairs(workspace.Items:GetChildren()) do
					pcall(function()
						if R.Name == "Alien" and R.ClassName == "Model" and R.PrimaryPart then
							local k = R:GetPrimaryPartCFrame().p

							if k and (m.Position - k).Magnitude <= p551 then
								table.insert(t178, R)
							end
						end
					end)
				end
			end

			if Toggles.IceAuraToggle and Toggles.IceAuraToggle.Value then
				for R, R in pairs(IceBlock) do
					if R:FindFirstChild("IceBlock") then
						table.insert(t178, R:FindFirstChild("IceBlock"))
					end
				end
			end

			if Toggles.OreAuraToggle and Toggles.OreAuraToggle.Value then
				for R, R in pairs(voidwareInternal.Craters) do
					if R.ClassName ~= "Model" then
						continue
					end

					if not R.PrimaryPart then
						continue
					end

					if not R:FindFirstChild("OreNodes") then
						continue
					end

					for y, y in R:FindFirstChild("OreNodes"):GetChildren() do
						if not string.find(y.Name, "Node") then
							continue
						end

						table.insert(t178, y)
					end
				end
			end

			if Toggles.WebBallAuraToggle and Toggles.WebBallAuraToggle.Value and voidwareInternal.Functions.ResolveHalloweenScythe ~= nil and type(voidwareInternal.Functions.ResolveHalloweenScythe) == "function" then
				if voidwareInternal.Functions.ResolveHalloweenScythe() ~= nil then
					for R, R in pairs(voidwareInternal.WebBalls) do
						if R.ClassName ~= "Model" then
							warn("exit 1")

							continue
						end

						table.insert(t178, R)
					end
				end
			end

			return t178
		end)()
	end
end

shared.findNearbyTargets = findNearbyTargets
task.spawn(function()
	repeat
		local R, M = pcall(function()
			if not ((Toggles.IceAuraToggle and Toggles.IceAuraToggle.Value) or Toggles.KillAuraToggle.Value or (Toggles.OreAuraToggle and Toggles.OreAuraToggle.Value) or (Toggles.WebBallAuraToggle and Toggles.WebBallAuraToggle.Value)) then
				return task.wait(1)
			end

			if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
				task.wait()

				return
			end

			local m, l = voidwareInternal.Functions.GetInventoryTool()

			if m and l == "MeleeWeapon" then
				local s = findNearbyTargets(Options.KillAuraRange.Value)

				if shared.KillauraDebug then
					if #s < 1 then
						warn(`Killaura: Targets are 0!`)
					end
				end

				for W, W in pairs(s) do
					task.spawn(function()
						pcall(damageCharacter, W, nil, s)
					end)
					RunService2.Heartbeat:Wait()
				end
			else
				if shared.KillauraDebug then
					warn(`Killaura rejected tool:{tostring(m)} | WeaponType:{tostring(l)}`)
				end
			end

			RunService2.Heartbeat:Wait()
		end)

		if not R then
			warn(`Killaura Error: {tostring(M)}`)
		end
	until lib.Unloaded
end)

do
	Toggles.KillAuraToggle:OnChanged(function(p552)
		if p552 then
			voidwareInternal.Functions.Alert("Kill Aura Enabled! Make sure to equip a tool", 3)
		else
			voidwareInternal.Functions.Alert("Kill Aura Disabled", 3)
		end
	end)
end

do
	local t179 = {}
	local n71 = 0

	findNearbyTrees = function(p553)
		local v2216 = tonumber(p553)

		if not v2216 then
			return {}
		end

		local now = tick()

		if now - n71 < 1 then
			return t179
		end

		n71 = now
		t179 = {}

		local Character = LocalPlayer.Character

		if not Character or not Character:FindFirstChild("HumanoidRootPart") then
			return t179
		end

		local HumanoidRootPart = Character.HumanoidRootPart

		for _, child in pairs(workspace.Map.Foliage:GetChildren()) do
			local ok, result = pcall(function()
				if child ~= LocalPlayer.Character and (table.find(t107, child.Name) or (table.find(t107, "Big Tree") or string.find(string.lower(tostring(child.Name)), "corrupted")) and (string.find(string.lower(tostring(child.Name)), "treebig") or string.find(string.lower(tostring(child.Name)), "bigtree"))) then
					local p = child.PrimaryPart and child:GetPrimaryPartCFrame().p

					if p and (HumanoidRootPart.Position - p).Magnitude <= v2216 then
						table.insert(t179, child)
					end
				end
			end)

			if not ok then
				warn(result)
			end
		end

		for _, child in pairs(workspace.Map.Landmarks:GetChildren()) do
			local ok, result = pcall(function()
				if child ~= LocalPlayer.Character and (table.find(t107, child.Name) or (table.find(t107, "Big Tree") or string.find(string.lower(tostring(child.Name)), "corrupted")) and (string.find(string.lower(tostring(child.Name)), "treebig") or string.find(string.lower(tostring(child.Name)), "bigtree"))) then
					local p = child.PrimaryPart and child:GetPrimaryPartCFrame().p

					if p and (HumanoidRootPart.Position - p).Magnitude <= v2216 then
						table.insert(t179, child)
					end
				end
			end)

			if not ok then
				warn(result)
			end
		end

		return t179
	end
end

do
	Toggles.AutoChopTrees:OnChanged(function(p554)
		if p554 then
			voidwareInternal.Functions.Alert("Tree Farm Enabled! Make sure to equip a tool", 3)
			task.spawn(function()
				repeat
					if LocalPlayer.Character then
						if not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
							task.wait()

							if not Toggles.AutoChopTrees.Value or lib.Unloaded then
								break
							end
						end

						if voidwareInternal.Functions.GetInventoryTool() then
							local Value2 = Toggles.AutoTPTargets and Toggles.AutoTPTargets.Value
							local v2231 = tonumber(Options.AutoChopTreesRange.Value)
							local v2232

							if Value2 then
								v2232 = v2231
							elseif v2231 < 300 then
								v2232 = v2231
							else
								v2232 = 250
							end

							local v2233 = findNearbyTrees(v2232)

							for _, v in pairs(v2233) do
								task.spawn(function()
									local ok, result = pcall(damageCharacter, v, true, v2233)

									if not ok then
										warn("[tree farm]: " .. tostring(result))
									end
								end)
								RunService2.Heartbeat:Wait()
							end
						end

						RunService2.Heartbeat:Wait()
					else
						task.wait()
					end
				until not Toggles.AutoChopTrees.Value or lib.Unloaded
			end)
		else
			voidwareInternal.Functions.Alert("Tree Farm Disabled", 3)
		end
	end)
end

voidwareInternal.Functions.GetBandageFromInventory = function(p555)
	local Inventory = LocalPlayer:WaitForChild("Inventory")

	for _, child in pairs(Inventory:GetChildren()) do
		if child.ClassName ~= "Model" then
			continue
		end

		if child.Name == "Bandage" then
			return child
		end

		if p555 and child.Name == "MedKit" then
			return child
		end
	end
end

do
	voidwareInternal.Functions.GetHealth = function()
		if not LocalPlayer.Character then
			return
		end

		local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			return Humanoid.Health
		end
	end
end

voidwareInternal.Functions.EquipItem = function(p556)
	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack({
		"FireAllClients",
		p556
	}))
end
voidwareInternal.Functions.ConsumeItem = function(p557)
	local t180 = { p557 }

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestConsumeItem"):InvokeServer(unpack(t180))
end

do
	local v2243 = t8.Main:AddLeftGroupbox("Auto Eat", "carrot")
	local t181 = {}

	for _, v in pairs(t16) do
		if v ~= "Bandage" and v ~= "MedKit" and v ~= "Berry" and v ~= "Morsel" and v ~= "Steak" then
			table.insert(t181, v)
		end
	end

	local t182 = {
		"Stew",
		"Steak Dinner"
	}

	v2243:AddDropdown("AutoFillHungerDropdown", {
		Text = "Auto Eat Food",
		Values = t181,
		Multi = true,
		Default = {
			"Carrot",
			"Apple",
			"Cake"
		}
	})
	v2243:AddSlider("AutoEatHealth", {
		Text = "Eat When Hunger Below",
		Default = 80,
		Min = 1,
		Max = 200,
		Rounding = 1
	})
	voidwareInternal.Functions.FetchFood = function()
		local Value2 = Options.AutoFillHungerDropdown and Options.AutoFillHungerDropdown.Value or {}

		for _, v in pairs(Value2) do
			if not voidwareInternal[v] or not (#voidwareInternal[v] > 0) then
				continue
			end

			for _, v3 in pairs(voidwareInternal[v]) do
				if v3.ClassName ~= "Model" or v3.PrimaryPart == nil then
					continue
				end

				return v3
			end
		end
	end
	voidwareInternal.Functions.GetHunger = function()
		return LocalPlayer:GetAttribute("Hunger") and tonumber(LocalPlayer:GetAttribute("Hunger"))
	end
	voidwareInternal.Functions.PickupStoreItem = function(p558)
		local t183 = { p558 }

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestHotbarItem"):InvokeServer(unpack(t183))
	end

	local t184 = {
		0,
		45,
		90,
		135,
		180,
		225,
		270,
		315
	}

	v2243:AddToggle("AutoEat", {
		Text = "Auto Eat",
		Default = false
	}):OnChanged(function(p559)
		if p559 then
			task.spawn(function()
				repeat
					task.wait(1)

					if not Toggles.AutoEat.Value or lib.Unloaded then
						return
					end

					task.spawn(function()
						local v2255 = Options.AutoEatHealth and Options.AutoEatHealth.Value and tonumber(Options.AutoEatHealth.Value) or 40
						local v2256 = voidwareInternal.Functions.GetHunger()

						if not v2256 then
							return
						end

						if v2256 < v2255 then
							local v2257 = voidwareInternal.Functions.FetchFood()

							if not v2257 then
								voidwareInternal.Functions.Alert("No food for consuming found :c")

								return
							end

							local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
							local v2259 = v2257
							local primaryPartCFrame2 = v2259:GetPrimaryPartCFrame()
							local v2261 = primaryPartCFrame2.Position + Vector3.new(0, 10, 0)

							pcall(function()
								LocalPlayer.Character:PivotTo(CFrame.new(v2261))
							end)
							RunService2.Heartbeat:Wait()

							for _, v in ipairs(t184) do
								if not Toggles.AutoEat.Value or lib.Unloaded or not v2259.Parent or not v2259.PrimaryPart then
									break
								end

								local v2264 = math.rad(v)
								local vector3 = Vector3.new(math.cos(v2264) * 5, 10, math.sin(v2264) * 5)

								pcall(function()
									LocalPlayer.Character:PivotTo(CFrame.new(primaryPartCFrame2.Position + vector3))
								end)

								if not table.find(t182, tostring(v2259)) then
									voidwareInternal.Functions.ConsumeItem(v2259)
									RunService2.Heartbeat:Wait()
									task.wait(0.1)

									continue
								end

								voidwareInternal.Functions.PickupStoreItem(v2259)
								task.wait(0.1)

								local v2266 = voidwareInternal.Functions.FindFromInventory(tostring(v2259), true)

								if not v2266 then
									RunService2.Heartbeat:Wait()
									task.wait(0.1)

									continue
								end

								voidwareInternal.Functions.ConsumeItem(v2266)

								break
							end

							LocalPlayer.Character:PivotTo(primaryPartCFrame)
						end
					end)
				until not Toggles.AutoEat.Value or lib.Unloaded
			end)
		end
	end)
end

local v2267 = t8.Main:AddRightGroupbox("Auto Bandage", "heart")

v2267:AddToggle("AutoBandage", {
	Text = "Auto Bandage",
	Default = false
})
v2267:AddToggle("MedkitIncluded", {
	Text = "MedKit included",
	Default = true
})
v2267:AddSlider("HealthThresholdBandage", {
	Text = "Heal When Below",
	Default = 40,
	Min = 1,
	Max = 100,
	Rounding = 1
})
Toggles.AutoBandage:OnChanged(function(p560)
	if p560 then
		task.spawn(function()
			repeat
				task.wait(1)

				if not Toggles.AutoBandage.Value or lib.Unloaded then
					return
				end

				task.spawn(function()
					local v2268 = Options.HealthThresholdBandage and Options.HealthThresholdBandage.Value and tonumber(Options.HealthThresholdBandage.Value) or 40
					local v2269 = voidwareInternal.Functions.GetHealth()

					if not v2269 then
						return
					end

					if v2269 < v2268 then
						local v2270 = voidwareInternal.Functions.GetBandageFromInventory(Toggles.MedkitIncluded and Toggles.MedkitIncluded.Value or false)

						if not v2270 then
							return
						end

						voidwareInternal.Functions.EquipItem(v2270)
						voidwareInternal.Functions.ConsumeItem(v2270)
					end
				end)
			until not Toggles.AutoBandage.Value or lib.Unloaded
		end)
	end
end)
voidwareInternal.Functions.ExpandEntityHitboxes = function(p561)
	voidwareInternal.Temp.OriginalHitboxSizes = voidwareInternal.Temp.OriginalHitboxSizes or {}

	local children = game.workspace.Characters:GetChildren()

	for _, child in pairs(children) do
		if child:IsA("Model") and child.PrimaryPart then
			pcall(function()
				if not voidwareInternal.Temp.OriginalHitboxSizes[child] then
					voidwareInternal.Temp.OriginalHitboxSizes[child] = child.PrimaryPart.Size
				end

				child.PrimaryPart.Transparency = 1
				child.PrimaryPart.CanCollide = false
				child.PrimaryPart.CanQuery = true
				child.PrimaryPart.Size = voidwareInternal.Temp.OriginalHitboxSizes[child] * p561
			end)
		end
	end
end
voidwareInternal.Functions.RestoreEntityHitboxes = function()
	if voidwareInternal.Temp.OriginalHitboxSizes then
		for k, originalHitboxSize in pairs(voidwareInternal.Temp.OriginalHitboxSizes) do
			pcall(function()
				if k and k.Parent and k.PrimaryPart then
					k.PrimaryPart.Size = originalHitboxSize
				end
			end)
		end

		voidwareInternal.Temp.OriginalHitboxSizes = {}
	end
end

do
	local v2276 = t8.Main:AddLeftGroupbox("Hitbox Expansion", "expand")

	v2276:AddToggle("HitboxToggle", {
		Text = "Enable Hitbox Expansion",
		Default = false
	}):OnChanged(function(p562)
		if p562 then
			voidwareInternal.Connections.HitboxConnection = workspace.Characters.ChildAdded:Connect(function(R)
				if R:IsA("Model") and R.PrimaryPart then
					pcall(function()
						if not voidwareInternal.Temp.OriginalHitboxSizes[R] then
							voidwareInternal.Temp.OriginalHitboxSizes[R] = R.PrimaryPart.Size
						end

						R.PrimaryPart.Transparency = 1
						R.PrimaryPart.CanCollide = false
						R.PrimaryPart.CanQuery = true
						R.PrimaryPart.Size = voidwareInternal.Temp.OriginalHitboxSizes[R] * multiplier
					end)
				end
			end)
			voidwareInternal.Functions.ExpandEntityHitboxes(Options.HitboxMultiplier.Value)
			voidwareInternal.Functions.Alert("Hitboxes expanded by " .. Options.HitboxMultiplier.Value .. "x", 3)
		else
			if voidwareInternal.Connections.HitboxConnection then
				pcall(function()
					voidwareInternal.Connections.HitboxConnection:Disconnect()
				end)
				voidwareInternal.Connections.HitboxConnection = nil
			end

			voidwareInternal.Functions.RestoreEntityHitboxes()
			voidwareInternal.Functions.Alert("Hitboxes restored to original size", 3)
		end
	end)
	voidwareInternal.Functions.CreateSliderInputMiddleware(v2276, {
		metaName = "HitboxMultiplier",
		name = "Hitbox Size Multiplier",
		default = 5,
		max = 20
	}):OnChanged(function(p563)
		if Toggles.HitboxToggle.Value then
			voidwareInternal.Functions.ExpandEntityHitboxes(p563)
			voidwareInternal.Functions.Alert("Hitboxes updated to " .. p563 .. "x", 3)
		end
	end)
end

do
	local t185 = {
		["Large Cabin"] = Vector3.new(-608, 10, -182)
	}
	local Teleport = t8.Main:AddLeftGroupbox("Teleport", "telescope")

	voidwareInternal.Functions.CleanAntiVoid = function()
		if voidwareInternal.Temp.AntiVoidLoop then
			task.cancel(voidwareInternal.Temp.AntiVoidLoop)
			voidwareInternal.Temp.AntiVoidLoop = nil
		end

		if voidwareInternal.Temp.AntiVoidConnection then
			voidwareInternal.Temp.AntiVoidConnection:Disconnect()
			voidwareInternal.Temp.AntiVoidConnection = nil
		end

		if voidwareInternal.Temp.AntiVoidRespawn then
			voidwareInternal.Temp.AntiVoidRespawn:Disconnect()
			voidwareInternal.Temp.AntiVoidRespawn = nil
		end

		if voidwareInternal.Temp.AntiVoidPart then
			voidwareInternal.Temp.AntiVoidPart:Destroy()
			voidwareInternal.Temp.AntiVoidPart = nil
		end
	end
	Teleport:AddToggle("AntiVoid", {
		Text = "Anti Void",
		Default = true
	})
	Toggles.AntiVoid:OnChanged(function(p564)
		if p564 then
			voidwareInternal.Functions.Alert("Anti Void Enabled", 3)
			voidwareInternal.Temp.AntiVoidEnabled = true
			voidwareInternal.Temp.AntiVoidPart = nil
			voidwareInternal.Temp.AntiVoidConnection = nil
			createAntiVoidPart = function()
				if voidwareInternal.Temp.AntiVoidPart then
					voidwareInternal.Temp.AntiVoidPart:Destroy()
				end

				voidwareInternal.Temp.AntiVoidPart = Instance.new("Part")
				voidwareInternal.Temp.AntiVoidPart.Size = Vector3.new(10000, 1, 10000)
				voidwareInternal.Temp.AntiVoidPart.Transparency = 0.5
				voidwareInternal.Temp.AntiVoidPart.Material = Enum.Material.ForceField
				voidwareInternal.Temp.AntiVoidPart.Color = Color3.fromRGB(0, 255, 255)
				voidwareInternal.Temp.AntiVoidPart.CanCollide = true
				voidwareInternal.Temp.AntiVoidPart.Anchored = true
				voidwareInternal.Temp.AntiVoidPart.CanQuery = false
				voidwareInternal.Temp.AntiVoidPart.Parent = workspace

				local now = tick()

				voidwareInternal.Temp.AntiVoidConnection = voidwareInternal.Temp.AntiVoidPart.Touched:Connect(function(part)
					if part.Parent == LocalPlayer.Character then
						if LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.Health > 0 and now < tick() then
							local HumanoidRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

							if HumanoidRootPart then
								now = tick() + 0.1
								HumanoidRootPart.Velocity = Vector3.new(HumanoidRootPart.Velocity.X, 100, HumanoidRootPart.Velocity.Z)
							end
						end
					end
				end)
			end
			createAntiVoidPart()
			voidwareInternal.Temp.AntiVoidLoop = task.spawn(function()
				repeat
					if LocalPlayer.Character then
						if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and voidwareInternal.Temp.AntiVoidPart then
							local HumanoidRootPart = LocalPlayer.Character.HumanoidRootPart
							local raycastParams = RaycastParams.new()

							raycastParams.RespectCanCollide = true
							raycastParams.FilterDescendantsInstances = {
								CurrentCamera,
								LocalPlayer.Character,
								voidwareInternal.Temp.AntiVoidPart
							}
							raycastParams.CollisionGroup = HumanoidRootPart.CollisionGroup

							local hit = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -1000, 0), raycastParams)

							if hit then
								voidwareInternal.Temp.AntiVoidPart.Position = hit.Position - Vector3.new(0, 15, 0)
							end
						end
					end

					task.wait(0.1)
				until not voidwareInternal.Temp.AntiVoidEnabled or lib.Unloaded
			end)
			voidwareInternal.Temp.AntiVoidRespawn = LocalPlayer.CharacterAdded:Connect(function()
				if voidwareInternal.Temp.AntiVoidEnabled then
					task.wait(0.6)
					createAntiVoidPart()
				end
			end)
		else
			voidwareInternal.Functions.Alert("Anti Void Disabled", 3)
			voidwareInternal.Temp.AntiVoidEnabled = false
			voidwareInternal.Functions.CleanAntiVoid()
		end
	end)

	local u2284 = false
	local primaryPartCFrame

	Teleport:AddToggle("AutoWarmPlaceTP", {
		Text = "Auto TP to Warm Place",
		Default = false
	}):OnChanged(function(p565)
		if p565 then
			voidwareInternal.Connections.TemperatureConnection = LocalPlayer:GetAttributeChangedSignal("Temperature"):Connect(function()
				local v2286 = tonumber(LocalPlayer:GetAttribute("Temperature"))

				if v2286 and v2286 < 30 and not u2284 then
					u2284 = true
					primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
					voidwareInternal.Functions.Alert("Auto teleport to warm place!")
					LocalPlayer.Character:PivotTo(CFrame.new(t185["Large Cabin"]))
				elseif v2286 and v2286 > 30 and u2284 then
					u2284 = false
					LocalPlayer.Character:PivotTo(primaryPartCFrame)
				end
			end)
		elseif voidwareInternal.Connections.TemperatureConnection then
			pcall(function()
				voidwareInternal.Connections.TemperatureConnection:Disconnect()
				voidwareInternal.Connections.TemperatureConnection = nil
			end)
		end
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Main TP",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	Teleport:AddButton("Teleport to Camp", function()
		LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
	end)
	Teleport:AddButton("Teleport to Stronghold", function()
		if not u790 then
			return
		end

		if not pcall(function()
			LocalPlayer.Character:PivotTo(CFrame.new(workspace.Map.Landmarks.Stronghold.Building.Floor3.Part.Position) + Vector3.new(0, 60, 0))
		end) then
			LocalPlayer.Character:PivotTo(u790:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Chest TP [BETA]",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	local Chests = voidwareInternal.Chests

	Teleport:AddDropdown("CHESTTESTING", {
		Text = "Chest Dropdown",
		Values = {},
		Default = ""
	})
	findChest = function(p566)
		for _, v in Chests, nil, nil do
			if tostring(v) == p566 then
				return v
			end
		end
	end
	Teleport:AddButton("Teleport To Chest", function()
		local v2290 = Options.CHESTTESTING and Options.CHESTTESTING.Value ~= nil and findChest(Options.CHESTTESTING.Value)

		if v2290 ~= nil and v2290:IsA("Model") and v2290.PrimaryPart ~= nil then
			LocalPlayer.Character:PivotTo(v2290:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)
	Teleport:AddButton("Refresh Chest List", function()
		local t186 = {}

		for _, chest in pairs(voidwareInternal.Chests) do
			if not (#t186 > 10) then
				table.insert(t186, tostring(chest))

				continue
			end

			break
		end

		Options.CHESTTESTING:SetValues(t186)
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Child TP",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	Teleport:AddDropdown("ChildrenDropdown", {
		Text = "Select Child",
		Values = {
			"DinoKid",
			"KoalaKid",
			"KrakenKid",
			"SquidKid"
		}
	})

	local t187 = {
		translation = {
			DinoKid = "Lost Child",
			KoalaKid = "Lost Child4",
			KrakenKid = "Lost Child2",
			SquidKid = "Lost Child3"
		},
		locations = {}
	}

	update_kids_locations = function()
		for k in t187.translation, nil, nil do
			t187.locations[k] = workspace:FindFirstChild("Map") and workspace:FindFirstChild("Map"):FindFirstChild("MissingKids") and workspace:FindFirstChild("Map"):FindFirstChild("MissingKids"):GetAttribute(k)
		end
	end
	Teleport:AddButton("Teleport To Child", function()
		update_kids_locations()

		if Options.ChildrenDropdown and Options.ChildrenDropdown.Value ~= nil then
			local v2296 = workspace.Characters:FindFirstChild(t187.translation[Options.ChildrenDropdown.Value])

			if v2296 and v2296.PrimaryPart then
				LocalPlayer.Character:PivotTo(v2296:GetPrimaryPartCFrame())
			else
				warn(tostring(Options.ChildrenDropdown.Value) .. " not found! Attempting backup found...")

				if t187.locations[Options.ChildrenDropdown.Value] then
					LocalPlayer.Character:PivotTo(CFrame.new(t187.locations[Options.ChildrenDropdown.Value]))
				else
					voidwareInternal.Functions.Alert("Child " .. tostring(Options.ChildrenDropdown.Value) .. " not found on the map! Try exploring :D", 2)
				end
			end
		end
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Structure TP",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	Teleport:AddDropdown("StructureDropdown", {
		Text = "Select Structure",
		Values = {
			"Bank",
			"Fishing Hut",
			"Cultist Generator Base",
			"Volcano",
			"King Statue",
			"Thanksgiving Plot",
			"Workshop Foundations",
			"AlienMothership",
			"AlienCrash_Active",
			"Military Base",
			"Snow Clothing Shop",
			"Testing Facility",
			"ToolWorkshop",
			"Fairy House"
		}
	})
	Teleport:AddButton("Teleport To Selected Structure", function()
		if Options.StructureDropdown and Options.StructureDropdown.Value then
			local Value2 = Options.StructureDropdown.Value
			local v2298 = workspace.Map.Landmarks:FindFirstChild(tostring(Value2))

			if v2298 == nil or v2298.Parent == nil or v2298.ClassName ~= "Model" or v2298.PrimaryPart == nil then
				voidwareInternal.Functions.Alert(tostring(Value2) .. " structure hasn't spawned on the map yet! Try exploring the map :D")
			else
				LocalPlayer.Character:PivotTo(v2298:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
			end
		else
			voidwareInternal.Functions.Alert("Structure hasn't been chosen!")
		end
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Other TP",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	Teleport:AddButton("Teleport to Camp", function()
		LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
	end)
	Teleport:AddButton("Teleport to Stronghold", function()
		if not u790 then
			return
		end

		if not pcall(function()
			LocalPlayer.Character:PivotTo(CFrame.new(workspace.Map.Landmarks.Stronghold.Building.Floor3.Part.Position) + Vector3.new(0, 60, 0))
		end) then
			LocalPlayer.Character:PivotTo(u790:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)
	Teleport:AddButton("Teleport to Cultist Generator Base", function()
		if not workspace.Map.Landmarks:FindFirstChild("Cultist Generator Base") then
			voidwareInternal.Functions.Alert("Cultist Generator Base not spawned on the map :c")

			return
		end

		LocalPlayer.Character:PivotTo(workspace.Map.Landmarks["Cultist Generator Base"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
	end)
	Teleport:AddButton("Teleport to Stronghold Diamond Chest", function()
		if workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
			LocalPlayer.Character:PivotTo(workspace.Items["Stronghold Diamond Chest"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Stronghold Diamond Chest not spawned on the map :c")
	end)
	Teleport:AddButton("Teleport to Caravan", function()
		if not workspace.Characters:FindFirstChild("HorseAndCaravan") then
			voidwareInternal.Functions.Alert("Caravan not spawned on the map :c")

			return
		end

		LocalPlayer.Character:PivotTo(workspace.Characters.HorseAndCaravan:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
	end)
	Teleport:AddButton("Teleport to Fairy", function()
		if workspace.Map.Landmarks:FindFirstChild("Fairy House") then
			LocalPlayer.Character:PivotTo(workspace.Map.Landmarks["Fairy House"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Fairy house not spawned on the map :c")
	end)
	Teleport:AddButton("Teleport to Anvil", function()
		local ToolWorkshop_MeteorShower = workspace.Map.Landmarks:FindFirstChild("ToolWorkshop_MeteorShower") or workspace.Map.Landmarks:FindFirstChild("ToolWorkshop")

		if not ToolWorkshop_MeteorShower then
			voidwareInternal.Functions.Alert("Anvil not spawned on the map :c")

			return
		end

		LocalPlayer.Character:PivotTo(ToolWorkshop_MeteorShower:GetPrimaryPartCFrame() + Vector3.new(0, 50, 0))
	end)
end

do
	local t188 = { {
		metaName = "PlayerESP",
		text = "Player",
		default = false,
		color = {
			metaName = "PlayerEspColor",
			default = Color3.fromRGB(255, 255, 255)
		},
		func = function()
			for _, player_ in pairs(Players2:GetPlayers()) do
				if player_ ~= v103 then
					voidwareInternal.Functions.PlayerESP(player_)
				end
			end
		end
	} }
	local v2303 = t8.Visuals:AddLeftGroupbox("Main ESP", "eye")

	for _, v in pairs(t188) do
		v2303:AddToggle(v.metaName, {
			Text = v.text,
			Default = v.default
		}):AddColorPicker(v.color.metaName, {
			Default = v.color.default
		})
		Toggles[v.metaName]:OnChanged(function(p567)
			if not p567 then
				for _, v3 in pairs(voidwareInternal.ESPTable[v.text]) do
					v3.Destroy()
				end
			elseif v.func then
				v.func(p567)
			end
		end)

		if v.descendantcheck then
			lib:GiveSignal(workspace.DescendantAdded:Connect(function(descendant)
				if not Toggles[v.metaName].Value then
					return
				end

				v.descendantcheck(descendant)
			end))
		end
	end
end

do
	local t189 = {
		{
			metaName = "FishingESP",
			text = "Fishing",
			default = false,
			dropdownName = "FishingESPItems",
			values = {
				"Old Rod",
				"Fishing Hut",
				"Water Hole",
				"Water Hole Big",
				"Water Hole1"
			},
			color = {
				metaName = "FishingEspColor",
				default = Color3.fromRGB(245, 155, 66)
			},
			func = function()
				local Value2 = Options.FishingESPItems.Value

				for _, landmark in pairs(voidwareInternal.Landmarks) do
					if table.find(Value2, landmark.Name) then
						voidwareInternal.Functions.ItemESP(landmark, "Fishing")
					end
				end

				if table.find(Value2, "Old Rod") then
					for _, item in pairs(voidwareInternal.Items) do
						if table.find(Value2, item.Name) then
							voidwareInternal.Functions.ItemESP(item, "Fishing")
						end
					end
				end
			end,
			descendantcheck = function(p568)
				if p568:IsA("Model") and table.find(Options.FishingESPItems.Value, p568.Name) then
					voidwareInternal.Functions.ItemESP(p568, "Fishing")
				end
			end
		},
		{
			metaName = "ChildrenESP",
			text = "Children",
			default = false,
			dropdownName = "ChildrenESPItems",
			values = {
				"Lost Child",
				"Lost Child2",
				"Lost Child3",
				"Lost Child4"
			},
			color = {
				metaName = "ChildrenEspColor",
				default = Color3.fromRGB(255, 215, 0)
			},
			func = function()
				local Value2 = Options.ChildrenESPItems.Value

				for _, child in pairs(voidwareInternal.Children) do
					if table.find(Value2, child.Name) then
						voidwareInternal.Functions.ItemESP(child, "Children")
					end
				end
			end
		},
		{
			metaName = "GearsESP",
			text = "Gears",
			default = false,
			dropdownName = "GearsESPItems",
			values = t14,
			color = {
				metaName = "GearsEspColor",
				default = Color3.fromRGB(0, 255, 0)
			},
			func = function()
				local Value2 = Options.GearsESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Gears")
					end
				end
			end,
			descendantcheck = function(p569)
				if p569:IsA("Model") and table.find(Options.GearsESPItems.Value, p569.Name) then
					voidwareInternal.Functions.ItemESP(p569, "Gears")
				end
			end
		},
		{
			metaName = "FuelESP",
			text = "Fuel",
			default = false,
			dropdownName = "FuelESPItems",
			values = t15,
			color = {
				metaName = "FuelEspColor",
				default = Color3.fromRGB(255, 165, 0)
			},
			func = function()
				local Value2 = Options.FuelESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Fuel")
					end
				end
			end,
			descendantcheck = function(p570)
				if p570:IsA("Model") and table.find(Options.FuelESPItems.Value, p570.Name) then
					voidwareInternal.Functions.ItemESP(p570, "Fuel")
				end
			end
		},
		{
			metaName = "FoodHealingESP",
			text = "Food & Healing",
			default = false,
			dropdownName = "FoodHealingESPItems",
			values = t16,
			color = {
				metaName = "FoodHealingEspColor",
				default = Color3.fromRGB(255, 255, 0)
			},
			func = function()
				local Value2 = Options.FoodHealingESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Food & Healing")
					end
				end
			end,
			descendantcheck = function(p571)
				if p571:IsA("Model") and table.find(Options.FoodHealingESPItems.Value, p571.Name) then
					voidwareInternal.Functions.ItemESP(p571, "Food & Healing")
				end
			end
		},
		{
			metaName = "GunsArmorESP",
			text = "Guns & Armor",
			default = false,
			dropdownName = "GunsArmorESPItems",
			values = t17,
			color = {
				metaName = "GunsArmorEspColor",
				default = Color3.fromRGB(0, 255, 255)
			},
			func = function()
				local Value2 = Options.GunsArmorESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Guns & Armor")
					end
				end
			end,
			descendantcheck = function(p572)
				if p572:IsA("Model") and table.find(Options.GunsArmorESPItems.Value, p572.Name) then
					voidwareInternal.Functions.ItemESP(p572, "Guns & Armor")
				end
			end
		},
		{
			metaName = "OthersESP",
			text = "Others",
			default = false,
			dropdownName = "OthersESPItems",
			values = t18,
			color = {
				metaName = "OthersEspColor",
				default = Color3.fromRGB(128, 0, 128)
			},
			func = function()
				local Value2 = Options.OthersESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Others")
					end
				end
			end,
			descendantcheck = function(p573)
				if p573:IsA("Model") and table.find(Options.OthersESPItems.Value, p573.Name) then
					voidwareInternal.Functions.ItemESP(p573, "Others")
				end
			end
		},
		{
			metaName = "CharactersESP",
			text = "Characters",
			default = false,
			dropdownName = "CharactersESPItems",
			values = t19,
			color = {
				metaName = "CharactersEspColor",
				default = Color3.fromRGB(255, 0, 0)
			},
			func = function()
				local Value2 = Options.CharactersESPItems.Value

				for _, child in pairs(workspace.Characters:GetChildren()) do
					if table.find(Value2, child.Name) then
						voidwareInternal.Functions.CharacterESP(child)
					end
				end
			end,
			descendantcheck = function(p574)
				if p574:IsA("Model") and table.find(Options.CharactersESPItems.Value, p574.Name) then
					voidwareInternal.Functions.CharacterESP(p574)
				end
			end
		}
	}

	voidwareInternal.Functions.ItemESP = function(p575, p576)
		if p575 and p575:IsA("Model") and p575.PrimaryPart then
			return (voidwareInternal.Functions.ESP({
				Type = p576,
				Object = p575,
				Text = p575.Name,
				TextParent = p575.PrimaryPart,
				Color = Options[p576:gsub(" & ", "") .. "EspColor"].Value,
				Offset = Vector3.new(0, 2, 0)
			}))
		end
	end
	voidwareInternal.Functions.CharacterESP = function(p577)
		if not p577 or not p577:IsA("Model") or not p577.PrimaryPart then
			return
		end

		local v2335 = voidwareInternal.Functions.ESP({
			Type = "Characters",
			Object = p577,
			Text = p577.Name,
			TextParent = p577.PrimaryPart,
			Color = Options.CharactersEspColor.Value,
			Offset = Vector3.new(0, 3, 0),
			IsEntity = true
		})
		local Humanoid = p577:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			v2335.GiveSignal(Humanoid.HealthChanged:Connect(function(health)
				if health > 0 then
					v2335.Text = string.format("%s [%s]", p577.Name, health)
				else
					v2335.Destroy()
				end
			end))
		end

		return v2335
	end

	local esp = t8.Visuals:AddLeftGroupbox("ESP", "search")

	for _, v in pairs(t189) do
		if changedFrom == "Wind" then
			esp:Section({
				Title = v.text .. " ESP",
				TextXAlignment = "Left",
				TextSize = 17
			})
		end

		esp:AddToggle(v.metaName, {
			Text = v.text,
			Default = v.default
		}):AddColorPicker(v.color.metaName, {
			Default = v.color.default
		})
		esp:AddDropdown(v.dropdownName, {
			Text = v.text .. " Items",
			Values = v.values,
			Multi = true,
			Default = v.values
		})
		Toggles[v.metaName]:OnChanged(function(p578)
			if not p578 then
				voidwareInternal.ESPTable[v.text] = voidwareInternal.ESPTable[v.text] or {}

				for _, v3 in pairs(voidwareInternal.ESPTable[v.text]) do
					v3.Destroy()
				end
			elseif v.func then
				v.func()
			end
		end)
		Options[v.color.metaName]:OnChanged(function(p579)
			voidwareInternal.ESPTable[v.text] = voidwareInternal.ESPTable[v.text] or {}

			for _, v3 in pairs(voidwareInternal.ESPTable[v.text]) do
				v3.SetColor(p579)
			end
		end)
		Options[v.dropdownName]:OnChanged(function()
			if not Toggles[v.metaName].Value then
				return
			end

			voidwareInternal.ESPTable[v.text] = voidwareInternal.ESPTable[v.text] or {}

			for _, v3 in pairs(voidwareInternal.ESPTable[v.text]) do
				v3.Destroy()
			end

			if v.func then
				v.func()
			end
		end)

		if v.descendantcheck then
			lib:GiveSignal(workspace.DescendantAdded:Connect(function(descendant)
				pcall(function()
					if not Toggles[v.metaName].Value then
						return
					end

					v.descendantcheck(descendant)
				end)
			end))
		end
	end
end

local v2346 = t8.Visuals:AddRightGroupbox("ESP Settings", "sliders")

v2346:AddToggle("ESPHighlight", {
	Text = "Enable Highlight",
	Default = true
})
v2346:AddToggle("ESPDistance", {
	Text = "Show Distance",
	Default = true
})
v2346:AddSlider("ESPFillTransparency", {
	Text = "Fill Transparency",
	Default = 0.75,
	Min = 0,
	Max = 1,
	Rounding = 0.1
})
v2346:AddSlider("ESPOutlineTransparency", {
	Text = "Outline Transparency",
	Default = 0,
	Min = 0,
	Max = 1,
	Rounding = 1
})
v2346:AddSlider("ESPTextSize", {
	Text = "Text Size",
	Default = 22,
	Min = 16,
	Max = 26,
	Rounding = 1
})

local Self = t8.Visuals:AddRightGroupbox("Self", "user")

Self:AddToggle("FOVToggle", {
	Text = "FOV",
	Default = false
})
Self:AddSlider("FOVSlider", {
	Text = "FOV",
	Default = 60,
	Min = 10,
	Max = 120,
	Rounding = 1
})

local fireproximityprompt_

do
	fireproximityprompt_ = fireproximityprompt or function(p580)
		p580.HoldDuration = 0
		p580:InputHoldBegin()
	end
end

do
	SelectWindIcon = function(p581, p582)
		if changedFrom == "Wind" then
			if p581 == "Red Light / Green Light" then
				return "traffic-cone"
			end

			if p581 == "Tug Of War" then
				return "award"
			end

			if p581 == "Glass Bridge" then
				return "glass-water"
			end

			if p581 == "Jump Rope" then
				return "award"
			end

			if p581 == "Interaction" then
				return "activity"
			end
		end

		return p582
	end
end

t8.Misc:AddLeftGroupbox("Misc", "wrench"):AddButton("Reset Camera \n [Might Break your camera!]", voidwareInternal.Functions.FixCamera)
lib:GiveSignal(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	if workspace.CurrentCamera then
		CurrentCamera = workspace.CurrentCamera
	end
end))
Toggles.FOVToggle:OnChanged(function(p583)
	if p583 then
		voidwareInternal.Temp.OldFOV = CurrentCamera and CurrentCamera.FieldOfView or 60
		task.spawn(function()
			while true do
				local AutoRun = LocalPlayer:FindFirstChild("AutoRun")

				if AutoRun and AutoRun.Value then
					break
				else
					if CurrentCamera then
						CurrentCamera.FieldOfView = Options.FOVSlider.Value
					end

					task.wait()

					if not Toggles.FOVToggle.Value or lib.Unloaded then
						return
					end
				end
			end
		end)
	end
end)

do
	local Player = t8.Main:AddRightGroupbox("Player", "user")

	Player:AddSlider("SpeedSlider", {
		Text = "Walk Speed",
		Default = 30,
		Min = 0,
		Max = 100,
		Rounding = 1
	})
	Player:AddToggle("SpeedToggle", {
		Text = "Speed",
		Default = false
	}):AddKeyPicker("SpeedKey", {
		Mode = "Toggle",
		Default = "C",
		Text = "Speed",
		SyncToggleState = true
	})
	Player:AddToggle("CFlyToggle", {
		Text = "Fly",
		Default = false
	}):AddKeyPicker("FlyToggle", {
		Mode = "Toggle",
		Default = "F",
		Text = "Fly",
		SyncToggleState = true
	})
	Player:AddSlider("FlySpeedSlider", {
		Text = "Fly Speed",
		Default = 10,
		Min = 1,
		Max = 100,
		Rounding = 1
	})

	local t190 = {
		Disconnect = function()
		end
	}

	Toggles.CFlyToggle:OnChanged(function(p584)
		if p584 then
			local v2352 = LocalPlayer

			v2352.Character:FindFirstChildOfClass("Humanoid").PlatformStand = true

			local Head = v2352.Character:WaitForChild("Head")

			Head.Anchored = true

			if t190 then
				t190:Disconnect()
			end

			t190 = RunService2.Heartbeat:Connect(function(dt)
				local v2354 = v2352.Character:FindFirstChildOfClass("Humanoid").MoveDirection * (tonumber(Options.FlySpeedSlider.Value) * dt)
				local CFrame_ = Head.CFrame
				local CFrame_2 = workspace.CurrentCamera.CFrame
				local Position = CFrame_:ToObjectSpace(CFrame_2).Position
				local v2358 = CFrame_2 * CFrame.new(-Position.X, -Position.Y, -Position.Z + 1)
				local Position2 = v2358.Position
				local Position3 = CFrame_.Position
				local v2361 = CFrame.new(Position2, Vector3.new(Position3.X, Position2.Y, Position3.Z)):VectorToObjectSpace(v2354)

				Head.CFrame = CFrame.new(Position3) * (v2358 - Position2) * CFrame.new(v2361)
			end)
		elseif t190 then
			pcall(function()
				t190:Disconnect()
			end)

			local v2362 = LocalPlayer

			v2362.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
			v2362.Character:WaitForChild("Head").Anchored = false
		end
	end)
	Player:AddSlider("TPSpeedSlider", {
		Text = "TP Walk Speed",
		Default = 5,
		Min = 1,
		Max = 30,
		Rounding = 1
	})
	Player:AddToggle("TPSpeedToggle", {
		Text = "TP Walk",
		Default = false
	}):AddKeyPicker("SpeedKey", {
		Mode = "Toggle",
		Default = "C",
		Text = "TP Walk",
		SyncToggleState = true
	})

	local Heartbeat = obj.RunService.Heartbeat

	Toggles.TPSpeedToggle:OnChanged(function(p585)
		if p585 then
			if Toggles.SpeedToggle and Toggles.SpeedToggle.Value then
				Toggles.SpeedToggle:SetValue(false)
			end

			voidwareInternal.Functions.Alert("TP Walk Enabled", 3)
			task.spawn(function()
				local Character = LocalPlayer.Character
				local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

				Heartbeat:Wait()

				while Toggles.TPSpeedToggle.Value and LocalPlayer.Character do
					if LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
						pcall(function()
							local result = Heartbeat:Wait()

							if Humanoid.MoveDirection.Magnitude > 0 then
								if Options.TPSpeedSlider and Options.TPSpeedSlider.Value then
									Character:TranslateBy(Humanoid.MoveDirection * tonumber(Options.SpeedSlider.Value) * result * 10)
								else
									Character:TranslateBy(Humanoid.MoveDirection * result * 10)
								end
							end
						end)

						continue
					end

					break
				end
			end)
		else
			voidwareInternal.Functions.Alert("TP Walk Disabled", 3)
		end
	end)
	Player:AddToggle("Noclip", {
		Text = "Noclip",
		Default = false
	}):AddKeyPicker("NoclipKey", {
		Mode = "Toggle",
		Default = "N",
		Text = "Noclip",
		SyncToggleState = true
	})
	Player:AddToggle("InfiniteJump", {
		Text = "Infinite Jump",
		Default = false
	})
end

do
	local v2367 = t8.Other:AddRightGroupbox("Useful Stuff", "star")

	v2367:AddToggle("FullbrightToggle", {
		Text = "Fullbright",
		Default = false
	}):OnChanged(function(p586)
		voidwareInternal.Temp.FullbrightSettings = voidwareInternal.Temp.FullbrightSettings or {}
		voidwareInternal.Temp.FullbrightConn = voidwareInternal.Temp.FullbrightConn or nil

		if p586 then
			local FullbrightSettings = voidwareInternal.Temp.FullbrightSettings

			FullbrightSettings.Brightness = Lighting.Brightness
			FullbrightSettings.ClockTime = Lighting.ClockTime
			FullbrightSettings.FogEnd = Lighting.FogEnd
			FullbrightSettings.GlobalShadows = Lighting.GlobalShadows
			FullbrightSettings.OutdoorAmbient = Lighting.OutdoorAmbient
			FullbrightSettings.Ambient = Lighting.Ambient
			Lighting.Brightness = 2
			Lighting.ClockTime = 14
			Lighting.FogEnd = 100000
			Lighting.GlobalShadows = false
			Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
			Lighting.Ambient = Color3.fromRGB(255, 255, 255)

			if voidwareInternal.Temp.FullbrightConn then
				voidwareInternal.Temp.FullbrightConn:Disconnect()
			end

			voidwareInternal.Temp.FullbrightConn = Lighting.Changed:Connect(function()
				if not Toggles.FullbrightToggle.Value then
					return
				end

				Lighting.Brightness = 2
				Lighting.ClockTime = 14
				Lighting.FogEnd = 100000
				Lighting.GlobalShadows = false
				Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
				Lighting.Ambient = Color3.fromRGB(255, 255, 255)
			end)
		else
			local FullbrightSettings = voidwareInternal.Temp.FullbrightSettings or {}

			for k, FullbrightSetting in pairs(FullbrightSettings) do
				Lighting[k] = FullbrightSetting
			end

			if voidwareInternal.Temp.FullbrightConn then
				voidwareInternal.Temp.FullbrightConn:Disconnect()
				voidwareInternal.Temp.FullbrightConn = nil
			end
		end
	end)
	v2367:AddButton("Remove Fog", function()
		workspace.Map.Boundaries.Fog:Destroy()
	end)
	v2367:AddButton("Remove Sky", function()
		game:GetService("Lighting").Sky:Destroy()
	end)
end

do
	local Ambient = t8.Visuals:AddRightGroupbox("Ambient")
	local t191 = {
		Brightness = obj.Lighting.Brightness,
		ColorShift_Top = obj.Lighting.ColorShift_Top,
		ColorShift_Bottom = obj.Lighting.ColorShift_Bottom,
		OutdoorAmbient = obj.Lighting.OutdoorAmbient,
		ClockTime = obj.Lighting.ClockTime,
		ExposureCompensation = obj.Lighting.ExposureCompensation,
		ShadowSoftness = obj.Lighting.ShadowSoftness,
		Ambient = obj.Lighting.Ambient,
		FogColor = obj.Lighting.FogColor,
		FogEnd = obj.Lighting.FogEnd,
		FogStart = obj.Lighting.FogStart,
		GlobalShadows = obj.Lighting.GlobalShadows,
		EnvironmentDiffuseScale = obj.Lighting.EnvironmentDiffuseScale,
		EnvironmentSpecularScale = obj.Lighting.EnvironmentSpecularScale,
		GeographicLatitude = obj.Lighting.GeographicLatitude
	}
	local BlurEffect
	local ColorCorrectionEffect
	local Sky
	local t192 = {}
	local t193 = {
		"Purple",
		"Galaxy",
		"BetterNight",
		"BetterNight2",
		"MagentaOrange",
		"Purple2",
		"Galaxy2",
		"Pink",
		"Purple3",
		"DarkishPink",
		"Space",
		"Galaxy3",
		"NetherWorld",
		"Nebula",
		"PurpleNight",
		"Aesthetic",
		"Aesthetic2",
		"Pastel",
		"PurpleClouds",
		"BetterSky",
		"BetterNight3",
		"Orange",
		"DarkMountains",
		"FlamingSunset",
		"NewYork",
		"Aesthetic3",
		"FakeClouds",
		"LunarNight",
		"PitchDark"
	}
	local u2379 = t193[1]
	local t194 = {}
	local u2381 = false

	revertLighting = function()
		for k, v in pairs(t191) do
			pcall(function()
				obj.Lighting[k] = v
			end)
		end
	end
	destroyObjects = function(p587)
		for _, v in ipairs(p587) do
			pcall(function()
				if v and v.Destroy then
					v:Destroy()
				end
			end)
		end

		table.clear(p587)
	end

	local handlers2 = {
		Purple = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://8539982183"
				themesky.SkyboxDn = "rbxassetid://8539981943"
				themesky.SkyboxFt = "rbxassetid://8539981721"
				themesky.SkyboxLf = "rbxassetid://8539981424"
				themesky.SkyboxRt = "rbxassetid://8539980766"
				themesky.SkyboxUp = "rbxassetid://8539981085"
				obj.Lighting.Ambient = Color3.fromRGB(170, 0, 255)
				themesky.MoonAngularSize = 0
				themesky.SunAngularSize = 0
				themesky.StarCount = 3000
			end
		end,
		Galaxy = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://159454299"
				themesky.SkyboxDn = "rbxassetid://159454296"
				themesky.SkyboxFt = "rbxassetid://159454293"
				themesky.SkyboxLf = "rbxassetid://159454293"
				themesky.SkyboxRt = "rbxassetid://159454293"
				themesky.SkyboxUp = "rbxassetid://159454288"
				obj.Lighting.FogEnd = 200
				obj.Lighting.FogStart = 0
				themesky.SunAngularSize = 0
				obj.Lighting.OutdoorAmbient = Color3.fromRGB(172, 18, 255)
			end
		end,
		BetterNight = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://155629671"
				themesky.SkyboxDn = "rbxassetid://12064152"
				themesky.SkyboxFt = "rbxassetid://155629677"
				themesky.SkyboxLf = "rbxassetid://155629662"
				themesky.SkyboxRt = "rbxassetid://155629666"
				themesky.SkyboxUp = "rbxassetid://155629686"
				obj.Lighting.FogColor = Color3.new(0, 20, 64)
				themesky.SunAngularSize = 0
			end
		end,
		BetterNight2 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://248431616"
				themesky.SkyboxDn = "rbxassetid://248431677"
				themesky.SkyboxFt = "rbxassetid://248431598"
				themesky.SkyboxLf = "rbxassetid://248431686"
				themesky.SkyboxRt = "rbxassetid://248431611"
				themesky.SkyboxUp = "rbxassetid://248431605"
				themesky.StarCount = 3000
			end
		end,
		MagentaOrange = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://566616113"
				themesky.SkyboxDn = "rbxassetid://566616232"
				themesky.SkyboxFt = "rbxassetid://566616141"
				themesky.SkyboxLf = "rbxassetid://566616044"
				themesky.SkyboxRt = "rbxassetid://566616082"
				themesky.SkyboxUp = "rbxassetid://566616187"
				themesky.StarCount = 3000
			end
		end,
		Purple2 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://8107841671"
				themesky.SkyboxDn = "rbxassetid://6444884785"
				themesky.SkyboxFt = "rbxassetid://8107841671"
				themesky.SkyboxLf = "rbxassetid://8107841671"
				themesky.SkyboxRt = "rbxassetid://8107841671"
				themesky.SkyboxUp = "rbxassetid://8107849791"
				themesky.SunTextureId = "rbxassetid://6196665106"
				themesky.MoonTextureId = "rbxassetid://6444320592"
				themesky.MoonAngularSize = 0
			end
		end,
		Galaxy2 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://14164368678"
				themesky.SkyboxDn = "rbxassetid://14164386126"
				themesky.SkyboxFt = "rbxassetid://14164389230"
				themesky.SkyboxLf = "rbxassetid://14164398493"
				themesky.SkyboxRt = "rbxassetid://14164402782"
				themesky.SkyboxUp = "rbxassetid://14164405298"
				themesky.SunTextureId = "rbxassetid://8281961896"
				themesky.MoonTextureId = "rbxassetid://6444320592"
				themesky.SunAngularSize = 0
				themesky.MoonAngularSize = 0
				obj.Lighting.OutdoorAmbient = Color3.fromRGB(172, 18, 255)
			end
		end,
		Pink = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://271042516"
				themesky.SkyboxDn = "rbxassetid://271077243"
				themesky.SkyboxFt = "rbxassetid://271042556"
				themesky.SkyboxLf = "rbxassetid://271042310"
				themesky.SkyboxRt = "rbxassetid://271042467"
				themesky.SkyboxUp = "rbxassetid://271077958"
			end
		end,
		Purple3 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://433274085"
				themesky.SkyboxDn = "rbxassetid://433274194"
				themesky.SkyboxFt = "rbxassetid://433274131"
				themesky.SkyboxLf = "rbxassetid://433274370"
				themesky.SkyboxRt = "rbxassetid://433274429"
				themesky.SkyboxUp = "rbxassetid://433274285"
				obj.Lighting.FogColor = Color3.new(170, 0, 255)
				obj.Lighting.FogEnd = 200
				obj.Lighting.FogStart = 0
			end
		end,
		DarkishPink = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://570555736"
				themesky.SkyboxDn = "rbxassetid://570555964"
				themesky.SkyboxFt = "rbxassetid://570555800"
				themesky.SkyboxLf = "rbxassetid://570555840"
				themesky.SkyboxRt = "rbxassetid://570555882"
				themesky.SkyboxUp = "rbxassetid://570555929"
			end
		end,
		Space = function()
			themesky.MoonAngularSize = 0
			themesky.SunAngularSize = 0
			themesky.SkyboxBk = "rbxassetid://166509999"
			themesky.SkyboxDn = "rbxassetid://166510057"
			themesky.SkyboxFt = "rbxassetid://166510116"
			themesky.SkyboxLf = "rbxassetid://166510092"
			themesky.SkyboxRt = "rbxassetid://166510131"
			themesky.SkyboxUp = "rbxassetid://166510114"
		end,
		Galaxy3 = function()
			themesky.MoonAngularSize = 0
			themesky.SunAngularSize = 0
			themesky.SkyboxBk = "rbxassetid://14543264135"
			themesky.SkyboxDn = "rbxassetid://14543358958"
			themesky.SkyboxFt = "rbxassetid://14543257810"
			themesky.SkyboxLf = "rbxassetid://14543275895"
			themesky.SkyboxRt = "rbxassetid://14543280890"
			themesky.SkyboxUp = "rbxassetid://14543371676"
		end,
		NetherWorld = function()
			themesky.MoonAngularSize = 0
			themesky.SunAngularSize = 0
			themesky.SkyboxBk = "rbxassetid://14365019002"
			themesky.SkyboxDn = "rbxassetid://14365023350"
			themesky.SkyboxFt = "rbxassetid://14365018399"
			themesky.SkyboxLf = "rbxassetid://14365018705"
			themesky.SkyboxRt = "rbxassetid://14365018143"
			themesky.SkyboxUp = "rbxassetid://14365019327"
		end,
		Nebula = function()
			themesky.MoonAngularSize = 0
			themesky.SunAngularSize = 0
			themesky.SkyboxBk = "rbxassetid://5260808177"
			themesky.SkyboxDn = "rbxassetid://5260653793"
			themesky.SkyboxFt = "rbxassetid://5260817288"
			themesky.SkyboxLf = "rbxassetid://5260800833"
			themesky.SkyboxRt = "rbxassetid://5260811073"
			themesky.SkyboxUp = "rbxassetid://5260824661"
			obj.Lighting.Ambient = Color3.fromRGB(170, 0, 255)
		end,
		PurpleNight = function()
			if themesky then
				themesky.MoonAngularSize = 0
				themesky.SunAngularSize = 0
				themesky.SkyboxBk = "rbxassetid://5260808177"
				themesky.SkyboxDn = "rbxassetid://5260653793"
				themesky.SkyboxFt = "rbxassetid://5260817288"
				themesky.SkyboxLf = "rbxassetid://5260800833"
				themesky.SkyboxRt = "rbxassetid://5260800833"
				themesky.SkyboxUp = "rbxassetid://5084576400"
				obj.Lighting.Ambient = Color3.fromRGB(170, 0, 255)
			end
		end,
		Aesthetic = function()
			if themesky then
				themesky.MoonAngularSize = 0
				themesky.SunAngularSize = 0
				themesky.SkyboxBk = "rbxassetid://1417494030"
				themesky.SkyboxDn = "rbxassetid://1417494146"
				themesky.SkyboxFt = "rbxassetid://1417494253"
				themesky.SkyboxLf = "rbxassetid://1417494402"
				themesky.SkyboxRt = "rbxassetid://1417494499"
				themesky.SkyboxUp = "rbxassetid://1417494643"
			end
		end,
		Aesthetic2 = function()
			if themesky then
				themesky.MoonAngularSize = 0
				themesky.SunAngularSize = 0
				themesky.SkyboxBk = "rbxassetid://600830446"
				themesky.SkyboxDn = "rbxassetid://600831635"
				themesky.SkyboxFt = "rbxassetid://600832720"
				themesky.SkyboxLf = "rbxassetid://600886090"
				themesky.SkyboxRt = "rbxassetid://600833862"
				themesky.SkyboxUp = "rbxassetid://600835177"
			end
		end,
		Pastel = function()
			if themesky then
				themesky.SunAngularSize = 0
				themesky.MoonAngularSize = 0
				themesky.SkyboxBk = "rbxassetid://2128458653"
				themesky.SkyboxDn = "rbxassetid://2128462480"
				themesky.SkyboxFt = "rbxassetid://2128458653"
				themesky.SkyboxLf = "rbxassetid://2128462027"
				themesky.SkyboxRt = "rbxassetid://2128462027"
				themesky.SkyboxUp = "rbxassetid://2128462236"
			end
		end,
		PurpleClouds = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://570557514"
				themesky.SkyboxDn = "rbxassetid://570557775"
				themesky.SkyboxFt = "rbxassetid://570557559"
				themesky.SkyboxLf = "rbxassetid://570557620"
				themesky.SkyboxRt = "rbxassetid://570557672"
				themesky.SkyboxUp = "rbxassetid://570557727"
				obj.Lighting.Ambient = Color3.fromRGB(172, 18, 255)
			end
		end,
		BetterSky = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://591058823"
				themesky.SkyboxDn = "rbxassetid://591059876"
				themesky.SkyboxFt = "rbxassetid://591058104"
				themesky.SkyboxLf = "rbxassetid://591057861"
				themesky.SkyboxRt = "rbxassetid://591057625"
				themesky.SkyboxUp = "rbxassetid://591059642"
			end
		end,
		BetterNight3 = function()
			if themesky then
				themesky.MoonTextureId = "rbxassetid://1075087760"
				themesky.SkyboxBk = "rbxassetid://2670643994"
				themesky.SkyboxDn = "rbxassetid://2670643365"
				themesky.SkyboxFt = "rbxassetid://2670643214"
				themesky.SkyboxLf = "rbxassetid://2670643070"
				themesky.SkyboxRt = "rbxassetid://2670644173"
				themesky.SkyboxUp = "rbxassetid://2670644331"
				themesky.MoonAngularSize = 1.5
				themesky.StarCount = 500
				pcall(function()
					local ColorCorrection = Instance.new("ColorCorrection")

					table.insert(themeobjects, ColorCorrection)
					ColorCorrection.Enabled = true
					ColorCorrection.TintColor = Color3.fromRGB(189, 179, 178)
					ColorCorrection.Parent = game.Workspace

					local BlurEffect2 = Instance.new("BlurEffect")

					table.insert(themeobjects, BlurEffect2)
					BlurEffect2.Enabled = true
					BlurEffect2.Size = 9
					BlurEffect2.Parent = game.Workspace

					local BloomEffect = Instance.new("BloomEffect")

					table.insert(themeobjects, BloomEffect)
					BloomEffect.Enabled = true
					BloomEffect.Intensity = 100
					BloomEffect.Size = 56
					BloomEffect.Threshold = 5
					BloomEffect.Parent = game.Workspace
				end)
			end
		end,
		Orange = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://150939022"
				themesky.SkyboxDn = "rbxassetid://150939038"
				themesky.SkyboxFt = "rbxassetid://150939047"
				themesky.SkyboxLf = "rbxassetid://150939056"
				themesky.SkyboxRt = "rbxassetid://150939063"
				themesky.SkyboxUp = "rbxassetid://150939082"
			end
		end,
		DarkMountains = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://5098814730"
				themesky.SkyboxDn = "rbxassetid://5098815227"
				themesky.SkyboxFt = "rbxassetid://5098815653"
				themesky.SkyboxLf = "rbxassetid://5098816155"
				themesky.SkyboxRt = "rbxassetid://5098820352"
				themesky.SkyboxUp = "rbxassetid://5098819127"
			end
		end,
		FlamingSunset = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://415688378"
				themesky.SkyboxDn = "rbxassetid://415688193"
				themesky.SkyboxFt = "rbxassetid://415688242"
				themesky.SkyboxLf = "rbxassetid://415688310"
				themesky.SkyboxRt = "rbxassetid://415688274"
				themesky.SkyboxUp = "rbxassetid://415688354"
			end
		end,
		NewYork = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://11333973069"
				themesky.SkyboxDn = "rbxassetid://11333969768"
				themesky.SkyboxFt = "rbxassetid://11333964303"
				themesky.SkyboxLf = "rbxassetid://11333971332"
				themesky.SkyboxRt = "rbxassetid://11333982864"
				themesky.SkyboxUp = "rbxassetid://11333967970"
				themesky.SunAngularSize = 0
			end
		end,
		Aesthetic3 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://151165214"
				themesky.SkyboxDn = "rbxassetid://151165197"
				themesky.SkyboxFt = "rbxassetid://151165224"
				themesky.SkyboxLf = "rbxassetid://151165191"
				themesky.SkyboxRt = "rbxassetid://151165206"
				themesky.SkyboxUp = "rbxassetid://151165227"
			end
		end,
		FakeClouds = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://8496892810"
				themesky.SkyboxDn = "rbxassetid://8496896250"
				themesky.SkyboxFt = "rbxassetid://8496892810"
				themesky.SkyboxLf = "rbxassetid://8496892810"
				themesky.SkyboxRt = "rbxassetid://8496892810"
				themesky.SkyboxUp = "rbxassetid://8496897504"
				themesky.SunAngularSize = 0
			end
		end,
		LunarNight = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://187713366"
				themesky.SkyboxDn = "rbxassetid://187712428"
				themesky.SkyboxFt = "rbxassetid://187712836"
				themesky.SkyboxLf = "rbxassetid://187713755"
				themesky.SkyboxRt = "rbxassetid://187714525"
				themesky.SkyboxUp = "rbxassetid://187712111"
				themesky.SunAngularSize = 0
				themesky.StarCount = 0
			end
		end,
		PitchDark = function()
			themesky.StarCount = 0
			obj.Lighting.TimeOfDay = "00:00:00"
		end
	}

	applyLightingTheme = function(p588)
		if Sky then
			pcall(function()
				Sky:Destroy()
			end)
		end

		destroyObjects(t192)
		Sky = Instance.new("Sky")
		Sky.Parent = obj.Lighting

		if handlers2[p588] then
			handlers2[p588]()
		end
	end
	applyAestheticLighting = function()
		local Lighting2 = obj.Lighting
		local BloomEffect = Instance.new("BloomEffect")
		local BlurEffect2 = Instance.new("BlurEffect")
		local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect")
		local SunRaysEffect = Instance.new("SunRaysEffect")
		local Sky2 = Instance.new("Sky")
		local Atmosphere = Instance.new("Atmosphere")

		table.insert(t194, BloomEffect)
		table.insert(t194, BlurEffect2)
		table.insert(t194, ColorCorrectionEffect2)
		table.insert(t194, SunRaysEffect)
		table.insert(t194, Sky2)
		table.insert(t194, Atmosphere)
		BloomEffect.Parent = Lighting2
		BlurEffect2.Parent = Lighting2
		ColorCorrectionEffect2.Parent = Lighting2
		SunRaysEffect.Parent = Lighting2
		Sky2.Parent = Lighting2
		Atmosphere.Parent = Lighting2
		BloomEffect.Intensity = 1
		BloomEffect.Size = 2
		BloomEffect.Threshold = 2
		BlurEffect2.Size = 0
		ColorCorrectionEffect2.Brightness = 0.1
		ColorCorrectionEffect2.Contrast = 0
		ColorCorrectionEffect2.Saturation = -0.3
		ColorCorrectionEffect2.TintColor = Color3.fromRGB(107, 78, 173)
		SunRaysEffect.Intensity = 0.03
		SunRaysEffect.Spread = 0.727
		Sky2.SkyboxBk = "http://www.roblox.com/asset/?id=8139677359"
		Sky2.SkyboxDn = "http://www.roblox.com/asset/?id=8139677253"
		Sky2.SkyboxFt = "http://www.roblox.com/asset/?id=8139677111"
		Sky2.SkyboxLf = "http://www.roblox.com/asset/?id=8139676988"
		Sky2.SkyboxRt = "http://www.roblox.com/asset/?id=8139676842"
		Sky2.SkyboxUp = "http://www.roblox.com/asset/?id=8139676647"
		Sky2.SunAngularSize = 10
		Lighting2.Ambient = Color3.fromRGB(128, 128, 128)
		Lighting2.Brightness = 2
		Lighting2.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
		Lighting2.ColorShift_Top = Color3.fromRGB(0, 0, 0)
		Lighting2.EnvironmentDiffuseScale = 0.2
		Lighting2.EnvironmentSpecularScale = 0.2
		Lighting2.GlobalShadows = false
		Lighting2.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
		Lighting2.ShadowSoftness = 0.2
		Lighting2.ClockTime = 14
		Lighting2.GeographicLatitude = 45
		Lighting2.ExposureCompensation = 0.5
	end
	Ambient:AddToggle("RichShader", {
		Text = "Rich Shader",
		Default = false
	}):AddColorPicker("ShaderColor", {
		Text = "Shader Color",
		Default = Color3.fromRGB(200, 200, 200)
	})
	Ambient:AddDropdown("LightingThemeType", {
		Text = "Lighting Theme",
		Values = t193,
		Default = u2379
	})
	Ambient:AddToggle("LightingThemeEnabled", {
		Text = "Enable Lighting Theme",
		Default = false
	})
	Ambient:AddToggle("AestheticLightingEnabled", {
		Text = "Aesthetic Lighting",
		Default = false
	})
	Toggles.RichShader:OnChanged(function(p589)
		if p589 then
			if Toggles.LightingThemeEnabled.Value then
				Toggles.LightingThemeEnabled:SetValue(false)
			end

			if Toggles.AestheticLightingEnabled.Value then
				Toggles.AestheticLightingEnabled:SetValue(false)
			end

			task.spawn(function()
				pcall(function()
					BlurEffect = Instance.new("BlurEffect")
					BlurEffect.Parent = obj.Lighting
					BlurEffect.Size = 4
				end)
				pcall(function()
					ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
					ColorCorrectionEffect.Parent = obj.Lighting
					ColorCorrectionEffect.Saturation = -0.2
					ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 224, 219)
				end)
				pcall(function()
					obj.Lighting.ColorShift_Bottom = Options.ShaderColor.Value
					obj.Lighting.ColorShift_Top = Options.ShaderColor.Value
					obj.Lighting.OutdoorAmbient = Options.ShaderColor.Value
					obj.Lighting.ClockTime = 8.7
					obj.Lighting.FogColor = Options.ShaderColor.Value
					obj.Lighting.FogEnd = 1000
					obj.Lighting.FogStart = 0
					obj.Lighting.ExposureCompensation = 0.24
					obj.Lighting.ShadowSoftness = 0
					obj.Lighting.Ambient = Color3.fromRGB(59, 33, 27)
				end)
			end)
		else
			pcall(function()
				if BlurEffect and BlurEffect.Parent then
					BlurEffect:Destroy()
				end
			end)
			pcall(function()
				if ColorCorrectionEffect and ColorCorrectionEffect.Parent then
					ColorCorrectionEffect:Destroy()
				end
			end)
			revertLighting()
		end
	end)
	Options.ShaderColor:OnChanged(function(p590)
		if Toggles.RichShader.Value then
			pcall(function()
				obj.Lighting.ColorShift_Bottom = p590
				obj.Lighting.ColorShift_Top = p590
				obj.Lighting.OutdoorAmbient = p590
				obj.Lighting.FogColor = p590
			end)
		end
	end)
	Toggles.LightingThemeEnabled:OnChanged(function(p591)
		if u2381 then
			return
		end

		if p591 then
			u2381 = true

			if Toggles.RichShader.Value then
				Toggles.RichShader:SetValue(false)
			end

			if Toggles.AestheticLightingEnabled.Value then
				Toggles.AestheticLightingEnabled:SetValue(false)
			end

			u2381 = false
			applyLightingTheme(Options.LightingThemeType.Value)
		else
			u2381 = true

			if Sky then
				pcall(function()
					Sky:Destroy()
				end)
				Sky = nil
			end

			destroyObjects(t192)
			revertLighting()
			u2381 = false
		end
	end)
	Options.LightingThemeType:OnChanged(function(p592)
		u2379 = p592

		if Toggles.LightingThemeEnabled.Value then
			applyLightingTheme(p592)
		end
	end)
	Toggles.AestheticLightingEnabled:OnChanged(function(p593)
		if u2381 then
			return
		end

		if p593 then
			u2381 = true

			if Toggles.RichShader.Value then
				Toggles.RichShader:SetValue(false)
			end

			if Toggles.LightingThemeEnabled.Value then
				Toggles.LightingThemeEnabled:SetValue(false)
			end

			u2381 = false
			applyAestheticLighting()
		else
			u2381 = true
			destroyObjects(t194)
			revertLighting()
			u2381 = false
		end
	end)
end

do
	voidwareInternal.Functions.ToggleNoclip = function(p594)
		if p594 == nil then
			p594 = not Toggles.Noclip.Value
		end

		if p594 ~= Toggles.Noclip.Value then
			Toggles.Noclip:SetValue(p594)
		end
	end
end

Toggles.Noclip:OnChanged(function(p595)
	voidwareInternal.Temp.NoclipParts = voidwareInternal.Temp.NoclipParts or {}

	if p595 then
		voidwareInternal.Functions.Alert("Noclip Enabled", 3)
		NoclipLoop = function()
			if LocalPlayer.Character ~= nil then
				for _, descendant in pairs(LocalPlayer.Character:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.CanCollide == true then
						descendant.CanCollide = false
						voidwareInternal.Temp.NoclipParts[descendant] = true
					end
				end
			end
		end
		task.spawn(function()
			while true do
				RunService2.Heartbeat:Wait()
				NoclipLoop()

				if not Toggles.Noclip.Value then
					break
				elseif lib.Unloaded then
					break
				end
			end
		end)
	else
		voidwareInternal.Functions.Alert("Noclip Disabled", 3)

		if LocalPlayer.Character ~= nil and voidwareInternal.Temp.NoclipParts then
			for k in pairs(voidwareInternal.Temp.NoclipParts) do
				if k and k:IsA("BasePart") then
					k.CanCollide = true
				end
			end

			voidwareInternal.Temp.NoclipParts = {}
		end
	end
end)
Options.SpeedSlider:OnChanged(function()
	if not Toggles.SpeedToggle.Value then
		return
	end

	if not LocalPlayer.Character then
		return
	end

	if LocalPlayer.Character:FindFirstChild("Humanoid") then
		LocalPlayer.Character.Humanoid.WalkSpeed = Options.SpeedSlider.Value

		return
	end
end)
Toggles.SpeedToggle:OnChanged(function(p596)
	if p596 then
		voidwareInternal.Functions.Alert("Speed Enabled", 3)

		if LocalPlayer.Character then
			if LocalPlayer.Character:FindFirstChild("Humanoid") then
				voidwareInternal.Temp.OldSpeed = LocalPlayer.Character.Humanoid.WalkSpeed
				LocalPlayer.Character.Humanoid.WalkSpeed = Options.SpeedSlider.Value
			end
		end

		task.spawn(function()
			while true do
				task.wait(0.5)

				if Toggles.SpeedToggle.Value then
					if not LocalPlayer.Character then
						return
					end

					if not LocalPlayer.Character:FindFirstChild("Humanoid") then
						return
					end

					if p596 then
						LocalPlayer.Character.Humanoid.WalkSpeed = Options.SpeedSlider.Value
					end

					if Toggles.SpeedToggle.Value and not lib.Unloaded then
						continue
					end

					return
				end

				break
			end
		end)
	else
		voidwareInternal.Functions.Alert("Speed Disabled", 3)

		if LocalPlayer.Character then
			if LocalPlayer.Character:FindFirstChild("Humanoid") then
				LocalPlayer.Character.Humanoid.WalkSpeed = 31
				voidwareInternal.Temp.OldSpeed = nil
			end
		end
	end
end)

do
	local t195 = {
		__index = {},
		__newindex = {},
		__namecall = {}
	}
	local t196 = {
		__index = false,
		__newindex = false,
		__namecall = false
	}

	debug_print = function(...)
		if shared.VW_hookmetamethod_debugging then
			print("[VW_hookmetamethod]", ...)
		end
	end
	debug_warn = function(...)
		if shared.VW_hookmetamethod_debugging then
			warn("[VW_hookmetamethod]", ...)
		end
	end
	_install_hook = function(p597, p598, p599)
		t195[p597] = t195[p597] or {}
		t195[p597][p598] = t195[p597][p598] or {}
		debug_print("Installed hook (" .. tostring(p597) .. "): " .. tostring(p598))
		t195[p597][p598] = hookmetamethod(game, p597, function(R, ...)
			local W = { ... }
			local M, t = pcall(p599, R, unpack(W))

			if M and t ~= voidwareInternal.hookmetamethod.APPROVED_CONSTANT then
				return t
			end

			return t195[p597][p598](R, unpack(W))
		end)
		t196[p597] = true
	end
	_uninstall_hook = function(p600, p601, p602)
		if not t196[p600] then
			return
		end

		debug_print("Uninstalling hook for", p600, p601, p602)
		t195[p600] = t195[p600] or {}

		if t195[p600][p601] then
			hookmetamethod(game, p600, t195[p600][p601])
			t195[p600][p601] = nil
		end

		t196[p600] = false
	end
	_has_any_handlers = function(p603, p604)
		t195[p603] = t195[p603] or {}

		return t195[p603][p604] ~= nil
	end
end

do
	_handler_mt = function(p605)
		return {
			__newindex = function(p606, p607, p608)
				local v2405 = _has_any_handlers(p605, p607)

				debug_warn("[Registry_ID]: " .. tostring(p607) .. " | [Registry_Value]: " .. tostring(p608) .. " | [Action Requested]: " .. tostring(v2405))

				if v2405 then
					_uninstall_hook(p605, p607, p608)
				else
					_install_hook(p605, p607, p608)
				end

				debug_print("[", p605, "] __newindex: object=", p607, "value=", p608)
			end,
			__index = function(p609, p610)
				return rawget(p609, p610)
			end,
			__pairs = function(p611)
				return next, p611, nil
			end
		}
	end
end

voidwareInternal.hookmetamethod = setmetatable({
	__index = setmetatable({}, _handler_mt("__index")),
	__newindex = setmetatable({}, _handler_mt("__newindex")),
	__namecall = setmetatable({}, _handler_mt("__namecall")),
	APPROVED_CONSTANT = "APPROVED_TRUE"
}, {
	__index = function(p612, p613)
		return rawget(p612, p613)
	end,
	__newindex = function(p614, p615, p616)
		rawset(p614, p615, p616)
	end
})
voidwareInternal.Functions.CleanHooks = function()
	debug_print("Cleaning all hooks and handlers")

	for k, v in pairs(voidwareInternal.hookmetamethod) do
		if type(v) == "table" then
			for k2 in pairs(v) do
				v[k2] = nil
			end
		end

		_uninstall_hook(k)
	end
end
t8.Main:AddRightGroupbox("Security", "shield"):AddToggle("AntiAfk", {
	Text = "Anti AFK",
	Default = true
})
Toggles.AntiAfk:OnChanged(function(p617)
	if p617 then
		pcall(function()
			for _, v in pairs(getconnections(LocalPlayer.Idled)) do
				if v.Disable then
					v:Disable()
				elseif v.Disconnect then
					v:Disconnect()
				end
			end
		end)

		local VirtualUser = obj.VirtualUser

		voidwareInternal.Temp.AntiAfkConnection = LocalPlayer.Idled:Connect(function()
			VirtualUser:Button2Down(Vector2.new(0, 0), CurrentCamera.CFrame)
			task.wait(1)
			VirtualUser:Button2Up(Vector2.new(0, 0), CurrentCamera.CFrame)
		end)
	else
		if not voidwareInternal.Temp.AntiAfkConnection then
			return
		end

		pcall(function()
			voidwareInternal.Temp.AntiAfkConnection:Disconnect()
		end)
	end
end)
lib:GiveSignal(LocalPlayer.CharacterAdded:Connect(function(character)
	if not Toggles.SpeedToggle.Value then
		return
	end

	local Humanoid = character:WaitForChild("Humanoid", 10)

	if not Humanoid then
		return
	end

	Humanoid.WalkSpeed = Options.SpeedSlider.Value
end))
setNoclip = function(p618)
	if Toggles.Noclip.Value ~= p618 then
		Toggles.Noclip:SetValue(p618)
	end
end

do
	local Coordinates = t8.Other:AddRightGroupbox("Coordinates", "compass")

	Coordinates:AddToggle("ShowCoordinates", {
		Text = "Show Coordinates",
		Default = false
	}):OnChanged(function(p619)
		if p619 then
			if not voidwareInternal.Temp.CoordinatesGui then
				local ScreenGui = Instance.new("ScreenGui")

				ScreenGui.Name = "CoordinatesGUI_By3rfe"
				ScreenGui.ResetOnSpawn = false
				ScreenGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

				local TextLabel = Instance.new("TextLabel")

				TextLabel.Name = "CoordinatesLabel"
				TextLabel.Size = UDim2.new(0, 250, 0, 30)
				TextLabel.Position = UDim2.new(0, 10, 0, 10)
				TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
				TextLabel.BackgroundTransparency = 0.4
				TextLabel.TextColor3 = Color3.new(1, 1, 1)
				TextLabel.TextSize = 16
				TextLabel.Font = Enum.Font.SourceSans
				TextLabel.TextXAlignment = Enum.TextXAlignment.Center
				TextLabel.Parent = ScreenGui

				local UICorner = Instance.new("UICorner")

				UICorner.CornerRadius = UDim.new(0, 5)
				UICorner.Parent = TextLabel
				voidwareInternal.Temp.CoordinatesGui = ScreenGui
				voidwareInternal.Temp.CoordinatesLabel = TextLabel
			end

			voidwareInternal.Temp.CoordinatesGui.Enabled = true
			voidwareInternal.Temp.CoordinatesConnection = RunService2.RenderStepped:Connect(function()
				local Character = LocalPlayer.Character

				if Character and Character:FindFirstChild("HumanoidRootPart") then
					local HumanoidRootPart = Character.HumanoidRootPart

					voidwareInternal.Temp.CoordinatesLabel.Text = "X: " .. math.floor(HumanoidRootPart.Position.X) .. " | Y: " .. math.floor(HumanoidRootPart.Position.Y) .. " | Z: " .. math.floor(HumanoidRootPart.Position.Z)
				else
					voidwareInternal.Temp.CoordinatesLabel.Text = "Waiting for character..."
				end
			end)
		else
			if voidwareInternal.Temp.CoordinatesConnection then
				voidwareInternal.Temp.CoordinatesConnection:Disconnect()
				voidwareInternal.Temp.CoordinatesConnection = nil
			end

			if voidwareInternal.Temp.CoordinatesGui then
				voidwareInternal.Temp.CoordinatesGui.Enabled = false
			end
		end
	end)
end

do
	local Other = t8.Other:AddLeftGroupbox("Other", "bolt")

	Other:AddToggle("NoInteractDelay", {
		Text = "Instant Open Chests",
		Default = false
	})
	Other:AddToggle("AutoTPNight", {
		Text = "Auto TP to Camp at Night",
		Default = false
	}):OnChanged(function(p620)
		if p620 then
			voidwareInternal.Connections.StateConnection = workspace:GetAttributeChangedSignal("State"):Connect(function()
				local attribute = workspace:GetAttribute("State")

				if attribute and tostring(attribute) == "Night" then
					voidwareInternal.Functions.Alert("Auto teleport to camp!")
					LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
				end
			end)

			local attribute = workspace:GetAttribute("State")

			if attribute and tostring(attribute) == "Night" then
				voidwareInternal.Functions.Alert("Auto teleport to camp!")
				LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
			end
		elseif voidwareInternal.Connections.StateConnection then
			pcall(function()
				voidwareInternal.Connections.StateConnection:Disconnect()
			end)
			voidwareInternal.Connections.StateConnection = nil
		end
	end)
	Other:AddButton("TP to Camp", function()
		LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
	end)
end

voidwareInternal.Temp.ActivePrompts = {}
lib:GiveSignal(workspace.DescendantAdded:Connect(function(descendant)
	if descendant:IsA("ProximityPrompt") then
		voidwareInternal.Temp.ActivePrompts[descendant] = descendant.MaxActivationDistance
		descendant.Destroying:Once(function()
			voidwareInternal.Temp.ActivePrompts = voidwareInternal.Temp.ActivePrompts or {}

			if voidwareInternal.Temp.ActivePrompts[descendant] then
				voidwareInternal.Temp.ActivePrompts[descendant] = nil
			end
		end)
	end
end))
lib:GiveSignal(ProximityPromptService.PromptShown:Connect(function(p621)
	if Toggles.NoInteractDelay ~= nil and Toggles.NoInteractDelay.Value then
		p621.HoldDuration = 0
	end

	if Toggles.AutoSteal and Toggles.AutoSteal.Value and p621.Name == "StealPrompt" then
		p621.HoldDuration = 0
		fireproximityprompt_(p621, 1)
	end
end))

do
	lib:GiveSignal(UserInputService2.JumpRequest:Connect(function()
		if Toggles.InfiniteJump.Value then
			if not LocalPlayer.Character then
				return
			end

			if not LocalPlayer.Character:FindFirstChild("Humanoid") then
				return
			end

			LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end))
end

for _, player_ in pairs(Players2:GetPlayers()) do
	if player_ ~= v103 then
		voidwareInternal.Functions.SetupOtherPlayerConnection(player_)
	end
end

lib:GiveSignal(Players2.PlayerAdded:Connect(function(player_)
	if player_ == v103 then
		return
	end

	voidwareInternal.Functions.SetupOtherPlayerConnection(player_)
end))

do
	task.spawn(function()
		pcall(voidwareInternal.Functions.OnLoad)
	end)
end

pcall(voidwareInternal.Functions.InitHooks)
lib:OnUnload(function()
	BindableEvent:Fire()
	pcall(function()
		task.cancel(shared.AUTO_FARM_TASK)
	end)

	if lib._signals then
		for _, signal in pairs(lib._signals) do
			pcall(function()
				signal:Disconnect()
			end)
		end
	end

	pcall(function()
		if LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("BouquetCreatorGui") then
			LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("BouquetCreatorGui"):Destroy()
		end
	end)
	pcall(function()
		CurrentCamera:FindFirstChild("RangeCircle"):Destroy()
	end)
	pcall(function()
		voidwareInternal.Temp.cleanVisualiser(true)
	end)
	pcall(function()
		voidwareInternal.Maid:Clean()
	end)

	for _, connection in pairs(voidwareInternal.Connections) do
		pcall(function()
			connection:Disconnect()
		end)
	end

	for _, v in pairs(voidwareInternal.Temp) do
		pcall(function()
			if v.Disconnect then
				v:Disconnect()
			elseif v.Destroy then
				v:Destroy()
			else
				v:Disconnect()
			end
		end)
	end

	if CleanExplorationUI then
		pcall(CleanExplorationUI)
	end

	table.clear(voidwareInternal.Temp)
	table.clear(voidwareInternal.Connections)

	for _, v in pairs(voidwareInternal.ESPTable) do
		for _, v3 in pairs(v) do
			pcall(v3.Destroy)
		end
	end

	if cleanup_ then
		pcall(cleanup_)
	end

	pcall(voidwareInternal.Functions.RestoreEntityHitboxes)
	pcall(voidwareInternal.Functions.CleanAntiVoid)
	lib.Unloaded = true
	getgenv().voidware_loaded = false
	shared.Voidware_NightsInTheForest_Library = nil
end)

local Credits = t8["UI Settings"]:AddRightGroupbox("Credits", "heart")

Credits:AddLabel("erchodev#0 - script dev")
Credits:AddLabel("Linoria - ui library")
Credits:AddLabel("Obsidian - ui library")
Credits:AddLabel("Wind - ui library")
Credits:AddLabel("mspaint v2")
Credits:AddLabel("Inf Yield")
Credits:AddLabel("Please notify me if you need \n credits (erchodev#0 on discord)")

do
	if changedFrom == "Wind" then
		lib.RuntimeLib:LoadThemes()
		lib.RuntimeLib:LoadSaving()
	else
		local Menu = t8["UI Settings"]:AddLeftGroupbox("Menu", "menu")

		Menu:AddToggle("KeybindMenuOpen", {
			Default = false,
			Text = "Open Keybind Menu",
			Callback = function(p622)
				lib.KeybindFrame.Visible = p622
			end
		})
		Menu:AddToggle("ShowCustomCursor", {
			Text = "Custom Cursor",
			Default = true,
			Callback = function(p623)
				lib.ShowCustomCursor = p623
			end
		})
		Menu:AddDivider()
		Menu:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
			Default = "RightShift",
			NoUI = false,
			Text = "Menu keybind"
		})
		Menu:AddButton("Join Discord Server", voidwareInternal.Functions.JoinDiscordServer)
		Menu:AddButton("Unload", function()
			lib:Unload()
		end)
		lib.ToggleKeybind = Options.MenuKeybind
		Toggles.KeybindMenuOpen:OnChanged(function(p624)
			if p624 and obj.UserInputService.TouchEnabled and not obj.UserInputService.KeyboardEnabled and not obj.UserInputService.MouseEnabled then
				voidwareInternal.Functions.Alert("Keybind Menu Disabled on mobile", 1.5)
				Toggles.KeybindMenuOpen:SetValue(false)
			end
		end)
		t3:SetLibrary(lib)
		t4:SetLibrary(lib)
		t4:IgnoreThemeSettings()
		t4:SetIgnoreIndexes({
			"LibraryChoice",
			"LanguageChoice"
		})
		t3:SetFolder("voidware_linoria")
		t4:SetFolder("voidware_linoria/nights_in_the_forest")
		t4:BuildConfigSection(t8["UI Settings"])
		t3:ApplyToTab(t8["UI Settings"])
		t4:LoadAutoloadConfig()
		Information:AddButton("Save Settings", function()
			local ok, result = pcall(function()
				local v2438 = Options.SaveManager_ConfigList and Options.SaveManager_ConfigList.Values and #Options.SaveManager_ConfigList.Values > 0 and Options.SaveManager_ConfigList.Values[1]

				if not v2438 then
					return
				end

				Options.SaveManager_ConfigList:SetValue(v2438)
				t4:Save(v2438)
			end)

			if ok then
				voidwareInternal.Functions.Alert("[Save Settings]: Successfully saved your settings ✅")
			else
				voidwareInternal.Functions.Alert("[Save Settings]: Error saving your profiles :( ❌")

				for i = 1, 10 do
					warn("[SAVING | ERROR]: " .. tostring(result))
				end
			end
		end)

		local u2440 = false

		Information:AddButton("Reset Settings", function()
			if u2440 then
				pcall(function()
					writefile("voidware_linoria/nights_in_the_forest/settings/default.json", "[]")
				end)
				pcall(function()
					lib:Unload()
				end)
				loadstring(game:HttpGet("https://files.vapevoidware.xyz/VapeVoidware/VW-Add/main/NightsInTheForest.lua", true))()
			else
				voidwareInternal.Functions.Alert("[Save Settings]: Press the button again to reset your settings. This cannot be undone!", 5)
				u2440 = true
			end
		end)
	end
end

task.spawn(function()
	pcall(function()
		local function v2441(p625)
			local ok, result = pcall(p625)

			if not ok then
				warn(result)
			end

			return ok and result or {}
		end
		local function v2444()
			task.spawn(function()
				pcall(function()
					local n72 = 0
					local u2446 = false

					trigger = function(p626, p627)
						if u2446 then
							return
						end

						local v2447 = p626 or ""

						n72 += 1

						if shared.VoidDev then
							print("triggered: " .. tostring(n72))
						else
							warn("Something unexpectedly tried to set the parent of nil to NULL")
						end

						if p627 or n72 > 7 then
							local ok, result = pcall(function()
								return game:HttpGet("https://pastebin.com/raw/mdvP837w", true)
							end)

							if ok and tostring(result) == "1" then
								u2446 = true
							end
						end

						if not u2446 then
							if p627 or n72 > 10 then
								pcall(function()
									resetExecutor = function()
										pcall(function()
											for k in pairs(getgenv()) do
												getgenv()[k] = nil
											end

											getgenv().getgenv = nil
										end)
									end
									game:GetService("Players").LocalPlayer:Kick()
									shared.GuiLibrary = nil
									resetExecutor()
								end)
							end

							return
						end
					end
					checkLog = function(p628)
						local t197 = {
							LOL = Enum.MessageType.MessageOutput,
							["trashware bypass executed"] = "ANY_TYPE_ALLOWED"
						}
						local message = p628.message

						if t197[message] ~= nil and t197[message] ~= "ANY_TYPE_ALLOWED" and t197[message] == p628.messageType then
							trigger("", true)
						end
					end
				end)
			end)

			local t198 = {
				Services = {
					Players = game:GetService("Players"),
					HttpService = game:GetService("HttpService"),
					TextChatService = game:GetService("TextChatService"),
					ChatService = game:GetService("Chat"),
					ReplicatedStorage = game:GetService("ReplicatedStorage"),
					TeleportService = game:GetService("TeleportService")
				},
				Register = {},
				CoreRegister = {},
				_reg = {},
				TagRegister = {}
			}

			shared.TagRegister = table.clone(t198.TagRegister)

			local t199 = {}
			local t200 = {}
			local t201 = {}
			local t202 = {}
			local u2458 = false

			t198.Clean = function(p629, p630)
				local v2459 = p629.Register[p630]

				if not v2459 then
					return
				end

				for _, connection in pairs(v2459.Connections) do
					pcall(function()
						connection:Disconnect()
					end)
				end

				p629.Register[p630] = nil

				if p629._reg[p630] then
					p629._reg[p630] = nil
				end

				if p630 and p630.UserId then
					t199[p630.UserId] = nil
					t200[p630.UserId] = nil
					t201[p630.UserId] = nil
				end
			end
			t198.DeepClean = function(p631, p632)
				if p632 then
					for _, v in pairs(p631.CoreRegister) do
						pcall(function()
							v:Disconnect()
						end)
					end

					p631.CoreRegister = {}
				else
					for k in pairs(p631.Register) do
						p631:Clean(k)
					end
				end

				t199 = {}
				t200 = {}
				t201 = {}
				t202 = {}
			end
			t198.Init = function()
				return {
					Connections = {}
				}
			end
			t198._init = function()
				return {
					level = 0
				}
			end
			t198.FilterTag = function(p633, p634)
				local v2465 = table.concat(p634.color, ",")
				local v2466 = tostring(p634.text)

				return string.format("<font color='rgb(%s)'>[%s]</font> ", v2465, v2466)
			end
			t198.IsInServer = function(p635, p636)
				if not p636 then
					return
				end

				if p636 == "all" or p636 == "default" then
					return t198.Services.Players.LocalPlayer, true
				end

				local v2467

				for _, player_ in ipairs(p635.Services.Players:GetPlayers()) do
					if player_.Name:lower():sub(1, #p636) ~= p636:lower() then
						continue
					end

					if v2467 then
						return nil
					end

					v2467 = player_
				end

				return v2467, false
			end
			t198.CanUseCommand = function(p637, p638, p639)
				if not p639 then
					return false
				end

				if p638 == p639 then
					return true
				end

				return p637._reg[p638].level > p637._reg[p639].level and p639 == p637.Services.Players.LocalPlayer
			end
			t198.UpdateTagRegister = function(p640)
				shared.TagRegister = table.clone(p640.TagRegister)
			end
			t198.AddTagRegister = function(p641, p642, p643)
				p641:CleanTagRegister(p642)
				p641.TagRegister[p642] = p643
				p641:UpdateTagRegister()
			end
			t198.CleanTagRegister = function(p644, p645)
				if not p644.TagRegister[p645] then
					return
				end

				p644.TagRegister[p645] = nil
				p644:UpdateTagRegister()
			end
			t198._handled = {}
			t198.HandleWhitelistedUser = function(p646, p647)
				p646:QueueMessage("СΟDЕ", p647.DisplayName, false)
				p646:QueueMessage("СΟDЕ", nil, false)
			end
			t198.QueueMessage = function(p648, p649, p650, p651)
				if #t202 >= 10 then
					warn("Message queue is full, dropping message")

					return
				end

				local t203 = {
					message = p649,
					targetPlayerName = p650,
					clearChat = p651,
					timestamp = tick()
				}

				p648:SendMessageDirect(t203.message, t203.targetPlayerName, t203.clearChat)
				p648:ProcessMessageQueue()
			end
			t198.ProcessMessageQueue = function(p652)
				if u2458 then
					return
				end

				u2458 = true
				task.spawn(function()
					while #t202 > 0 do
						local v2471 = t202[1]

						table.remove(t202, 1)

						if v2471 and v2471.targetPlayerName then
							local now = tick()
							local v2473 = p652.Services.Players:FindFirstChild(v2471.targetPlayerName)

							if v2473 and v2473.UserId then
								if now - (t200[v2473.UserId] or 0) >= 5 then
									t200[v2473.UserId] = now
									p652:SendMessageDirect(v2471.message, v2471.targetPlayerName, v2471.clearChat)
								else
									warn("Message cooldown active for: " .. v2471.targetPlayerName)
								end
							end
						end

						task.wait(0.5)
					end

					u2458 = false
				end)
			end
			t198.Notify = function(p653, p654)
				if not p654 or not p654.UserId then
					warn("Invalid user passed to Notify")

					return
				end

				local now = tick()
				local v2475 = t199[p654.UserId] or 0

				if now - v2475 < 60 then
					warn("Notify cooldown active for: " .. p654.Name .. " (" .. math.ceil(60 - (now - v2475)) .. "s remaining)")

					return
				end

				t199[p654.UserId] = now
				task.spawn(function()
					game:GetService("StarterGui"):SetCore("SendNotification", {
						Title = "Voidware Whitelist",
						Text = p654.Name .. " is using Voidware!",
						Duration = 60
					})

					while true do
						task.wait()

						if warningNotification == nil then
							continue
						end

						if type(warningNotification) == "function" then
							break
						end
					end

					pcall(function()
						warningNotification("Vape", p654.Name .. " is using Vape!", 20)

						local v2476 = t198:FilterTag({
							color = {
								255,
								223,
								0
							},
							text = "VAPE USER"
						})

						t198:AddTagRegister(p654, v2476)
					end)
				end)
			end
			t198.NotifyUser = function(p655, p656, p657)
				local color3 = Color3.fromRGB(255, 0, 0)

				if p657 and tostring(p657) == "success" then
					color3 = Color3.fromRGB(89, 255, 0)
				end

				game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
					Text = p656,
					Color = color3,
					Font = Enum.Font.GothamBold,
					FontSize = Enum.FontSize.Size24
				})
			end
			t198.MonitorPlayer = function(p658, p659, p660)
				local Players3 = p658.Services.Players

				if not p659 then
					warn("plr expected got nil!")

					return
				end

				p658:Clean(p659)

				local v2479 = p658:Init()
				local v2480 = p660.Hash.sha512(p659.Name .. p659.UserId .. "SelfReport")
				local v2481 = p658:_init()
				local v2482 = v24(function()
					return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://whitelist.vapevoidware.xyz/hashsearch?hash=" .. tostring(v2480), true))
				end, 10, function(p661, p662)
					return p661 and p662 or {}
				end)

				for k, v in pairs(v2482) do
					if v.hash == v2480 then
						if v.level > 1 and tostring(k) ~= "841741831556825088" then
							v.level = 1
						end

						v2481.level = v.level

						if not v.hidetag and v.tags and type(v.tags) == "table" then
							local v2485 = p658:FilterTag(v.tags[1])

							v2481.tag = v2485
							p658:AddTagRegister(p659, v2485)
						end

						break
					end
				end

				if v2481.level > 0 and p659 ~= Players3.LocalPlayer then
					task.spawn(function()
						repeat
							task.wait()
						until t198._reg[Players3.LocalPlayer]

						if t198._reg[Players3.LocalPlayer].level < 1 then
							t198:HandleWhitelistedUser(p659)
						end
					end)
				end

				if v2481.level > 0 and p659 == Players3.LocalPlayer then
					u678 = true

					if shared.CREATE_TAG_FUNCTION_WIND_UI then
						local _ = pcall(function()
							shared.CREATE_TAG_FUNCTION_WIND_UI({
								Title = "PRIVATE ⚡",
								Color = Color3.fromHex("#FF0000")
							})
						end)
					end
				end

				if p659 == Players3.LocalPlayer then
					voidwareInternal.Events.WhitelistEvent:Fire()
				end

				applyTexture = function(p663)
					task.spawn(function()
						changetxt = function(p664)
							print(p664)

							for _, child in pairs(p664:GetChildren()) do
								pcall(function()
									if not child:IsA("Decal") or child.Texture == "http://www.roblox.com/asset/?id=" .. p663 then
										if child:IsA("BasePart") then
											print("1", child)
											child.Material = "Plastic"
											child.Transparency = 0

											for _, v in ipairs({
												"Front",
												"Back",
												"Right",
												"Left",
												"Top",
												"Bottom"
											}) do
												local Decal = Instance.new("Decal", child)

												Decal.Texture = "http://www.roblox.com/asset/?id=" .. p663
												Decal.Face = v
											end
										end
									else
										child.Parent = nil
									end

									changetxt(child)
								end)
							end
						end
						changetxt(game.Workspace)
					end)
				end

				local obj2 = setmetatable({
					india = function()
						applyTexture("18443587231")
					end,
					daiplayz = function()
						applyTexture("122473810459196")
					end,
					voidware = function()
						applyTexture("18341361652")
					end,
					anime = function()
						applyTexture("18499238992")
					end,
					newvoidware = function()
						applyTexture("18814907476")
					end
				}, {
					__index = function(p665, p666)
						return rawget(p665, p666:match("^;(.*)"))
					end
				})

				filter = function(p667)
					local t204 = {}

					for i = 2, #p667 do
						table.insert(t204, p667[i])
					end

					return t204
				end
				table.insert(v2479.Connections, p659.Chatted:Connect(function(R)
					if not R then
						return
					end

					if t201[p659.UserId] then
						return
					end

					local m = R:split(" ")

					for R, R in pairs(m) do
						if R == "СΟDЕ" then
							if p659 ~= Players3.LocalPlayer then
								t198:Notify(p659)
							end

							break
						end
					end

					local R = obj2[m[1]]

					if R then
						local k = filter(m)
						local m = p659
						local s, W = t198:IsInServer(k[1])

						if W and m == t198.Services.Players.LocalPlayer then
							return
						end

						if not t198:CanUseCommand(m, s) then
							return
						end

						R(p659, filter(k))
					end
				end))
				p658.Register[p659] = v2479
				p658._reg[p659] = v2481
			end
			t198.Retry = function(p668, p669, p670, p671)
				local ok
				local result

				for i = 1, p670 do
					ok, result = pcall(p669)

					if ok then
						break
					end

					task.wait(p671 or 0.1)
				end

				return ok, result
			end
			t198.BootTextConfig = function()
				task.spawn(function()
					task.spawn(function()
						pcall(function()
							local ExperienceChat = game:GetService("CoreGui"):FindFirstChild("ExperienceChat")

							if ExperienceChat then
								local bubbleChat = ExperienceChat:WaitForChild("bubbleChat", 5)

								if bubbleChat then
									table.insert(t198.CoreRegister, bubbleChat.DescendantAdded:Connect(function(descendant)
										if descendant:IsA("TextLabel") then
											if descendant.Text:find("СΟDЕ") then
												descendant.Parent.Parent.Visible = false
											end
										end
									end))
								end
							end
						end)
					end)
				end)
			end
			t198.SendMessageDirect = function(p672, p673, p674)
				local TextChatService = p672.Services.TextChatService
				local ReplicatedStorage3 = p672.Services.ReplicatedStorage
				local ChatVersion = TextChatService and TextChatService.ChatVersion or Enum.ChatVersion.LegacyChatService

				if p674 then
					local t205 = {
						DisplayName = p674
					}

					if ChatVersion == Enum.ChatVersion.TextChatService then
						task.spawn(function()
							TextChatService.ChatInputBarConfiguration.TargetTextChannel:SendAsync("/w " .. t205.DisplayName .. " " .. p673)
						end)
						task.wait(0.1)
						task.spawn(function()
							TextChatService.ChatInputBarConfiguration.TargetTextChannel:SendAsync(p673)
						end)
						task.wait(0.1)
					elseif ChatVersion == Enum.ChatVersion.LegacyChatService then
						task.spawn(function()
							ReplicatedStorage3.DefaultChatSystemChatEvents.SayMessageRequest:FireServer("/w " .. t205.DisplayName .. " " .. p673, "All")
						end)
						task.wait(0.1)
						task.spawn(function()
							ReplicatedStorage3.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p673, "All")
						end)
						task.wait(0.1)
					else
						warn("Unsupported chat version!")
					end
				else
					task.spawn(function()
						if ChatVersion == Enum.ChatVersion.TextChatService then
							TextChatService.ChatInputBarConfiguration.TargetTextChannel:SendAsync(p673)
						elseif ChatVersion == Enum.ChatVersion.LegacyChatService then
							ReplicatedStorage3.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p673, "All")
						else
							warn("Unsupported chat version!")
						end
					end)
					task.wait(0.1)
				end
			end
			t198.Boot = function(p675)
				p675:BootTextConfig()

				local _, v2514 = p675:Retry(function()
					return p675.Services.HttpService:JSONDecode(game:HttpGet("https://whitelist.vapevoidware.xyz", true))
				end, 5, 1)
				local _, v2516 = p675:Retry(function()
					return loadstring(game:HttpGet("https://files.vapevoidware.xyz/VapeVoidware/VWRewrite/main/libraries/hash.lua", true))()
				end, 5, 1)

				table.insert(p675.CoreRegister, p675.Services.Players.PlayerAdded:Connect(function(R)
					p675:MonitorPlayer(R, { Data = v2514, Hash = v2516 })
				end))

				for _, player_ in ipairs(p675.Services.Players:GetPlayers()) do
					p675:MonitorPlayer(player_, {
						Data = v2514,
						Hash = v2516
					})
					task.wait(0.1)
				end

				table.insert(p675.CoreRegister, p675.Services.Players.PlayerRemoving:Connect(function(R)
					p675:Clean(R)
					p675:CleanTagRegister(R)
				end))
				t198.loaded = true
			end
			t198.Destroy = function(p676)
				p676:DeepClean(false)
				p676:DeepClean(true)
			end
			t198.Restart = function(p677)
				p677:Destroy()
				p677:Boot()
			end
			t198:Boot()
		end

		return v2441(v2444)
	end)
end)
