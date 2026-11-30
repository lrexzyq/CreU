
local unpack_ = unpack or table.unpack
local Players = game:GetService("Players")
local game_ = game
local t1 = {
	value6 = "d\24\155\14\"&\0056\177\242\197\30t\128~\248\144",
	value7 = 32235748178594,
	value5 = 18063688655067,
	value2 = game_.GetService
}

t1.value2 = t1.value2(game_, "ReplicatedStorage")

local t2 = {
	value1 = t1.value2
}
local RunService = game:GetService("RunService")
t2.value4 = game:GetService("HttpService")

t1.value5 = getgenv()
t2.value6 = t1.value5
t1.value5 = Players.LocalPlayer
t2.value7 = t1.value5
t1.value5 = "rochesshelper"
t1.value7 = "spaghetti\'s rochess helper"
t2.value8 = "https://discord.gg/9CWeMyAZvN"
t2.value9 = "rochesshelper_settings.json"

local __rchExtras = t2.value6.__rchExtras

if typeof(__rchExtras) == "function" then
	pcall(t2.value6.__rchExtras)
end

local v10 = typeof(t2.value6.__rchGui) == "Instance"

if v10 then
	v10 = t2.value6.__rchGui.Parent
end

if v10 then
	pcall(function()
		t2.value6.__rchGui:Destroy()
	end)
end

local value6 = t2.value6
local value62 = t2.value6

value6.__rchGui = nil
value62.__rchExtras = nil

local value63 = t2.value6
local __rchGen = t2.value6.__rchGen
local v25 = typeof(__rchGen) == "number"

if v25 then
	v25 = t2.value6.__rchGen
end

t1.value1 = t1.value1
value63.__rchGen = (v25 or 0) + 1
t2.value10 = t2.value6.__rchGen

function t2.value11()
	return t2.value6.__rchGen ~= t2.value10
end

local modulesOk, moduleBundle = pcall(function()
	local chessFolder = t2.value1:WaitForChild("Chess", 10)
	if not chessFolder then
		error("ReplicatedStorage.Chess was not found")
	end
	local clientFolder = t2.value1:WaitForChild("ChessClient", 10)
	if not clientFolder then
		error("ReplicatedStorage.ChessClient was not found")
	end
	local function loadRequiredModule(parent, name)
		local instance = parent:WaitForChild(name, 10)
		if not instance then
			error("Missing module: " .. name)
		end
		return require(instance)
	end
	local engine = loadRequiredModule(chessFolder, "Engine")
	local bot = loadRequiredModule(chessFolder, "Bot")
	local vortexBot = loadRequiredModule(chessFolder, "VortexBot")
	local app = loadRequiredModule(clientFolder, "App")
	if type(engine) ~= "table" or type(engine.new) ~= "function" or type(engine.algToIndex64) ~= "function" then
		error("Chess.Engine is missing required functions")
	end
	if type(bot) ~= "table" or type(bot.analyse) ~= "function" then
		error("Chess.Bot is missing analyse")
	end
	if type(vortexBot) ~= "table" or type(vortexBot.analyse) ~= "function" then
		error("Chess.VortexBot is missing analyse")
	end
	if type(app) ~= "table" then
		error("ChessClient.App is not a table")
	end
	return {
		engine = engine,
		bot = bot,
		vortexBot = vortexBot,
		app = app
	}
end)

if not modulesOk then
	warn("[rochesshelper] chess modules unavailable: " .. tostring(moduleBundle))
	return
end

t2.value12 = moduleBundle.engine
t2.value13 = moduleBundle.bot
t2.value14 = moduleBundle.vortexBot
t2.value15 = moduleBundle.app
t1.value13 = true
t1.value14 = moduleBundle.app

t1.value15 = 25984866135876
t1.value12 = Enum.KeyCode
t1.value16 = "\144<\236E\142\243\174n7\241\240"
t1.value17 = 31432747448621

local RightControl = t1.value12.RightControl

t1.value18 = 29939078395509
t1.value20 = 1382054216323
t1.value21 = 18991128666763
t1.value10 = Enum.KeyCode.H
t1.value28 = "\194\233ٹ\194a\232"
t1.value29 = "󍚵\141P\183\175."
t1.value31 = Enum.KeyCode.P
t1.value36 = 5465413028337
t1.value35 = 32749958183826
t1.value37 = Enum.KeyCode.R
t1.value16 = Color3.fromRGB(244, 244, 250)
t1.value49 = Color3.fromRGB(46, 46, 58)
t1.value52 = Color3.fromRGB(110, 190, 255)
t1.value54 = Color3.fromRGB
t1.value19 = 95
t1.value56 = 15465639762977
t1.value55 = t1.value54(255, 95, t1.value19)
t1.value59 = Color3.fromRGB(226, 120, 152)

local value60 = {
	Auto = false,
	AutoKey = RightControl,
	DeepVerify = true,
	Alternates = false,
	AltDepth = 10,
	AltTime = 0.1,
	PredictOpponent = false,
	Arrows = false,
	AnalyseKey = t1.value10,
	ServerTime = 1.0,
	ServerDepth = 30,
	LogEngine = false,
	AutoPlay = false,
	PlayKey = t1.value31,
	PlayMinDelay = 0.6,
	PlayMaxDelay = 1.8,
	Ragebot = false,
	RageKey = t1.value37,
	RagePrecompute = true,
	RageTime = 1.0,
	RageDepth = 30,
	PieceColors = false,
	WhiteColor = t1.value16,
	BlackColor = t1.value49,
	MoveFx = false,
	MoveFxColor = t1.value52,
	TakeFx = false,
	TakeFxColor = t1.value55,
	ShowHUD = true,
}

local function v62(p1, p2)
	if type(p1) == "table" then
		if p1.__t == "c" then
			local r = tonumber(p1.r)
			local g = tonumber(p1.g)
			local b = tonumber(p1.b)
			if r and g and b then
				return Color3.new(math.clamp(r, 0, 1), math.clamp(g, 0, 1), math.clamp(b, 0, 1))
			end
			return p2
		end
		if p1.__t == "k" then
			local enumType = p1.e or "KeyCode"
			local enumName = p1.n
			local ok, item = pcall(function()
				local enum = Enum[enumType]
				return enum and enum[enumName]
			end)
			if ok and item then
				return item
			end
			return p2
		end
	end
	if typeof(p2) == "Color3" or typeof(p2) == "EnumItem" then
		return p2
	end
	if type(p1) == type(p2) then
		return p1
	end
	return p2
end

local function v76(p3)
	if typeof(p3) == "Color3" then
		return {
			__t = "c",
			r = p3.R,
			g = p3.G,
			b = p3.B
		}
	end

	if typeof(p3) ~= "EnumItem" then
		return p3
	end

	local s1 = "KeyCode"

	pcall(function()
		local EnumType = p3.EnumType

		if EnumType then
			EnumType = p3.EnumType.Name
		end

		if not EnumType then
			return
		end

		s1 = p3.EnumType.Name
	end)

	return {
		__t = "k",
		e = s1,
		n = p3.Name
	}
end

function t1.value27()
	local ok, board = pcall(function()
		return t2.value15.board
	end)
	if not ok or typeof(board) ~= "table" then
		return nil
	end
	return board
end

pcall(function()
	if isfile(t2.value9) then
		local data = t2.value4:JSONDecode(unpack_({ readfile(t2.value9) }))

		if type(data) == "table" then
			for k, v in pairs(data) do
				local v89 = value60[k]

				if v89 ~= nil then
					value60[k] = v62(v, v89)
				end
			end

			return
		else
			return
		end
	end
end)
local now = nil
local u91 = false
local v92 = {}
local value9 = nil

local function v94()
	u91 = true
	now = os.clock()
end

now = 0

local function v95()
	local ok, saveError = pcall(function()
		local data = {}
		for key, value in pairs(value60) do
			data[key] = v76(value)
		end
		writefile(t2.value9, t2.value4:JSONEncode(data))
	end)
	if ok then
		u91 = false
	else
		u91 = true
		now = os.clock()
	end
	return ok, saveError
end
local function v99(p6)
	local v100 = v92

	table.insert(v100, p6)
end

function t1.value9()
	for i = #v92, 1, -1 do
		pcall(v92[i])
	end

	table.clear(v92)
end
function t1.value18()
	local ok, session = pcall(function()
		return t2.value15.session
	end)
	if not ok or typeof(session) ~= "table" then
		return nil
	end
	return session
end

function t1.value25(p7)
	if type(p7) ~= "table" or type(p7.ucis) ~= "table" then
		return string.format("%s|-1|-", tostring(p7 and p7.token))
	end
	local ucis = p7.ucis
	local lastUci = #ucis > 0 and tostring(ucis[#ucis]) or "-"
	return string.format("%s|%d|%s", tostring(p7.token), #ucis, lastUci)
end

function t1.value26(p8)
	if type(p8) ~= "table" then
		return nil
	end
	local ok, fen = pcall(function()
		return p8.engine:getFen()
	end)
	if ok and type(fen) == "string" then
		return fen
	end
	return nil
end

local value92 = t1.value9

t1.value9 = {}

function t1.value22(p9)
	local v115 = value9
	local v116 = tostring(p9)

	table.insert(v115, v116)

	if not (#value9 > 80) then
		return
	end

	table.remove(value9, 1)
end

value9 = t1.value9

function t1.value23(p10)
	if type(p10) ~= "table" then
		return nil
	end
	local ok, side = pcall(function()
		return p10.engine.side
	end)
	if ok and type(side) == "number" then
		return side
	end
	return nil
end

local value22 = t1.value22
local value18 = t1.value18

function t1.value24(p11)
	if type(p11) ~= "table" then
		return false
	end
	local ok, isTurn = pcall(function()
		return p11:isMyTurn()
	end)
	return ok and isTurn == true
end

local value26 = t1.value26
local value23 = t1.value23
local value24 = t1.value24
local value25 = t1.value25
local value27 = t1.value27

local localBotBusy = false
local function runLocalBotAnalysis(fen, moves, thinkTime, depth)
	while localBotBusy do
		task.wait(0.01)
	end
	localBotBusy = true
	local ok, result = pcall(t2.value13.analyse, fen, moves, thinkTime, depth)
	localBotBusy = false
	return ok, result
end

t1.value28 = "؛ST\2407"
t1.value27 = {
	"rchBest",
	"rchAlt1",
	"rchAlt2",
	"rchPred"
}

local value272 = t1.value27

function t1.value30(p12)
	local v131 = value27()

	if not v131 then
		return
	end

	pcall(function()
		v131:setArrow(p12, nil)
	end)
end

local value30 = nil

function t1.value31()
	for _, v in ipairs(value272) do
		value30(v)
	end
end

value30 = t1.value30

function t1.value32(p13, p14, p15, p16)
	local board = value27()
	if not board or type(p14) ~= "string" or #p14 < 4 then
		return
	end
	local okFrom, fromIndex = pcall(t2.value12.algToIndex64, string.sub(p14, 1, 2))
	local okTo, toIndex = pcall(t2.value12.algToIndex64, string.sub(p14, 3, 4))
	if not okFrom or not okTo then
		return
	end
	pcall(function()
		board:setArrow(p13, fromIndex, toIndex, p15, p16)
	end)
end
function t1.value33(p17, p18)
	local ok, san = pcall(function()
		local engine = t2.value12.new(p17)
		return engine:moveToSan(engine:moveFromUci(p18))
	end)
	if ok and type(san) == "string" then
		return san
	end
	return p18
end

local value31 = t1.value31
local value32 = t1.value32
local value33 = t1.value33

t1.value41 = {}
t1.value53 = {}
t1.value33 = {
	analysedKey = nil,
	busy = false,
	reqGen = 0,
	force = nil,
	best = nil,
	alts = t1.value41,
	pred = nil,
	playAt = nil,
	playing = false,
	playTries = 0,
	terminal = nil,
	scroll = t1.value53,
	overMenu = false
}

local value332 = t1.value33

function t1.value34(p19, p20)
	local score = tonumber(p19) or 0
	local mate = tonumber(p20)
	if not mate or mate == 0 then
		local pawns = score / 100
		if math.abs(pawns) >= 9.5 then
			return pawns > 0 and "+9+" or "-9-"
		end
		return string.format("%+.2f", pawns)
	end
	if mate > 0 then
		return ("M%d"):format(mate)
	end
	return ("M-%d"):format(math.abs(mate))
end

function t1.value35(p21, p22, p23, p24, p25, p26)
	task.spawn(function()
		local ok2, result = pcall(t2.value12.new, p22)

		if not (ok2 and result) then
			return
		end

		local ok3, result2 = pcall(function()
			return result:legalMoves()
		end)

		if not ok3 or type(result2) ~= "table" then
			return
		end

		local alts = {}

		for _, v in ipairs(result2) do
			if t2.value11() or value332.reqGen ~= p25 or value18() ~= p21 or p21.over then
				return
			end

			if value25(p21) ~= p26 then
				return
			end

			local ok4, result3 = pcall(function()
				return result:moveToUci(v)
			end)

			if ok4 then
				if type(result3) == "string" then
					ok4 = result3 ~= p24
				else
					ok4 = false
				end
			end

			if ok4 then
				local ok5, result4 = pcall(function()
					result:makeMove(v)
					local fenOk, fen = pcall(function()
						return result:getFen()
					end)
					local undoOk = pcall(function()
						result:undoMove()
					end)
					if not fenOk or not undoOk then
						error(fenOk and "Unable to undo temporary move" or fen)
					end
					return fen
				end)

				if ok5 then
					ok5 = type(result4) == "string"
				end

				if ok5 then
					local ok6, result5 = runLocalBotAnalysis(result4, {}, value60.AltTime, value60.AltDepth)
					if t2.value11() or value332.reqGen ~= p25 or value18() ~= p21 or p21.over or value25(p21) ~= p26 then
						return
					end
					if ok6 then
						ok6 = type(result5) == "table"
					end

					if ok6 then
						local score = result5.score
						local v166 = p23
						local v168 = (tonumber(score) or 0) * v166
						local v169 = result5.mate and result5.mate * p23 or nil

						table.insert(alts, {
							uci = result3,
							san = value33(p22, result3),
							eval = v168,
							mate = v169
						})

						if #alts > 6 then
							table.sort(alts, function(p27, p28)
								return (p27.eval or 0) > (p28.eval or 0)
							end)

							while #alts > 6 do
								table.remove(alts)
							end
						end

						value332.alts = alts

						if value60.Arrows then
							local v170 = table.clone(alts)

							table.sort(v170, function(p29, p30)
								return (p29.eval or 0) > (p30.eval or 0)
							end)

							if v170[1] then
								value32("rchAlt1", v170[1].uci, Color3.fromRGB(235, 195, 70), 0.28)
							end

							if v170[2] then
								value32("rchAlt2", v170[2].uci, Color3.fromRGB(150, 150, 160), 0.32)
							else
								value30("rchAlt2")
							end
						end
					end
				end
			end

			task.wait(0.02)
		end
	end)
end
function t1.value20()
	value332.reqGen = value332.reqGen + 1
	value332.busy = false
	value332.force = nil
	value332.analysedKey = nil
	value332.best = nil
	table.clear(value332.alts)
	value332.pred = nil
	value332.playAt = nil
	value332.playing = false
	value332.playTries = 0
	value332.terminal = nil
	value31()
end

t1.value28 = "s"
t1.value17 = 23735561906988

local value20 = t1.value20
local value34 = t1.value34
local value35 = t1.value35

t1.value35 = {
	q = 5,
	r = 4,
	b = 3,
	n = 2
}

local value352 = nil

function t1.value37(session, positionKey, move)
	if t2.value11() or type(session) ~= "table" or type(positionKey) ~= "string" or type(move) ~= "table" then
		return false
	end
	if value18() ~= session or session.over == true or value25(session) ~= positionKey or not value24(session) then
		return false
	end
	local board = value27()
	local uci = move.uci
	if not board or type(uci) ~= "string" or (#uci ~= 4 and #uci ~= 5) then
		return false
	end
	local okFrom, fromIndex = pcall(t2.value12.algToIndex64, string.sub(uci, 1, 2))
	local okTo, toIndex = pcall(t2.value12.algToIndex64, string.sub(uci, 3, 4))
	if not okFrom or not okTo then
		return false
	end
	local promotionChar = string.sub(uci, 5, 5)
	local promotion = promotionChar ~= "" and (value352[promotionChar] or 5) or 0
	local committed, commitResult = pcall(function()
		return board:commit(fromIndex, toIndex, promotion, false)
	end)
	if not committed then
		value22("move commit error  " .. tostring(commitResult))
		return false
	end
	if commitResult == false then
		value22("move commit rejected")
		return false
	end
	return value25(session) ~= positionKey
end

value352 = t1.value35

local value37 = t1.value37

local vortexQueue = {}
local vortexQueueRunning = false
local vortexLastRequestAt = 0

local function isPositionCurrent(session, positionKey)
	return value18() == session and value25(session) == positionKey and session.over ~= true
end

local function invokeVortexSerialized(session, positionKey, fen, moves, thinkTime, depth)
	local request = {
		session = session,
		positionKey = positionKey,
		fen = fen,
		moves = moves,
		thinkTime = thinkTime,
		depth = depth,
		done = false,
		ok = false,
		result = nil
	}
	table.insert(vortexQueue, request)

	if not vortexQueueRunning then
		vortexQueueRunning = true
		task.spawn(function()
			while #vortexQueue > 0 do
				local item = table.remove(vortexQueue, 1)
				local workerOk, callOk, callResult = pcall(function()
					if not isPositionCurrent(item.session, item.positionKey) then
						return false, "stale request"
					end
					local cooldown = 0.08 - (os.clock() - vortexLastRequestAt)
					if cooldown > 0 then
						task.wait(cooldown)
					end
					if not isPositionCurrent(item.session, item.positionKey) then
						return false, "stale request"
					end
					local ok, result = pcall(t2.value14.analyse, item.fen, item.moves, item.thinkTime, item.depth)
					vortexLastRequestAt = os.clock()
					return ok, result
				end)
				if workerOk then
					item.ok = callOk == true
					item.result = callResult
				else
					item.ok = false
					item.result = callOk
				end
				item.done = true
			end
			vortexQueueRunning = false
		end)
	end

	while not request.done do
		task.wait(0.01)
	end
	return request.ok == true, request.result
end

local function runVortexAnalysis(session, positionKey, primaryFen, primaryMoves, fallbackFen, fallbackMoves, thinkTime, depth)
	local ok, result = invokeVortexSerialized(session, positionKey, primaryFen, primaryMoves, thinkTime, depth)
	if ok and type(result) == "table" then
		return true, result, false
	end
	local firstError = tostring(result)
	if type(fallbackFen) == "string" and fallbackFen ~= "" and type(fallbackMoves) == "table" and isPositionCurrent(session, positionKey) then
		local liveFen = value26(session)
		if liveFen == fallbackFen then
			local fallbackOk, fallbackResult = invokeVortexSerialized(session, positionKey, fallbackFen, fallbackMoves, thinkTime, depth)
			if fallbackOk and type(fallbackResult) == "table" then
				return true, fallbackResult, true
			end
			return false, firstError .. " | live FEN fallback: " .. tostring(fallbackResult), false
		end
	end
	return false, firstError, false
end

local function buildFenFromHistory(startFen, moves)
	if type(startFen) ~= "string" or startFen == "" or type(moves) ~= "table" then
		return nil
	end
	local ok, board = pcall(t2.value12.new, startFen)
	if not ok or not board then
		return nil
	end
	for _, uci in ipairs(moves) do
		if type(uci) ~= "string" then
			return nil
		end
		local moveOk, move = pcall(function()
			return board:moveFromUci(uci)
		end)
		if not moveOk or not move then
			return nil
		end
		local made = pcall(function()
			board:makeMove(move)
		end)
		if not made then
			return nil
		end
	end
	local fenOk, fen = pcall(function()
		return board:getFen()
	end)
	return fenOk and type(fen) == "string" and fen or nil
end

local function getMoveResultRank(result, playerSign)
	if type(result) ~= "table" then
		return nil
	end
	if result.terminal ~= nil then
		local terminal = string.lower(tostring(result.terminal))
		if string.find(terminal, "stalemate", 1, true) or string.find(terminal, "draw", 1, true) or string.find(terminal, "insufficient", 1, true) then
			return 0
		end
		if string.find(terminal, "checkmate", 1, true) or terminal == "mate" then
			return 1000000
		end
	end
	local mate = tonumber(result.mate)
	if mate and mate ~= 0 then
		local orientedMate = mate * playerSign
		if orientedMate > 0 then
			return 100000 - math.abs(orientedMate)
		elseif orientedMate < 0 then
			return -100000 + math.abs(orientedMate)
		end
	end
	local score = tonumber(result.score)
	if score == nil then
		return nil
	end
	return score * playerSign
end

local function deepVerifyBest(session, positionKey, positionFen, initialBest, playerSign, requestIsCurrent)
	if not value60.DeepVerify or type(initialBest) ~= "string" or type(positionFen) ~= "string" or positionFen == "" then
		return initialBest, nil, false
	end
	local function stillCurrent()
		return isPositionCurrent(session, positionKey) and (not requestIsCurrent or requestIsCurrent())
	end
	if not stillCurrent() then
		return initialBest, nil, false
	end

	local boardOk, board = pcall(t2.value12.new, positionFen)
	if not boardOk or not board then
		return initialBest, nil, false
	end
	local movesOk, legalMoves = pcall(function()
		return board:legalMoves()
	end)
	if not movesOk or type(legalMoves) ~= "table" or #legalMoves < 2 then
		return initialBest, nil, false
	end

	local ranked = {}
	local preferred = nil
	local localThinkTime = math.max(0.01, math.min(0.045, 1.2 / #legalMoves))
	for moveIndex, move in ipairs(legalMoves) do
		if not stillCurrent() then
			return initialBest, nil, false
		end
		local uciOk, uci = pcall(function()
			return board:moveToUci(move)
		end)
		if uciOk and type(uci) == "string" and (#uci == 4 or #uci == 5) then
			local makeOk = pcall(function()
				board:makeMove(move)
			end)
			local fenOk, afterFen = false, nil
			local undoOk = false
			if makeOk then
				fenOk, afterFen = pcall(function()
					return board:getFen()
				end)
				undoOk = pcall(function()
					board:undoMove()
				end)
			end
			if makeOk and fenOk and undoOk and type(afterFen) == "string" and afterFen ~= "" then
				local localOk, localResult = runLocalBotAnalysis(afterFen, {}, localThinkTime, 10)
				local rank = localOk and getMoveResultRank(localResult, playerSign) or nil
				local record = { uci = uci, fen = afterFen, rank = rank or -math.huge }
				table.insert(ranked, record)
				if uci == initialBest then
					preferred = record
				end
			end
		end
		if moveIndex % 4 == 0 then
			task.wait()
		end
	end

	if #ranked == 0 then
		return initialBest, nil, false
	end
	table.sort(ranked, function(a, b)
		return a.rank > b.rank
	end)

	local candidates = {}
	local included = {}
	for index = 1, math.min(3, #ranked) do
		local candidate = ranked[index]
		table.insert(candidates, candidate)
		included[candidate.uci] = true
	end
	if preferred and not included[initialBest] then
		if #candidates >= 3 then
			table.remove(candidates)
		end
		table.insert(candidates, preferred)
	end

	local selectedMove = initialBest
	local selectedRank = -math.huge
	local selectedResult = nil
	for _, candidate in ipairs(candidates) do
		if not stillCurrent() then
			return initialBest, nil, false
		end
		local ok, result = runVortexAnalysis(session, positionKey, candidate.fen, {}, nil, nil, 1.0, 30)
		if ok and type(result) == "table" then
			local rank = getMoveResultRank(result, playerSign)
			if rank ~= nil and rank > selectedRank then
				selectedRank = rank
				selectedMove = candidate.uci
				selectedResult = result
			end
		end
	end
	if selectedResult and selectedResult.terminal ~= nil then
		local terminal = string.lower(tostring(selectedResult.terminal))
		if string.find(terminal, "checkmate", 1, true) or terminal == "mate" then
			selectedResult.score = 100000 * playerSign
			selectedResult.mate = playerSign
		elseif string.find(terminal, "stalemate", 1, true) or string.find(terminal, "draw", 1, true) or string.find(terminal, "insufficient", 1, true) then
			selectedResult.score = 0
			selectedResult.mate = nil
		end
	end
	return selectedMove, selectedResult, selectedMove ~= initialBest
end

function t1.value38(p34, p35)
	local v193 = value26(p34)
	if not v193 then
		return false
	end
	local v194 = value23(p34)
	if not v194 then
		return false
	end
	local ucis = p34.ucis
	if type(ucis) ~= "table" then
		return false
	end

	value332.busy = true
	value332.terminal = nil

	local v196 = value332
	local s2 = "reqGen"

	v196[s2] = v196[s2] + 1

	local reqGen = value332.reqGen
	local v199 = value25(p34)

	value332.analysedKey = v199

	local v200 = p35 and v194 and v194 or -v194
	local startFen = p34.startFen
	local v202 = table.clone(p34.ucis)
	if type(startFen) ~= "string" or startFen == "" then
		startFen = v193
		v202 = {}
	end

	value22(("req  %s  %d ucis  %.2fs d%d"):format(p35 and "mine" or "opp", #v202, value60.ServerTime, value60.ServerDepth))
	if value60.Arrows then
		task.spawn(function()
			local previewOk, preview = runLocalBotAnalysis(startFen, v202, 0.07, 10)
			if previewOk and type(preview) == "table" and type(preview.best) == "string" and value60.Arrows and value332.reqGen == reqGen and isPositionCurrent(p34, v199) then
				value32(p35 and "rchBest" or "rchPred", preview.best, p35 and Color3.fromRGB(150, 190, 70) or Color3.fromRGB(240, 140, 70), 0.15)
			end
		end)
	end
	task.spawn(function()
		local now2 = os.clock()
		local ok2, result, usedLiveFen = runVortexAnalysis(p34, v199, startFen, v202, v193, {}, math.max(value60.ServerTime, 1.0), math.max(value60.ServerDepth, 30))
		local v206 = os.clock() - now2

		if value332.reqGen ~= reqGen then
			return
		end
		if not isPositionCurrent(p34, v199) then
			value332.busy = false
			return
		end

		if not ok2 or type(result) ~= "table" then
			value332.busy = false
			value332.analysedKey = nil
			value22("err  " .. tostring(result))
			return
		end
		if usedLiveFen then
			value22("analysis recovered using current board position")
		end

		if result.terminal ~= nil then
			value332.busy = false
			local v207 = value332
			local terminal = result.terminal

			v207.terminal = tostring(terminal)

			local v209 = value22
			local terminal2 = result.terminal

			v209("end  " .. tostring(terminal2))

			return
		end

		local best = result.best

		if type(best) ~= "string" then
			value332.busy = false
			value332.analysedKey = nil
			value22("err  no best move")
			return
		end

		local verifyOk, verifiedBest, verifiedResult = pcall(deepVerifyBest, p34, v199, v193, best, p35 and v200 or -v200, function()
			return value332.reqGen == reqGen
		end)
		if not verifyOk then
			value22("deep verify err  " .. tostring(verifiedBest))
			verifiedBest = best
			verifiedResult = nil
		end
		if value332.reqGen ~= reqGen then
			return
		end
		if not isPositionCurrent(p34, v199) then
			value332.busy = false
			return
		end
		if type(verifiedBest) == "string" then
			best = verifiedBest
		end
		if type(verifiedResult) == "table" then
			result = verifiedResult
		end
		v206 = os.clock() - now2
		value332.busy = false

		local score = result.score
		local v213 = (tonumber(score) or 0) * v200
		local mate = result.mate

		if mate then
			local mate2 = result.mate
			local v216 = v200

			mate = (tonumber(mate2) or 0) * v216
		end

		local v217 = mate or nil
		local v218 = value33(v193, best)
		local v219 = value332
		local depth = result.depth

		v219.best = {
			uci = best,
			san = v218,
			eval = v213,
			mate = v217,
			depth = tonumber(depth),
			dt = v206,
			mine = p35,
			key = v199
		}
		value332.alts = {}
		value332.pred = nil

		if value60.Arrows then
			if p35 then
				value32("rchBest", best, Color3.fromRGB(150, 190, 70), 0.15)
				value30("rchPred")
			else
				value32("rchPred", best, Color3.fromRGB(240, 140, 70), 0.2)
				value30("rchBest")
			end
		end

		local v221 = value22
		local v222 = value34(v213, v217)
		local depth2 = result.depth
		local v224 = tonumber(depth2)

		v221(string.format("got  %s  %s  d%d  %.2fs", v218, v222, v224 or 0, v206))

		local Alternates = value60.Alternates

		if Alternates then
			Alternates = p35
		end

		if not Alternates then
			return
		end

		value35(p34, v193, p35 and v200 or -v200, best, reqGen, v199)
	end)
	return true
end

local value38 = t1.value38

t1.value17 = 0
t1.value52 = {}
t1.value38 = {
	busy = false,
	busyKey = nil,
	reqId = 0,
	preBusy = false,
	preKey = nil,
	preReplyKey = nil,
	preId = 0,
	cache = t1.value52,
	nextTry = t1.value17,
	lastReqKey = nil,
	lastReqAt = 0,
	lastPreKey = nil,
	lastPreAt = 0
}

local value382 = t1.value38
local value28 = nil

function t1.value46(p36)
	value60.Ragebot = p36 and true or false
	value28()

	if not value60.Ragebot then
		v94()

		return
	end

	value332.analysedKey = nil
	v94()
end

function t1.value28()
	table.clear(value382.cache)
	value382.busy = false
	value382.busyKey = nil

	local v229 = value382
	local s3 = "reqId"

	v229[s3] = v229[s3] + 1
	value382.preBusy = false
	value382.preKey = nil
	value382.preReplyKey = nil

	local v231 = value382
	local s4 = "preId"

	v231[s4] = v231[s4] + 1
	value382.nextTry = 0
	value382.lastReqKey = nil
	value382.lastReqAt = 0
	value382.lastPreKey = nil
	value382.lastPreAt = 0
end
function t1.value15(session, positionKey)
	local currentTime = os.clock()
	if currentTime < (value382.nextTry or 0) then
		return false
	end
	local move = value382.cache[positionKey]
	if not move then
		local currentBest = value332.best
		if currentBest and currentBest.mine == true and currentBest.key == positionKey then
			move = currentBest
		end
	end
	if not move then
		return false
	end
	value382.nextTry = currentTime + 0.12
	if value37(session, positionKey, move) then
		value382.cache[positionKey] = nil
		value382.nextTry = 0
		value22("rage play  " .. tostring(move.san or move.uci))
		return true
	end
	value382.cache[positionKey] = nil
	value382.nextTry = 0
	return false
end

value28 = t1.value28

local value15 = t1.value15

function t1.value41(session, positionKey)
	if type(session) ~= "table" or type(session.ucis) ~= "table" then
		return false
	end
	if value18() ~= session or value25(session) ~= positionKey or session.over == true then
		return false
	end
	local currentFen = value26(session)
	if type(currentFen) ~= "string" or currentFen == "" then
		return false
	end
	local analysisFen = session.startFen
	local analysisMoves = table.clone(session.ucis)
	if type(analysisFen) ~= "string" or analysisFen == "" then
		analysisFen = currentFen
		analysisMoves = {}
	end

	value382.preId = value382.preId + 1
	local requestId = value382.preId
	value382.preBusy = true
	value382.preKey = positionKey
	value382.preReplyKey = nil

	task.spawn(function()
		local succeeded, failure = pcall(function()
			local predictedMove
			local currentBest = value332.best
			if currentBest and currentBest.mine == false and currentBest.key == positionKey and type(currentBest.uci) == "string" then
				predictedMove = currentBest.uci
			end

			if not predictedMove then
				local analyseOk, prediction, usedLiveFen = runVortexAnalysis(session, positionKey, analysisFen, analysisMoves, currentFen, {}, math.max(value60.RageTime, 1.0), math.max(value60.RageDepth, 30))
				if requestId ~= value382.preId then
					return
				end
				if not analyseOk or type(prediction) ~= "table" or prediction.terminal ~= nil or type(prediction.best) ~= "string" then
					return
				end
				if usedLiveFen then
					analysisFen = currentFen
					analysisMoves = {}
				end
				predictedMove = prediction.best
			end

			if t2.value11() or requestId ~= value382.preId or value18() ~= session or value25(session) ~= positionKey or session.over == true then
				return
			end

			local keyMoves = table.clone(session.ucis)
			keyMoves[#keyMoves + 1] = predictedMove
			local replyKey = string.format("%s|%d|%s", tostring(session.token), #keyMoves, predictedMove)
			if value382.cache[replyKey] then
				return
			end

			local replyMoves = table.clone(analysisMoves)
			replyMoves[#replyMoves + 1] = predictedMove
			value382.preReplyKey = replyKey
			local replyOk, reply = runVortexAnalysis(session, positionKey, analysisFen, replyMoves, currentFen, { predictedMove }, math.max(value60.RageTime, 1.0), math.max(value60.RageDepth, 30))
			if t2.value11() or requestId ~= value382.preId then
				return
			end
			if not replyOk or type(reply) ~= "table" or reply.terminal ~= nil or type(reply.best) ~= "string" then
				return
			end
			local replyFen = buildFenFromHistory(analysisFen, replyMoves)
			local replySign = -(value23(session) or 1)
			local verifyOk, verifiedReply = pcall(deepVerifyBest, session, positionKey, replyFen, reply.best, replySign, function()
				return requestId == value382.preId
			end)
			if not verifyOk then
				value22("rage pre verify err  " .. tostring(verifiedReply))
				verifiedReply = reply.best
			end
			if t2.value11() or requestId ~= value382.preId or not isPositionCurrent(session, positionKey) then
				return
			end
			if type(verifiedReply) == "string" then
				reply.best = verifiedReply
			end

			value382.cache[replyKey] = {
				uci = reply.best,
				key = replyKey
			}
			value22("rage pre  verified reply to " .. tostring(predictedMove))

			if value18() == session and value25(session) == replyKey and value24(session) then
				value15(session, replyKey)
			end
		end)

		if requestId == value382.preId then
			value382.preBusy = false
			value382.preKey = nil
			value382.preReplyKey = nil
		end
		if not succeeded and requestId == value382.preId then
			value22("rage pre err  " .. tostring(failure))
		end
	end)
	return true
end
function t1.value40(session, positionKey)
	value382.reqId = value382.reqId + 1
	local requestId = value382.reqId
	value382.busy = true
	value382.busyKey = positionKey
	local startFen = session.startFen
	local moves = table.clone(session.ucis)
	local currentFen = value26(session)
	if type(startFen) ~= "string" or startFen == "" then
		startFen = currentFen
		moves = {}
	end
	if value60.Arrows then
		task.spawn(function()
			local previewOk, preview = runLocalBotAnalysis(startFen, moves, 0.07, 10)
			if previewOk and type(preview) == "table" and type(preview.best) == "string" and value60.Arrows and value382.reqId == requestId and isPositionCurrent(session, positionKey) then
				value32("rchBest", preview.best, Color3.fromRGB(150, 190, 70), 0.15)
			end
		end)
	end
	task.spawn(function()
		local ok, result, usedLiveFen = runVortexAnalysis(session, positionKey, startFen, moves, currentFen, {}, math.max(value60.RageTime, 1.0), math.max(value60.RageDepth, 30))
		if t2.value11() or value382.reqId ~= requestId then
			return
		end
		if not ok then
			value382.busy = false
			value382.busyKey = nil
			value22("rage err  " .. tostring(result))
			return
		end
		if usedLiveFen then
			value22("rage analysis recovered using current board position")
		end
		if type(result) ~= "table" then
			value382.busy = false
			value382.busyKey = nil
			value22("rage err  invalid engine response")
			return
		end
		if result.terminal ~= nil then
			value382.busy = false
			value382.busyKey = nil
			value22("rage end  " .. tostring(result.terminal))
			return
		end
		local best = result.best
		local rootBest = best
		if type(best) ~= "string" then
			value382.busy = false
			value382.busyKey = nil
			value22("rage err  no best move")
			return
		end
		if not isPositionCurrent(session, positionKey) or not value24(session) then
			value382.busy = false
			value382.busyKey = nil
			return
		end
		local verifyOk, verifiedBest, verifiedResult = pcall(deepVerifyBest, session, positionKey, currentFen, best, value23(session) or 1, function()
			return value382.reqId == requestId
		end)
		if not verifyOk then
			value22("rage deep verify err  " .. tostring(verifiedBest))
			verifiedBest = best
			verifiedResult = nil
		end
		if value382.reqId ~= requestId or not isPositionCurrent(session, positionKey) or not value24(session) then
			if value382.reqId == requestId then
				value382.busy = false
				value382.busyKey = nil
			end
			return
		end
		if type(verifiedBest) == "string" then
			best = verifiedBest
		end
		if type(verifiedResult) == "table" then
			result = verifiedResult
		end
		if best ~= rootBest then
			value22("rage deep  selected " .. tostring(best))
		end
		value382.busy = false
		value382.busyKey = nil
		local san = value33(currentFen or startFen, best)
		local side = value23(session) or 1
		local evaluation = (tonumber(result.score) or 0) * side
		local mate = tonumber(result.mate)
		if mate then
			mate = mate * side
		end
		value382.cache[positionKey] = {
			uci = best,
			key = positionKey,
			san = san
		}
		value332.best = {
			uci = best,
			san = san,
			eval = evaluation,
			mate = mate,
			depth = tonumber(result.depth),
			dt = 0,
			mine = true,
			key = positionKey
		}
		value332.analysedKey = positionKey
		if value60.Arrows then
			value32("rchBest", best, Color3.fromRGB(150, 190, 70), 0.15)
			value30("rchPred")
		end
		value22("rage got  " .. tostring(san))
		value15(session, positionKey)
	end)
end

local value40 = t1.value40
local value41 = nil

function t1.value43()
	if not value60.Ragebot then
		return
	end

	local v280 = value18()
	local v281 = not v280

	if not v281 then
		v281 = v280.over == true

		if not v281 then
			local ucis = v280.ucis

			v281 = type(ucis) ~= "table"
		end
	end

	if v281 then
		return
	end

	local v283 = value25(v280)
	local now2 = os.clock()

	if value24(v280) then
		local kind = v280.kind
		local v286

		if kind == "bot" then
			v286 = false
		else
			v286 = kind ~= "online"
		end

		if v286 then
			return
		end

		if value15(v280, v283) then
			return
		end

		if value382.cache[v283] then
			return
		end

		if value332.busy then
			return
		end

		local preBusy = value382.preBusy

		if preBusy then
			preBusy = value382.preReplyKey == v283
		end

		if preBusy then
			return
		end

		local busy = value382.busy

		if busy then
			busy = value382.busyKey == v283
		end

		if busy then
			return
		end

		if value382.lastReqKey == v283 and now2 - (value382.lastReqAt or 0) < 0.4 then
			return
		end
		value382.lastReqKey = v283
		value382.lastReqAt = now2
		value40(v280, v283)
		return
	else
		if value382.busy and value382.busyKey ~= v283 then
			value382.reqId = value382.reqId + 1
			value382.busy = false
			value382.busyKey = nil
		end
		if not value60.RagePrecompute then
			return
		end

		if value332.busy then
			return
		end

		if value60.PredictOpponent then
			local best = value332.best
			local v291

			if best then
				v291 = best.mine == false

				if v291 then
					v291 = best.key == v283

					if v291 then
						local uci = best.uci

						v291 = type(uci) == "string"
					end
				end
			else
				v291 = best
			end

			if not v291 then
				return
			end
		end

		if value382.preBusy and value382.preKey == v283 then
			return
		end
		if value382.lastPreKey == v283 and now2 - (value382.lastPreAt or 0) < 0.4 then
			return
		end
		value382.lastPreKey = v283
		value382.lastPreAt = now2
		value41(v280, v283)
		return
	end
end

value41 = t1.value41


function t1.value44(p45)
	value60.Auto = p45 and true or false

	if value60.Auto then
		value332.analysedKey = nil
		v94()

		return
	end

	value20()
	value332.analysedKey = nil
	v94()
end

local value43 = t1.value43
local value44 = t1.value44

function t1.value45(p46)
	value60.AutoPlay = p46 and true or false

	if value60.AutoPlay then
		value332.analysedKey = nil
	else
		value332.playAt = nil
		value332.playing = false
		value332.playTries = 0
	end

	v94()
end
local value45 = t1.value45
local value46 = t1.value46

local activeSession = nil
local activePositionKey = nil

function t1.value72()
	local session = value18()
	if not session then
		if activeSession ~= nil then
			activeSession = nil
			activePositionKey = nil
			value20()
			value28()
		end
		return
	end

	if session ~= activeSession then
		activeSession = session
		activePositionKey = nil
		value20()
		value28()
	end

	local positionKey = value25(session)
	if positionKey ~= activePositionKey then
		activePositionKey = positionKey
		value20()
	end

	if session.over == true then
		value332.playAt = nil
		value332.playing = false
		value332.playTries = 0
		return
	end

	local myTurn = value24(session)
	local shouldAnalyse = myTurn and (value60.Auto or value60.AutoPlay) or (not myTurn and value60.PredictOpponent)
	local force = value332.force == true
	local rageBusyForPosition = value382.busy and value382.busyKey == positionKey
	if not rageBusyForPosition and value382.preBusy then
		rageBusyForPosition = value382.preReplyKey == positionKey
	end
	local blockedByRage = myTurn and value60.Ragebot and rageBusyForPosition and not force

	if (shouldAnalyse or force) and not value332.busy and not blockedByRage and (value332.analysedKey ~= positionKey or force) then
		value332.force = nil
		local started = value38(session, myTurn)
		if not started and force then
			value332.force = true
		end
	end

	local best = value332.best
	local rageMovePending = value60.Ragebot and rageBusyForPosition
	local canAutoPlay = myTurn and not rageMovePending and best ~= nil and best.mine == true and best.key == positionKey and (value60.AutoPlay or value332.playAt ~= nil)
	if canAutoPlay then
		if not value332.playAt then
			local minimum = tonumber(value60.PlayMinDelay) or 0.6
			local maximum = math.max(minimum, tonumber(value60.PlayMaxDelay) or 1.8)
			value332.playAt = os.clock() + minimum + math.random() * math.max(0, maximum - minimum)
			value332.playing = true
			value22(("play in %.1fs %s"):format(value332.playAt - os.clock(), tostring(best.san or "")))
		end

		if os.clock() >= value332.playAt and not value332.busy then
			if value37(session, positionKey, best) then
				value22("play moved " .. tostring(best.san or best.uci))
				value332.playAt = nil
				value332.playing = false
				value332.playTries = 0
			else
				value332.playTries = value332.playTries + 1
				if value332.playTries >= 3 then
					value22("play gave up on " .. tostring(best.san or best.uci))
					value332.best = nil
					value332.playAt = nil
					value332.playing = false
					value332.playTries = 0
				else
					value332.playAt = os.clock() + 0.5
				end
			end
		end
	elseif value332.playAt ~= nil then
		local analysisStillRunning = value332.busy and value332.analysedKey == positionKey
		if not analysisStillRunning then
			value332.playAt = nil
			value332.playing = false
			value332.playTries = 0
		end
	end
end

local function clampSetting(key, minimum, maximum, fallback)
	local number = tonumber(value60[key]) or fallback
	value60[key] = math.clamp(number, minimum, maximum)
end

clampSetting("AltDepth", 6, 14, 10)
clampSetting("AltTime", 0.05, 0.5, 0.1)
clampSetting("ServerTime", 1.0, 3.0, 1.0)
clampSetting("ServerDepth", 30, 40, 30)
clampSetting("PlayMinDelay", 0.2, 3, 0.6)
clampSetting("PlayMaxDelay", 0.5, 5, 1.8)
clampSetting("RageTime", 1.0, 3.0, 1.0)
clampSetting("RageDepth", 30, 40, 30)
value60.DeepVerify = value60.DeepVerify ~= false
if value60.PlayMaxDelay < value60.PlayMinDelay then
	value60.PlayMaxDelay = value60.PlayMinDelay
end
local function normalizeKey(key, fallback)
	if typeof(key) == "EnumItem" then
		return key
	end
	if type(key) == "table" then
		key = key[1] or key.Key or key.KeyCode
		if typeof(key) == "EnumItem" then
			return key
		end
	end
	if type(key) == "string" then
		local ok, result = pcall(function()
			return Enum.KeyCode[key]
		end)
		if ok and result then
			return result
		end
	end
	return fallback
end

value60.AutoKey = normalizeKey(value60.AutoKey, Enum.KeyCode.RightControl)
value60.AnalyseKey = normalizeKey(value60.AnalyseKey, Enum.KeyCode.H)
value60.PlayKey = normalizeKey(value60.PlayKey, Enum.KeyCode.P)
value60.RageKey = normalizeKey(value60.RageKey, Enum.KeyCode.R)

local repo = "https://raw.githubusercontent.com/lrexzyq/Crefy/main/"

local function loadCrefyModule(path)
	local source = game:HttpGet(repo .. path)
	if type(source) ~= "string" or source == "" then
		error("Empty response while loading " .. path)
	end
	local chunk, compileError = loadstring(source)
	if type(chunk) ~= "function" then
		error(tostring(compileError or ("Unable to compile " .. path)))
	end
	local ok, module = pcall(chunk)
	if not ok then
		error(tostring(module))
	end
	if type(module) ~= "table" then
		error("Invalid module returned by " .. path)
	end
	return module
end

local libraryOk, Library = pcall(loadCrefyModule, "Library.lua")
if not libraryOk then
	warn("[rochesshelper] Crefy UI failed to load: " .. tostring(Library))
	return
end

local uiTextService = game:GetService("TextService")
Library.GetTextBounds = function(_, text, font, size, width)
	local scale = math.max(0.1, tonumber(Library.DPIScale) or 1)
	local textValue = tostring(text or "")
	local scaledSize = math.max(1, math.floor((tonumber(size) or 14) * scale))
	local scaledWidth = math.max(1, math.floor((tonumber(width) or 320) * scale))
	local measureOk, bounds = pcall(function()
		return uiTextService:GetTextSize(textValue, scaledSize, Enum.Font.Code, Vector2.new(scaledWidth, 100000))
	end)
	if measureOk and bounds then
		return math.ceil(bounds.X / scale), math.ceil(bounds.Y / scale)
	end
	local lineCount = 0
	for line in (textValue .. "\n"):gmatch("(.-)\n") do
		local estimatedWidth = #line * scaledSize * 0.58
		lineCount = lineCount + math.max(1, math.ceil(estimatedWidth / scaledWidth))
	end
	return math.ceil(math.min(#textValue * scaledSize * 0.58, scaledWidth) / scale), math.ceil(math.max(1, lineCount) * scaledSize * 1.2 / scale)
end

local themeManagerOk, ThemeManager = pcall(loadCrefyModule, "addons/ThemeManager.lua")
if not themeManagerOk then
	local themeManagerError = ThemeManager
	ThemeManager = nil
	warn("[rochesshelper] ThemeManager unavailable: " .. tostring(themeManagerError))
end

local saveManagerOk, SaveManager = pcall(loadCrefyModule, "addons/SaveManager.lua")
if not saveManagerOk then
	local saveManagerError = SaveManager
	SaveManager = nil
	warn("[rochesshelper] SaveManager unavailable: " .. tostring(saveManagerError))
end

Library.ForceCheckbox = false
Library.ShowToggleFrameInKeybinds = true

local Window
local Options
local Toggles
local Tabs
local statusLabel
local bestLabel
local alternateLabel
local rageLabel
local logLabel
local runtimeCleaned = false
local heartbeatConnection
local hudLabel

local uiOk, uiError = pcall(function()
	Window = Library:CreateWindow({
		Title = "Rochess Helper",
		Footer = "spaghetti's rochess helper",
		Icon = 95816097006870,
		NotifySide = "Right",
		ShowCustomCursor = true,
		Center = true,
		AutoShow = true,
		Resizable = true,
		MobileButtonsSide = "Right",
		AlwaysOnTop = true
	})
	if not Window then
		error("Crefy did not create a window")
	end
	hudLabel = Library:AddDraggableLabel("Rochess Helper | waiting for a board")
	if not hudLabel or type(hudLabel.SetText) ~= "function" or type(hudLabel.SetVisible) ~= "function" or type(hudLabel.Destroy) ~= "function" then
		error("Crefy draggable HUD is missing required methods")
	end
	hudLabel:SetVisible(value60.ShowHUD == true)
	Options = Library.Options
	Toggles = Library.Toggles
	if type(Options) ~= "table" or type(Toggles) ~= "table" then
		error("Crefy options or toggles table is missing")
	end

	Tabs = {
		Main = Window:AddTab("Main", "user"),
		Ragebot = Window:AddTab("Ragebot", "zap"),
		Log = Window:AddTab("Log", "file-text"),
		["UI Settings"] = Window:AddTab("UI Settings", "settings")
	}

	local MainLeft = Tabs.Main:AddGroupbox({ Side = "Left", Name = "Analysis", Description = "Position analysis and engine controls", IconName = "brain" })
	local MainRight = Tabs.Main:AddGroupbox({ Side = "Right", Name = "Auto Play", Description = "Move timing and hotkeys", IconName = "play" })
	local RageLeft = Tabs.Ragebot:AddGroupbox({ Side = "Left", Name = "Ragebot", Description = "Immediate move execution and reply preparation", IconName = "zap" })
	local RageRight = Tabs.Ragebot:AddGroupbox({ Side = "Right", Name = "Status", Description = "Current game and engine state", IconName = "activity" })
	local LogGroup = Tabs.Log:AddGroupbox({ Side = "Left", Name = "Engine Log", Description = "Recent engine requests and results", IconName = "list" })
	local SettingsLeft = Tabs["UI Settings"]:AddGroupbox({ Side = "Left", Name = "Menu", Description = "Window behaviour and input", IconName = "wrench" })
	local SettingsRight = Tabs["UI Settings"]:AddGroupbox({ Side = "Right", Name = "Overlay", Description = "Floating chess status label", IconName = "monitor" })

	MainLeft:AddToggle("AutoAnalysis", {
		Text = "Auto analyse",
		Tooltip = "Analyse the position whenever it is your turn",
		Default = value60.Auto,
		Callback = function(value)
			value44(value)
		end
	})
	MainLeft:AddToggle("Alternates", {
		Text = "Alternates",
		Tooltip = "Calculate alternative legal moves with the local engine",
		Default = value60.Alternates,
		Callback = function(value)
			value60.Alternates = value == true
			value20()
			v94()
		end
	})
	MainLeft:AddSlider("AlternateDepth", {
		Text = "Alternate depth",
		Default = value60.AltDepth,
		Min = 6,
		Max = 14,
		Rounding = 0,
		Callback = function(value)
			value60.AltDepth = math.clamp(tonumber(value) or 10, 6, 14)
			value20()
			v94()
		end
	})
	MainLeft:AddSlider("AlternateTime", {
		Text = "Alternate think time",
		Default = value60.AltTime,
		Min = 0.05,
		Max = 0.5,
		Rounding = 2,
		Suffix = "s",
		Callback = function(value)
			value60.AltTime = math.clamp(tonumber(value) or 0.1, 0.05, 0.5)
			value20()
			v94()
		end
	})
	MainLeft:AddToggle("PredictOpponent", {
		Text = "Predict opponent",
		Tooltip = "Show the opponent's best move while they think",
		Default = value60.PredictOpponent,
		Callback = function(value)
			value60.PredictOpponent = value == true
			value20()
			if not value60.PredictOpponent then
				value30("rchPred")
			end
			v94()
		end
	})
	MainLeft:AddToggle("MoveArrows", {
		Text = "Move arrows",
		Tooltip = "Draw best-move and alternate arrows on the board",
		Default = value60.Arrows,
		Callback = function(value)
			value60.Arrows = value == true
			if not value60.Arrows then
				value31()
			end
			v94()
		end
	})
	MainLeft:AddToggle("EngineLogging", {
		Text = "Engine logging",
		Tooltip = "Keep recent engine requests and responses in the Log tab",
		Default = value60.LogEngine,
		Callback = function(value)
			value60.LogEngine = value == true
			v94()
		end
	})

	MainRight:AddToggle("AutoPlay", {
		Text = "Auto play",
		Tooltip = "Play the selected best move after a random delay in the selected range",
		Default = value60.AutoPlay,
		Callback = function(value)
			value45(value)
		end
	})
	MainRight:AddSlider("ServerThinkTime", {
		Text = "Server think time",
		Default = value60.ServerTime,
		Min = 1.0,
		Max = 3.0,
		Rounding = 2,
		Suffix = "s",
		Callback = function(value)
			value60.ServerTime = math.clamp(tonumber(value) or 1.0, 1.0, 3.0)
			value20()
			v94()
		end
	})
	MainRight:AddSlider("ServerDepth", {
		Text = "Server depth",
		Default = value60.ServerDepth,
		Min = 30,
		Max = 40,
		Rounding = 0,
		Callback = function(value)
			value60.ServerDepth = math.clamp(tonumber(value) or 30, 30, 40)
			value20()
			v94()
		end
	})
	MainRight:AddSlider("PlayMinDelay", {
		Text = "Minimum play delay",
		Default = value60.PlayMinDelay,
		Min = 0.2,
		Max = 3,
		Rounding = 1,
		Suffix = "s",
		Callback = function(value)
			value60.PlayMinDelay = math.clamp(tonumber(value) or 0.6, 0.2, 3)
			if value60.PlayMaxDelay < value60.PlayMinDelay then
				value60.PlayMaxDelay = value60.PlayMinDelay
				if Options.PlayMaxDelay then
					Options.PlayMaxDelay:SetValue(value60.PlayMaxDelay)
				end
			end
			v94()
		end
	})
	MainRight:AddSlider("PlayMaxDelay", {
		Text = "Maximum play delay",
		Default = value60.PlayMaxDelay,
		Min = 0.5,
		Max = 5,
		Rounding = 1,
		Suffix = "s",
		Callback = function(value)
			local requested = math.clamp(tonumber(value) or 1.8, 0.5, 5)
			value60.PlayMaxDelay = math.max(requested, value60.PlayMinDelay)
			if value60.PlayMaxDelay ~= requested and Options.PlayMaxDelay then
				Options.PlayMaxDelay:SetValue(value60.PlayMaxDelay)
			end
			v94()
		end
	})
	MainRight:AddButton({
		Text = "Analyse now",
		Tooltip = "Request a fresh analysis of the current position",
		Func = function()
			value332.force = true
			value332.analysedKey = nil
			v94()
		end
	})
	MainRight:AddButton({
		Text = "Play best move now",
		Tooltip = "Request analysis if needed, then attempt the best move immediately",
		Func = function()
			value20()
			value332.playAt = 0
			value332.force = true
		end
	})

	local function setToggleValue(index, value, fallback)
		local toggle = Toggles[index]
		if toggle and type(toggle.SetValue) == "function" then
			if toggle.Value ~= value then
				toggle:SetValue(value)
			end
		elseif fallback then
			fallback(value)
		end
	end

	local function addKeyPicker(group, label, index, defaultKey, mode, displayText, onPress, onChange)
		local row = group:AddLabel(label)
		row:AddKeyPicker(index, {
			Default = defaultKey.Name,
			Mode = mode,
			Text = displayText,
			NoUI = false,
			Callback = mode == "Press" and function(state)
				if onPress then
					onPress(state)
				end
			end or nil,
			ChangedCallback = function(newKey)
				local normalized = normalizeKey(newKey, defaultKey)
				if onChange then
					onChange(normalized)
				end
			end
		})
		local option = Options[index]
		if option and type(option.OnChanged) == "function" then
			option:OnChanged(function()
				local current = option.Value
				local normalized = normalizeKey(current, defaultKey)
				if onChange then
					onChange(normalized)
				end
			end)
		end
		if option and onPress and mode == "Toggle" and type(option.OnClick) == "function" then
			option:OnClick(onPress)
		end
	end

	addKeyPicker(MainLeft, "Auto analyse hotkey", "AutoAnalyseKey", value60.AutoKey, "Toggle", "Toggle auto analyse", function()
		setToggleValue("AutoAnalysis", not value60.Auto, value44)
	end, function(key)
		value60.AutoKey = key
		v94()
	end)
	addKeyPicker(MainLeft, "Analyse now hotkey", "AnalyseNowKey", value60.AnalyseKey, "Press", "Analyse current position", function()
		value332.force = true
		value332.analysedKey = nil
	end, function(key)
		value60.AnalyseKey = key
		v94()
	end)
	addKeyPicker(MainRight, "Auto play hotkey", "AutoPlayKey", value60.PlayKey, "Toggle", "Toggle auto play", function()
		setToggleValue("AutoPlay", not value60.AutoPlay, value45)
	end, function(key)
		value60.PlayKey = key
		v94()
	end)

	RageLeft:AddToggle("RagebotEnabled", {
		Text = "Enable ragebot",
		Tooltip = "Immediately commit the engine's best move on your turn",
		Default = value60.Ragebot,
		Risky = true,
		Callback = function(value)
			value46(value)
		end
	})
	RageLeft:AddToggle("RagePrecompute", {
		Text = "Precompute reply",
		Tooltip = "Prepare a reply while the opponent is thinking",
		Default = value60.RagePrecompute,
		Callback = function(value)
			value60.RagePrecompute = value == true
			if not value60.RagePrecompute then
				value382.preBusy = false
				value382.preKey = nil
				value382.preReplyKey = nil
				value382.preId = value382.preId + 1
			end
			v94()
		end
	})
	RageLeft:AddToggle("DeepVerify", {
		Text = "Deep verify strongest move",
		Tooltip = "Used by Auto Analyse and Ragebot: ranks every legal move locally, then checks the top candidates with the server engine before choosing",
		Default = value60.DeepVerify,
		Callback = function(value)
			value60.DeepVerify = value == true
			value20()
			value28()
			v94()
		end
	})
	RageLeft:AddSlider("RageThinkTime", {
		Text = "Rage think time",
		Default = value60.RageTime,
		Min = 1.0,
		Max = 3.0,
		Rounding = 2,
		Suffix = "s",
		Callback = function(value)
			value60.RageTime = math.clamp(tonumber(value) or 1.0, 1.0, 3.0)
			value28()
			v94()
		end
	})
	RageLeft:AddSlider("RageDepth", {
		Text = "Rage depth",
		Default = value60.RageDepth,
		Min = 30,
		Max = 40,
		Rounding = 0,
		Callback = function(value)
			value60.RageDepth = math.clamp(tonumber(value) or 30, 30, 40)
			value28()
			v94()
		end
	})
	addKeyPicker(RageLeft, "Ragebot hotkey", "RagebotKey", value60.RageKey, "Toggle", "Toggle ragebot", function()
		setToggleValue("RagebotEnabled", not value60.Ragebot, value46)
	end, function(key)
		value60.RageKey = key
		v94()
	end)
	RageLeft:AddButton({
		Text = "Clear rage cache",
		Tooltip = "Discard cached moves and pending precomputed replies",
		Func = function()
			value28()
			value22("rage cache cleared")
		end
	})
	RageRight:AddLabel("Ragebot waits for the main server search and, when enabled, verifies the strongest candidates before committing. Precompute prepares that verified reply while the opponent is thinking.", true)

	statusLabel = RageRight:AddLabel("Game: waiting for a board", true)
	bestLabel = RageRight:AddLabel("Best move: none", true)
	alternateLabel = RageRight:AddLabel("Alternates: none", true)
	rageLabel = RageRight:AddLabel("Ragebot: idle", true)
	logLabel = LogGroup:AddLabel("No engine activity yet", true)
	LogGroup:AddButton({
		Text = "Clear log",
		Tooltip = "Clear the in-memory engine log",
		Func = function()
			table.clear(value9)
			v94()
		end
	})
	LogGroup:AddButton({
		Text = "Refresh log",
		Func = function()
			if logLabel then
				logLabel:SetText(table.concat(value9, "\n"))
			end
		end
	})

	SettingsLeft:AddToggle("KeybindMenuOpen", {
		Default = Library.KeybindFrame and Library.KeybindFrame.Visible or false,
		Text = "Open keybind menu",
		Callback = function(value)
			if Library.KeybindFrame then
				Library.KeybindFrame.Visible = value
			end
		end
	})
	SettingsLeft:AddToggle("ShowCustomCursor", {
		Text = "Custom cursor",
		Default = Library.ShowCustomCursor,
		Callback = function(value)
			Library.ShowCustomCursor = value
		end
	})
	SettingsLeft:AddToggle("AlwaysOnTop", {
		Text = "Always on top",
		Default = Window.AlwaysOnTop == true,
		Callback = function(value)
			Window:SetAlwaysOnTop(value)
		end
	})
	SettingsLeft:AddDropdown("NotificationSide", {
		Values = { "Left", "Right" },
		Default = "Right",
		Text = "Notification side",
		Callback = function(value)
			Library:SetNotifySide(value)
		end
	})
	SettingsLeft:AddDropdown("DPIScale", {
		Values = { "50%", "75%", "100%", "125%", "150%", "175%", "200%" },
		Default = "100%",
		Text = "DPI scale",
		Callback = function(value)
			local percentage = tonumber(tostring(value):gsub("%%", ""))
			if percentage then
				Library:SetDPIScale(percentage)
			end
		end
	})
	SettingsLeft:AddSlider("CornerRadius", {
		Text = "Corner radius",
		Default = tonumber(Library.CornerRadius) or 8,
		Min = 0,
		Max = 20,
		Rounding = 0,
		Callback = function(value)
			Window:SetCornerRadius(math.clamp(tonumber(value) or 8, 0, 20))
		end
	})
	SettingsLeft:AddDivider()
	SettingsLeft:AddLabel("Menu hotkey"):AddKeyPicker("MenuKeybind", {
		Default = "RightShift",
		NoUI = true,
		Text = "Toggle menu"
	})
	Library.ToggleKeybind = Options.MenuKeybind
	SettingsLeft:AddButton({
		Text = "Reset menu position",
		Tooltip = "Move the Crefy window back to its initial centered position",
		Func = function()
			if Library.DefaultWindowPosition then
				Window:SetSizePosition(nil, Library.DefaultWindowPosition)
			end
		end
	})
	SettingsLeft:AddButton({
		Text = "Save settings",
		Tooltip = "Save the helper settings file immediately",
		Func = function()
			local saved, saveError = v95()
			if saved then
				value22("settings saved")
			else
				value22("settings save failed: " .. tostring(saveError))
			end
		end
	})
	SettingsLeft:AddButton({
		Text = "Unload",
		Tooltip = "Unload the UI, disconnect events and remove the HUD",
		Func = function()
			if t2.value6.__rchUnload then
				t2.value6.__rchUnload()
			end
		end
	})

	SettingsRight:AddToggle("ShowHUD", {
		Text = "Show floating status HUD",
		Default = value60.ShowHUD,
		Callback = function(value)
			value60.ShowHUD = value == true
			if hudLabel and type(hudLabel.SetVisible) == "function" then
				hudLabel:SetVisible(value60.ShowHUD)
			end
			v94()
		end
	})
	SettingsRight:AddLabel("The floating status label and menu are both managed by Crefy. Use ThemeManager below to change the interface theme.", true)

	if ThemeManager then
		local themeOk, themeError = pcall(function()
			ThemeManager:SetLibrary(Library)
			ThemeManager:SetFolder("RochessHelper")
			ThemeManager:ApplyToTab(Tabs["UI Settings"])
		end)
		if not themeOk then
			warn("[rochesshelper] ThemeManager setup failed: " .. tostring(themeError))
		end
	end

	if SaveManager then
		local saveOk, saveError = pcall(function()
			SaveManager:SetLibrary(Library)
			SaveManager:IgnoreThemeSettings()
			SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
			SaveManager:SetFolder("RochessHelper")
			SaveManager:SetSubFolder(tostring(game.PlaceId))
			SaveManager:BuildConfigSection(Tabs["UI Settings"])
			SaveManager:LoadAutoloadConfig()
		end)
		if not saveOk then
			warn("[rochesshelper] SaveManager setup failed: " .. tostring(saveError))
		end
	end
end)

if not uiOk then
	warn("[rochesshelper] Crefy UI initialization failed: " .. tostring(uiError))
	pcall(function()
		Library:Unload()
	end)
	if hudLabel and type(hudLabel.Destroy) == "function" then
		pcall(function()
			hudLabel:Destroy()
		end)
		hudLabel = nil
	end
	return
end

local function updateUiStatus()
	local session = value18()
	local stateText = "Game: waiting for a board"
	if session then
		if session.over then
			stateText = "Game: finished"
		else
			stateText = value24(session) and "Game: your turn" or "Game: opponent turn"
		end
	end
	if value332.busy then
		stateText = stateText .. " | analysing"
	end
	statusLabel:SetText(stateText)
	local best = value332.best
	if best then
		bestLabel:SetText(string.format("Best move: %s | %s | depth %s", tostring(best.san or best.uci), value34(best.eval, best.mate), tostring(best.depth or "?")))
	else
		bestLabel:SetText("Best move: none")
	end
	local sorted = table.clone(value332.alts)
	table.sort(sorted, function(a, b)
		return (tonumber(a.eval) or 0) > (tonumber(b.eval) or 0)
	end)
	local alternateLines = {}
	for index = 1, math.min(4, #sorted) do
		local item = sorted[index]
		table.insert(alternateLines, string.format("%d. %s (%s)", index, tostring(item.san or item.uci), value34(item.eval, item.mate)))
	end
	alternateLabel:SetText(#alternateLines > 0 and ("Alternates:\n" .. table.concat(alternateLines, "\n")) or "Alternates: none")
	local rageText = "Ragebot: off"
	if value60.Ragebot then
		if value382.busy then
			rageText = "Ragebot: calculating move"
		elseif value382.preBusy then
			rageText = "Ragebot: preparing reply"
		elseif session and not session.over then
			rageText = value24(session) and "Ragebot: armed" or "Ragebot: watching"
		else
			rageText = "Ragebot: idle"
		end
	end
	rageLabel:SetText(rageText)
	if hudLabel then
		local hudLines = { "ROCHESS HELPER" }
		if best then
			local prefix = best.mine == false and "Opponent" or "Best"
			table.insert(hudLines, string.format("%s: %s  %s", prefix, tostring(best.san or best.uci), value34(best.eval, best.mate)))
		else
			table.insert(hudLines, value332.busy and "Engine: thinking" or "Best: waiting")
		end
		if #alternateLines > 0 then
			table.insert(hudLines, "Alt: " .. table.concat(alternateLines, " | "))
		end
		local turnLine = "Game: waiting"
		if session then
			if session.over then
				turnLine = "Game: finished"
			else
				turnLine = value24(session) and "Game: your turn" or "Game: opponent turn"
			end
		end
		table.insert(hudLines, turnLine)
		if value60.Ragebot then
			local rageState = value382.busy and "calculating" or value382.preBusy and "precomputing" or "armed"
			table.insert(hudLines, "Ragebot: " .. rageState)
		end
		pcall(function()
			hudLabel:SetText(table.concat(hudLines, "\n"))
			hudLabel:SetVisible(value60.ShowHUD == true)
		end)
	end
	if value60.LogEngine then
		local first = math.max(1, #value9 - 18 + 1)
		local recent = {}
		for index = first, #value9 do
			table.insert(recent, value9[index])
		end
		logLabel:SetText(#recent > 0 and table.concat(recent, "\n") or "No engine activity yet")
	else
		logLabel:SetText("Engine logging is disabled. Enable it in Main.")
	end
end

local value72 = t1.value72
local lastLogicUpdate = 0
local lastLoopErrors = {}
local function reportLoopError(name, failure)
	local currentTime = os.clock()
	if currentTime - (lastLoopErrors[name] or 0) < 2 then
		return
	end
	lastLoopErrors[name] = currentTime
	local message = name .. " loop error  " .. tostring(failure)
	value22(message)
	warn("[rochesshelper] " .. message)
end
local function heartbeatStep(dt)
	if t2.value11() or runtimeCleaned then
		return
	end
	local rageOk, rageError = pcall(value43)
	if not rageOk then
		reportLoopError("rage", rageError)
	end
	local currentTime = os.clock()
	if currentTime - lastLogicUpdate >= 0.2 then
		lastLogicUpdate = currentTime
		local logicOk, logicError = pcall(value72)
		if not logicOk then
			reportLoopError("logic", logicError)
		end
		if statusLabel then
			local uiOk, uiError = pcall(updateUiStatus)
			if not uiOk then
				reportLoopError("ui", uiError)
			end
		end
	end
	if u91 and currentTime - now > 0.45 then
		local saveOk, saveError = pcall(v95)
		if not saveOk then
			reportLoopError("settings", saveError)
		end
	end
end

heartbeatConnection = RunService.Heartbeat:Connect(heartbeatStep)
v99(function()
	if heartbeatConnection then
		heartbeatConnection:Disconnect()
		heartbeatConnection = nil
	end
end)

local function cleanupRuntime()
	if runtimeCleaned then
		return
	end
	runtimeCleaned = true
	if t2.value6.__rchGen ~= t2.value10 then
		return
	end
	t2.value6.__rchGen = t2.value6.__rchGen + 1
	pcall(value20)
	pcall(value28)
	pcall(v95)
	pcall(value31)
	pcall(value92)
	if hudLabel and type(hudLabel.Destroy) == "function" then
		pcall(function()
			hudLabel:Destroy()
		end)
		hudLabel = nil
	end
	t2.value6.__rchGui = nil
	t2.value6.__rchExtras = nil
	t2.value6.__rchUnload = nil
	print("[rochesshelper] unloaded")
end

local function v742()
	if runtimeCleaned then
		return
	end
	local ok = pcall(function()
		Library:Unload()
	end)
	if not ok or not runtimeCleaned then
		cleanupRuntime()
	end
end

Library:OnUnload(cleanupRuntime)
t2.value6.__rchUnload = v742
t2.value6.__rchExtras = v742
if typeof(Library.ScreenGui) == "Instance" then
	t2.value6.__rchGui = Library.ScreenGui
end

local _G_ = _G

t1.value69 = rawget(_G_, "STATE")

local value69 = t1.value69

t1.value76 = typeof(value69) == "table"
t1.value66 = t1.value76

if t1.value76 then
	local onCleanup = t1.value69.onCleanup
	t1.value66 = typeof(onCleanup) == "function"
end

if t1.value66 then
	t1.value69.onCleanup(function()
		v742()
	end)
end
value22("loaded - Right Shift toggles the Crefy menu")
pcall(value72)
if statusLabel then
	pcall(updateUiStatus)
end
print("[" .. t1.value5 .. "] loaded - " .. t1.value7)
