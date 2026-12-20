--[==[AT:BEGIN hub=doors module=255fd423a1ba version=1.0.0]==]
if not (function()
	local okRun, clean = pcall(function()
		local AT = (function()
--!nonstrict
--[[
	AntiTamper 1.0.0 - passive anti-tamper / anti-instrumentation module for Roblox executor scripts (Luau).

	Paste this file at the very top of any script (or loadstring it first), then:

		local ok = AT.start({
			action   = "halt",                 -- "halt" | "kick" | "crash" | "none" | function(hit, hits)
			onDetect = function(hit) end,      -- called once per new detection
		})
		if not ok then return end              -- tampered while loading

	Inside the protected script use AT.alive() / AT.guard(fn) / AT.spawn(fn) / AT.assertClean().
	It installs NO hooks and wraps NO natives unless you call AT.arm({...}) (opt-in tripwires).
	Run AT.diagnose() once on a clean client: anything it reports there belongs in cfg.ignore.
]]

local AT = { version = "1.0.0" }

------------------------------------------------------------------------------------------------ primitives
local _type, _pcall, _xpcall, _select, _tostring, _tonumber = type, pcall, xpcall, select, tostring, tonumber
local _typeof = typeof or type
local _rawget, _rawequal, _rawlen, _next, _pairs, _ipairs = rawget, rawequal, rawlen, next, pairs, ipairs
local _setmt, _getmt, _newproxy = setmetatable, getmetatable, newproxy
local _unpack, _pack = table.unpack or unpack, table.pack
local _insert, _concat, _sort = table.insert, table.concat, table.sort
local _sub, _find, _fmt, _lower, _match, _gmatch, _rep = string.sub, string.find, string.format, string.lower, string.match, string.gmatch, string.rep
local _clock = os.clock
local _dinfo = debug.info
local _random = math.random
local _task = task

local function try(f, ...)
	local ok, a, b = _pcall(f, ...)
	if ok then return a, b end
	return nil
end
local function isfn(v) return _type(v) == "function" end

local function hex(n)
	local t = {}
	for i = 1, n do t[i] = _fmt("%x", _random(0, 15)) end
	return _concat(t)
end

------------------------------------------------------------------------------------------------ environment
local G = _G
do
	local ok, g = _pcall(function() return getgenv() end)
	if ok and _type(g) == "table" then G = g end
end

-- normal-index lookup in the executor env, then _G; never throws
local function gget(name)
	local ok, v = _pcall(function() return G[name] end)
	if ok and v ~= nil then return v end
	if G ~= _G then
		ok, v = _pcall(function() return _G[name] end)
		if ok then return v end
	end
	return nil
end

-- "string.sub" -> value, starting at root; never throws
local function dig(root, p)
	local cur = root
	for part in _gmatch(p, "[^%.]+") do
		if _type(cur) ~= "table" then return nil end
		local ok, v = _pcall(function() return cur[part] end)
		if not ok then return nil end
		cur = v
	end
	return cur
end

local R -- Roblox's own global table (getrenv)
do
	local gr = gget("getrenv")
	if isfn(gr) then
		local ok, r = _pcall(gr)
		if ok and _type(r) == "table" then R = r end
	end
end

-- executor functions we rely on, captured once
local X = {}
for _, n in _ipairs({
	"iscclosure", "islclosure", "isexecutorclosure", "is_executor_closure", "isourclosure", "is_our_closure",
	"is_synapse_function", "newcclosure", "clonefunction", "hookfunction", "hookmetamethod", "restorefunction",
	"checkcaller", "getgc", "filtergc", "getrawmetatable", "getnamecallmethod", "getconnections", "gethui",
	"cloneref", "compareinstances", "identifyexecutor", "getexecutorname", "request", "http_request",
	"writefile", "readfile", "appendfile", "isfile", "isfolder", "listfiles", "loadstring", "isfunctionhooked",
}) do
	X[n] = gget(n)
end
local iscc, islc, newcc = X.iscclosure, X.islclosure, X.newcclosure
local isxc = X.isexecutorclosure or X.is_executor_closure or X.isourclosure or X.is_our_closure or X.is_synapse_function

-- executor profiles: strictness switches that depend on how an executor is built (each verified live)
--   cleanMeta: the game metatable (__namecall/__index/__newindex) and Remote*/Bindable* methods are plain C closures,
--              so an executor-made closure sitting there is a script's hook, not the executor's own
local PROFILES = { Volt = { cleanMeta = true } }
local profile = {}
do
	local idf = X.identifyexecutor or X.getexecutorname
	local nm = idf and try(idf)
	if _type(nm) == "string" then
		for k, v in _pairs(PROFILES) do
			if _find(nm, k, 1, true) then profile = v end
		end
	end
end

-- calibration results (filled by calibrate())
local cal = { xc = false, renv = false, prefix = false, frames = false, execprefix = true, luanat = false, hooked = false, arity = false, arityexec = false }
local ishooked = X.isfunctionhooked

-- "C" | "L" | nil
local function kindOf(f)
	if not isfn(f) then return nil end
	local c = iscc and try(iscc, f)
	local l = islc and try(islc, f)
	if l == true then return "L" end
	if c == true then return "C" end
	if c == false then return "L" end
	local s = _dinfo and try(_dinfo, f, "s")
	if s == "[C]" then return "C" end
	if s ~= nil then return "L" end
	return nil
end

local function isXC(f)
	return cal.xc and isxc ~= nil and try(isxc, f) == true
end

local function srcOf(f)
	return _dinfo and try(_dinfo, f, "s")
end

------------------------------------------------------------------------------------------------ state / reporting
local S = {
	hits = {}, seen = {}, score = 0, halted = false, tripped = nil, cfg = nil, started = false,
	threads = {}, cov = {}, errs = {}, base = {}, running = false, tokens = {},
}
local W = { hard = 10, soft = 2, info = 0 }

local function ignored(id)
	local ig = S.cfg and S.cfg.ignore
	if not ig then return false end
	for k, v in _pairs(ig) do
		local pat
		if _type(k) == "number" then pat = v elseif v then pat = k end
		if _type(pat) == "string" and _sub(id, 1, #pat) == pat then return true end
	end
	return false
end

local function allowed(id)
	local al = S.cfg and S.cfg.allow
	if not al then return false end
	for k, v in _pairs(al) do
		local pat
		if _type(k) == "number" then pat = v elseif v then pat = k end
		if _type(pat) == "string" and _sub(id, 1, #pat) == pat then return true end
	end
	return false
end

local function cancelThreads()
	if not (_task and _task.cancel) then return end
	for th in _pairs(S.threads) do
		_pcall(_task.cancel, th)
	end
	S.threads = {}
end

local function kick(msg)
	_pcall(function()
		local lp = game:GetService("Players").LocalPlayer
		lp:Kick(msg)
	end)
end

local function respond(h)
	local cfg = S.cfg or {}
	local action = cfg.action
	if action == nil then action = "halt" end
	if action ~= "none" then
		S.halted = true
		S.running = false
		cancelThreads()
	end
	local function act()
		if isfn(action) then
			_pcall(action, h, S.hits)
		elseif action == "kick" then
			kick(cfg.kickMessage or "Session terminated (integrity check).")
		elseif action == "crash" then
			while true do end
		end
	end
	local d = cfg.delay
	if (action == "kick" or action == "crash") and _type(d) == "table" and _task and _task.delay then
		_task.delay(d[1] + (d[2] - d[1]) * _random(), act)
	else
		act()
	end
end

local function fire(h)
	local cfg = S.cfg
	if not cfg then return end
	if cfg.onDetect then _pcall(cfg.onDetect, h, S.hits) end
	if allowed(h.id) then return end
	local limit = cfg.threshold or 10
	if (h.sev == "hard" or S.score >= limit) and not S.tripped then
		S.tripped = h
		respond(h)
	end
end

-- id = "GROUP.name[:detail]"; sev = "hard" | "soft" | "info"
local function report(id, sev, detail)
	if S.confirming then
		S.confirmHits[id] = true
		return
	end
	if ignored(id) then return end
	local ov = S.cfg and S.cfg.severity
	if ov then
		for pat, s in _pairs(ov) do
			if _type(pat) == "string" and _sub(id, 1, #pat) == pat then sev = s end
		end
	end
	local key = id .. "|" .. _tostring(detail)
	if S.seen[key] then return end
	S.seen[key] = true
	local h = { id = id, sev = sev, w = W[sev] or 0, detail = detail, t = _clock() }
	S.hits[#S.hits + 1] = h
	if not allowed(id) then S.score = S.score + h.w end
	fire(h)
end

local function cover(id, status)
	S.cov[id] = status
end

------------------------------------------------------------------------------------------------ name tables
-- Roblox-owned natives: must be C closures, must not be executor closures, must equal getrenv()'s copy.
local NATIVES = {
	"pcall", "xpcall", "tostring", "tonumber", "type", "typeof", "select", "rawget", "rawset", "rawequal", "rawlen",
	"next", "ipairs", "pairs", "unpack", "assert", "setmetatable", "getmetatable",
	"string.len", "string.sub", "string.byte", "string.char", "string.format", "string.gsub", "string.find",
	"string.match", "string.rep", "string.lower", "string.upper", "string.reverse", "string.gmatch", "string.pack",
	"string.unpack", "string.split",
	"table.insert", "table.remove", "table.concat", "table.sort", "table.unpack", "table.pack", "table.create",
	"table.clone", "table.find", "table.move", "table.clear", "table.freeze", "table.isfrozen",
	"math.floor", "math.ceil", "math.abs", "math.max", "math.min", "math.random", "math.sqrt", "math.sin",
	"math.cos", "math.clamp", "math.round", "math.sign", "math.noise",
	"bit32.band", "bit32.bor", "bit32.bxor", "bit32.lshift", "bit32.rshift", "bit32.bnot", "bit32.extract",
	"bit32.replace", "bit32.arshift", "bit32.lrotate", "bit32.rrotate", "bit32.countlz", "bit32.countrz", "bit32.btest",
	"buffer.create", "buffer.fromstring", "buffer.tostring", "buffer.len", "buffer.copy", "buffer.fill",
	"buffer.readu8", "buffer.readu16", "buffer.readu32", "buffer.readi8", "buffer.readi16", "buffer.readi32",
	"buffer.readf32", "buffer.readf64", "buffer.readstring", "buffer.writeu8", "buffer.writeu16", "buffer.writeu32",
	"buffer.writei8", "buffer.writei16", "buffer.writei32", "buffer.writef32", "buffer.writef64", "buffer.writestring",
	"utf8.char", "utf8.codepoint", "utf8.len", "utf8.offset",
	"os.time", "os.clock", "os.date", "os.difftime",
	"coroutine.create", "coroutine.resume", "coroutine.wrap", "coroutine.status", "coroutine.close",
	"coroutine.running", "coroutine.isyieldable",
	"debug.info", "debug.traceback",
}
-- executors legitimately cloak these two; a hit is only worth a soft score
local SOFT_NATIVE = { ["debug.info"] = true, ["debug.traceback"] = true }

-- natives that raise an error when called with zero arguments (verified under luau.exe) -> relation / frame probes
local ERRORING = {
	"pcall", "xpcall", "tostring", "tonumber", "type", "typeof", "select", "rawget", "rawset", "rawequal", "rawlen",
	"next", "ipairs", "pairs", "unpack", "assert", "setmetatable", "getmetatable",
	"string.len", "string.sub", "string.byte", "string.format", "string.gsub", "string.find", "string.match",
	"string.rep", "string.lower", "string.upper", "string.reverse", "string.gmatch", "string.pack", "string.unpack",
	"table.insert", "table.remove", "table.concat", "table.sort", "table.unpack", "table.create", "table.clone",
	"table.find", "table.move", "table.clear", "table.freeze", "table.isfrozen",
	"math.floor", "math.ceil", "math.abs", "math.max", "math.min", "math.sqrt", "math.sin", "math.cos", "math.clamp",
	"math.round", "math.sign", "math.noise",
	"bit32.lshift", "bit32.rshift", "bit32.bnot", "bit32.extract", "bit32.replace", "bit32.arshift",
	"bit32.lrotate", "bit32.rrotate", "bit32.countlz", "bit32.countrz",
	"buffer.create", "buffer.fromstring", "buffer.tostring", "buffer.len", "buffer.copy", "buffer.fill",
	"buffer.readu8", "buffer.readu32", "buffer.readi8", "buffer.readf64", "buffer.readstring", "buffer.writeu8",
	"buffer.writeu32", "buffer.writestring",
	"utf8.codepoint", "utf8.len", "utf8.offset", "os.difftime",
	"coroutine.create", "coroutine.resume", "coroutine.wrap", "coroutine.status", "coroutine.close",
}

-- executor-provided API
local EXEC_APIS = {
	"loadstring", "request", "http_request", "syn.request", "http.request", "getgc", "filtergc", "hookfunction",
	"hookmetamethod", "newcclosure", "clonefunction", "restorefunction", "checkcaller", "getrenv", "getgenv",
	"getrawmetatable", "setrawmetatable", "setreadonly", "isreadonly", "getnamecallmethod", "setnamecallmethod",
	"writefile", "readfile", "appendfile", "isfile", "isfolder", "makefolder", "listfiles", "delfile", "delfolder",
	"decompile", "getscriptbytecode", "getscripthash", "getscriptclosure", "getsenv", "getcallingscript",
	"getconnections", "firesignal", "getnilinstances", "getinstances", "getloadedmodules", "getrunningscripts",
	"getscripts", "debug.getupvalue", "debug.getupvalues", "debug.getconstant", "debug.getconstants",
	"debug.getproto", "debug.getprotos", "debug.getstack", "debug.getinfo", "debug.setupvalue", "debug.setconstant",
	"identifyexecutor", "getexecutorname", "queue_on_teleport", "WebSocket.connect", "cloneref", "compareinstances",
	"gethui", "setthreadidentity", "getthreadidentity", "isexecutorclosure", "iscclosure", "islclosure",
}
local CRIT = {}
for _, n in _ipairs({
	"loadstring", "request", "getgc", "filtergc", "hookfunction", "hookmetamethod", "getrawmetatable",
	"writefile", "readfile", "appendfile", "decompile", "getscriptbytecode", "debug.getupvalues",
	"getconnections", "newcclosure", "clonefunction",
}) do
	CRIT[n] = true
end

-- executor APIs that raise on zero arguments and have no side effect before the argument check
local ERRORING_EXEC = {
	"loadstring", "writefile", "readfile", "appendfile", "isfile", "isfolder", "makefolder", "listfiles", "delfile",
	"request", "http_request", "syn.request", "http.request", "hookfunction", "hookmetamethod", "newcclosure",
	"clonefunction", "getrawmetatable", "setreadonly", "decompile", "getscriptbytecode", "getconnections",
	"firesignal", "cloneref", "compareinstances", "isexecutorclosure", "iscclosure", "islclosure",
	"debug.getupvalues", "debug.getconstants", "debug.getprotos", "debug.getstack", "debug.getupvalue",
	"debug.setupvalue",
}

local LIBS = { "string", "table", "math", "bit32", "buffer", "utf8", "os", "coroutine", "debug" }

-- none-vs-nil fidelity: natives raise "missing argument" for f() and "invalid argument ... got nil" for f(nil)
-- (verified under luau.exe and on Volt 1.3.21.3). A wrapper with fixed parameters (function(src, chunkname, ...)) turns
-- f() into f(nil, nil): the two outcomes collapse (A) or the zero-argument error disappears (B).
local ARITY_A = {
	"select", "rawget", "rawset", "rawequal", "next", "ipairs", "pairs", "unpack", "assert", "setmetatable",
	"string.len", "string.sub", "string.byte", "string.format", "string.gsub", "string.find", "string.match", "string.rep",
	"string.lower", "string.upper", "string.reverse", "string.gmatch", "string.pack", "string.unpack",
	"table.insert", "table.remove", "table.concat", "table.sort", "table.unpack", "table.create", "table.clone",
	"table.find", "table.move", "table.clear", "table.freeze", "table.isfrozen",
	"math.floor", "math.ceil", "math.abs", "math.max", "math.min", "math.sqrt", "math.sin", "math.cos", "math.clamp",
	"math.round", "math.sign", "math.noise",
	"bit32.bnot", "bit32.extract", "bit32.replace", "bit32.arshift", "bit32.countlz", "bit32.countrz",
	"buffer.create", "buffer.fromstring", "buffer.tostring", "buffer.len", "buffer.copy", "buffer.fill",
	"buffer.readu8", "buffer.readu32", "buffer.readi8", "buffer.readf64", "buffer.readstring", "buffer.writeu8",
	"buffer.writeu32", "buffer.writestring",
	"utf8.codepoint", "utf8.len", "utf8.offset", "os.difftime",
	"coroutine.create", "coroutine.resume", "coroutine.wrap", "coroutine.status", "coroutine.close",
}
local ARITY_B = { "pcall", "tostring", "tonumber", "type", "typeof", "getmetatable" }
-- executor natives (group-calibrated: only used when most of them distinguish none from nil on this executor)
local ARITY_CRIT = {}
for _, n in _ipairs({ "loadstring", "request", "http_request", "writefile", "appendfile", "readfile", "hookfunction", "hookmetamethod", "newcclosure", "clonefunction" }) do
	ARITY_CRIT[n] = true
end
local ARITY_EXEC = {
	"loadstring", "writefile", "readfile", "appendfile", "isfile", "isfolder", "makefolder", "listfiles", "delfile",
	"request", "http_request", "hookfunction", "hookmetamethod", "newcclosure", "clonefunction", "setreadonly",
	"decompile", "isexecutorclosure", "iscclosure", "islclosure", "debug.getstack",
}

local function splitPath(p)
	return _match(p, "^([%w_]+)%.(.+)$")
end

-- value of a native / exec API as seen by the script right now (never throws)
local function liveFn(p)
	local root, rest = splitPath(p)
	if root then return dig(gget(root), rest) end
	return gget(p)
end

local function renvFn(p)
	if not R then return nil end
	local root, rest = splitPath(p)
	if root then
		local lib = try(function() return R[root] end)
		if _type(lib) ~= "table" then return nil end
		return dig(lib, rest)
	end
	return try(function() return R[p] end)
end

------------------------------------------------------------------------------------------------ K01 / K02: closure kinds
local function chkNativeKinds()
	for _, p in _ipairs(NATIVES) do
		local f = liveFn(p)
		if isfn(f) then
			local why = {}
			local k = kindOf(f)
			if k == "L" then why[#why + 1] = "lua closure" end
			if isXC(f) then why[#why + 1] = "executor closure" end
			local s = srcOf(f)
			if k ~= "L" and s ~= nil and s ~= "[C]" then why[#why + 1] = "source " .. _tostring(s) end
			if cal.renv then
				local rf = renvFn(p)
				if isfn(rf) and rf ~= f then why[#why + 1] = "differs from getrenv" end
			end
			if #why > 0 then
				report("KIND.native:" .. p, SOFT_NATIVE[p] and "soft" or "hard", _concat(why, ", "))
			end
		end
	end
end

local function chkExecKinds()
	if cal.luanat then return end
	for _, p in _ipairs(EXEC_APIS) do
		local f = liveFn(p)
		if isfn(f) and kindOf(f) == "L" then
			report("KIND.exec:" .. p, CRIT[p] and "hard" or "soft", "lua closure in place of an executor native")
		end
	end
end

------------------------------------------------------------------------------------------------ HOOK.fn: isfunctionhooked
local function chkHooked()
	if not cal.hooked then return end
	local function one(p)
		local f = liveFn(p)
		if isfn(f) and try(ishooked, f) == true then
			report("HOOK.fn:" .. p, SOFT_NATIVE[p] and "soft" or "hard", "isfunctionhooked() reports a hook on this function")
		end
	end
	for _, p in _ipairs(NATIVES) do one(p) end
	for _, p in _ipairs(EXEC_APIS) do one(p) end
end

------------------------------------------------------------------------------------------------ ARITY: none-vs-nil fidelity
-- "ok" | "swallow" (an expected error did not happen) | "same" (f() and f(nil) are indistinguishable)
local function arityState(f, zeroOnly)
	local ok0, m0 = _pcall(f)
	if zeroOnly then
		if ok0 then return "swallow" end
		return "ok"
	end
	local ok1, m1 = _pcall(f, nil)
	if ok0 or ok1 then return "swallow" end
	if m0 == m1 then return "same" end
	return "ok"
end

local function chkArity()
	local bad, tot, list = 0, 0, {}
	for _, p in _ipairs(ARITY_A) do
		local f = liveFn(p)
		if isfn(f) and kindOf(f) == "C" then
			tot = tot + 1
			local s = arityState(f, false)
			if s ~= "ok" then bad = bad + 1 list[#list + 1] = { p, s } end
		end
	end
	for _, p in _ipairs(ARITY_B) do
		local f = liveFn(p)
		if isfn(f) and kindOf(f) == "C" then
			tot = tot + 1
			local s = arityState(f, true)
			if s ~= "ok" then bad = bad + 1 list[#list + 1] = { p, s } end
		end
	end
	-- a quarter misbehaving = this executor reshapes natives itself, not a hook signal
	cal.arity = tot >= 20 and (bad / tot) < 0.25
	if cal.arity then
		for _, e in _ipairs(list) do
			report("ARITY.native:" .. e[1], "hard", "f() and f(nil) are not told apart (" .. e[2] .. "): wrapper with fixed parameters")
		end
	end
	cover("probe.arity", cal.arity and "ok" or "blind")
	if cal.luanat then return end
	local etot, good, elist = 0, 0, {}
	for _, p in _ipairs(ARITY_EXEC) do
		local f = liveFn(p)
		if isfn(f) and kindOf(f) == "C" then
			etot = etot + 1
			local s = arityState(f, false)
			if s == "ok" then good = good + 1 else elist[#elist + 1] = { p, s } end
		end
	end
	cal.arityexec = etot >= 8 and (good / etot) >= 0.6
	if cal.arityexec then
		for _, e in _ipairs(elist) do
			report("ARITY.exec:" .. e[1], ARITY_CRIT[e[1]] and "hard" or "soft", "f() and f(nil) are not told apart (" .. e[2] .. "): wrapper with fixed parameters")
		end
	end
	cover("probe.arity-exec", cal.arityexec and "ok" or "blind")
end

------------------------------------------------------------------------------------------------ SWAP: replaced after start
local function captureBase()
	local list = {}
	for _, p in _ipairs(NATIVES) do list[#list + 1] = { key = p, crit = true, get = function() return liveFn(p) end } end
	for _, p in _ipairs(EXEC_APIS) do list[#list + 1] = { key = p, crit = CRIT[p], get = function() return liveFn(p) end } end
	for _, l in _ipairs(LIBS) do list[#list + 1] = { key = "lib:" .. l, crit = true, get = function() return gget(l) end } end
	for _, e in _ipairs(list) do e.val = e.get() end
	S.base.list = list
end

local function chkSwap()
	local list = S.base.list
	if not list then return end
	for _, e in _ipairs(list) do
		local cur = e.get()
		if cur ~= e.val then
			if e.val == nil then
				report("SWAP.appeared:" .. e.key, "soft", "global appeared after the module started (fabricated shim?)")
			else
				report("SWAP:" .. e.key, e.crit and "hard" or "soft", "global replaced after the module started")
			end
		end
	end
end

------------------------------------------------------------------------------------------------ probes
local _error = error

-- 1) error-position relation.
--    luaL_where() prefixes "src:line:" for the Lua function that CALLED the erroring native.
--    pcall(f) -> caller is C -> no prefix.  viaLua(f) -> prefix of viaLua.  A Lua hook between caller and native
--    puts the HOOK's prefix on both messages, so  via == prefix .. direct  breaks.
--    KEEP viaLua ON ONE LINE: its prefix is read with debug.info(1, "sl") on the same line as the call.
local VS, VL
local function viaLua(f, ...) VS, VL = _dinfo(1, "sl") local a, b, c = f(...) return a, b, c end

local function relation(f, ...)
	local okD, mD = _pcall(f, ...)
	local okV, mV = _pcall(viaLua, f, ...)
	if VS == nil then return "noinfo" end
	if okD or okV then return "noerr" end
	if _type(mD) ~= "string" or _type(mV) ~= "string" then return "nonstring" end
	local pre = VS .. ":" .. _tostring(VL) .. ": "
	if mV == pre .. mD then return "clean" end
	if mV == mD then return "wrapped" end
	return "diff"
end

-- 2) frames seen by an xpcall handler: [native C][xpcall C][probe]; a Lua hook adds an L frame in between.
local FR
local function frameHandler(e)
	local t, l = {}, 2
	while l < 40 do
		local s, fn = _dinfo(l, "sf")
		if s == nil then break end
		t[#t + 1] = { s = s, f = fn }
		l = l + 1
	end
	FR = t
	return e
end
local frameProbe
frameProbe = function(f, ...)
	FR = nil
	_xpcall(f, frameHandler, ...)
	return FR
end
local function frameClean(t)
	return t ~= nil and #t >= 3 and t[1].s == "[C]" and t[2].s == "[C]" and t[3].f == frameProbe
end

-- 3) frames seen from inside a callback the native invokes: [native C][probe]
local CB
local function cbSnap()
	local t, l = {}, 3
	while l < 40 do
		local s, fn = _dinfo(l, "sf")
		if s == nil then break end
		t[#t + 1] = { s = s, f = fn }
		l = l + 1
	end
	CB = t
end
local CBP = {
	["pcall"] = function(f) f(function() cbSnap() end) end,
	["xpcall"] = function(f) f(function() cbSnap() end, function() end) end,
	["string.gsub"] = function(f) f("a", "a", function() cbSnap() return "a" end) end,
	["table.sort"] = function(f) f({ 2, 1 }, function(a, b) cbSnap() return a < b end) end,
	["tostring"] = function(f) f(_setmt({}, { __tostring = function() cbSnap() return "x" end })) end,
	["string.format"] = function(f) f("%s", _setmt({}, { __tostring = function() cbSnap() return "x" end })) end,
}

-- 4) Roblox method / index path (only when a real DataModel exists).
--    Engine-raised errors ("Argument 1 missing or nil", "X is not a valid member of ...") carry NO script position
--    (verified live), so the error text cannot be used here. Frames can: clean = [native C ...][probe], a Lua hook
--    (possibly wrapped by newcclosure) puts a non-C frame between the engine and the probe.
local NF
local function ncHandler(e)
	local t, l = {}, 2
	while l < 40 do
		local s, fn = _dinfo(l, "sf")
		if s == nil then break end
		t[#t + 1] = { s = s, f = fn }
		l = l + 1
	end
	NF = t
	return e
end
local function nc1() local r = game:FindFirstChild() return r end
local function nc2() local r = game:GetService() return r end
local function nc3() local r = game:IsA() return r end
local IXKEY = "m" .. hex(10)
local function ix1() local r = game[IXKEY] return r end
local function hasGame()
	return _typeof(game) == "Instance"
end
-- true = a Lua frame sits between the engine and the probe, false = clean, nil = inconclusive (no error / no frames)
local function luaFrameBelow(fn)
	NF = nil
	_xpcall(fn, ncHandler)
	local t = NF
	if t == nil then return nil end
	local at
	for i = 1, #t do
		if t[i].f == fn then at = i break end
	end
	if at == nil or at == 1 then return nil end
	for i = 1, at - 1 do
		if t[i].s ~= "[C]" then return true end
	end
	return false
end

------------------------------------------------------------------------------------------------ calibration
local function calibrate()
	-- isexecutorclosure must say true for our own closures and false for most Roblox natives, else ignore it
	cal.xc = false
	if isxc then
		local a = try(isxc, function() end)
		local c = true
		if newcc then
			local w = try(newcc, function() end)
			if isfn(w) then c = try(isxc, w) == true end
		end
		local n, f = 0, 0
		for _, p in _ipairs({ "string.format", "math.floor", "table.concat", "bit32.band", "coroutine.status", "os.time", "rawlen", "type", "select" }) do
			local fn = liveFn(p)
			if isfn(fn) then
				n = n + 1
				if try(isxc, fn) == false then f = f + 1 end
			end
		end
		cal.xc = (a == true) and c and n > 0 and (f / n) >= 0.8
	end

	-- getrenv() copies must match the live globals for most natives, else identity vs renv is meaningless
	cal.renv = false
	if R then
		local n, same = 0, 0
		for i = 1, #NATIVES do
			local p = NATIVES[i]
			local f, rf = liveFn(p), renvFn(p)
			if isfn(f) and isfn(rf) then
				n = n + 1
				if f == rf then same = same + 1 end
			end
		end
		cal.renv = n >= 10 and (same / n) >= 0.8
	end

	-- executors that implement many natives in Lua: kind checks on executor APIs would be noise
	local present, lua = 0, 0
	for _, p in _ipairs(EXEC_APIS) do
		local f = liveFn(p)
		if isfn(f) then
			present = present + 1
			if kindOf(f) == "L" then lua = lua + 1 end
		end
	end
	cal.luanat = present >= 8 and (lua / present) > 0.25

	-- the probes must be able to see a synthetic Lua hook, and a clean reference must look clean
	cal.prefix, cal.frames = false, false
	if _dinfo then
		local okc, mc = _pcall(viaLua, _error, "ctl")
		local ctl = (not okc) and VS ~= nil and mc == VS .. ":" .. _tostring(VL) .. ": ctl"
		local refs, clean = { "rawlen", "string.rep", "buffer.len", "table.insert" }, 0
		for _, p in _ipairs(refs) do
			local f = liveFn(p)
			if isfn(f) and relation(f) == "clean" then clean = clean + 1 end
		end
		local base = liveFn("rawlen")
		local wrapper = function(...) return base(...) end
		local wr = isfn(base) and relation(wrapper) or nil
		cal.prefix = ctl and clean >= 2 and wr == "wrapped"
		-- executor natives: positions in their errors are only a usable signal if most of them carry one
		local nclean, nother = 0, 0
		for _, p in _ipairs(ERRORING_EXEC) do
			local f = liveFn(p)
			if isfn(f) and kindOf(f) == "C" then
				local st = relation(f)
				if st == "clean" then nclean = nclean + 1 elseif st == "wrapped" or st == "diff" then nother = nother + 1 end
			end
		end
		cal.execprefix = cal.prefix and nclean >= 4 and (nclean / (nclean + nother)) >= 0.6
		if isfn(base) then
			cal.frames = frameClean(frameProbe(base)) and not frameClean(frameProbe(wrapper))
		end
	end
	-- isfunctionhooked: sane unless it says "hooked" for most of a sample of natives nobody legitimately hooks
	cal.hooked = false
	if ishooked then
		local n, t = 0, 0
		for _, p in _ipairs({ "string.format", "math.floor", "table.concat", "bit32.band", "coroutine.status", "os.time", "rawlen", "type", "select", "string.sub", "table.insert", "buffer.len" }) do
			local fn = liveFn(p)
			if isfn(fn) then
				local ok, r = _pcall(ishooked, fn)
				if ok and _type(r) == "boolean" then
					n = n + 1
					if r then t = t + 1 end
				end
			end
		end
		cal.hooked = n >= 6 and (t / n) < 0.5
	end
	cover("kind.isfunctionhooked", cal.hooked and "ok" or "blind")
	cover("probe.prefix", cal.prefix and "ok" or "blind")
	cover("probe.frames", cal.frames and "ok" or "blind")
	cover("kind.isexecutorclosure", cal.xc and "ok" or "blind")
	cover("kind.renv", cal.renv and "ok" or "blind")
end

------------------------------------------------------------------------------------------------ probe checks
local function probeSet(paths, label, hardNoErr)
	local usePrefix = cal.prefix and (label ~= "exec" or cal.execprefix)
	for _, p in _ipairs(paths) do
		local f = liveFn(p)
		if isfn(f) and kindOf(f) == "C" then
			local why = {}
			if usePrefix then
				local st = relation(f)
				if st == "wrapped" or st == "diff" then why[#why + 1] = "error position (" .. st .. ")" end
				if st == "noerr" and hardNoErr then why[#why + 1] = "zero-arg call did not raise" end
			end
			if cal.frames then
				local t = frameProbe(f)
				if t ~= nil and not frameClean(t) then why[#why + 1] = "extra Lua frame" end
			end
			if #why > 0 then
				report("STACK." .. label .. ":" .. p, "hard", _concat(why, ", "))
			end
		end
	end
end

local function chkProbes()
	probeSet(ERRORING, "native", false)
	if not cal.luanat then probeSet(ERRORING_EXEC, "exec", false) end
	if cal.frames then
		for p, run in _pairs(CBP) do
			local f = liveFn(p)
			if isfn(f) and kindOf(f) == "C" then
				CB = nil
				_pcall(run, f)
				if CB ~= nil and not (#CB >= 2 and CB[1].s == "[C]" and CB[2].f == run) then
					report("STACK.callback:" .. p, "hard", "callback frames: extra Lua frame around the native")
				end
			end
		end
	end
	if hasGame() and cal.frames then
		local bad, n = 0, 0
		for _, fn in _ipairs({ nc1, nc2, nc3 }) do
			local r = luaFrameBelow(fn)
			if r ~= nil then
				n = n + 1
				if r then bad = bad + 1 end
			end
		end
		if n >= 2 and bad >= 2 then
			report("STACK.namecall", "hard", "Lua frame between game:Method() and the engine (__namecall hooked)")
		end
		if luaFrameBelow(ix1) == true then
			report("STACK.index", "hard", "Lua frame between game.<member> and the engine (__index hooked)")
		end
	end
end

local function chkLoadstring()
	local ls = gget("loadstring")
	if not isfn(ls) then
		cover("LOAD.loadstring", "skip")
		return
	end
	local name = "=" .. hex(10)
	local ok, fn = _pcall(ls, "return ...", name)
	if not (ok and isfn(fn)) then
		cover("LOAD.loadstring", "skip")
		return
	end
	cover("LOAD.loadstring", "ok")
	if kindOf(fn) ~= "L" then
		report("LOAD.returned-not-lua", "hard", "loadstring returned a non-Lua closure")
	end
	local s = srcOf(fn)
	if s ~= nil and s ~= _sub(name, 2) and s ~= name then
		report("LOAD.chunkname", "soft", "compiled chunk reports source " .. _tostring(s))
	end
	local ok2, r = _pcall(fn, 7)
	if not (ok2 and r == 7) then
		report("LOAD.passthrough", "hard", "compiled chunk does not return its argument")
	end
end

------------------------------------------------------------------------------------------------ tool signatures
-- globals / keys that the tools we use (and the usual spies) leave behind
local TOOL_GLOBALS = {
	{ id = "cobalt", keys = { "Cobalt", "CobaltInitialized", "CobaltAutoExecuted", "COBALT_LATEST_URL" } },
	{ id = "simplespy", keys = { "SimpleSpyExecuted", "SimpleSpyShutdown", "SimpleSpy" } },
	{ id = "hydroxide", keys = { "Hydroxide" } },
	{ id = "mcp", keys = {
		"MCP_Loaded", "BridgeURL", "bridgeurl", "MCP_ClientSessionId", "MCP_ClientIdentityKey",
		"MCP_ScriptMappingWorkers", "MCP_FailedScriptResyncInterval", "MCP_FailedScriptResyncBatchSize",
		"DisableInitialScriptDecompMapping",
	} },
	{ id = "dumper", keys = {
		"__LM_DUMPER", "__SLEEPY_FILL", "__SLEEPY_KB3", "__SLEEPY_LIVE_N3", "ChilliDump_Snapshot",
		"BB_LOG", "BB_MON", "BB_MON2", "BB_IN",
	} },
}
local TOOL_PATTERNS = { "^__LM", "^__SLEEPY", "^MCP_", "^Cobalt", "^SimpleSpy", "^ChilliDump", "^BB_MON", "^LM_Dump" }
local KNOWN_KEYS = {}
for _, grp in _ipairs(TOOL_GLOBALS) do
	for _, k in _ipairs(grp.keys) do KNOWN_KEYS[k] = true end
end

local function chkToolGlobals()
	local sh = try(function() return shared end)
	for _, grp in _ipairs(TOOL_GLOBALS) do
		for _, k in _ipairs(grp.keys) do
			local v = try(function() return _rawget(G, k) end)
			if v == nil and G ~= _G then v = try(function() return _rawget(_G, k) end) end
			if v == nil and _type(sh) == "table" then v = try(function() return _rawget(sh, k) end) end
			if v ~= nil then
				if grp.id == "cobalt" and k == "CobaltInitialized" and v == false then
					report("TOOL.cobalt-residue:" .. k, "soft", "Cobalt was loaded earlier in this session and unloaded (flag left behind)")
				else
					report("TOOL." .. grp.id .. ":" .. k, "hard", "global left by " .. grp.id .. " (" .. _typeof(v) .. ")")
				end
			end
		end
	end
	-- anything else that looks like one of our tool flags
	local ok = _pcall(function()
		local n = 0
		for k in _next, G do
			n = n + 1
			if n > 20000 then break end
			if _type(k) == "string" and not KNOWN_KEYS[k] then
				for _, pat in _ipairs(TOOL_PATTERNS) do
					if _find(k, pat) then
						report("TOOL.pattern:" .. k, "hard", "global matches tool pattern " .. pat)
						break
					end
				end
			end
		end
	end)
	cover("TOOL.globals", ok and "ok" or "skip")
end

------------------------------------------------------------------------------------------------ GUI scan (spy windows)
local GUI_HARD = { "^cobalt", "simplespy", "remote ?spy", "turtle ?spy", "hydroxide", "^rspy", "^spy ?x" }
local GUI_SOFT = { "^sonner$", "^dex", "dark ?dex", "^infiniteyield", "^remote ?event ?logger" }

local function guiRoots()
	local roots = {}
	local gh = X.gethui and try(X.gethui)
	if gh then roots[#roots + 1] = gh end
	if hasGame() then
		local cg = try(function() return game:GetService("CoreGui") end)
		if cg then roots[#roots + 1] = cg end
		local pg = try(function() return game:GetService("Players").LocalPlayer.PlayerGui end)
		if pg then roots[#roots + 1] = pg end
	end
	return roots
end

local function chkGui()
	local n = 0
	for _, root in _ipairs(guiRoots()) do
		local kids = try(function() return root:GetChildren() end)
		if _type(kids) == "table" then
			for _, k in _ipairs(kids) do
				n = n + 1
				local nm = try(function() return k.Name end)
				if _type(nm) == "string" then
					local low = _lower(nm)
					for _, pat in _ipairs(GUI_HARD) do
						if _find(low, pat) then report("SPY.gui:" .. nm, "hard", "spy window '" .. nm .. "' in " .. _tostring(try(function() return root.Name end))) end
					end
					for _, pat in _ipairs(GUI_SOFT) do
						if _find(low, pat) then report("SPY.gui:" .. nm, "soft", "tool window '" .. nm .. "'") end
					end
				end
			end
		end
	end
	cover("SPY.gui", n > 0 and "ok" or "skip")
end

------------------------------------------------------------------------------------------------ metamethod / remote method kinds
local MM_NAMES = { "__namecall", "__index", "__newindex" }
local RM_LIST = {
	{ "RemoteEvent", "FireServer" }, { "UnreliableRemoteEvent", "FireServer" }, { "RemoteFunction", "InvokeServer" },
	{ "BindableEvent", "Fire" }, { "BindableFunction", "Invoke" },
}

-- strong = a Lua closure / odd source sits in a native slot; weak = merely an executor-made C closure
-- (executors install their own __namecall/__index hooks for game:HttpGet etc., so weak alone proves nothing)
local function fnProblems(f)
	local strong, weak = {}, {}
	local k = kindOf(f)
	if k == "L" then strong[#strong + 1] = "lua closure" end
	local s = srcOf(f)
	if k ~= "L" and s ~= nil and s ~= "[C]" then strong[#strong + 1] = "source " .. _tostring(s) end
	if cal.hooked and try(ishooked, f) == true then strong[#strong + 1] = "isfunctionhooked" end
	if isXC(f) then weak[#weak + 1] = "executor closure" end
	return strong, weak
end

local function captureHookables()
	local b = { mm = {}, rm = {}, sig = nil, inst = {} }
	if X.getrawmetatable and hasGame() then
		local mt = try(X.getrawmetatable, game)
		if _type(mt) == "table" then
			for _, k in _ipairs(MM_NAMES) do b.mm[k] = try(function() return _rawget(mt, k) end) end
		end
		local sg = try(function() return game.ChildAdded end)
		local smt = sg ~= nil and try(X.getrawmetatable, sg) or nil
		if _type(smt) == "table" then b.sig = try(function() return _rawget(smt, "__index") end) end
	end
	if hasGame() then
		for _, e in _ipairs(RM_LIST) do
			local inst = try(function() return Instance.new(e[1]) end)
			if inst then
				b.inst[e[1] .. "." .. e[2]] = inst -- kept for the watchdog: no Instance.new on every scan
				b.rm[e[1] .. "." .. e[2]] = try(function() return inst[e[2]] end)
			end
		end
	end
	S.base.hook = b
end

local function judge(id, label, f, was, weakSev)
	local strong, weak = fnProblems(f)
	if was ~= nil and f ~= was then strong[#strong + 1] = "replaced after start" end
	if #strong > 0 then
		for _, w in _ipairs(weak) do strong[#strong + 1] = w end
		report(id, "hard", label .. ": " .. _concat(strong, ", "))
	elseif #weak > 0 then
		report(id, weakSev, label .. ": " .. _concat(weak, ", "))
	end
end

local function chkHookables()
	local b = S.base.hook
	if not b then return end
	if X.getrawmetatable and hasGame() then
		local mt = try(X.getrawmetatable, game)
		if _type(mt) == "table" then
			for _, k in _ipairs(MM_NAMES) do
				local f = try(function() return _rawget(mt, k) end)
				if isfn(f) then judge("HOOK.metamethod:" .. k, "game metatable " .. k, f, b.mm[k], profile.cleanMeta and "hard" or "soft") end
			end
		end
		if isfn(b.sig) then
			local sg = try(function() return game.ChildAdded end)
			local smt = sg ~= nil and try(X.getrawmetatable, sg) or nil
			local f = _type(smt) == "table" and try(function() return _rawget(smt, "__index") end) or nil
			if isfn(f) then judge("HOOK.metamethod:signal.__index", "RBXScriptSignal __index", f, b.sig, profile.cleanMeta and "hard" or "soft") end
		end
	end
	for key, inst in _pairs(b.inst) do
		local m = _match(key, "%.(.+)$")
		local f = try(function() return inst[m] end)
		if isfn(f) then judge("HOOK.remote:" .. key, key, f, b.rm[key], profile.cleanMeta and "hard" or "soft") end
	end
end

------------------------------------------------------------------------------------------------ heap helpers
local COBALT_KEYS = {
	"Hooks", "Hooking", "NamecallHook", "NewIndexHook", "Logs", "ExecutorSupport", "CobaltPluginManager",
	"Communicator", "ActorCommunicator", "SaveManager", "CallFilters", "CobaltVerificationToken",
}
local function cobaltLike(t)
	local n = 0
	for _, k in _ipairs(COBALT_KEYS) do
		if _rawget(t, k) ~= nil then n = n + 1 end
	end
	return n >= 4
end

-- visit(o) for every heap object, yielding every `step` objects when called from a task
local function heapEach(visit, step)
	local gc = X.getgc and try(X.getgc, true)
	if _type(gc) ~= "table" then return false end
	local n = #gc
	for i = 1, n do
		local o = gc[i]
		if visit(o) == true then break end
		if step and i % step == 0 and _task and _task.wait then _task.wait() end
	end
	return true
end

local function chkHeapSpy()
	if S.cfg and S.cfg.heap == false then cover("SPY.heap", "off") return end
	local found
	local fg = X.filtergc
	if fg then
		local ok, res = _pcall(fg, "table", { Keys = { "NamecallHook", "Hooks" } }, false)
		if ok and _type(res) == "table" then
			for _, t in _ipairs(res) do
				if _type(t) == "table" and cobaltLike(t) then found = true break end
			end
			cover("SPY.heap", "ok")
		end
	end
	if found == nil and X.getgc then
		local okh = heapEach(function(o)
			if _type(o) == "table" and cobaltLike(o) then found = true return true end
		end, 4000)
		cover("SPY.heap", okh and "ok" or "skip")
	end
	if found then report("SPY.cobalt:heap", "hard", "Cobalt shared table (hooks + logs) is live in the heap") end
end

------------------------------------------------------------------------------------------------ bait (heap scanners)
local function installBait()
	if S.bait then return end
	local function trip(kind, k)
		S.baitTrips = (S.baitTrips or 0) + 1
		report("HEAP.bait:" .. kind, "hard", "a heap scanner touched a decoy object (" .. kind .. " " .. _tostring(k) .. ")")
	end
	local mt = {
		__index = function(_, k) trip("index", k) return nil end,
		__newindex = function(_, k) trip("newindex", k) end,
		__len = function() trip("len") return 0 end,
		__call = function() trip("call") end,
		__tostring = function() trip("tostring") return "table: 0x00000000" end,
	}
	local u = _newproxy and try(_newproxy, true)
	if u then
		local um = _getmt(u)
		if _type(um) == "table" then
			for k, v in _pairs(mt) do um[k] = v end
		end
	end
	local t = _setmt({}, mt)
	-- decoy closures keep the baits as upvalues; names/constants are what a scanner greps for
	local function script_key_loader() return u, t, "script_key", "loadstring", "HttpGet" end
	local function luarmor_check(a) return t, a, "luarmor" end
	S.bait = { u, t, script_key_loader, luarmor_check }
	cover("HEAP.bait", "ok")
end

------------------------------------------------------------------------------------------------ canary remote
local CANARY_FIELDS = { "Instance", "Remote", "remote", "Object", "instance", "Event" }

-- tables in the heap that reference the canary (by debug id / instance / name / a Remote-like field)
local function canaryTables(inst, id, name)
	local found = {}
	heapEach(function(o)
		if _type(o) ~= "table" then return end
		local hit = (id ~= nil and _rawget(o, id) ~= nil) or _rawget(o, name) ~= nil or _rawget(o, inst) ~= nil
		if not hit then
			for _, f in _ipairs(CANARY_FIELDS) do
				local v = _rawget(o, f)
				if v ~= nil and (v == inst or (X.compareinstances and _typeof(v) == "Instance" and try(X.compareinstances, v, inst) == true)) then
					hit = true
					break
				end
			end
		end
		if hit then found[o] = true end
	end, 4000)
	return found
end

local function chkCanaryRemote()
	if not hasGame() then cover("SPY.canary", "skip") return end
	local ok, inst = _pcall(function() return Instance.new("RemoteEvent") end)
	if not (ok and inst) then cover("SPY.canary", "skip") return end
	local NAMES = { "Update", "Sync", "Replicate", "Event", "Remote", "Notify", "Action", "Request" }
	local name = NAMES[_random(1, #NAMES)] .. hex(8)
	try(function() inst.Name = name end)
	local id = try(function() return inst:GetDebugId() end)
	local touched = {}
	local function trap(label)
		return _setmt({}, {
			__index = function(_, k) touched[#touched + 1] = label .. ".index" return nil end,
			__len = function() touched[#touched + 1] = label .. ".len" return 0 end,
			__tostring = function() touched[#touched + 1] = label .. ".tostring" return "x" end,
			__call = function() touched[#touched + 1] = label .. ".call" end,
			__concat = function() touched[#touched + 1] = label .. ".concat" return "x" end,
		})
	end
	local a1, a2 = trap("arg1"), trap("arg2")
	-- census before the call: anything that already points at the fresh remote (executor-side maps) is not a log
	local useHeap = X.getgc and not (S.cfg and S.cfg.heap == false)
	local pre = useHeap and canaryTables(inst, id, name) or {}
	_pcall(function() inst:FireServer(a1, a2, name) end)
	if _task and _task.wait then _task.wait(0.3) end
	if #touched > 0 then
		report("SPY.canary-touched", "hard", "a hook read the arguments of an unparented canary remote (" .. touched[1] .. ")")
	end
	if useHeap then
		local post = canaryTables(inst, id, name)
		for o in _pairs(post) do
			if not pre[o] then
				report("SPY.canary-logged", "hard", "a remote spy recorded a call on an unparented canary remote")
				break
			end
		end
	end
	try(function() inst:Destroy() end)
	cover("SPY.canary", "ok")
end

------------------------------------------------------------------------------------------------ MCP bridge (roblox-executor-mcp)
local function chkBridge()
	local req = gget("request") or gget("http_request") or dig(gget("syn"), "request") or dig(gget("http"), "request")
	if not isfn(req) then cover("TOOL.mcp-server", "skip") return end
	local ports = (S.cfg and S.cfg.bridgePorts) or { 16384 }
	local seenUrl = {}
	local bu = try(function() return _rawget(G, "BridgeURL") or _rawget(G, "bridgeurl") end)
	local targets = {}
	if _type(bu) == "string" then targets[#targets + 1] = bu end
	for _, p in _ipairs(ports) do targets[#targets + 1] = "localhost:" .. _tostring(p) end
	for _, host in _ipairs(targets) do
		if not seenUrl[host] then
			seenUrl[host] = true
			local res
			local th = _task.spawn(function()
				local ok, r = _pcall(req, { Url = "http://" .. host .. "/status", Method = "GET" })
				if ok and _type(r) == "table" then res = r end
			end)
			local t0 = _clock()
			repeat _task.wait(0.05) until res ~= nil or _clock() - t0 > 4
			if res == nil and _task.cancel then _pcall(_task.cancel, th) end
			if res and _type(res.Body) == "string" and _find(res.Body, "MCP Server Running", 1, true) then
				report("TOOL.mcp-server", "hard", "executor MCP bridge answers on " .. host)
			end
		end
	end
	cover("TOOL.mcp-server", "ok")
end

------------------------------------------------------------------------------------------------ write-canary: does a compile get dumped to disk?
local function hasExt(p)
	return _find(_match(p, "([^/\]+)$") or p, "%.") ~= nil
end

-- workspace snapshot: the root plus the entries of every root-level folder (that is where a dumper puts its files).
-- Cheap on big workspaces: isfolder only for extension-less root entries, yields every ~15 ms. false = cannot list / too big.
local function snapshot(set)
	local ok, root = _pcall(X.listfiles, ".")
	if not ok or _type(root) ~= "table" then
		ok, root = _pcall(X.listfiles, "")
		if not ok or _type(root) ~= "table" then return false end
	end
	local cap, n, slice = 30000, 0, _clock()
	local function tick()
		if _task and _task.wait and _clock() - slice > 0.015 then
			_task.wait()
			slice = _clock()
		end
	end
	for _, p in _ipairs(root) do
		if _type(p) == "string" then
			n = n + 1
			set[p] = true
			if not hasExt(p) and X.isfolder and try(X.isfolder, p) == true then
				local okl, list = _pcall(X.listfiles, p)
				if okl and _type(list) == "table" then
					for _, q in _ipairs(list) do
						n = n + 1
						if n > cap then return false end
						if _type(q) == "string" then set[q] = true end
					end
				end
				tick()
			end
		end
	end
	return true
end

local function chkFileCanary()
	local ls = gget("loadstring")
	if not (X.listfiles and X.readfile and isfn(ls)) then cover("LOAD.filecanary", "skip") return end
	local before = {}
	if not snapshot(before) then cover("LOAD.filecanary", "skip") return end
	local token = hex(24)
	local var = "_" .. hex(6)
	_pcall(ls, "local " .. var .. " = \"" .. token .. "\" return #" .. var, "=" .. hex(10))
	_task.wait(0.8)
	local after = {}
	if not snapshot(after) then cover("LOAD.filecanary", "skip") return end
	local checked = 0
	for p in _pairs(after) do
		if not before[p] and checked < 40 then
			checked = checked + 1
			local ok, body = _pcall(X.readfile, p)
			if ok and _type(body) == "string" and _find(body, token, 1, true) then
				report("LOAD.dump-file", "hard", "every compiled source is written to disk: " .. p)
			end
		end
	end
	cover("LOAD.filecanary", "ok")
end

------------------------------------------------------------------------------------------------ clock / residue (soft)
local function chkClock()
	local tk = gget("tick")
	if not isfn(tk) then return end
	-- os.clock and tick() must advance together; a preempted spin skews one trial, a spoofed clock skews all three
	local bad, last = 0, ""
	for _ = 1, 3 do
		local c0, t0 = _clock(), try(tk)
		if _type(t0) ~= "number" then return end
		while _clock() - c0 < 0.012 do end
		local dc, dt = _clock() - c0, tk() - t0
		if dt > dc * 1.4 + 0.005 or dc > dt * 1.4 + 0.005 then
			bad = bad + 1
			last = _fmt("os.clock advanced %.4f s while tick() advanced %.4f s", dc, dt)
		end
	end
	if bad == 3 then report("TIME.clock-skew", "soft", last) end
end

local RESIDUE = { "^LM_Dump", "^chillidump_", "^winds_a%d", "^sleepy_fill", "^sleepy_s5live", "^sleepy_live", "^bb_", "^mspaintdump_" }
local function chkResidue()
	if not (X.listfiles and S.cfg and S.cfg.residue) then return end
	local ok, list = _pcall(X.listfiles, ".")
	if not ok or _type(list) ~= "table" then return end
	for _, p in _ipairs(list) do
		if _type(p) == "string" then
			local base = _match(p, "([^/\\]+)$") or p
			for _, pat in _ipairs(RESIDUE) do
				if _find(base, pat) then report("TOOL.residue:" .. base, "soft", "dump folder/file left in the workspace") end
			end
		end
	end
end

------------------------------------------------------------------------------------------------ heap-api tripwires (opt-in)
S.armed = {}
AT.raw = {}

local function chkSpike()
	local cfg = S.cfg
	if not (cfg and cfg.heapSpike and gcinfo) then return end
	local kb = try(gcinfo)
	if _type(kb) ~= "number" then return end
	local last = S.lastKB
	S.lastKB = kb
	if last and kb - last > (cfg.spikeKB or 16384) then
		report("HEAP.spike", "soft", _fmt("heap grew %.1f MB between two scans", (kb - last) / 1024))
	end
end

-- AT.arm({"getgc", "filtergc", "debug.getupvalues", ...}): replaces the named executor functions with logging
-- wrappers (C closure when newcclosure exists). Any later call from outside the module is a HARD detection.
-- This WRAPS NATIVES: do not arm anything before a Luarmor/Luraph loader has finished its own startup checks.
function AT.arm(names)
	for _, p in _ipairs(names or {}) do
		if not S.armed[p] then
			local root, rest = splitPath(p)
			local tbl = root and gget(root) or G
			local key = root and rest or p
			local orig = _type(tbl) == "table" and try(function() return tbl[key] end) or nil
			if isfn(orig) then
				AT.raw[p] = orig
				local w = function(...)
					local src, line
					for lv = 2, 10 do
						local s, l = _dinfo(lv, "sl")
						if s == nil then break end
						if s ~= "[C]" then src, line = s, l break end
					end
					report("HEAP.api:" .. p, "hard", "called from " .. _tostring(src) .. ":" .. _tostring(line))
					return orig(...)
				end
				local wrapped = newcc and try(newcc, w) or w
				local ok = _pcall(function() tbl[key] = wrapped end)
				if ok then
					S.armed[p] = { tbl = tbl, key = key, orig = orig, wrapped = wrapped }
					-- our own wrapper is the new baseline: SWAP must only fire for changes made by somebody else
					for _, e in _ipairs(S.base.list or {}) do
						if e.key == p then e.val = e.get() end
					end
					cover("arm:" .. p, "ok")
				else
					cover("arm:" .. p, "failed")
				end
			else
				cover("arm:" .. p, "skip")
			end
		end
	end
end

function AT.disarm()
	for p, e in _pairs(S.armed) do
		_pcall(function() e.tbl[e.key] = e.orig end)
		S.armed[p] = nil
		for _, b in _ipairs(S.base.list or {}) do
			if b.key == p then b.val = b.get() end
		end
	end
end

------------------------------------------------------------------------------------------------ orchestration
local function safeRun(name, fn)
	local ok, err = _pcall(fn)
	if not ok then S.errs[#S.errs + 1] = name .. ": " .. _tostring(err) end
end

local function runLight()
	safeRun("toolGlobals", chkToolGlobals)
	safeRun("swap", chkSwap)
	safeRun("nativeKinds", chkNativeKinds)
	safeRun("execKinds", chkExecKinds)
	safeRun("hooked", chkHooked)
	safeRun("arity", chkArity)
	safeRun("probes", chkProbes)
	safeRun("loadstring", chkLoadstring)
	safeRun("hookables", chkHookables)
	safeRun("gui", chkGui)
	safeRun("spike", chkSpike)
end

-- yields (task.wait): run it inside a task
local function runHeavy()
	local cfg = S.cfg or {}
	safeRun("canaryRemote", chkCanaryRemote)
	safeRun("heapSpy", chkHeapSpy)
	if cfg.fileCanary ~= false then safeRun("fileCanary", chkFileCanary) end
	if cfg.probeBridge ~= false then safeRun("bridge", chkBridge) end
	if cfg.clock ~= false then safeRun("clock", chkClock) end
	safeRun("residue", chkResidue)
end

local DEFAULTS = {
	action = "halt", interval = 5, jitter = 2, heavy = true, heavyEvery = 150, threshold = 10, strict = false, heap = true,
	delay = { 2, 9 }, probeBridge = true, fileCanary = true, residue = false, heapSpike = false, bridgePorts = { 16384 },
}

local function watchdog()
	local cfg = S.cfg
	local nextHeavy = _clock() + (cfg.heavyEvery or 150)
	while S.running do
		_task.wait((cfg.interval or 5) + (cfg.jitter or 0) * _random())
		if not S.running then break end
		if isfn(cfg.shouldRun) then
			local okR, alive = _pcall(cfg.shouldRun)
			if okR and alive == false then
				S.running = false
				break
			end
		end
		runLight()
		if cfg.heavy and _clock() >= nextHeavy then
			nextHeavy = _clock() + (cfg.heavyEvery or 150)
			runHeavy()
		end
	end
end

------------------------------------------------------------------------------------------------ public API
function AT.start(cfg)
	if S.started then return not S.halted, S.hits end
	cfg = cfg or {}
	-- lowProfile: for games with an anticheat. No getgc / filtergc call at all (no heap census, no allocation spike, no
	-- hitch), no loopback request, no heap-growth check; the cheap checks and the write-canary stay.
	if cfg.lowProfile then
		for k, v in _pairs({ heap = false, heapSpike = false, probeBridge = false, clock = false }) do
			if cfg[k] == nil then cfg[k] = v end
		end
	end
	for k, v in _pairs(DEFAULTS) do
		if cfg[k] == nil then cfg[k] = v end
	end
	S.cfg = cfg
	S.started = true
	if _type(cfg.singleton) == "string" then
		local key = "_at_" .. cfg.singleton
		local prev = try(function() return _rawget(G, key) end)
		if isfn(prev) then _pcall(prev) end
		_pcall(function()
			G[key] = function()
				S.running = false
				cancelThreads()
			end
		end)
	end
	safeRun("calibrate", calibrate)
	safeRun("captureBase", captureBase)
	safeRun("captureHookables", captureHookables)
	safeRun("bait", installBait)
	runLight()
	if cfg.tripwire then AT.arm(cfg.tripwire) end
	if _task and _task.spawn and _task.wait and not S.halted then
		S.running = true
		_task.spawn(function()
			_task.wait(0.1)
			if cfg.heavy then runHeavy() end
			watchdog()
		end)
	end
	if cfg.strict and S.halted and S.tripped then
		_error("[AT] tamper detected: " .. S.tripped.id .. " - " .. _tostring(S.tripped.detail), 0)
	end
	return not S.halted, S.hits
end

function AT.stop() S.running = false end

-- AT.allow({"HOOK.metamethod", "STACK.namecall"}): groups your own script legitimately triggers (it installs hooks itself)
function AT.allow(list)
	S.cfg = S.cfg or {}
	S.cfg.allow = S.cfg.allow or {}
	for _, p in _ipairs(list or {}) do _insert(S.cfg.allow, p) end
end
function AT.alive() return not S.halted end
function AT.tampered() return S.halted or S.tripped ~= nil end
function AT.reason() return S.tripped end
function AT.hits()
	local c = {}
	for i, h in _ipairs(S.hits) do c[i] = h end
	return c
end
function AT.score() return S.score end
function AT.errors() return S.errs end

function AT.assertClean(tag)
	if S.halted then
		_error("[AT] " .. _tostring(tag or "halted") .. ": tamper detected (" .. _tostring(S.tripped and S.tripped.id) .. ")", 2)
	end
end

function AT.guard(fn)
	return function(...)
		if S.halted then return end
		return fn(...)
	end
end

-- task.spawn that is cancelled when tampering is detected
function AT.spawn(fn, ...)
	if S.halted or not (_task and _task.spawn) then return nil end
	local args = _pack(...)
	local th
	th = _task.spawn(function() return fn(_unpack(args, 1, args.n)) end)
	S.threads[th] = true
	return th
end

-- loop that stops by itself on tamper
function AT.loop(fn, interval)
	return AT.spawn(function()
		while not S.halted do
			fn()
			_task.wait(interval or 0.1)
		end
	end)
end

-- checked compile: refuses once tampered, verifies what loadstring hands back
function AT.load(src, chunkname)
	-- re-check right before the compile: a hook installed between start() and the load is caught here
	if S.cfg and S.cfg.checkOnLoad ~= false and S.started then runLight() end
	if S.halted then return nil, "[AT] tamper detected" end
	local ls = gget("loadstring")
	if not isfn(ls) then return nil, "loadstring unavailable" end
	local fn, err = ls(src, chunkname)
	if isfn(fn) and kindOf(fn) ~= "L" then
		report("LOAD.returned-not-lua", "hard", "loadstring returned a non-Lua closure")
		if S.halted then return nil, "[AT] tamper detected" end
	end
	return fn, err
end

function AT.run(src, chunkname, ...)
	local fn, err = AT.load(src, chunkname)
	if not fn then _error(err, 2) end
	return fn(...)
end

-- AT.confirm(id): re-runs the check behind a detection id and says whether it fires AGAIN. Needs a task context (the
-- canary checks yield). Used before an irreversible action (ban): the detection must be reproducible, not a one-off.
function AT.confirm(id)
	if _type(id) ~= "string" then return false end
	if _sub(id, 1, 10) == "HEAP.bait:" then return (S.baitTrips or 0) >= 2 end
	S.confirmHits = {}
	S.confirming = true
	local ok = _pcall(function()
		if _sub(id, 1, 5) == "TOOL." then chkToolGlobals()
		elseif _sub(id, 1, 8) == "SPY.gui:" then chkGui()
		elseif id == "SPY.canary-touched" or id == "SPY.canary-logged" then chkCanaryRemote()
		elseif id == "LOAD.dump-file" then chkFileCanary()
		elseif id == "SPY.cobalt:heap" then chkHeapSpy()
		elseif _sub(id, 1, 5) == "HOOK." or _sub(id, 1, 6) == "ARITY." or _sub(id, 1, 6) == "STACK." or _sub(id, 1, 4) == "SWAP" or _sub(id, 1, 5) == "KIND." then runLight() end
	end)
	S.confirming = false
	local hit = ok and S.confirmHits[id] == true
	S.confirmHits = {}
	return hit
end

-- run the light checks again right now (synchronous)
function AT.scan()
	runLight()
	return AT.hits()
end

-- accept the current state as the baseline (call after your own legitimate hooks are installed)
function AT.rebaseline()
	safeRun("captureBase", captureBase)
	safeRun("captureHookables", captureHookables)
end

function AT.coverage()
	local c = {}
	for k, v in _pairs(S.cov) do c[k] = v end
	c.calibration = { isexecutorclosure = cal.xc, renv = cal.renv, prefix = cal.prefix, frames = cal.frames, luaNatives = cal.luanat, isfunctionhooked = cal.hooked, arity = cal.arity, arityExec = cal.arityexec }
	return c
end

function AT.info()
	local name
	local idf = X.identifyexecutor or X.getexecutorname
	if idf then
		local a, b = try(idf)
		name = _tostring(a) .. (b and (" " .. _tostring(b)) or "")
	end
	return { version = AT.version, executor = name, hits = #S.hits, score = S.score, halted = S.halted, errors = #S.errs }
end

function AT.report()
	local out = {}
	for _, h in _ipairs(S.hits) do
		out[#out + 1] = _fmt("[%s] %s - %s", _lower(h.sev), h.id, _tostring(h.detail))
	end
	if #out == 0 then out[1] = "no detections" end
	return _concat(out, "\n")
end

-- one-shot calibration run for a CLEAN client: full scan, nothing acted on, prints everything
function AT.diagnose(opts)
	opts = opts or {}
	if not S.started then
		AT.start({ action = "none", heavy = false, interval = 3600, probeBridge = opts.probeBridge, residue = opts.residue })
		S.running = false
	end
	runHeavy()
	if opts.silent ~= true then
		_pcall(print, "[AT] diagnose: " .. #S.hits .. " detection(s), score " .. S.score)
		_pcall(print, AT.report())
		local cv = AT.coverage()
		local keys = {}
		for k in _pairs(cv) do if k ~= "calibration" then keys[#keys + 1] = k end end
		_sort(keys)
		local parts = {}
		for _, k in _ipairs(keys) do parts[#parts + 1] = k .. "=" .. _tostring(cv[k]) end
		_pcall(print, "[AT] coverage: " .. _concat(parts, " "))
		local c = cv.calibration
		_pcall(print, _fmt("[AT] calibration: isexecutorclosure=%s renv=%s prefix=%s frames=%s luaNatives=%s isfunctionhooked=%s arity=%s arityExec=%s",
			_tostring(c.isexecutorclosure), _tostring(c.renv), _tostring(c.prefix), _tostring(c.frames), _tostring(c.luaNatives),
			_tostring(c.isfunctionhooked), _tostring(c.arity), _tostring(c.arityExec)))
		if #S.errs > 0 then _pcall(print, "[AT] internal errors: " .. _concat(S.errs, " | ")) end
	end
	return AT.hits()
end

return AT
		end)()
		local HUB = "doors"
		local LOGFILE = "NetworkAT.log"
		local ALLOW = { "HOOK.metamethod", "STACK.namecall", "STACK.index" }
		local STRICT_EXEC = { "Volt" } -- executors whose hook behaviour was verified live; elsewhere the hook / kind classes only report
		local g = getgenv()
		local function exName()
			local f = identifyexecutor or getexecutorname
			if type(f) ~= "function" then return "" end
			local ok, a = pcall(f)
			return ok and tostring(a) or ""
		end
		local allow = {}
		for _, p in ipairs(ALLOW) do allow[#allow + 1] = p end
		local name, strict = exName(), false
		for _, n in ipairs(STRICT_EXEC) do
			if string.find(name, n, 1, true) then strict = true end
		end
		if not strict then
			for _, p in ipairs({ "HOOK.", "ARITY.", "KIND.", "STACK.", "SWAP", "LOAD.returned", "LOAD.chunkname", "LOAD.passthrough", "TIME." }) do
				allow[#allow + 1] = p
			end
		end
		local devMode = false
		pcall(function()
			-- dev machine: only the executor whose HWID hashes to DEV_HASH (the MCP bridge is our own tool there); no file to fake
			local b32 = bit32
			if type(b32) ~= "table" then return end
			local hw = (gethwid or get_hwid)()
			if type(hw) ~= "string" or hw == "" then return end
			local K = { 0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da, 0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070, 0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2 }
			local msg = "NETDEV|" .. hw
			local len = #msg
			msg = msg .. string.char(128) .. string.rep(string.char(0), (55 - len) % 64) .. string.char(0, 0, 0, 0, b32.band(b32.rshift(len * 8, 24), 255), b32.band(b32.rshift(len * 8, 16), 255), b32.band(b32.rshift(len * 8, 8), 255), b32.band(len * 8, 255))
			local H = { 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19 }
			local rr = b32.rrotate
			for i = 1, #msg, 64 do
				local w = {}
				for j = 0, 15 do
					local a, b, c, d = string.byte(msg, i + j * 4, i + j * 4 + 3)
					w[j] = a * 16777216 + b * 65536 + c * 256 + d
				end
				for j = 16, 63 do
					local s0 = b32.bxor(rr(w[j - 15], 7), rr(w[j - 15], 18), b32.rshift(w[j - 15], 3))
					local s1 = b32.bxor(rr(w[j - 2], 17), rr(w[j - 2], 19), b32.rshift(w[j - 2], 10))
					w[j] = (w[j - 16] + s0 + w[j - 7] + s1) % 4294967296
				end
				local a, b, c, d, e, f, g, h = H[1], H[2], H[3], H[4], H[5], H[6], H[7], H[8]
				for j = 0, 63 do
					local S1 = b32.bxor(rr(e, 6), rr(e, 11), rr(e, 25))
					local ch = b32.bxor(b32.band(e, f), b32.band(b32.bnot(e), g))
					local t1 = (h + S1 + ch + K[j + 1] + w[j]) % 4294967296
					local S0 = b32.bxor(rr(a, 2), rr(a, 13), rr(a, 22))
					local mj = b32.bxor(b32.band(a, b), b32.band(a, c), b32.band(b, c))
					local t2 = (S0 + mj) % 4294967296
					h, g, f, e, d, c, b, a = g, f, e, (d + t1) % 4294967296, c, b, a, (t1 + t2) % 4294967296
				end
				local v = { a, b, c, d, e, f, g, h }
				for j = 1, 8 do H[j] = (H[j] + v[j]) % 4294967296 end
			end
			local hex = ""
			for j = 1, 8 do hex = hex .. string.format("%08x", H[j]) end
			devMode = hex == "8f583474cca551a08f2674e909c2674b8523c9e0b32f676385c3086f786bdb65"
		end)

		if devMode then allow[#allow + 1] = "TOOL.mcp" end
		local function allowed(id)
			for _, p in ipairs(allow) do
				if string.sub(id, 1, #p) == p then return true end
			end
			return false
		end
		local function log(line)
			pcall(function()
				if not devMode then return end
				if type(writefile) ~= "function" then return end
				local text = ""
				if type(isfile) == "function" and type(readfile) == "function" and isfile(LOGFILE) then text = readfile(LOGFILE) end
				if #text > 24000 then text = string.sub(text, -12000) end
				writefile(LOGFILE, text .. os.date("%Y-%m-%d %H:%M:%S") .. " [" .. HUB .. "] " .. line .. "\n")
			end)
		end
		local function unload()
			pcall(function()
				local done = false
				local f = rawget(g, "NetworkDoorsUnload") if type(f) == "function" then done = true pcall(f) end
				if not done then
					local ui = rawget(g, "TheNetworkUI")
					if type(ui) == "table" and type(ui.Unload) == "function" then pcall(ui.Unload) end
				end
			end)
		end
		local banState = 0 -- ban report: 0 idle, 1 confirming, 2 sent
		local KICK_MSG = "REA detected, open a ticket if it's a mistake."
		-- signatures + the dumper / spy hook classes (enforced on Volt only: elsewhere those ids are allow-listed). The decoy touch,
		-- the MCP bridge, canary reads and generic name patterns only unload the hub.
		local KICK_CLASSES = {
			"TOOL.cobalt:", "TOOL.simplespy:", "TOOL.hydroxide:", "TOOL.dumper:", "SPY.gui:", "SPY.cobalt:heap", "LOAD.dump-file",
			"HOOK.fn:loadstring", "HOOK.fn:request", "HOOK.fn:http_request", "ARITY.exec:loadstring", "ARITY.exec:request",
			"ARITY.exec:http_request", "STACK.exec:loadstring", "STACK.exec:request", "SWAP:loadstring", "SWAP:request",
			"HOOK.metamethod:__namecall",
		}
		local kicked = false
		local function kickClass(id)
			if string.sub(id, 1, 15) == "TOOL.dumper:BB_" then return false end
			for _, p in ipairs(KICK_CLASSES) do
				if string.sub(id, 1, #p) == p then return true end
			end
			return false
		end
		local BAN_URL = "https://bans.epkeys.workers.dev"
		local BAN_TOKEN = "JLk4RLEnHWS1q6EbevZooDkSQtaHr68d"
		-- signature detections only; behavioural ones (canary read, decoy touch), generic patterns, BB_* globals and the MCP bridge never ban
		local BAN_CLASSES = { "TOOL.cobalt:", "TOOL.simplespy:", "TOOL.hydroxide:", "TOOL.dumper:", "SPY.gui:", "SPY.cobalt:heap", "LOAD.dump-file" }
		local function banClass(id)
			if string.sub(id, 1, 15) == "TOOL.dumper:BB_" then return false end
			for _, p in ipairs(BAN_CLASSES) do
				if string.sub(id, 1, #p) == p then return true end
			end
			return false
		end
		-- device ids: Roblox client id and the executor's HWID when it has one (hashed by the Worker; the UserId is never used)
		local function deviceIds()
			local t = {}
			pcall(function() t.c = tostring(game:GetService("RbxAnalyticsService"):GetClientId()) end)
			pcall(function()
				local f = gethwid or get_hwid
				if type(f) == "function" then t.h = tostring(f()) end
			end)
			return t
		end
		local function post(path, tbl, maxWait)
			local req = request or http_request or (syn and syn.request)
			if type(req) ~= "function" then return nil end
			local res, done = nil, false
			local th = task.spawn(function()
				local ok, r = pcall(req, {
					Url = BAN_URL .. path, Method = "POST",
					Headers = { ["Content-Type"] = "application/json", ["X-Network"] = BAN_TOKEN },
					Body = game:GetService("HttpService"):JSONEncode(tbl),
				})
				if ok then res = r end
				done = true
			end)
			local t0 = os.clock()
			while not done and os.clock() - t0 < maxWait do task.wait(0.05) end
			if not done and task.cancel then pcall(task.cancel, th) end
			return res
		end
		-- fail-open: any error, timeout or non-200 answer = not banned
		local function checkBanned()
			local ids = deviceIds()
			if not (ids.c or ids.h) then return false end
			local res = post("/check", { ids = ids, hub = HUB }, 3)
			if type(res) ~= "table" or type(res.Body) ~= "string" then return false end
			if res.StatusCode ~= nil and res.StatusCode ~= 200 then return false end
			if not string.find(res.Body, '"b":1', 1, true) then return false end
			return true, string.sub(string.match(res.Body, '"r":"([^"]*)"') or "banned", 1, 80)
		end
		local function reportBan(h)
			banState = 2
			pcall(function()
				local payload = { hub = HUB, ev = h.id, v = 2, t = os.time(), ids = deviceIds() }
				local key = rawget(g, "script_key")
				if type(key) == "string" and #key == 32 then payload.key = key end
				if not (payload.ids.c or payload.ids.h or payload.key) then log("ban not sent: no device id and no script_key") return end
				local res = post("/report", payload, 8)
				log("ban report " .. (res and "sent" or "FAILED") .. " for " .. h.id)
			end)
		end
		local seen = false
		local function present()
			return type(rawget(g, "NetworkDoorsUnload")) == "function"
		end
		if not devMode then
			local isBanned, why = checkBanned()
			if isBanned then
				log("BANNED device: " .. why)
				pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", { Title = "network", Text = why, Duration = 10 }) end)
				pcall(unload)
				return false
			end
		end
		local started = AT.start({
			action = function(h)
				log("TAMPER " .. h.sev .. " " .. h.id .. " - " .. tostring(h.detail) .. " -> hub unloaded")
				unload()
			end,
			onDetect = function(h)
				if h.sev ~= "info" then log(h.sev .. " " .. h.id .. " - " .. tostring(h.detail) .. (allowed(h.id) and " (allowed)" or "")) end
				if not devMode and h.sev == "hard" and not allowed(h.id) and banState == 0 and banClass(h.id) then
					banState = 1
					task.spawn(function()
						task.wait(1.5) -- a transient state must not ban
						local okc, confirmed = pcall(AT.confirm, h.id)
						if okc and confirmed then
							reportBan(h)
						else
							banState = 0
							log("ban not sent: " .. h.id .. " was not confirmed")
						end
					end)
				end
				if h.sev == "hard" and not kicked and not allowed(h.id) and kickClass(h.id) then
					kicked = true
					task.spawn(function()
						task.wait(1.5) -- a transient state must not kick
						local okc, confirmed = pcall(AT.confirm, h.id)
						if not (okc and confirmed) then
							kicked = false
							log("kick cancelled: " .. h.id .. " was not confirmed")
							return
						end
						local t0 = os.clock()
						while banState == 1 and os.clock() - t0 < 12 do task.wait(0.1) end -- a ban report (when built in) goes out first
						log("kick: " .. h.id)
						pcall(function() game:GetService("Players").LocalPlayer:Kick(KICK_MSG) end)
					end)
				end
			end,
			allow = allow,
			lowProfile = true,
			interval = 8,
			jitter = 4,
			singleton = HUB,
			shouldRun = function()
				if present() then seen = true return true end
				return not seen
			end,
		})
		if not started then log("hub not loaded (tamper detected while loading)") end
		return started
	end)
	if okRun then return clean ~= false end
	return true
end)() then return end
--[==[AT:END]==]
-- Ported to The Network UI (D:/network_gui, tools/port.py): the embedded Linoria fork is replaced by
-- TheNetwork_Linoria.lua (The Network + its Linoria compatibility layer). Features, flags and configs are unchanged.
-- network (DOORS) - build 3d558f9d2bbf (2026-10-28)
-- The mspaint DOORS features, rewritten, on the 'ue linoria development' Linoria fork. Data: NetworkDoors/.
-- Generated by tools/port.py; edit src/*.luau, not this file.

NETWORK_LINORIA_SOURCE = [=[--[[
    The Network - custom UI library (v2)

    local Library = loadstring(readfile("TheNetwork.lua"))()
    local Window  = Library:CreateWindow({ Title = "The Network", Subtitle = "v2.0", SecondsLeft = LRM_SecondsLeft })
    -- bottom card = clock + key time left: cfg.SecondsLeft / cfg.Expires (unix) / Window:SetTimeLeft(s) / Window:SetStatus(text)
    -- sidebar collapses to an icon rail (button next to the title, or Window:SetCollapsed(true)); drag is smoothed; grip bottom-right resizes

    local Tab  = Window:AddTab("Combat", { Icon = "crosshair", Description = "Aim assist and targeting" })
    local Sec  = Tab:AddSection("Aimbot", "Left", "crosshair")         -- title, side, icon

    local Tab2 = Window:AddTab("Visuals", { Icon = "eye" })
    local Sub  = Tab2:AddSubTab("Players", { Icon = "users" })         -- optional sub-tabs
    local Sec2 = Sub:AddSection("ESP", "Left", "eye")

    Sec:AddToggle({ Name, Description, Default, Flag, Callback })
    Sec:AddSlider({ Name, Description, Min, Max, Default, Increment, Suffix, Flag, Callback })
    Sec:AddDropdown({ Name, Description, Options, Default, Multi, MaxVisible, Flag, Callback })  -- :Refresh(opts, keep)
    Sec:AddInput({ Name, Placeholder, Default, Numeric, Live, ClearOnSubmit, Flag, Callback })
    Sec:AddKeybind({ Name, Description, Default, NoClear, Flag, Callback, ChangedCallback })
    Sec:AddColorPicker({ Name, Description, Default, Flag, Callback })
    Sec:AddButton({ Name, Callback })
    Sec:AddButtons({ { Name, Callback }, { Name, Callback }, ... })   -- equal-width row
    Sec:AddLabel(text) / Sec:AddParagraph({ Title, Content }) / Sec:AddDivider()

    Window:AddSettingsTab()      -- built-in Settings (menu key, notifications, configs, theme)
    Library:Notify({ Title, Content, Duration, Icon })
    Library:SetTheme({ Accent = Color3 }) / Library:SetAccent(Color3) / Library:Toggle() / Library:Unload()
    Library:SaveConfig(name) / Library:LoadConfig(name) / Library:ResetConfig()
    Library.Flags[flag] -> value, Library.Options[flag] -> element (:Set / :Get)
    Icons: lucide name ("settings", "eye", ...) or "rbxassetid://..." or a number.
]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui          = game:GetService("CoreGui")
local HttpService      = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local genv = (typeof(getgenv) == "function" and getgenv()) or _G

if type(genv.TheNetworkUI) == "table" and type(genv.TheNetworkUI.Unload) == "function" then
    pcall(function() genv.TheNetworkUI:Unload() end)
end

local rgb = Color3.fromRGB
local WHITE = Color3.new(1, 1, 1)

local Library = {
    Version              = "2.0",
    Flags                = {},
    Options              = {},
    Connections          = {},
    Painted              = {},
    Refreshers           = {},
    ToggleKey            = Enum.KeyCode.Insert,   -- PC; touch devices get the floating button
    Open                 = true,
    NotificationsEnabled = true,
    Folder               = "TheNetwork",
    BaseScale            = 1,
    UserScale            = 1.11,
    DefaultAccent        = rgb(245, 245, 245),
    KeybindEntries       = {},
}
Library._refreshKeybinds = function() end   -- replaced by the window's keybind list
genv.TheNetworkUI = Library

Library.Themes = {
    Dark = {
        Background = rgb(15, 15, 15),   Panel = rgb(22, 22, 22),        PanelHeader = rgb(26, 26, 26),
        Element = rgb(33, 33, 33),      ElementHover = rgb(42, 42, 42), Field = rgb(29, 29, 29),
        Stroke = rgb(36, 36, 36),       Divider = rgb(38, 38, 38),      ToggleOff = rgb(48, 48, 48),
        Text = rgb(232, 232, 232),      SubText = rgb(128, 128, 128),   Muted = rgb(80, 80, 80),
    },
    Black = {
        Background = rgb(6, 6, 6),      Panel = rgb(13, 13, 13),        PanelHeader = rgb(17, 17, 17),
        Element = rgb(25, 25, 25),      ElementHover = rgb(34, 34, 34), Field = rgb(20, 20, 20),
        Stroke = rgb(28, 28, 28),       Divider = rgb(30, 30, 30),      ToggleOff = rgb(40, 40, 40),
        Text = rgb(236, 236, 236),      SubText = rgb(120, 120, 120),   Muted = rgb(74, 74, 74),
    },
    Graphite = {
        Background = rgb(24, 24, 26),   Panel = rgb(31, 31, 34),        PanelHeader = rgb(36, 36, 39),
        Element = rgb(45, 45, 49),      ElementHover = rgb(55, 55, 59), Field = rgb(40, 40, 44),
        Stroke = rgb(46, 46, 50),       Divider = rgb(50, 50, 54),      ToggleOff = rgb(62, 62, 66),
        Text = rgb(236, 236, 238),      SubText = rgb(140, 140, 146),   Muted = rgb(92, 92, 98),
    },
}

local T = {}
for k, v in pairs(Library.Themes.Dark) do T[k] = v end
T.Accent = Library.DefaultAccent
T.Danger = rgb(235, 80, 90)
Library.Theme = T

local FONT       = Enum.Font.Gotham
local FONT_MED   = Enum.Font.GothamMedium
local FONT_BOLD  = Enum.Font.GothamBold
local FONT_BLACK = Enum.Font.GothamBlack

local MB1   = Enum.UserInputType.MouseButton1
local TOUCH = Enum.UserInputType.Touch
local MOVE  = Enum.UserInputType.MouseMovement
local AUTO_X, AUTO_Y = Enum.AutomaticSize.X, Enum.AutomaticSize.Y
local LEFT, CENTER, RIGHT = Enum.TextXAlignment.Left, Enum.TextXAlignment.Center, Enum.TextXAlignment.Right

-- lucide icons (asset ids from the Fluent icon set, verified loading 2026-11-08)
local Icons = {
    ["activity"] = 10709752035, ["bar-chart"] = 10709773755, ["bell"] = 10709775704, ["bot"] = 10709782230,
    ["box"] = 10709782497, ["brush"] = 10709782758, ["car"] = 10709789810, ["check"] = 10709790644,
    ["chevron-down"] = 10709790948, ["chevron-right"] = 10709791437, ["clock"] = 10709805144, ["coins"] = 10709811110,
    ["compass"] = 10709811445, ["copy"] = 10709812159, ["cpu"] = 10709813383, ["crosshair"] = 10709818534,
    ["download"] = 10723344270, ["eye"] = 10723346959, ["file"] = 10723374641, ["file-text"] = 10723367380,
    ["flame"] = 10723376114, ["folder"] = 10723387563, ["gamepad-2"] = 10723395215, ["globe"] = 10723404337,
    ["heart"] = 10723406885, ["home"] = 10723407389, ["info"] = 10723415903, ["keyboard"] = 10723416765,
    ["layers"] = 10723424505, ["link"] = 10723426722, ["list"] = 10723433811, ["log-out"] = 10723434906,
    ["map-pin"] = 10734886004, ["minus"] = 10734896206, ["monitor"] = 10734896881, ["mouse-pointer-2"] = 10734898194,
    ["move"] = 10734900011, ["navigation"] = 10734906744, ["package"] = 10734909540, ["paintbrush"] = 10734910187,
    ["paintbrush-2"] = 10734910030, ["palette"] = 10734910430, ["plane"] = 10734922971, ["power"] = 10734930466,
    ["refresh-cw"] = 10734933222, ["rotate-ccw"] = 10734940376, ["save"] = 10734941499, ["search"] = 10734943674,
    ["settings"] = 10734950309, ["settings-2"] = 10734950020, ["shield"] = 10734951847, ["skull"] = 10734962068,
    ["sidebar"] = 10734954301, ["menu"] = 10734887784, ["chevron-left"] = 10709791281, ["chevrons-left"] = 10709797151,
    ["sliders"] = 10734963400, ["sliders-horizontal"] = 10734963191, ["star"] = 10734966248, ["sun"] = 10734974297,
    ["sword"] = 10734975486, ["swords"] = 10734975692, ["tag"] = 10734976528, ["target"] = 10734977012,
    ["trash"] = 10747362393, ["trash-2"] = 10747362241, ["upload"] = 10747366434, ["user"] = 10747373176,
    ["users"] = 10747373426, ["wand-2"] = 10747376349, ["wrench"] = 10747383470, ["x"] = 10747384394,
}
Library.Icons = Icons

local SHORT_KEYS = {
    LeftShift = "LShift", RightShift = "RShift",
    LeftControl = "LCtrl", RightControl = "RCtrl",
    LeftAlt = "LAlt", RightAlt = "RAlt",
    MouseButton1 = "MB1", MouseButton2 = "MB2", MouseButton3 = "MB3",
    Return = "Enter", Insert = "Insert", Delete = "Del",
}

---------------------------------------------------------------------------
-- helpers
---------------------------------------------------------------------------
local function IconId(icon)
    if icon == nil then return nil end
    if type(icon) == "number" then return "rbxassetid://" .. icon end
    if icon:find("^rbx") then return icon end
    local id = Icons[icon] or Icons[(icon:gsub("^lucide%-", ""))]
    return id and ("rbxassetid://" .. id) or nil
end

local function Resolve(key)
    if type(key) == "function" then return key() end
    return T[key]
end

local function Paint(obj, prop, key)
    table.insert(Library.Painted, { obj, prop, key })
    obj[prop] = Resolve(key)
    return obj
end

-- readable colour on top of the accent (dark on a white accent, white on a dark one)
local function OnAccent()
    local c = T.Accent
    return (0.299 * c.R + 0.587 * c.G + 0.114 * c.B) > 0.6 and T.Background or WHITE
end

local function Create(class, props, children)
    local inst = Instance.new(class)
    local parent, theme
    for k, v in pairs(props or {}) do
        if k == "Parent" then parent = v
        elseif k == "Theme" then theme = v
        else inst[k] = v end
    end
    if theme then
        for prop, key in pairs(theme) do Paint(inst, prop, key) end
    end
    for _, child in ipairs(children or {}) do child.Parent = inst end
    if parent then inst.Parent = parent end
    return inst
end

local function Corner(r)
    return Create("UICorner", { CornerRadius = UDim.new(0, r or 6) })
end

local function Stroke(key, thickness, transparency)
    return Create("UIStroke", {
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Theme = { Color = key or "Stroke" },
    })
end

local function Pad(t, r, b, l)
    return Create("UIPadding", {
        PaddingTop = UDim.new(0, t),
        PaddingRight = UDim.new(0, r or t),
        PaddingBottom = UDim.new(0, b or t),
        PaddingLeft = UDim.new(0, l or r or t),
    })
end

local function List(padding, horizontal, valign)
    return Create("UIListLayout", {
        Padding = UDim.new(0, padding or 0),
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
        VerticalAlignment = valign or Enum.VerticalAlignment.Top,
    })
end

local function Tween(obj, props, time, style, dir)
    local tw = TweenService:Create(obj, TweenInfo.new(time or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function Connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(Library.Connections, c)
    return c
end

-- TextLabel; painted with Theme.Text unless TextColor3 or Theme is given
local function Text(props)
    local base = {
        BackgroundTransparency = 1,
        Font = FONT_MED,
        TextSize = 13,
        TextXAlignment = LEFT,
        Text = "",
    }
    if props.Theme == nil and props.TextColor3 == nil then base.Theme = { TextColor3 = "Text" } end
    for k, v in pairs(props) do base[k] = v end
    return Create("TextLabel", base)
end

local function Image(icon, props)
    local base = { BackgroundTransparency = 1, Image = IconId(icon) or "", ScaleType = Enum.ScaleType.Fit }
    for k, v in pairs(props) do base[k] = v end
    return Create("ImageLabel", base)
end

local function Hitbox(parent, size, pos)
    return Create("TextButton", {
        BackgroundTransparency = 1,
        Size = size or UDim2.fromScale(1, 1),
        Position = pos or UDim2.new(),
        Text = "",
        AutoButtonColor = false,
        ZIndex = 5,
        Parent = parent,
    })
end

local function SafeCall(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, err = pcall(fn, ...)
    if not ok then warn("[The Network] callback error: " .. tostring(err)) end
end

local function IsPress(input)
    return input.UserInputType == MB1 or input.UserInputType == TOUCH
end

local function IsMove(input)
    return input.UserInputType == MOVE or input.UserInputType == TOUCH
end

-- mobile = Roblox's PreferredInput says Touch (same check Sleepy uses); older clients: touch without keyboard
Library.IsMobile = (function()
    local ok, touch = pcall(function() return UserInputService.PreferredInput == Enum.PreferredInput.Touch end)
    if ok then return touch end
    return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
end)()

-- Activated, but ignored when the press moved > 8 px (a swipe/scroll on mobile, like Sleepy's on_tap)
local function OnTap(button, fn)
    local origin
    Connect(button.InputBegan, function(input)
        if IsPress(input) then origin = input.Position end
    end)
    return Connect(button.Activated, function(input)
        local start = origin
        origin = nil
        if start then
            local ok, pos = pcall(function() return input.Position end)
            if ok and typeof(pos) == "Vector3" and (pos - start).Magnitude > 8 then return end
        end
        fn(input)
    end)
end

local function Esc(s)
    return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end

local function KeyName(key)
    if not key then return "None" end
    return SHORT_KEYS[key.Name] or key.Name
end

-- key from an input while rebinding (keyboard, MB2, MB3); nil = ignore this input
local function CaptureKey(input)
    if input.UserInputType == Enum.UserInputType.Keyboard then return input.KeyCode end
    if input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
        return input.UserInputType
    end
end

local function ParseKey(s)
    local et, nm = tostring(s):match("^Enum%.(%w+)%.(%w+)$")
    if not et then return nil end
    local ok, key = pcall(function() return Enum[et][nm] end)
    return ok and key or nil
end

local function KeyMatches(input, key)
    return key ~= nil and (input.KeyCode == key or input.UserInputType == key)
end

local function Mount(gui)
    if typeof(syn) == "table" and type(syn.protect_gui) == "function" then pcall(syn.protect_gui, gui) end
    local targets = {}
    if typeof(gethui) == "function" then
        local ok, h = pcall(gethui)
        if ok and typeof(h) == "Instance" then table.insert(targets, h) end
    end
    table.insert(targets, CoreGui)
    table.insert(targets, LocalPlayer:WaitForChild("PlayerGui"))
    for _, target in ipairs(targets) do
        if pcall(function() gui.Parent = target end) and gui.Parent == target then return end
    end
end

local function MakeDraggable(handle, target)
    local dragging, startInput, startPos
    Connect(handle.InputBegan, function(input)
        if not IsPress(input) then return end
        dragging, startInput, startPos = true, input.Position, target.Position
        local c
        c = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                c:Disconnect()
            end
        end)
    end)
    Connect(UserInputService.InputChanged, function(input)
        if dragging and IsMove(input) then
            local d = input.Position - startInput
            target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

-- logo: the no-internet dino, 1:1 from the trailer grid (D:\network_trailer\dino\logo_grid.json,
-- ground removed, merged + verified by tools/dino_rects.py). Scale-positioned so any size works.
local DINO_W, DINO_H = 40, 43
local DINO = {{22,0,16,2}, {20,2,20,1}, {20,3,4,2}, {26,3,14,2}, {20,5,20,6}, {20,11,10,2}, {20,13,16,2}, {0,15,2,4}, {18,15,10,2}, {15,17,13,2}, {0,19,4,2}, {12,19,20,2}, {0,21,6,2}, {10,21,18,2}, {30,21,2,2}, {0,23,28,4}, {2,27,26,1}, {2,28,24,1}, {4,29,22,2}, {6,31,18,2}, {9,33,13,1}, {10,34,12,1}, {10,35,6,2}, {18,35,4,2}, {10,37,4,2}, {20,37,2,4}, {10,39,2,2}, {10,41,4,2}, {20,41,4,2}}

local function Dino(parent, size, pos)
    local holder = Create("Frame", { BackgroundTransparency = 1, Size = size, Position = pos or UDim2.new(), Parent = parent })
    for _, r in ipairs(DINO) do
        Create("Frame", {
            BorderSizePixel = 0,
            Position = UDim2.fromScale(r[1] / DINO_W, r[2] / DINO_H),
            Size = UDim2.fromScale(r[3] / DINO_W, r[4] / DINO_H),
            Theme = { BackgroundColor3 = "SubText" },
            Parent = holder,
        })
    end
    return holder
end

local function SetFlag(cfg, value)
    if cfg.Flag then Library.Flags[cfg.Flag] = value end
end

local function Register(obj, cfg)
    obj.NoSave = cfg.NoSave
    if cfg.Flag then
        obj.Flag = cfg.Flag
        Library.Flags[cfg.Flag] = obj.Value
        Library.Options[cfg.Flag] = obj
    end
end

---------------------------------------------------------------------------
-- library-level functions
---------------------------------------------------------------------------
function Library:SetTheme(changes)
    for k, v in pairs(changes or {}) do T[k] = v end
    for i = #Library.Painted, 1, -1 do
        local e = Library.Painted[i]
        if e[1].Parent then
            e[1][e[2]] = Resolve(e[3])
        else
            table.remove(Library.Painted, i)
        end
    end
    for _, fn in ipairs(Library.Refreshers) do pcall(fn) end
end

function Library:SetAccent(color)
    Library:SetTheme({ Accent = color })
end

function Library:Notify(cfg)
    if type(cfg) == "string" then cfg = { Content = cfg } end
    cfg = cfg or {}
    if not Library.NotificationsEnabled and not cfg.Force then return end
    local holder = Library.NotifyHolder
    if not holder then return end
    local duration = cfg.Duration or 4

    local Wrap = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, Parent = holder })
    local Card = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = AUTO_Y,
        Position = UDim2.new(1, 40, 0, 0),
        Theme = { BackgroundColor3 = "Panel" },
        Parent = Wrap,
    }, { Corner(6), Stroke("Stroke") })
    local Body = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, Parent = Card }, { Pad(11, 14, 16, 40), List(3) })
    Image(cfg.Icon or "bell", { Size = UDim2.fromOffset(16, 16), Position = UDim2.fromOffset(14, 12), Theme = { ImageColor3 = "Accent" }, Parent = Card })
    Text({ Text = cfg.Title or "The Network", Font = FONT_BOLD, TextSize = 13, Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1, Parent = Body })
    Text({ Text = cfg.Content or "", Font = FONT_MED, TextSize = 12, Theme = { TextColor3 = "SubText" }, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = 2, Parent = Body })
    local Progress = Create("Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -6), Size = UDim2.new(1, -28, 0, 2), BorderSizePixel = 0, Theme = { BackgroundColor3 = "Accent" }, Parent = Card }, { Corner(1) })

    Tween(Card, { Position = UDim2.new(0, 0, 0, 0) }, 0.45)
    Tween(Progress, { Size = UDim2.new(0, 0, 0, 2) }, duration, Enum.EasingStyle.Linear)
    task.delay(duration, function()
        if not Card.Parent then return end
        Tween(Card, { Position = UDim2.new(1, 40, 0, 0) }, 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        task.wait(0.35)
        if not Wrap.Parent then return end
        local h = Wrap.AbsoluteSize.Y
        Wrap.AutomaticSize = Enum.AutomaticSize.None
        Wrap.Size = UDim2.new(1, 0, 0, h)
        Tween(Wrap, { Size = UDim2.new(1, 0, 0, 0) }, 0.25)
        task.wait(0.25)
        Wrap:Destroy()
    end)
end

function Library:Toggle(state)
    if state == nil then state = not Library.Open end
    Library.Open = state
    local root, scale = Library.Main, Library.MainScale
    if not root then return end
    local base = Library.BaseScale or 1
    if state then
        root.Visible = true
        scale.Scale = base * 0.94
        Tween(scale, { Scale = base }, 0.3)
    else
        local tw = Tween(scale, { Scale = base * 0.94 }, 0.12, Enum.EasingStyle.Quad)
        tw.Completed:Connect(function()
            if not Library.Open then root.Visible = false end
        end)
    end
end

function Library:Unload()
    for _, c in ipairs(Library.Connections) do pcall(function() c:Disconnect() end) end
    Library.Connections = {}
    if Library.Gui then Library.Gui:Destroy() end
    Library.Gui = nil
    Library.Unloaded = true
    SafeCall(Library.OnUnload)
    if genv.TheNetworkUI == Library then genv.TheNetworkUI = nil end
end

-- configs: <Folder>/configs/<name>.json, every flagged option without NoSave
local function ConfigPath(name)
    name = tostring(name or ""):gsub("[^%w%-_ ]", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" then return nil end
    return Library.Folder .. "/configs/" .. name .. ".json", name
end

function Library:SaveConfig(name)
    local path, clean = ConfigPath(name)
    if not path then return false, "Enter a config name first." end
    if typeof(writefile) ~= "function" then return false, "This executor has no writefile." end
    local ok, err = pcall(function()
        for _, dir in ipairs({ Library.Folder, Library.Folder .. "/configs" }) do
            if typeof(isfolder) == "function" and not isfolder(dir) then makefolder(dir) end
        end
        local data = {}
        for flag, opt in pairs(Library.Options) do
            if not opt.NoSave and opt.Encode then data[flag] = opt:Encode() end
        end
        writefile(path, HttpService:JSONEncode(data))
    end)
    if not ok then return false, "Save failed: " .. tostring(err) end
    return true, "Saved config '" .. clean .. "'."
end

function Library:LoadConfig(name)
    local path, clean = ConfigPath(name)
    if not path then return false, "Enter a config name first." end
    if typeof(readfile) ~= "function" then return false, "This executor has no readfile." end
    if typeof(isfile) == "function" and not isfile(path) then return false, "No config named '" .. clean .. "'." end
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
    if not ok or type(data) ~= "table" then return false, "Config '" .. clean .. "' is unreadable." end
    for flag, value in pairs(data) do
        local opt = Library.Options[flag]
        if opt and opt.Decode and not opt.NoSave then pcall(opt.Decode, opt, value) end
    end
    return true, "Loaded config '" .. clean .. "'."
end

function Library:ResetConfig()
    for _, opt in pairs(Library.Options) do
        if not opt.NoSave and opt.Set then
            pcall(opt.Set, opt, opt.Default)
            if opt.ResetKey then pcall(opt.ResetKey, opt) end
        end
    end
    return true, "All settings reset to default."
end

---------------------------------------------------------------------------
-- section + elements
---------------------------------------------------------------------------
local Section = {}
Section.__index = Section

function Section:_next()
    self._order = self._order + 1
    return self._order
end

-- adds a row; "sep" rows (settings) get a divider line between each other,
-- a small spacer when switching between sep / plain rows
function Section:_row(height, sep, search)
    local gap
    if self._hasRows then
        if sep and self._prevSep then
            gap = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 7), LayoutOrder = self:_next(), Parent = self.Container })
            Create("Frame", { BorderSizePixel = 0, Position = UDim2.fromOffset(0, 3), Size = UDim2.new(1, 0, 0, 1), Theme = { BackgroundColor3 = "Divider" }, Parent = gap })
        elseif sep or self._prevSep then
            gap = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 4), LayoutOrder = self:_next(), Parent = self.Container })
        end
    end
    local row = Create("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, height or 0),
        AutomaticSize = height and Enum.AutomaticSize.None or AUTO_Y,
        LayoutOrder = self:_next(),
        Parent = self.Container,
    })
    self._hasRows = true
    self._prevSep = sep and true or false
    table.insert(self.Rows, { Frame = row, Gap = gap, Search = string.lower(search or "") })
    return row
end

local function HeadHeight(cfg)
    return cfg.Description and 32 or 16
end

local function NameDesc(row, cfg, right)
    local name = Text({ Text = cfg.Name or "", Font = FONT_MED, TextSize = 13, Size = UDim2.new(1, -right, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
    local desc
    if cfg.Description then
        desc = Text({ Text = cfg.Description, Font = FONT_MED, TextSize = 11, Theme = { TextColor3 = "SubText" }, Position = UDim2.fromOffset(0, 18), Size = UDim2.new(1, -right, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
    end
    return name, desc
end

local function SearchText(cfg)
    return (cfg.Name or "") .. " " .. (cfg.Description or "")
end

function Section:AddToggle(cfg)
    cfg = cfg or {}
    local Toggle = { Type = "Toggle", Value = cfg.Default == true, Default = cfg.Default == true }
    -- optional keybind: cfg.Keybind = Enum.KeyCode.X (bound) or "None" (bindable, unbound)
    -- modes like the Linoria key picker: Toggle (press flips), Hold (on while held), Always (forced on)
    local bindable = cfg.Keybind ~= nil
    local defaultKey = typeof(cfg.Keybind) == "EnumItem" and cfg.Keybind or nil
    Toggle.Key, Toggle.DefaultKey = defaultKey, defaultKey
    Toggle.Mode = cfg.KeybindMode or "Toggle"
    Toggle.DefaultMode = Toggle.Mode
    local H = HeadHeight(cfg)
    local row = self:_row(H, true, SearchText(cfg))
    NameDesc(row, cfg, bindable and 100 or 44)

    local Track = Create("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0, H / 2), Size = UDim2.fromOffset(28, 14), BackgroundColor3 = T.ToggleOff, Parent = row }, { Corner(7) })
    local Knob = Create("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 2, 0.5, 0), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = T.SubText, Parent = Track }, { Corner(5) })
    local hit = Hitbox(row, UDim2.new(1, 0, 1, 8), UDim2.fromOffset(0, -4))
    local hovering = false

    local Badge
    local listening = false
    local function renderBadge()
        if not Badge then return end
        Badge.Text = listening and "[...]" or ("[" .. KeyName(Toggle.Key) .. "]")
        Badge.TextColor3 = listening and T.Accent or T.SubText
    end
    if bindable then
        Badge = Create("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -38, 0, H / 2),
            Size = UDim2.new(0, 0, 0, 18),
            AutomaticSize = AUTO_X,
            BackgroundTransparency = 1,
            Font = FONT_MED,
            TextSize = 12,
            AutoButtonColor = false,
            TextXAlignment = RIGHT,
            Text = "",
            ZIndex = 6,
            Parent = row,
        })
        function Toggle:SetKey(key)
            Toggle.Key = key
            renderBadge()
            Library._refreshKeybinds()
        end
        function Toggle:SetMode(mode)
            Toggle.Mode = mode
            if mode == "Always" then Toggle:Set(true) elseif mode == "Hold" then Toggle:Set(false) end
            Library._refreshKeybinds()
        end
        function Toggle:ResetKey()
            Toggle:SetKey(Toggle.DefaultKey)
            Toggle:SetMode(Toggle.DefaultMode)
        end
        local function openModes()
            Library._openModeMenu(Badge, Toggle.Mode, function(mode) Toggle:SetMode(mode) end)
        end
        -- PC: click = rebind, right-click = mode menu. Touch (no keyboard): tap = mode menu.
        OnTap(Badge, function()
            if Library.IsMobile then openModes() return end
            if listening then return end
            listening = true
            Library._listening = true
            renderBadge()
        end)
        Connect(Badge.MouseButton2Click, openModes)
        Connect(Badge.MouseEnter, function() if not listening then Badge.TextColor3 = T.Text end end)
        Connect(Badge.MouseLeave, renderBadge)
        Connect(UserInputService.InputBegan, function(input, gpe)
            if listening then
                local key = CaptureKey(input)
                if key == nil then return end
                listening = false
                task.defer(function() Library._listening = false end)
                if key == Enum.KeyCode.Escape or key == Enum.KeyCode.Backspace then key = nil end
                Toggle:SetKey(key)
                return
            end
            if gpe or Library._listening or UserInputService:GetFocusedTextBox() then return end
            if KeyMatches(input, Toggle.Key) then
                if Toggle.Mode == "Toggle" then
                    Toggle:Set(not Toggle.Value)
                elseif Toggle.Mode == "Hold" then
                    Toggle:Set(true)
                end
            end
        end)
        Connect(UserInputService.InputEnded, function(input)
            if Toggle.Mode == "Hold" and Toggle.Value and KeyMatches(input, Toggle.Key) then Toggle:Set(false) end
        end)
        table.insert(Library.KeybindEntries, {
            Name = cfg.ListName or ((cfg.Name == nil or cfg.Name == "Enabled") and self.Title or cfg.Name),
            Key = function() return Toggle.Key end,
            Active = function() return Toggle.Value end,
            Mode = function() return Toggle.Mode end,
        })
        table.insert(Library.Refreshers, renderBadge)
        renderBadge()
    end

    local function render(instant)
        local t = instant and 0 or 0.2
        local on = Toggle.Value
        Tween(Track, { BackgroundColor3 = on and T.Accent or (hovering and T.ToggleOff:Lerp(T.SubText, 0.25) or T.ToggleOff) }, t)
        Tween(Knob, {
            Position = on and UDim2.new(0, 16, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
            BackgroundColor3 = on and OnAccent() or T.SubText,
        }, t)
    end

    function Toggle:Set(value)
        Toggle.Value = value == true
        SetFlag(cfg, Toggle.Value)
        render()
        if bindable then Library._refreshKeybinds() end
        SafeCall(cfg.Callback, Toggle.Value)
        SafeCall(Toggle.Changed, Toggle.Value)
    end
    function Toggle:Get() return Toggle.Value end
    function Toggle:Encode()
        if bindable then return { v = Toggle.Value, k = Toggle.Key and tostring(Toggle.Key) or "None", m = Toggle.Mode } end
        return Toggle.Value
    end
    function Toggle:Decode(v)
        if type(v) == "table" then
            if bindable then
                Toggle:SetKey(ParseKey(v.k))
                if v.m == "Always" or v.m == "Toggle" or v.m == "Hold" then Toggle.Mode = v.m end
            end
            Toggle:Set(v.v == true)
        else
            Toggle:Set(v == true)
        end
    end

    Connect(hit.MouseEnter, function() hovering = true render() end)
    Connect(hit.MouseLeave, function() hovering = false render() end)
    OnTap(hit, function() Toggle:Set(not Toggle.Value) end)
    table.insert(Library.Refreshers, function() render(true) end)
    Register(Toggle, cfg)
    render(true)
    if bindable then Library._refreshKeybinds() end
    return Toggle
end

local function MakeButton(parent, bcfg, size, order)
    local btn = Create("TextButton", {
        Size = size,
        AutoButtonColor = false,
        Text = bcfg.Name or "Button",
        Font = FONT_BOLD,
        TextSize = 12,
        LayoutOrder = order or 0,
        Theme = { BackgroundColor3 = "Element", TextColor3 = "Text" },
        Parent = parent,
    }, { Corner(5) })
    Connect(btn.MouseEnter, function() Tween(btn, { BackgroundColor3 = T.ElementHover }, 0.15) end)
    Connect(btn.MouseLeave, function() Tween(btn, { BackgroundColor3 = T.Element }, 0.15) end)
    OnTap(btn, function()
        btn.BackgroundColor3 = T.Accent:Lerp(T.Element, 0.5)
        Tween(btn, { BackgroundColor3 = T.ElementHover }, 0.35)
        SafeCall(bcfg.Callback)
    end)
    return btn
end

function Section:AddButton(cfg)
    cfg = cfg or {}
    local row = self:_row(28, false, cfg.Name)
    local btn = MakeButton(row, cfg, UDim2.fromScale(1, 1))
    return { Instance = btn, SetText = function(_, t) btn.Text = t end }
end

function Section:AddButtons(list)
    list = list or {}
    local names = {}
    for _, b in ipairs(list) do table.insert(names, b.Name or "") end
    local row = self:_row(28, false, table.concat(names, " "))
    List(4, true).Parent = row
    local n, out = math.max(#list, 1), {}
    for i, b in ipairs(list) do
        out[i] = MakeButton(row, b, UDim2.new(1 / n, -4 * (n - 1) / n, 1, 0), i)
    end
    return out
end

function Section:AddSlider(cfg)
    cfg = cfg or {}
    local min, max = cfg.Min or 0, cfg.Max or 100
    local inc = cfg.Increment or 1
    local decimals = 0
    do
        local s = tostring(inc)
        local dot = s:find("%.")
        if dot then decimals = #s - dot end
    end
    local function snap(v)
        v = math.clamp(v, min, max)
        v = min + math.floor((v - min) / inc + 0.5) * inc
        return math.clamp(tonumber(string.format("%." .. decimals .. "f", v)), min, max)
    end
    local function fmt(v)
        return string.format("%." .. decimals .. "f", v) .. (cfg.Suffix or "")
    end

    local Slider = { Type = "Slider", Value = snap(cfg.Default or min) }
    Slider.Default = Slider.Value
    local H = HeadHeight(cfg)
    local row = self:_row(H + 14, true, SearchText(cfg))
    NameDesc(row, cfg, 90)
    local ValueBox = Create("TextBox", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.fromOffset(80, 16),
        BackgroundTransparency = 1,
        Font = FONT_MED,
        TextSize = 12,
        TextXAlignment = RIGHT,
        ClearTextOnFocus = false,
        Text = "",
        Theme = { TextColor3 = "SubText" },
        Parent = row,
    })
    local Track = Create("Frame", { Position = UDim2.new(0, 0, 1, -4), Size = UDim2.new(1, 0, 0, 4), Theme = { BackgroundColor3 = "ToggleOff" }, Parent = row }, { Corner(2) })
    local Fill = Create("Frame", { Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0, Theme = { BackgroundColor3 = "Accent" }, Parent = Track }, { Corner(2) })
    local Knob = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = WHITE, ZIndex = 2, Parent = Track }, { Corner(5), Stroke("Panel", 2) })
    local hit = Hitbox(Track, UDim2.new(1, 10, 0, 18), UDim2.new(0, -5, 0.5, -9))

    local function render(instant)
        local a = (max > min) and (Slider.Value - min) / (max - min) or 0
        Tween(Fill, { Size = UDim2.new(a, 0, 1, 0) }, instant and 0 or 0.1)
        Tween(Knob, { Position = UDim2.new(a, 0, 0.5, 0) }, instant and 0 or 0.1)
        ValueBox.Text = fmt(Slider.Value)
    end

    function Slider:Set(value)
        value = snap(tonumber(value) or Slider.Value)
        local changed = value ~= Slider.Value
        Slider.Value = value
        SetFlag(cfg, value)
        render()
        if changed then
            SafeCall(cfg.Callback, value)
            SafeCall(Slider.Changed, value)
        end
    end
    function Slider:Get() return Slider.Value end
    function Slider:Encode() return Slider.Value end
    function Slider:Decode(v) Slider:Set(v) end

    local dragging = false
    local function update(x)
        local a = math.clamp((x - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
        Slider:Set(min + (max - min) * a)
    end
    Connect(hit.InputBegan, function(input)
        if not IsPress(input) then return end
        dragging = true
        update(input.Position.X)
        Tween(Knob, { Size = UDim2.fromOffset(13, 13) }, 0.15)
    end)
    Connect(UserInputService.InputChanged, function(input)
        if dragging and IsMove(input) then update(input.Position.X) end
    end)
    Connect(UserInputService.InputEnded, function(input)
        if dragging and IsPress(input) then
            dragging = false
            Tween(Knob, { Size = UDim2.fromOffset(10, 10) }, 0.15)
        end
    end)
    Connect(ValueBox.Focused, function() ValueBox.Text = string.format("%." .. decimals .. "f", Slider.Value) end)
    Connect(ValueBox.FocusLost, function()
        local n = tonumber((ValueBox.Text:gsub("[^%d%.%-]", "")))
        if n then Slider:Set(n) end
        render(true)
    end)

    Register(Slider, cfg)
    render(true)
    return Slider
end

function Section:AddDropdown(cfg)
    cfg = cfg or {}
    local multi = cfg.Multi == true
    local H = HeadHeight(cfg)
    local FY, FH = H + 6, 28
    local CLOSED = FY + FH

    local function toSet(v)
        local set = {}
        if type(v) == "table" then
            for k, x in pairs(v) do
                if x == true then set[k] = true elseif type(k) == "number" then set[x] = true end
            end
        elseif v ~= nil then
            set[v] = true
        end
        return set
    end

    local Dropdown = { Type = "Dropdown", Multi = multi, Options = cfg.Options or {}, Open = false, Default = cfg.Default }
    Dropdown.Value = multi and toSet(cfg.Default) or cfg.Default

    local row = self:_row(CLOSED, true, SearchText(cfg))
    row.ClipsDescendants = true
    NameDesc(row, cfg, 0)

    local Field = Create("TextButton", { Position = UDim2.fromOffset(0, FY), Size = UDim2.new(1, 0, 0, FH), AutoButtonColor = false, Text = "", Theme = { BackgroundColor3 = "Field" }, Parent = row }, { Corner(5) })
    local Selected = Text({ Font = FONT_MED, TextSize = 12, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -36, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = Field })
    local Chev = Image("chevron-down", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, 0), Size = UDim2.fromOffset(14, 14), Theme = { ImageColor3 = "SubText" }, Parent = Field })

    local OptList = Create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, CLOSED + 4),
        Size = UDim2.new(1, 0, 0, 0),
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = AUTO_Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Theme = { BackgroundColor3 = "Field", ScrollBarImageColor3 = "Divider" },
        Parent = row,
    }, { Corner(5), Pad(4, 4, 4, 4), List(2) })

    local items = {}
    local function isSelected(opt)
        if multi then return Dropdown.Value[opt] == true end
        return Dropdown.Value == opt
    end
    local function displayText()
        if multi then
            local out = {}
            for _, o in ipairs(Dropdown.Options) do
                if Dropdown.Value[o] then table.insert(out, tostring(o)) end
            end
            return #out > 0 and table.concat(out, ", ") or nil
        end
        return Dropdown.Value ~= nil and tostring(Dropdown.Value) or nil
    end
    local function renderItems(instant)
        local t = instant and 0 or 0.15
        for opt, it in pairs(items) do
            local s = isSelected(opt)
            Tween(it.Label, { TextColor3 = s and T.Text or T.SubText }, t)
            Tween(it.Bar, { BackgroundTransparency = s and 0 or 1, BackgroundColor3 = T.Accent }, t)
            Tween(it.Btn, { BackgroundTransparency = s and 0 or 1, BackgroundColor3 = T.Element }, t)
        end
        local txt = displayText()
        Selected.Text = txt or "None"
        Selected.TextColor3 = txt and T.Text or T.SubText
    end
    local function listHeight()
        local n = math.min(#Dropdown.Options, cfg.MaxVisible or 6)
        return n * 26 + math.max(n - 1, 0) * 2 + 8
    end

    function Dropdown:Toggle(state)
        if state == nil then state = not Dropdown.Open end
        Dropdown.Open = state
        local h = state and listHeight() or 0
        Tween(OptList, { Size = UDim2.new(1, 0, 0, h) }, 0.25)
        Tween(row, { Size = UDim2.new(1, 0, 0, CLOSED + (state and h + 4 or 0)) }, 0.25)
        Tween(Chev, { Rotation = state and 180 or 0 }, 0.25)
    end

    function Dropdown:Set(value)
        if multi then Dropdown.Value = toSet(value) else Dropdown.Value = value end
        SetFlag(cfg, Dropdown.Value)
        renderItems()
        SafeCall(cfg.Callback, Dropdown.Value)
        SafeCall(Dropdown.Changed, Dropdown.Value)
    end
    function Dropdown:Get() return Dropdown.Value end
    function Dropdown:Encode()
        if not multi then return Dropdown.Value end
        local out = {}
        for _, o in ipairs(Dropdown.Options) do
            if Dropdown.Value[o] then table.insert(out, o) end
        end
        return out
    end
    function Dropdown:Decode(v) Dropdown:Set(v) end

    local function build()
        for _, it in pairs(items) do it.Btn:Destroy() end
        items = {}
        for i, opt in ipairs(Dropdown.Options) do
            local btn = Create("TextButton", { Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = T.Element, BackgroundTransparency = 1, AutoButtonColor = false, Text = "", LayoutOrder = i, Parent = OptList }, { Corner(4) })
            local bar = Create("Frame", { Size = UDim2.fromOffset(3, 12), Position = UDim2.new(0, 6, 0.5, -6), BackgroundColor3 = T.Accent, BackgroundTransparency = 1, BorderSizePixel = 0, Parent = btn }, { Corner(2) })
            local lbl = Text({ Text = tostring(opt), Font = FONT_MED, TextSize = 12, TextColor3 = T.SubText, Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -22, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = btn })
            items[opt] = { Btn = btn, Bar = bar, Label = lbl }
            Connect(btn.MouseEnter, function() if not isSelected(opt) then Tween(lbl, { TextColor3 = T.Text }, 0.1) end end)
            Connect(btn.MouseLeave, function() if not isSelected(opt) then Tween(lbl, { TextColor3 = T.SubText }, 0.1) end end)
            OnTap(btn, function()
                if multi then
                    local set = table.clone(Dropdown.Value)
                    set[opt] = (not set[opt]) or nil
                    Dropdown:Set(set)
                else
                    Dropdown:Set(opt)
                    Dropdown:Toggle(false)
                end
            end)
        end
        renderItems(true)
    end

    function Dropdown:Refresh(options, keepValue)
        Dropdown.Options = options or {}
        if not keepValue then Dropdown.Value = multi and {} or nil end
        SetFlag(cfg, Dropdown.Value)
        build()
        if Dropdown.Open then Dropdown:Toggle(true) end
    end

    Connect(Field.MouseEnter, function() Tween(Field, { BackgroundColor3 = T.Element }, 0.15) end)
    Connect(Field.MouseLeave, function() Tween(Field, { BackgroundColor3 = T.Field }, 0.15) end)
    OnTap(Field, function() Dropdown:Toggle() end)
    table.insert(Library.Refreshers, function() renderItems(true) end)
    Register(Dropdown, cfg)
    build()
    return Dropdown
end

function Section:AddInput(cfg)
    cfg = cfg or {}
    local Input = { Type = "Input", Value = cfg.Default or "", Default = cfg.Default or "" }
    local row = self:_row(50, false, cfg.Name)
    Text({ Text = cfg.Name or "Input", Font = FONT_MED, TextSize = 13, Size = UDim2.new(1, 0, 0, 16), Parent = row })
    local Box = Create("TextBox", {
        Position = UDim2.fromOffset(0, 22),
        Size = UDim2.new(1, 0, 0, 28),
        Font = FONT_MED,
        TextSize = 12,
        PlaceholderText = cfg.Placeholder or "",
        Text = tostring(Input.Value),
        ClearTextOnFocus = false,
        TextXAlignment = LEFT,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ClipsDescendants = true,
        Theme = { BackgroundColor3 = "Field", TextColor3 = "Text", PlaceholderColor3 = "SubText" },
        Parent = row,
    }, { Corner(5), Pad(0, 10, 0, 10) })
    local BoxStroke = Create("UIStroke", { Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "Accent" }, Parent = Box })
    Input.Instance = Box

    function Input:Set(value)
        Input.Value = value
        Box.Text = tostring(value)
        SetFlag(cfg, value)
        SafeCall(cfg.Callback, value)
        SafeCall(Input.Changed, value)
    end
    function Input:Get() return Input.Value end
    function Input:Encode() return Input.Value end
    function Input:Decode(v) Input:Set(v) end

    local function submit()
        local txt = Box.Text
        if cfg.Numeric then
            local n = tonumber(txt)
            if not n then Box.Text = tostring(Input.Value) return end
            txt = n
        end
        if txt ~= Input.Value then Input:Set(txt) end
    end

    Connect(Box.Focused, function() Tween(BoxStroke, { Transparency = 0.35 }, 0.15) end)
    Connect(Box.FocusLost, function()
        Tween(BoxStroke, { Transparency = 1 }, 0.15)
        submit()
        if cfg.ClearOnSubmit then Box.Text = "" end
    end)
    if cfg.Live then
        Connect(Box:GetPropertyChangedSignal("Text"), function()
            if Box:IsFocused() then submit() end
        end)
    end

    Register(Input, cfg)
    return Input
end

function Section:AddKeybind(cfg)
    cfg = cfg or {}
    -- Mode (Linoria key picker): Toggle = press flips the state, Hold = active while held, Always = always active.
    -- cfg.NoModes hides the mode menu (menu key). State: Keybind.Active / Keybind:GetState(); Callback(state) on change.
    local Keybind = { Type = "Keybind", Value = cfg.Default, Default = cfg.Default, Mode = cfg.Mode or "Toggle" }
    Keybind.DefaultMode = Keybind.Mode
    Keybind.Active = Keybind.Mode == "Always"
    local H = HeadHeight(cfg)
    local row = self:_row(H, true, SearchText(cfg))
    NameDesc(row, cfg, 90)
    local Badge = Create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0, H / 2),
        Size = UDim2.new(0, 0, 0, 18),
        AutomaticSize = AUTO_X,
        BackgroundTransparency = 1,
        Font = FONT_MED,
        TextSize = 12,
        AutoButtonColor = false,
        TextXAlignment = RIGHT,
        Text = "",
        TextColor3 = T.SubText,
        Parent = row,
    })

    local listening = false
    local function render()
        Badge.Text = listening and "[...]" or ("[" .. KeyName(Keybind.Value) .. "]")
        Badge.TextColor3 = listening and T.Accent or T.SubText
    end

    local function setActive(state)
        if Keybind.Active == state then return end
        Keybind.Active = state
        Library._refreshKeybinds()
        SafeCall(cfg.Callback, state)
    end

    function Keybind:Set(key)
        Keybind.Value = key
        if Keybind.Mode ~= "Always" then Keybind.Active = false end
        SetFlag(cfg, key)
        render()
        Library._refreshKeybinds()
        SafeCall(cfg.ChangedCallback, key)
        SafeCall(Keybind.Changed, key)
    end
    function Keybind:SetMode(mode)
        Keybind.Mode = mode
        setActive(mode == "Always")
        Library._refreshKeybinds()
    end
    function Keybind:ResetKey() Keybind:SetMode(Keybind.DefaultMode) end
    function Keybind:Get() return Keybind.Value end
    function Keybind:GetState() return Keybind.Active end
    function Keybind:Encode() return { k = Keybind.Value and tostring(Keybind.Value) or "None", m = Keybind.Mode } end
    function Keybind:Decode(v)
        local keyText = type(v) == "table" and v.k or v
        local key = ParseKey(keyText)
        if key then
            Keybind:Set(key)
        elseif not cfg.NoClear then
            Keybind:Set(nil)
        end
        if type(v) == "table" and (v.m == "Always" or v.m == "Toggle" or v.m == "Hold") then Keybind:SetMode(v.m) end
    end

    local function openModes()
        if cfg.NoModes then return end
        Library._openModeMenu(Badge, Keybind.Mode, function(mode) Keybind:SetMode(mode) end)
    end
    -- PC: click = rebind, right-click = mode menu. Touch (no keyboard): tap = mode menu.
    OnTap(Badge, function()
        if Library.IsMobile and not cfg.NoModes then openModes() return end
        if listening then return end
        listening = true
        Library._listening = true
        render()
    end)
    Connect(Badge.MouseButton2Click, openModes)
    Connect(Badge.MouseEnter, function() if not listening then Badge.TextColor3 = T.Text end end)
    Connect(Badge.MouseLeave, function() render() end)

    Connect(UserInputService.InputBegan, function(input, gpe)
        if listening then
            local key = CaptureKey(input)
            if key == nil then return end
            listening = false
            task.defer(function() Library._listening = false end)
            if key == Enum.KeyCode.Escape or key == Enum.KeyCode.Backspace then
                if cfg.NoClear then render() return end
                key = nil
            end
            Keybind:Set(key)
            return
        end
        if gpe or Library._listening or UserInputService:GetFocusedTextBox() then return end
        if KeyMatches(input, Keybind.Value) then
            if Keybind.Mode == "Toggle" then
                setActive(not Keybind.Active)
            elseif Keybind.Mode == "Hold" then
                setActive(true)
            end
            SafeCall(cfg.Pressed, Keybind.Value)
        end
    end)
    Connect(UserInputService.InputEnded, function(input)
        if Keybind.Mode == "Hold" and Keybind.Active and KeyMatches(input, Keybind.Value) then setActive(false) end
    end)

    if not cfg.NoList then
        table.insert(Library.KeybindEntries, {
            Name = cfg.ListName or cfg.Name or "Keybind",
            Key = function() return Keybind.Value end,
            Active = function() return Keybind.Active end,
            Mode = function() return Keybind.Mode end,
        })
    end
    table.insert(Library.Refreshers, render)
    Register(Keybind, cfg)
    render()
    Library._refreshKeybinds()
    return Keybind
end

function Section:AddColorPicker(cfg)
    cfg = cfg or {}
    local H = HeadHeight(cfg)
    local PANEL = 154
    local ColorPicker = { Type = "ColorPicker", Value = cfg.Default or WHITE, Open = false }
    ColorPicker.Default = ColorPicker.Value
    local h, s, v = ColorPicker.Value:ToHSV()

    local row = self:_row(H, true, SearchText(cfg))
    row.ClipsDescendants = true
    NameDesc(row, cfg, 44)
    local Swatch = Create("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0, H / 2), Size = UDim2.fromOffset(28, 14), BackgroundColor3 = ColorPicker.Value, Parent = row }, { Corner(4), Stroke("Divider") })
    local headHit = Hitbox(row, UDim2.new(1, 0, 0, H + 8), UDim2.fromOffset(0, -4))

    local Panel = Create("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, H + 10), Size = UDim2.new(1, 0, 0, PANEL - 10), Parent = row })
    local SV = Create("Frame", { Size = UDim2.new(1, 0, 0, 96), BackgroundColor3 = Color3.fromHSV(h, 1, 1), Parent = Panel }, { Corner(5) })
    Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, Parent = SV }, {
        Corner(5), Create("UIGradient", { Transparency = NumberSequence.new(0, 1) }),
    })
    Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), Parent = SV }, {
        Corner(5), Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }),
    })
    local SVCursor = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1, ZIndex = 3, Parent = SV }, {
        Corner(5), Create("UIStroke", { Color = WHITE, Thickness = 2 }),
    })
    local svHit = Hitbox(SV)

    local keys = {}
    for i = 0, 6 do table.insert(keys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((i / 6) % 1, 1, 1))) end
    local Hue = Create("Frame", { Position = UDim2.fromOffset(0, 104), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = WHITE, Parent = Panel }, {
        Corner(4), Create("UIGradient", { Color = ColorSequence.new(keys) }),
    })
    local HueCursor = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 14), BackgroundColor3 = WHITE, ZIndex = 3, Parent = Hue }, {
        Corner(2), Create("UIStroke", { Color = Color3.new(0, 0, 0), Transparency = 0.6 }),
    })
    local hueHit = Hitbox(Hue, UDim2.new(1, 0, 0, 20), UDim2.fromOffset(0, -6))

    local Hex = Create("TextBox", {
        Position = UDim2.fromOffset(0, 120),
        Size = UDim2.new(1, 0, 0, 24),
        Font = FONT_MED,
        TextSize = 12,
        Text = "",
        ClearTextOnFocus = false,
        Theme = { BackgroundColor3 = "Field", TextColor3 = "Text" },
        Parent = Panel,
    }, { Corner(5) })

    local function render()
        local c = Color3.fromHSV(h, s, v)
        ColorPicker.Value = c
        Swatch.BackgroundColor3 = c
        SV.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
        SVCursor.Position = UDim2.new(s, 0, 1 - v, 0)
        HueCursor.Position = UDim2.new(h, 0, 0.5, 0)
        Hex.Text = "#" .. c:ToHex():upper()
    end
    local function commit()
        SetFlag(cfg, ColorPicker.Value)
        SafeCall(cfg.Callback, ColorPicker.Value)
        SafeCall(ColorPicker.Changed, ColorPicker.Value)
    end

    function ColorPicker:Set(color)
        h, s, v = color:ToHSV()
        render()
        commit()
    end
    function ColorPicker:Get() return ColorPicker.Value end
    function ColorPicker:Encode() return ColorPicker.Value:ToHex() end
    function ColorPicker:Decode(hex)
        local ok, c = pcall(Color3.fromHex, tostring(hex))
        if ok and c then ColorPicker:Set(c) end
    end
    function ColorPicker:Toggle(state)
        if state == nil then state = not ColorPicker.Open end
        ColorPicker.Open = state
        Tween(row, { Size = UDim2.new(1, 0, 0, state and H + PANEL or H) }, 0.25)
    end

    local dragSV, dragHue = false, false
    local function updateSV(pos)
        s = math.clamp((pos.X - SV.AbsolutePosition.X) / SV.AbsoluteSize.X, 0, 1)
        v = 1 - math.clamp((pos.Y - SV.AbsolutePosition.Y) / SV.AbsoluteSize.Y, 0, 1)
        render()
        commit()
    end
    local function updateHue(pos)
        h = math.clamp((pos.X - Hue.AbsolutePosition.X) / Hue.AbsoluteSize.X, 0, 1)
        render()
        commit()
    end
    Connect(svHit.InputBegan, function(input) if IsPress(input) then dragSV = true updateSV(input.Position) end end)
    Connect(hueHit.InputBegan, function(input) if IsPress(input) then dragHue = true updateHue(input.Position) end end)
    Connect(UserInputService.InputChanged, function(input)
        if not IsMove(input) then return end
        if dragSV then updateSV(input.Position) elseif dragHue then updateHue(input.Position) end
    end)
    Connect(UserInputService.InputEnded, function(input)
        if IsPress(input) then dragSV, dragHue = false, false end
    end)
    Connect(Hex.FocusLost, function()
        local ok, c = pcall(Color3.fromHex, (Hex.Text:gsub("#", "")))
        if ok and c then ColorPicker:Set(c) else render() end
    end)
    OnTap(headHit, function() ColorPicker:Toggle() end)

    Register(ColorPicker, cfg)
    render()
    return ColorPicker
end

function Section:AddLabel(text)
    local row = self:_row(nil, false, text)
    local lbl = Text({
        Text = text or "",
        Font = FONT_MED,
        TextSize = 12,
        Theme = { TextColor3 = "SubText" },
        TextWrapped = true,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = AUTO_Y,
        Parent = row,
    })
    return { Instance = lbl, Set = function(_, t) lbl.Text = t end }
end

function Section:AddParagraph(cfg)
    cfg = cfg or {}
    local row = self:_row(nil, false, (cfg.Title or "") .. " " .. (cfg.Content or ""))
    local box = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = AUTO_Y,
        Theme = { BackgroundColor3 = "Field" },
        Parent = row,
    }, { Corner(5), Pad(9, 10, 10, 10), List(3) })
    local title = Text({ Text = cfg.Title or "", Font = FONT_BOLD, TextSize = 12, Size = UDim2.new(1, 0, 0, 15), LayoutOrder = 1, Parent = box })
    local body = Text({ Text = cfg.Content or "", Font = FONT_MED, TextSize = 12, Theme = { TextColor3 = "SubText" }, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = 2, Parent = box })
    return {
        Set = function(_, t, c)
            if t then title.Text = t end
            if c then body.Text = c end
        end,
    }
end

function Section:AddDivider()
    local row = self:_row(1, false, "")
    row.BackgroundTransparency = 0
    row.BorderSizePixel = 0
    Paint(row, "BackgroundColor3", "Divider")
end

---------------------------------------------------------------------------
-- window
---------------------------------------------------------------------------
local RunService = game:GetService("RunService")

local function SplitTitle(s)
    local a, b = s:match("^(.*%s)(%S+)$")
    if not a then return "", s end
    return a, b
end

local function FormatLeft(sec)
    if sec == nil then return "N/A" end
    if sec == math.huge or sec > 315360000 then return "Lifetime" end
    if sec <= 0 then return "Expired" end
    local d, h = math.floor(sec / 86400), math.floor(sec % 86400 / 3600)
    local m, s = math.floor(sec % 3600 / 60), math.floor(sec % 60)
    if d > 0 then return string.format("%dd %dh left", d, h) end
    if h > 0 then return string.format("%dh %dm left", h, m) end
    if m > 0 then return string.format("%dm %ds left", m, s) end
    return string.format("%ds left", s)
end

function Library:CreateWindow(cfg)
    cfg = cfg or {}
    if cfg.ToggleKey then Library.ToggleKey = cfg.ToggleKey end
    if cfg.Accent then T.Accent = cfg.Accent end
    if cfg.Folder then Library.Folder = cfg.Folder end

    local SIZE      = cfg.Size or UDim2.fromOffset(747, 523)   -- his session size 2026-11-08 (with UI Scale 111%)
    local SIDE_OPEN = 214
    local SIDE_SHUT = 64
    local M         = 12
    local HEADER    = 50
    local MIN_W, MIN_H = 520, 360
    local Window = { Tabs = {}, Query = "", Collapsed = false }
    Library.Window = Window
    local side = SIDE_OPEN

    local Gui = Create("ScreenGui", {
        Name = "TN_" .. HttpService:GenerateGUID(false):sub(1, 8),
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 10000,
    })
    Mount(Gui)
    Library.Gui = Gui

    local Root = Create("Frame", { Name = "Root", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = SIZE, BackgroundTransparency = 1, Parent = Gui })
    local MainScale = Create("UIScale", { Scale = 1, Parent = Root })
    Library.Main, Library.MainScale = Root, MainScale
    local Main = Create("Frame", { Size = UDim2.fromScale(1, 1), Theme = { BackgroundColor3 = "Background" }, Parent = Root }, { Corner(8) })

    -- tooltip for the collapsed sidebar
    local Tip = Create("Frame", { AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(0, 26), AutomaticSize = AUTO_X, Visible = false, ZIndex = 20, Theme = { BackgroundColor3 = "ElementHover" }, Parent = Gui }, { Corner(6), Pad(0, 10, 0, 10) })
    local TipText = Text({ Font = FONT_MED, TextSize = 12, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = AUTO_X, ZIndex = 21, Parent = Tip })
    local function ShowTip(obj, text)
        if not Window.Collapsed then return end
        TipText.Text = text
        local p, s = obj.AbsolutePosition, obj.AbsoluteSize
        Tip.Position = UDim2.fromOffset(p.X + s.X + 10, p.Y + s.Y / 2)
        Tip.Visible = true
    end
    local function HideTip() Tip.Visible = false end

    -- sidebar ---------------------------------------------------------------
    local Sidebar = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0, side, 1, 0), ClipsDescendants = true, Parent = Main })
    local Brand = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 58), Parent = Sidebar })
    local LogoBtn = Create("TextButton", { BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Position = UDim2.fromOffset(16, 14), Size = UDim2.fromOffset(28, 30), Parent = Brand })
    local BrandDino = Dino(LogoBtn, UDim2.fromScale(1, 1))
    local ExpandIcon = Image("sidebar", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(18, 18), Visible = false, Theme = { ImageColor3 = "Text" }, Parent = LogoBtn })
    local TitleLbl = Text({ RichText = true, Font = FONT_BOLD, TextSize = 14, Position = UDim2.fromOffset(54, 14), Size = UDim2.new(1, -100, 0, 16), Parent = Brand })
    local SubLbl = Text({ Text = "", Font = FONT_MED, TextSize = 12, Theme = { TextColor3 = "SubText" }, Position = UDim2.fromOffset(54, 31), Size = UDim2.new(1, -100, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd, Parent = Brand })
    -- subtitle is optional; without one the title sits centred next to the dino
    local function setSubtitle(t)
        SubLbl.Text = t or ""
        SubLbl.Visible = t ~= nil and t ~= ""
        TitleLbl.Position = UDim2.fromOffset(54, SubLbl.Visible and 14 or 21)
    end
    setSubtitle(cfg.Subtitle)
    local CollapseBtn = Create("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 15), Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 1, AutoButtonColor = false, Text = "", Theme = { BackgroundColor3 = "Element" }, Parent = Brand }, { Corner(6) })
    local CollapseIcon = Image("sidebar", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), Theme = { ImageColor3 = "SubText" }, Parent = CollapseBtn })

    local titleStr = cfg.Title or "The Network"
    local function paintTitle()
        local a, b = SplitTitle(titleStr)
        TitleLbl.Text = Esc(a) .. '<font color="#' .. T.Accent:ToHex() .. '">' .. Esc(b) .. "</font>"
    end
    paintTitle()
    table.insert(Library.Refreshers, paintTitle)

    local TabList = Create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 60),
        Size = UDim2.new(1, 0, 1, -(60 + 68)),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = AUTO_Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = Sidebar,
    }, { Pad(6, 12, 6, 12), List(6) })

    -- bottom card: license time left only
    local Card = Create("Frame", { Position = UDim2.new(0, 12, 1, -56), Size = UDim2.new(1, -24, 0, 44), ClipsDescendants = true, Theme = { BackgroundColor3 = "Panel" }, Parent = Sidebar }, { Corner(6) })
    local CardTitle = Text({ Text = "License", Font = FONT_BOLD, TextSize = 13, Position = UDim2.fromOffset(12, 7), Size = UDim2.new(1, -20, 0, 15), Parent = Card })
    local LeftLbl = Text({ Font = FONT_MED, TextSize = 11, Theme = { TextColor3 = "SubText" }, Position = UDim2.fromOffset(12, 23), Size = UDim2.new(1, -20, 0, 13), TextTruncate = Enum.TextTruncate.AtEnd, Parent = Card })
    -- collapsed rail: the card shrinks to a clock icon (hover = tooltip with the time left)
    local CardIcon = Image("clock", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), ImageTransparency = 1, Theme = { ImageColor3 = "SubText" }, Parent = Card })
    local CardHit = Hitbox(Card)

    -- expiry: cfg.Expires (unix time), cfg.SecondsLeft, or Luarmor's LRM_SecondsLeft if it is global
    local expiresAt
    local statusText = cfg.Status
    local function setSecondsLeft(sec)
        if type(sec) ~= "number" then expiresAt = nil
        elseif sec == math.huge then expiresAt = math.huge
        else expiresAt = os.time() + sec end
    end
    if type(cfg.Expires) == "number" then
        expiresAt = cfg.Expires
    elseif cfg.SecondsLeft ~= nil then
        setSecondsLeft(cfg.SecondsLeft)
    else
        setSecondsLeft(rawget(genv, "LRM_SecondsLeft") or rawget(_G, "LRM_SecondsLeft"))
    end
    local function leftText()
        if statusText then return statusText end
        if expiresAt == nil then return FormatLeft(nil) end
        if expiresAt == math.huge then return FormatLeft(math.huge) end
        return FormatLeft(expiresAt - os.time())
    end
    local tick -- set after the watermark exists

    -- header ----------------------------------------------------------------
    local Content = Create("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(side, 0), Size = UDim2.new(1, -(side + M), 1, 0), Parent = Main })
    local Header = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, HEADER), Parent = Content })
    local HeadIcon = Image(nil, { Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(2, 17), Theme = { ImageColor3 = "Accent" }, Parent = Header })
    local HeadTitle = Text({ Font = FONT_BOLD, TextSize = 13, Position = UDim2.fromOffset(30, 11), Size = UDim2.new(0, 0, 0, 16), AutomaticSize = AUTO_X, Parent = Header })
    local HeadDesc = Text({ Font = FONT_MED, TextSize = 11, Theme = { TextColor3 = "SubText" }, Position = UDim2.fromOffset(30, 28), Size = UDim2.new(0, 0, 0, 14), AutomaticSize = AUTO_X, Parent = Header })

    local Gear = Create("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 10), Size = UDim2.fromOffset(32, 32), AutoButtonColor = false, Text = "", Theme = { BackgroundColor3 = "Panel" }, Parent = Header }, { Corner(6) })
    local GearIcon = Image("settings", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), Theme = { ImageColor3 = "SubText" }, Parent = Gear })

    local SearchFrame = Create("Frame", { Position = UDim2.fromOffset(200, 10), Size = UDim2.new(1, -240, 0, 32), Theme = { BackgroundColor3 = "Panel" }, Parent = Header }, { Corner(6) })
    local SearchStroke = Create("UIStroke", { Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "Accent" }, Parent = SearchFrame })
    Image("search", { Position = UDim2.new(0, 10, 0.5, -7), Size = UDim2.fromOffset(14, 14), Theme = { ImageColor3 = "SubText" }, Parent = SearchFrame })
    local Search = Create("TextBox", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(31, 0),
        Size = UDim2.new(1, -39, 1, 0),
        Font = FONT_MED,
        TextSize = 12,
        Text = "",
        PlaceholderText = Library.IsMobile and "Search..." or "Search... (Ctrl + K)",
        ClearTextOnFocus = false,
        TextXAlignment = LEFT,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Theme = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
        Parent = SearchFrame,
    })

    -- title + description are always shown in full (labels auto-size to the rendered text);
    -- the search bar takes whatever space is left before the gear
    local function layoutHeader()
        local tw = math.max(HeadTitle.AbsoluteSize.X, HeadDesc.AbsoluteSize.X) / math.max(MainScale.Scale, 0.01)
        local left = 30 + math.ceil(tw) + 20
        SearchFrame.Position = UDim2.fromOffset(left, 10)
        SearchFrame.Size = UDim2.new(1, -(left + 40), 0, 32)
    end
    Connect(HeadTitle:GetPropertyChangedSignal("AbsoluteSize"), layoutHeader)
    Connect(HeadDesc:GetPropertyChangedSignal("AbsoluteSize"), layoutHeader)

    -- watermark (top-left): dino | title | FPS | Ping | date + time
    local Stats = game:GetService("Stats")
    local Watermark = Create("Frame", { Position = UDim2.fromOffset(16, 6), Size = UDim2.fromOffset(0, 36), AutomaticSize = AUTO_X, Theme = { BackgroundColor3 = "Background" }, Parent = Gui }, {
        Corner(6), Pad(0, 14, 0, 11), List(11, true, Enum.VerticalAlignment.Center),
    })
    Library.Watermark = Watermark
    Dino(Watermark, UDim2.fromOffset(20, 21)).LayoutOrder = 1
    local function WMText(order, bold)
        return Text({ Font = bold and FONT_BOLD or FONT_MED, TextSize = 15, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = AUTO_X, LayoutOrder = order, Parent = Watermark })
    end
    local function WMSep(order)
        Create("Frame", { BorderSizePixel = 0, Size = UDim2.fromOffset(1, 16), LayoutOrder = order, Theme = { BackgroundColor3 = "Muted" }, Parent = Watermark })
    end
    local WMName = WMText(2, true)
    WMName.Text = cfg.Title or "The Network"
    WMSep(3)
    local WMFps = WMText(4)
    WMSep(5)
    local WMPing = WMText(6)
    WMSep(7)
    local WMDate = WMText(8)
    MakeDraggable(Watermark, Watermark)

    local frames, lastSample = 0, os.clock()
    Connect(RunService.RenderStepped, function() frames += 1 end)
    local function getPing()
        local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
        if ok and type(v) == "number" then return v end
        local ok2, p = pcall(function() return LocalPlayer:GetNetworkPing() * 2000 end)
        return ok2 and p or 0
    end

    -- keybind list: every bound toggle / keybind as "[Key]  Name   Mode", white = active (Linoria-style)
    -- hidden by default on touch devices (no keyboard)
    local KeyList = Create("Frame", { Position = UDim2.new(0, 16, 0.5, -80), Size = UDim2.fromOffset(210, 0), AutomaticSize = AUTO_Y, Visible = not Library.IsMobile, Theme = { BackgroundColor3 = "Background" }, Parent = Gui }, {
        Corner(6), Pad(8, 10, 9, 10), List(5),
    })
    Library.KeybindList = KeyList
    local KHead = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 0, Parent = KeyList })
    Image("keyboard", { Position = UDim2.new(0, 0, 0.5, -7), Size = UDim2.fromOffset(14, 14), Theme = { ImageColor3 = "Text" }, Parent = KHead })
    Text({ Text = "Keybinds", Font = FONT_BOLD, TextSize = 12, Position = UDim2.fromOffset(22, 0), Size = UDim2.new(1, -22, 1, 0), Parent = KHead })
    Create("Frame", { BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 1), LayoutOrder = 1, Theme = { BackgroundColor3 = "Divider" }, Parent = KeyList })
    MakeDraggable(KeyList, KeyList)
    local keyRows = {}
    Library._refreshKeybinds = function()
        if not KeyList.Parent then return end
        for _, r in ipairs(keyRows) do r:Destroy() end
        keyRows = {}
        for i, e in ipairs(Library.KeybindEntries) do
            local key = e.Key()
            if key then
                local active = e.Active()
                local row = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1 + i, Parent = KeyList })
                Text({ Text = "[" .. KeyName(key) .. "]  " .. e.Name, Font = FONT_MED, TextSize = 12, TextColor3 = active and T.Text or T.SubText, Size = UDim2.new(1, -50, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
                Text({ Text = e.Mode(), Font = FONT_MED, TextSize = 11, TextColor3 = active and T.Text or T.Muted, TextXAlignment = RIGHT, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 46, 1, 0), Parent = row })
                table.insert(keyRows, row)
            end
        end
    end
    table.insert(Library.Refreshers, Library._refreshKeybinds)
    Library._refreshKeybinds()

    -- keybind mode menu: right-click a key badge (tap on touch) -> Always / Toggle / Hold, current one white
    local ModeBlocker = Create("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 40, Parent = Gui })
    local ModeMenu = Create("Frame", { Size = UDim2.fromOffset(96, 0), AutomaticSize = AUTO_Y, Visible = false, ZIndex = 41, Theme = { BackgroundColor3 = "Panel" }, Parent = Gui }, {
        Corner(6), Stroke("Divider"), Pad(4, 4, 4, 4), List(2),
    })
    local modeButtons, modePick = {}, nil
    local function closeModes()
        ModeMenu.Visible, ModeBlocker.Visible = false, false
        modePick = nil
    end
    for i, mode in ipairs({ "Always", "Toggle", "Hold" }) do
        local b = Create("TextButton", { Size = UDim2.new(1, 0, 0, Library.IsMobile and 32 or 24), BackgroundTransparency = 1, AutoButtonColor = false, Text = mode, Font = FONT_MED, TextSize = 12, TextXAlignment = LEFT, ZIndex = 42, LayoutOrder = i, Theme = { BackgroundColor3 = "Element" }, Parent = ModeMenu }, { Corner(4), Pad(0, 8, 0, 8) })
        modeButtons[mode] = b
        Connect(b.MouseEnter, function() Tween(b, { BackgroundTransparency = 0 }, 0.1) end)
        Connect(b.MouseLeave, function() Tween(b, { BackgroundTransparency = 1 }, 0.1) end)
        OnTap(b, function()
            local pick = modePick
            closeModes()
            if pick then pick(mode) end
        end)
    end
    OnTap(ModeBlocker, closeModes)
    Library._openModeMenu = function(anchor, current, onPick)
        modePick = onPick
        for mode, b in pairs(modeButtons) do
            b.TextColor3 = mode == current and T.Accent or T.SubText
            b.BackgroundTransparency = 1
        end
        local p, s = anchor.AbsolutePosition, anchor.AbsoluteSize
        ModeMenu.Position = UDim2.fromOffset(p.X + s.X + 6, p.Y - 4)
        ModeBlocker.Visible, ModeMenu.Visible = true, true
    end

    function tick()
        LeftLbl.Text = leftText()
        local now = os.clock()
        WMFps.Text = math.floor(frames / math.max(now - lastSample, 0.001) + 0.5) .. " FPS"
        frames, lastSample = 0, now
        WMPing.Text = math.floor(getPing() + 0.5) .. " Ping"
        WMDate.Text = (os.date("%A, %I:%M %p"):gsub(", 0", ", "))
    end

    local TabHolder = Create("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, HEADER), Size = UDim2.new(1, 0, 1, -(HEADER + M)), Parent = Content })

    -- resize grip (bottom-right)
    -- (bigger hit area on touch so a finger can grab it; the dots stay in the corner)
    local GRIP = Library.IsMobile and 28 or 12
    local Grip = Create("TextButton", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -2, 1, -2), Size = UDim2.fromOffset(GRIP, GRIP), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 10, Parent = Main })
    local GripDots = {}
    for _, p in ipairs({ { 8, 8 }, { 4, 8 }, { 8, 4 }, { 0, 8 }, { 4, 4 }, { 8, 0 } }) do
        table.insert(GripDots, Create("Frame", { BorderSizePixel = 0, Position = UDim2.fromOffset(p[1] + GRIP - 12, p[2] + GRIP - 12), Size = UDim2.fromOffset(2, 2), ZIndex = 10, Theme = { BackgroundColor3 = "Muted" }, Parent = Grip }, { Corner(1) }))
    end

    Library.NotifyHolder = Create("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -16, 1, -16),
        Size = UDim2.new(0, 290, 1, -32),
        BackgroundTransparency = 1,
        Parent = Gui,
    }, { List(8, false, Enum.VerticalAlignment.Bottom) })

    -- window functions ------------------------------------------------------
    function Window:SetTitle(t) titleStr = t paintTitle() WMName.Text = t end
    function Window:SetSubtitle(t) setSubtitle(t) end
    function Window:SetStatus(t) statusText = t tick() end            -- nil = back to time left
    function Window:SetTimeLeft(seconds) setSecondsLeft(seconds) tick() end
    function Window:SetExpiry(unixTime) expiresAt = unixTime tick() end
    function Window:Notify(c) Library:Notify(c) end
    function Window:AddSettingsTab() return Library:AddSettingsTab(Window) end
    function Window:SelectTab(name)
        for _, tab in ipairs(Window.Tabs) do
            if tab.Name == name then tab:Select() return tab end
        end
    end

    function Window:SetCollapsed(state, instant)
        Window.Collapsed = state and true or false
        local c = Window.Collapsed
        local t = instant and 0 or 0.3
        side = c and SIDE_SHUT or SIDE_OPEN
        HideTip()
        BrandDino.Visible, ExpandIcon.Visible = true, false
        Tween(Sidebar, { Size = UDim2.new(0, side, 1, 0) }, t)
        Tween(Content, { Position = UDim2.fromOffset(side, 0), Size = UDim2.new(1, -(side + M), 1, 0) }, t)
        Tween(LogoBtn, { Position = UDim2.fromOffset(c and (SIDE_SHUT - 28) / 2 or 16, 14) }, t)
        for _, lbl in ipairs({ TitleLbl, SubLbl, CardTitle, LeftLbl }) do
            Tween(lbl, { TextTransparency = c and 1 or 0 }, t * 0.6)
        end
        Tween(CardIcon, { ImageTransparency = c and 0 or 1 }, t * 0.6)
        CollapseBtn.Visible = not c
        for _, tab in ipairs(Window.Tabs) do tab._render() end
    end

    function Window:Search(q)
        q = tostring(q or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
        Window.Query = q
        for _, tab in ipairs(Window.Tabs) do
            local tabHits = 0
            for _, page in ipairs(tab.Pages) do
                local pageHits = 0
                for _, col in ipairs({ page.Left, page.Right }) do
                    local colHits, colShown = 0, 0
                    for _, sec in ipairs(col.Sections) do
                        local secHits = 0
                        local titleHit = q ~= "" and sec.Title:lower():find(q, 1, true) ~= nil
                        local first = true
                        for _, r in ipairs(sec.Rows) do
                            local show = not r.Hidden and (q == "" or titleHit or r.Search:find(q, 1, true) ~= nil)
                            r.Frame.Visible = show
                            if r.Gap then r.Gap.Visible = show and not first end
                            if show then
                                first = false
                                secHits += 1
                            end
                        end
                        if sec.Hidden then secHits = 0 end
                        sec.Frame.Visible = not sec.Hidden and (q == "" or secHits > 0)
                        colHits += secHits
                        if not sec.Hidden then colShown += 1 end
                    end
                    col.Panel.Visible = colShown > 0 and (q == "" or colHits > 0)
                    pageHits += colHits
                end
                page.Hits = pageHits
                page._render()
                tabHits += pageHits
            end
            tab.Hits = tabHits
            tab._render()
        end
        if q ~= "" then
            local cur = Window.ActiveTab
            if cur and cur.Hits == 0 then
                for _, tab in ipairs(Window.Tabs) do
                    if tab.Hits > 0 then tab:Select() break end
                end
            end
            cur = Window.ActiveTab
            if cur and cur.ActivePage and cur.ActivePage.Hits == 0 then
                for _, page in ipairs(cur.Pages) do
                    if page.Hits > 0 then page:Select() break end
                end
            end
        end
    end

    -- tabs ------------------------------------------------------------------
    local function AddSection(Page, title, sideArg, icon)
        if type(title) == "table" then
            sideArg, icon, title = title.Side, title.Icon, title.Title or title.Name
        end
        local col
        if sideArg == "Right" or sideArg == 2 then
            col = Page.Right
        elseif sideArg == "Left" or sideArg == 1 then
            col = Page.Left
        else
            Page._side += 1
            col = (Page._side % 2 == 1) and Page.Left or Page.Right
        end
        col.Panel.Visible = Window.Query == ""

        local Frame = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = #col.Sections + 1, Parent = col.Scroll }, { List(0) })
        local Head = Create("Frame", { Size = UDim2.new(1, 0, 0, 36), LayoutOrder = 0, Theme = { BackgroundColor3 = "PanelHeader" }, Parent = Frame }, { Corner(6) })
        Create("Frame", { BorderSizePixel = 0, Position = UDim2.new(0, 0, 1, -6), Size = UDim2.new(1, 0, 0, 6), Theme = { BackgroundColor3 = "PanelHeader" }, Parent = Head })
        local tx = 14
        if icon then
            Image(icon, { Position = UDim2.new(0, 14, 0.5, -7), Size = UDim2.fromOffset(15, 15), Theme = { ImageColor3 = "Accent" }, Parent = Head })
            tx = 37
        end
        Text({ Text = title or "Section", Font = FONT_BOLD, TextSize = 13, Position = UDim2.fromOffset(tx, 0), Size = UDim2.new(1, -(tx + 10), 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = Head })
        local Body = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = 1, Parent = Frame }, { Pad(12, 12, 14, 12), List(8) })

        local sec = setmetatable({ Frame = Frame, Head = Head, Body = Body, Container = Body, Title = title or "", Rows = {}, Page = Page, _order = 0 }, Section)
        table.insert(col.Sections, sec)
        return sec
    end

    function Window:AddTab(name, tcfg)
        if type(name) == "table" then tcfg = name name = tcfg.Name end
        tcfg = type(tcfg) == "table" and tcfg or { Description = tcfg }
        local Tab = { Name = name, Icon = tcfg.Icon, Description = tcfg.Description or "", Pages = {}, Active = false, Hits = 0 }

        -- active tab = soft white glow: tinted fill fading left->right, faint edge, outer glow
        local Btn = Create("TextButton", { Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, AutoButtonColor = false, Text = "", LayoutOrder = #Window.Tabs + 1, Theme = { BackgroundColor3 = "Accent" }, Parent = TabList }, { Corner(6) })
        Create("UIGradient", { Transparency = NumberSequence.new(0, 0.6), Parent = Btn })
        local BtnStroke = Create("UIStroke", { Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "Accent" }, Parent = Btn })
        local Glow = Create("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, 22, 1, 22),
            BackgroundTransparency = 1,
            Image = "rbxassetid://5554236805",
            ImageTransparency = 1,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(23, 23, 277, 277),
            Theme = { ImageColor3 = "Accent" },
            Parent = Btn,
        })
        local Ico = Image(tcfg.Icon or "chevron-right", { Position = UDim2.new(0, 12, 0.5, -8), Size = UDim2.fromOffset(16, 16), ImageColor3 = T.SubText, Parent = Btn })
        local Lbl = Text({ Text = name, Font = FONT_MED, TextSize = 13, TextColor3 = T.SubText, Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -48, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = Btn })

        local Frame = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false, Parent = TabHolder })
        local SubBar = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 30), Visible = false, Parent = Frame }, { List(4, true) })
        local PageHolder = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = Frame })
        Tab.Frame = Frame

        local hovering = false
        function Tab._render(instant)
            local t = instant and 0 or 0.2
            local on = Tab.Active
            local dim = Window.Query ~= "" and Tab.Hits == 0
            Tween(Btn, { BackgroundTransparency = on and 0.9 or (hovering and 0.96 or 1) }, t)
            Tween(BtnStroke, { Transparency = on and 0.86 or 1 }, t)
            Tween(Glow, { ImageTransparency = on and 0.86 or 1 }, t)
            Tween(Ico, { ImageColor3 = on and T.Accent or (hovering and T.Text or T.SubText), ImageTransparency = dim and 0.65 or 0 }, t)
            Tween(Lbl, { TextColor3 = on and T.Accent or (hovering and T.Text or T.SubText), TextTransparency = Window.Collapsed and 1 or (dim and 0.65 or 0) }, t)
        end

        function Tab:Select()
            if Window.ActiveTab == Tab then return end
            local prev = Window.ActiveTab
            if prev then
                prev.Active = false
                prev.Frame.Visible = false
                prev._render()
            end
            Window.ActiveTab = Tab
            Tab.Active = true
            Tab._render()
            Frame.Visible = true
            Frame.Position = UDim2.fromOffset(0, 8)
            Tween(Frame, { Position = UDim2.fromOffset(0, 0) }, 0.3)
            HeadIcon.Image = IconId(Tab.Icon) or ""
            HeadTitle.Text = name
            HeadDesc.Text = Tab.Description
            HeadTitle.Position = UDim2.fromOffset(30, Tab.Description == "" and 17 or 11)
            layoutHeader()
        end

        local function NewPage(pname, picon, implicit)
            local Page = { Name = pname, Icon = picon, Tab = Tab, Active = false, Hits = 0, _side = 0 }
            Page.Frame = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false, Parent = PageHolder })
            local function Column(xs, xo)
                local Panel = Create("Frame", { Position = UDim2.new(xs, xo, 0, 0), Size = UDim2.new(0.5, -6, 1, 0), Visible = false, Theme = { BackgroundColor3 = "Panel" }, Parent = Page.Frame }, { Corner(6) })
                local Scroll = Create("ScrollingFrame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    ScrollBarThickness = 2,
                    CanvasSize = UDim2.new(),
                    AutomaticCanvasSize = AUTO_Y,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    Theme = { ScrollBarImageColor3 = "Divider" },
                    Parent = Panel,
                }, { List(0) })
                return { Panel = Panel, Scroll = Scroll, Sections = {} }
            end
            Page.Left = Column(0, 0)
            Page.Right = Column(0.5, 6)

            local Pill, PIco, PLbl
            if not implicit then
                Pill = Create("TextButton", { Size = UDim2.new(0, 0, 1, 0), AutomaticSize = AUTO_X, BackgroundTransparency = 1, AutoButtonColor = false, Text = "", LayoutOrder = #Tab.Pages + 1, Theme = { BackgroundColor3 = "Element" }, Parent = SubBar }, {
                    Corner(6), Pad(0, 14, 0, 12), List(8, true, Enum.VerticalAlignment.Center),
                })
                if picon then
                    PIco = Image(picon, { Size = UDim2.fromOffset(14, 14), LayoutOrder = 1, ImageColor3 = T.SubText, Parent = Pill })
                end
                PLbl = Text({ Text = pname, Font = FONT_MED, TextSize = 12, TextColor3 = T.SubText, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = AUTO_X, LayoutOrder = 2, Parent = Pill })
            end

            local hover = false
            function Page._render(instant)
                if not Pill then return end
                local t = instant and 0 or 0.2
                local on = Page.Active
                local dim = Window.Query ~= "" and Page.Hits == 0
                Tween(Pill, { BackgroundTransparency = on and 0 or 1 }, t)
                if PIco then Tween(PIco, { ImageColor3 = on and T.Accent or (hover and T.Text or T.SubText), ImageTransparency = dim and 0.65 or 0 }, t) end
                Tween(PLbl, { TextColor3 = (on or hover) and T.Text or T.SubText, TextTransparency = dim and 0.65 or 0 }, t)
            end

            function Page:Select()
                if Tab.ActivePage == Page then return end
                local prev = Tab.ActivePage
                if prev then
                    prev.Active = false
                    prev.Frame.Visible = false
                    prev._render()
                end
                Tab.ActivePage = Page
                Page.Active = true
                Page._render()
                Page.Frame.Visible = true
                Page.Frame.Position = UDim2.fromOffset(0, 6)
                Tween(Page.Frame, { Position = UDim2.fromOffset(0, 0) }, 0.3)
            end

            function Page:AddSection(...) return AddSection(Page, ...) end

            if Pill then
                Connect(Pill.MouseEnter, function() hover = true Page._render() end)
                Connect(Pill.MouseLeave, function() hover = false Page._render() end)
                OnTap(Pill, function() Page:Select() end)
            end
            table.insert(Library.Refreshers, function() Page._render(true) end)
            table.insert(Tab.Pages, Page)
            if #Tab.Pages == 1 then Page:Select() end
            Page._render(true)
            return Page
        end

        function Tab:AddSubTab(pname, pcfg)
            if type(pname) == "table" then pcfg = pname pname = pcfg.Name end
            pcfg = type(pcfg) == "table" and pcfg or { Icon = pcfg }
            SubBar.Visible = true
            PageHolder.Position = UDim2.fromOffset(0, 38)
            PageHolder.Size = UDim2.new(1, 0, 1, -38)
            return NewPage(pname, pcfg.Icon, false)
        end

        function Tab:AddSection(...)
            local page = Tab.Pages[1] or NewPage(name, nil, true)
            return page:AddSection(...)
        end

        Connect(Btn.MouseEnter, function() hovering = true Tab._render() ShowTip(Btn, name) end)
        Connect(Btn.MouseLeave, function() hovering = false Tab._render() HideTip() end)
        OnTap(Btn, function() Tab:Select() end)
        table.insert(Library.Refreshers, function() Tab._render(true) end)

        table.insert(Window.Tabs, Tab)
        Tab._render(true)
        if #Window.Tabs == 1 then Tab:Select() end
        return Tab
    end

    -- smooth drag + resize --------------------------------------------------
    -- input sets a target; RenderStepped eases the window towards it
    local posTarget, sizeTarget
    local held = 0
    Connect(RunService.RenderStepped, function(dt)
        if not posTarget and not sizeTarget then return end
        local a = 1 - math.exp(-dt * 16)
        if posTarget then
            local p = Root.Position:Lerp(posTarget, a)
            Root.Position = p
            if held == 0 and math.abs(p.X.Offset - posTarget.X.Offset) < 0.3 and math.abs(p.Y.Offset - posTarget.Y.Offset) < 0.3 then
                Root.Position, posTarget = posTarget, nil
            end
        end
        if sizeTarget then
            local s = Root.Size:Lerp(sizeTarget, a)
            Root.Size = s
            if held == 0 and math.abs(s.X.Offset - sizeTarget.X.Offset) < 0.3 and math.abs(s.Y.Offset - sizeTarget.Y.Offset) < 0.3 then
                Root.Size, sizeTarget = sizeTarget, nil
            end
        end
    end)

    local function Track(input, onMove)
        held += 1
        local moveConn, endConn
        moveConn = UserInputService.InputChanged:Connect(function(i)
            if IsMove(i) then onMove(i.Position) end
        end)
        endConn = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                held = math.max(held - 1, 0)
                moveConn:Disconnect()
                endConn:Disconnect()
            end
        end)
        table.insert(Library.Connections, moveConn)
        table.insert(Library.Connections, endConn)
    end

    local function DragHandle(handle)
        Connect(handle.InputBegan, function(input)
            if not IsPress(input) then return end
            local start, from = input.Position, posTarget or Root.Position
            Track(input, function(pos)
                local d = pos - start
                posTarget = UDim2.new(from.X.Scale, from.X.Offset + d.X, from.Y.Scale, from.Y.Offset + d.Y)
            end)
        end)
    end
    DragHandle(Brand)
    DragHandle(Header)

    -- resize keeps the top-left corner fixed (root is centre-anchored, so move by half the growth)
    Connect(Grip.InputBegan, function(input)
        if not IsPress(input) then return end
        local start = input.Position
        local fromSize, fromPos = sizeTarget or Root.Size, posTarget or Root.Position
        local scale = math.max(MainScale.Scale, 0.1)
        Track(input, function(pos)
            local d = pos - start
            local area = Gui.AbsoluteSize
            local w = math.clamp(fromSize.X.Offset + d.X / scale, MIN_W, math.max(MIN_W, (area.X - 16) / scale))
            local h = math.clamp(fromSize.Y.Offset + d.Y / scale, MIN_H, math.max(MIN_H, (area.Y - 16) / scale))
            local dw, dh = (w - fromSize.X.Offset) * scale, (h - fromSize.Y.Offset) * scale
            sizeTarget = UDim2.fromOffset(w, h)
            posTarget = UDim2.new(fromPos.X.Scale, fromPos.X.Offset + dw / 2, fromPos.Y.Scale, fromPos.Y.Offset + dh / 2)
        end)
    end)
    Connect(Grip.MouseEnter, function() for _, dot in ipairs(GripDots) do Tween(dot, { BackgroundColor3 = T.Text }, 0.15) end end)
    Connect(Grip.MouseLeave, function() for _, dot in ipairs(GripDots) do Tween(dot, { BackgroundColor3 = T.Muted }, 0.15) end end)

    -- behaviour -------------------------------------------------------------
    Connect(CollapseBtn.MouseEnter, function()
        Tween(CollapseBtn, { BackgroundTransparency = 0 }, 0.15)
        Tween(CollapseIcon, { ImageColor3 = T.Text }, 0.15)
    end)
    Connect(CollapseBtn.MouseLeave, function()
        Tween(CollapseBtn, { BackgroundTransparency = 1 }, 0.15)
        Tween(CollapseIcon, { ImageColor3 = T.SubText }, 0.15)
    end)
    OnTap(CollapseBtn, function() Window:SetCollapsed(true) end)

    -- collapsed: hovering the dino swaps it for the expand icon (like Gemini)
    Connect(LogoBtn.MouseEnter, function()
        if not Window.Collapsed then return end
        BrandDino.Visible, ExpandIcon.Visible = false, true
        ShowTip(LogoBtn, "Expand sidebar")
    end)
    Connect(LogoBtn.MouseLeave, function()
        BrandDino.Visible, ExpandIcon.Visible = true, false
        HideTip()
    end)
    OnTap(LogoBtn, function()
        if Window.Collapsed then Window:SetCollapsed(false) end
    end)
    Connect(CardHit.MouseEnter, function() ShowTip(Card, "License  -  " .. LeftLbl.Text) end)
    Connect(CardHit.MouseLeave, HideTip)

    Connect(Gear.MouseEnter, function() Tween(GearIcon, { ImageColor3 = T.Text, Rotation = 45 }, 0.25) end)
    Connect(Gear.MouseLeave, function() Tween(GearIcon, { ImageColor3 = T.SubText, Rotation = 0 }, 0.25) end)
    OnTap(Gear, function()
        local tab = Window.SettingsTab or Window:SelectTab("Settings")
        if tab then tab:Select() end
    end)

    Connect(Search.Focused, function() Tween(SearchStroke, { Transparency = 0.6 }, 0.15) end)
    Connect(Search.FocusLost, function() Tween(SearchStroke, { Transparency = 1 }, 0.15) end)
    Connect(Search:GetPropertyChangedSignal("Text"), function() Window:Search(Search.Text) end)

    Connect(UserInputService.InputBegan, function(input, gpe)
        local ctrl = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
        if input.KeyCode == Enum.KeyCode.K and ctrl and Library.Open and not UserInputService:GetFocusedTextBox() then
            task.defer(function() Search:CaptureFocus() end)
            return
        end
        if gpe or Library._listening or UserInputService:GetFocusedTextBox() then return end
        local key = Library.ToggleKey
        if key and (input.KeyCode == key or input.UserInputType == key) then Library:Toggle() end
    end)

    task.spawn(function()
        while Gui.Parent do
            tick()
            task.wait(1)
        end
    end)

    -- shrink to fit small screens; UserScale comes from Settings > Theme
    local function fit()
        local area = Gui.AbsoluteSize
        if area.X <= 0 then return end
        local sz = sizeTarget or Root.Size
        -- UI Scale is the wanted size; on a small screen (phone) the window is shrunk until it fits
        local fits = math.min((area.X - 24) / sz.X.Offset, (area.Y - 24) / sz.Y.Offset)
        Library.BaseScale = math.clamp(math.min(Library.UserScale or 1, fits), 0.3, 2)
        if Library.Open then MainScale.Scale = Library.BaseScale end
    end
    Library._fit = fit
    fit()
    Connect(Gui:GetPropertyChangedSignal("AbsoluteSize"), fit)

    -- touch devices: floating open/close button (Sleepy-style): a tap toggles the menu,
    -- moving the finger more than 10 px drags the button instead
    if Library.IsMobile then
        local Float = Create("TextButton", { Position = UDim2.fromOffset(16, 50), Size = UDim2.fromOffset(52, 52), Text = "", AutoButtonColor = false, ZIndex = 15, Theme = { BackgroundColor3 = "Background" }, Parent = Gui }, { Corner(12), Stroke("Stroke") })
        Dino(Float, UDim2.fromOffset(28, 30), UDim2.fromOffset(12, 11))
        Library.MobileButton = Float
        local touch, start, from, moved
        Connect(Float.InputBegan, function(input)
            if not IsPress(input) then return end
            touch, start, from, moved = input, input.Position, Float.Position, false
        end)
        -- only follow the finger that pressed the button (other fingers = joystick / camera)
        local function same(input)
            if not touch then return false end
            if touch.UserInputType == TOUCH then return input == touch end
            return true
        end
        Connect(UserInputService.InputChanged, function(input)
            if not same(input) or not IsMove(input) then return end
            local d = input.Position - start
            if not moved and d.Magnitude > 10 then moved = true end
            if moved then Float.Position = UDim2.fromOffset(from.X.Offset + d.X, from.Y.Offset + d.Y) end
        end)
        Connect(UserInputService.InputEnded, function(input)
            if not same(input) or not IsPress(input) then return end
            if not moved then Library:Toggle() end
            touch = nil
        end)
    end

    -- loads with the sidebar collapsed unless Collapsed = false
    if cfg.Collapsed ~= false then Window:SetCollapsed(true, true) end

    -- open animation
    MainScale.Scale = Library.BaseScale * 0.94
    Tween(MainScale, { Scale = Library.BaseScale }, 0.35)
    return Window
end

---------------------------------------------------------------------------
-- built-in settings tab (menu key, notifications, configs, theme)
---------------------------------------------------------------------------
function Library:AddSettingsTab(Window)
    local Tab = Window:AddTab("Settings", { Icon = "settings", Description = "Menu, configs, and theme" })
    Window.SettingsTab = Tab
    local MenuPage = Tab:AddSubTab("Menu", { Icon = "monitor" })
    local ThemePage = Tab:AddSubTab("Theme", { Icon = "palette" })

    -- Menu
    local Menu = MenuPage:AddSection("Menu", "Left", "monitor")
    Menu:AddKeybind({
        Name = "Menu Key",
        Description = "Default: " .. KeyName(Library.ToggleKey),
        Default = Library.ToggleKey,
        NoClear = true,
        NoList = true,
        NoModes = true,
        Flag = "__MenuKey",
        ChangedCallback = function(key) if key then Library.ToggleKey = key end end,
    })
    Menu:AddToggle({
        Name = "Notifications",
        Description = "Show popup notifications",
        Default = true,
        Flag = "__Notifications",
        Callback = function(v) Library.NotificationsEnabled = v end,
    })
    Menu:AddToggle({
        Name = "Watermark",
        Description = "Name, FPS, ping and time",
        Default = true,
        Flag = "__Watermark",
        Callback = function(v) if Library.Watermark then Library.Watermark.Visible = v end end,
    })
    Menu:AddToggle({
        Name = "Keybind List",
        Description = "Shows bound keys and their state",
        Default = not Library.IsMobile,
        Flag = "__KeybindList",
        Callback = function(v) if Library.KeybindList then Library.KeybindList.Visible = v end end,
    })
    Menu:AddButton({ Name = "Unload", Callback = function() Library:Unload() end })

    local Config = MenuPage:AddSection("Config", "Right", "box")
    local NameBox = Config:AddInput({ Name = "Name", Placeholder = "config name" })
    local function report(ok, msg)
        Library:Notify({ Title = "Config", Content = msg, Icon = ok and "save" or "info", Force = not ok })
    end
    Config:AddButtons({
        { Name = "Save",    Callback = function() report(Library:SaveConfig(NameBox.Instance.Text)) end },
        { Name = "Load",    Callback = function() report(Library:LoadConfig(NameBox.Instance.Text)) end },
        { Name = "Default", Callback = function() report(Library:ResetConfig()) end },
    })

    -- Theme
    local Colors = ThemePage:AddSection("Colors", "Left", "palette")
    local presets = {}
    for presetName in pairs(Library.Themes) do table.insert(presets, presetName) end
    table.sort(presets)
    local ThemeDrop = Colors:AddDropdown({
        Name = "Theme",
        Options = presets,
        Default = "Dark",
        Flag = "__Theme",
        Callback = function(v)
            if v and Library.Themes[v] then Library:SetTheme(Library.Themes[v]) end
        end,
    })
    local AccentPicker = Colors:AddColorPicker({
        Name = "Accent",
        Description = "Main highlight color",
        Default = T.Accent,
        Flag = "__Accent",
        Callback = function(c) Library:SetTheme({ Accent = c }) end,
    })
    Colors:AddButton({
        Name = "Reset Theme",
        Callback = function()
            ThemeDrop:Set("Dark")
            AccentPicker:Set(Library.DefaultAccent)
        end,
    })

    local Interface = ThemePage:AddSection("Interface", "Right", "sliders")
    Interface:AddSlider({
        Name = "UI Scale",
        Description = "Size of the window",
        Min = 70,
        Max = 120,
        Default = math.floor(Library.UserScale * 100 + 0.5),
        Suffix = "%",
        Flag = "__UIScale",
        Callback = function(v)
            Library.UserScale = v / 100
            if Library._fit then Library._fit() end
        end,
    })

    return Tab
end


---------------------------------------------------------------------------
-- Linoria compatibility layer
--
-- Speaks the 'ue linoria development' Linoria fork's API (Window:AddTab ->
-- Tab:AddLeft/RightGroupbox / AddLeft/RightTabbox -> Groupbox:AddToggle /
-- AddSlider / AddDropdown / AddInput / AddButton / AddLabel / AddDivider /
-- AddDependencyBox, Toggle/Label:AddKeyPicker / AddColorPicker, Toggles /
-- Options, Library:Notify / Toggle / SetVisible / Unload / OnUnload ...) but
-- draws everything with The Network. The game hubs that were written for the
-- fork run on it unchanged: same flags, same Value / SetValue / OnChanged
-- semantics, so SaveManager configs keep loading.
--
-- Raw instances the hubs draw themselves (Library:Create / CreateLabel into
-- Groupbox.Container, AddContainer panels) still work: the fork's colour keys
-- (MainColor, AccentColor, ...) resolve to The Network's theme and borders /
-- gloss gradients are dropped so they sit flat like the rest of the menu.
--
-- Built by build.sh into TheNetwork_Linoria.lua (this chunk returns the
-- Linoria-shaped Library; The Network itself is Library.TN).
---------------------------------------------------------------------------
local TextService = game:GetService("TextService")

local function BuildLinoria()
    local TN = Library
    local Mouse = LocalPlayer:GetMouse()
    local Toggles, Options = {}, {}
    genv.Toggles, genv.Options = Toggles, Options

    local function noop() end
    local function ZeroOrder() return 0 end

    local function Darker(c)
        local h, s, v = c:ToHSV()
        return Color3.fromHSV(h, s, v / 1.5)
    end

    -- fork colour keys -> The Network's theme
    local ColorMap = {
        FontColor       = function() return T.Text end,
        MainColor       = function() return T.Field end,
        BackgroundColor = function() return T.Panel end,
        AccentColor     = function() return T.Accent end,
        AccentColorDark = function() return Darker(T.Accent) end,
        OutlineColor    = function() return T.Stroke end,
        RiskColor       = function() return T.Danger end,
        Black           = function() return T.Panel end,
    }

    local store = {
        Registry = {}, RegistryMap = {}, HudRegistry = {},
        Font = FONT_MED,
        OpenedFrames = {}, DependencyBoxes = {},
        KeypickerListVisible = true, KeypickerListMode = "Toggled",
        Signals = {}, Events = {}, Tabs = {},
        MenuFadeTime = 0.2,
        Background = { Enabled = false, Color = Color3.new(0, 0, 0), Transparency = 1, Blur = 0, Contrast = 0, Saturation = 0, Brightness = 0 },
        NotificationStyle = { BarSide = "Bottom", Transparency = 0, PositionX = 1, PositionY = 1, Clips = true, ClipsDistance = 1000, Anchor = "Right", SortOrder = "Default" },
        NotifyOnError = false, FlagCopying = false,
        IsDragging = false, CanDrag = true, CantDragForced = false,
        MinSize = Vector2.new(520, 360),
        KeybindMenuTransparency = 1,
        TotalTabs = 0, BlockInput = false, ShowCustomCursor = false,
        CurrentRainbowHue = 0, CurrentRainbowColor = Color3.fromHSV(0, 0.8, 1),
        NotifyTitle = "The Network",
        TN = TN,
    }

    local L = {}
    local Dynamic = {
        ScreenGui  = function() return TN.Gui end,
        OutlineGui = function() return TN.Gui end,
        CursorGui  = function() return TN.Gui end,
        MainFrame  = function() return TN.Main end,
        Holder     = function() return TN.Main end,
        Watermark  = function() return TN.Watermark end,
        KeybindFrame = function() return TN.KeybindList end,
        KeybindContainer = function() return TN.KeybindList end,
        NotificationArea = function() return TN.NotifyHolder end,
        IsMobile   = function() return TN.IsMobile end,
        Visible    = function() return TN.Main ~= nil and TN.Open == true end,
    }
    local Setters = {}

    setmetatable(L, {
        __index = function(_, k)
            local c = ColorMap[k]
            if c then return c() end
            local d = Dynamic[k]
            if d then
                local v = d()
                if v ~= nil then return v end
            end
            return store[k]
        end,
        __newindex = function(_, k, v)
            if ColorMap[k] then return end      -- theme colours come from The Network
            local set = Setters[k]
            if set then set(v) return end
            store[k] = v
        end,
    })

    local function SafeCallback(f, ...)
        if type(f) ~= "function" then return end
        local ok, err = pcall(f, ...)
        if not ok then
            warn("[The Network] " .. tostring(err))
            if store.NotifyOnError then
                local msg = tostring(err)
                local _, i = msg:find(":%d+: ")
                pcall(L.Notify, L, i and msg:sub(i + 1) or msg, 3)
            end
        end
    end
    function L:SafeCallback(f, ...) SafeCallback(f, ...) end

    function L:AttemptSave()
        local sm = store.SaveManager
        if type(sm) == "table" and type(sm.Save) == "function" then pcall(sm.Save, sm) end
    end

    local function Give(conn)
        table.insert(store.Signals, conn)
        return conn
    end
    function L:GiveSignal(conn) Give(conn) end

    ---------------------------------------------------------------------------
    -- registry + raw instance helpers (the fork's internals the hubs draw with)
    ---------------------------------------------------------------------------
    local function ResolveKey(key)
        if type(key) == "function" then return key() end
        if type(key) == "string" then
            local v = L[key]
            if v ~= nil then return v end
        end
        return key
    end

    function L:AddToRegistry(inst, props, isHud)
        local data = { Instance = inst, Properties = props, Idx = #store.Registry + 1 }
        table.insert(store.Registry, data)
        store.RegistryMap[inst] = data
        if isHud then table.insert(store.HudRegistry, data) end
    end

    function L:RemoveFromRegistry(inst)
        local data = store.RegistryMap[inst]
        if not data then return end
        for i = #store.Registry, 1, -1 do
            if store.Registry[i] == data then table.remove(store.Registry, i) end
        end
        for i = #store.HudRegistry, 1, -1 do
            if store.HudRegistry[i] == data then table.remove(store.HudRegistry, i) end
        end
        store.RegistryMap[inst] = nil
    end

    function L:UpdateColorsUsingRegistry()
        for i = #store.Registry, 1, -1 do
            local o = store.Registry[i]
            if o.Instance and o.Instance.Parent then
                for prop, key in next, o.Properties do
                    if type(key) == "string" or type(key) == "function" then
                        pcall(function() o.Instance[prop] = ResolveKey(key) end)
                    end
                end
            end
        end
    end
    table.insert(TN.Refreshers, function() L:UpdateColorsUsingRegistry() end)

    local BLACK = Color3.new(0, 0, 0)
    local GLOSS_END = Color3.fromRGB(212, 212, 212)
    local BORDERED = { Frame = true, TextLabel = true, TextButton = true, TextBox = true, ScrollingFrame = true, ImageLabel = true, ImageButton = true }

    -- the fork's raw look (black outer frame + bordered inner frame + gloss gradient) made flat
    function L:Create(class, props)
        local inst, fresh = class, type(class) == "string"
        if fresh then inst = Instance.new(class) end
        props = props or {}
        if fresh and BORDERED[class] and props.BorderSizePixel == nil then
            inst.BorderSizePixel = 0
        end
        for k, v in next, props do
            if not pcall(function() inst[k] = v end) then
                warn(("Library:Create - failed to set %q"):format(tostring(k)))
            end
        end
        if fresh then
            if class == "Frame" and props.BackgroundTransparency == nil and props.BackgroundColor3 == BLACK and props.BorderColor3 == BLACK then
                inst.BackgroundTransparency = 1          -- the fork's outline holder
            end
            if class == "Frame" and props.BorderMode == Enum.BorderMode.Inset and props.BackgroundColor3 == T.Field then
                Corner(4).Parent = inst                  -- an element's body: rounded like ours
            end
            if class == "UIGradient" and typeof(props.Color) == "ColorSequence" then
                local kp = props.Color.Keypoints
                if #kp == 2 and kp[1].Value == WHITE and kp[2].Value == GLOSS_END then
                    inst.Enabled = false
                end
            end
        end
        return inst
    end

    function L:ApplyTextStroke(inst)
        pcall(function() inst.TextStrokeTransparency = 1 end)
    end

    function L:CreateLabel(props, isHud)
        props = table.clone(props or {})
        if props.TextSize == 14 then props.TextSize = 13 elseif props.TextSize == 16 then props.TextSize = 14 end
        local inst = L:Create("TextLabel", {
            BackgroundTransparency = 1,
            Font = FONT_MED,
            TextColor3 = T.Text,
            TextSize = 13,
            TextStrokeTransparency = 1,
        })
        L:AddToRegistry(inst, { TextColor3 = "FontColor" }, isHud)
        return L:Create(inst, props)
    end

    function L:GetTextBounds(text, font, size, resolution)
        local b = TextService:GetTextSize(tostring(text), size, font or FONT_MED, resolution or Vector2.new(1920, 1080))
        return b.X, b.Y
    end

    function L:GetDarkerColor(c) return Darker(c) end

    function L:MapValue(v, minA, maxA, minB, maxB)
        return (1 - ((v - minA) / (maxA - minA))) * minB + ((v - minA) / (maxA - minA)) * maxB
    end

    function L:OnHighlight(hover, inst, props, defaults, condition)
        local function apply(set)
            local reg = store.RegistryMap[inst]
            for prop, key in next, set do
                pcall(function() inst[prop] = ResolveKey(key) end)
                if reg and reg.Properties[prop] then reg.Properties[prop] = key end
            end
        end
        hover.MouseEnter:Connect(function()
            if condition and not condition() then apply(defaults) return end
            apply(props)
        end)
        hover.MouseMoved:Connect(function()
            if condition and not condition() then apply(defaults) return end
            apply(props)
        end)
        hover.MouseLeave:Connect(function() apply(defaults) end)
    end

    function L:IsMouseOverFrame(frame)
        if typeof(frame) ~= "Instance" then return false end
        local p, s = frame.AbsolutePosition, frame.AbsoluteSize
        return Mouse.X >= p.X and Mouse.X <= p.X + s.X and Mouse.Y >= p.Y and Mouse.Y <= p.Y + s.Y
    end

    function L:MouseIsOverOpenedFrame()
        for frame in next, store.OpenedFrames do
            if typeof(frame) == "Instance" and frame.Visible and L:IsMouseOverFrame(frame) then return true end
        end
        return false
    end

    function L:MakeDraggable(inst) MakeDraggable(inst, inst) end
    L.MakeDraggableOutline = L.MakeDraggable
    function L:MakeDraggableUsingParent(handle, target) MakeDraggable(handle, target or handle.Parent) end
    function L:MakeResizable() end
    function L:UpdateBackground() end
    function L:UpdateKeybindMenu() end
    function L:UpdateNotifications() end
    function L:EnableFlagCopying(b) store.FlagCopying = b end

    function L:CreateEvent(name) store.Events[name] = Instance.new("BindableEvent") end
    function L:FireEvent(name, ...)
        if store.Events[name] then store.Events[name]:Fire(...) end
    end
    function L:OnEvent(name)
        if not store.Events[name] then L:CreateEvent(name) end
        return store.Events[name].Event
    end
    L:CreateEvent("VisibilityChanged")

    local InputBinds = {}
    function L:BindToInput(key, callback)
        InputBinds[key] = InputBinds[key] or {}
        table.insert(InputBinds[key], callback)
    end
    Give(UserInputService.InputBegan:Connect(function(input, ...)
        if not L.Visible then return end
        local list = InputBinds[input.KeyCode] or InputBinds[input.UserInputType]
        if list then for _, cb in ipairs(list) do task.spawn(cb, input, ...) end end
    end))

    function L:AddContextMenu()
        local menu = { Visible = false, Options = {} }
        function menu:Show() end
        function menu:Hide() end
        function menu:AddOption() return menu end
        return menu
    end

    -- rainbow (some hubs read it for ESP colours)
    do
        local step, hue = 0, 0
        Give(RunService.RenderStepped:Connect(function(dt)
            step += dt
            if step >= 1 / 60 then
                step = 0
                hue = (hue + 1 / 400) % 1
                store.CurrentRainbowHue = hue
                store.CurrentRainbowColor = Color3.fromHSV(hue, 0.8, 1)
            end
        end))
    end

    ---------------------------------------------------------------------------
    -- tooltips (one shared card that follows the mouse)
    ---------------------------------------------------------------------------
    local TipFrame, TipLabel, TipOwner
    local function HideTip(owner)
        if owner and TipOwner ~= owner then return end
        TipOwner = nil
        if TipFrame then TipFrame.Visible = false end
    end
    local function ShowTip(owner, text)
        if not TN.Gui then return end
        if not (TipFrame and TipFrame.Parent) then
            TipFrame = Create("Frame", { Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, Visible = false, ZIndex = 60, Theme = { BackgroundColor3 = "ElementHover" }, Parent = TN.Gui }, { Corner(6), Stroke("Divider"), Pad(6, 9, 7, 9) })
            TipLabel = Text({ Font = FONT_MED, TextSize = 12, TextWrapped = true, ZIndex = 61, Parent = TipFrame })
        end
        local b = TextService:GetTextSize(text, 12, FONT_MED, Vector2.new(260, 2000))
        TipLabel.Text = text
        TipLabel.Size = UDim2.fromOffset(math.ceil(b.X) + 2, math.ceil(b.Y))
        TipOwner = owner
        TipFrame.Position = UDim2.fromOffset(Mouse.X + 14, Mouse.Y + 12)
        TipFrame.Visible = true
        task.spawn(function()
            while TipOwner == owner and TipFrame and TipFrame.Parent do
                TipFrame.Position = UDim2.fromOffset(Mouse.X + 14, Mouse.Y + 12)
                RunService.Heartbeat:Wait()
            end
        end)
    end
    local function AttachTip(inst, text)
        if type(text) ~= "string" or text == "" or typeof(inst) ~= "Instance" then return end
        inst.MouseEnter:Connect(function() ShowTip(inst, text) end)
        inst.MouseLeave:Connect(function() HideTip(inst) end)
    end
    function L:AddToolTip(text, inst) AttachTip(inst, text) end

    ---------------------------------------------------------------------------
    -- notifications, watermark, keybind list
    ---------------------------------------------------------------------------
    local pendingNotes = {}
    function L:Notify(text, time)
        if type(text) == "table" then
            local t = text
            text = t.Description or t.Content or t.Text or t.Title or ""
            if t.Title and (t.Description or t.Content) then text = tostring(t.Title) .. ": " .. tostring(text) end
            time = time or t.Time or t.Duration
        end
        local note = { Title = store.NotifyTitle, Content = tostring(text), Duration = tonumber(time) or 5 }
        if not TN.NotifyHolder then table.insert(pendingNotes, note) return end
        TN:Notify(note)
    end

    function L:SetWatermarkVisibility(b)
        if TN.Watermark then TN.Watermark.Visible = b == true end
    end
    function L:SetWatermark()
        L:SetWatermarkVisibility(true)
    end

    local KeyPickers = {}
    function L:UpdateKeybindFrame()
        if TN.KeybindList then
            local any = false
            for _, kp in ipairs(KeyPickers) do
                if kp._listed and kp._listKey() then any = true break end
            end
            TN.KeybindList.Visible = store.KeypickerListVisible == true and any
        end
        TN._refreshKeybinds()
    end
    Setters.KeypickerListVisible = function(v)
        store.KeypickerListVisible = v
        L:UpdateKeybindFrame()
    end
    Setters.KeypickerListMode = function(v)
        store.KeypickerListMode = v
        L:UpdateKeybindFrame()
    end

    do
        local acc, last = 0, nil
        Give(RunService.Heartbeat:Connect(function(dt)
            acc += dt
            if acc < 0.1 or not TN.KeybindList then return end
            acc = 0
            local parts, any = {}, false
            for _, kp in ipairs(KeyPickers) do
                if kp._listed then
                    local key = kp._listKey()
                    if key then
                        any = true
                        parts[#parts + 1] = key.Name .. (kp:GetState() and "1" or "0") .. tostring(kp.Mode)
                    end
                end
            end
            local sig = table.concat(parts, "|")
            if sig ~= last then
                last = sig
                TN._refreshKeybinds()
            end
            local want = store.KeypickerListVisible == true and any
            if TN.KeybindList.Visible ~= want then TN.KeybindList.Visible = want end
        end))
    end

    -- menu key: Library.ToggleKeybind (a KeyPicker) drives The Network's toggle key
    local function SyncMenuKey()
        local kp = store.ToggleKeybind
        if type(kp) ~= "table" or kp.Type ~= "KeyPicker" then return end
        local ok, code = pcall(function() return Enum.KeyCode[kp.Value] end)
        if ok and code then TN.ToggleKey = code end
    end
    Setters.ToggleKeybind = function(v)
        store.ToggleKeybind = v
        SyncMenuKey()
    end

    ---------------------------------------------------------------------------
    -- groupbox internals
    ---------------------------------------------------------------------------
    -- Rows go straight into the groupbox's list in creation order (LayoutOrder 0 everywhere, like the fork), so raw
    -- instances a hub parents to Groupbox.Container land between the controls where it put them, and a hub may
    -- reorder by LayoutOrder. Each row carries its own gap; a deferred pass sizes every gap from the order the rows
    -- actually show in: 8 px between rows, 20 px around a "setting" row, a divider between two setting rows.
    local RowInfo = setmetatable({}, { __mode = "k" })
    local AllHosts = setmetatable({}, { __mode = "k" })
    local Dirty, flushing = {}, false

    local function Relayout(host)
        local list = {}
        for i, c in ipairs(host:GetChildren()) do
            if c:IsA("GuiObject") then list[#list + 1] = { c, i } end
        end
        table.sort(list, function(a, b)
            local la, lb = a[1].LayoutOrder, b[1].LayoutOrder
            if la ~= lb then return la < lb end
            return a[2] < b[2]
        end)
        local prev = nil   -- nil (top) | "raw" | true (setting row) | false (plain row)
        for _, e in ipairs(list) do
            local c = e[1]
            if c.Visible then
                local info = RowInfo[c]
                if info then
                    local h
                    if prev == nil then h = 0
                    elseif prev == "raw" then h = 6
                    elseif info.sep and prev == true then h = 23
                    elseif info.sep or prev == true then h = 20
                    else h = 8 end
                    info.gap.Size = UDim2.new(1, 0, 0, h)
                    info.gap.Visible = h > 0
                    info.line.Visible = h == 23
                    prev = info.sep
                elseif c.Size.Y.Offset > 0 or c.AutomaticSize ~= Enum.AutomaticSize.None then
                    prev = "raw"
                end
            end
        end
    end

    local function MarkDirty(host)
        if not host then return end
        Dirty[host] = true
        if flushing then return end
        flushing = true
        task.defer(function()
            flushing = false
            local list = Dirty
            Dirty = {}
            for h in next, list do
                if h.Parent then pcall(Relayout, h) end
            end
        end)
    end

    local function Host(parent)
        local host = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, Parent = parent }, { List(0) })
        AllHosts[host] = true
        host.ChildAdded:Connect(function() MarkDirty(host) end)
        host.ChildRemoved:Connect(function() MarkDirty(host) end)
        return host
    end

    -- a frame in a host that owns a gap (rows, dependency boxes): its visibility / order changes re-space the host
    local function Spaced(wrap, host, sep)
        local gap = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), Visible = false, LayoutOrder = -1, Parent = wrap })
        local line = Create("Frame", { BorderSizePixel = 0, Position = UDim2.fromOffset(0, 11), Size = UDim2.new(1, 0, 0, 1), Visible = false, Theme = { BackgroundColor3 = "Divider" }, Parent = gap })
        RowInfo[wrap] = { gap = gap, line = line, sep = sep and true or false }
        wrap:GetPropertyChangedSignal("Visible"):Connect(function() MarkDirty(host) end)
        wrap:GetPropertyChangedSignal("LayoutOrder"):Connect(function() MarkDirty(host) end)
        MarkDirty(host)
        return gap
    end

    local function CompatRow(self, height, sep, search)
        local host = self.Container
        local wrap = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, Parent = host }, { List(0) })
        local gap = Spaced(wrap, host, sep)
        local row = Create("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, height or 0),
            AutomaticSize = height and Enum.AutomaticSize.None or AUTO_Y,
            Parent = wrap,
        })
        local entry = { Frame = wrap, Gap = gap, Row = row, Search = string.lower(search or "") }
        table.insert(self.Rows, entry)
        self._entry = entry
        return row, entry
    end

    -- a Section-shaped object whose rows go into `container` (groupboxes, tabbox pages, dependency boxes)
    local function Pseudo(base, container, title)
        local p = setmetatable({
            Frame = base.Frame, Head = base.Head, Body = container, Container = container,
            Title = title or base.Title, Rows = base.Rows, Page = base.Page, _order = 0,
        }, Section)
        p._next = ZeroOrder
        p._row = CompatRow
        return p
    end

    local function EntryVisible(entry, visible)
        entry.Hidden = not visible
        entry.Frame.Visible = visible
    end

    local function EntryRemove(sec, entry)
        entry.Frame:Destroy()
        local i = table.find(sec.Rows, entry)
        if i then table.remove(sec.Rows, i) end
    end

    local ACRONYMS = { esp = "ESP", pvp = "PVP", pve = "PVE", npc = "NPC", npcs = "NPCs", afk = "AFK", ui = "UI", tp = "TP", fps = "FPS", xp = "XP", hp = "HP", nl = "NL" }
    local function Pretty(name)
        name = tostring(name or "")
        if name ~= "" and name == name:lower() then
            name = name:gsub("(%a)([%w']*)", function(a, b)
                return ACRONYMS[a .. b] or (a:upper() .. b)
            end)
        end
        return name
    end

    local ICON_RULES = {
        { "setting", "settings" }, { "configs", "save" }, { "config", "sliders" }, { "theme", "palette" }, { "%f[%a]menu", "monitor" }, { "notif", "bell" },
        { "steal", "target" }, { "farm", "refresh-cw" }, { "detect", "shield" }, { "predict", "compass" }, { "dungeon", "flame" },
        { "%f[%a]aim", "crosshair" }, { "silent", "crosshair" }, { "trigger", "crosshair" }, { "combat", "swords" }, { "kill", "skull" },
        { "rage", "skull" }, { "parry", "shield" }, { "spam", "zap" }, { "blade", "sword" }, { "sword", "sword" }, { "boss", "skull" },
        { "visual", "eye" }, { "%f[%a]esp", "eye" }, { "chams", "eye" }, { "tracer", "eye" }, { "render", "eye" }, { "preview", "eye" },
        { "world", "globe" }, { "light", "sun" }, { "%f[%a]sky", "sun" }, { "weather", "sun" }, { "shader", "sun" }, { "graphic", "monitor" },
        { "player", "user" }, { "character", "user" }, { "movement", "move" }, { "%f[%a]move", "move" }, { "fly", "plane" }, { "boat", "car" },
        { "party", "users" }, { "alt ", "users" }, { "host", "users" }, { "lobby", "home" },
        { "teleport", "map-pin" }, { "%f[%a]tp%f[%A]", "map-pin" }, { "travel", "navigation" }, { "island", "compass" }, { "%f[%a]sea", "compass" },
        { "farm", "package" }, { "fish", "activity" }, { "reel", "activity" }, { "%f[%a]auto", "bot" }, { "%f[%a]bot%f[%A]", "bot" },
        { "item", "package" }, { "inventor", "package" }, { "gear", "package" }, { "shop", "tag" }, { "buy", "tag" }, { "sell", "coins" },
        { "trade", "coins" }, { "money", "coins" }, { "stat", "bar-chart" }, { "session", "clock" }, { "hook", "link" }, { "webhook", "link" },
        { "event", "star" }, { "exploit", "cpu" }, { "floor", "layers" }, { "dungeon", "layers" }, { "perf", "activity" }, { "frame rate", "activity" },
        { "afk", "clock" }, { "egg", "package" }, { "steal", "package" }, { "raid", "flame" }, { "fruit", "star" }, { "race", "flame" },
        { "server", "globe" }, { "utilit", "wrench" }, { "misc", "layers" }, { "other", "layers" }, { "info", "info" }, { "credit", "heart" },
        { "main", "home" }, { "spoof", "shield" }, { "anti", "shield" }, { "protect", "shield" }, { "skin", "brush" }, { "cosmetic", "brush" },
        { "coin", "coins" }, { "round", "clock" }, { "gun", "target" }, { "hitbox", "target" }, { "target", "target" }, { "bestiary", "file-text" },
        { "database", "file-text" }, { "display", "monitor" }, { "key", "keyboard" },
    }
    local function IconFor(name)
        local s = tostring(name or ""):lower()
        for _, r in ipairs(ICON_RULES) do
            if s:find(r[1]) and Icons[r[2]] then return r[2] end
        end
    end

    local Funcs = {}
    local GroupboxMT = { __index = Funcs }
    local AddonFuncs = {}
    local AddonMT = { __index = AddonFuncs }

    local function NewGroupbox(sec, container, title)
        local gb = setmetatable({ Sec = Pseudo(sec, container, title), Container = container, Name = title }, GroupboxMT)
        return gb
    end

    -- the frame on the right of a row that holds key pickers / colour swatches (grows leftwards)
    local function AddonHolder(row, H, right, label, labelRight)
        local holder = Create("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -right, 0, H / 2),
            Size = UDim2.new(0, 0, 0, 18),
            AutomaticSize = AUTO_X,
            BackgroundTransparency = 1,
            ZIndex = 6,
            Parent = row,
        }, { List(6, true, Enum.VerticalAlignment.Center) })
        holder.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
        local function fit()
            local scale = TN.MainScale and math.max(TN.MainScale.Scale, 0.01) or 1
            local w = holder.AbsoluteSize.X / scale
            label.Size = UDim2.new(1, -(labelRight + (w > 0 and w + 8 or 0)), 0, 16)
        end
        holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
        return holder
    end

    function Funcs:Resize() end

    function Funcs:AddBlank(size)
        return Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, size or 0), Parent = self.Container })
    end

    function Funcs:SetVisible(visible)
        local sec = self.Sec
        sec.Hidden = not visible
        if sec.Frame then
            sec.Frame.Visible = visible
            local real = self._section
            if real then real.Hidden = not visible end
        end
    end

    function Funcs:Remove()
        if self._section and self._section.Frame then self._section.Frame:Destroy() end
        table.clear(self)
    end

    ---------------------------------------------------------------------------
    -- Label (+ addons)
    ---------------------------------------------------------------------------
    function Funcs:AddLabel(text, wrap)
        if type(text) == "table" then text, wrap = text.Text, text.DoesWrap end
        text = tostring(text or "")
        local sec = self.Sec
        local Label = { Type = "Label", Addons = {} }
        local row, entry
        if wrap then
            row, entry = sec:_row(nil, false, text)
            Label.TextLabel = Text({ Text = text, RichText = true, Font = FONT_MED, TextSize = 12, Theme = { TextColor3 = "SubText" }, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, Parent = row })
        else
            row, entry = sec:_row(16, false, text)
            Label.TextLabel = Text({ Text = text, RichText = true, Font = FONT_MED, TextSize = 13, Size = UDim2.new(1, 0, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
            Label._addons = AddonHolder(row, 16, 0, Label.TextLabel, 0)
            Label._row = row
        end
        Label.Container = self.Container
        Label.Text = text
        function Label:SetText(t)
            Label.Text = tostring(t)
            Label.TextLabel.Text = Label.Text
        end
        function Label:SetVisible(v) EntryVisible(entry, v) end
        function Label:Remove() EntryRemove(sec, entry) table.clear(Label) end
        if not wrap then setmetatable(Label, AddonMT) end
        return Label
    end

    ---------------------------------------------------------------------------
    -- Toggle
    ---------------------------------------------------------------------------
    function Funcs:AddToggle(idx, info)
        info = info or {}
        local sec = self.Sec
        local H = 16
        local Toggle = {
            Idx = idx, Value = info.Default == true, Type = "Toggle", Visible = true, Text = info.Text,
            Callback = info.Callback or noop, ChangedFuncs = {}, Addons = {}, Risky = info.Risky,
        }
        local row, entry = sec:_row(H, true, info.Text)
        local Label = Text({ Text = tostring(info.Text or ""), RichText = true, Font = FONT_MED, TextSize = 13, Size = UDim2.new(1, -44, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
        if info.Risky then
            Label.TextColor3 = T.Danger
            table.insert(TN.Refreshers, function() if Label.Parent then Label.TextColor3 = T.Danger end end)
        end
        local TrackF = Create("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0, H / 2), Size = UDim2.fromOffset(28, 14), BackgroundColor3 = T.ToggleOff, Parent = row }, { Corner(7) })
        local Knob = Create("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 2, 0.5, 0), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = T.SubText, Parent = TrackF }, { Corner(5) })
        local hit = Hitbox(row, UDim2.new(1, 0, 0, H + 8), UDim2.fromOffset(0, -4))
        local hovering = false
        Toggle._addons = AddonHolder(row, H, 38, Label, 44)

        local function render(instant)
            local t = instant and 0 or 0.2
            local on = Toggle.Value
            Tween(TrackF, { BackgroundColor3 = on and T.Accent or (hovering and T.ToggleOff:Lerp(T.SubText, 0.25) or T.ToggleOff) }, t)
            Tween(Knob, { Position = on and UDim2.new(0, 16, 0.5, 0) or UDim2.new(0, 2, 0.5, 0), BackgroundColor3 = on and OnAccent() or T.SubText }, t)
        end

        function Toggle:Display() render() end
        function Toggle:UpdateColors() render(true) end
        function Toggle:OnChanged(f)
            table.insert(Toggle.ChangedFuncs, f)
            f(Toggle.Value)
        end
        function Toggle:SetValue(b)
            if Toggle.SettingValue then return end
            Toggle.SettingValue = true
            b = not not b
            Toggle.Value = b
            render()
            for _, a in ipairs(Toggle.Addons) do
                if a.Type == "KeyPicker" and a.SyncToggleState then
                    a.Toggled = b
                    a:Update()
                end
            end
            SafeCallback(Toggle.Callback, b)
            SafeCallback(Toggle.Changed, b)
            for _, f in ipairs(Toggle.ChangedFuncs) do SafeCallback(f, b) end
            L:UpdateDependencyBoxes()
            Toggle.SettingValue = false
        end
        function Toggle:SetText(t) Toggle.Text = t Label.Text = tostring(t) end
        function Toggle:SetVisible(v)
            Toggle.Visible = v
            EntryVisible(entry, v)
        end
        function Toggle:Remove()
            EntryRemove(sec, entry)
            if idx ~= nil and Toggles[idx] == Toggle then Toggles[idx] = nil end
            table.clear(Toggle)
        end

        Connect(hit.MouseEnter, function() hovering = true render() end)
        Connect(hit.MouseLeave, function() hovering = false render() end)
        OnTap(hit, function()
            if store.IsDragging then return end
            Toggle:SetValue(not Toggle.Value)
            L:AttemptSave()
        end)
        AttachTip(hit, info.Tooltip)
        table.insert(TN.Refreshers, function() if TrackF.Parent then render(true) end end)

        Toggle.TextLabel = Label
        Toggle.Container = self.Container
        Toggle.ToggleRegion = hit
        Toggle.Instances = {}
        Toggle.ColorPickerCount = 0
        render(true)
        setmetatable(Toggle, AddonMT)
        if idx ~= nil then Toggles[idx] = Toggle end
        L:UpdateDependencyBoxes()
        return Toggle
    end

    ---------------------------------------------------------------------------
    -- KeyPicker (addon on a toggle or label)
    ---------------------------------------------------------------------------
    local function KeyText(v)
        if v == nil or v == "None" or v == "..." or v == "" then return "None" end
        return SHORT_KEYS[v] or v
    end

    local function KeyMatch(input, value)
        if value == "MB1" then return input.UserInputType == Enum.UserInputType.MouseButton1 end
        if value == "MB2" then return input.UserInputType == Enum.UserInputType.MouseButton2 end
        if value == "MB3" then return input.UserInputType == Enum.UserInputType.MouseButton3 end
        return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == value
    end

    function AddonFuncs:AddKeyPicker(idx, info)
        info = info or {}
        local Parent = self
        local KP = {
            Idx = idx, Value = info.Default or "None", Toggled = false, Override = false, Connections = {},
            Mode = info.Mode or "Toggle", Type = "KeyPicker", Text = info.Text,
            Callback = info.Callback or noop, ChangedCallback = info.ChangedCallback or noop,
            NoUI = info.NoUI, SyncToggleState = info.SyncToggleState or false, Parent = Parent,
        }
        if KP.SyncToggleState then
            info.Modes = { "Toggle" }
            KP.Mode = "Toggle"
        end
        local modes = info.Modes or { "Always", "Toggle", "Hold" }
        if not table.find(modes, KP.Mode) then KP.Mode = modes[1] end

        local picking = false
        local Badge = Create("TextButton", {
            Size = UDim2.new(0, 0, 0, 18), AutomaticSize = AUTO_X, BackgroundTransparency = 1,
            Font = FONT_MED, TextSize = 12, AutoButtonColor = false, TextXAlignment = RIGHT, Text = "",
            ZIndex = 7, LayoutOrder = #Parent.Addons + 1, Parent = Parent._addons,
        })
        local function render()
            Badge.Text = picking and "[...]" or ("[" .. KeyText(KP.Value) .. "]")
            Badge.TextColor3 = picking and T.Accent or T.SubText
        end

        function KP:GetState()
            if KP.Mode == "Always" then return true end
            local key = KP.Value
            if key == "..." then return true end
            local state
            if KP.Mode == "Hold" then
                if key == "None" or key == nil then return false end
                if key == "MB1" then state = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                elseif key == "MB2" then state = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
                elseif key == "MB3" then state = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton3)
                else
                    local ok, code = pcall(function() return Enum.KeyCode[key] end)
                    state = ok and code and UserInputService:IsKeyDown(code) or false
                end
            else
                state = KP.Toggled
            end
            if state and KP.Override then KP:OverrideState(false) end
            return state or KP.Override
        end
        function KP:Update() render() end
        function KP:OverrideState(state)
            if KP.Override == state then return end
            KP.Override = state
            KP.Toggled = false
            KP:Update()
        end
        function KP:SetModePickerVisibility() end
        function KP:GetModePickerVisibility() return false end
        function KP:SetupConnection(c)
            table.insert(KP.Connections, c)
            Give(c)
        end
        function KP:SetValue(data)
            local key, mode = data[1], data[2]
            KP.Value = key
            if mode and table.find(modes, mode) then KP.Mode = mode end
            render()
            if store.ToggleKeybind == KP then SyncMenuKey() end
        end
        function KP:OnClick(cb) KP.Clicked = cb end
        function KP:OnChanged(cb)
            KP.Changed = cb
            cb(KP.Value)
        end
        function KP:DoClick()
            if KP.Override then
                KP.Override = false
                KP.Toggled = false
            end
            if Parent.Type == "Toggle" and KP.SyncToggleState then
                Parent:SetValue(not Parent.Value)
            end
            SafeCallback(KP.Callback, KP.Toggled)
            SafeCallback(KP.Clicked, KP.Toggled)
        end
        function KP:Remove()
            if idx ~= nil and Options[idx] == KP then Options[idx] = nil end
            for _, c in ipairs(KP.Connections) do pcall(function() c:Disconnect() end) end
            local i = table.find(KeyPickers, KP)
            if i then table.remove(KeyPickers, i) end
            Badge:Destroy()
            table.clear(KP)
        end

        local function openModes()
            if #modes <= 1 or not TN._openModeMenu then return end
            TN._openModeMenu(Badge, KP.Mode, function(mode)
                if table.find(modes, mode) then
                    KP.Mode = mode
                    KP.Toggled = false
                    render()
                    L:AttemptSave()
                end
            end)
        end

        OnTap(Badge, function()
            if TN.IsMobile then openModes() return end
            if picking then return end
            picking = true
            TN._listening = true
            render()
            task.delay(0.15, function()
                local conn
                conn = UserInputService.InputBegan:Connect(function(input)
                    local key
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        key = (input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace) and "None" or input.KeyCode.Name
                    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then key = "MB1"
                    elseif input.UserInputType == Enum.UserInputType.MouseButton2 then key = "MB2"
                    elseif input.UserInputType == Enum.UserInputType.MouseButton3 then key = "MB3"
                    end
                    if not key then return end
                    conn:Disconnect()
                    picking = false
                    task.defer(function() TN._listening = false end)
                    KP.Value = key
                    KP.Toggled = false
                    render()
                    if store.ToggleKeybind == KP then SyncMenuKey() end
                    local code = input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode or input.UserInputType
                    SafeCallback(KP.ChangedCallback, code)
                    SafeCallback(KP.Changed, code)
                    L:AttemptSave()
                end)
                table.insert(TN.Connections, conn)
            end)
        end)
        Connect(Badge.MouseButton2Click, openModes)
        Connect(Badge.MouseEnter, function() if not picking then Badge.TextColor3 = T.Text end end)
        Connect(Badge.MouseLeave, render)

        KP:SetupConnection(UserInputService.InputBegan:Connect(function(input, processed)
            if picking or processed then return end
            if KP.Mode == "Toggle" and KeyMatch(input, KP.Value) then
                KP.Toggled = not KP.Toggled
                KP:DoClick()
            end
        end))

        -- keybind list entry ([Key] Text, white while active)
        if not KP.NoUI then
            KP._listed = true
            KP._listKey = function()
                local v = KP.Value
                if v == nil or v == "None" or v == "..." or v == "" then return nil end
                local mode = store.KeypickerListMode
                if Parent.Type == "Toggle" then
                    if mode == "Toggled" and not Parent.Value then return nil end
                    if mode == "Active" and (not Parent.Value or not KP:GetState()) then return nil end
                end
                return { Name = v }
            end
            table.insert(TN.KeybindEntries, {
                Name = tostring(info.Text or Parent.Text or "Keybind"),
                Key = KP._listKey,
                Active = function() return KP:GetState() end,
                Mode = function() return KP.Mode end,
            })
        end
        table.insert(KeyPickers, KP)
        table.insert(TN.Refreshers, render)
        render()
        table.insert(Parent.Addons, KP)
        if idx ~= nil then Options[idx] = KP end
        return self
    end

    ---------------------------------------------------------------------------
    -- ColorPicker (addon on a toggle or label): swatch + popup
    ---------------------------------------------------------------------------
    local OpenPicker
    function AddonFuncs:AddColorPicker(idx, info)
        info = info or {}
        local Parent = self
        local CP = {
            Idx = idx, Value = info.Default or WHITE, Transparency = info.Transparency or 0, Type = "ColorPicker",
            Title = type(info.Title) == "string" and info.Title or "Color", HasTransparency = not not info.Transparency,
            Callback = info.Callback or noop,
        }
        function CP:SetHSVFromRGB(c)
            CP.Hue, CP.Sat, CP.Vib = c:ToHSV()
        end
        CP:SetHSVFromRGB(CP.Value)

        local Swatch = Create("TextButton", {
            Size = UDim2.fromOffset(28, 14), Text = "", AutoButtonColor = false, BackgroundColor3 = CP.Value,
            ZIndex = 7, LayoutOrder = #Parent.Addons + 1, Parent = Parent._addons,
        }, { Corner(4), Stroke("Divider") })
        CP.DisplayFrame = Swatch

        local Popup, SV, SVCursor, HueBar, HueCursor, Alpha, AlphaFill, AlphaCursor, Hex
        local drag
        local function build()
            Popup = Create("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.fromOffset(214, 0), AutomaticSize = AUTO_Y, Visible = false, ZIndex = 45, Theme = { BackgroundColor3 = "Panel" }, Parent = TN.Gui }, {
                Corner(6), Stroke("Divider"), Pad(10, 10, 10, 10), List(8),
            })
            Text({ Text = CP.Title, Font = FONT_BOLD, TextSize = 12, Size = UDim2.new(1, 0, 0, 14), LayoutOrder = 1, Parent = Popup })
            SV = Create("Frame", { Size = UDim2.new(1, 0, 0, 110), LayoutOrder = 2, Parent = Popup }, { Corner(5) })
            Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, Parent = SV }, { Corner(5), Create("UIGradient", { Transparency = NumberSequence.new(0, 1) }) })
            Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), Parent = SV }, { Corner(5), Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }) })
            SVCursor = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1, ZIndex = 3, Parent = SV }, { Corner(5), Create("UIStroke", { Color = WHITE, Thickness = 2 }) })
            local keys = {}
            for i = 0, 6 do table.insert(keys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((i / 6) % 1, 1, 1))) end
            HueBar = Create("Frame", { Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = WHITE, LayoutOrder = 3, Parent = Popup }, { Corner(4), Create("UIGradient", { Color = ColorSequence.new(keys) }) })
            HueCursor = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 14), BackgroundColor3 = WHITE, ZIndex = 3, Parent = HueBar }, { Corner(2), Create("UIStroke", { Color = Color3.new(0, 0, 0), Transparency = 0.6 }) })
            if CP.HasTransparency then
                Alpha = Create("Frame", { Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = T.ToggleOff, LayoutOrder = 4, Parent = Popup }, { Corner(4) })
                AlphaFill = Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = CP.Value, Parent = Alpha }, { Corner(4), Create("UIGradient", { Transparency = NumberSequence.new(0, 1) }) })
                AlphaCursor = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 14), BackgroundColor3 = WHITE, ZIndex = 3, Parent = Alpha }, { Corner(2), Create("UIStroke", { Color = Color3.new(0, 0, 0), Transparency = 0.6 }) })
            end
            Hex = Create("TextBox", { Size = UDim2.new(1, 0, 0, 24), Font = FONT_MED, TextSize = 12, Text = "", ClearTextOnFocus = false, LayoutOrder = 5, Theme = { BackgroundColor3 = "Field", TextColor3 = "Text" }, Parent = Popup }, { Corner(5) })

            local function onPress(frame, mode)
                local h = Hitbox(frame, mode == "sv" and UDim2.fromScale(1, 1) or UDim2.new(1, 0, 0, 20), mode == "sv" and UDim2.new() or UDim2.fromOffset(0, -6))
                Connect(h.InputBegan, function(input)
                    if IsPress(input) then
                        drag = mode
                        CP._drag(input.Position)
                    end
                end)
            end
            onPress(SV, "sv")
            onPress(HueBar, "hue")
            if Alpha then onPress(Alpha, "alpha") end
            Connect(Hex.FocusLost, function()
                local ok, c = pcall(Color3.fromHex, (Hex.Text:gsub("#", "")))
                if ok and c then CP:SetValueRGB(c, CP.Transparency) else CP:Display() end
                L:AttemptSave()
            end)
            store.OpenedFrames[Popup] = nil
        end

        function CP._drag(pos)
            if drag == "sv" then
                CP.Sat = math.clamp((pos.X - SV.AbsolutePosition.X) / SV.AbsoluteSize.X, 0, 1)
                CP.Vib = 1 - math.clamp((pos.Y - SV.AbsolutePosition.Y) / SV.AbsoluteSize.Y, 0, 1)
            elseif drag == "hue" then
                CP.Hue = math.clamp((pos.X - HueBar.AbsolutePosition.X) / HueBar.AbsoluteSize.X, 0, 1)
            elseif drag == "alpha" then
                CP.Transparency = 1 - math.clamp((pos.X - Alpha.AbsolutePosition.X) / Alpha.AbsoluteSize.X, 0, 1)
            end
            CP:Display()
        end
        Connect(UserInputService.InputChanged, function(input)
            if drag and IsMove(input) then CP._drag(input.Position) end
        end)
        Connect(UserInputService.InputEnded, function(input)
            if drag and IsPress(input) then
                drag = nil
                L:AttemptSave()
            end
        end)

        function CP:Display()
            CP.Value = Color3.fromHSV(CP.Hue, CP.Sat, CP.Vib)
            Swatch.BackgroundColor3 = CP.Value
            Swatch.BackgroundTransparency = math.clamp(CP.Transparency or 0, 0, 0.85)
            if Popup then
                SV.BackgroundColor3 = Color3.fromHSV(CP.Hue, 1, 1)
                SVCursor.Position = UDim2.new(CP.Sat, 0, 1 - CP.Vib, 0)
                HueCursor.Position = UDim2.new(CP.Hue, 0, 0.5, 0)
                if Alpha then
                    AlphaFill.BackgroundColor3 = CP.Value
                    AlphaCursor.Position = UDim2.new(1 - CP.Transparency, 0, 0.5, 0)
                end
                if not Hex:IsFocused() then Hex.Text = "#" .. CP.Value:ToHex():upper() end
            end
            SafeCallback(CP.Callback, CP.Value)
            SafeCallback(CP.Changed, CP.Value)
        end
        function CP:OnChanged(f)
            CP.Changed = f
            f(CP.Value)
        end
        function CP:Hide()
            if Popup then
                Popup.Visible = false
                store.OpenedFrames[Popup] = nil
            end
            if OpenPicker == CP then OpenPicker = nil end
        end
        function CP:Show()
            if not TN.Gui then return end
            if OpenPicker and OpenPicker ~= CP then OpenPicker:Hide() end
            if not Popup then build() end
            OpenPicker = CP
            CP:Display()
            local area = TN.Gui.AbsoluteSize
            local p, s = Swatch.AbsolutePosition, Swatch.AbsoluteSize
            local x = math.clamp(p.X + s.X - 214, 4, math.max(4, area.X - 218))
            local y = p.Y + s.Y + 6
            if y + 230 > area.Y then y = math.max(4, p.Y - 236) end
            Popup.Position = UDim2.fromOffset(x, y)
            Popup.Visible = true
            store.OpenedFrames[Popup] = true
        end
        function CP:SetValue(hsv, transparency)
            local c = Color3.fromHSV(hsv[1], hsv[2], hsv[3])
            CP.Transparency = transparency or 0
            CP:SetHSVFromRGB(c)
            CP:Display()
        end
        function CP:SetValueRGB(c, transparency)
            CP.Transparency = transparency or 0
            CP:SetHSVFromRGB(c)
            CP:Display()
        end
        function CP:Remove()
            if idx ~= nil and Options[idx] == CP then Options[idx] = nil end
            CP:Hide()
            if Popup then Popup:Destroy() end
            Swatch:Destroy()
            table.clear(CP)
        end

        OnTap(Swatch, function()
            if Popup and Popup.Visible then CP:Hide() else CP:Show() end
        end)
        Connect(UserInputService.InputBegan, function(input)
            if not (Popup and Popup.Visible) or not IsPress(input) then return end
            if not L:IsMouseOverFrame(Popup) and not L:IsMouseOverFrame(Swatch) then CP:Hide() end
        end)

        CP:Display()
        table.insert(Parent.Addons, CP)
        if Parent.ColorPickerCount then Parent.ColorPickerCount += 1 end
        if idx ~= nil then Options[idx] = CP end
        return self
    end

    ---------------------------------------------------------------------------
    -- Button (+ sub buttons on the same row)
    ---------------------------------------------------------------------------
    local function ButtonParams(obj, ...)
        local a = ...
        if type(a) == "table" then
            obj.Text, obj.Func, obj.DoubleClick, obj.Tooltip = a.Text, a.Func or a.Callback, a.DoubleClick, a.Tooltip
        else
            obj.Text, obj.Func = select(1, ...), select(2, ...)
        end
        obj.Text = tostring(obj.Text or "Button")
        obj.Func = obj.Func or noop
    end

    function Funcs:AddButton(...)
        local sec = self.Sec
        local Button = {}
        ButtonParams(Button, ...)
        local row, entry = sec:_row(28, false, Button.Text)
        List(4, true).Parent = row
        local all = {}

        local function relayout()
            local n = #all
            for i, b in ipairs(all) do
                b.Outer.Size = UDim2.new(1 / n, -4 * (n - 1) / n, 1, 0)
                b.Outer.LayoutOrder = i
            end
        end

        local function make(B)
            local function press()
                if B.Locked then return end
                if B.DoubleClick then
                    if B._armed then
                        B._armed = false
                        B.Label.Text = B.Text
                        B.Label.TextColor3 = T.Text
                        SafeCallback(B.Func)
                    else
                        B._armed = true
                        B.Label.Text = "Are you sure?"
                        B.Label.TextColor3 = T.Accent
                        task.delay(1.5, function()
                            if B._armed and B.Label.Parent then
                                B._armed = false
                                B.Label.Text = B.Text
                                B.Label.TextColor3 = T.Text
                            end
                        end)
                    end
                    return
                end
                SafeCallback(B.Func)
            end
            local btn = MakeButton(row, { Name = B.Text, Callback = press }, UDim2.fromScale(1, 1), #all + 1)
            btn.TextTruncate = Enum.TextTruncate.AtEnd
            B.Outer, B.Inner, B.Label = btn, btn, btn
            function B:AddTooltip(tip)
                AttachTip(btn, tip)
                return B
            end
            function B:SetText(t)
                B.Text = tostring(t)
                btn.Text = B.Text
            end
            function B:AddButton(...)
                local Sub = {}
                ButtonParams(Sub, ...)
                make(Sub)
                return Sub
            end
            function B:SetVisible(v) EntryVisible(entry, v) end
            function B:Remove() EntryRemove(sec, entry) end
            if B.Tooltip then B:AddTooltip(B.Tooltip) end
            table.insert(all, B)
            relayout()
            return B
        end

        return make(Button)
    end

    function Funcs:AddDivider()
        local row = self.Sec:_row(1, false, "")
        row.BackgroundTransparency = 0
        row.BorderSizePixel = 0
        Paint(row, "BackgroundColor3", "Divider")
        return { Type = "Divider" }
    end

    ---------------------------------------------------------------------------
    -- Input
    ---------------------------------------------------------------------------
    function Funcs:AddInput(idx, info)
        info = info or {}
        local sec = self.Sec
        local Textbox = {
            Idx = idx, Value = info.Default ~= nil and tostring(info.Default) or "", Numeric = info.Numeric or false,
            Finished = info.Finished or false, MaxLength = info.MaxLength, Type = "Input", Callback = info.Callback or noop,
        }
        local hasLabel = info.Text ~= nil and info.Text ~= ""
        local FY = hasLabel and 22 or 0
        local row, entry = sec:_row(FY + 28, false, info.Text)
        if hasLabel then
            Text({ Text = tostring(info.Text), RichText = true, Font = FONT_MED, TextSize = 13, Size = UDim2.new(1, 0, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
        end
        local Box = Create("TextBox", {
            Position = UDim2.fromOffset(0, FY), Size = UDim2.new(1, 0, 0, 28), Font = FONT_MED, TextSize = 12,
            PlaceholderText = info.Placeholder or "", Text = Textbox.Value, ClearTextOnFocus = info.Clear or false,
            TextXAlignment = LEFT, TextTruncate = Enum.TextTruncate.AtEnd, ClipsDescendants = true,
            Theme = { BackgroundColor3 = "Field", TextColor3 = "Text", PlaceholderColor3 = "SubText" }, Parent = row,
        }, { Corner(5), Pad(0, 10, 0, 10) })
        local BoxStroke = Create("UIStroke", { Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "Accent" }, Parent = Box })
        Textbox.Box = Box
        local setting = false

        function Textbox:SetValue(text)
            text = tostring(text or "")
            if info.MaxLength and #text > info.MaxLength then text = text:sub(1, info.MaxLength) end
            if Textbox.Numeric and not tonumber(text) and #text > 0 then text = Textbox.Value end
            Textbox.Value = text
            setting = true
            Box.Text = text
            setting = false
            SafeCallback(Textbox.Callback, Textbox.Value)
            SafeCallback(Textbox.Changed, Textbox.Value)
        end
        function Textbox:OnChanged(f)
            Textbox.Changed = f
            f(Textbox.Value)
        end
        function Textbox:SetVisible(v) EntryVisible(entry, v) end
        function Textbox:Remove()
            EntryRemove(sec, entry)
            if idx ~= nil and Options[idx] == Textbox then Options[idx] = nil end
            table.clear(Textbox)
        end

        Connect(Box.Focused, function() Tween(BoxStroke, { Transparency = 0.35 }, 0.15) end)
        Connect(Box.FocusLost, function(enter)
            Tween(BoxStroke, { Transparency = 1 }, 0.15)
            if Textbox.Finished then
                if enter then
                    Textbox:SetValue(Box.Text)
                    L:AttemptSave()
                else
                    setting = true
                    Box.Text = Textbox.Value
                    setting = false
                end
            end
        end)
        if not Textbox.Finished then
            Connect(Box:GetPropertyChangedSignal("Text"), function()
                if setting or Box.Text == Textbox.Value then return end
                Textbox:SetValue(Box.Text)
                L:AttemptSave()
            end)
        end
        AttachTip(Box, info.Tooltip)

        if idx ~= nil then Options[idx] = Textbox end
        return Textbox
    end

    ---------------------------------------------------------------------------
    -- Slider
    ---------------------------------------------------------------------------
    function Funcs:AddSlider(idx, info)
        info = info or {}
        local sec = self.Sec
        local min, max = tonumber(info.Min) or 0, tonumber(info.Max) or 100
        if max < min then min, max = max, min end
        local S = {
            Idx = idx, Value = tonumber(info.Default) or min, Min = min, Max = max, Rounding = info.Rounding or 0,
            Increment = info.Increment, Type = "Slider", Callback = info.Callback or noop, ChangedFuncs = {},
            Suffix = info.Suffix, Text = info.Text,
        }
        local decimals = S.Rounding
        if S.Increment then
            local s = tostring(S.Increment)
            local dot = s:find("%.")
            decimals = dot and (#s - dot) or 0
        end
        local function round(v)
            if S.Increment then
                return tonumber(string.format("%.10f", math.round(v / S.Increment) * S.Increment))
            end
            if (S.Rounding or 0) <= 0 then return math.floor(v + 0.5) end
            return tonumber(string.format("%." .. S.Rounding .. "f", v))
        end
        local function fmt(v)
            local txt
            if decimals > 0 then txt = string.format("%." .. decimals .. "f", v)
            elseif v == math.floor(v) then txt = tostring(math.floor(v))
            else txt = tostring(v) end
            return txt .. (S.Suffix or "")
        end

        local row, entry = sec:_row(30, true, info.Text)
        Text({ Text = tostring(info.Text or ""), RichText = true, Font = FONT_MED, TextSize = 13, Size = UDim2.new(1, -90, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
        local ValueBox = Create("TextBox", {
            AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(84, 16),
            BackgroundTransparency = 1, Font = FONT_MED, TextSize = 12, TextXAlignment = RIGHT, ClearTextOnFocus = false,
            Text = "", Theme = { TextColor3 = "SubText" }, Parent = row,
        })
        local TrackF = Create("Frame", { Position = UDim2.new(0, 0, 1, -4), Size = UDim2.new(1, 0, 0, 4), Theme = { BackgroundColor3 = "ToggleOff" }, Parent = row }, { Corner(2) })
        local Fill = Create("Frame", { Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0, Theme = { BackgroundColor3 = "Accent" }, Parent = TrackF }, { Corner(2) })
        local Knob = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = WHITE, ZIndex = 2, Parent = TrackF }, { Corner(5), Stroke("Panel", 2) })
        local hit = Hitbox(TrackF, UDim2.new(1, 10, 0, 18), UDim2.new(0, -5, 0.5, -9))

        function S:Display(instant)
            local a = (S.Max > S.Min) and math.clamp((S.Value - S.Min) / (S.Max - S.Min), 0, 1) or 0
            Tween(Fill, { Size = UDim2.new(a, 0, 1, 0) }, instant and 0 or 0.1)
            Tween(Knob, { Position = UDim2.new(a, 0, 0.5, 0) }, instant and 0 or 0.1)
            if not ValueBox:IsFocused() then ValueBox.Text = fmt(S.Value) end
        end
        local function fire()
            SafeCallback(S.Callback, S.Value)
            SafeCallback(S.Changed, S.Value)
            for _, f in ipairs(S.ChangedFuncs) do SafeCallback(f, S.Value) end
            L:UpdateDependencyBoxes()
        end
        function S:SetValue(v)
            local n = tonumber(v)
            if not n then return end
            S.Value = math.clamp(n, S.Min, S.Max)
            S:Display()
            fire()
        end
        function S:OnChanged(f)
            table.insert(S.ChangedFuncs, f)
            f(S.Value)
        end
        function S:GetValueFromXOffset(x)
            return round(L:MapValue(x, 0, math.max(TrackF.AbsoluteSize.X, 1), S.Min, S.Max))
        end
        function S:SetMin(v) S.Min = v S:SetValue(S.Value) end
        function S:SetMax(v) S.Max = v S:SetValue(S.Value) end
        function S:AddSlider(i2, info2) return Funcs.AddSlider(self._gb, i2, info2) end
        function S:SetVisible(v) EntryVisible(entry, v) end
        function S:Remove()
            EntryRemove(sec, entry)
            if idx ~= nil and Options[idx] == S then Options[idx] = nil end
            table.clear(S)
        end
        S._gb = self

        local dragging = false
        local function update(x)
            local a = math.clamp((x - TrackF.AbsolutePosition.X) / math.max(TrackF.AbsoluteSize.X, 1), 0, 1)
            local v = math.clamp(round(S.Min + (S.Max - S.Min) * a), S.Min, S.Max)
            if v ~= S.Value then
                S.Value = v
                S:Display()
                fire()
            end
        end
        Connect(hit.InputBegan, function(input)
            if not IsPress(input) or store.IsDragging then return end
            dragging = true
            update(input.Position.X)
            Tween(Knob, { Size = UDim2.fromOffset(13, 13) }, 0.15)
        end)
        Connect(UserInputService.InputChanged, function(input)
            if dragging and IsMove(input) then update(input.Position.X) end
        end)
        Connect(UserInputService.InputEnded, function(input)
            if dragging and IsPress(input) then
                dragging = false
                Tween(Knob, { Size = UDim2.fromOffset(10, 10) }, 0.15)
                L:AttemptSave()
            end
        end)
        Connect(ValueBox.Focused, function()
            ValueBox.Text = decimals > 0 and string.format("%." .. decimals .. "f", S.Value) or tostring(S.Value)
        end)
        Connect(ValueBox.FocusLost, function()
            local n = tonumber((ValueBox.Text:gsub("[^%d%.%-]", "")))
            if n then
                S:SetValue(round(n))
                L:AttemptSave()
            else
                S:Display(true)
            end
        end)
        AttachTip(hit, info.Tooltip)

        S:Display(true)
        if idx ~= nil then Options[idx] = S end
        return S
    end

    ---------------------------------------------------------------------------
    -- Dropdown: ours, plus a search row on long lists; only a pool of row buttons exists however long the list is
    ---------------------------------------------------------------------------
    local function PlayerNames(excludeSelf)
        local list = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if not (excludeSelf and p == LocalPlayer) then table.insert(list, p.Name) end
        end
        table.sort(list, function(a, b) return a:lower() < b:lower() end)
        return list
    end
    local function TeamNames()
        local list = {}
        for _, t in ipairs(game:GetService("Teams"):GetTeams()) do table.insert(list, t.Name) end
        table.sort(list)
        return list
    end

    local ITEM, STRIDE = 26, 28
    local PlayerDropdowns = {}

    function Funcs:AddDropdown(idx, info)
        info = info or {}
        local sec = self.Sec
        if info.SpecialType == "Player" then
            info.Values = PlayerNames(info.ExcludeLocalPlayer)
            if info.AllowNull == nil then info.AllowNull = true end
        elseif info.SpecialType == "Team" then
            info.Values = TeamNames()
            info.AllowNull = true
        end
        local D = {
            Idx = idx, Illegal = info.Illegal, Values = info.Values or {}, Multi = info.Multi, Type = "Dropdown",
            SpecialType = info.SpecialType, Callback = info.Callback or noop, AllowNull = info.AllowNull, Text = info.Text,
            Instances = info.ReturnInstances == true, Repick = info.Repick == true, Open = false,
        }
        D.Value = D.Multi and {} or nil
        local maxVis = info.MaxVisible or 7

        local hasLabel = info.Text ~= nil and info.Text ~= ""
        local FY, FH = hasLabel and 22 or 0, 28
        local CLOSED = FY + FH
        local row, entry = sec:_row(CLOSED, true, info.Text)
        row.ClipsDescendants = true
        if hasLabel then
            Text({ Text = tostring(info.Text), RichText = true, Font = FONT_MED, TextSize = 13, Size = UDim2.new(1, 0, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row })
        end
        local Field = Create("TextButton", { Position = UDim2.fromOffset(0, FY), Size = UDim2.new(1, 0, 0, FH), AutoButtonColor = false, Text = "", Theme = { BackgroundColor3 = "Field" }, Parent = row }, { Corner(5) })
        local Selected = Text({ Font = FONT_MED, TextSize = 12, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -36, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = Field })
        local Chev = Image("chevron-down", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, 0), Size = UDim2.fromOffset(14, 14), Theme = { ImageColor3 = "SubText" }, Parent = Field })
        D.Field, D.Outer = Field, Field
        local Wrap =Create("Frame", { Position = UDim2.fromOffset(0, CLOSED + 4), Size = UDim2.new(1, 0, 0, 0), ClipsDescendants = true, Theme = { BackgroundColor3 = "Field" }, Parent = row }, { Corner(5) })
        local Search = Create("TextBox", {
            Position = UDim2.fromOffset(8, 4), Size = UDim2.new(1, -16, 0, 24), BackgroundTransparency = 1, Font = FONT_MED, TextSize = 12,
            PlaceholderText = "Search...", Text = "", ClearTextOnFocus = false, TextXAlignment = LEFT, Visible = false,
            Theme = { TextColor3 = "Text", PlaceholderColor3 = "SubText" }, Parent = Wrap,
        })
        local SearchLine = Create("Frame", { BorderSizePixel = 0, Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 1), Visible = false, Theme = { BackgroundColor3 = "Divider" }, Parent = Wrap })
        local Scroll = Create("ScrollingFrame", {
            BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ScrollBarThickness = TN.IsMobile and 6 or 2,
            CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, Theme = { ScrollBarImageColor3 = "Divider" }, Parent = Wrap,
        })

        local shown = D.Values
        local function itemName(v)
            if typeof(v) == "Instance" then return v.Name end
            return tostring(v)
        end
        local function find(item)
            if item == nil then return nil end
            if table.find(D.Values, item) then return item end
            local s = itemName(item)
            for _, v in ipairs(D.Values) do
                if itemName(v) == s then return v end
            end
        end
        local function resolve(item)
            if D.Instances and item ~= nil and typeof(item) ~= "Instance" then
                return Players:FindFirstChild(tostring(item))
            end
            return item
        end
        local function isSelected(item)
            if D.Multi then return D.Value[item] == true end
            if D.Value == nil then return false end
            return D.Value == item or itemName(D.Value) == itemName(item)
        end
        local function searchable() return #D.Values > 8 end
        local function top() return searchable() and 31 or 0 end
        local function filter()
            local q = Search.Text:lower()
            if q == "" or not searchable() then shown = D.Values return end
            shown = {}
            for _, v in ipairs(D.Values) do
                if itemName(v):lower():find(q, 1, true) then table.insert(shown, v) end
            end
        end
        local function listHeight()
            local n = math.max(math.min(#shown, maxVis), 1)
            return top() + n * STRIDE - 2 + 8
        end

        local pool = {}
        local function render()
            local first = math.floor(Scroll.CanvasPosition.Y / STRIDE)
            for i, r in ipairs(pool) do
                local index = first + i
                local item = shown[index]
                r.item = item
                r.btn.Visible = item ~= nil
                if item ~= nil then
                    local sel = isSelected(item)
                    r.btn.Position = UDim2.new(0, 4, 0, 4 + (index - 1) * STRIDE)
                    r.label.Text = itemName(item)
                    r.label.TextColor3 = sel and T.Text or (r.hover and T.Text or T.SubText)
                    r.bar.BackgroundColor3 = T.Accent
                    r.bar.BackgroundTransparency = sel and 0 or 1
                    r.btn.BackgroundColor3 = T.Element
                    r.btn.BackgroundTransparency = sel and 0 or 1
                end
            end
            if #shown == 0 and pool[1] then
                local r = pool[1]
                r.item = nil
                r.btn.Visible = true
                r.btn.Position = UDim2.fromOffset(4, 4)
                r.label.Text = #D.Values == 0 and "Empty" or "No results"
                r.label.TextColor3 = T.Muted
                r.bar.BackgroundTransparency = 1
                r.btn.BackgroundTransparency = 1
            end
        end
        local function place()
            local t = top()
            Search.Visible = t > 0
            SearchLine.Visible = t > 0
            Scroll.Position = UDim2.fromOffset(0, t)
            Scroll.Size = UDim2.new(1, 0, 1, -t)
            Scroll.CanvasSize = UDim2.fromOffset(0, 8 + math.max(#shown, 1) * STRIDE - 2)
        end

        function D:Display()
            local txt
            if D.Multi then
                local out, seen = {}, {}
                for _, v in ipairs(D.Values) do
                    if D.Value[v] then table.insert(out, itemName(v)) seen[v] = true end
                end
                for v, on in next, D.Value do
                    if on and not seen[v] then table.insert(out, itemName(v)) end
                end
                txt = #out > 0 and table.concat(out, ", ") or nil
            elseif D.Value ~= nil then
                txt = itemName(D.Value)
            end
            Selected.Text = txt or "None"
            Selected.TextColor3 = txt and T.Text or T.SubText
            if D.Open then render() end
        end
        function D:GetActiveValues()
            if D.Multi then
                local out = {}
                for v in next, D.Value do table.insert(out, v) end
                return out
            end
            return D.Value ~= nil and 1 or 0
        end

        local function resize(instant)
            local h = D.Open and listHeight() or 0
            local t = instant and 0 or 0.25
            Tween(Wrap, { Size = UDim2.new(1, 0, 0, h) }, t)
            Tween(row, { Size = UDim2.new(1, 0, 0, CLOSED + (D.Open and h + 4 or 0)) }, t)
            Tween(Chev, { Rotation = D.Open and 180 or 0 }, t)
        end

        local function fire()
            D:Display()
            SafeCallback(D.Callback, D.Value)
            SafeCallback(D.Changed, D.Value)
            L:UpdateDependencyBoxes()
        end

        function D:BuildDropdownList()
            filter()
            place()
            render()
            if D.Open then resize() end
        end
        function D:SetValues(values)
            if values then D.Values = values end
            filter()
            if D.Open then place() render() resize() end
            D:Display()
        end
        D.Refresh = function(_, values) D:SetValues(values) end
        function D:OpenDropdown()
            if D.Open then return end
            if D.OnOpen then SafeCallback(D.OnOpen) end
            D.Open = true
            Search.Text = ""
            filter()
            place()
            Scroll.CanvasPosition = Vector2.zero
            render()
            resize()
        end
        function D:CloseDropdown()
            if not D.Open then return end
            D.Open = false
            if Search:IsFocused() then Search:ReleaseFocus() end
            resize()
        end
        D.Toggle = function(_, state)
            if state == nil then state = not D.Open end
            if state then D:OpenDropdown() else D:CloseDropdown() end
        end
        function D:OnChanged(f)
            D.Changed = f
            f(D.Value)
        end
        -- quiet (not in the fork): set without calling back
        function D:SetValue(val, quiet)
            if D.Multi then
                local set = {}
                if type(val) == "table" then
                    for k, v in next, val do
                        local item
                        if type(k) == "number" and v ~= true then item = v elseif v then item = k end
                        if item ~= nil then
                            local found = find(item)
                            if found ~= nil then set[found] = true elseif D.Illegal then set[item] = true end
                        end
                    end
                end
                D.Value = set
            else
                if val == nil or val == false then
                    D.Value = nil
                else
                    local found = find(val)
                    if found ~= nil then D.Value = resolve(found)
                    elseif D.Illegal or D.Instances then D.Value = resolve(val) end
                end
            end
            if D.Open then render() end
            if quiet then D:Display() else fire() end
        end
        function D:SetVisible(v) EntryVisible(entry, v) end
        function D:Remove()
            EntryRemove(sec, entry)
            if idx ~= nil and Options[idx] == D then Options[idx] = nil end
            local i = table.find(PlayerDropdowns, D)
            if i then table.remove(PlayerDropdowns, i) end
            table.clear(D)
        end

        local function pick(item)
            if item == nil then return end
            if D.Multi then
                if D.Value[item] then D.Value[item] = nil else D.Value[item] = true end
                render()
                fire()
                L:AttemptSave()
                return
            end
            if isSelected(item) then
                if not D.AllowNull then
                    D:CloseDropdown()
                    if D.Repick then fire() end      -- hubs whose single pickers act on every pick
                    return
                end
                D.Value = nil
            else
                D.Value = resolve(item)
            end
            D:CloseDropdown()
            fire()
            L:AttemptSave()
        end

        for i = 1, maxVis + 2 do
            local btn = Create("TextButton", { Size = UDim2.new(1, -8, 0, ITEM), BackgroundColor3 = T.Element, BackgroundTransparency = 1, AutoButtonColor = false, Text = "", Visible = false, Parent = Scroll }, { Corner(4) })
            local bar = Create("Frame", { Size = UDim2.fromOffset(3, 12), Position = UDim2.new(0, 6, 0.5, -6), BackgroundColor3 = T.Accent, BackgroundTransparency = 1, BorderSizePixel = 0, Parent = btn }, { Corner(2) })
            local lbl = Text({ Text = "", Font = FONT_MED, TextSize = 12, TextColor3 = T.SubText, Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -22, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = btn })
            local r = { btn = btn, bar = bar, label = lbl }
            pool[i] = r
            Connect(btn.MouseEnter, function() r.hover = true if r.item ~= nil and not isSelected(r.item) then lbl.TextColor3 = T.Text end end)
            Connect(btn.MouseLeave, function() r.hover = false if r.item ~= nil and not isSelected(r.item) then lbl.TextColor3 = T.SubText end end)
            OnTap(btn, function() pick(r.item) end)
        end
        Connect(Scroll:GetPropertyChangedSignal("CanvasPosition"), render)
        Connect(Search:GetPropertyChangedSignal("Text"), function()
            filter()
            Scroll.CanvasPosition = Vector2.zero
            place()
            render()
            if D.Open then resize() end
        end)
        Connect(Field.MouseEnter, function() Tween(Field, { BackgroundColor3 = T.Element }, 0.15) end)
        Connect(Field.MouseLeave, function() Tween(Field, { BackgroundColor3 = T.Field }, 0.15) end)
        OnTap(Field, function()
            if store.IsDragging then return end
            if D.Open then D:CloseDropdown() else D:OpenDropdown() end
        end)
        AttachTip(Field, info.Tooltip)
        table.insert(TN.Refreshers, function() if Field.Parent then D:Display() if D.Open then render() end end end)

        -- defaults (string / index / list)
        local def = info.Default
        if D.Multi then
            if type(def) == "table" then
                for k, v in next, def do
                    local item = (type(k) == "number" and v ~= true) and v or (v and k)
                    if type(item) == "number" and D.Values[item] ~= nil and not find(item) then item = D.Values[item] end
                    local found = find(item)
                    if found ~= nil then D.Value[found] = true end
                end
            elseif def ~= nil then
                local found = (type(def) == "number" and D.Values[def]) or find(def)
                if found ~= nil then D.Value[found] = true end
            end
        elseif def ~= nil then
            local found
            if type(def) == "number" and D.Values[def] ~= nil and not find(def) then found = D.Values[def] else found = find(def) end
            if found ~= nil then D.Value = resolve(found)
            elseif D.Instances then D.Value = resolve(def) end
        end

        if D.SpecialType == "Player" then
            D._exclude = info.ExcludeLocalPlayer
            table.insert(PlayerDropdowns, D)
        end
        place()
        D:Display()
        if idx ~= nil then Options[idx] = D end
        return D
    end

    local function RefreshPlayerLists()
        for _, D in ipairs(PlayerDropdowns) do
            if D.SetValues then
                pcall(function()
                    D:SetValues(PlayerNames(D._exclude))
                    if D.Instances and typeof(D.Value) == "Instance" and D.Value.Parent ~= Players then
                        D:SetValue(nil)
                    end
                end)
            end
        end
    end
    Give(Players.PlayerAdded:Connect(function() task.defer(RefreshPlayerLists) end))
    Give(Players.PlayerRemoving:Connect(function() task.defer(RefreshPlayerLists) end))

    ---------------------------------------------------------------------------
    -- Dependency box: its controls show while any one dependency matches (the fork's OR semantics)
    ---------------------------------------------------------------------------
    function Funcs:AddDependencyBox()
        local parentSec = self.Sec
        local holder = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, Visible = false, Parent = self.Container }, { List(0) })
        Spaced(holder, self.Container, true)
        local inner = Host(holder)
        local Depbox = setmetatable({ Dependencies = {}, Container = inner, Holder = holder }, GroupboxMT)
        Depbox.Sec = Pseudo(parentSec, inner, parentSec.Title)

        function Depbox:Update()
            local visible = false
            for _, dep in ipairs(Depbox.Dependencies) do
                if type(dep[1]) == "table" and dep[1].Value == dep[2] then
                    visible = true
                    break
                end
            end
            holder.Visible = visible
        end
        function Depbox:SetupDependencies(deps)
            for _, dep in ipairs(deps) do
                assert(type(dep) == "table", "SetupDependencies: Dependency is not of type `table`.")
                assert(dep[1], "SetupDependencies: Dependency is missing element argument.")
                assert(dep[2] ~= nil, "SetupDependencies: Dependency is missing value argument.")
            end
            Depbox.Dependencies = deps
            Depbox:Update()
        end
        function Depbox:Resize() end
        function Depbox:Remove()
            local i = table.find(store.DependencyBoxes, Depbox)
            if i then table.remove(store.DependencyBoxes, i) end
            holder:Destroy()
            table.clear(Depbox)
        end
        table.insert(store.DependencyBoxes, Depbox)
        return Depbox
    end

    function L:UpdateDependencyBoxes()
        for _, d in ipairs(store.DependencyBoxes) do
            if d.Update then pcall(d.Update, d) end
        end
    end

    ---------------------------------------------------------------------------
    -- Container (a raw sized panel a hub draws into)
    ---------------------------------------------------------------------------
    function Funcs:AddContainer(info)
        info = info or {}
        local sec = self.Sec
        local row, entry = sec:_row(info.Size or 100, false, "")
        local Outer = Create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = row })
        local Inner = Create("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundColor3 = T.Field, Parent = Outer }, { Corner(5) })
        L:AddToRegistry(Inner, { BackgroundColor3 = "MainColor" })
        local Element = { Type = "Container" }
        function Element:SetSize(y) row.Size = UDim2.new(1, 0, 0, y) end
        function Element:GetOuter() return Outer end
        function Element:GetInner() return Inner end
        function Element:GetSize() return Inner.AbsoluteSize end
        function Element:SetVisible(v) EntryVisible(entry, v) end
        function Element:Remove() EntryRemove(sec, entry) table.clear(Element) end
        return Element
    end

    ---------------------------------------------------------------------------
    -- Window / tabs / groupboxes / tabboxes
    ---------------------------------------------------------------------------
    local function CloseFloating()
        HideTip()
        if OpenPicker then OpenPicker:Hide() end
        for _, o in next, Options do
            if type(o) == "table" then
                if o.Type == "Dropdown" and type(o.CloseDropdown) == "function" then pcall(o.CloseDropdown, o)
                elseif o.Type == "ColorPicker" and type(o.Hide) == "function" then pcall(o.Hide, o) end
            end
        end
    end

    function L:Toggle()
        if not TN.Main then return end
        TN:Toggle()
    end
    function L:SetVisible(b)
        if not TN.Main then return end
        b = b == true
        if (TN.Open == true) ~= b then TN:Toggle(b) end
    end
    function L:IsVisible() return L.Visible end

    local unloadCallbacks = {}
    function L:OnUnload(cb) table.insert(unloadCallbacks, cb) end
    function L:Unload()
        if store._unloading then return end
        store._unloading = true
        for i = #store.Signals, 1, -1 do
            pcall(function() store.Signals[i]:Disconnect() end)
        end
        store.Signals = {}
        for _, cb in ipairs(unloadCallbacks) do pcall(cb) end
        for _, e in next, store.Events do pcall(function() e:Destroy() end) end
        TN:Unload()
        if genv.TheNetworkUI == L then genv.TheNetworkUI = nil end
    end

    function L:CreateWindow(...)
        local cfg = ...
        if type(cfg) ~= "table" then cfg = { Title = select(1, ...), AutoShow = select(2, ...) } end
        if store.Window then return store.Window end
        local game_ = cfg.Version or cfg.Subtitle
        if type(game_) == "string" then game_ = game_:gsub("<[^>]+>", "") end
        if type(game_) ~= "string" or game_ == "" then game_ = nil end
        store.NotifyTitle = game_ and ("The Network  -  " .. game_) or "The Network"

        -- every toggle / visibility change of the window (key, dino button, script) reports through here
        local rawToggle = TN.Toggle
        TN.Toggle = function(self_, state)
            rawToggle(self_, state)
            if not TN.Open then CloseFloating() end
            L:FireEvent("VisibilityChanged", TN.Open == true)
        end

        local W = TN:CreateWindow({ Title = "The Network", Subtitle = game_, Folder = cfg.Folder })
        local Window = { Tabs = {}, TN = W }
        store.Window = Window
        Window.Holder = TN.Main

        if not cfg.AutoShow then
            TN.Open = false
            TN.Main.Visible = false
        end

        for _, n in ipairs(pendingNotes) do TN:Notify(n) end
        pendingNotes = {}
        L:UpdateKeybindFrame()

        -- search: a tabbox shows the page that holds a hit
        local rawSearch = W.Search
        local tabboxes = {}
        W.Search = function(self_, q)
            -- rows a hub destroyed (rebuilt lists) leave the index first
            for _, tab in ipairs(W.Tabs) do
                for _, page in ipairs(tab.Pages) do
                    for _, col in ipairs({ page.Left, page.Right }) do
                        for _, sec in ipairs(col.Sections) do
                            for i = #sec.Rows, 1, -1 do
                                if not sec.Rows[i].Frame.Parent then table.remove(sec.Rows, i) end
                            end
                        end
                    end
                end
            end
            rawSearch(self_, q)
            for host in next, AllHosts do MarkDirty(host) end   -- the search changed which rows show: re-space
            local query = tostring(q or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
            if query == "" then return end
            for _, tb in ipairs(tabboxes) do
                local active = tb.Active
                local function hits(page)
                    for _, r in ipairs(page._rows) do
                        if r.Frame.Visible and r.Search:find(query, 1, true) then return true end
                    end
                    return false
                end
                if not (active and hits(active)) then
                    for _, page in ipairs(tb.Pages) do
                        if hits(page) then page:Show() break end
                    end
                end
            end
        end

        function Window:SetWindowTitle() end

        function Window:AddTab(name, icon)
            name = tostring(name or "Tab")
            if Window.Tabs[name] then return Window.Tabs[name] end
            local display = Pretty(name)
            local tnTab = W:AddTab(display, { Icon = (type(icon) == "string" and Icons[icon] and icon) or IconFor(name) or "layers", Description = "" })
            if name:lower() == "settings" then W.SettingsTab = tnTab end
            local Tab = { Name = name, Groupboxes = {}, Tabboxes = {}, TN = tnTab }
            store.TotalTabs += 1

            function Tab:AddGroupbox(gi)
                gi = type(gi) == "table" and gi or { Name = gi, Side = 1 }
                local title = Pretty(gi.Name or "")
                local sec = tnTab:AddSection(title, (gi.Side == 2 or gi.Side == "Right") and "Right" or "Left", IconFor(gi.Name))
                local host = Host(sec.Body)
                sec.Container = host
                sec._next = ZeroOrder
                sec._row = CompatRow
                local gb = setmetatable({ Sec = sec, Container = host, Name = title, _section = sec }, GroupboxMT)
                -- a hub hiding the box (Container.Parent.Parent.Visible = false, like the fork) keeps it hidden through searches
                Connect(sec.Frame:GetPropertyChangedSignal("Visible"), function()
                    if W.Query == "" then sec.Hidden = not sec.Frame.Visible end
                end)
                if gi.Name ~= nil then Tab.Groupboxes[gi.Name] = gb end
                return gb
            end
            function Tab:AddLeftGroupbox(n) return Tab:AddGroupbox({ Name = n, Side = 1 }) end
            function Tab:AddRightGroupbox(n) return Tab:AddGroupbox({ Name = n, Side = 2 }) end

            function Tab:AddTabbox(ti)
                ti = type(ti) == "table" and ti or { Name = ti, Side = 1 }
                local sec = tnTab:AddSection("", (ti.Side == 2 or ti.Side == "Right") and "Right" or "Left", nil)
                sec._next = ZeroOrder
                sec._row = CompatRow
                for _, c in ipairs(sec.Head:GetChildren()) do
                    if c:IsA("TextLabel") then c.Visible = false end
                end
                local Bar = Create("ScrollingFrame", {
                    BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -16, 1, 0),
                    ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = AUTO_X, ScrollingDirection = Enum.ScrollingDirection.X,
                    Parent = sec.Head,
                }, { List(4, true, Enum.VerticalAlignment.Center) })
                local Tabbox = { Tabs = {}, Pages = {}, Section = sec }
                table.insert(tabboxes, Tabbox)

                function Tabbox:AddTab(pname)
                    local label = Pretty(pname)
                    local frame = Host(sec.Body)
                    frame.Visible = false
                    local page = NewGroupbox(sec, frame, label)
                    page._rows = {}
                    -- rows of this page are tracked for the search page switch
                    local base = page.Sec._row
                    page.Sec._row = function(s, ...)
                        local r, e = base(s, ...)
                        table.insert(page._rows, e)
                        return r, e
                    end
                    page.Sec.Title = label
                    local Pill = Create("TextButton", { Size = UDim2.new(0, 0, 0, 24), AutomaticSize = AUTO_X, BackgroundTransparency = 1, AutoButtonColor = false, Text = "", LayoutOrder = #Tabbox.Pages + 1, Theme = { BackgroundColor3 = "Element" }, Parent = Bar }, { Corner(5), Pad(0, 10, 0, 10) })
                    local PLbl = Text({ Text = label, Font = FONT_BOLD, TextSize = 12, TextColor3 = T.SubText, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = AUTO_X, Parent = Pill })
                    local hover = false
                    local function paint(instant)
                        local on = Tabbox.Active == page
                        local t = instant and 0 or 0.2
                        Tween(Pill, { BackgroundTransparency = on and 0 or 1 }, t)
                        Tween(PLbl, { TextColor3 = on and T.Accent or (hover and T.Text or T.SubText) }, t)
                    end
                    page._paint = paint
                    function page:Show()
                        local prev = Tabbox.Active
                        if prev == page then return end
                        Tabbox.Active = page
                        if prev then
                            prev.Container.Visible = false
                            prev._paint()
                        end
                        frame.Visible = true
                        paint()
                    end
                    function page:Hide()
                        frame.Visible = false
                        if Tabbox.Active == page then Tabbox.Active = nil end
                        paint()
                    end
                    Connect(Pill.MouseEnter, function() hover = true paint() end)
                    Connect(Pill.MouseLeave, function() hover = false paint() end)
                    OnTap(Pill, function() page:Show() end)
                    table.insert(TN.Refreshers, function() if Pill.Parent then paint(true) end end)
                    table.insert(Tabbox.Pages, page)
                    Tabbox.Tabs[pname] = page
                    local names = {}
                    for _, p in ipairs(Tabbox.Pages) do table.insert(names, p.Name) end
                    sec.Title = table.concat(names, " ")
                    if #Tabbox.Pages == 1 then page:Show() else paint(true) end
                    return page
                end
                function Tabbox:Remove()
                    sec.Frame:Destroy()
                    table.clear(Tabbox)
                end
                if ti.Name ~= nil then Tab.Tabboxes[ti.Name] = Tabbox end
                return Tabbox
            end
            function Tab:AddLeftTabbox(n) return Tab:AddTabbox({ Name = n, Side = 1 }) end
            function Tab:AddRightTabbox(n) return Tab:AddTabbox({ Name = n, Side = 2 }) end

            function Tab:ShowTab()
                tnTab:Select()
                store.ActiveTab = name
            end
            function Tab:HideTab() end
            function Tab:Resize() end
            function Tab:UpdateWarningBox() end
            function Tab:GetSides() return {} end
            function Tab:SetLayoutOrder() end
            function Tab:Remove()
                Window.Tabs[name] = nil
                table.clear(Tab)
            end

            Window.Tabs[name] = Tab
            return Tab
        end

        if cfg.AutoShow then L:FireEvent("VisibilityChanged", true) end
        return Window
    end

    L.Funcs = Funcs
    L.AddonFuncs = AddonFuncs
    genv.TheNetworkUI = L
    genv.Library = L
    return L
end

return BuildLinoria()
]=]
NETWORK_THEME_SOURCE = [=[-- The Network - ThemeManager for the Linoria compatibility layer.
-- Same entry points as the fork's ThemeManager (SetLibrary / SetFolder / ApplyToTab / ApplyToGroupbox /
-- BuildMenuTab / BuildNotificationsTab ...), but the controls drive The Network's theme: preset, accent and
-- UI scale. The choice is kept in <Folder>/themes/network.json and applied when the section is built.
-- None of these controls has a flag, so configs never carry theme settings.
local HttpService = game:GetService("HttpService")
local genv = (typeof(getgenv) == "function" and getgenv()) or _G

local ThemeManager = {
    Folder = "",
    Library = nil,
    DefaultTheme = "Dark",
    BuiltInThemes = {},
    ColorKeys = { "FontColor", "MainColor", "AccentColor", "BackgroundColor", "OutlineColor", "RiskColor" },
    BackgroundKeys = {},
    ThemeKeys = {},
}

local function Lib()
    return ThemeManager.Library or genv.Library
end

local function TN()
    local L = Lib()
    return L and L.TN
end

do
    local tn = TN()
    if tn then
        local i = 0
        for name, colors in pairs(tn.Themes) do
            i += 1
            ThemeManager.BuiltInThemes[name] = { i, {
                FontColor = colors.Text:ToHex(), MainColor = colors.Field:ToHex(), AccentColor = tn.DefaultAccent:ToHex(),
                BackgroundColor = colors.Panel:ToHex(), OutlineColor = colors.Stroke:ToHex(), RiskColor = "eb505a",
            } }
        end
    end
end

local function root()
    return (ThemeManager.Folder ~= "" and ThemeManager.Folder) or "TheNetwork"
end

local function prefsPath()
    return root() .. "/themes/network.json"
end

local function readPrefs()
    local ok, data = pcall(function()
        return HttpService:JSONDecode(readfile(prefsPath()))
    end)
    return ok and type(data) == "table" and data or {}
end

local function writePrefs(p)
    pcall(function()
        ThemeManager:BuildFolderTree()
        writefile(prefsPath(), HttpService:JSONEncode(p))
    end)
end

function ThemeManager:SetLibrary(lib) self.Library = lib end

function ThemeManager:SetFolder(folder)
    self.Folder = folder
    self:BuildFolderTree()
end

function ThemeManager:BuildFolderTree()
    pcall(function()
        for _, p in ipairs({ root(), root() .. "/themes" }) do
            if not isfolder(p) then makefolder(p) end
        end
    end)
end

function ThemeManager:ApplyTheme(name)
    local tn = TN()
    if tn and tn.Themes[name] then
        tn:SetTheme(tn.Themes[name])
        return true
    end
    return false
end

function ThemeManager:LoadDefault()
    local tn = TN()
    if not tn then return end
    local p = readPrefs()
    if p.theme and tn.Themes[p.theme] then tn:SetTheme(tn.Themes[p.theme]) end
    if type(p.accent) == "string" then
        local ok, c = pcall(Color3.fromHex, p.accent)
        if ok then tn:SetTheme({ Accent = c }) end
    end
    if type(p.scale) == "number" then
        tn.UserScale = math.clamp(p.scale, 70, 120) / 100
        if tn._fit then tn._fit() end
    end
end

function ThemeManager:SaveDefault() end
function ThemeManager:ThemeUpdate() end
function ThemeManager:GetCustomTheme() return nil end
function ThemeManager:SaveCustomTheme() end
function ThemeManager:Delete() return true end
function ThemeManager:ReloadCustomThemes() return {} end

-- Theme / Accent / UI Scale / Reset
function ThemeManager:CreateThemeManager(container)
    local tn = TN()
    if not tn then return end
    local box = container
    if type(container.AddTab) == "function" and type(container.AddLabel) ~= "function" then
        box = container:AddTab("Theme")
    end

    local p = readPrefs()
    local presets = {}
    for name in pairs(tn.Themes) do table.insert(presets, name) end
    table.sort(presets)
    local theme = (p.theme and tn.Themes[p.theme]) and p.theme or "Dark"
    local accent = tn.DefaultAccent
    if type(p.accent) == "string" then
        local ok, c = pcall(Color3.fromHex, p.accent)
        if ok then accent = c end
    end
    local scale = type(p.scale) == "number" and math.clamp(math.floor(p.scale + 0.5), 70, 120) or math.floor(tn.UserScale * 100 + 0.5)
    local watermark = p.watermark ~= false
    local ready = false

    local function save()
        if ready then writePrefs({ theme = theme, accent = accent:ToHex(), scale = scale, watermark = watermark }) end
    end

    local drop = box:AddDropdown(nil, { Text = "Theme", Values = presets, Default = theme, AllowNull = false, Callback = function(v)
        if v and tn.Themes[v] then
            theme = v
            tn:SetTheme(tn.Themes[v])
            save()
        end
    end })
    local label = box:AddLabel("Accent")
    label:AddColorPicker(nil, { Default = accent, Title = "Accent", Callback = function(c)
        accent = c
        tn:SetTheme({ Accent = c })
        save()
    end })
    local picker = label.Addons[#label.Addons]
    local slider = box:AddSlider(nil, { Text = "UI Scale", Min = 70, Max = 120, Default = scale, Rounding = 0, Suffix = "%", Callback = function(v)
        scale = v
        tn.UserScale = v / 100
        if tn._fit then tn._fit() end
        save()
    end })
    box:AddToggle(nil, { Text = "Watermark", Default = watermark, Tooltip = "Name, FPS, ping and time (top left).", Callback = function(v)
        watermark = v
        if tn.Watermark then tn.Watermark.Visible = v end
        save()
    end })
    box:AddButton("Reset Theme", function()
        drop:SetValue("Dark")
        picker:SetValueRGB(tn.DefaultAccent)
        slider:SetValue(111)
    end)

    tn:SetTheme(tn.Themes[theme])
    tn:SetTheme({ Accent = accent })
    tn.UserScale = scale / 100
    if tn._fit then tn._fit() end
    if tn.Watermark then tn.Watermark.Visible = watermark end
    ready = true
end

function ThemeManager:CreateGroupBox(tab)
    return tab:AddLeftTabbox()
end

function ThemeManager:ApplyToGroupbox(groupbox)
    self:CreateThemeManager(groupbox)
end

function ThemeManager:ApplyToTab(tab)
    local L = Lib()
    local opts = genv.Options or {}
    if not opts.MenuKeybind then
        self:BuildMenuTab(tab:AddLeftGroupbox("Menu"))
    end
    self:CreateThemeManager(tab:AddRightGroupbox("Theme"))
end

function ThemeManager:ApplyToWindow(window)
    self:ApplyToTab(window:AddTab("settings"))
end

function ThemeManager:BuildMenuTab(box)
    local L = Lib()
    if not L then return end
    local opts = genv.Options or {}
    if not opts.MenuKeybind then
        box:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu bind", Modes = { "Toggle" } })
        L.ToggleKeybind = opts.MenuKeybind
    end
    box:AddToggle(nil, { Text = "Keybind List", Default = L.KeypickerListVisible == true, Callback = function(v)
        L.KeypickerListVisible = v
        L:UpdateKeybindFrame()
    end })
end

function ThemeManager:BuildNotificationsTab(box)
    local tn = TN()
    local L = Lib()
    if not tn then return end
    box:AddToggle(nil, { Text = "Notifications", Default = tn.NotificationsEnabled ~= false, Callback = function(v)
        tn.NotificationsEnabled = v
    end })
    box:AddButton("Send notification", function()
        if L then L:Notify("This is a test notification", 3) end
    end)
end

function ThemeManager:BuildBackgroundTab(box)
    box:AddLabel("The Network draws no background effects.", true)
end

genv.ThemeManager = ThemeManager
return ThemeManager
]=]
NETWORK_SAVE_SOURCE = [=[
local HttpService = (cloneref or function(o) return o end)(game:GetService('HttpService'));

local SaveManager = {};

do
	SaveManager.Folder = '';
	SaveManager.Ignore = {};
	SaveManager.Library = nil;

	SaveManager.Parser = {
		Toggle = {
			Save = function(Idx, Object)
				return { type = 'Toggle', idx = Idx, value = Object.Value };
			end;
			Load = function(Idx, Data)
				if Toggles[Idx] then
					Toggles[Idx]:SetValue(Data.value);
				end;
			end;
		};
		Slider = {
			Save = function(Idx, Object)
				return { type = 'Slider', idx = Idx, value = tostring(Object.Value) };
			end;
			Load = function(Idx, Data)
				if Options[Idx] then
					Options[Idx]:SetValue(Data.value);
				end;
			end;
		};
		Dropdown = {
			Save = function(Idx, Object)
				return { type = 'Dropdown', idx = Idx, value = Object.Value, mutli = Object.Multi };
			end;
			Load = function(Idx, Data)
				if Options[Idx] then
					Options[Idx]:SetValue(Data.value);
				end;
			end;
		};
		ColorPicker = {
			Save = function(Idx, Object)
				return { type = 'ColorPicker', idx = Idx, value = Object.Value:ToHex(), transparency = Object.Transparency };
			end;
			Load = function(Idx, Data)
				if Options[Idx] then
					Options[Idx]:SetValueRGB(Color3.fromHex(Data.value), Data.transparency);
				end;
			end;
		};
		KeyPicker = {
			Save = function(Idx, Object)
				return { type = 'KeyPicker', idx = Idx, mode = Object.Mode, key = Object.Value };
			end;
			Load = function(Idx, Data)
				if Options[Idx] then
					Options[Idx]:SetValue({ Data.key, Data.mode });
				end;
			end;
		};
		Input = {
			Save = function(Idx, Object)
				return { type = 'Input', idx = Idx, text = Object.Value };
			end;
			Load = function(Idx, Data)
				if Options[Idx] and type(Data.text) == 'string' then
					Options[Idx]:SetValue(Data.text);
				end;
			end;
		};
	};

	function SaveManager:SetLibrary(Library)
		self.Library = Library;
	end;

	function SaveManager:SetFolder(Folder)
		self.Folder = Folder;
		self:BuildFolderTree();
	end;

	function SaveManager:BuildFolderTree()
		local Paths = {
			self.Folder,
			self.Folder .. '/settings',
			self.Folder .. '/themes',
		};

		for Index = 1, #Paths do
			local Path = Paths[Index];

			if not isfolder(Path) then
				makefolder(Path);
			end;
		end;
	end;

	function SaveManager:CheckFolderTree()
		if not isfolder(self.Folder) then
			self:BuildFolderTree();
			task.wait();
		end;
	end;

	function SaveManager:SetIgnoreIndexes(List)
		for _, Key in next, List do
			self.Ignore[Key] = true;
		end;
	end;

	function SaveManager:IgnoreThemeSettings()
		self:SetIgnoreIndexes({
			'ThemeManager_ThemeList',
			'ThemeManager_CustomThemeList',
			'ThemeManager_CustomThemeName',

			'FontColor', 'MainColor', 'AccentColor',
			'BackgroundColor', 'OutlineColor', 'RiskColor',

			'Background_Color', 'Background_Transparency', 'Background_Blur',
			'Background_Contrast', 'Background_Saturation', 'Background_Brightness',

			-- Menu / Notifications: theme-managed, so kept out of configs.
			'KeybindMenu', 'KeybindMenuTransparency', 'KeybindMenuMode',
			'NotificationClips', 'NotificationClipsDistance',
			'NotificationPositionX', 'NotificationPositionY', 'NotificationTransparency',
			'NotificationAlignment', 'NotificationBarSide', 'NotificationSortOrder',
		});
	end;

	-- NoWrite: return the encoded config instead of writing it to disk.
	function SaveManager:Save(Name, NoWrite)
		if not Name then
			return false, 'no config file is selected';
		end;

		self:CheckFolderTree();

		local File = self.Folder .. '/settings/' .. Name .. '.json';
		local Data = { objects = {} };

		for Idx, Object in next, Toggles do
			if self.Ignore[Idx] then
				continue;
			end;

			table.insert(Data.objects, self.Parser[Object.Type].Save(Idx, Object));
		end;

		for Idx, Object in next, Options do
			if not self.Parser[Object.Type] then
				continue;
			end;

			if self.Ignore[Idx] then
				continue;
			end;

			table.insert(Data.objects, self.Parser[Object.Type].Save(Idx, Object));
		end;

		local Success, Encoded = pcall(HttpService.JSONEncode, HttpService, Data);

		if not Success then
			return false, 'failed to encode data';
		end;

		if not NoWrite then
			writefile(File, Encoded);
		end;

		return true, Encoded;
	end;

	-- Name may be a config name, or an already-decoded config table.
	function SaveManager:Load(Name)
		if not Name then
			return false, 'no config file is selected';
		end;

		if type(Name) == 'table' then
			for _, Object in next, Name.objects do
				if self.Parser[Object.type] then
					task.spawn(function()
						self.Parser[Object.type].Load(Object.idx, Object);
					end);
				end;
			end;

			return true;
		end;

		self:CheckFolderTree();

		local File = self.Folder .. '/settings/' .. Name .. '.json';

		if not isfile(File) then
			return false, 'invalid file';
		end;

		local Success, Decoded = pcall(HttpService.JSONDecode, HttpService, readfile(File));

		if not Success then
			return false, 'decode error';
		end;

		for _, Object in next, Decoded.objects do
			if self.Parser[Object.type] then
				task.spawn(function()
					self.Parser[Object.type].Load(Object.idx, Object);
				end);
			end;
		end;

		return true;
	end;

	function SaveManager:Delete(Name)
		if not Name then
			return false, 'no config file is selected';
		end;

		local File = self.Folder .. '/settings/' .. Name .. '.json';

		if not isfile(File) then
			return false, 'invalid file';
		end;

		local Success = pcall(delfile, File);

		if not Success then
			return false, 'delete file error';
		end;

		return true;
	end;

	function SaveManager:RefreshConfigList()
		local Files = listfiles(self.Folder .. '/settings');
		local List = {};

		for Index = 1, #Files do
			local Path = Files[Index];

			if Path:sub(-5) == '.json' then
				-- Walk back from the extension to the last separator to get the
				-- bare config name, without assuming a path separator.
				local Start = Path:find('.json', 1, true);
				local Finish = Start;
				local Char = Path:sub(Start, Start);

				while Char ~= '/' and Char ~= '\\' and Char ~= '' do
					Start = Start - 1;
					Char = Path:sub(Start, Start);
				end;

				if Char == '/' or Char == '\\' then
					table.insert(List, Path:sub(Start + 1, Finish - 1));
				end;
			end;
		end;

		return List;
	end;

	function SaveManager:SaveAutoloadConfig(Name)
		self:CheckFolderTree();
		writefile(self.Folder .. '/settings/autoload.txt', Name);
	end;

	function SaveManager:LoadAutoloadConfig()
		self:CheckFolderTree();

		if isfile(self.Folder .. '/settings/autoload.txt') then
			local Name = readfile(self.Folder .. '/settings/autoload.txt');
			local Success, Err = self:Load(Name);

			if not Success then
				return self.Library:Notify('Failed to load autoload config: ' .. Err);
			end;

			if not SILENT then
				self.Library:Notify(string.format('Auto loaded config %q', Name));
			end;
		end;
	end;

	-- Creates (or reuses) a dedicated lowercase 'settings' tab on the window and
	-- builds the config section there, so it never lands in the user's own tabs.
	function SaveManager:BuildConfigTab(Window)
		assert(self.Library, 'Must set SaveManager.Library first!');
		self:BuildConfigSection(Window:AddTab('settings'));
	end;

	function SaveManager:BuildConfigSection(Tab)
		assert(self.Library, 'Must set SaveManager.Library first!');

		local Section = Tab:AddRightGroupbox('Configuration');

		Section:AddInput('SaveManager_ConfigName', { Text = 'Config name' });
		Section:AddDropdown('SaveManager_ConfigList', { Text = 'Config list', Values = self:RefreshConfigList(), AllowNull = true });

		Section:AddDivider();

		Section:AddButton('Create config', function()
			local Name = Options.SaveManager_ConfigName.Value;

			if Name:gsub(' ', '') == '' then
				return self.Library:Notify('Invalid config name (empty)', 2);
			end;

			local Success, Err = self:Save(Name);

			if not Success then
				return self.Library:Notify('Failed to save config: ' .. Err);
			end;

			self.Library:Notify(string.format('Created config %q', Name));

			Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList());
			Options.SaveManager_ConfigList:SetValue(nil);
		end):AddButton('Load config', function()
			local Name = Options.SaveManager_ConfigList.Value;

			local Success, Err = self:Load(Name);

			if not Success then
				return self.Library:Notify('Failed to load config: ' .. Err);
			end;

			self.Library:Notify(string.format('Loaded config %q', Name));
		end);

		Section:AddButton('Overwrite config', function()
			local Name = Options.SaveManager_ConfigList.Value;

			local Success, Err = self:Save(Name);

			if not Success then
				return self.Library:Notify('Failed to overwrite config: ' .. Err);
			end;

			self.Library:Notify(string.format('Overwrote config %q', Name));
		end):AddButton('Delete config', function()
			local Name = Options.SaveManager_ConfigList.Value;

			local Success, Err = self:Delete(Name);

			if not Success then
				return self.Library:Notify('Failed to delete config: ' .. Err);
			end;

			self.Library:Notify(string.format('Deleted config %q', Name));

			Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList());
			Options.SaveManager_ConfigList:SetValue(nil);
		end);

		Section:AddButton('Refresh config list', function()
			Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList());
			Options.SaveManager_ConfigList:SetValue(nil);
		end);

		Section:AddButton('Set as autoload', function()
			local Name = Options.SaveManager_ConfigList.Value;

			if not Name then
				return self.Library:Notify('No config selected');
			end;

			self:SaveAutoloadConfig(Name);
			SaveManager.AutoloadLabel:SetText('Current autoload config: ' .. Name);
			self.Library:Notify(string.format('Set %q to auto load', Name));
		end);

		SaveManager.AutoloadLabel = Section:AddLabel('Current autoload config: none', true);

		if isfile(self.Folder .. '/settings/autoload.txt') then
			local Name = readfile(self.Folder .. '/settings/autoload.txt');
			SaveManager.AutoloadLabel:SetText('Current autoload config: ' .. Name);
		end;

		self:SetIgnoreIndexes({ 'SaveManager_ConfigList', 'SaveManager_ConfigName' });
	end;
end;

getgenv().SaveManager = SaveManager;

return SaveManager;
]=]
-- network (DOORS) core: services, the menu window, prefs / notify / unload, then (in a DOORS run) the game state every
-- part builds on: floor flags, paths, character refs, room tracking, room-instance watchers, prompts, entities, the
-- namecall hook and the ESP layer. The parts after this file are functions in the same chunk: they read these locals.
local genv = getgenv and getgenv() or _G
local cloneref = cloneref or function(o) return o end

--[[ services ]]
local Services = {
	players = cloneref(game:GetService("Players")),
	run_service = cloneref(game:GetService("RunService")),
	replicated_storage = cloneref(game:GetService("ReplicatedStorage")),
	user_input = cloneref(game:GetService("UserInputService")),
	lighting = cloneref(game:GetService("Lighting")),
	http = cloneref(game:GetService("HttpService")),
	text_chat = cloneref(game:GetService("TextChatService")),
	collection = cloneref(game:GetService("CollectionService")),
	pathfinding = cloneref(game:GetService("PathfindingService")),
	core_gui = cloneref(game:GetService("CoreGui")),
	sound = cloneref(game:GetService("SoundService")),
	proximity_prompt = cloneref(game:GetService("ProximityPromptService")),
	virtual_input = cloneref(game:GetService("VirtualInputManager")),
}
local local_player = Services.players.LocalPlayer
local FOLDER = "NetworkDoors"
local LOBBY_PLACE = 6516141723
local is_lobby = game.PlaceId == LOBBY_PLACE

-- executor functions some features need: a feature whose function is missing is not built
local support = {
	hook = hookmetamethod ~= nil and getnamecallmethod ~= nil,
	prompt = fireproximityprompt ~= nil,
	touch = firetouchinterest ~= nil,
	replicate = replicatesignal ~= nil,
	connections = getconnections ~= nil,
	network_owner = isnetworkowner ~= nil,
	queue_teleport = queue_on_teleport ~= nil,
	drawing = Drawing ~= nil,
}

if not game:IsLoaded() then
	game.Loaded:Wait()
end

--[[ library ]]
if type(genv.NetworkDoorsUnload) == "function" then
	pcall(genv.NetworkDoorsUnload)
end
local Library, ThemeManager, SaveManager
do
	-- the menu parents into CoreGui / gethui: load it at identity 8, then give the thread its identity back
	local identity = getthreadidentity and getthreadidentity()
	if setthreadidentity then
		pcall(setthreadidentity, 8)
	end
	local ok, err = pcall(function()
		Library = assert(loadstring(NETWORK_LINORIA_SOURCE, "=network.Linoria"))()
		ThemeManager = assert(loadstring(NETWORK_THEME_SOURCE, "=network.ThemeManager"))()
		SaveManager = assert(loadstring(NETWORK_SAVE_SOURCE, "=network.SaveManager"))()
	end)
	if identity and setthreadidentity then
		pcall(setthreadidentity, identity)
	end
	assert(ok, err)
end
local Toggles, Options = genv.Toggles, genv.Options

local prefs = { menu_keybind = "RightShift", auto_show = true, show_notification = true, show_keybind_states = false,
	load_config_name = "Default", auto_load_config = true, auto_save_config = true }
pcall(function()
	for k, v in Services.http:JSONDecode(readfile(FOLDER .. "/ui.json")) do
		if prefs[k] ~= nil and type(v) == type(prefs[k]) then
			prefs[k] = v
		end
	end
end)
local function save_prefs()
	pcall(function()
		if not isfolder(FOLDER) then
			makefolder(FOLDER)
		end
		writefile(FOLDER .. "/ui.json", Services.http:JSONEncode(prefs))
	end)
end

-- menu chrome: notifications top right, nothing in Lighting, a failing callback says so
Library.NotifyOnError = true
Library.Background.Blur = 0
Library.Background.Contrast, Library.Background.Saturation, Library.Background.Brightness = 0, 0, 0
Library.KeypickerListVisible = prefs.show_keybind_states
Library.NotificationStyle.Clips = true
Library.NotificationStyle.ClipsDistance = 1000
Library.NotificationStyle.PositionX = 0.99
Library.NotificationStyle.PositionY = 0.03
Library.NotificationStyle.Anchor = "Right"
Library:UpdateNotifications()

local function notify(text, time)
	if prefs.show_notification and not Library.Unloaded then
		Library:Notify(text, time or 5)
	end
end

local window = Library:CreateWindow({ Title = "network", Version = "DOORS", Center = true, AutoShow = false })
local tabs = {}
for _, name in is_lobby and { "lobby", "settings" } or { "main", "exploits", "visuals", "floor", "settings" } do
	tabs[name] = window:AddTab(name)
end

-- unload: every on toggle is turned off first (a feature's off path is its cleanup), then the unload hooks, then the menu
local unload_hooks, raw_unload = {}, Library.Unload
function Library.OnUnload(_, f)
	table.insert(unload_hooks, f)
end
function Library.Unload()
	if Library.Unloaded then
		return
	end
	Library.Unloaded = true
	for _, t in Toggles do
		if t.Type == "Toggle" and t.Value then
			pcall(t.SetValue, t, false)
		end
	end
	for _, f in unload_hooks do
		pcall(f)
	end
	raw_unload(Library)
end
genv.NetworkDoorsUnload = function()
	Library:Unload()
end
genv.NetworkDoors = { Library = Library }

-- a part that errors is reported; the others still load
local function load_part(name, f)
	local ok, err = pcall(f)
	if not ok then
		warn("[network] " .. name .. ": " .. tostring(err))
		notify("network: " .. name .. " failed to load", 8)
	end
end

-- connect once, disconnect on unload
local function signal(conn)
	Library:GiveSignal(conn)
	return conn
end

local esp_parent = gethui and gethui() or Services.core_gui

--[[ game state ]]
local floor = {}
local game_data, latest_room, current_rooms, remotes, main_ui, main_game, floor_replicated, entity_modules
local main_game_src -- require(Main_Game) when the executor can: camera / item / crouch internals
local character, humanoid, root_part, collision, collision_part
local character_hooks = {}
local alive = local_player:GetAttribute("Alive") ~= false
local current_room = 0
local room_hooks, latest_hooks = {}, {}
local watchers, tracked = {}, {}
local prompts, prompt_hooks = {}, {}
local entity_hooks = {}
local watching = false
local ac_bypassed = false -- set by a floor's anticheat bypass (Mines ladder, Archives chair): movement checks relax
local bypass_paused = false -- a teleport sequence (Beat Door 200) holds main's speed bypass meanwhile

-- model name -> name shown in notifications / ESP. Moving entities spawn in workspace, side entities in rooms.
local entity_names = {
	RushMoving = "Rush", AmbushMoving = "Ambush", GlitchRush = "Glitch Rush", GlitchAmbush = "Glitch Ambush",
	BackdoorRush = "Blitz", Eyes = "Eyes", Lookman = "Lookman", BackdoorLookman = "Lookman", Dread = "Dread",
	A60 = "A-60", A120 = "A-120", SallyMoving = "Sally", GloombatSwarm = "Gloombat Swarm", MonumentEntity = "Monument",
	BashMoving = "Bash", Scribbles = "Scribbles", Drones = "Drones", DronesStampede = "Stampede of Drones",
	TellerRig = "Teller", HonchoRig = "Honcho", Creak = "Creak", ["Creak-HALLOWEEN26"] = "Creak", NoiseModel = "Noise",
	StemsEntity = "Stem", JeffTheKiller = "Jeff The Killer", Drakobloxxer = "Drakobloxxer", Socker = "Socker",
	CustomEntity = "Custom Entity", SeekMoving = "Seek", SeekMovingNewClone = "Seek",
}
local side_entity_names = {
	FigureRig = "Figure", FigureRagdoll = "Figure", GiggleCeiling = "Giggle", Snare = "Snare", MouseHole = "Louie",
	Groundskeeper = "Groundskeeper", LiveEntityBramble = "Bramble", HideEntityOnSpot = "Hide", GloomPile = "Gloombat Pile",
	MandrakeLive = "Mandrake",
}

local function room_model(n)
	return current_rooms:FindFirstChild(tostring(n))
end

local function on_character(f)
	table.insert(character_hooks, f)
	if character then
		task.spawn(f, character)
	end
end

-- f(instance) for every instance named `name` in CurrentRooms, now and later; tracked[name] = the live ones
local function watch(name, f)
	local set = tracked[name]
	if not set then
		set = {}
		tracked[name] = set
		watchers[name] = {}
		if watching then
			for _, d in current_rooms:GetDescendants() do
				if d.Name == name then
					set[d] = true
				end
			end
		end
	end
	table.insert(watchers[name], f)
	for d in set do
		task.spawn(f, d)
	end
end

-- iterate the live instances of a watched name (destroyed ones drop out)
local function each(name)
	local set = tracked[name] or {}
	return function(_, last)
		local d = next(set, last)
		while d and not d.Parent do
			set[d] = nil
			d = next(set, d)
		end
		return d
	end, nil, nil
end

local function on_prompt(f)
	table.insert(prompt_hooks, f)
	for p in prompts do
		task.spawn(f, p)
	end
end

local function on_entity(f)
	table.insert(entity_hooks, f)
end

local function entity_added(child)
	local shown = entity_names[child.Name]
	if shown then
		for _, f in entity_hooks do
			task.spawn(f, child, shown)
		end
	end
end

local function distance(inst)
	if not root_part then
		return math.huge
	end
	local pos = inst:IsA("Model") and inst:GetPivot().Position or inst.Position
	return (pos - root_part.Position).Magnitude
end

local function fire_prompt(prompt)
	if fireproximityprompt then
		fireproximityprompt(prompt)
	else
		prompt:InputHoldBegin()
		task.wait(prompt.HoldDuration)
		prompt:InputHoldEnd()
	end
end

-- the instance an ESP / distance check points at
local function main_part(inst)
	if inst:IsA("BasePart") then
		return inst
	end
	return inst:IsA("Model") and inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true)
end

--[[ esp ]]
-- one Highlight + one BillboardGui per object; kinds carry a colour; one 10 Hz loop updates distance text and drops
-- destroyed objects, tracers redraw per frame only while they are on
local esp_objects = {}
local esp_colors = {}
local esp_settings = { distance = true, fill = 0.75, outline = 0, text_size = 16, rainbow = false, tracers = false,
	tracer_origin = "Bottom" }
local esp_folder = Instance.new("Folder")
esp_folder.Name = "\0"
esp_folder.Parent = esp_parent
local esp_loop, tracer_loop

local function esp_paint(entry)
	local color = esp_settings.rainbow and Color3.fromHSV(os.clock() % 5 / 5, 0.8, 1) or esp_colors[entry.kind] or Color3.new(1, 1, 1)
	entry.highlight.FillColor = color
	entry.highlight.OutlineColor = color
	entry.label.TextColor3 = color
	if entry.line then
		entry.line.Color = color
	end
end

local function esp_remove(inst)
	local entry = esp_objects[inst]
	if not entry then
		return
	end
	esp_objects[inst] = nil
	entry.highlight:Destroy()
	entry.billboard:Destroy()
	if entry.line then
		entry.line:Remove()
	end
end

local function esp_tick()
	local origin = root_part and root_part.Position
	for inst, entry in esp_objects do
		-- some models leave by going back to ReplicatedStorage, not by Destroy
		if not inst:IsDescendantOf(workspace) then
			esp_remove(inst)
		elseif esp_settings.distance and origin and entry.part.Parent then
			entry.label.Text = string.format("%s\n[%d]", entry.text, (entry.part.Position - origin).Magnitude)
		end
		if esp_settings.rainbow then
			esp_paint(entry)
		end
	end
end

local function esp_tracers()
	local camera = workspace.CurrentCamera
	local size = camera.ViewportSize
	local origin = esp_settings.tracer_origin == "Top" and Vector2.new(size.X / 2, 0)
		or esp_settings.tracer_origin == "Center" and size / 2
		or esp_settings.tracer_origin == "Mouse" and Services.user_input:GetMouseLocation()
		or Vector2.new(size.X / 2, size.Y)
	for _, entry in esp_objects do
		local line = entry.line
		if not line then
			line = Drawing.new("Line")
			line.Thickness = 1
			entry.line = line
			esp_paint(entry)
		end
		local pos, on_screen = camera:WorldToViewportPoint(entry.part.Position)
		line.Visible = on_screen
		if on_screen then
			line.From = origin
			line.To = Vector2.new(pos.X, pos.Y)
		end
	end
end

local function esp_refresh()
	if next(esp_objects) and not esp_loop then
		esp_loop = task.spawn(function()
			while true do
				esp_tick()
				task.wait(0.1)
			end
		end)
	elseif not next(esp_objects) and esp_loop then
		task.cancel(esp_loop)
		esp_loop = nil
	end
	local want = esp_settings.tracers and support.drawing and next(esp_objects) ~= nil
	if want and not tracer_loop then
		tracer_loop = Services.run_service.RenderStepped:Connect(esp_tracers)
	elseif not want and tracer_loop then
		tracer_loop:Disconnect()
		tracer_loop = nil
		for _, entry in esp_objects do
			if entry.line then
				entry.line:Remove()
				entry.line = nil
			end
		end
	end
end

local function esp_add(inst, kind, text)
	if esp_objects[inst] then
		return
	end
	local part = main_part(inst)
	if not part then
		return
	end
	local highlight = Instance.new("Highlight")
	highlight.Adornee = inst
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.FillTransparency = esp_settings.fill
	highlight.OutlineTransparency = esp_settings.outline
	highlight.Parent = esp_folder
	local billboard = Instance.new("BillboardGui")
	billboard.Adornee = part
	billboard.AlwaysOnTop = true
	billboard.Size = UDim2.fromOffset(200, 50)
	billboard.Parent = esp_folder
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(1, 1)
	label.Font = Enum.Font.Oswald
	label.TextSize = esp_settings.text_size
	label.TextStrokeTransparency = 0
	label.Text = text
	label.Parent = billboard
	local entry = { kind = kind, text = text, part = part, highlight = highlight, billboard = billboard, label = label }
	esp_objects[inst] = entry
	esp_paint(entry)
	esp_refresh()
end

-- drop every object of a kind (toggle off)
local function esp_clear(kind)
	for inst, entry in esp_objects do
		if entry.kind == kind then
			esp_remove(inst)
		end
	end
	esp_refresh()
end

local function esp_color(kind, color)
	esp_colors[kind] = color
	for _, entry in esp_objects do
		if entry.kind == kind then
			esp_paint(entry)
		end
	end
end

-- after an ESP settings change
local function esp_restyle()
	for _, entry in esp_objects do
		entry.highlight.FillTransparency = esp_settings.fill
		entry.highlight.OutlineTransparency = esp_settings.outline
		entry.label.TextSize = esp_settings.text_size
		if not esp_settings.distance then
			entry.label.Text = entry.text
		end
		esp_paint(entry)
	end
	esp_refresh()
end

Library:OnUnload(function()
	for inst in esp_objects do
		esp_remove(inst)
	end
	esp_refresh()
	esp_folder:Destroy()
end)

-- ESP kinds: parts feed the instances of a kind with esp_track; the kind's toggle (Toggles[kind .. "ESP"]) decides
-- whether they show. esp_toggle builds that toggle + its colour picker in a box (the Visuals ESP tab: boxes.esp).
-- Room-bound targets (esp_track(..., true)) only show while you are in their room.
-- (instance sets are plain tables: Roblox can drop a live Instance key from a weak table; prune() clears the gone ones)
local esp_sources = {}
local esp_room = {}
local boxes = {} -- groupboxes parts share (boxes.esp = Visuals ESP tab)

local function room_of(inst)
	local node = inst
	while node and node.Parent ~= current_rooms do
		node = node.Parent
	end
	return node and tonumber(node.Name)
end

local function esp_visible(inst)
	local room = esp_room[inst]
	return room == nil or room == current_room
end

local function esp_track(kind, inst, text, room_bound)
	local set = esp_sources[kind]
	if not set then
		set = {}
		esp_sources[kind] = set
	end
	set[inst] = text
	if room_bound then
		esp_room[inst] = room_of(inst)
	end
	local t = Toggles[kind .. "ESP"]
	if t and t.Value and esp_visible(inst) then
		esp_add(inst, kind, text)
	end
end

local function esp_untrack(kind, inst)
	if esp_sources[kind] then
		esp_sources[kind][inst] = nil
	end
	esp_remove(inst)
end

local function esp_toggle(box, kind, label, color, default)
	esp_colors[kind] = color
	esp_sources[kind] = esp_sources[kind] or {}
	local t = box:AddToggle(kind .. "ESP", { Text = label, Default = default == true, Callback = function(on)
		if on then
			for inst, text in esp_sources[kind] do
				if inst.Parent and esp_visible(inst) then
					esp_add(inst, kind, text)
				end
			end
		else
			esp_clear(kind)
		end
	end })
	t:AddColorPicker(kind .. "ESPColor", { Default = color, Callback = function(c)
		esp_color(kind, c)
	end })
	return t
end

-- the game finds entity modules / effect modules / damage remotes by name. swap(folder, name, true): the real one
-- becomes "__<name>" and a stand-in takes its name (a clone of the harmless GetPlatform module, or an empty remote), so
-- the game runs the stand-in. swap(..., false): stand-in gone, real name back.
local stand_in
local function swap(folder, name, on)
	if not folder then
		return
	end
	local real, fake = folder:FindFirstChild("__" .. name), nil
	for _, c in folder:GetChildren() do
		if c.Name == name then
			if c:GetAttribute("network_fake") then
				fake = c
			else
				real = real or c
			end
		end
	end
	if not real then
		return
	end
	if on then
		real.Name = "__" .. name
		if not fake then
			fake = real:IsA("ModuleScript") and stand_in and stand_in:Clone()
				or real:IsA("RemoteEvent") and Instance.new("RemoteEvent")
				or real:IsA("RemoteFunction") and Instance.new("RemoteFunction")
			if fake then
				fake.Name = name
				fake:SetAttribute("network_fake", true)
				fake.Parent = folder
			end
		end
	else
		if fake then
			fake:Destroy()
		end
		real.Name = name
	end
end

if not is_lobby then
	game_data = Services.replicated_storage:WaitForChild("GameData")
	latest_room = game_data:WaitForChild("LatestRoom")
	current_rooms = workspace:WaitForChild("CurrentRooms")

	local name = game_data:WaitForChild("Floor").Value
	local specific = game_data:FindFirstChild("FloorSpecific")
	specific = specific and specific.Value or ""
	floor.name = name
	floor.hotel_minus = game.PlaceId == 110258689672367
	floor.fools = name == "Fools" or game.PlaceId == 10549820578
	floor.hotel = name == "Hotel" and not floor.fools
	floor.mines = name == "Mines"
	floor.backdoor = name == "Backdoor"
	floor.rooms = name == "Rooms"
	floor.outdoors = name == "Garden"
	floor.archives = name == "Archives"
	floor.stairwell = name == "Stairwell"
	floor.candy_vault = name == "CandyVault"
	floor.trick_or_treat = name == "Halloween25"
	floor.fools26 = name == "Fools26"
	floor.retro = name == "Retro"
	floor.party = name == "Party"
	floor.endless = name == "Endless"
	floor.specific = specific
	floor.daily = specific:match("^Daily_") ~= nil
	floor.workshop = name == "Ripple" and specific == "CringlesWorkshop"
	floor.main = floor.hotel and not floor.hotel_minus or floor.mines
	floor.hiding_spot = floor.rooms and "Locker" or floor.mines and "Locker" or floor.outdoors and "Toolshed" or "Closet"

	remotes = Services.replicated_storage:FindFirstChild("RemotesFolder") or Services.replicated_storage:FindFirstChild("EntityInfo")
		or Services.replicated_storage:FindFirstChild("Bricks") or Services.replicated_storage:WaitForChild("RemotesFolder")
	floor_replicated = Services.replicated_storage:FindFirstChild("FloorReplicated")
	local modules_client = Services.replicated_storage:FindFirstChild("ModulesClient")
	entity_modules = modules_client and modules_client:FindFirstChild("EntityModules")
	stand_in = modules_client and modules_client:FindFirstChild("GetPlatform")
	-- MainUI is put in again when you respawn: keep main_ui / main_game / main_game_src on the live one
	local function set_main_ui(ui)
		main_ui = ui
		main_game = ui:WaitForChild("Initiator"):WaitForChild("Main_Game")
		local ok, src = pcall(require, main_game)
		main_game_src = ok and type(src) == "table" and src or nil
	end
	local player_gui = local_player:WaitForChild("PlayerGui")
	set_main_ui(player_gui:WaitForChild("MainUI"))
	signal(player_gui.ChildAdded:Connect(function(ui)
		if ui.Name == "MainUI" and ui ~= main_ui then
			set_main_ui(ui)
		end
	end))

	current_room = tonumber(local_player:GetAttribute("CurrentRoom")) or latest_room.Value

	local function set_character(c)
		character = c
		humanoid = c:WaitForChild("Humanoid", 10)
		root_part = c:WaitForChild("HumanoidRootPart", 10)
		collision = c:WaitForChild("Collision", 10)
		collision_part = c:FindFirstChild("CollisionPart")
		for _, f in character_hooks do
			task.spawn(f, c)
		end
	end
	if local_player.Character then
		task.spawn(set_character, local_player.Character)
	end
	signal(local_player.CharacterAdded:Connect(set_character))
	signal(local_player:GetAttributeChangedSignal("Alive"):Connect(function()
		alive = local_player:GetAttribute("Alive") ~= false
	end))
	signal(local_player:GetAttributeChangedSignal("CurrentRoom"):Connect(function()
		current_room = tonumber(local_player:GetAttribute("CurrentRoom")) or current_room
		-- room-bound ESP follows you into the new room
		for kind, set in esp_sources do
			local t = Toggles[kind .. "ESP"]
			if t and t.Value then
				for inst, text in set do
					if esp_room[inst] ~= nil then
						if esp_room[inst] == current_room and inst.Parent then
							esp_add(inst, kind, text)
						else
							esp_remove(inst)
						end
					end
				end
			end
		end
		esp_refresh()
		for _, f in room_hooks do
			task.spawn(f, current_room)
		end
	end))
	signal(latest_room.Changed:Connect(function(n)
		for _, f in latest_hooks do
			task.spawn(f, n)
		end
	end))

	-- entities spawn in workspace, or in workspace.LiveEntities (Stairwell / Candy Vault / Archives)
	signal(workspace.ChildAdded:Connect(function(child)
		entity_added(child)
		if child.Name == "LiveEntities" then
			signal(child.ChildAdded:Connect(entity_added))
		end
	end))
	local live = workspace:FindFirstChild("LiveEntities")
	if live then
		signal(live.ChildAdded:Connect(entity_added))
	end

	-- namecall hook: one, installed once; every check reads its toggle (floor-only toggles may not exist)
	if support.hook then
		local old
		old = hookmetamethod(game, "__namecall", (newcclosure or function(f)
			return f
		end)(function(self, ...)
			local method = getnamecallmethod()
			if method ~= "FireServer" and method ~= "Destroy" or Library.Unloaded then
				return old(self, ...)
			end
			local name = self.Name
			if method == "Destroy" then
				if name == "RunnerNodes" or name == "PathfindingNodes" or name == "PathLights" then
					local t = Toggles.AutoRooms
					if t and t.Value then
						return
					end
				end
				return old(self, ...)
			end
			if name == "ClutchHeartbeat" or name == "HideMonster" or name == "StopHeartbeat" then
				local t = Toggles.AutoHeartbeat
				if t and t.Value then
					if name ~= "ClutchHeartbeat" then
						return
					end
					local args = table.pack(...)
					args[2] = true
					return old(self, table.unpack(args, 1, math.max(args.n, 2)))
				end
			elseif name == "Crouch" then
				local t = Toggles.AntiHearing
				if t and t.Value then
					local args = table.pack(...)
					args[1] = true
					return old(self, table.unpack(args, 1, math.max(args.n, 1)))
				end
			elseif name == "FireToolProjectile" then
				local fast, accurate = Toggles.FastProjectileThrow, Toggles.AccurateProjectileThrow
				fast, accurate = fast and fast.Value, accurate and accurate.Value
				if fast or accurate then
					local args = table.pack(...)
					if fast then
						args[5] = Options.FastProjectileSpeed.Value
					end
					if accurate then
						local cf = workspace.CurrentCamera.CFrame
						args[3], args[4] = cf.Position, cf.LookVector
					end
					return old(self, table.unpack(args, 1, math.max(args.n, 5)))
				end
			end
			return old(self, ...)
		end))
		Library:OnUnload(function()
			hookmetamethod(game, "__namecall", old)
		end)
	end
end

-- drop instances that left the workspace from every instance set (a room or a drop went away)
local function prune()
	for _, set in tracked do
		for inst in set do
			if not inst:IsDescendantOf(workspace) then
				set[inst] = nil
			end
		end
	end
	for p in prompts do
		if not p:IsDescendantOf(workspace) then
			prompts[p] = nil
		end
	end
	for _, set in esp_sources do
		for inst in set do
			if not inst:IsDescendantOf(workspace) then
				set[inst] = nil
				esp_room[inst] = nil
			end
		end
	end
end

-- after every part registered its watchers: connect the room / drop listeners and scan what is already there, once
local function start_watching()
	if is_lobby or watching then
		return
	end
	watching = true
	local function seen(d)
		if d.ClassName == "ProximityPrompt" then
			prompts[d] = true
			for _, f in prompt_hooks do
				task.spawn(f, d)
			end
			return
		end
		local list = watchers[d.Name]
		if list then
			tracked[d.Name][d] = true
			for _, f in list do
				task.spawn(f, d)
			end
		end
	end
	signal(current_rooms.DescendantAdded:Connect(seen))
	signal(current_rooms.ChildRemoved:Connect(function()
		task.defer(prune)
	end))
	for _, d in current_rooms:GetDescendants() do
		seen(d)
	end
	local drops = workspace:FindFirstChild("Drops")
	if drops then
		signal(drops.DescendantAdded:Connect(seen))
		signal(drops.ChildRemoved:Connect(function()
			task.defer(prune)
		end))
		for _, d in drops:GetDescendants() do
			seen(d)
		end
	end
	for _, child in workspace:GetChildren() do
		entity_added(child)
	end
	local live = workspace:FindFirstChild("LiveEntities")
	for _, child in live and live:GetChildren() or {} do
		entity_added(child)
	end
end
load_part('lobby', function()
-- lobby tab: create elevator (any floor, admin panel), elevator sniper (join whatever elevator a player is in), loop
-- achievements (flex every achievement you own in turn)
if not is_lobby then
	return
end

local lobby_remotes = Services.replicated_storage:WaitForChild("RemotesFolder")
local lobby_elevators = workspace:WaitForChild("Lobby"):WaitForChild("LobbyElevators")

local destinations = { "Hotel", "Mines", "Backdoor", "Rooms", "Garden", "Archives", "Stairwell", "Party", "RetroMode",
	"Fools26", "Halloween25", "BeforePlus", "SuperHardMode" }
local shown = { Hotel = "The Hotel", Mines = "The Mines", Backdoor = "The Backdoor", Rooms = "The Rooms", Garden = "The Outdoors",
	Archives = "The Archives", Stairwell = "The Stairwell", Party = "Battle Mode", RetroMode = "Retro Mode", Fools26 = "Rush Mode",
	Halloween25 = "Halloween", BeforePlus = "Hotel-", SuperHardMode = "Super Hard Mode" }
local by_shown, names = {}, {}
for _, key in destinations do
	by_shown[shown[key]] = key
	table.insert(names, shown[key])
end

local create = tabs.lobby:AddLeftGroupbox("Create Elevator")
create:AddDropdown("CreateElevatorDestination", { Text = "Destination", Values = names, Default = "The Hotel" })
create:AddToggle("CreateElevatorAdminPanel", { Text = "Admin Panel", Default = false })
create:AddButton({ Text = "Create Elevator", DoubleClick = true, Func = function()
	local remote = lobby_remotes:FindFirstChild("CreateElevator")
	local choice = Options.CreateElevatorDestination.Value
	if not (remote and choice) then
		return
	end
	remote:FireServer({ Mods = Toggles.CreateElevatorAdminPanel.Value and { "AdminPanel" } or {}, Settings = {},
		Destination = by_shown[choice], FriendsOnly = false, MaxPlayers = "1" })
	notify("Created " .. choice .. " elevator.", 4)
end })

-- sniper: follow the target into its elevator (InGameElevator attribute on the characters), leave when it leaves
local sniper = tabs.lobby:AddRightGroupbox("Sniper")
local sniper_thread
sniper:AddToggle("ElevatorSniper", { Text = "Elevator Sniper", Default = false, Callback = function(on)
	if on and not sniper_thread then
		sniper_thread = task.spawn(function()
			while true do
				local target = Options.ElevatorSniperTarget.Value
				local them = target and workspace:FindFirstChild(target)
				local me = local_player.Character
				if them and me then
					local theirs, mine = them:GetAttribute("InGameElevator"), me:GetAttribute("InGameElevator")
					if theirs ~= mine then
						if theirs ~= nil then
							local elevator = lobby_elevators:FindFirstChild("LobbyElevator-" .. theirs)
							if not elevator then
								for _, e in lobby_elevators:GetChildren() do
									if e.Name:find(target, 1, true) then
										elevator = e
									end
								end
							end
							if elevator then
								lobby_remotes.ElevatorJoin:FireServer(elevator)
							end
						else
							lobby_remotes.ElevatorExit:FireServer()
						end
					end
				end
				task.wait(0.1)
			end
		end)
	elseif not on and sniper_thread then
		task.cancel(sniper_thread)
		sniper_thread = nil
	end
end })
sniper:AddDropdown("ElevatorSniperTarget", { Text = "Target", SpecialType = "Player", Multi = false })

local other = tabs.lobby:AddRightGroupbox("Other")
local achievements, flex_thread = nil, nil
other:AddToggle("LoopAchievements", { Text = "Loop Achievements", Default = false, Callback = function(on)
	if on and not flex_thread then
		flex_thread = task.spawn(function()
			if not achievements then
				achievements = {}
				for name in lobby_remotes.GetAchievements:InvokeServer() or {} do
					table.insert(achievements, name)
				end
			end
			local i = 0
			while #achievements > 0 do
				i = i % #achievements + 1
				lobby_remotes.FlexAchievement:FireServer(achievements[i])
				task.wait(Options.LoopAchievementsSpeed.Value)
			end
			notify("Loop Achievements: you have no achievements", 4)
			flex_thread = nil
		end)
	elseif not on and flex_thread then
		task.cancel(flex_thread)
		flex_thread = nil
	end
end })
other:AddSlider("LoopAchievementsSpeed", { Text = "Speed", Default = 0.05, Min = 0, Max = 1, Rounding = 2, Compact = true })
end)
load_part('main', function()
-- main tab: movement (speed + speed bypass, jump, slide, no acceleration), character (fly, noclip), interaction (auto /
-- instant interact, interact through walls / distance, door reach, walk through doors, fast closet exit), game
-- buttons, anti AFK, automation (auto heartbeat, auto hide)
if is_lobby then
	return
end

local movement_box = tabs.main:AddLeftTabbox()
local movement = movement_box:AddTab("Movement")
local char_tab = movement_box:AddTab("Character")
local interaction = tabs.main:AddRightGroupbox("Interaction")
local game_box = tabs.main:AddLeftGroupbox("Game")
local automation = tabs.main:AddRightGroupbox("Automation")

local crouch_remote = remotes:FindFirstChild("Crouch")
local max_speed = floor.hotel_minus and 250 or 75

local control_module
pcall(function()
	control_module = require(local_player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
end)

-- camera-relative move direction (the control module gives look-pitch; MoveDirection is flat)
local function move_vector()
	local cf = workspace.CurrentCamera.CFrame
	if control_module then
		local v = control_module:GetMoveVector()
		return cf.LookVector * -v.Z + cf.RightVector * v.X
	end
	return humanoid and humanoid.MoveDirection or Vector3.zero
end

--[[ speed + bypass ]]
local status = movement:AddLabel("Speed Bypass: Disabled", true)
movement:AddSlider("WalkSpeed", { Text = "Walk Speed", Default = 15, Min = 0, Max = max_speed, Rounding = 0, Compact = true })
if floor.mines or floor.daily then
	movement:AddSlider("LadderSpeed", { Text = "Ladder Speed", Default = 15, Min = 0, Max = max_speed, Rounding = 0, Compact = true })
end

local speed_conn
local bypass_thread
local collision_clone

local function make_collision_clone()
	if collision_clone then
		collision_clone:Destroy()
		collision_clone = nil
	end
	if not collision or not character then
		return
	end
	collision_clone = collision:Clone()
	collision_clone.Name = "CollisionClone"
	collision_clone.CanCollide = false
	collision_clone.CanQuery = false
	collision_clone.Massless = true
	collision_clone.Anchored = false
	local crouch = collision_clone:FindFirstChild("CollisionCrouch")
	if crouch then
		crouch:Destroy()
	end
	collision_clone.Parent = character
end

-- the bypass works once the speed is past what the anticheat lets through
local function bypass_needed()
	if bypass_paused then
		return false
	end
	local limit = Toggles.EnableJump and Toggles.EnableJump.Value and 18 or 22
	return Toggles.EnableSpeedHack.Value and Options.WalkSpeed.Value >= limit or Toggles.Fly.Value and Options.FlySpeed.Value >= limit
end

local function set_status(text, color)
	status:SetText(('Speed Bypass: <font color="%s">%s</font>'):format(color, text))
end

local function bypass_loop()
	local crouched = false
	while true do
		local method = Options.SpeedBypassMethod.Value
		local active = alive and bypass_needed()
		if method == "#1" then
			if active then
				crouch_remote:FireServer(true, true)
				crouched = true
			elseif crouched then
				crouch_remote:FireServer(false, false)
				crouched = false
			end
			set_status(active and "Active" or "Idle", active and "rgb(21, 235, 57)" or "rgb(128, 128, 128)")
			task.wait(Options.SpeedBypassModeOneDelay.Value)
		else
			if not (collision_clone and collision_clone.Parent) then
				make_collision_clone()
			end
			if active and collision_clone and root_part then
				if root_part.Anchored then
					collision_clone.Massless = true
					repeat
						task.wait()
					until not root_part or not root_part.Anchored
					task.wait(0.15)
				else
					collision_clone.Massless = not collision_clone.Massless
				end
			elseif collision_clone then
				collision_clone.Massless = true
			end
			set_status(active and "Active" or "Idle", active and "rgb(21, 235, 57)" or "rgb(128, 128, 128)")
			local mode = Options.SpeedBypassMode.Value
			local ok, ping = pcall(local_player.GetNetworkPing, local_player)
			task.wait(mode == "Fixed" and Options.SpeedBypassModeTwoDelay.Value or mode == "Ping Compensation" and 1 / 60 + (ok and ping or 0) * 2.8 or 0.23)
		end
	end
end

-- one bypass thread while speed boost or fly is on
local function bypass_refresh()
	local want = Toggles.EnableSpeedHack.Value or Toggles.Fly.Value
	if want and not bypass_thread then
		bypass_thread = task.spawn(bypass_loop)
	elseif not want and bypass_thread then
		task.cancel(bypass_thread)
		bypass_thread = nil
		if crouch_remote then
			crouch_remote:FireServer(false, false)
		end
		if collision_clone then
			collision_clone:Destroy()
			collision_clone = nil
		end
		set_status("Disabled", "rgb(235, 64, 52)")
	end
end

movement:AddToggle("EnableSpeedHack", { Text = "Speed Boost", Default = false, Callback = function(on)
	if on and not speed_conn then
		speed_conn = Services.run_service.Heartbeat:Connect(function()
			if humanoid then
				local ladder = Options.LadderSpeed and character:GetAttribute("Climbing") == true
				humanoid.WalkSpeed = (ladder and Options.LadderSpeed or Options.WalkSpeed).Value
			end
		end)
	elseif not on and speed_conn then
		speed_conn:Disconnect()
		speed_conn = nil
	end
	bypass_refresh()
end })
movement:AddDropdown("SpeedBypassMethod", { Text = "Bypass Method", Values = crouch_remote and { "#1", "#2" } or { "#2" },
	Default = crouch_remote and "#1" or "#2", Tooltip = "#1: crouch remote.\n#2: collision clone." })
local method_one = movement:AddDependencyBox()
method_one:AddSlider("SpeedBypassModeOneDelay", { Text = "Mode #1 Delay", Default = 0, Min = 0, Max = 0.1, Rounding = 2, Compact = true })
method_one:SetupDependencies({ { Options.SpeedBypassMethod, "#1" } })
local method_two = movement:AddDependencyBox()
method_two:AddDropdown("SpeedBypassMode", { Text = "Bypass Mode", Values = { "Default", "Fixed", "Ping Compensation" }, Default = "Default" })
method_two:SetupDependencies({ { Options.SpeedBypassMethod, "#2" } })
local fixed = movement:AddDependencyBox()
fixed:AddSlider("SpeedBypassModeTwoDelay", { Text = "Mode #2 Delay", Default = 0.23, Min = 0, Max = 0.34, Rounding = 2, Compact = true })
fixed:SetupDependencies({ { Options.SpeedBypassMode, "Fixed" } })
on_character(function()
	if collision_clone then
		make_collision_clone()
	end
end)

--[[ jump / slide / no acceleration ]]
local jump_conns, slide_conn
if not floor.fools and not floor.hotel_minus then
	movement:AddDivider()
	local function apply_jump()
		for _, c in jump_conns or {} do
			c:Disconnect()
		end
		jump_conns = nil
		if not character or not Toggles.EnableJump.Value then
			if character then
				character:SetAttribute("CanJump", false)
			end
			return
		end
		character:SetAttribute("CanJump", true)
		humanoid.JumpHeight = Options.JumpBoost.Value
		jump_conns = {
			character:GetAttributeChangedSignal("CanJump"):Connect(function()
				character:SetAttribute("CanJump", true)
			end),
			humanoid:GetPropertyChangedSignal("JumpHeight"):Connect(function()
				if humanoid.JumpHeight ~= Options.JumpBoost.Value then
					humanoid.JumpHeight = Options.JumpBoost.Value
				end
			end),
		}
	end
	movement:AddToggle("EnableJump", { Text = "Jumping", Default = false, Callback = apply_jump })
	local jump_box = movement:AddDependencyBox()
	jump_box:AddSlider("JumpBoost", { Text = "Jump Height", Default = 5, Min = 0, Max = 50, Rounding = 0, Compact = true, Callback = function(v)
		if humanoid and Toggles.EnableJump.Value then
			humanoid.JumpHeight = v
		end
	end })
	jump_box:SetupDependencies({ { Toggles.EnableJump, true } })
	movement:AddDivider()

	local function apply_slide()
		if slide_conn then
			slide_conn:Disconnect()
			slide_conn = nil
		end
		if not character then
			return
		end
		local on = Toggles.EnableSliding.Value
		character:SetAttribute("CanSlide", on)
		if on then
			slide_conn = character:GetAttributeChangedSignal("CanSlide"):Connect(function()
				character:SetAttribute("CanSlide", true)
			end)
		end
	end
	movement:AddToggle("EnableSliding", { Text = "Sliding", Default = false, Callback = apply_slide })
	on_character(function()
		apply_jump()
		apply_slide()
	end)
end

local original_physics
local function apply_no_accel()
	if not root_part then
		return
	end
	if Toggles.NoAcceleration.Value then
		original_physics = original_physics or root_part.CustomPhysicalProperties
		local p = root_part.CurrentPhysicalProperties
		root_part.CustomPhysicalProperties = PhysicalProperties.new(100, p.Friction, p.Elasticity, p.FrictionWeight, p.ElasticityWeight)
	elseif original_physics ~= nil then
		root_part.CustomPhysicalProperties = original_physics
		original_physics = nil
	end
end
movement:AddToggle("NoAcceleration", { Text = "No Acceleration", Default = false, Callback = apply_no_accel })
on_character(function()
	original_physics = nil
	task.delay(0.1, apply_no_accel)
end)

--[[ fly ]]
local fly_body = Instance.new("BodyVelocity")
fly_body.MaxForce = Vector3.one * 9e9
fly_body.Velocity = Vector3.zero
local fly_conn
local function fly_set(on)
	if fly_conn then
		fly_conn:Disconnect()
		fly_conn = nil
	end
	fly_body.Parent = nil
	if not on then
		return
	end
	fly_conn = Services.run_service.RenderStepped:Connect(function()
		local part = collision_part or root_part
		if not part then
			return
		end
		if fly_body.Parent ~= part then
			fly_body.Parent = part
		end
		local v = move_vector()
		if Services.user_input:IsKeyDown(Enum.KeyCode.Space) then
			v += Vector3.yAxis
		elseif Services.user_input:IsKeyDown(Enum.KeyCode.LeftShift) then
			v -= Vector3.yAxis
		end
		fly_body.Velocity = v.Magnitude > 0 and v.Unit * Options.FlySpeed.Value or Vector3.zero
	end)
end
char_tab:AddToggle("Fly", { Text = "Fly", Default = false, Callback = function(on)
	fly_set(on)
	bypass_refresh()
end }):AddKeyPicker("FlyKey", { Mode = "Toggle", Default = "F", Text = "Fly", SyncToggleState = true })
local fly_box = char_tab:AddDependencyBox()
fly_box:AddSlider("FlySpeed", { Text = "Fly Speed", Default = 20, Min = 10, Max = floor.hotel_minus and 150 or 75, Rounding = 1, Compact = true })
fly_box:SetupDependencies({ { Toggles.Fly, true } })
Library:OnUnload(function()
	fly_body:Destroy()
end)

--[[ noclip ]]
-- without an anticheat bypass a fast pass through a wall is pulled back: the collision only drops while a wall is right
-- in the move direction and the character creeps through it at 2.25 studs/s
char_tab:AddDivider()
local noclip_conn
local creep = Instance.new("BodyVelocity")
creep.MaxForce = Vector3.one * 9e9
local wall_params = RaycastParams.new()
wall_params.FilterType = Enum.RaycastFilterType.Exclude
wall_params.RespectCanCollide = true
-- parts whose collision noclip turned off (the humanoid turns some back on every step, so they are re-set per step)
local noclip_parts, noclip_off = {}, false

local function collide_off()
	if not noclip_off then
		noclip_off = true
		for _, p in character:GetDescendants() do
			if p:IsA("BasePart") and p.CanCollide then
				noclip_parts[p] = true
			end
		end
	end
	for p in noclip_parts do
		p.CanCollide = false
	end
end

local function collide_on()
	if noclip_off then
		noclip_off = false
		for p in noclip_parts do
			p.CanCollide = true
		end
		table.clear(noclip_parts)
	end
end

local function noclip_set(on)
	if noclip_conn then
		noclip_conn:Disconnect()
		noclip_conn = nil
	end
	creep.Parent = nil
	collide_on()
	if not on then
		return
	end
	noclip_conn = Services.run_service.Stepped:Connect(function()
		if not root_part or not alive then
			return
		end
		local dir = move_vector()
		local through = dir.Magnitude > 0
		if through and not ac_bypassed and Options.NoclipMode.Value == "Auto" then
			wall_params.FilterDescendantsInstances = { character }
			through = workspace:Raycast(root_part.Position, dir.Unit * 2.5, wall_params) ~= nil
		end
		if through or ac_bypassed then
			collide_off()
			if through and not ac_bypassed then
				creep.Velocity = dir.Unit * 2.25
				creep.Parent = root_part
			else
				creep.Parent = nil
			end
		else
			creep.Parent = nil
			collide_on()
		end
	end)
end
on_character(function()
	table.clear(noclip_parts)
	noclip_off = false
end)
char_tab:AddToggle("Noclip", { Text = "Noclip", Default = false, Tooltip = "Walk through walls. Without an anticheat bypass you\ncreep slowly while holding a movement key.",
	Callback = noclip_set }):AddKeyPicker("NoclipKey", { Mode = "Toggle", Default = "N", Text = "Noclip", SyncToggleState = true })
local noclip_box = char_tab:AddDependencyBox()
noclip_box:AddDropdown("NoclipMode", { Text = "Noclip Mode", Values = { "Auto", "Manual" }, Default = "Auto",
	Tooltip = "Auto: noclips when you walk into a wall.\nManual: noclips in the direction you move." })
noclip_box:SetupDependencies({ { Toggles.Noclip, true } })
Library:OnUnload(function()
	creep:Destroy()
end)

--[[ interaction ]]
-- prompts auto interact fires (true = again after you used it), the parents it always may fire, the ones it never
-- touches; the clip list is what "Interact Through Walls" opens up
local aura = { ActivateEventPrompt = false, FlakesPrompt = true, AwesomePrompt = true, FusesPrompt = true, HerbPrompt = false,
	LeverPrompt = true, LootPrompt = false, ModulePrompt = true, SkullPrompt = false, UnlockPrompt = true, LockPrompt = true,
	ThingToEnable = true, ValvePrompt = false, LongPushPrompt = true, PropPrompt = true, PartyDoorPrompt = true,
	BigPropPrompt = true, EnterPrompt = true, HitPrompt = true }
local aura_objects = { Lock = true, Lock1 = true, Lock2 = true, Button = true }
local clip = { AwesomePrompt = true, FusesPrompt = true, HerbPrompt = true, HidePrompt = true, LeverPrompt = true,
	LootPrompt = true, ModulePrompt = true, Prompt = true, PushPrompt = true, SkullPrompt = true, UnlockPrompt = true,
	ValvePrompt = true }
local clip_objects = { LeverForGate = true, LiveBreakerPolePickup = true, LiveHintBook = true, Button = true }
local excluded = { FakePrompt = true, HintPrompt = true, InteractPrompt = true }
local excluded_parents = { KeyObtainFake = true, Padlock = true }
local unlock_tools = { ["Unlock w/ Lockpick"] = "Lockpick", ["Unlock w/ Shears"] = "Shears", ["Unlock w/ Skeleton Key"] = "SkeletonKey" }

local function usable(prompt)
	local parent = prompt.Parent
	return parent and not excluded[prompt.Name] and not excluded_parents[parent.Name]
end

local function apply_prompt(prompt)
	if not usable(prompt) then
		return
	end
	if prompt:GetAttribute("network_hold") == nil then
		prompt:SetAttribute("network_hold", prompt.HoldDuration)
		prompt:SetAttribute("network_clip", prompt.RequiresLineOfSight)
		prompt:SetAttribute("network_distance", prompt.MaxActivationDistance)
	end
	prompt.HoldDuration = Toggles.InstaInteract.Value and 0 or prompt:GetAttribute("network_hold")
	local clips = clip[prompt.Name] or clip_objects[prompt.Parent.Name]
	prompt.RequiresLineOfSight = not (Toggles.PromptClip.Value and clips) and prompt:GetAttribute("network_clip")
	prompt.MaxActivationDistance = prompt:GetAttribute("network_distance") * Options.PromptReachMultiplier.Value
end

local function apply_all_prompts()
	for p in prompts do
		if p.Parent then
			apply_prompt(p)
		end
	end
end
on_prompt(function(p)
	if Toggles.InstaInteract.Value or Toggles.PromptClip.Value or Options.PromptReachMultiplier.Value ~= 1 then
		apply_prompt(p)
	end
end)

local auto_thread
local fired = setmetatable({}, { __mode = "k" })
local function ignored(prompt)
	local ignore = Options.AutoInteractIgnore.Value
	local parent = prompt.Parent
	local held = character and character:FindFirstChildOfClass("Tool")
	if (prompt.Name == "UnlockPrompt" or prompt.Name == "LockPrompt") and held then
		for choice, tool in unlock_tools do
			if ignore[choice] and held.Name == tool then
				return true
			end
		end
	end
	return ignore["Skull Prompt"] and prompt.Name == "SkullPrompt"
		or ignore.Gold and parent.Name == "GoldPile"
		or ignore.Paintings and parent.Name:find("^Painting") ~= nil
		or ignore["Glitch Fragment"] and parent.Name == "GlitchCube"
		or ignore["Jeff Items"] and (parent:GetAttribute("JeffShop") ~= nil or parent.Parent and parent.Parent.Name:find("JeffShop") ~= nil)
		or floor.outdoors and prompt:FindFirstAncestor("MandrakeLive") ~= nil
end

local function auto_loop()
	while true do
		if alive and root_part then
			local origin = root_part.Position
			for prompt in prompts do
				local parent = prompt.Parent
				if parent and prompt.Enabled and usable(prompt) then
					local again = aura[prompt.Name]
					if again == nil and aura_objects[parent.Name] then
						again = true
					end
					local part = again ~= nil and main_part(parent)
					if part and (again or not fired[prompt] and not prompt:GetAttribute("Interactions" .. local_player.Name))
						and (part.Position - origin).Magnitude <= prompt.MaxActivationDistance and not ignored(prompt) then
						fired[prompt] = true
						task.spawn(fire_prompt, prompt)
					end
				end
			end
		end
		task.wait(math.max(Options.AutoInteractDelay.Value, 0.03))
	end
end
interaction:AddToggle("AutoInteract", { Text = "Auto Interact", Default = false, Callback = function(on)
	if on and not auto_thread then
		auto_thread = task.spawn(auto_loop)
	elseif not on and auto_thread then
		task.cancel(auto_thread)
		auto_thread = nil
	end
end }):AddKeyPicker("AutoInteractKey", { Mode = "Toggle", Default = "R", Text = "Auto Interact", SyncToggleState = true })
interaction:AddDropdown("AutoInteractIgnore", { Text = "Ignore List", Multi = true, AllowNull = true,
	Values = { "Unlock w/ Lockpick", "Unlock w/ Shears", "Unlock w/ Skeleton Key", "Skull Prompt", "Gold", "Paintings", "Jeff Items", "Glitch Fragment" },
	Default = { "Unlock w/ Shears", "Jeff Items" } })
interaction:AddSlider("AutoInteractDelay", { Text = "Auto Interact Delay", Default = 0.05, Min = 0, Max = 1, Rounding = 2, Compact = true })
interaction:AddDivider()
interaction:AddToggle("InstaInteract", { Text = "Instant Interact", Default = false, Callback = apply_all_prompts })
interaction:AddToggle("PromptClip", { Text = "Interact Through Walls", Default = false, Callback = apply_all_prompts })
interaction:AddSlider("PromptReachMultiplier", { Text = "Interact Distance", Default = 1, Min = 1, Max = 2, Rounding = 1, Callback = apply_all_prompts })
interaction:AddDivider()

-- door reach: open the latest room's door from up to 75 studs
local reach_thread
interaction:AddToggle("DoorReach", { Text = "Door Reach", Default = false, Callback = function(on)
	if on and not reach_thread then
		reach_thread = task.spawn(function()
			while true do
				local room = alive and room_model(latest_room.Value)
				local door = room and room:FindFirstChild("Door")
				local open = door and door:FindFirstChild("ClientOpen")
				if open and distance(door) < 75 then
					open:FireServer()
				end
				task.wait(0.1)
			end
		end)
	elseif not on and reach_thread then
		task.cancel(reach_thread)
		reach_thread = nil
	end
end })

local function door_noclip(door)
	local part = door:IsA("Model") and door.Parent and tonumber(door.Parent.Name) and door:WaitForChild("Door", 1)
	if part then
		part.CanCollide = not Toggles.DoorNoclip.Value
	end
end
interaction:AddToggle("DoorNoclip", { Text = "Walk Through Doors", Default = false, Callback = function()
	for door in each("Door") do
		task.spawn(door_noclip, door)
	end
end })
watch("Door", function(door)
	if Toggles.DoorNoclip.Value then
		door_noclip(door)
	end
end)
interaction:AddDivider()

local closet_conn
local function closet_exit()
	if closet_conn then
		closet_conn:Disconnect()
		closet_conn = nil
	end
	if not Toggles.FastClosetExit.Value or not humanoid then
		return
	end
	local cam_lock = remotes:FindFirstChild("CamLock")
	closet_conn = humanoid:GetPropertyChangedSignal("MoveDirection"):Connect(function()
		if cam_lock and character:GetAttribute("Hiding") and not character:GetAttribute("AnimatingClient") and humanoid.MoveDirection.Magnitude > 0 then
			cam_lock:FireServer()
		end
	end)
end
interaction:AddToggle("FastClosetExit", { Text = "Instant " .. floor.hiding_spot .. " Exit", Default = false, Callback = closet_exit })
on_character(closet_exit)

--[[ game ]]
if support.replicate then
	game_box:AddButton({ Text = "Reset Character", DoubleClick = true, Func = function()
		replicatesignal(local_player.Kill)
	end })
end
for _, name in { "Revive", "PlayAgain", "Lobby" } do
	local remote = remotes:FindFirstChild(name)
	if remote then
		game_box:AddButton({ Text = name == "PlayAgain" and "Play Again" or name, DoubleClick = name ~= "Revive", Func = function()
			remote:FireServer()
		end })
	end
end
game_box:AddDivider()
local afk_conns = {}
game_box:AddToggle("AntiAFK", { Text = "Anti AFK", Default = false, Tooltip = "Disable Roblox's Anti AFK kick.", Callback = function(on)
	if support.connections then
		for _, c in getconnections(local_player.Idled) do
			if on then
				c:Disable()
				table.insert(afk_conns, c)
			end
		end
		if not on then
			for _, c in afk_conns do
				c:Enable()
			end
			table.clear(afk_conns)
		end
	elseif on and not afk_conns[1] then
		local virtual_user = cloneref(game:GetService("VirtualUser"))
		afk_conns[1] = local_player.Idled:Connect(function()
			virtual_user:CaptureController()
			virtual_user:ClickButton2(Vector2.zero)
		end)
	elseif not on and afk_conns[1] then
		afk_conns[1]:Disconnect()
		afk_conns[1] = nil
	end
end })

--[[ automation ]]
if support.hook and (floor.hotel or floor.mines or floor.fools or floor.hotel_minus) then
	automation:AddToggle("AutoHeartbeat", { Text = "Auto Heartbeat", Default = false, Tooltip = "Wins the Figure heartbeat minigame." })
end

-- auto hide: when one of these gets within its distance, hide in the nearest hiding spot in reach; leave when it is gone
-- (Prefer Timing: as soon as it moved past its limit again)
local hide_from = {
	RushMoving = { 80, 80 }, AmbushMoving = { 160, 160 }, BackdoorRush = { 80, 80 }, A60 = { 120, 120 }, A120 = { 180, 180 },
	GlitchRush = { 80, 80 }, GlitchAmbush = { 160, 160 }, BashMoving = { 80, 80 }, CustomEntity = { 100, 80 },
}
-- a hiding spot is a model with a HiddenPlayer ObjectValue (set while someone is inside)
local function nearest_hide_prompt()
	local best, best_d = nil, math.huge
	for prompt in prompts do
		local spot = prompt.Name == "HidePrompt" and prompt.Parent
		spot = spot and (spot:IsA("Model") and spot or spot.Parent)
		local inside = spot and spot:FindFirstChild("HiddenPlayer")
		if inside and not inside.Value and prompt.Enabled then
			local d = distance(spot)
			if d < best_d and d <= prompt.MaxActivationDistance then
				best, best_d = prompt, d
			end
		end
	end
	return best
end

if not (floor.retro or floor.outdoors or floor.hotel_minus or floor.archives) then
	automation:AddDivider()
	automation:AddToggle("AutoWardrobe", { Text = "Auto Hide", Default = false, Risky = true,
		Tooltip = "Hides you from Rush, Ambush, Blitz, A-60, A-120." }):AddKeyPicker("AutoWardrobeKey", { Mode = "Toggle", Default = "Q", Text = "Auto Hide", SyncToggleState = true })
	automation:AddDropdown("AutoWardrobeSetting", { Text = "Algorithm mode", Values = { "Automatic", "Prefer Safety", "Prefer Timing" }, Default = "Automatic",
		Tooltip = "Prefer Safety: stays hidden until the entity is gone.\nPrefer Timing: leaves as soon as it passed." })
	on_entity(function(entity)
		local limits = hide_from[entity.Name]
		if not limits then
			return
		end
		local hidden, last = false, math.huge
		while entity.Parent and Toggles.AutoWardrobe.Value and not Library.Unloaded do
			local part = main_part(entity)
			local d = part and distance(part) or math.huge
			if not hidden and alive and d <= limits[1] and not character:GetAttribute("Hiding") then
				local prompt = nearest_hide_prompt()
				if prompt then
					fire_prompt(prompt)
					hidden = true
				end
			elseif hidden and Options.AutoWardrobeSetting.Value == "Prefer Timing" and d > last and d > limits[2] then
				break
			end
			last = d
			task.wait()
		end
		if hidden and character and character:GetAttribute("Hiding") then
			task.wait(0.3)
			local cam_lock = remotes:FindFirstChild("CamLock")
			if cam_lock then
				cam_lock:FireServer()
			end
		end
	end)
end
end)
load_part('exploits', function()
-- exploits tab: anti entity (the entity's client module / damage remote swapped for a stand-in), anti eyes / snare /
-- dupe / figure hearing / firedamp, godmode (collision offset while a rushing entity is out), items (use tools
-- anywhere), pre-run shop
if is_lobby then
	return
end

local anti = tabs.exploits:AddLeftGroupbox("Anti Entity")
local items = tabs.exploits:AddRightGroupbox("Items")

-- entities each floor can spawn (an anti toggle only shows where its entity exists)
local presence = {
	Hotel = { Halt = true, Eyes = true, Snare = true, Figure = true, Dupe = true, Screech = true, Dread = true },
	Mines = { Halt = true, Eyes = true, Figure = true, Dupe = true, Screech = true, Dread = true },
	Backdoor = { Eyes = true, Dupe = true }, Retro = { Halt = true, Eyes = true, Dupe = true },
	Rooms = { A90 = true }, Fools = { Halt = true, Eyes = true, Figure = true, Dupe = true, Screech = true },
	Party = { Halt = true, Snare = true, Dupe = true, Dread = true, A90 = true }, Halloween25 = { Eyes = true, Snare = true, Dupe = true, A90 = true },
}
local here = floor.hotel_minus and { Halt = true, Eyes = true, Snare = true, Figure = true, Screech = true } or presence[floor.name] or {}
if floor.daily then
	here.Giggle, here.A90 = true, true
end

local remote_listener = main_game:FindFirstChild("RemoteListener")
local listener_modules = remote_listener and remote_listener:FindFirstChild("Modules")

local function swap_toggle(box, idx, text, folder, name, linked)
	return box:AddToggle(idx, { Text = text, Default = false, Callback = function(on)
		swap(folder, name, on)
		if on and linked and Toggles[linked] then
			Toggles[linked]:SetValue(true)
		end
	end })
end

if here.Dread then
	swap_toggle(anti, "AntiDread", "Anti Dread", listener_modules, "Dread")
end
if here.Halt then
	swap_toggle(anti, "AntiHalt", "Anti Halt", entity_modules, "Shade", "NoHaltDamage")
end
if here.Screech then
	swap_toggle(anti, "AntiScreech", "Anti Screech", listener_modules, "Screech", "NoScreechDamage")
end

-- dupe / vacuum rooms: their fake door's hidden part kills on touch
local function disable_dupe(room, on)
	if room:GetAttribute("LoadModule") == "VacuumSideroom" then
		local c = room:WaitForChild("Collision", 5)
		if c then
			c.CanCollide = on
			c.CanTouch = not on
		end
		return
	end
	local fake_door = room:WaitForChild("DoorFake", 5)
	if not fake_door then
		return
	end
	local hidden = fake_door:WaitForChild("Hidden", 5)
	if hidden then
		hidden.CanTouch = not on
	end
	local lock = fake_door:FindFirstChild("Lock")
	local prompt = lock and lock:FindFirstChild("UnlockPrompt")
	if prompt then
		prompt.Enabled = not on
	end
end
if here.Dupe then
	local dupes = {}
	-- dupe rooms are side rooms with a LoadModule attribute; DoorFake is in every one of them
	watch("DoorFake", function(d)
		local room = d.Parent
		local kind = room and room:GetAttribute("LoadModule")
		if kind == "DupeRoom" or kind == "VacuumSideroom" then
			dupes[room] = true
			if Toggles.AntiDupe.Value then
				disable_dupe(room, true)
			end
		end
	end)
	anti:AddToggle("AntiDupe", { Text = (floor.backdoor or floor.daily) and "Anti Vacuum" or "Anti Dupe", Default = false, Callback = function(on)
		for room in dupes do
			if room.Parent then
				task.spawn(disable_dupe, room, on)
			else
				dupes[room] = nil
			end
		end
	end })
end

-- eyes / lookman: tell the server you look at the floor while one is out
if here.Eyes then
	local motor = remotes:FindFirstChild("MotorReplication")
	local eyes_thread
	local function eyes_out()
		for _, name in { "Eyes", "Lookman", "BackdoorLookman" } do
			if workspace:FindFirstChild(name) then
				return true
			end
		end
	end
	anti:AddToggle("AntiEyes", { Text = (floor.backdoor or floor.daily) and "Anti Lookman" or "Anti Eyes", Default = false, Callback = function(on)
		if on and motor and not eyes_thread then
			eyes_thread = task.spawn(function()
				while true do
					if alive and eyes_out() then
						if floor.fools or floor.hotel_minus then
							motor:FireServer(0, -90, 0, false)
						else
							motor:FireServer(-649)
						end
					end
					task.wait()
				end
			end)
		elseif not on and eyes_thread then
			task.cancel(eyes_thread)
			eyes_thread = nil
		end
	end })
end

if here.Snare then
	local function snare_hitbox(snare, on)
		if snare:IsA("Model") and snare.Parent and snare.Parent.Name ~= "Snare" then
			local hitbox = snare:WaitForChild("Hitbox", 5)
			if hitbox then
				hitbox.CanTouch = not on
			end
		end
	end
	watch("Snare", function(s)
		if Toggles.AntiSnare.Value then
			snare_hitbox(s, true)
		end
	end)
	anti:AddToggle("AntiSnare", { Text = "Anti Snare", Default = false, Callback = function(on)
		for s in each("Snare") do
			task.spawn(snare_hitbox, s, on)
		end
	end })
end

-- figure hears you unless you crouch: the hook makes every Crouch report crouched, this sends it once now
if here.Figure and support.hook and not (floor.fools or floor.hotel_minus) then
	anti:AddToggle("AntiHearing", { Text = "Anti Figure Hearing", Default = false, Callback = function(on)
		local crouch = remotes:FindFirstChild("Crouch")
		if crouch then
			crouch:FireServer(on)
		end
		if character then
			character:SetAttribute("Crouching", on or nil)
		end
	end })
end

-- firedamp rooms explode on a lit lighter: switch it off before that
if not (floor.rooms or floor.hotel_minus or floor.fools or floor.archives or floor.outdoors or floor.trick_or_treat) then
	local damp_thread
	anti:AddToggle("AntiFiredamp", { Text = "Anti Firedamp", Default = false, Callback = function(on)
		if on and not damp_thread then
			damp_thread = task.spawn(function()
				while true do
					local lighter = character and character:FindFirstChild("Lighter")
					local room = room_model(current_room)
					if lighter and lighter:IsA("Tool") and lighter:GetAttribute("Enabled") == true and room and room:GetAttribute("Firedamp") == true then
						local remote = lighter:FindFirstChild("Remote") or lighter:FindFirstChild("_Remote")
						if remote then
							notify("Anti-Firedamp: disabled the lighter", 4)
							remote.Name = "Remote"
							repeat
								remote:FireServer()
								task.wait()
							until lighter.Parent ~= character or lighter:GetAttribute("Enabled") == false
						end
					end
					task.wait(0.1)
				end
			end)
		elseif not on and damp_thread then
			task.cancel(damp_thread)
			damp_thread = nil
		end
	end })
end

if here.A90 then
	swap_toggle(anti, "AntiA90", "Anti A90", listener_modules, "A90", "NoA90Damage")
end

-- no damage: the client reports these hits to the server; a stand-in remote swallows the report
local damage = {}
if here.Screech then
	table.insert(damage, { "NoScreechDamage", "No Damage from Screech", remotes, "Screech" })
end
if here.Halt then
	table.insert(damage, { "NoHaltDamage", "No Damage from Halt", remotes, remotes:FindFirstChild("ShadeResult") and "ShadeResult" or "Shade" })
end
if here.A90 then
	table.insert(damage, { "NoA90Damage", "No Damage from A90", remotes, "A90" })
end
if floor.outdoors or floor.trick_or_treat then
	table.insert(damage, { "NoSurgeDamage", "No Damage from Surge", remotes, "SurgeRemote" })
end
local glitch_screech = floor_replicated and floor_replicated:FindFirstChild("GlitchScreech", true)
if glitch_screech and not (floor.hotel_minus or floor.fools) then
	table.insert(damage, { "NoGlitchScreechDamage", "No Damage from Glitch Screech", glitch_screech, "Remote" })
end
if #damage > 0 then
	anti:AddDivider()
	for _, d in damage do
		swap_toggle(anti, d[1], d[2], d[3], d[4])
	end
end

--[[ godmode ]]
-- while Rush / Ambush / A-60 ... are out the character sinks into the floor (hip height ~0, collision lowered, body
-- drawn at its normal height), so the entity's hit check misses. Does not work while jumping, nor against Figure.
if not (floor.rooms or floor.hotel_minus or floor.fools) then
	local god = tabs.exploits:AddRightGroupbox("Godmode")
	local offset_entities = { A60 = true, A120 = true, AmbushMoving = true, RushMoving = true, BackdoorRush = true,
		GlitchAmbush = true, GlitchRush = true, CustomEntity = true, BashMoving = true }
	local out = setmetatable({}, { __mode = "k" })
	local saved

	local function set_hip(h)
		local delta = humanoid.HipHeight - h
		humanoid.HipHeight = h
		character:PivotTo(character:GetPivot() - Vector3.new(0, delta, 0))
	end

	local function godmode(on)
		if not (character and humanoid and collision) then
			return
		end
		local weld = collision_part and collision_part:FindFirstChild("Weld")
		local lower = character:FindFirstChild("LowerTorso")
		local joint = lower and lower:FindFirstChild("Root")
		if on and not saved then
			saved = { hip = humanoid.HipHeight, size = collision.Size, c0 = weld and weld.C0, c1 = joint and joint.C1 }
			if Options.CollisionOffsetGodmodeMethod.Value == "#2" then
				collision.Size = Vector3.new(1, 0.001, 3)
			else
				collision.Size = Vector3.new(4.7, saved.size.Y, saved.size.Z)
				if weld then
					weld.C0 = CFrame.new(saved.c0.X, -2.128, saved.c0.Z) * saved.c0.Rotation
				end
				if joint then
					joint.C1 = saved.c1 * CFrame.new(0, -2.146, 0)
				end
			end
			set_hip(0.0001)
		elseif on and humanoid.HipHeight > 0.001 then
			set_hip(0.0001)
		elseif not on and saved then
			collision.Size = saved.size
			if weld and saved.c0 then
				weld.C0 = saved.c0
			end
			if joint and saved.c1 then
				joint.C1 = saved.c1
			end
			set_hip(saved.hip)
			saved = nil
		end
	end

	local function refresh()
		godmode(Toggles.CollisionOffsetGodmode.Value and next(out) ~= nil)
	end
	god:AddToggle("CollisionOffsetGodmode", { Text = "Godmode", Default = false, Tooltip = "Godmode does not work when jumping\nnor with figure.",
		Callback = refresh }):AddKeyPicker("CollisionOffsetGodmodeKey", { Mode = "Toggle", Default = "K", Text = "Godmode", SyncToggleState = true })
	god:AddDropdown("CollisionOffsetGodmodeMethod", { Text = "Godmode Method", Values = { "#1", "#2" }, Default = "#1" })
	on_entity(function(entity)
		if not offset_entities[entity.Name] then
			return
		end
		out[entity] = true
		refresh()
		while entity.Parent and not Library.Unloaded do
			if saved then
				godmode(true)
			end
			task.wait(0.25)
		end
		out[entity] = nil
		refresh()
	end)
	on_character(function()
		saved = nil
	end)
end

--[[ items ]]
if main_game_src then
	local tools_conn
	items:AddToggle("UseToolsAnywhere", { Text = "Use Tools Anywhere", Default = false, Callback = function(on)
		if on and not tools_conn then
			tools_conn = Services.run_service.Heartbeat:Connect(function()
				if main_game_src then
					main_game_src.canUseItems = true
				end
			end)
		elseif not on and tools_conn then
			tools_conn:Disconnect()
			tools_conn = nil
		end
	end })
end

--[[ pre-run shop ]]
-- only open in the room 0 elevator (MainUI.ItemShop visible); the remote takes the item names, one entry per item
local item_shop = Services.replicated_storage:FindFirstChild("ItemShop")
local pre_run = remotes:FindFirstChild("PreRunShop")
if item_shop and pre_run then
	local shop = tabs.exploits:AddLeftGroupbox("Pre-Run Shop")
	local names, prices = {}, {}
	for _, item in item_shop:GetChildren() do
		table.insert(names, item.Name)
		prices[item.Name] = tonumber(item:GetAttribute("Price")) or 0
	end
	table.sort(names)
	local cost_label
	local function cost()
		local total = 0
		for name in Options.ShopItemSelection.Value do
			total += (prices[name] or 0) * Options.ShopItemMultiplier.Value
		end
		return total
	end
	local function show_cost()
		if cost_label then
			cost_label:SetText("Knob Cost: " .. cost())
		end
	end
	shop:AddDropdown("ShopItemSelection", { Text = "Item Selection", Values = names, Default = {}, Multi = true, AllowNull = true, Callback = show_cost })
	shop:AddSlider("ShopItemMultiplier", { Text = "Amount of items", Default = 1, Min = 1, Max = 10, Rounding = 0, Compact = true, Callback = show_cost })
	shop:AddDivider()
	shop:AddButton({ Text = "Buy Item(s)", DoubleClick = true, Func = function()
		local shop_ui = main_ui:FindFirstChild("ItemShop")
		if not (shop_ui and shop_ui.Visible) then
			return notify("Pre-Run Shop: only in the room 0 elevator", 5)
		end
		local list = {}
		for name in Options.ShopItemSelection.Value do
			for _ = 1, Options.ShopItemMultiplier.Value do
				table.insert(list, name)
			end
		end
		if #list == 0 then
			return notify("Pre-Run Shop: select items first", 4)
		end
		pre_run:FireServer(list)
	end })
	cost_label = shop:AddLabel("Knob Cost: 0")
end
end)
load_part('visuals', function()
-- visuals tab: ESP (entities, players, doors, objectives, gold, stardust, items, chests, hiding spots, guiding light) +
-- ESP settings, ambient (fullbright, no fog, anti-lag), notifier, camera (FOV, bob, shake, third person), effects
-- (translucent hiding spot, no cutscenes / jumpscares / glitch / void / hide vignette)
if is_lobby then
	return
end

local esp_box = tabs.visuals:AddLeftTabbox()
local esp_tab = esp_box:AddTab("ESP")
local esp_set = esp_box:AddTab("ESP Settings")
boxes.esp = esp_tab

--[[ esp ]]
esp_toggle(esp_tab, "Entity", "Entity", Color3.new(1, 0, 0), true)
on_entity(function(model, shown)
	esp_track("Entity", model, shown)
end)
for name, shown in side_entity_names do
	watch(name, function(inst)
		if inst:IsA("Model") and not (name == "Snare" and inst.Parent and inst.Parent.Name == "Snare") then
			esp_track("Entity", inst, shown)
		end
	end)
end
esp_tab:AddDivider()

esp_toggle(esp_tab, "Player", "Player", Color3.new(1, 1, 1))
local function track_player(player)
	if player == local_player then
		return
	end
	local function add(c)
		esp_track("Player", c, player.DisplayName)
	end
	if player.Character then
		add(player.Character)
	end
	signal(player.CharacterAdded:Connect(add))
end
for _, p in Services.players:GetPlayers() do
	track_player(p)
end
signal(Services.players.PlayerAdded:Connect(track_player))

esp_toggle(esp_tab, "Door", "Door", Color3.new(0, 1, 1), true)
watch("Door", function(door)
	local room = door:IsA("Model") and door.Parent
	local n = room and tonumber(room.Name)
	if n and room.Parent == current_rooms then
		esp_track("Door", door, "Door " .. (n + 1) .. (room:GetAttribute("RequiresKey") and " (Locked)" or ""), true)
	end
end)

-- objective model / part names -> label
local objectives = { KeyObtain = "Key", ElectricalKeyObtain = "Electrical Key", TimerLever = "Lever", LeverForGate = "Gate Lever",
	LiveHintBook = "Book", LiveBreakerPolePickup = "Breaker", MinesGenerator = "Generator", MinesGateButton = "Gate Button",
	FuseObtain = "Fuse", MinesAnchor = "Anchor", WaterPump = "Water Pump", GardenGate = "Gate", GardenGateButton = "Gate Button",
	ArchivesTerminal = "Terminal", StairwellTerminal = "Terminal", VineGuillotine = "Guillotine", StairwellFireAlarm = "Fire Alarm",
	CandyVault = "Vault", KeyJewelry = "Jewelry Key", DepotHalloween = "Depot", SallyToyObtain = "Sally Toy" }
esp_toggle(esp_tab, "Objective", "Objective", Color3.new(0, 1, 0), true)
for name, label in objectives do
	watch(name, function(inst)
		esp_track("Objective", inst, label, name ~= "SallyToyObtain")
	end)
end
esp_tab:AddDivider()

esp_toggle(esp_tab, "Gold", "Gold", Color3.new(1, 1, 0))
watch("GoldPile", function(pile)
	local value = pile:GetAttribute("GoldValue")
	esp_track("Gold", pile, value and ("Gold " .. value) or "Gold", true)
end)
esp_toggle(esp_tab, "Stardust", "Stardust", Color3.fromRGB(230, 116, 126))
watch("StardustPickup", function(inst)
	esp_track("Stardust", inst, "Stardust", true)
end)

-- items: a pickup model with its ModulePrompt (room items, and dropped ones in workspace.Drops)
esp_toggle(esp_tab, "Item", "Item", Color3.new(1, 0, 1), true)
on_prompt(function(prompt)
	if prompt.Name ~= "ModulePrompt" then
		return
	end
	local model = prompt:FindFirstAncestorOfClass("Model")
	if model and (model:GetAttribute("Pickup") or model:GetAttribute("PropType")) and not model:GetAttribute("FuseID") then
		esp_track("Item", model, model:GetAttribute("Pickup") or model.Name, true)
	end
end)

esp_toggle(esp_tab, "Chest", "Chest & Toolbox", Color3.new(1, 1, 0))
for _, name in { "ChestBox", "ChestBoxLocked", "Toolshed_Small", "Toolbox", "ToolboxLocked" } do
	watch(name, function(inst)
		esp_track("Chest", inst, name:find("Locked") and "Chest (Locked)" or name:find("Toolbox") and "Toolbox" or "Chest", true)
	end)
end
esp_tab:AddDivider()

esp_toggle(esp_tab, "HidingSpot", floor.hiding_spot, Color3.new(0, 0.5, 0))
watch("HiddenPlayer", function(value)
	local spot = value.Parent
	if spot and spot:IsA("Model") then
		esp_track("HidingSpot", spot, floor.hiding_spot, true)
	end
end)

esp_toggle(esp_tab, "Guidance", "Guiding Light", Color3.new(0, 0.5, 1))
local function guidance(part)
	if part.Name == "Guidance" and part:IsA("BasePart") then
		esp_track("Guidance", part, "Guiding Light")
	end
end
local camera = workspace.CurrentCamera
for _, c in camera:GetChildren() do
	guidance(c)
end
signal(camera.ChildAdded:Connect(guidance))

-- esp settings
esp_set:AddToggle("ESPShowDistance", { Text = "Show Distance", Default = true, Callback = function(v)
	esp_settings.distance = v
	esp_restyle()
end })
esp_set:AddToggle("ESPRainbow", { Text = "Rainbow ESP", Default = false, Callback = function(v)
	esp_settings.rainbow = v
	esp_restyle()
end })
if support.drawing then
	esp_set:AddToggle("ESPTracers", { Text = "Show Tracers", Default = false, Callback = function(v)
		esp_settings.tracers = v
		esp_restyle()
	end })
	esp_set:AddDropdown("ESPTracerOrigin", { Text = "Tracer Origin", Values = { "Bottom", "Center", "Top", "Mouse" }, Default = "Bottom", Callback = function(v)
		esp_settings.tracer_origin = v
	end })
end
esp_set:AddSlider("ESPFillTransparency", { Text = "Fill Transparency", Default = 0.75, Min = 0, Max = 1, Rounding = 2, Compact = true, Callback = function(v)
	esp_settings.fill = v
	esp_restyle()
end })
esp_set:AddSlider("ESPOutlineTransparency", { Text = "Outline Transparency", Default = 0, Min = 0, Max = 1, Rounding = 2, Compact = true, Callback = function(v)
	esp_settings.outline = v
	esp_restyle()
end })
esp_set:AddSlider("ESPTextSize", { Text = "Text Size", Default = 16, Min = 8, Max = 30, Rounding = 0, Compact = true, Callback = function(v)
	esp_settings.text_size = v
	esp_restyle()
end })

--[[ ambient ]]
-- DOORS fades Lighting per room: while on, every change the game makes is put back
local ambient = tabs.visuals:AddLeftGroupbox("Ambient")
local lighting = Services.lighting
local bright_conn, bright_saved
local function fullbright_apply()
	lighting.Ambient = Options.FullbrightColor.Value
	lighting.OutdoorAmbient = Options.FullbrightColor.Value
	lighting.Brightness = Options.FullbrightBrightness.Value
end
local function fullbright(on)
	if bright_conn then
		bright_conn:Disconnect()
		bright_conn = nil
	end
	if on then
		bright_saved = bright_saved or { lighting.Ambient, lighting.OutdoorAmbient, lighting.Brightness }
		fullbright_apply()
		bright_conn = lighting.Changed:Connect(function(prop)
			if prop == "Ambient" or prop == "OutdoorAmbient" or prop == "Brightness" then
				fullbright_apply()
			end
		end)
	elseif bright_saved then
		lighting.Ambient, lighting.OutdoorAmbient, lighting.Brightness = bright_saved[1], bright_saved[2], bright_saved[3]
		bright_saved = nil
	end
end
ambient:AddSlider("FullbrightBrightness", { Text = "Brightness", Default = 0, Min = 0, Max = 3, Rounding = 1, Callback = function()
	if Toggles.Fullbright.Value then
		fullbright_apply()
	end
end })
ambient:AddToggle("Fullbright", { Text = "Fullbright", Default = false, Callback = fullbright }):AddColorPicker("FullbrightColor", {
	Default = Color3.new(1, 1, 1), Callback = function()
		if Toggles.Fullbright.Value then
			fullbright_apply()
		end
	end })

local fog_conn, fog_saved
ambient:AddToggle("NoFog", { Text = "No Fog", Default = false, Callback = function(on)
	if fog_conn then
		fog_conn:Disconnect()
		fog_conn = nil
	end
	if on then
		fog_saved = fog_saved or { end_ = lighting.FogEnd, atmospheres = {} }
		local function clear()
			lighting.FogEnd = 1e6
			for _, a in lighting:GetChildren() do
				if a:IsA("Atmosphere") and a.Density ~= 0 then
					fog_saved.atmospheres[a] = fog_saved.atmospheres[a] or a.Density
					a.Density = 0
				end
			end
		end
		clear()
		fog_conn = lighting.Changed:Connect(function(prop)
			if prop == "FogEnd" and lighting.FogEnd < 1e6 then
				clear()
			end
		end)
	elseif fog_saved then
		lighting.FogEnd = fog_saved.end_
		for a, density in fog_saved.atmospheres do
			if a.Parent then
				a.Density = density
			end
		end
		fog_saved = nil
	end
end })

local lag_saved
ambient:AddToggle("AntiLag", { Text = "Anti-Lag", Default = false, Tooltip = "No shadows and no post effects.", Callback = function(on)
	if on and not lag_saved then
		lag_saved = { shadows = lighting.GlobalShadows, effects = {} }
		lighting.GlobalShadows = false
		for _, e in lighting:GetChildren() do
			if e:IsA("PostEffect") and e.Enabled then
				lag_saved.effects[e] = true
				e.Enabled = false
			end
		end
	elseif not on and lag_saved then
		lighting.GlobalShadows = lag_saved.shadows
		for e in lag_saved.effects do
			if e.Parent then
				e.Enabled = true
			end
		end
		lag_saved = nil
	end
end })

--[[ notifier ]]
local notify_box = tabs.visuals:AddRightTabbox()
local notifier = notify_box:AddTab("Notifier")
local notify_settings = notify_box:AddTab("Settings")
local entity_list, seen_names = {}, {}
for _, shown in entity_names do
	if not seen_names[shown] then
		seen_names[shown] = true
		table.insert(entity_list, shown)
	end
end
table.sort(entity_list)
local all = {}
for _, shown in entity_list do
	all[shown] = true
end
notifier:AddDropdown("NotifyEntity", { Text = "Notify Entities", Values = entity_list, Default = all, Multi = true, AllowNull = true })
notify_settings:AddToggle("NotifyChat", { Text = "Notify Chat", Default = false, Tooltip = "Also says it in the chat." })
notify_settings:AddInput("NotifyEntityMessage", { Text = "Entity Notifier Message", Default = "has spawned!", Finished = true })
on_entity(function(_, shown)
	if not Options.NotifyEntity.Value[shown] then
		return
	end
	local text = shown .. " " .. Options.NotifyEntityMessage.Value
	notify(text, 6)
	if Toggles.NotifyChat.Value then
		local channels = Services.text_chat:FindFirstChild("TextChannels")
		local general = channels and channels:FindFirstChild("RBXGeneral")
		if general then
			general:SendAsync(text)
		end
	end
end)

local oxygen_conn
local function oxygen_watch()
	if oxygen_conn then
		oxygen_conn:Disconnect()
		oxygen_conn = nil
	end
	if not (Toggles.NotifyOxygen.Value and character) then
		return
	end
	local last = 0
	oxygen_conn = character:GetAttributeChangedSignal("Oxygen"):Connect(function()
		local o = tonumber(character:GetAttribute("Oxygen")) or 100
		if o < 100 and os.clock() - last > 1 then
			last = os.clock()
			notify(("Oxygen: %.1f"):format(o), 1)
		end
	end)
end
notifier:AddToggle("NotifyOxygen", { Text = "Notify Oxygen", Default = false, Callback = oxygen_watch })
on_character(oxygen_watch)

--[[ camera ]]
local camera_box = tabs.visuals:AddRightTabbox()
local camera_tab = camera_box:AddTab("Camera")
local view_tab = camera_box:AddTab("Third Person")
-- Main_Game drives the camera: its fov target / bob spring / shake CFrame are what the menu sets
local fov_conn
camera_tab:AddSlider("FOV", { Text = "Field of View", Default = 70, Min = 70, Max = 120, Rounding = 0, Callback = function(v)
	if main_game_src then
		main_game_src.fovtarget = v
		return
	elseif v ~= 70 and not fov_conn then
		fov_conn = signal(Services.run_service.RenderStepped:Connect(function()
			workspace.CurrentCamera.FieldOfView = Options.FOV.Value
		end))
	end
end })
if main_game_src then
	local cam_conn
	local function cam_tweaks()
		local bob, shake = Toggles.NoCamBob.Value, Toggles.NoCamShake.Value
		if main_game_src and main_game_src.bobspring then
			main_game_src.bobspring.Speed = bob and 0 or 10
		end
		if shake and not cam_conn then
			cam_conn = Services.run_service.RenderStepped:Connect(function()
				if main_game_src then
					main_game_src.csgo = CFrame.identity
				end
			end)
		elseif not shake and cam_conn then
			cam_conn:Disconnect()
			cam_conn = nil
		end
	end
	camera_tab:AddToggle("NoCamBob", { Text = "No Camera Bobbing", Default = false, Callback = cam_tweaks })
	camera_tab:AddToggle("NoCamShake", { Text = "No Camera Shake", Default = false, Callback = cam_tweaks })
	-- a respawn brings a new Main_Game (core swaps main_game_src): put the camera settings on it again
	on_character(function()
		task.delay(1, function()
			if main_game_src then
				main_game_src.fovtarget = Options.FOV.Value
				cam_tweaks()
			end
		end)
	end)
end

-- third person: offset the camera after the game placed it, and draw your own head / hats again
local third_parts = {}
local function third_person(on)
	Services.run_service:UnbindFromRenderStep("network_third_person")
	for _, p in third_parts do
		if p.Parent then
			p.LocalTransparencyModifier = 1
		end
	end
	table.clear(third_parts)
	if not on or not character then
		return
	end
	for _, p in character:GetDescendants() do
		if (p:IsA("BasePart") or p:IsA("Decal")) and (p:FindFirstAncestorOfClass("Accessory") or p.Name == "Head" or p.Parent.Name == "Head" or p.Name == "Torso") then
			table.insert(third_parts, p)
		end
	end
	Services.run_service:BindToRenderStep("network_third_person", Enum.RenderPriority.Camera.Value + 1, function()
		local cam = workspace.CurrentCamera
		cam.CFrame *= CFrame.new(Options.ThirdPersonOffsetX.Value, Options.ThirdPersonOffsetY.Value, Options.ThirdPersonOffsetZ.Value)
		for _, p in third_parts do
			p.LocalTransparencyModifier = 0
		end
	end)
end
view_tab:AddToggle("ThirdPerson", { Text = "Third Person", Default = false, Callback = third_person }):AddKeyPicker("ThirdPersonKey", {
	Default = "V", Mode = "Toggle", Text = "Third Person", SyncToggleState = true })
view_tab:AddSlider("ThirdPersonOffsetX", { Text = "X", Default = 1.5, Min = -10, Max = 10, Rounding = 1, Compact = true })
view_tab:AddSlider("ThirdPersonOffsetY", { Text = "Y", Default = -0.5, Min = -5, Max = 5, Rounding = 1, Compact = true })
view_tab:AddSlider("ThirdPersonOffsetZ", { Text = "Z", Default = 6.5, Min = -10, Max = 15, Rounding = 1, Compact = true })
on_character(function()
	if Toggles.ThirdPerson.Value then
		third_person(true)
	end
end)

--[[ effects ]]
local effects = tabs.visuals:AddRightGroupbox("Effects")

-- the spot you hide in: its parts go see-through while you are inside
local hidden_in
local function translucent()
	if hidden_in then
		for _, p in hidden_in:GetDescendants() do
			if p:IsA("BasePart") then
				p.LocalTransparencyModifier = 0
			end
		end
		hidden_in = nil
	end
	if not (Toggles.TranslucentHidingSpot.Value and character and character:GetAttribute("Hiding")) then
		return
	end
	for value in each("HiddenPlayer") do
		if value.Value == local_player then
			hidden_in = value.Parent
		end
	end
	if hidden_in then
		for _, p in hidden_in:GetDescendants() do
			if p:IsA("BasePart") then
				p.LocalTransparencyModifier = Options.HidingTransparency.Value
			end
		end
	end
end
effects:AddSlider("HidingTransparency", { Text = "Hiding Transparency", Default = 0.5, Min = 0, Max = 1, Rounding = 1, Compact = true, Callback = translucent })
effects:AddToggle("TranslucentHidingSpot", { Text = "Translucent " .. floor.hiding_spot, Default = false, Callback = translucent })
on_character(function(c)
	signal(c:GetAttributeChangedSignal("Hiding"):Connect(function()
		task.delay(0.1, translucent)
	end))
end)

-- cutscenes: Main_Game plays them by name from its Cutscenes folder; renamed ones never play (elevator / build ones stay)
local cutscenes = main_game:FindFirstChild("Cutscenes", true)
if cutscenes then
	local keep = { Elevator1 = true, StemsBuildModel = true }
	effects:AddToggle("NoCutscenes", { Text = "No Cutscenes", Default = false, Callback = function(on)
		for _, c in cutscenes:GetChildren() do
			local name = c.Name:gsub("^__", "")
			if not keep[name] then
				c.Name = on and "__" .. name or name
			end
		end
	end })
end
effects:AddDivider()

local remote_listener = main_game:FindFirstChild("RemoteListener")
local listener_modules = remote_listener and remote_listener:FindFirstChild("Modules")
effects:AddToggle("NoEntityJumpscare", { Text = "Disable Jumpscares", Default = false, Callback = function(on)
	swap(remote_listener, "Jumpscares", on)
end })
if not (floor.rooms or floor.hotel_minus or floor.fools or floor.archives or floor.outdoors or floor.trick_or_treat) then
	effects:AddToggle("NoSpiderJumpscare", { Text = "Disable Spider Jumpscare", Default = false, Callback = function(on)
		swap(listener_modules, "SpiderJumpscare", on)
	end })
end
effects:AddDivider()
effects:AddToggle("NoGlitchEffect", { Text = "Disable Glitch Effect", Default = false, Callback = function(on)
	swap(entity_modules, "Glitch", on)
end })
effects:AddToggle("NoVoidEffect", { Text = "Disable Void Effect", Default = false, Callback = function(on)
	swap(entity_modules, "Void", on)
end })
effects:AddDivider()

local vignette_conn
effects:AddToggle("NoHideVignette", { Text = "Disable Hide Vignette", Default = false, Callback = function(on)
	if vignette_conn then
		vignette_conn:Disconnect()
		vignette_conn = nil
	end
	local frame = main_ui:FindFirstChild("MainFrame")
	local vignette = frame and frame:FindFirstChild("HideVignette")
	if not vignette then
		return
	end
	if on then
		vignette.Visible = false
		vignette_conn = vignette:GetPropertyChangedSignal("Visible"):Connect(function()
			vignette.Visible = false
		end)
	end
end })
end)
load_part('floor_hotel', function()
-- floor tab, Hotel / Hotel- / Fools26 / daily runs / Endless: obstructions (seek obstructions, puzzle door, Hotel- gates
-- and skeleton door), modifiers (voice acting, jammin; any floor running them), automation (breaker box, library code),
-- Hotel- extras (infinite revives, crucifix buy, event prediction, infinite jack)
if is_lobby then
	return
end

local player_gui = local_player:WaitForChild("PlayerGui")
local hotel = floor.hotel or floor.hotel_minus

--[[ obstructions ]]
if hotel or floor.daily or floor.fools26 or floor.endless then
	local obstruction = tabs.floor:AddLeftGroupbox("Obstruction")

	if hotel or floor.daily or floor.fools26 then
		-- Seek chase obstructions (chandeliers, arms, bookshelves): no touch, no collision except their CollisionNew floor;
		-- the sets keep what was changed so off puts it back
		local names = { "ChandelierObstruction", "Seek_Arm", "LiveObstructionNew", "BookshelfObstruction" }
		local no_touch, no_collide = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
		local function clear(model)
			if not Toggles.AntiSeekObstructions.Value then
				return
			end
			for _, p in model:GetDescendants() do
				if p:IsA("BasePart") then
					if p.CanTouch then
						no_touch[p] = true
						p.CanTouch = false
					end
					if p.CanCollide and p.Name ~= "CollisionNew" then
						no_collide[p] = true
						p.CanCollide = false
					end
				end
			end
		end
		for _, name in names do
			watch(name, clear)
		end
		obstruction:AddToggle("AntiSeekObstructions", { Text = "Anti Seek Obstructions", Default = false, Callback = function(on)
			if on then
				for _, name in names do
					for model in each(name) do
						clear(model)
					end
				end
				return
			end
			for p in no_touch do
				p.CanTouch = true
			end
			for p in no_collide do
				p.CanCollide = true
			end
			table.clear(no_touch)
			table.clear(no_collide)
		end })
	end

	-- the puzzle door (MovingDoor) goes half a second after its room loads
	watch("MovingDoor", function(door)
		if Toggles.NoPuzzleDoor.Value then
			task.delay(0.5, door.Destroy, door)
		end
	end)
	obstruction:AddToggle("NoPuzzleDoor", { Text = "No Puzzle Door", Default = false, Callback = function(on)
		if on then
			for door in each("MovingDoor") do
				door:Destroy()
			end
		end
	end })

	if floor.hotel_minus then
		-- lever gates (a room's Gate.ThingToOpen) and skeleton key doors (a room's Wax_Door)
		local function remove_gate(part)
			if Toggles.NoGates.Value and part.Parent.Name == "Gate" then
				part:Destroy()
			end
		end
		local function remove_wax(door)
			if Toggles.NoSkeletonDoor.Value and door.Parent.Parent == current_rooms then
				door:Destroy()
			end
		end
		watch("ThingToOpen", remove_gate)
		watch("Wax_Door", remove_wax)
		obstruction:AddToggle("NoGates", { Text = "No Gates", Default = false, Callback = function()
			for part in each("ThingToOpen") do
				remove_gate(part)
			end
		end })
		obstruction:AddToggle("NoSkeletonDoor", { Text = "No Skeleton Door", Default = false, Callback = function()
			for door in each("Wax_Door") do
				remove_wax(door)
			end
		end })
	end
end

--[[ modifiers ]]
-- ReplicatedStorage.LiveModifiers holds the run's modifiers, by name
local live_modifiers = Services.replicated_storage:FindFirstChild("LiveModifiers")
local voice_acting = Services.replicated_storage:FindFirstChild("VoiceActing")
local voicelines = voice_acting and voice_acting:FindFirstChild("Voicelines")
local has_voice = voicelines and live_modifiers and live_modifiers:FindFirstChild("Voicelines", true)
local has_jammin = live_modifiers and live_modifiers:FindFirstChild("Jammin", true)
if has_voice or has_jammin then
	local modifiers = tabs.floor:AddLeftGroupbox("Modifiers")

	if has_voice then
		-- voice lines are Sounds whose SoundId is one of VoiceActing.Voicelines; they play in entity models, workspace and
		-- your root part. Muted while on, their volume back when off.
		local ids, muted, conns = {}, setmetatable({}, { __mode = "k" }), {}
		for _, s in voicelines:GetDescendants() do
			if s:IsA("Sound") then
				ids[s.SoundId] = true
			end
		end
		local function mute(s)
			if s:IsA("Sound") and ids[s.SoundId] and not muted[s] then
				muted[s] = s.Volume
				s.Volume = 0
			end
		end
		local function mute_entity(model)
			for _, d in model:GetDescendants() do
				mute(d)
			end
		end
		local function voice_set(on)
			for _, c in conns do
				c:Disconnect()
			end
			table.clear(conns)
			if not on then
				for s, volume in muted do
					s.Volume = volume
				end
				table.clear(muted)
				return
			end
			conns[1] = workspace.ChildAdded:Connect(function(c)
				if entity_names[c.Name] then
					mute_entity(c)
				else
					mute(c)
				end
			end)
			for _, c in workspace:GetChildren() do
				if entity_names[c.Name] then
					mute_entity(c)
				end
			end
			if root_part then
				conns[2] = root_part.ChildAdded:Connect(mute)
				for _, c in root_part:GetChildren() do
					mute(c)
				end
			end
		end
		modifiers:AddToggle("NoVoiceActing", { Text = "No Voice Acting", Default = false, Callback = voice_set })
		on_character(function()
			if Toggles.NoVoiceActing.Value then
				voice_set(true)
			end
		end)
	end

	if has_jammin then
		-- Jammin plays MainUI's Health.Jam and turns on SoundService.Main.Jamming; MainUI comes back on respawn, so the
		-- sound is looked up again every time
		local sound_service = Services.sound
		local jam_path = { "MainUI", "Initiator", "Main_Game", "Health", "Jam" }
		local function jammin()
			local on = Toggles.NoJammin.Value
			local main = sound_service:FindFirstChild("Main")
			local jamming = main and main:FindFirstChild("Jamming")
			if jamming then
				jamming.Enabled = not on
			end
			local jam = player_gui
			for _, name in jam_path do
				jam = jam and jam:FindFirstChild(name)
			end
			if jam then
				jam.Volume = on and 0 or 0.5
				jam.Playing = not on
			end
		end
		modifiers:AddToggle("NoJammin", { Text = "No Jammin", Default = false, Callback = jammin })
		on_character(function()
			if Toggles.NoJammin.Value then
				task.delay(1, jammin)
			end
		end)
	end
end

if not (hotel or floor.fools26) then
	return
end

--[[ automation ]]
local automation = tabs.floor:AddRightGroupbox("Automation")

-- breaker box (room 100): its Code label shows a switch number ("??" = the one left after nine) and its Frame is lit
-- when that switch must be on. Legit flips the switch like a click does (Enabled attribute + the switch visuals), the
-- Correct sound means a new round. Exploit fires EBF until the breakable door is gone (not on Hotel-).
local ebf = not floor.hotel_minus and remotes:FindFirstChild("EBF")
local breaker_conns, used, used_count, ebf_thread = {}, {}, 0, nil

local function solve_breaker(model)
	local code = model:FindFirstChild("Code", true)
	local correct = model:FindFirstChild("Correct", true)
	if not code then
		return
	end
	local switches = {}
	for _, c in model:GetChildren() do
		if c.Name == "BreakerSwitch" then
			switches[string.format("%02d", c:GetAttribute("ID"))] = c
		end
	end
	table.clear(used)
	used_count = 0
	local told = false
	local function step()
		local text = code.Text
		if text == "..." or not Toggles.AutoBreakerSolver.Value then
			return
		end
		if not told then
			told = true
			notify("Auto Breaker Solver: solving the breaker box...", 5)
		end
		if ebf and Options.AutoBreakerSolverMethod.Value == "Exploit" then
			local room = current_rooms:FindFirstChild("100")
			if ebf_thread or not (room and room:FindFirstChild("DoorToBreakDown")) then
				return
			end
			ebf_thread = task.spawn(function()
				repeat
					ebf:FireServer()
					task.wait(0.1)
				until not room:FindFirstChild("DoorToBreakDown")
				ebf_thread = nil
				notify("Auto Breaker Solver: the breaker box is solved", 5)
			end)
			return
		end
		local switch = switches[text]
		if text == "??" and used_count == 9 then
			for k = 1, 10 do
				local id = string.format("%02d", k)
				if not used[id] then
					switch = switches[id]
				end
			end
		end
		if not switch then
			return
		end
		if not used[text] then
			used[text] = true
			used_count += 1
		end
		local on = code.Frame.BackgroundTransparency == 0
		if switch:GetAttribute("Enabled") ~= on then
			switch:SetAttribute("Enabled", on)
			switch:FindFirstChild("PrismaticConstraint", true).TargetPosition = on and -0.2 or 0.2
			switch.Light.Material = on and Enum.Material.Neon or Enum.Material.Glass
			if on then
				switch.Light.Attachment.Spark:Emit(1)
			end
			switch.Sound.Pitch = on and 1.3 or 1.2
			switch.Sound:Play()
		end
	end
	table.insert(breaker_conns, code:GetPropertyChangedSignal("Text"):Connect(function()
		task.delay(0.1, step)
	end))
	if correct then
		table.insert(breaker_conns, correct:GetPropertyChangedSignal("Playing"):Connect(function()
			if correct.Playing then
				table.clear(used)
				used_count = 0
			end
		end))
	end
	step()
end

local function breaker_set(on)
	for _, c in breaker_conns do
		c:Disconnect()
	end
	table.clear(breaker_conns)
	if ebf_thread then
		task.cancel(ebf_thread)
		ebf_thread = nil
	end
	if on then
		for model in each("ElevatorBreaker") do
			solve_breaker(model)
		end
	end
end
watch("ElevatorBreaker", function(model)
	if Toggles.AutoBreakerSolver.Value then
		solve_breaker(model)
	end
end)
automation:AddDropdown("AutoBreakerSolverMethod", { Text = "Auto Breaker Solver Method", Values = ebf and { "Legit", "Exploit" } or { "Legit" },
	Default = "Legit" })
automation:AddToggle("AutoBreakerSolver", { Text = "Auto Breaker Box", Default = false, Callback = breaker_set })
automation:AddDivider()

-- library (room 50): the hint paper's UI has one ImageLabel per code digit (Name = its position, ImageRectOffset = its
-- shape), PermUI.Hints shows the shapes of the books found ("Icon", TextLabel = the digit). PL takes a code guess.
-- One thread runs while a library feature is on and room 50 is the latest room.
local pl = remotes:FindFirstChild("PL")
local shapes, size -- shape -> digit position and the code length, read once from whoever holds the paper
local library_thread

local function library_code()
	if not shapes then
		local backpack = local_player:FindFirstChildOfClass("Backpack")
		local paper = backpack and backpack:FindFirstChild("LibraryHintPaper")
		if not paper then
			for _, p in Services.players:GetPlayers() do
				paper = p.Character and p.Character:FindFirstChild("LibraryHintPaper")
				if paper then
					break
				end
			end
		end
		local ui = paper and paper:FindFirstChild("UI")
		if not ui then
			return "_____", 5
		end
		local map, n = {}, 0
		for _, img in ui:GetChildren() do
			local pos = img:IsA("ImageLabel") and tonumber(img.Name)
			if pos then
				map[img.ImageRectOffset.X .. "," .. img.ImageRectOffset.Y] = pos
				n += 1
			end
		end
		if n < 5 then
			return "_____", 5
		end
		shapes, size = map, n
	end
	local digits = table.create(size, "_")
	local perm = player_gui:FindFirstChild("PermUI")
	local hints = perm and perm:FindFirstChild("Hints")
	if hints then
		for _, icon in hints:GetChildren() do
			local pos = icon.Name == "Icon" and shapes[icon.ImageRectOffset.X .. "," .. icon.ImageRectOffset.Y]
			if pos then
				digits[pos] = icon.TextLabel.Text
			end
		end
	end
	local code = table.concat(digits)
	return code, select(2, code:gsub("_", ""))
end

local function unlocking()
	return Toggles.AutoLibrarySolver.Value and Options.AutoLibrarySetting.Value == "Unlock"
end

-- every value of the missing digits at Guesses Per Second (several per frame above the frame rate); returns when the
-- door opened, a new hint came in, you left the unlock distance or a setting changed
local function bruteforce(code, missing, padlock)
	notify(("Auto Library Code: bruteforcing %d missing digit(s)"):format(missing), 5)
	local chars, holes = {}, {}
	for i = 1, #code do
		chars[i] = code:sub(i, i)
		if chars[i] == "_" then
			table.insert(holes, i)
		end
	end
	local pattern, total, attempt, budget = "%0" .. missing .. "d", 10 ^ missing, 0, 1
	while attempt < total do
		while budget >= 1 and attempt < total do
			local digits = pattern:format(attempt)
			for k, i in holes do
				chars[i] = digits:sub(k, k)
			end
			pl:FireServer(table.concat(chars))
			attempt += 1
			budget -= 1
		end
		budget += task.wait() * Options.BruteforceGuessesPerSecond.Value
		if latest_room.Value ~= 50 or not (unlocking() and Toggles.BruteforceLibraryCode.Value)
			or distance(padlock) > Options.AutoLibraryDistance.Value or library_code() ~= code then
			return
		end
	end
end

local function library_loop()
	local shown, chatted, tried
	while latest_room.Value == 50 do
		local code, missing = library_code()
		if missing < 5 and code ~= shown and (Toggles.NotifyPadlock.Value or Toggles.AutoLibrarySolver.Value and Options.AutoLibrarySetting.Value == "Notify") then
			shown = code
			notify("Library Code: " .. code, 10)
		end
		if missing == 0 and not chatted and Toggles.NotifyChat and Toggles.NotifyChat.Value then
			chatted = true
			local channels = Services.text_chat:FindFirstChild("TextChannels")
			local general = channels and channels:FindFirstChild("RBXGeneral")
			if general then
				pcall(general.SendAsync, general, "Library Code: " .. code)
			end
		end
		if pl and unlocking() then
			local room = room_model(50)
			local door = room and room:FindFirstChild("Door")
			local padlock = door and door:FindFirstChild("Padlock")
			if padlock and distance(padlock) <= Options.AutoLibraryDistance.Value then
				if missing == 0 then
					if code ~= tried then
						tried = code
						notify("Auto Library Code: unlocking with " .. code, 5)
						pl:FireServer(code)
					end
				elseif shapes and Toggles.BruteforceLibraryCode.Value then
					bruteforce(code, missing, padlock)
				end
			end
		end
		task.wait(0.1)
	end
	library_thread = nil
end

local function library_refresh()
	local want = latest_room.Value == 50 and (Toggles.NotifyPadlock.Value or Toggles.AutoLibrarySolver.Value)
	if want and not library_thread then
		library_thread = task.spawn(library_loop)
	elseif not want and library_thread then
		task.cancel(library_thread)
		library_thread = nil
	end
end

automation:AddToggle("AutoLibrarySolver", { Text = "Auto Library Code", Default = false, Callback = library_refresh })
automation:AddDropdown("AutoLibrarySetting", { Text = "Auto Library Code Setting", Values = { "Notify", "Unlock" }, Default = "Unlock" })
local unlock_box = automation:AddDependencyBox()
unlock_box:AddSlider("AutoLibraryDistance", { Text = "Unlock Distance", Default = 20, Min = 1, Max = 100, Rounding = 0, Compact = true })
unlock_box:AddToggle("BruteforceLibraryCode", { Text = "Bruteforce Code", Default = false })
unlock_box:AddSlider("BruteforceGuessesPerSecond", { Text = "Guesses Per Second", Default = 250, Min = 100, Max = 500, Rounding = 0,
	Compact = true, Suffix = "/s" })
unlock_box:AddLabel("This will bruteforce the code no matter how many digits are missing. You must be within the unlock distance.", true)
unlock_box:SetupDependencies({ { Options.AutoLibrarySetting, "Unlock" } })
automation:AddDivider()
automation:AddToggle("NotifyPadlock", { Text = "Notify Library Code", Default = false, Callback = library_refresh })
table.insert(latest_hooks, library_refresh)

if not floor.hotel_minus then
	return
end

--[[ Hotel- ]]
local exploits_box = tabs.floor:AddRightGroupbox("Exploits")
local revive = remotes:FindFirstChild("Revive")
if revive then
	local revive_conn
	exploits_box:AddToggle("InfRevives", { Text = "Infinite Revives", Default = false, Callback = function(on)
		if on and not revive_conn then
			revive_conn = local_player:GetAttributeChangedSignal("Alive"):Connect(function()
				if not local_player:GetAttribute("Alive") then
					task.delay(1.25, revive.FireServer, revive)
				end
			end)
			if not local_player:GetAttribute("Alive") then
				revive:FireServer()
			end
		elseif not on and revive_conn then
			revive_conn:Disconnect()
			revive_conn = nil
		end
	end })
end

-- crucifixes from the pre-run shop: one list entry per item, only while the room 0 elevator shop is open
local pre_run = remotes:FindFirstChild("PreRunShop")
if pre_run then
	exploits_box:AddDivider()
	exploits_box:AddSlider("CrucfixBuyAmount", { Text = "Amount", Default = 1, Min = 1, Max = 5, Rounding = 0, Compact = true })
	exploits_box:AddButton({ Text = "Buy Crucifix(es)", Func = function()
		local shop = main_ui:FindFirstChild("ItemShop")
		if not (shop and shop.Visible) then
			return notify("Buy Crucifix(es): you can not buy items right now, are you in the room 0 elevator?", 5)
		end
		pre_run:FireServer(table.create(Options.CrucfixBuyAmount.Value, "Crucifix"))
	end })
end

-- GameData.ChaseStart: the room the next chase event starts at
local chase_start = game_data:FindFirstChild("ChaseStart")
if chase_start then
	local function predict()
		local d = chase_start.Value - latest_room.Value
		if d > 0 and d < 4 then
			notify(("Event Prediction: there may be an event in %d room(s)."):format(d), 10)
		end
	end
	tabs.floor:AddRightGroupbox("Notifier"):AddToggle("EventPrediction", { Text = "Event Prediction", Default = false, Callback = function(on)
		if on then
			predict()
		end
	end })
	table.insert(latest_hooks, function()
		if Toggles.EventPrediction.Value then
			predict()
		end
	end)
end

-- infinite jack: you die, the nearest hiding spot becomes reachable from anywhere, then every frame you enter it (Jack)
-- and leave it (CamLock). Runs until the spot is gone, a second press or unload.
local cam_lock = remotes:FindFirstChild("CamLock")
if cam_lock then
	local jack_conn
	tabs.floor:AddRightGroupbox("Trolling"):AddButton({ Text = "Infinite Jack", DoubleClick = true, Func = function()
		if jack_conn then
			jack_conn:Disconnect()
			jack_conn = nil
			return
		end
		local closet, best = nil, math.huge
		for _, room in current_rooms:GetChildren() do
			local assets = room:FindFirstChild("Assets")
			if assets then
				for _, a in assets:GetChildren() do
					if a:IsA("Model") and a:GetAttribute("LoadModule") ~= "Bed" and a:FindFirstChild("HidePrompt") and a:FindFirstChild("HiddenPlayer") then
						local d = distance(a)
						if d < best then
							closet, best = a, d
						end
					end
				end
			end
		end
		if not (closet and humanoid) then
			return notify("Infinite Jack: no hiding spot found", 4)
		end
		local prompt = closet.HidePrompt
		prompt.MaxActivationDistance = 9999
		humanoid.Health = 0
		task.wait(0.075)
		jack_conn = signal(Services.run_service.RenderStepped:Connect(function()
			if not closet.Parent then
				jack_conn:Disconnect()
				jack_conn = nil
				return
			end
			if humanoid and humanoid.Health > 0 then
				humanoid.Health = 0
			end
			fire_prompt(prompt)
			cam_lock:FireServer()
		end))
	end })
end
end)
load_part('floor_mines', function()
-- floor tab, The Mines (daily runs: the Mines entities + the ladder bypass): anti Giggle / Gloom egg, anti seek flood /
-- bridge fall / pipe gap, max floor angle, the ladder anticheat bypass, Beat Door 200, auto anchor solver
if is_lobby or not (floor.mines or floor.daily) then
	return
end

--[[ entity ]]
local entity = tabs.floor:AddLeftGroupbox("Entity")

local function giggle(ceiling, on)
	local hitbox = ceiling:WaitForChild("Hitbox", 5)
	if hitbox then
		hitbox.CanTouch = not on
	end
end
entity:AddToggle("AntiGiggle", { Text = "Anti Giggle", Default = false, Callback = function(on)
	for c in each("GiggleCeiling") do
		task.spawn(giggle, c, on)
	end
end })
watch("GiggleCeiling", function(c)
	if Toggles.AntiGiggle.Value then
		giggle(c, true)
	end
end)

-- the eggs of a gloombat pile hatch on touch
entity:AddToggle("AntiGloomEgg", { Text = "Anti Gloom Egg", Default = false, Callback = function(on)
	for egg in each("Egg") do
		if egg:IsA("BasePart") then
			egg.CanTouch = not on
		end
	end
end })
watch("Egg", function(egg)
	if Toggles.AntiGloomEgg.Value and egg:IsA("BasePart") then
		egg.CanTouch = false
	end
end)

--[[ obstructions ]]
if floor.mines then
	-- the door 200 flood: its water line becomes a floor
	entity:AddToggle("AntiSeekFlood", { Text = "Anti Seek Flood", Default = false, Callback = function(on)
		for line in each("SeekFloodline") do
			line.CanCollide = on
		end
	end })
	watch("SeekFloodline", function(line)
		if Toggles.AntiSeekFlood.Value then
			line.CanCollide = true
		end
	end)
	entity:AddDivider()

	-- bridges: a solid white copy of the bridge's side barrier, moved across under the planks, so a dropping plank is no
	-- fall. pipes: a white platform 20 studs over the gap's kill brick.
	local bridges, pipes = {}, {}
	local function bridge(barrier)
		if bridges[barrier] or not barrier:IsA("BasePart") or barrier.Size.Y ~= 2.75 or barrier.Rotation.X % 180 ~= 0 then
			return
		end
		for b in bridges do
			if not b.Parent then
				bridges[b] = nil
			end
		end
		local c = barrier:Clone()
		c.CFrame *= CFrame.new(0, 0, -5)
		c.Size = Vector3.new(c.Size.X, c.Size.Y, 11)
		c.Color = Color3.new(1, 1, 1)
		c.Transparency = 0
		c.Name = "AntiBridge"
		c.Parent = barrier.Parent
		bridges[barrier] = c
	end
	local function pipe(brick)
		if pipes[brick] or not brick:IsA("BasePart") or not brick.Parent or brick.Parent.Name ~= "Assets" then
			return
		end
		for b in pipes do
			if not b.Parent then
				pipes[b] = nil
			end
		end
		-- a copy of a kill brick: never touch, always collide
		local c = brick:Clone()
		c.Position += Vector3.new(0, 20, 0)
		c.Size = Vector3.new(9, 4, c.Size.Z)
		c.Color = Color3.new(1, 1, 1)
		c.Transparency = 0
		c.CanTouch = false
		c.CanCollide = true
		c.Name = "AntiPipeGap"
		c.Parent = brick.Parent
		pipes[brick] = c
	end
	local function clear(set)
		for _, c in set do
			c:Destroy()
		end
		table.clear(set)
	end

	entity:AddToggle("AntiBridgeFall", { Text = "Anti Bridge Fall", Default = false, Callback = function(on)
		if not on then
			return clear(bridges)
		end
		for b in each("PlayerBarrier") do
			bridge(b)
		end
	end })
	watch("PlayerBarrier", function(b)
		if Toggles.AntiBridgeFall.Value then
			bridge(b)
		end
	end)
	entity:AddToggle("AntiPipeGap", { Text = "Anti Pipe Gap", Default = false, Callback = function(on)
		if not on then
			return clear(pipes)
		end
		for b in each("KillBrick") do
			pipe(b)
		end
	end })
	watch("KillBrick", function(b)
		if Toggles.AntiPipeGap.Value then
			pipe(b)
		end
	end)

	tabs.floor:AddRightGroupbox("Movement"):AddSlider("MaxSlopeAngle", { Text = "Max Floor Angle", Default = 45, Min = 0, Max = 90,
		Rounding = 0, Callback = function(v)
			if humanoid then
				humanoid.MaxSlopeAngle = v
			end
		end })
	on_character(function()
		if humanoid then
			humanoid.MaxSlopeAngle = Options.MaxSlopeAngle.Value
		end
	end)
end

--[[ anticheat bypass ]]
-- the server stops checking movement while you climb a ladder: once the character climbs, the client drops its own
-- Climbing flag and walks off while the server still has it on the ladder. Mines cutscenes and the Halt hallway end
-- that; ClimbLadder ends it on purpose.
local exploits = tabs.floor:AddRightGroupbox("Exploits")
local breakers = { GrumbleNestEnd = "Grumble End", SeekIntroMines = "Seek Chase #1", SeekIntroMines2 = "Seek Chase #2" }
local bypass_conns, climb_conn = {}, nil
esp_colors.Ladder = Color3.fromRGB(255, 200, 60)

local function ladder_esp(on)
	if not on then
		return esp_clear("Ladder")
	end
	for l in each("Ladder") do
		if l:IsA("Model") then
			esp_add(l, "Ladder", "Ladder")
		end
	end
end

-- again: wait for the next ladder
local function stop_bypass(again)
	if not ac_bypassed then
		return
	end
	ac_bypassed = false
	local climb = remotes:FindFirstChild("ClimbLadder")
	if climb then
		climb:FireServer()
	end
	if again then
		ladder_esp(true)
	end
end

local function watch_climb(c)
	if climb_conn then
		climb_conn:Disconnect()
	end
	climb_conn = c:GetAttributeChangedSignal("Climbing"):Connect(function()
		if not c:GetAttribute("Climbing") then
			return
		end
		task.wait(0.25)
		if not Toggles.TheMinesAnticheatBypass.Value then
			return
		end
		ac_bypassed = true
		c:SetAttribute("Climbing", false)
		ladder_esp(false)
		notify("Anticheat Bypass: bypassed the anticheat. It lasts until the next cutscene.", 7)
	end)
end

exploits:AddToggle("TheMinesAnticheatBypass", { Text = floor.mines and "Anticheat Bypass" or "Anticheat Bypass (Mines Only)", Default = false,
	Callback = function(on)
		if on and not bypass_conns[1] then
			if floor.mines then
				notify("Anticheat Bypass: climb a ladder (Ladder ESP is on), do not move while on it.", 10)
			end
			if not ac_bypassed then
				ladder_esp(true)
			end
			if character then
				watch_climb(character)
			end
			bypass_conns[1] = local_player:GetAttributeChangedSignal("Alive"):Connect(function()
				if local_player:GetAttribute("Alive") == false then
					stop_bypass(true)
				end
			end)
			local cutscene = floor.mines and remotes:FindFirstChild("Cutscene")
			if cutscene then
				bypass_conns[2] = cutscene.OnClientEvent:Connect(function(name)
					if ac_bypassed and breakers[name] then
						notify(("Anticheat Bypass: %s has broken the bypass, climb a ladder again."):format(breakers[name]), 7)
						stop_bypass(true)
					end
				end)
			end
		elseif not on and bypass_conns[1] then
			for _, c in bypass_conns do
				c:Disconnect()
			end
			table.clear(bypass_conns)
			if climb_conn then
				climb_conn:Disconnect()
				climb_conn = nil
			end
			ladder_esp(false)
			stop_bypass()
		end
	end })
on_character(function(c)
	if Toggles.TheMinesAnticheatBypass.Value then
		watch_climb(c)
	end
end)
watch("Ladder", function(l)
	if Toggles.TheMinesAnticheatBypass.Value and not ac_bypassed and l:IsA("Model") then
		esp_add(l, "Ladder", "Ladder")
	end
end)
-- Halt's hallway resets the climb
table.insert(room_hooks, function(n)
	local room = ac_bypassed and Toggles.TheMinesAnticheatBypass.Value and room_model(n)
	if room and (room:GetAttribute("RawName") or room:GetAttribute("OriginalName")) == "Mines_HaltHallway" then
		notify("Anticheat Bypass: Halt has broken the bypass, climb a ladder again.", 7)
		stop_bypass(true)
	end
end)

if not floor.mines then
	return
end

--[[ automation ]]
local automation = tabs.floor:AddRightGroupbox("Automation")

-- door 200 (room 100): drain the dam's 3 floods (turn every enabled valve of FloodN.Pumps until PlayerBarriersN is gone,
-- then sit out the sewer cutscene), then pull the generator lever for the bridge, then back to where you were
local door_thread
local function door_200(room, dam)
	bypass_paused = true
	local back = root_part.CFrame
	local cutscene = remotes:FindFirstChild("Cutscene")
	local cutscene_at = 0
	local conn = cutscene and cutscene.OnClientEvent:Connect(function(name)
		if name == "SewerSeekDrain" or name == "SewerSeekLower" then
			cutscene_at = os.clock()
		end
	end)
	for stage = 1, 3 do
		notify(("Beat Door 200: waiting for stage %d/3..."):format(stage), 3)
		-- this stage's barriers; none while another stage's are up (this one is done)
		local barriers
		while alive do
			barriers = dam:FindFirstChild("PlayerBarriers" .. stage)
			if barriers or dam:FindFirstChild("PlayerBarriers1") or dam:FindFirstChild("PlayerBarriers2")
				or dam:FindFirstChild("PlayerBarriers3") or dam:FindFirstChild("PlayerBarriers4") then
				break
			end
			task.wait(0.25)
		end
		if barriers then
			notify(("Beat Door 200: solving stage %d/3..."):format(stage), 3)
			local started = os.clock()
			local flood = dam:FindFirstChild("Flood" .. stage)
			local pumps = flood and flood:FindFirstChild("Pumps")
			while pumps and alive and barriers:IsDescendantOf(dam) do
				local turned = false
				for _, pump in pumps:GetChildren() do
					local wheel = pump:FindFirstChild("Wheel")
					local prompt = wheel and wheel:FindFirstChild("ValvePrompt")
					if prompt and prompt.Enabled and character then
						character:PivotTo(wheel:GetPivot())
						task.wait(0.25)
						fire_prompt(prompt)
						task.wait(0.25)
						turned = true
					end
					if not barriers:IsDescendantOf(dam) then
						break
					end
				end
				if not turned then
					task.wait(0.25)
				end
			end
			notify("Beat Door 200: waiting for the cutscene to finish...", 3)
			local t = os.clock()
			while cutscene_at < started and os.clock() - t < 15 do
				task.wait(0.25)
			end
			t = os.clock()
			while root_part and root_part.Anchored and os.clock() - t < 30 do
				task.wait(0.25)
			end
			task.wait(0.5)
		end
	end
	if conn then
		conn:Disconnect()
	end
	if not alive then
		bypass_paused = false
		return
	end

	notify("Beat Door 200: locating generator...", 3)
	local generator = room:FindFirstChild("MinesGenerator", true)
	local lever = generator and generator:FindFirstChild("Lever")
	local prompt = lever and lever:FindFirstChild("LeverPrompt")
	if prompt and generator.PrimaryPart then
		character:PivotTo(generator.PrimaryPart.CFrame)
		while alive and not prompt.Enabled do
			task.wait(0.25)
		end
		notify("Beat Door 200: powering up the bridge...", 3)
		character:PivotTo(generator.PrimaryPart.CFrame)
		task.wait(0.25)
		fire_prompt(prompt)
		task.wait(0.5)
	end
	notify("Beat Door 200: completed!", 4)
	if character then
		character:PivotTo(back)
	end
	bypass_paused = false
end
automation:AddButton({ Text = "Beat Door 200", DoubleClick = true, Func = function()
	if door_thread and coroutine.status(door_thread) ~= "dead" then
		task.cancel(door_thread)
		door_thread = nil
		bypass_paused = false
		return notify("Beat Door 200: stopped.", 3)
	end
	local n = latest_room.Value
	if not (alive and root_part) then
		return notify("Beat Door 200: you are dead.", 4)
	elseif n < 99 then
		return notify("Beat Door 200: you haven't reached door 200.", 5)
	end
	local room = room_model(n)
	local dam = room and room:FindFirstChild("_DamHandler")
	if not dam then
		return notify("Beat Door 200: the dam is not loaded in yet.", 5)
	end
	notify("Beat Door 200: starting completion sequence... (press again to stop)", 4)
	door_thread = task.spawn(door_200, room, dam)
end })
Library:OnUnload(function()
	if door_thread then
		task.cancel(door_thread)
	end
end)
automation:AddDivider()

-- door 150 (room 50): the hint frame names the anchor to activate next and its code; that anchor's RemoteFunction takes it
local anchor_thread
local solving = {}
watch("MinesAnchor", function() end) -- registers the name for each()
automation:AddToggle("AutoAnchorSolver", { Text = "Auto Anchor Solver", Default = false, Callback = function(on)
	if on and not anchor_thread then
		anchor_thread = task.spawn(function()
			while true do
				local hint = latest_room.Value == 50 and main_ui.MainFrame:FindFirstChild("AnchorHintFrame")
				local letter = hint and hint:FindFirstChild("AnchorCode")
				local code = hint and hint:FindFirstChild("Code")
				if letter and code then
					letter, code = letter.Text, code.Text
					for anchor in each("MinesAnchor") do
						local sign = anchor:FindFirstChild("Sign")
						sign = sign and sign:FindFirstChildWhichIsA("TextLabel", true)
						local remote = anchor:FindFirstChildOfClass("RemoteFunction")
						if remote and sign and not solving[anchor] and not anchor:GetAttribute("Activated") and sign.Text == letter then
							solving[anchor] = true
							task.spawn(function()
								local ok, solved = pcall(remote.InvokeServer, remote, code)
								if ok and solved then
									notify(("Auto Anchor Solver: solved anchor %s with the code %s"):format(letter, code), 5)
								end
								solving[anchor] = nil
							end)
						end
					end
				end
				task.wait(0.5)
			end
		end)
	elseif not on and anchor_thread then
		task.cancel(anchor_thread)
		anchor_thread = nil
	end
end })

--[[ seek path ]]
-- the Seek chases (rooms 42-50 minecart, 69-80) run along RunnerNodes parts numbered in their names; junction nodes
-- (ForceConnect) branch. The server sends the minecart tree with SendRunnerNodes (per node a buffer: u16 node, right,
-- straight, left ids, u8 which of the three reaches the end). Without it a node goes on to the next number, a junction
-- to the nearest higher node that is not up to 20 numbers before a DeathType node.
local path_box = tabs.floor:AddRightGroupbox("Visuals")
local trees, drawn = {}, {}
local path_folder, runner_conn

local function chase_nodes(folder)
	local room = folder.Parent and tonumber(folder.Parent.Name)
	return room and (room >= 42 and room <= 50 or room >= 69 and room <= 80)
end

local function draw_path(folder)
	if drawn[folder] then
		drawn[folder]:Destroy()
		drawn[folder] = nil
	end
	if not (path_folder and chase_nodes(folder)) then
		return
	end
	local nodes, bad, first, start = {}, {}, math.huge, nil
	for _, n in folder:GetChildren() do
		local id = n:IsA("BasePart") and tonumber((n.Name:gsub("%D", "")))
		if id then
			nodes[id] = n
			first = math.min(first, id)
			if n:HasTag("StartNode") then
				start = id
			end
			if n:GetAttribute("DeathType") ~= nil then
				for i = id - 20, id do
					bad[i] = true
				end
			end
		end
	end
	for id, n in nodes do
		local prev = nodes[id - 1]
		if prev and prev:GetAttribute("ForceConnect") and n:GetAttribute("DeathType") == nil then
			bad[id] = nil
		end
	end

	local tree, points, seen = trees[folder], {}, {}
	local id = start or nodes[first] and first
	while id and not seen[id] do
		seen[id] = true
		local n = nodes[id]
		table.insert(points, n.Position)
		if n:HasTag("EndNode") then
			break
		end
		local nxt = tree and nodes[tree[id]] and tree[id]
		if not nxt and not n:GetAttribute("ForceConnect") and nodes[id + 1] and not bad[id + 1] then
			nxt = id + 1
		elseif not nxt then
			local best = math.huge
			for other, o in nodes do
				if other > id and not bad[other] then
					local d = (o.Position - n.Position).Magnitude
					if d < best then
						best, nxt = d, other
					end
				end
			end
		end
		id = nxt
	end

	local color, size = Options.MinecartPathVisualiserColor.Value, Options.MinecartPathLineThickness.Value
	local line = Options.MinecartPathVisualiserType.Value == "Line"
	local f = Instance.new("Folder")
	for i = 1, line and #points - 1 or #points do
		local a, b = points[i], points[i + 1]
		local p = Instance.new("Part")
		p.Anchored = true
		p.CanCollide = false
		p.CanTouch = false
		p.CanQuery = false
		p.CastShadow = false
		p.Material = Enum.Material.Neon
		p.Color = color
		if line then
			p.Size = Vector3.new(size, size, (b - a).Magnitude)
			p.CFrame = CFrame.lookAt((a + b) / 2, b)
		else
			p.Shape = Enum.PartType.Ball
			p.Size = Vector3.one * size * 2
			p.Position = a
		end
		p.Parent = f
	end
	f.Parent = path_folder
	drawn[folder] = f
end

local function redraw()
	if not path_folder then
		return
	end
	for folder, f in drawn do
		if not folder:IsDescendantOf(workspace) then
			f:Destroy()
			drawn[folder] = nil
		end
	end
	for folder in trees do
		if not folder:IsDescendantOf(workspace) then
			trees[folder] = nil
		end
	end
	for folder in each("RunnerNodes") do
		draw_path(folder)
	end
end

path_box:AddToggle("MinecartPathVisualiser", { Text = "Show Seek Path", Default = false, Callback = function(on)
	if on and not path_folder then
		path_folder = Instance.new("Folder")
		path_folder.Name = "\0"
		path_folder.Parent = workspace
		local send = remotes:FindFirstChild("SendRunnerNodes")
		if send then
			runner_conn = send.OnClientEvent:Connect(function(list, folder)
				if not (folder and folder.Parent) then
					return
				end
				local tree = {}
				for _, b in list do
					local to = buffer.readu8(b, 8)
					if to <= 2 then
						tree[buffer.readu16(b, 0)] = buffer.readu16(b, 2 + to * 2)
					end
				end
				trees[folder] = tree
				draw_path(folder)
			end)
		end
		redraw()
	elseif not on and path_folder then
		if runner_conn then
			runner_conn:Disconnect()
			runner_conn = nil
		end
		path_folder:Destroy()
		path_folder = nil
		table.clear(drawn)
		table.clear(trees)
	end
end }):AddColorPicker("MinecartPathVisualiserColor", { Default = Color3.new(0, 1, 0), Callback = redraw })
path_box:AddDropdown("MinecartPathVisualiserType", { Text = "Path Type", Values = { "Line", "Node" }, Default = "Line", Callback = redraw })
path_box:AddSlider("MinecartPathLineThickness", { Text = "Line Thickness", Default = 0.5, Min = 0.1, Max = 1.5, Rounding = 1, Callback = redraw })

-- the nodes stream in after their folder; later ones are caught by the redraw on every new door
watch("RunnerNodes", function(folder)
	if not (path_folder and chase_nodes(folder)) then
		return
	end
	for _ = 1, 50 do
		if folder:FindFirstChildWhichIsA("BasePart") then
			break
		end
		task.wait(0.1)
	end
	task.wait(0.5)
	draw_path(folder)
end)
table.insert(latest_hooks, redraw)
end)
load_part('floor_rooms', function()
-- floor tab, The Rooms: Auto Rooms V3 (PathfindingService walk to the latest room's exit, a free Rooms_Locker while
-- A-60 / A-120 is out, gold / stardust on the way), smooth look, path node visuals, debug info
if not floor.rooms then
	return
end

local cam_lock = remotes:FindFirstChild("CamLock")
local root_height = Vector3.new(0, 2.5, 0) -- root part above the floor
-- a point the bot got stuck at gets a PathfindingModifier region labelled "blocked": the next path pays 8x to cross it
local path = Services.pathfinding:CreatePath({ AgentCanJump = false, AgentCanClimb = false, WaypointSpacing = 2,
	AgentRadius = 1, Costs = { blocked = 8 } })
local nodes, blocks = Instance.new("Folder"), Instance.new("Folder")
nodes.Parent = workspace
blocks.Parent = workspace
Library:OnUnload(function()
	nodes:Destroy()
	blocks:Destroy()
end)
local view_params = RaycastParams.new()
view_params.FilterType = Enum.RaycastFilterType.Exclude
view_params.RespectCanCollide = false

local bot_thread, walk_conn, debug_label
local state = "IDLE" -- MOVING, MUSTHIDE (entity out, not hidden yet), HIDING, UNHIDING (entity gone, still inside)
local points -- the path being walked
local locker -- the locker the bot heads for while an entity is out
local block_room -- the room the blocked points were made in
local entities = setmetatable({}, { __mode = "k" }) -- A-60 / A-120 models
local skipped = setmetatable({}, { __mode = "k" }) -- loot the bot does not go for again
local loot_kinds = { GoldPile = "Gold", StardustPickup = "Stardust" }

on_entity(function(model)
	if model.Name == "A60" or model.Name == "A120" then
		entities[model] = true
	end
end)
-- the bot reads these through each()
for _, name in { "Rooms_Locker", "GoldPile", "StardustPickup" } do
	watch(name, function() end)
end

-- the model waits below the map until it attacks
local function entity_out()
	for e in entities do
		local part = e.Parent and main_part(e)
		if part and part.Position.Y > -10 then
			return true
		end
	end
	return false
end

local function hiding()
	return character:GetAttribute("Hiding") == true or collision_part ~= nil and collision_part.Anchored
end

local function show(text, ...)
	if Toggles.AutoRoomsDebug.Value then
		debug_label:SetText(string.format(text, ...))
	end
end

local function draw_nodes()
	nodes:ClearAllChildren()
	if not (points and Toggles.ShowAutoRoomsPathNodes.Value) then
		return
	end
	local color = state == "MUSTHIDE" and Color3.new(1, 1, 0) or Color3.new(1, 1, 1)
	for _, wp in points do
		local p = Instance.new("Part")
		p.Shape = Enum.PartType.Ball
		p.Size = Vector3.one
		p.Material = Enum.Material.ForceField
		p.Color = color
		p.Position = wp.Position
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.Parent = nodes
	end
end

-- Main_Game camera angles in degrees (ax yaw, ay pitch); the game eases its camera to the *_t targets
local function look(pos)
	local m = main_game_src
	if m.ax_t == nil then
		return
	end
	-- waypoints lie on the floor: aim at body height so the view stays level on flat ground
	local d = (pos + root_height - root_part.Position).Unit
	m.ax_t += (math.deg(math.atan2(-d.X, -d.Z)) - m.ax_t + 180) % 360 - 180
	m.ay_t = math.clamp(math.deg(math.asin(d.Y)), -65, 65)
end

-- true once the humanoid reached pos, false when the stuck delay ran out first
local function walk(pos)
	local reached = false
	walk_conn = humanoid.MoveToFinished:Connect(function(ok)
		reached = reached or ok
	end)
	humanoid:MoveTo(pos)
	local smooth = Toggles.AutoRoomsSmoothLook
	local limit = os.clock() + Options.AutoRoomsStuckDelay.Value
	repeat
		task.wait()
		if smooth and smooth.Value then
			look(pos)
		end
	until reached or os.clock() > limit
	walk_conn:Disconnect()
	return reached
end

local function nearest_locker()
	local origin = root_part.Position
	local best, best_d = nil, math.huge
	for l in each("Rooms_Locker") do
		local inside = l:FindFirstChild("HiddenPlayer")
		if inside and not inside.Value then
			local pos = l:GetPivot().Position
			local offset = pos - origin
			local d = offset:Dot(offset)
			if pos.Y > -10 and d < best_d then
				best, best_d = l, d
			end
		end
	end
	return best
end

-- enter the locker once its prompt is in reach and nothing is in between, then sit at its pivot
local function try_hide()
	local prompt = locker:FindFirstChild("HidePrompt")
	local part = main_part(locker)
	if not (prompt and part) or distance(locker) > prompt.MaxActivationDistance then
		return
	end
	-- the locker's parts can be in a collision group the ray would pass through
	local group = part.CollisionGroup
	part.CollisionGroup = "Default"
	view_params.FilterDescendantsInstances = { character, nodes, blocks }
	local origin = root_part.Position
	local hit = workspace:Raycast(origin, (locker:GetPivot().Position - origin).Unit * 100, view_params)
	part.CollisionGroup = group
	if hit and hit.Instance:IsDescendantOf(locker) then
		fire_prompt(prompt)
		task.wait(0.075)
		if hiding() then
			root_part.CFrame = locker:GetPivot()
		end
	end
end

local function find_loot(room)
	local what = Options.AutoRoomsCollectLootWhat.Value
	for name, kind in loot_kinds do
		if what[kind] then
			for m in each(name) do
				if not skipped[m] and m.PrimaryPart and (name ~= "GoldPile" or m:GetAttribute("GoldValue")) and m:IsDescendantOf(room) then
					return m
				end
			end
		end
	end
end

-- one round: goal for the current state, a path to it, walked until the state, the room or the goal changes
local function step()
	local threat, hidden = entity_out(), hiding()
	state = threat and (hidden and "HIDING" or "MUSTHIDE") or hidden and "UNHIDING" or "MOVING"
	if hidden then
		show("State: %s", state)
		if not threat and cam_lock then
			cam_lock:FireServer()
			locker = nil
		end
		task.wait(threat and 0.25 or 0.5)
		return
	end
	local n = latest_room.Value
	local goal, kind, loot
	if threat then
		if not (locker and locker.Parent and not locker.HiddenPlayer.Value and distance(locker) < 250) then
			locker = nearest_locker()
		end
		if not locker then
			show("State: %s\nno free locker", state)
			task.wait(0.1)
			return
		end
		try_hide()
		if hiding() then
			return
		end
		goal, kind = main_part(locker), "LOCKER"
	else
		local room = room_model(n)
		if not room then
			task.wait(0.1)
			return
		end
		if n ~= block_room then
			block_room = n
			blocks:ClearAllChildren()
		end
		if Toggles.AutoRoomsCollectLoot.Value and (room:GetAttribute("RawName") or room:GetAttribute("OriginalName")) ~= "Rooms_End" then
			loot = find_loot(room)
		end
		goal, kind = loot and loot.PrimaryPart or room:FindFirstChild("RoomExit"), loot and "LOOT" or "EXIT"
	end
	if not goal then
		task.wait(0.1)
		return
	end

	local ok = pcall(path.ComputeAsync, path, root_part.Position - root_height, goal.Position)
	points = ok and path.Status == Enum.PathStatus.Success and path:GetWaypoints() or nil
	draw_nodes()
	if not points then
		show("State: %s\nGoal: %s, room %d\nno path", state, kind, n)
		if loot then
			skipped[loot] = true
			notify("Auto Rooms V3: Skipping loot, no waypoints found.", 2)
		else
			walk(goal.Position) -- no path: straight at it
		end
		return
	end
	local count = #points
	for i, wp in points do
		if entity_out() ~= threat or loot and not loot.Parent or kind == "EXIT" and latest_room.Value ~= n then
			break
		end
		if threat then
			try_hide()
			if hiding() then
				break
			end
		end
		show("State: %s\nGoal: %s, room %d\nWaypoint: %d / %d", state, kind, n, i, count)
		if not walk(wp.Position) then
			-- stuck: the next path goes around this point
			local b = Instance.new("Part")
			Instance.new("PathfindingModifier", b).Label = "blocked"
			b.Size = Vector3.new(1, 10, 1)
			b.Position = wp.Position + Vector3.new(0, 5, 0)
			b.Color = Color3.fromRGB(255, 130, 30)
			b.Material = Enum.Material.Neon
			b.Anchored = true
			b.CanCollide = false
			b.Transparency = Toggles.ShowAutoRoomsPathNodes.Value and 0.9 or 1
			b.Parent = blocks
			show("State: %s\nGoal: %s, room %d\nstuck at waypoint %d, recalculating", state, kind, n, i)
			break
		end
	end
	if loot and loot.Parent then
		-- at the loot: keep stepping onto it and use its prompt, 2.5 s at most
		local prompt = loot:FindFirstChildWhichIsA("ProximityPrompt", true)
		local limit = os.clock() + 2.5
		while loot.Parent and os.clock() < limit and not entity_out() do
			humanoid:MoveTo(goal.Position)
			if prompt and distance(goal) <= prompt.MaxActivationDistance then
				fire_prompt(prompt)
			end
			task.wait(0.1)
		end
		skipped[loot] = true
	end
end

local function stop()
	if walk_conn then
		walk_conn:Disconnect()
	end
	if humanoid and root_part then
		humanoid:Move(Vector3.zero)
		humanoid.WalkToPart = nil
		humanoid.WalkToPoint = root_part.Position
	end
	points, locker, block_room, state = nil, nil, nil, "IDLE"
	nodes:ClearAllChildren()
	blocks:ClearAllChildren()
	debug_label:SetText("State: IDLE")
	notify("Auto Rooms V3: Stopped.", 3)
end

local function run()
	while true do
		if latest_room.Value >= 1000 then
			notify("Auto Rooms V3: You have reached A-1000", 10)
			break
		elseif not alive then
			notify("Auto Rooms V3: You died, disabling Auto Rooms...", 5)
			break
		end
		-- as mspaint: A-90 is left to Anti A90, no acceleration so the walk stops on the waypoints
		local t = Toggles.AntiA90
		if t and not t.Value then
			t:SetValue(true)
		end
		t = Toggles.NoAcceleration
		if t and not t.Value then
			t:SetValue(true)
		end
		if humanoid and root_part then
			step()
		end
		task.wait()
	end
	bot_thread = nil
	stop()
	Toggles.AutoRooms:SetValue(false)
end

--[[ menu ]]
local box = tabs.floor:AddRightGroupbox("Automation")
box:AddToggle("AutoRooms", { Text = "Auto Rooms V3", Default = false, Callback = function(on)
	if on and not bot_thread then
		bot_thread = task.spawn(run)
	elseif not on and bot_thread then
		task.cancel(bot_thread)
		bot_thread = nil
		stop()
	end
end })
box:AddDivider()
if main_game_src then
	box:AddToggle("AutoRoomsSmoothLook", { Text = "Smooth Look", Default = false })
end
box:AddDropdown("AutoRoomsCollectLootWhat", { Text = "What to collect", Values = { "Gold", "Stardust" }, Default = { "Stardust" },
	Multi = true, AllowNull = false })
box:AddToggle("AutoRoomsCollectLoot", { Text = "Collect Loot", Default = false })
box:AddSlider("AutoRoomsStuckDelay", { Text = "Auto Rooms Stuck Delay", Default = 1.15, Min = 0.4, Max = 2, Rounding = 2, Compact = true })
box:AddDivider()
box:AddToggle("AutoRoomsDebug", { Text = "Show Debug Info", Default = false })
local debug_box = box:AddDependencyBox()
debug_label = debug_box:AddLabel("State: IDLE", true)
debug_box:SetupDependencies({ { Toggles.AutoRoomsDebug, true } })
box:AddToggle("ShowAutoRoomsPathNodes", { Text = "Show Pathfinding Nodes", Default = false, Callback = function(on)
	draw_nodes()
	for _, b in blocks:GetChildren() do
		b.Transparency = on and 0.9 or 1
	end
end })
box:AddDivider()
box:AddLabel('Recommended Settings:\nWalkspeed: <font color="rgb(66, 215, 245)">35 or lower</font>\nSpeed Bypass: <font color="rgb(52, 235, 146)">On (25-35 walkspeed)</font>'
	.. ' - <font color="rgb(245, 66, 78)">Off (25 or lower walkspeed)</font>\nNoclip: <font color="rgb(245, 66, 78)">Off</font>', true)
end)
load_part('floor_outdoors', function()
-- floor tab, The Outdoors: anti surge (also on Trick or Treat), look at monument, auto mandrake, remove mandrake /
-- bramble (FE), eyestalk path
if not (floor.outdoors or floor.trick_or_treat and support.connections) then
	return
end

local entities = tabs.floor:AddLeftGroupbox("Entities")

--[[ surge ]]
-- the client runs a surge when SurgeClient's remote fires: its game listeners are switched off (ours stay)
if support.connections and floor_replicated then
	local surge_remote
	local surge_conns = {}
	entities:AddToggle("AntiSurge", { Text = "Anti Surge", Default = false, Callback = function(on)
		if not on then
			for _, c in surge_conns do
				c:Enable()
			end
			table.clear(surge_conns)
			return
		end
		if Toggles.NoSurgeDamage then
			Toggles.NoSurgeDamage:SetValue(true)
		end
		task.spawn(function()
			surge_remote = surge_remote or floor_replicated:WaitForChild("ClientRemote"):WaitForChild("SurgeClient", math.huge):WaitForChild("Remote", math.huge)
			if not Toggles.AntiSurge.Value then
				return
			end
			for _, c in getconnections(surge_remote.OnClientEvent) do
				local f = c.Function
				if f and c.Enabled and not (isexecutorclosure and isexecutorclosure(f)) then
					c:Disable()
					table.insert(surge_conns, c)
				end
			end
		end)
	end })
end

if not floor.outdoors then
	return
end

--[[ monument ]]
-- a Monument moves while nobody looks at it: within 275 studs the server is told you look at the closest one (pitch
-- on MotorReplication) and the body is turned to it, after the game's own render steps
local motor = remotes:FindFirstChild("MotorReplication")
local monuments = {} -- MonumentEntity -> its Top part
local base_head = main_game_src and main_game_src.getBaseHeadCFrame

on_entity(function(model)
	if model.Name ~= "MonumentEntity" then
		return
	end
	for m in monuments do
		if m.Parent ~= workspace then
			monuments[m] = nil
		end
	end
	monuments[model] = model:WaitForChild("Top", 5)
end)

local function look_at_monument()
	if not (alive and root_part) then
		return
	end
	local origin = root_part.Position
	local top, best = nil, 275 * 275
	for model, part in monuments do
		if model.Parent == workspace then
			local offset = part.Position - origin
			local d = offset:Dot(offset)
			if d < best then
				top, best = part, d
			end
		end
	end
	if not top then
		return
	end
	local target = top.Position
	local head = base_head and base_head(true).Position or workspace.CurrentCamera.CFrame.Position
	motor:FireServer(math.ceil(math.clamp(math.deg(math.asin((target - head).Unit.Y)), -65, 65) * 10))
	root_part.CFrame = CFrame.lookAt(origin, Vector3.new(target.X, origin.Y, target.Z))
end

if motor then
	entities:AddToggle("AntiMonument", { Text = "Look at Monument", Default = false, Callback = function(on)
		Services.run_service:UnbindFromRenderStep("network_monument")
		if on then
			Services.run_service:BindToRenderStep("network_monument", Enum.RenderPriority.Last.Value + 1, look_at_monument)
		end
	end })
end

--[[ mandrake ]]
-- a Mandrake screams once you come close (its prompt turns on): pull it, then its Hole's prompt puts it back while
-- you carry it (the character has CantHoldItems)
local mandrake_thread
entities:AddToggle("AutoMandrake", { Text = "Auto Mandrake", Default = false, Callback = function(on)
	if on and not mandrake_thread then
		mandrake_thread = task.spawn(function()
			while true do
				if alive and root_part then
					local carrying = character:FindFirstChild("CantHoldItems")
					for live in each("MandrakeLive") do
						local mandrake, hole = live:FindFirstChild("Mandrake"), live:FindFirstChild("Hole")
						local prompt = mandrake and mandrake:FindFirstChild("ModulePrompt")
						local hole_prompt = hole and hole:FindFirstChild("ModulePrompt")
						if prompt and prompt.Enabled and distance(mandrake) <= prompt.MaxActivationDistance - 4 then
							fire_prompt(prompt)
						elseif carrying and hole_prompt and hole_prompt.Enabled and distance(hole) <= hole_prompt.MaxActivationDistance - 4 then
							fire_prompt(hole_prompt)
						end
					end
				end
				task.wait(0.1)
			end
		end)
	elseif not on and mandrake_thread then
		task.cancel(mandrake_thread)
		mandrake_thread = nil
	end
end })

--[[ remove mandrake / bramble (FE) ]]
-- the Mandrake's root gets a BodyPosition into the void and its GoalAttach is moved there; the Bramble is pivoted under
-- the map until it is below -40000 (5 s at most)
local void = Vector3.new(0, -99999, 0)
local pushers = {} -- our BodyPositions
local goals = {} -- GoalAttach -> its CFrame before

local function delete_mandrake(live)
	local mandrake = live:WaitForChild("Mandrake", 3)
	if not (mandrake and mandrake:WaitForChild("ModulePrompt", 1) and mandrake:WaitForChild("KilledEvent", 1)) then
		return
	end
	local root = mandrake:WaitForChild("Root", 1)
	if not (root and Toggles.DeleteMandrake.Value) then
		return
	end
	local push = root:FindFirstChild("network_void") or Instance.new("BodyPosition")
	push.Name = "network_void"
	push.MaxForce = Vector3.one * math.huge
	push.Position = void
	push.Parent = root
	pushers[push] = true
	local goal = mandrake:FindFirstChild("Goal")
	local attach = goal and goal:FindFirstChild("GoalAttach")
	if attach then
		goals[attach] = goals[attach] or attach.CFrame
		attach.CFrame = CFrame.new(void)
	end
end

local function delete_bramble(bramble)
	local deadline = os.clock() + 5
	while bramble:IsDescendantOf(workspace) and bramble:GetPivot().Y > -40000 do
		if not Toggles.DeleteBramble.Value then
			return
		end
		if os.clock() > deadline then
			return notify("Remove Bramble: failed", 5)
		end
		bramble:PivotTo(CFrame.new(0, -49000, 0))
		task.wait()
	end
	notify("Remove Bramble: deleted", 4)
end

entities:AddDivider()
entities:AddToggle("DeleteMandrake", { Text = "Remove Mandrake (FE)", Default = false, Callback = function(on)
	if on then
		for live in each("MandrakeLive") do
			task.spawn(delete_mandrake, live)
		end
		return
	end
	for push in pushers do
		push:Destroy()
	end
	for attach, cf in goals do
		attach.CFrame = cf
	end
	table.clear(pushers)
	table.clear(goals)
end })
entities:AddToggle("DeleteBramble", { Text = "Remove Bramble (FE)", Default = false, Callback = function(on)
	if on then
		for bramble in each("LiveEntityBramble") do
			task.spawn(delete_bramble, bramble)
		end
	end
end })

watch("MandrakeLive", function(live)
	if Toggles.DeleteMandrake.Value then
		delete_mandrake(live)
	end
end)
watch("LiveEntityBramble", function(bramble)
	if Toggles.DeleteBramble.Value then
		delete_bramble(bramble)
	end
end)

--[[ eyestalk path ]]
-- an Eyestalk room has the path as numbered parts in its PathfindNodes folder. The positions are kept when the room
-- loads (mspaint copies the folder then too); the drawing (balls + beams) is a folder inside the room, so it goes with it
local paths = {} -- room -> node positions in path order
local drawn = {} -- room -> our folder in it

local function draw_path(room)
	local folder = drawn[room]
	if not folder then
		folder = Instance.new("Folder")
		local last
		for _, pos in paths[room] do
			local node = Instance.new("Part")
			node.Anchored = true
			node.CanCollide = false
			node.CanTouch = false
			node.CanQuery = false
			node.CastShadow = false
			node.Shape = Enum.PartType.Ball
			node.Material = Enum.Material.Neon
			node.Size = Vector3.one * 0.7
			node.Position = pos
			local attach = Instance.new("Attachment")
			attach.Parent = node
			if last then
				local beam = Instance.new("Beam")
				beam.Attachment0 = attach
				beam.Attachment1 = last
				beam.FaceCamera = true
				beam.LightInfluence = 0
				beam.Transparency = NumberSequence.new(0.5)
				beam.Parent = node
			end
			last = attach
			node.Parent = folder
		end
		folder.Parent = room
		drawn[room] = folder
	end
	local color, line, width = Options.EyestalkPathVisualiserColor.Value, Options.EyestalkPathVisualiserType.Value == "Line", Options.EyestalkPathLineThickness.Value
	local colors = ColorSequence.new(color)
	for _, node in folder:GetChildren() do
		node.Color = color
		node.Transparency = line and 1 or 0
		local beam = node:FindFirstChildOfClass("Beam")
		if beam then
			beam.Color = colors
			beam.Width0 = width
			beam.Width1 = width
			beam.Enabled = line
		end
	end
end

local function update_paths()
	if Toggles.EyestalkPathVisualiser.Value then
		for room in paths do
			if room.Parent then
				draw_path(room)
			end
		end
	else
		for _, folder in drawn do
			folder:Destroy()
		end
		table.clear(drawn)
	end
end

local visuals = tabs.floor:AddRightGroupbox("Visuals")
visuals:AddToggle("EyestalkPathVisualiser", { Text = "Show Eyestalk Path", Default = false, Callback = update_paths })
	:AddColorPicker("EyestalkPathVisualiserColor", { Default = Color3.new(0, 1, 0), Callback = update_paths })
visuals:AddDropdown("EyestalkPathVisualiserType", { Text = "Path Type", Values = { "Line", "Node" }, Default = "Line", Callback = update_paths })
visuals:AddSlider("EyestalkPathLineThickness", { Text = "Line Thickness", Default = 0.5, Min = 0.1, Max = 1.5, Rounding = 1, Callback = update_paths })

watch("PathfindNodes", function(folder)
	local room = folder.Parent
	local name = room and (room:GetAttribute("RawName") or room:GetAttribute("OriginalName"))
	if not (name and name:match("Eyestalk")) then
		return
	end
	for old in paths do
		if not old.Parent then
			paths[old], drawn[old] = nil, nil
		end
	end
	local nodes = folder:GetChildren()
	table.sort(nodes, function(a, b)
		return (tonumber((a.Name:gsub("%D", ""))) or 0) < (tonumber((b.Name:gsub("%D", ""))) or 0)
	end)
	local list = table.create(#nodes)
	for i, node in nodes do
		list[i] = node.Position
	end
	paths[room] = list
	if Toggles.EyestalkPathVisualiser.Value then
		draw_path(room)
	end
end)
end)
load_part('floor_archives', function()
-- floor tab on The Archives: office chairs (anticheat bypass riding one, anti chair impact, push force), puddles /
-- Scribbles / Alma / Ransom / drones (+ the drone clock), auto clear closet, Honcho's terminal, water cups, Forget Me
-- Not (flowers, skip, vine direction, change ESP), Honcho package ESP
if not floor.archives then
	return
end

local entity = tabs.floor:AddLeftGroupbox("Entity")
local obstruction = tabs.floor:AddLeftGroupbox("Obstruction")
local exploits = tabs.floor:AddRightGroupbox("Exploits")
local automation = tabs.floor:AddRightGroupbox("Automation")
local visuals = tabs.floor:AddRightGroupbox("Visuals")
local zero = Vector3.zero

local function in_range(prompt)
	local part = prompt.Parent and main_part(prompt.Parent)
	return part ~= nil and distance(part) <= prompt.MaxActivationDistance
end

local function room_name(room)
	return room:GetAttribute("RawName") or room:GetAttribute("OriginalName") or ""
end

--[[ forget me not ]]
-- an Exit 8 style room: entering through a vine door builds you a private copy of the room (a model named after you,
-- inside the room). Copy differs from the room (a part missing / added / recoloured / re-materialed / faded / turned)
-- = go back through the entrance vine door, else on through the exit one.
local fmn_rooms = {}
local fmn_shown = {} -- room -> { float = the copy shown, door = vine door on ESP, markers = change marker parts }
local fmn_skip = { ForgetMeNotVineDoors = true, EntranceVoid = true, ExitVoid = true, BeforeLights = true, NodeGraph = true,
	PathfindNodes = true, Animated = true, ArchivesLightingLogic = true, ForgetMeNots = true, Door = true }
local prop_folders = { Parts = true, Fixed = true, Deletable = true, Assets = true }

local function float_of(room)
	local f = room:FindFirstChild(local_player.Name)
	return f and f:IsA("Model") and f or nil
end

local function in_minigame()
	local room = room_model(current_room)
	return room ~= nil and fmn_rooms[room] ~= nil and float_of(room) ~= nil
end

-- "model/part" below the folder; nil inside the doors / voids / lights the copy rebuilds anyway
local function part_key(part, folder)
	local names, node = {}, part
	while node ~= folder do
		if not node or fmn_skip[node.Name] then
			return nil
		end
		table.insert(names, 1, node.Name)
		node = node.Parent
	end
	return table.concat(names, "/")
end

-- the prop a part belongs to: the model right under Parts / Fixed / Deletable / Assets
local function prop_of(part, top)
	local node = part.Parent
	while node and node ~= top do
		if node:IsA("Model") and not fmn_skip[node.Name] and node.Parent and prop_folders[node.Parent.Name] then
			return node
		end
		node = node.Parent
	end
	return part
end

-- room and copy are compared relative to their entrance wall
local function landmark(model)
	local void = model:FindFirstChild("EntranceVoid")
	local part = void and (void:FindFirstChild("Wall") or void:FindFirstChildWhichIsA("BasePart", true))
	if not part then
		part = model:FindFirstChild("RoomEntrance")
		part = part and part:IsA("BasePart") and part or model:FindFirstChildWhichIsA("BasePart", true)
	end
	return part and part.CFrame
end

local function differences(a, b, a_ref, b_ref)
	local r = ""
	local ca, cb = a.Color, b.Color
	if math.abs(ca.R - cb.R) >= 0.01 or math.abs(ca.G - cb.G) >= 0.01 or math.abs(ca.B - cb.B) >= 0.01 then
		r ..= ", Color"
	end
	if a.Material ~= b.Material then
		r ..= ", Material"
	end
	if math.abs(a.Transparency - b.Transparency) > 0.01 then
		r ..= ", Transparency"
	end
	local _, angle = (a_ref:ToObjectSpace(a.CFrame).Rotation:Inverse() * b_ref:ToObjectSpace(b.CFrame).Rotation):ToAxisAngle()
	if math.abs(angle) > 0.05 then
		r ..= ", Rotation"
	end
	return r ~= "" and r:sub(3) or nil
end

-- { { text, cframe, size } } of what differs between the room and the copy (first: stop at one)
local function fmn_changes(room, float, first)
	local found, seen = {}, {}
	local ref, float_ref = landmark(room), landmark(float)
	if not (ref and float_ref) then
		return found
	end
	local function add(key, prop, reason, cf)
		if not seen[key] then
			seen[key] = true
			local size = prop:IsA("Model") and select(2, prop:GetBoundingBox()) or prop.Size
			table.insert(found, { text = prop.Name .. " [" .. reason .. "]", cframe = cf, size = size })
		end
	end
	for _, name in { "Parts", "Assets" } do
		local folder, copy = room:FindFirstChild(name), float:FindFirstChild(name)
		if folder and copy then
			local index = {}
			for _, p in copy:GetDescendants() do
				local key = p:IsA("BasePart") and part_key(p, copy)
				if key then
					local list = index[key]
					if list then
						table.insert(list, p)
					else
						index[key] = { p }
					end
				end
			end
			for _, p in folder:GetDescendants() do
				local key = p:IsA("BasePart") and part_key(p, folder)
				if key then
					-- its twin in the copy: same path, the same size if there are several
					local list, twin = index[key], nil
					if list then
						for i, q in list do
							if (q.Size - p.Size).Magnitude < 0.05 then
								twin = table.remove(list, i)
								break
							end
						end
						twin = twin or table.remove(list, 1)
					end
					if not twin then
						local prop = prop_of(p, room)
						add(name .. "/" .. part_key(prop, folder) .. ":Missing", prop, "Missing", float_ref * ref:ToObjectSpace(prop:GetPivot()))
					else
						local reason = differences(p, twin, ref, float_ref)
						if reason then
							local prop = prop_of(twin, float)
							add(name .. "/" .. part_key(prop, copy) .. ":" .. reason, prop, reason, prop:GetPivot())
						end
					end
					if first and found[1] then
						return found
					end
				end
			end
			for _, list in index do
				for _, q in list do
					local prop = prop_of(q, float)
					add(name .. "/" .. part_key(prop, copy) .. ":Added", prop, "Added", prop:GetPivot())
					if first then
						return found
					end
				end
			end
		end
	end
	return found
end

-- the copy's vine doors: the one nearest its entrance (BeforeLights.RoomDoor) and the one nearest its exit
local function vine_doors(float)
	local lights, entrance_void, exit_void = float:FindFirstChild("BeforeLights"), float:FindFirstChild("EntranceVoid"), float:FindFirstChild("ExitVoid")
	local a = lights and entrance_void and (lights:FindFirstChild("RoomDoor") or entrance_void:FindFirstChildWhichIsA("BasePart", true))
	local b = exit_void and exit_void:FindFirstChildWhichIsA("BasePart", true)
	if not (a and b) then
		return
	end
	local entrance, exit, da, db = nil, nil, math.huge, math.huge
	for _, d in float:GetDescendants() do
		local base = d.Name == "ForgetMeNotVineDoors" and d:IsA("Model") and d:FindFirstChild("Base")
		if base then
			local x, y = (base.Position - a.Position).Magnitude, (base.Position - b.Position).Magnitude
			if x < da then
				entrance, da = d, x
			end
			if y < db then
				exit, db = d, y
			end
		end
	end
	if entrance and exit and entrance ~= exit then
		return entrance, exit
	end
end

local function fmn_clear(room)
	local shown = fmn_shown[room]
	if shown then
		fmn_shown[room] = nil
		if shown.door then
			esp_untrack("VineDoor", shown.door)
		end
		for _, m in shown.markers do
			esp_untrack("ForgetMeNotChange", m)
			m:Destroy()
		end
	end
end

local function fmn_update(room, float)
	if not float.Parent then
		return
	end
	fmn_clear(room)
	local tell, door_esp, change_esp = Toggles.NotifyForgetMeNotVine.Value, Toggles.VineDoorESP.Value, Toggles.ForgetMeNotChangeESP.Value
	if not (tell or door_esp or change_esp) then
		return
	end
	local entrance, exit = vine_doors(float)
	if not entrance then
		return
	end
	local changes = fmn_changes(room, float, not change_esp)
	local back = changes[1] ~= nil
	local shown = { float = float, markers = {} }
	fmn_shown[room] = shown
	if tell then
		notify(back and "Forget Me Not: Go Back." or "Forget Me Not: Go Forward.", 10)
	end
	if door_esp then
		shown.door = back and entrance or exit
		esp_track("VineDoor", shown.door, "Vine Door", true)
	end
	if change_esp then
		local color = Options.ForgetMeNotChangeESPColor.Value
		for _, c in changes do
			local m = Instance.new("Part")
			m.Anchored, m.CanCollide, m.CanQuery, m.CanTouch, m.CastShadow = true, false, false, false, false
			m.Material = Enum.Material.ForceField
			m.Color = color
			m.Transparency = 0.35
			m.Size = c.size
			m.CFrame = c.cframe
			m.Parent = workspace.CurrentCamera
			table.insert(shown.markers, m)
			esp_track("ForgetMeNotChange", m, c.text)
		end
	end
end

-- the copy streams in: its landmarks and vine doors first
local function fmn_float_added(room, float)
	if not (Toggles.NotifyForgetMeNotVine.Value or Toggles.VineDoorESP.Value or Toggles.ForgetMeNotChangeESP.Value) then
		return
	end
	for _, name in { "Parts", "BeforeLights", "EntranceVoid", "ExitVoid", "ForgetMeNotVineDoors" } do
		float:WaitForChild(name, 10)
	end
	local t = os.clock() + 10
	while float.Parent and not vine_doors(float) and os.clock() < t do
		task.wait(0.1)
	end
	fmn_update(room, float)
end

local function fmn_refresh()
	for room in fmn_rooms do
		local float = float_of(room)
		if float then
			fmn_update(room, float)
		else
			fmn_clear(room)
		end
	end
end

local function fmn_setup(room)
	if fmn_rooms[room] then
		return
	end
	fmn_rooms[room] = true
	signal(room.ChildAdded:Connect(function(c)
		if c.Name == local_player.Name and c:IsA("Model") then
			fmn_float_added(room, c)
		end
	end))
	signal(room.ChildRemoved:Connect(function(c)
		local shown = fmn_shown[room]
		if shown and shown.float == c then
			fmn_clear(room)
		end
	end))
	room.Destroying:Once(function()
		fmn_rooms[room] = nil
		fmn_clear(room)
	end)
	local float = float_of(room)
	if float then
		task.spawn(fmn_float_added, room, float)
	end
end

--[[ office chairs ]]
-- a chair (a room's Assets, or workspace.Misc) has a Collider (with the SeatPrompt), a PromptBlocker (whoever owns it
-- on the network owns the chair) and a Base.CartAlignPosition whose attachment sits in your CollisionPart while you hold it
local chairs = {}
local impact = {} -- chair -> { [part] = { CollisionGroup, CanTouch } } while anti chair impact holds it
local bypass_started, session, resume_room -- session: the chair the bypass rides { chair, collider, blocker, char, seated }

local function blocker_of(chair)
	return chair:FindFirstChild("PromptBlocker") or chair:FindFirstChild("PromptBlock")
end

local function chair_room(chair)
	local room = chair.Parent and chair.Parent.Parent
	return room and room.Parent == current_rooms and tonumber(room.Name)
end

-- within 3 rooms of yours, or 120 studs
local function chair_near(chair)
	local n = chair_room(chair)
	return n and math.abs(n - current_room) <= 3 or root_part ~= nil and (chair:GetPivot().Position - root_part.Position).Magnitude <= 120
end

-- "CartProp" parts do not collide with players; nothing touches
local function set_impact(chair, on)
	local saved = impact[chair]
	if on and not saved then
		saved = {}
		impact[chair] = saved
		for _, p in chair:GetDescendants() do
			if p:IsA("BasePart") then
				saved[p] = { p.CollisionGroup, p.CanTouch }
				if p.CanCollide then
					p.CollisionGroup = "CartProp"
				end
				p.CanTouch = false
			end
		end
	elseif not on and saved then
		impact[chair] = nil
		for p, s in saved do
			p.CollisionGroup, p.CanTouch = s[1], s[2]
		end
	end
end

local function refresh_impact()
	local on = Toggles.AntiChairImpact.Value
	for chair in impact do
		if not (on and chair.Parent) then
			set_impact(chair, false)
		end
	end
	if on then
		for chair in chairs do
			if chair.Parent then
				set_impact(chair, chair_near(chair))
			end
		end
	end
end

-- while the bypass waits for a chair: the ones in your room and the rooms next to it
esp_colors.ArchivesChair = Color3.fromRGB(80, 140, 255)
local function chair_esp()
	local show = bypass_started and not ac_bypassed
	for chair in chairs do
		local n = show and chair_room(chair)
		if n and math.abs(n - current_room) <= 1 then
			esp_add(chair, "ArchivesChair", "Office Chair")
		else
			esp_remove(chair)
		end
	end
	esp_refresh()
end

local function set_bypassed(on)
	ac_bypassed = on
	chair_esp()
end

exploits:AddToggle("AntiChairImpact", { Text = "Anti Chair Impact", Default = false, Tooltip = "Stops office chairs from colliding with your character.",
	Callback = refresh_impact })

if support.network_owner then
	local bypass_thread, attach_conn
	local under = Vector3.new(0, 8, 0)

	local function held(chair, char)
		local base = chair:FindFirstChild("Base")
		local align = base and base:FindFirstChild("CartAlignPosition")
		local a0, a1 = align and align.Attachment0, align and align.Attachment1
		return a0 and a0:IsDescendantOf(char) or a1 and a1:IsDescendantOf(char) or false
	end

	local function in_front(chair, char)
		local root = char:FindFirstChild("HumanoidRootPart")
		local cf = root and root.CFrame or char:GetPivot()
		chair:PivotTo(cf + cf.LookVector * 5)
	end

	local function set_aligns(chair, enabled)
		for _, d in chair:GetDescendants() do
			if d:IsA("AlignPosition") or d:IsA("AlignOrientation") then
				d.Enabled = enabled
			end
		end
	end

	local function set_hidden(chair, hidden)
		for _, d in chair:GetDescendants() do
			if d:IsA("BasePart") then
				d.LocalTransparencyModifier = hidden and 1 or 0
			end
		end
	end

	local function wait_owned(s)
		local t = os.clock() + 3
		while s.blocker.Parent and not isnetworkowner(s.blocker) and os.clock() < t and Toggles.ArchivesAnticheatBypass.Value do
			task.wait()
		end
		return s.blocker.Parent ~= nil and isnetworkowner(s.blocker)
	end

	-- hold it (its CartPrompt), pulled in front of you
	local function grab(s)
		local chair, char = s.chair, s.char
		if held(chair, char) then
			in_front(chair, char)
			return true
		end
		local att = chair:FindFirstChild("Attachment")
		local prompt = att and att:FindFirstChild("CartPrompt")
		if not prompt then
			return false
		end
		if Toggles.AntiChairImpact.Value then
			set_impact(chair, true)
		end
		local t = os.clock() + 8
		repeat
			in_front(chair, char)
			fire_prompt(prompt)
			task.wait()
		until held(chair, char) or os.clock() >= t or not Toggles.ArchivesAnticheatBypass.Value
		return held(chair, char)
	end

	-- sit on it server-side, then stand up locally: the server keeps you seated (no movement checks), you walk freely
	local function seat(s)
		local prompt, char = s.collider:FindFirstChild("SeatPrompt"), s.char
		if not prompt then
			return false
		end
		remotes.CartControl:FireServer()
		local t = os.clock() + 8
		repeat
			fire_prompt(prompt)
			task.wait()
		until char:GetAttribute("SeatedInSeat") == true or os.clock() >= t or not Toggles.ArchivesAnticheatBypass.Value
		if char:GetAttribute("SeatedInSeat") ~= true then
			return false
		end
		s.seated = true
		char:SetAttribute("SeatedInSeat", false)
		return true
	end

	-- off the seat server-side, let go, the chair back in front of you
	local function release(s)
		local chair, collider, char = s.chair, s.collider, s.char
		set_bypassed(false)
		if chair.Parent then
			set_hidden(chair, false)
			if char.Parent and (not s.blocker.Parent or isnetworkowner(s.blocker)) then
				collider.AssemblyLinearVelocity, collider.AssemblyAngularVelocity = zero, zero
				in_front(chair, char)
			end
		end
		if s.seated and char.Parent then
			local prompt = collider:FindFirstChild("SeatPrompt")
			char:SetAttribute("SeatedInSeat", true)
			remotes.CartControl:FireServer()
			local t = os.clock() + 2
			while prompt and char:GetAttribute("SeatedInSeat") == true and os.clock() < t do
				fire_prompt(prompt)
				task.wait()
			end
			local h = char:GetAttribute("SeatedInSeat") == true and Toggles.ArchivesAnticheatBypass.Value and char:FindFirstChildOfClass("Humanoid")
			if h then
				h.Jump = true
			end
			char:SetAttribute("SeatedInSeat", false)
		end
		local t = os.clock() + 2
		while chair.Parent and char.Parent and held(chair, char) and os.clock() < t do
			remotes.CartControl:FireServer()
			task.wait()
		end
		if chair.Parent then
			set_aligns(chair, true)
		end
		refresh_impact()
	end

	local function run(s)
		bypass_thread = coroutine.running()
		local chair, collider, blocker, char = s.chair, s.collider, s.blocker, s.char
		local function intact()
			return Toggles.ArchivesAnticheatBypass.Value and chair.Parent and char.Parent and blocker.Parent and alive
		end
		local restoring = false
		while intact() do
			if restoring then
				while intact() and in_minigame() do
					task.wait(0.5)
				end
				if not intact() then
					break
				end
				collider.AssemblyLinearVelocity, collider.AssemblyAngularVelocity = zero, zero
				in_front(chair, char)
			end
			set_aligns(chair, false)
			if not (grab(s) and wait_owned(s) and seat(s)) then
				break
			end
			set_bypassed(true)
			set_hidden(chair, true)
			notify(restoring and "Anticheat Bypass: restored successfully!" or "Anticheat Bypass: bypassed the anticheat successfully!", 3)
			-- the chair stays 8 studs under you every frame (Orbit: swung around you first, as mspaint does)
			local angle = 0
			while blocker.Parent and isnetworkowner(blocker) or wait_owned(s) do
				local dt = Services.run_service.Heartbeat:Wait()
				if not intact() then
					break
				end
				collider.AssemblyLinearVelocity, collider.AssemblyAngularVelocity = zero, zero
				local pos = char:GetPivot().Position
				if Options.ArchivesAnticheatBypassMethod.Value == "Orbit" then
					angle = (angle + dt * 3600) % 360
					local orbit = (CFrame.Angles(0, math.rad(angle - 180), 0) + pos) * CFrame.new(0, 0, 7)
					chair:PivotTo(CFrame.Angles(0, math.rad(math.random(-180, 180)), 0) + orbit.Position)
				end
				chair:PivotTo(CFrame.new(pos - under))
				if not isnetworkowner(blocker) or char:GetAttribute("SeatedInSeat") == nil then
					break
				end
			end
			-- the server unseated you
			if char:GetAttribute("SeatedInSeat") == nil then
				s.seated = false
			end
			if not (intact() and wait_owned(s)) then
				break
			end
			set_bypassed(false)
			set_hidden(chair, false)
			notify("Anticheat Bypass: broken, trying to restore it.", 3)
			restoring = true
		end
		bypass_thread = nil
		if session == s then
			session = nil
			release(s)
			if Toggles.ArchivesAnticheatBypass.Value then
				notify("Anticheat Bypass: broken. Grab a chair again to restore it.", 7)
			end
		end
	end

	local function stop()
		if bypass_thread then
			task.cancel(bypass_thread)
			bypass_thread = nil
		end
		if session then
			task.spawn(release, session)
			session = nil
		end
	end

	-- the chair whose align attachment is the one you got, else one you own
	local function find_chair(att)
		local owned
		for chair in chairs do
			local base = chair.Parent and chair:FindFirstChild("Base")
			local align = base and base:FindFirstChild("CartAlignPosition")
			if align and (align.Attachment0 == att or align.Attachment1 == att) then
				return chair
			end
			local blocker = not owned and chair.Parent and blocker_of(chair)
			if blocker and isnetworkowner(blocker) then
				owned = chair
			end
		end
		return owned
	end

	-- grabbing a chair puts a CartTargetAttachment in your CollisionPart
	local function on_attach(att)
		if not (att.Parent and att.Parent.Name == "CollisionPart") or session or resume_room or not bypass_started then
			return
		end
		local char, chair = character, nil
		local t = os.clock() + 3
		repeat
			chair = find_chair(att)
			if not chair then
				task.wait()
			end
		until chair or os.clock() >= t or not att.Parent
		local collider = chair and chair:FindFirstChild("Collider")
		local blocker = chair and blocker_of(chair)
		if collider and blocker and char and not session and bypass_started then
			session = { chair = chair, collider = collider, blocker = blocker, char = char, seated = false }
			task.spawn(run, session)
		end
	end

	local function held_attachment()
		local att = collision_part and collision_part:FindFirstChild("CartTargetAttachment")
		if att then
			task.spawn(on_attach, att)
		end
	end

	local function watch_attach()
		if attach_conn then
			attach_conn:Disconnect()
			attach_conn = nil
		end
		if bypass_started and character then
			attach_conn = character.DescendantAdded:Connect(function(d)
				if d.Name == "CartTargetAttachment" then
					on_attach(d)
				end
			end)
			held_attachment()
		end
	end

	-- a sector checkpoint breaks the bypass: it waits until you are in the new sector (SectorRoom)
	local function checkpoint(n)
		if resume_room then
			if n >= resume_room then
				resume_room = nil
				held_attachment()
				chair_esp()
			end
			return
		end
		local room = room_model(n)
		if room and room_name(room):find("Archives_Checkpoint", 1, true) then
			resume_room = room:GetAttribute("SectorRoom") or n + 1
			stop()
			notify("Anticheat Bypass: broken by the sector transition. Enter the new sector and grab an office chair there to restore it.", 7)
		end
	end

	exploits:AddDivider()
	exploits:AddDropdown("ArchivesAnticheatBypassMethod", { Text = "Anticheat Bypass Method", Values = { "Orbit", "Submarine" }, Default = "Orbit" })
	exploits:AddToggle("ArchivesAnticheatBypass", { Text = "Anticheat Bypass", Default = false, Tooltip = "Uses an office chair. Grab one to activate it.",
		Callback = function(on)
			if on == (bypass_started == true) then
				return
			end
			bypass_started = on
			resume_room = nil
			stop()
			watch_attach()
			if on then
				checkpoint(latest_room.Value)
				if not resume_room and not session then
					notify("Anticheat Bypass: grab an office chair to bypass the anticheat.", 7)
				end
			end
			chair_esp()
		end })
	on_character(watch_attach)
	table.insert(latest_hooks, function(n)
		if bypass_started then
			checkpoint(n)
		end
	end)

	-- owned chairs (not the one the bypass rides) fly in the camera direction while the key is held
	local push_conn, pushing
	exploits:AddDivider()
	exploits:AddToggle("ChairPushForce", { Text = "Push Force Chairs and Carts", Default = false,
		Tooltip = "Pushes owned chairs and carts in the camera direction while the keybind is held.", Callback = function(on)
			if on and not push_conn then
				push_conn = Services.run_service.Heartbeat:Connect(function()
					if not (Library.IsMobile or Options.ChairPushForceKey:GetState()) then
						if pushing then
							pushing = false
							refresh_impact()
						end
						return
					end
					pushing = true
					local push = workspace.CurrentCamera.CFrame.LookVector * Options.ChairPushForceAmount.Value
					for chair in chairs do
						local blocker = chair.Parent and not (session and session.chair == chair) and blocker_of(chair)
						local collider = blocker and isnetworkowner(blocker) and chair:FindFirstChild("Collider")
						if collider then
							set_impact(chair, false)
							collider.AssemblyLinearVelocity = push
						end
					end
				end)
			elseif not on and push_conn then
				push_conn:Disconnect()
				push_conn = nil
				if pushing then
					pushing = false
					refresh_impact()
				end
			end
		end }):AddKeyPicker("ChairPushForceKey", { Mode = "Hold", Default = "V", Text = "Push Force" })
	local push_box = exploits:AddDependencyBox()
	push_box:AddSlider("ChairPushForceAmount", { Text = "Push Force", Default = 100, Min = 10, Max = 500, Rounding = 0, Compact = true })
	push_box:SetupDependencies({ { Toggles.ChairPushForce, true } })
end

local function add_chair(chair)
	chairs[chair] = true
	if Toggles.AntiChairImpact.Value then
		set_impact(chair, chair_near(chair))
	end
	if bypass_started and not ac_bypassed then
		chair_esp()
	end
end
watch("ArchivesOfficeChair", add_chair)
local misc = workspace:FindFirstChild("Misc")
if misc then
	for _, c in misc:GetChildren() do
		if c.Name == "ArchivesOfficeChair" then
			add_chair(c)
		end
	end
	signal(misc.ChildAdded:Connect(function(c)
		if c.Name == "ArchivesOfficeChair" then
			add_chair(c)
		end
	end))
end
table.insert(room_hooks, function()
	for chair in chairs do
		if not chair.Parent then
			chairs[chair] = nil
		end
	end
	if Toggles.AntiChairImpact.Value then
		refresh_impact()
	end
	if bypass_started and not ac_bypassed then
		chair_esp()
	end
end)

--[[ entities ]]
-- a Currents room's electrified puddle is live while its Water shows (or its ServerCartHazard discharges)
local puddle_rooms = {} -- room number -> true while its puddle is live
local function puddle_track(room)
	local n, water, hazard = tonumber(room.Name), nil, nil
	local function update()
		puddle_rooms[n] = (water and water.Transparency < 1 and water.Size.Y > 0.05 or hazard and hazard:GetAttribute("Discharging")) and true or nil
	end
	local function child(c)
		if c.Name == "Water" then
			water = c:IsA("BasePart") and c or c:FindFirstChildWhichIsA("BasePart", true)
			if not water then
				return
			end
			signal(water:GetPropertyChangedSignal("Transparency"):Connect(update))
			signal(water:GetPropertyChangedSignal("Size"):Connect(update))
		elseif c.Name == "ServerCartHazard" then
			hazard = c
			signal(c:GetAttributeChangedSignal("Discharging"):Connect(update))
		else
			return
		end
		update()
	end
	signal(room.ChildAdded:Connect(child))
	for _, c in room:GetChildren() do
		child(c)
	end
end

-- standing tall (hip height 3.125) keeps you out of a live puddle in your room and off glass
local puddle_conn, saved_hip
entity:AddToggle("NoPuddleDamage", { Text = "No Damage from Puddles", Default = false, Callback = function(on)
	if on and not puddle_conn then
		puddle_conn = Services.run_service.Heartbeat:Connect(function()
			if not (alive and humanoid) then
				return
			end
			if puddle_rooms[current_room] or humanoid.FloorMaterial == Enum.Material.Glass then
				saved_hip = saved_hip or humanoid.HipHeight
				humanoid.HipHeight = 3.125
			elseif saved_hip then
				humanoid.HipHeight = saved_hip
				saved_hip = nil
			end
		end)
	elseif not on and puddle_conn then
		puddle_conn:Disconnect()
		puddle_conn = nil
		if saved_hip and humanoid then
			humanoid.HipHeight = saved_hip
		end
		saved_hip = nil
	end
end })
on_character(function()
	saved_hip = nil
end)

-- Scribbles' hit, Alma, Ransom's infection go through FloorReplicated.ClientRemote.<name>.Remote: a stand-in takes its
-- name (the folder may replicate late)
if floor_replicated then
	for _, r in { { "NoScribblesDamage", "No Damage from Scribbles", "ScribblesClient" }, { "AntiAlma", "Anti Alma", "AlmaClient" },
		{ "AntiRansom", "Anti Ransom", "RansomInfect" } } do
		local waiter
		entity:AddToggle(r[1], { Text = r[2], Default = false, Callback = function(on)
			if waiter then
				task.cancel(waiter)
				waiter = nil
			end
			if on then
				waiter = task.spawn(function()
					local folder = floor_replicated:WaitForChild("ClientRemote", math.huge):WaitForChild(r[3], math.huge)
					folder:WaitForChild("Remote", math.huge)
					swap(folder, "Remote", true)
				end)
			else
				local client = floor_replicated:FindFirstChild("ClientRemote")
				swap(client and client:FindFirstChild(r[3]), "Remote", false)
			end
		end })
	end
end

-- walking into a drone is reported through its WalkedInto remote (anti: a stand-in); a shoulder check reported with an
-- upward 9000 launches it out of the map for everyone (delete)
entity:AddDivider()
local drones = {}
local fling = Vector3.new(0, 9000, 0)
entity:AddToggle("AntiDrones", { Text = "Anti Drones", Default = false, Callback = function(on)
	for d in drones do
		if d.Parent then
			swap(d, "WalkedInto", on)
		end
	end
end })
local delete_thread
entity:AddToggle("DeleteDrones", { Text = "Delete Drones (FE)", Default = false, Callback = function(on)
	if on and not delete_thread then
		if Toggles.ArchivesAnticheatBypass and Toggles.ArchivesAnticheatBypass.Value then
			notify("Delete Drones (FE): This feature will not work while Anticheat Bypass is active.", 10)
		end
		delete_thread = task.spawn(function()
			while true do
				for d in drones do
					local remote = d.Parent and d:FindFirstChild("ShoulderChecked")
					if remote then
						remote:FireServer(fling)
					end
				end
				task.wait(0.5)
			end
		end)
	elseif not on and delete_thread then
		task.cancel(delete_thread)
		delete_thread = nil
	end
end })
on_entity(function(model)
	if model.Name ~= "Drones" then
		return
	end
	for d in drones do
		if not d.Parent then
			drones[d] = nil
		end
	end
	drones[model] = true
	if Toggles.AntiDrones.Value and model:WaitForChild("WalkedInto", 5) then
		swap(model, "WalkedInto", Toggles.AntiDrones.Value)
	end
	if Toggles.DeleteDrones.Value then
		local remote = model:WaitForChild("ShoulderChecked", 5)
		if remote then
			remote:FireServer(fling)
		end
	end
end)

-- looking at the drone clock (its LookedAtRemote) holds the stampede back
local clock_thread
watch("ArchivesClock", function() end) -- each("ArchivesClock") below needs the name watched
entity:AddToggle("AutoStallDroneClock", { Text = "Stall Drone Stampede", Default = false,
	Tooltip = "Stalls the drone stampede from happening whenever available.", Callback = function(on)
		if on and not clock_thread then
			clock_thread = task.spawn(function()
				while true do
					task.wait(0.5)
					if alive then
						for clock in each("ArchivesClock") do
							local remote = clock:FindFirstChild("LookedAtRemote")
							if remote then
								remote:FireServer()
								break
							end
						end
					end
				end
			end)
		elseif not on and clock_thread then
			task.cancel(clock_thread)
			clock_thread = nil
		end
	end })

--[[ closets ]]
-- an archives locker can be cluttered: its InteractPrompt clears it
local function needs_clear(closet)
	local prompt = closet:GetAttribute("LoadModule") == "ArchivesLocker" and closet:FindFirstChild("InteractPrompt", true)
	return prompt and prompt.Enabled
end
local closet_thread
obstruction:AddToggle("AutoClearCloset", { Text = "Auto Clear Closet", Default = false, Callback = function(on)
	if on and not closet_thread then
		closet_thread = task.spawn(function()
			while true do
				task.wait(0.25)
				if alive and character and not character:GetAttribute("Hiding") then
					for prompt in prompts do
						local spot = prompt.Name == "InteractPrompt" and prompt.Enabled and prompt.Parent
						if spot and spot:FindFirstChild("HiddenPlayer") and in_range(prompt) then
							task.spawn(fire_prompt, prompt)
						end
					end
				end
			end
		end)
	elseif not on and closet_thread then
		task.cancel(closet_thread)
		closet_thread = nil
	end
end })

--[[ automation ]]
-- Honcho shuts the latest room's door behind a terminal (Type DoorShut): occupy it (its prompt) and report it complete
-- until it locks
local honcho_thread, honcho_conn
local function honcho_stop()
	if honcho_thread then
		task.cancel(honcho_thread)
		honcho_thread = nil
	end
	if honcho_conn then
		honcho_conn:Disconnect()
		honcho_conn = nil
	end
end
local function honcho(room)
	honcho_stop()
	local assets = room and room:WaitForChild("Assets", 3)
	local terminal = assets and assets:WaitForChild("ArchivesTerminal", 3)
	if not (terminal and terminal:GetAttribute("Type") == "DoorShut" and not terminal:GetAttribute("Locked") and Toggles.AutoHonchoTerminal.Value) then
		return
	end
	local prompt, remote = terminal:WaitForChild("ActivateEventPrompt", 5), terminal:WaitForChild("TerminalRemote", 5)
	if not (prompt and remote) then
		return
	end
	honcho_stop()
	honcho_thread = task.spawn(function()
		while not terminal:GetAttribute("Locked") and alive do
			while current_room ~= latest_room.Value or distance(terminal) > math.min(12, prompt.MaxActivationDistance) do
				task.wait(0.1)
			end
			while not terminal:GetAttribute("Occupied") do
				fire_prompt(prompt)
				task.wait(0.1)
			end
			remote:InvokeServer("Complete")
			task.wait(0.15)
		end
		honcho_thread = nil
		honcho_stop()
	end)
	honcho_conn = terminal:GetAttributeChangedSignal("Locked"):Connect(honcho_stop)
end
automation:AddToggle("AutoHonchoTerminal", { Text = "Auto Honcho Terminal", Default = false, Callback = function(on)
	if on then
		task.spawn(honcho, room_model(latest_room.Value))
	else
		honcho_stop()
	end
end })
table.insert(latest_hooks, function(n)
	if Toggles.AutoHonchoTerminal.Value then
		honcho(room_model(n))
	end
end)

-- Forget Me Not opens once you looked at every flower: each flower (a room child with Petals) has a LookAt remote
local flower_thread
automation:AddToggle("AutoLookAtForgetMeNotFlowers", { Text = "Auto Look at Flowers", Default = false,
	Tooltip = "Automatically looks at every flower required to enter Forget Me Not.", Callback = function(on)
		if on and not flower_thread then
			flower_thread = task.spawn(function()
				while true do
					if alive then
						for room in fmn_rooms do
							for _, c in room:GetChildren() do
								local look = c:FindFirstChild("LookAt")
								if look and c:FindFirstChild("Petals") then
									look:FireServer()
								end
							end
						end
					end
					task.wait(2)
				end
			end)
		elseif not on and flower_thread then
			task.cancel(flower_thread)
			flower_thread = nil
		end
	end })
automation:AddToggle("AutoSkipForgetMeNot", { Text = "Auto Skip Forget Me Not", Default = false })

-- auto skip: entering a vine door holds you on the next room's exit for as long as the door's opening animation runs;
-- auto clear closet: a cleared locker that still needs it is hidden in (its HidePrompt), as mspaint does
signal(Services.proximity_prompt.PromptTriggered:Connect(function(prompt, player)
	if player ~= local_player then
		return
	end
	if prompt.Name == "InteractPrompt" and Toggles.AutoClearCloset.Value then
		local closet = prompt.Parent
		if closet and needs_clear(closet) then
			local hide = closet:WaitForChild("HidePrompt", 10)
			if hide and Toggles.AutoClearCloset.Value and needs_clear(closet) then
				fire_prompt(hide)
			end
		end
	elseif prompt.Name == "EntryPrompt" and Toggles.AutoSkipForgetMeNot.Value and prompt.ObjectText == "Enter" then
		local vine = prompt:FindFirstAncestor("ForgetMeNotVineDoors")
		local n = vine and room_of(vine)
		local room = n and room_model(n)
		local next_room = room and fmn_rooms[room] and room_model(n + 1)
		if not next_room then
			return
		end
		local length = 2.85
		local anim = vine:FindFirstChild("PlayerOpen", true)
		local controller = vine:FindFirstChildOfClass("AnimationController")
		local animator = controller and controller:FindFirstChildOfClass("Animator")
		if anim and anim:IsA("Animation") and animator then
			local l = animator:LoadAnimation(anim).Length
			if l > 0 then
				length = l
			end
		end
		local t = os.clock() + length + 0.075
		while os.clock() < t and Toggles.AutoSkipForgetMeNot.Value and not Library.Unloaded do
			local exit = next_room:FindFirstChild("RoomExit")
			if character and exit and exit:IsA("BasePart") then
				character:PivotTo(exit.CFrame)
			end
			task.wait()
		end
	end
end))

-- a water cooler: take a cup (Cups), fill it Hot then Cold, drink it once it is ready (Stage 2) through its Remote;
-- again until full health, out of cups or out of water
if support.prompt then
	local drinking = false
	local function drink()
		local backpack = local_player:FindFirstChildOfClass("Backpack")
		local cup = character:FindFirstChild("WaterCup") or backpack and backpack:FindFirstChild("WaterCup")
		if not cup then
			return
		end
		local t = os.clock() + 1
		while cup:GetAttribute("Stage") ~= 2 and os.clock() < t and alive do
			task.wait(0.05)
		end
		local remote = cup:GetAttribute("Stage") == 2 and cup:FindFirstChild("Remote")
		if not remote then
			return
		end
		if cup.Parent ~= character then
			humanoid:EquipTool(cup)
			task.wait(0.15)
		end
		if main_game_src then
			main_game_src.canUseItems = true
			main_game_src.tool = cup
		end
		remote:FireServer()
		t = os.clock() + 1.25
		while os.clock() < t and alive and cup.Parent and (cup.Parent == character or cup.Parent == backpack) do
			task.wait(0.05)
		end
	end
	automation:AddButton({ Text = "Drink Water Cups", Tooltip = "Takes cups from a nearby water cooler and fills them Hot then Cold for health.",
		Func = function()
			if drinking or not alive then
				return
			end
			local cooler, best = nil, math.huge
			for prompt in prompts do
				local cups = prompt.Name == "InteractPrompt" and prompt.Parent
				local c = cups and cups.Name == "Cups" and cups.Parent
				if c and c.Name == "ArchivesWaterCooler" and in_range(prompt) then
					local d = distance(c)
					if d < best then
						cooler, best = c, d
					end
				end
			end
			if not cooler then
				return notify("Drink Water Cups: Stand near a water cooler first.", 3)
			end
			drinking = true
			task.spawn(function()
				while alive and character and humanoid and humanoid.Health < 100 and not Library.Unloaded do
					local cups, top, hot, cold = cooler:FindFirstChild("Cups"), cooler:FindFirstChild("WaterTop"), cooler:FindFirstChild("Hot"), cooler:FindFirstChild("Cold")
					local take = cups and cups:FindFirstChild("InteractPrompt")
					hot, cold = hot and hot:FindFirstChild("InteractPrompt"), cold and cold:FindFirstChild("InteractPrompt")
					if not (take and hot and cold and top and top:IsA("BasePart") and top.Transparency < 1 and top.Size.Y > 0.05 and in_range(take)) then
						break
					end
					local left = false
					for _, c in cups:GetChildren() do
						if c:IsA("BasePart") and tonumber(c.Name) and c.Transparency < 1 then
							left = true
							break
						end
					end
					if not left then
						break
					end
					fire_prompt(take)
					task.wait(0.25)
					fire_prompt(hot)
					task.wait(0.25)
					fire_prompt(cold)
					task.wait(0.25)
					drink()
					task.wait(0.15)
				end
				drinking = false
				notify("Drink Water Cups: Done.", 3)
			end)
		end })
end

--[[ visuals ]]
esp_toggle(visuals, "VineDoor", "Vine Door ESP", Color3.fromRGB(0, 255, 100))
esp_toggle(visuals, "ForgetMeNotChange", "Forget Me Not Changes ESP", Color3.fromRGB(255, 180, 80))
visuals:AddToggle("NotifyForgetMeNotVine", { Text = "Notify Vine Direction", Default = false,
	Tooltip = "Notifies whether to go back or forward in Forget Me Not." })
for _, idx in { "VineDoorESP", "ForgetMeNotChangeESP", "NotifyForgetMeNotVine" } do
	Toggles[idx]:OnChanged(fmn_refresh)
end
visuals:AddDivider()

-- Honcho's packages: deposit machines (tag PackageDepositMachine, until someone deposited) in their room, the boxes
-- (tag ArchivesStorageBoxDrop) in theirs, dropped ones anywhere
esp_toggle(visuals, "Package", "Honcho Package ESP", Color3.fromRGB(255, 170, 0))
local function deposit_added(d)
	local id = d:GetAttribute("BoxID")
	if id and d:GetAttribute("Depositor") == nil then
		esp_track("Package", d, "Package Deposit [" .. tostring(id) .. "]", true)
		d:GetAttributeChangedSignal("Depositor"):Once(function()
			esp_untrack("Package", d)
		end)
	end
end
local function box_added(b)
	local id = b:GetAttribute("Tool_BoxID") or b:GetAttribute("BoxID")
	if id then
		esp_track("Package", b, "Package [" .. tostring(id) .. "]", true)
	end
end
for _, d in Services.collection:GetTagged("PackageDepositMachine") do
	deposit_added(d)
end
for _, b in Services.collection:GetTagged("ArchivesStorageBoxDrop") do
	box_added(b)
end
signal(Services.collection:GetInstanceAddedSignal("PackageDepositMachine"):Connect(deposit_added))
signal(Services.collection:GetInstanceAddedSignal("ArchivesStorageBoxDrop"):Connect(box_added))
signal(Services.collection:GetInstanceRemovedSignal("ArchivesStorageBoxDrop"):Connect(function(b)
	esp_untrack("Package", b)
end))

--[[ rooms ]]
local function room_added(room)
	if room:GetAttribute("Currents") then
		puddle_track(room)
	end
	if room_name(room) == "Archives_ForgetMeNotRoom" then
		fmn_setup(room)
	else
		room:GetAttributeChangedSignal("RawName"):Once(function()
			if room_name(room) == "Archives_ForgetMeNotRoom" then
				fmn_setup(room)
			end
		end)
	end
end
signal(current_rooms.ChildAdded:Connect(room_added))
for _, room in current_rooms:GetChildren() do
	room_added(room)
end
end)
load_part('floor_stairwell', function()
-- floor tab on the Stairwell / Candy Vault (orbit dropped items, anti crusher, Creak: look at it / fling it with a
-- pushed cart, hide meld, Noise TV disposal, stems, infinite stamina, the vault: crack / combination / timer / candy
-- deposit, object ESP) and Cringle's Workshop (presents ESP, complete floor). Trick or Treat's anti surge is in
-- floor_outdoors.
if is_lobby then
	return
end
--[[ cringle's workshop ]]
if floor.workshop then
	local visuals = tabs.floor:AddRightGroupbox("Visuals")
	esp_toggle(visuals, "Present", "Presents ESP", Color3.fromRGB(49, 202, 248))
	watch("Presents", function(folder)
		if folder.Parent and folder.Parent.Name == "CringleStuff" then
			for _, p in folder:GetChildren() do
				esp_track("Present", p, "Present")
			end
			signal(folder.ChildAdded:Connect(function(p)
				esp_track("Present", p, "Present")
			end))
		end
	end)

	-- after the cutscene: stand in room 2's exit door until the floor ends
	local bypass = tabs.floor:AddRightGroupbox("Bypass")
	bypass:AddButton({ Text = "Complete Floor", DoubleClick = true, Func = function()
		local room = room_model(2)
		if current_room < 1 or not room then
			return notify("Complete Floor: You need to start this after the cutscene!", 5)
		end
		task.spawn(function()
			notify("Complete Floor: Waiting for cutscene to finish...", 5)
			local cutscene = game_data:FindFirstChild("InCutscene")
			while cutscene and cutscene.Value do
				task.wait()
			end
			local exit = room:WaitForChild("RippleExitDoor", math.huge):WaitForChild("Hidden", math.huge)
			while character and exit.Parent and not Library.Unloaded do
				character:PivotTo(exit:GetPivot())
				task.wait()
			end
			notify("Complete Floor: Completed!", 5)
		end)
	end })
	bypass:AddLabel("Credits: krutoyceburek_27690")
	return
end

if not (floor.stairwell or floor.candy_vault) then
	return
end

local items = tabs.floor:AddLeftGroupbox("Items")
local vault_box = floor.candy_vault and tabs.floor:AddLeftGroupbox("Vault")
local entity = tabs.floor:AddLeftGroupbox("Entity")
local exploits = tabs.floor:AddRightGroupbox("Exploits")
local visuals = tabs.floor:AddRightGroupbox("Visuals")
local prompt_service = Services.proximity_prompt
local cart_control = remotes:FindFirstChild("CartControl")

-- carts / Noise TVs are pushed through AlignPosition / AlignOrientation constraints: off = the pusher's client moves it
local function set_aligns(model, on)
	local list = {}
	for _, d in model:GetDescendants() do
		if d:IsA("AlignPosition") or d:IsA("AlignOrientation") then
			d.Enabled = on
			table.insert(list, d)
		end
	end
	return list
end

--[[ items ]]
-- your dropped items (Drops models with PlayerName = you) circle you at 4 studs, 90 deg/s
do
	local drops = workspace:FindFirstChild("Drops")
	local my_name = local_player.Name
	local drop_set, my_drops = {}, {}
	local orbited = setmetatable({}, { __mode = "k" }) -- item -> transparency it has
	local orbit_conns
	local orbit_angle = 0

	-- an item core's ESP hid gets its ESP back (the kinds that track it, if their toggle is on)
	local function esp_restore(inst)
		for kind, set in esp_sources do
			local t = set[inst] and Toggles[kind .. "ESP"]
			if t and t.Value and esp_visible(inst) then
				esp_add(inst, kind, set[inst])
			end
		end
	end

	local function orbit_step(dt)
		if not root_part then
			return
		end
		orbit_angle = (orbit_angle + dt * 90) % 360
		table.clear(my_drops)
		for d in drop_set do
			if d:GetAttribute("PlayerName") == my_name then
				table.insert(my_drops, d)
			end
		end
		local n = #my_drops
		if n == 0 then
			return
		end
		local pickup = not Toggles.DisableDroppedItemPickup.Value
		local fade = 1 - Options.OrbitDroppedItemsOpacity.Value
		local hide_esp = Toggles.HideOrbitDroppedItemESP.Value
		local origin = root_part.Position
		for i, item in my_drops do
			local main, prompt, touch = item:FindFirstChild("Main"), item:FindFirstChild("ModulePrompt"), item:FindFirstChild("ItemDropPickup")
			if main then
				main.AssemblyLinearVelocity = Vector3.zero
				main.CanQuery = pickup
			end
			if prompt then
				prompt.Enabled = pickup
			end
			if touch then
				touch.CanCollide = pickup
				touch.CanQuery = pickup
			end
			if orbited[item] ~= fade then
				orbited[item] = fade
				for _, p in item:GetDescendants() do
					if p:IsA("BasePart") then
						p.LocalTransparencyModifier = fade
					end
				end
			end
			if hide_esp then
				esp_remove(item)
			end
			item:PivotTo((CFrame.Angles(0, math.rad(orbit_angle - 360 / n * i), 0) + origin) * CFrame.new(0, 0, 4))
		end
	end

	items:AddToggle("OrbitDroppedItems", { Text = "Orbit Dropped Items", Default = false,
		Tooltip = "Orbits dropped items around your character, helps for storage wars.", Callback = function(on)
			if on and not orbit_conns and drops then
				for _, d in drops:GetChildren() do
					drop_set[d] = true
				end
				orbit_conns = {
					drops.ChildAdded:Connect(function(d)
						drop_set[d] = true
					end),
					drops.ChildRemoved:Connect(function(d)
						drop_set[d] = nil
						orbited[d] = nil
					end),
					Services.run_service.Heartbeat:Connect(orbit_step),
				}
			elseif not on and orbit_conns then
				for _, c in orbit_conns do
					c:Disconnect()
				end
				orbit_conns = nil
				-- items left where they are: pickup, collision, looks and ESP back
				for item in orbited do
					local main, prompt, touch = item:FindFirstChild("Main"), item:FindFirstChild("ModulePrompt"), item:FindFirstChild("ItemDropPickup")
					if main then
						main.CanQuery = true
					end
					if prompt then
						prompt.Enabled = true
					end
					if touch then
						touch.CanCollide = true
						touch.CanQuery = true
					end
					for _, p in item:GetDescendants() do
						if p:IsA("BasePart") then
							p.LocalTransparencyModifier = 0
						end
					end
					esp_restore(item)
				end
				table.clear(orbited)
				table.clear(drop_set)
			end
		end })
	local orbit_box = items:AddDependencyBox()
	orbit_box:AddToggle("DisableDroppedItemPickup", { Text = "Disable Dropped Item Pickup", Default = true,
		Tooltip = "Disables the ability to pick up dropped items." })
	orbit_box:AddSlider("OrbitDroppedItemsOpacity", { Text = "Orbit Items Opacity", Default = 1, Min = 0, Max = 1, Rounding = 2, Compact = true })
	orbit_box:AddToggle("HideOrbitDroppedItemESP", { Text = "Hide Orbit Items from ESP", Default = false,
		Tooltip = "Hides ESP on items you are orbiting.", Callback = function(on)
			if not on then
				for item in orbited do
					esp_restore(item)
				end
			end
		end })
	orbit_box:SetupDependencies({ { Toggles.OrbitDroppedItems, true } })
end

--[[ creak ]]
-- Creak lives in workspace.LiveEntities; its CreakGraph's "State" attribute is JSON with an Aggression value: below
-- 0.45 it is calm (look at it), above it is aggressive (look away)
local creaks = setmetatable({}, { __mode = "k" }) -- model -> { graph, raw, calm }
local function creak_added(m)
	if m.Name:find("^Creak") and not creaks[m] then
		creaks[m] = { calm = true }
	end
end
on_entity(creak_added)
task.spawn(function()
	local live = workspace:WaitForChild("LiveEntities", math.huge)
	signal(live.ChildAdded:Connect(creak_added))
	for _, m in live:GetChildren() do
		creak_added(m)
	end
end)

-- the nearest Creak still out, its root part and distance
local function creak_target()
	local best, best_root, best_d = nil, nil, math.huge
	for m in creaks do
		local root = m.Parent and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart)
		if root then
			local d = distance(root)
			if d < best_d then
				best, best_root, best_d = m, root, d
			end
		end
	end
	return best, best_root, best_d
end

local motor = remotes:FindFirstChild("MotorReplication")
if motor and main_game_src and main_game_src.getBaseHeadCFrame then
	local view_params = RaycastParams.new()
	view_params.FilterType = Enum.RaycastFilterType.Exclude
	view_params.RespectCanCollide = false
	on_character(function(c)
		view_params.FilterDescendantsInstances = { c }
	end)
	local look_bound = false

	local function creak_calm(creak)
		local state = creaks[creak]
		state.graph = state.graph or creak:FindFirstChild("CreakGraph", true)
		local raw = state.graph and state.graph:GetAttribute("State")
		if raw ~= state.raw then
			state.raw = raw
			local ok, data = pcall(Services.http.JSONDecode, Services.http, raw)
			state.calm = not (ok and type(data) == "table" and (tonumber(data.Aggression) or 0) >= 0.45)
		end
		return state.calm
	end

	-- line of sight from your collision to Creak (its root counts as Default for the ray: entity groups ignore rays)
	local function creak_seen(creak, root)
		local group = root.CollisionGroup
		root.CollisionGroup = "Default"
		local from = collision.Position
		local hit = workspace:Raycast(from, (root.Position - from).Unit * 1000, view_params)
		root.CollisionGroup = group
		return hit ~= nil and hit.Instance:IsDescendantOf(creak)
	end

	-- the server reads your look from the head pitch (MotorReplication) and the body yaw: both point at / away from it,
	-- after the camera turned the body for this frame
	local function look_step()
		if not (alive and root_part and collision) then
			return
		end
		local creak, root, d = creak_target()
		if not creak or d >= 12 and not creak_seen(creak, root) then
			return
		end
		local head = main_game_src.getBaseHeadCFrame(true).Position
		local pos = creak_calm(creak) and root.Position or head * 2 - root.Position
		motor:FireServer(math.ceil(math.clamp(math.deg(math.asin((pos - head).Unit.Y)), -65, 65) * 10))
		local p = root_part.Position
		root_part.CFrame = CFrame.lookAt(p, Vector3.new(pos.X, p.Y, pos.Z))
	end

	entity:AddToggle("AutoLookAtCreak", { Text = "Auto Look at Creak", Default = false,
		Tooltip = "Looks at Creak while it is calm and away from it when it gets aggressive.", Callback = function(on)
			if on and not look_bound then
				look_bound = true
				Services.run_service:BindToRenderStep("network_creak_look", Enum.RenderPriority.Last.Value + 1, look_step)
			elseif not on and look_bound then
				look_bound = false
				Services.run_service:UnbindFromRenderStep("network_creak_look")
			end
		end })
end

--[[ noise tv ]]
-- a Noise TV (TV_Stand tagged NoiseTV) is a pushable cart: grab it (its CartPrompt), then while you own it push it
-- 250 studs down through the floor and let go; the void deletes it for everyone
if support.prompt and support.network_owner then
	local busy = {}
	local noise_conns = {}
	local sink = Vector3.new(0, -1000, 0)

	local function dispose(tv)
		local part = tv.PrimaryPart or tv:FindFirstChild("Base")
		if busy[tv] or not part then
			return false
		end
		local root = part.AssemblyRootPart or part
		busy[tv] = true
		local t = os.clock() + 1
		while Toggles.AntiNoise.Value and tv.Parent and not isnetworkowner(root) and os.clock() < t do
			task.wait()
		end
		if Toggles.AntiNoise.Value and tv.Parent and isnetworkowner(root) then
			local aligns = set_aligns(tv, false)
			root.CanCollide = false
			local bottom = root.Position.Y - 250
			t = os.clock() + 1
			while tv.Parent and isnetworkowner(root) and root.Position.Y > bottom and os.clock() < t do
				root.AssemblyLinearVelocity = sink
				task.wait()
			end
			if cart_control then
				cart_control:FireServer()
			end
			t = os.clock() + 2
			while tv.Parent and os.clock() < t do
				task.wait()
			end
			if tv.Parent then
				root.CanCollide = true
				for _, a in aligns do
					a.Enabled = true
				end
			end
		end
		busy[tv] = nil
		return not tv.Parent
	end

	-- attached by anyone's push (you included): dispose
	local function hook_tv(tv)
		local attached = tv:FindFirstChild("CartAttached")
		if attached and not noise_conns[tv] then
			noise_conns[tv] = attached.Event:Connect(function()
				dispose(tv)
			end)
		end
	end

	entity:AddToggle("AntiNoise", { Text = "Auto Dispose Noise TV", Default = false, Callback = function(on)
		for k, c in noise_conns do
			c:Disconnect()
			noise_conns[k] = nil
		end
		if not on then
			return
		end
		noise_conns[1] = Services.collection:GetInstanceAddedSignal("NoiseTV"):Connect(hook_tv)
		noise_conns[2] = prompt_service.PromptShown:Connect(function(prompt)
			local tv = prompt.Name == "CartPrompt" and prompt:FindFirstAncestor("TV_Stand")
			if not (tv and tv:HasTag("NoiseTV")) then
				return
			end
			hook_tv(tv)
			for _ = 1, 5 do
				if busy[tv] or not tv.Parent or not Toggles.AntiNoise.Value or distance(tv) > prompt.MaxActivationDistance then
					break
				end
				fire_prompt(prompt)
				if dispose(tv) then
					break
				end
			end
		end)
		for _, tv in Services.collection:GetTagged("NoiseTV") do
			hook_tv(tv)
		end
	end })
end

--[[ stems ]]
-- pick up the stem when its prompt shows, equip it, throw it (tool activation; the game's tool script aims it)
if support.prompt then
	local stem_conns = {}
	local stem_busy, stem_timer = false, nil

	local function stem_tool(tool)
		if not (tool:IsA("Tool") and tool:GetAttribute("ProjectileType") == "Stem") then
			return
		end
		if tool.Parent == character then
			if not tool:GetAttribute("OnCooldown") and tool:WaitForChild("Handle", 1) then
				tool:Activate()
				stem_busy = false
			end
		elseif humanoid then
			humanoid:EquipTool(tool)
		end
	end

	local function stem_hook(c)
		if stem_conns.character then
			stem_conns.character:Disconnect()
			stem_conns.backpack:Disconnect()
		end
		local backpack = local_player:WaitForChild("Backpack")
		stem_conns.character = c.ChildAdded:Connect(stem_tool)
		stem_conns.backpack = backpack.ChildAdded:Connect(stem_tool)
		for _, tool in backpack:GetChildren() do
			task.spawn(stem_tool, tool)
		end
	end

	entity:AddToggle("AutoThrowStems", { Text = "Auto Throw Stems", Default = false, Callback = function(on)
		for k, c in stem_conns do
			c:Disconnect()
			stem_conns[k] = nil
		end
		stem_busy = false
		if not on then
			return
		end
		stem_conns.prompt = prompt_service.PromptShown:Connect(function(prompt)
			if stem_busy or not prompt.Enabled or not prompt.Parent or prompt.Parent.Name ~= "StemsEntity" then
				return
			end
			stem_busy = true
			if stem_timer then
				task.cancel(stem_timer)
			end
			stem_timer = task.delay(1, function()
				stem_busy = false
			end)
			fire_prompt(prompt)
		end)
		if character then
			stem_hook(character)
		end
	end })
	on_character(function(c)
		if Toggles.AutoThrowStems.Value then
			stem_hook(c)
		end
	end)
end

--[[ exploits ]]
-- crushers kill through their CoreTrigger / OuterTrigger touch parts
local function crusher_part(part, on)
	if part.Parent and part.Parent.Name == "StairwellCrusher" then
		part.CanTouch = not on
	end
end
exploits:AddToggle("AntiCrusher", { Text = "Anti Crusher", Default = false, Tooltip = "Disables crusher collisions.", Callback = function(on)
	for part in each("CoreTrigger") do
		crusher_part(part, on)
	end
	for part in each("OuterTrigger") do
		crusher_part(part, on)
	end
end })
for _, name in { "CoreTrigger", "OuterTrigger" } do
	watch(name, function(part)
		if Toggles.AntiCrusher.Value then
			crusher_part(part, true)
		end
	end)
end

-- disable creak (FE): the shopping cart you push is yours on the network; it is taken off your hands (aligns off),
-- parked on Creak and spun there every frame until Creak is flung out of the map. Lost ownership for 5 s = cart lost.
if support.network_owner then
	local cart, cart_spin, cart_hold, cart_lost, cart_conns
	local spin = Vector3.new(0, 99999, 0)

	local function cart_drop()
		if cart_spin then
			cart_spin:Destroy()
			cart_hold:Destroy()
			cart_spin, cart_hold = nil, nil
		end
		if cart and cart.Parent then
			set_aligns(cart, true)
		end
		cart, cart_lost = nil, nil
	end

	local function cart_take(c)
		if c ~= cart then
			cart_drop()
			cart = c
			notify("Disable Creak FE: Disabling Creak...", 3)
		end
	end

	local function cart_step()
		if not cart then
			return
		end
		local base = cart.PrimaryPart
		if not (cart.Parent and base) then
			return cart_drop()
		end
		local _, root = creak_target()
		if not root then
			return
		end
		if not isnetworkowner(base) then
			cart_lost = cart_lost or os.clock()
			if os.clock() - cart_lost >= 5 then
				cart_drop()
				notify("Disable Creak FE lost its cart, grab a new shopping cart.", 5)
			end
			return
		end
		cart_lost = nil
		if not cart_spin then
			set_aligns(cart, false)
			cart_spin = Instance.new("BodyAngularVelocity")
			cart_spin.MaxTorque = Vector3.new(0, math.huge, 0)
			cart_spin.P = math.huge
			cart_spin.Parent = base
			cart_hold = Instance.new("BodyPosition")
			cart_hold.MaxForce = Vector3.one * math.huge
			cart_hold.Parent = base
		end
		cart_hold.Position = root.Position
		cart_spin.AngularVelocity = math.random(2) == 1 and spin or Vector3.zero
		cart:PivotTo(root.CFrame)
	end

	exploits:AddToggle("DeleteCreakFE", { Text = "Disable Creak FE", Default = false,
		Tooltip = "Disables creak, requires pushing a shopping cart beforehand.", Callback = function(on)
			if on and not cart_conns then
				cart_conns = {
					Services.run_service.Heartbeat:Connect(cart_step),
					prompt_service.PromptTriggered:Connect(function(prompt)
						local c = prompt.Name == "CartPrompt" and prompt:FindFirstAncestor("ShoppingCart")
						if c then
							cart_take(c)
						end
					end),
				}
				-- already pushing one: its Base carries the CartAlignPosition and is yours
				for c in each("ShoppingCart") do
					local base = c:FindFirstChild("Base")
					if base and base:FindFirstChild("CartAlignPosition") and isnetworkowner(base) then
						cart_take(c)
						break
					end
				end
				if not cart then
					notify("Disable Creak FE: Grab a shopping cart.", 3)
				end
			elseif not on and cart_conns then
				for _, c in cart_conns do
					c:Disconnect()
				end
				cart_conns = nil
				cart_drop()
			end
		end })
end

-- infinite stamina: the character's stamina perk attributes held at no cost / no limit
if floor.candy_vault then
	local stamina = { Perk_StamMax = 9999999999999, Perk_StamFillTime = 0, Perk_StamLocked = 0, Perk_StamFree = 1 }
	local saved, stamina_conns = nil, {}

	local function apply_stamina()
		for _, c in stamina_conns do
			c:Disconnect()
		end
		table.clear(stamina_conns)
		if not character then
			return
		end
		if Toggles.InfiniteStamina.Value then
			if not saved then
				saved = {}
				for name in stamina do
					saved[name] = character:GetAttribute(name)
				end
			end
			for name, v in stamina do
				character:SetAttribute(name, v)
				table.insert(stamina_conns, character:GetAttributeChangedSignal(name):Connect(function()
					if character:GetAttribute(name) ~= v then
						character:SetAttribute(name, v)
					end
				end))
			end
		elseif saved then
			for name in stamina do
				character:SetAttribute(name, saved[name])
			end
			saved = nil
		end
	end

	exploits:AddToggle("InfiniteStamina", { Text = "Infinite Stamina", Default = false, Tooltip = "Gives you infinite stamina.", Callback = apply_stamina })
	on_character(function()
		saved = nil
		apply_stamina()
	end)
end

--[[ visuals ]]
-- meld surfaces (and what grows into them) drawn invisible locally; the floor part under MeldFloor stays
local meld_names = { "MeldWall", "MeldFloor", "MeldTunnel", "MeldView" }
local meld_conns = setmetatable({}, { __mode = "k" })
local function meld_part(d, hide)
	if (d:IsA("BasePart") or d:IsA("Decal")) and not (d.Name == "Floor" and d.Parent.Name == "MeldFloor") then
		d.LocalTransparencyModifier = hide and 1 or 0
	end
end
local function meld_set(surface, hide)
	meld_part(surface, hide)
	for _, d in surface:GetDescendants() do
		meld_part(d, hide)
	end
	if hide and not meld_conns[surface] then
		meld_conns[surface] = surface.DescendantAdded:Connect(function(d)
			meld_part(d, true)
		end)
	elseif not hide and meld_conns[surface] then
		meld_conns[surface]:Disconnect()
		meld_conns[surface] = nil
	end
end
visuals:AddToggle("HideMeld", { Text = "Hide Meld", Default = false, Tooltip = "Hides growing meld around the rooms.", Callback = function(on)
	for _, name in meld_names do
		for s in each(name) do
			meld_set(s, on)
		end
	end
end })
for _, name in meld_names do
	watch(name, function(s)
		if Toggles.HideMeld.Value then
			meld_set(s, true)
		end
	end)
end
visuals:AddDivider()

-- carts move between rooms (pushed): not room-bound; chairs / cubbies / crushers show in your room only
esp_toggle(visuals, "Cart", "Shopping Cart ESP", Color3.fromRGB(255, 170, 0))
esp_toggle(visuals, "OfficeChair", "Office Chair ESP", Color3.fromRGB(80, 140, 255))
visuals:AddDivider()
local cubby = esp_toggle(visuals, "Cubby", "Cubby ESP", Color3.new(1, 1, 0))
esp_toggle(visuals, "Crusher", "Crusher ESP", Color3.fromRGB(255, 80, 80))
watch("ShoppingCart", function(c)
	esp_track("Cart", c, "Shopping Cart")
end)
watch("StairwellOfficeChair", function(c)
	esp_track("OfficeChair", c, "Office Chair", true)
end)
watch("StairwellCrusher", function(c)
	esp_track("Crusher", c, "Crusher", true)
end)
-- cubbies are any instance with Storage = "Cubby": the room you enter is searched while the ESP is on
local function cubby_scan(n)
	local room = room_model(n)
	if room then
		for _, d in room:GetDescendants() do
			if d:GetAttribute("Storage") == "Cubby" then
				esp_track("Cubby", d, "Cubby", true)
			end
		end
	end
end
table.insert(room_hooks, function(n)
	if Toggles.CubbyESP.Value then
		cubby_scan(n)
	end
end)
cubby:OnChanged(function(on)
	if on then
		cubby_scan(current_room)
	end
end)

--[[ vault ]]
if not vault_box then
	return
end
watch("CandyVault", function() end) -- each("CandyVault") below needs the name watched

-- the vault UI (MainUI.Frame: Guide, Next, Previous, Progress) turns a dial while Next (D) / Previous (A) is held; a
-- Progress notch fills per number done, the next direction's button is the visible one. Auto crack holds it until the
-- dial (Guide.Progress scale * (number + 14)) is within 0.4 of the number, then lets go.
local vim = not firesignal and Services.virtual_input
local vault_frame, vault_combo, vault_notches, vault_label, vault_conn, vault_thread
local vault_dir, vault_step, vault_wait = 0, 0, 0
local label_step, label_tenth

-- UNCERTAIN (mspaint's reader is wiped): the first attribute of the vault that holds a list of numbers
local function vault_combination(vault)
	for _, v in vault:GetAttributes() do
		if type(v) == "string" then
			local list = {}
			for n in v:gmatch("%d+") do
				table.insert(list, tonumber(n))
			end
			if #list > 1 then
				return list
			end
		end
	end
end

local function vault_press(dir)
	local old = vault_dir
	vault_dir = dir
	if firesignal then
		if vault_frame.Parent then
			if old ~= 0 and old ~= dir then
				firesignal((old == 1 and vault_frame.Next or vault_frame.Previous).MouseButton1Up)
			end
			if dir ~= 0 then
				firesignal((dir == 1 and vault_frame.Next or vault_frame.Previous).MouseButton1Down)
			end
		end
	elseif old ~= dir then
		if old ~= 0 then
			vim:SendKeyEvent(false, old == 1 and Enum.KeyCode.D or Enum.KeyCode.A, false, game)
		end
		if dir ~= 0 then
			vim:SendKeyEvent(true, dir == 1 and Enum.KeyCode.D or Enum.KeyCode.A, false, game)
		end
	end
end

local function vault_stop()
	if vault_conn then
		vault_conn:Disconnect()
		vault_conn = nil
	end
	if vault_dir ~= 0 then
		vault_press(0)
	end
	if vault_label then
		vault_label:Destroy()
		vault_label = nil
	end
	vault_frame, vault_combo, vault_notches, label_step = nil, nil, nil, nil
end

-- numbers done = filled notches, colour (255, ?, 189) (the green value is unknown: red and blue decide)
local function vault_done()
	if not (vault_notches and #vault_notches >= #vault_combo and vault_notches[1].Parent) then
		vault_notches = {}
		for _, c in vault_frame.Progress:GetChildren() do
			if c.Name == "Notch" and c:IsA("Frame") then
				table.insert(vault_notches, c)
			end
		end
	end
	local n = 0
	for _, notch in vault_notches do
		local c = notch.BackgroundColor3
		if c.R > 0.99 and math.abs(c.B - 189 / 255) < 0.01 then
			n += 1
		end
	end
	return n
end

local function vault_tick()
	if not (vault_frame.Parent and vault_frame.Visible) then
		return vault_stop()
	end
	local step = vault_done() + 1
	local target = vault_combo[step]
	local turned = target and vault_frame.Guide.Progress.Size.X.Scale * (target + 14) or 0
	if Toggles.ShowVaultCombination.Value then
		local tenth = target and math.floor(math.clamp(turned, 0, target + 14) * 10) or 0
		if step ~= label_step or tenth ~= label_tenth then
			label_step, label_tenth = step, tenth
			if not vault_label then
				vault_label = Instance.new("TextLabel")
				vault_label.AnchorPoint = Vector2.new(0.5, 0.5)
				vault_label.Position = UDim2.fromScale(0.5, 0.91)
				vault_label.Size = UDim2.fromScale(0.6, 0.045)
				vault_label.BackgroundTransparency = 1
				vault_label.Font = Enum.Font.Oswald
				vault_label.TextScaled = true
				vault_label.RichText = true
				vault_label.TextStrokeTransparency = 0.4
				vault_label.TextColor3 = Color3.new(1, 1, 1)
				vault_label.Parent = vault_frame
			end
			-- > right, < left; done grey, current green with the dial value
			local parts = table.create(#vault_combo)
			for i, n in vault_combo do
				local arrow = i % 2 == 1 and "&gt;" or "&lt;"
				parts[i] = ('<font color="%s">%s</font>'):format(i < step and "#8a8a8a" or i == step and "#8ae286" or "#ffffff",
					i == step and ("%s %.1f / %d"):format(arrow, tenth / 10, n) or arrow .. " " .. n)
			end
			vault_label.Text = table.concat(parts, "    ")
		end
	elseif vault_label then
		vault_label:Destroy()
		vault_label, label_step = nil, nil
	end
	if not (Toggles.AutoCrackVault.Value and target) then
		if vault_dir ~= 0 then
			vault_press(0)
		end
		return
	end
	local now = os.clock()
	if step ~= vault_step then
		vault_step, vault_wait = step, now + 0.35
	end
	vault_press(now >= vault_wait and target - turned > 0.4 and (vault_frame.Next.Visible and 1 or -1) or 0)
end

-- while either is on: every 0.25 s look for an open vault UI, read the nearest vault's combination, run per frame
local function vault_refresh()
	local want = Toggles.AutoCrackVault.Value or Toggles.ShowVaultCombination.Value
	if want and not vault_thread then
		vault_thread = task.spawn(function()
			while true do
				local frame = not vault_conn and main_ui:FindFirstChild("Frame")
				if frame and frame.Visible and frame:FindFirstChild("Guide") and frame:FindFirstChild("Next") and frame:FindFirstChild("Previous") then
					local vault, best = nil, math.huge
					for v in each("CandyVault") do
						if v:IsA("Model") then
							local d = distance(v)
							if d < best then
								vault, best = v, d
							end
						end
					end
					local combo = vault and vault_combination(vault)
					if combo then
						vault_frame, vault_combo, vault_step = frame, combo, 0
						vault_conn = Services.run_service.RenderStepped:Connect(vault_tick)
					end
				end
				task.wait(0.25)
			end
		end)
	elseif not want and vault_thread then
		task.cancel(vault_thread)
		vault_thread = nil
		vault_stop()
	end
end

vault_box:AddToggle("AutoCrackVault", { Text = "Auto Crack Vault", Default = false,
	Tooltip = "Automatically cracks the vault after you interact with it.", Callback = vault_refresh })
vault_box:AddToggle("ShowVaultCombination", { Text = "Show Vault Combination", Default = false,
	Tooltip = "Shows the vault combination while cracking the vault.", Callback = vault_refresh })

-- FloorReplicated.VaultTimer counts down: one warning when it passes 60 s, one at 20 s
local warned = {}
local timer_thread
vault_box:AddToggle("NotifyVaultTimer", { Text = "Vault Timer Warning", Default = false,
	Tooltip = "Warns you when the vault is about to close.", Callback = function(on)
		if on and not timer_thread and floor_replicated then
			timer_thread = task.spawn(function()
				local timer = floor_replicated:WaitForChild("VaultTimer", math.huge)
				while true do
					timer.Changed:Wait()
					local left = timer.Value
					local at = left <= 20 and 20 or left <= 60 and 60
					if left <= 0 then
						table.clear(warned)
					elseif at and alive and not warned[at] then
						warned[at], warned[60] = true, true
						notify(("Vault: The vault closes in %d seconds! Get to the exit elevator before it closes."):format(math.ceil(left)), 8)
					end
				end
			end)
		elseif not on and timer_thread then
			task.cancel(timer_thread)
			timer_thread = nil
		end
	end })
vault_box:AddDivider()

-- deposit candy: every candy tool (CandyID) into the nearest cauldron (DepotHalloween's ActivatePrompt): equip, fire,
-- wait until it left you. Out of the prompt's reach only with the anticheat bypass (teleport per candy).
local depositing = false
local function deposit_candy()
	if depositing or not (alive and character and root_part and humanoid) then
		return
	end
	local backpack = local_player:FindFirstChildOfClass("Backpack")
	local candy = {}
	for _, holder in { character, backpack } do
		for _, tool in holder:GetChildren() do
			if tool:IsA("Tool") and tool:GetAttribute("CandyID") then
				table.insert(candy, tool)
			end
		end
	end
	if #candy == 0 then
		return notify("Deposit Candy: You don't have any candy.", 4)
	end
	local prompt, best = nil, math.huge
	for p in prompts do
		local depot = p.Parent
		if p.Name == "ActivatePrompt" and depot and depot.Name == "DepotHalloween" then
			local d = distance(depot)
			if d < best then
				prompt, best = p, d
			end
		end
	end
	if not prompt then
		return notify("Deposit Candy: There is no cauldron nearby.", 4)
	end
	local near = best <= prompt.MaxActivationDistance
	if not (near or ac_bypassed) then
		return notify("Deposit Candy: Get closer to a cauldron or use the Anticheat Bypass.", 4)
	end
	depositing = true
	local depot, count = prompt.Parent, 0
	for _, tool in candy do
		if not (alive and depot.Parent and tool.Parent and character) or Library.Unloaded then
			break
		end
		if not near then
			character:PivotTo(depot:GetPivot())
		end
		humanoid:EquipTool(tool)
		local t = os.clock() + 2
		repeat
			task.wait()
		until prompt.Enabled or os.clock() >= t
		fire_prompt(prompt)
		t = os.clock() + 2
		repeat
			task.wait()
		until tool.Parent ~= character and tool.Parent ~= backpack or os.clock() >= t
		if tool.Parent ~= character and tool.Parent ~= backpack then
			count += 1
		end
	end
	depositing = false
	notify("Deposit Candy: deposited " .. count .. " candy", 4)
end
vault_box:AddButton({ Text = "Deposit Candy", Tooltip = "Puts all of your candy into the nearest cauldron. Teleports to it with the Anticheat Bypass.",
	Func = function()
		task.spawn(deposit_candy)
	end })
vault_box:AddLabel("Deposit Candy"):AddKeyPicker("DepositCandyKey", { Default = "Z", Mode = "Toggle", Modes = { "Toggle" }, Text = "Deposit Candy",
	Callback = function()
		task.spawn(deposit_candy)
	end })
end)
load_part('floor_misc', function()
-- floor tab, the smaller floors: Super Hard Mode (anti Jeff / banana peel, grab + throw bananas and Jeff, infinite Jack),
-- Retro (anti seek wall / lava, ending obby), Battle Mode (anti banana peel, powerup pads, projectile throw), Backdoor or
-- the BackdoorHaste modifier (anti Haste jumpscare, Haste clock)
if is_lobby then
	return
end
local live_modifiers = Services.replicated_storage:FindFirstChild("LiveModifiers")
local haste = floor.backdoor or live_modifiers ~= nil and live_modifiers:FindFirstChild("BackdoorHaste") ~= nil
if not (haste or floor.fools or floor.retro or floor.party) then
	return
end

--[[ haste ]]
if haste and floor_replicated then
	local modifiers = tabs.floor:AddLeftGroupbox("Modifiers")
	-- the jumpscare comes through the RemoteEvents in ClientRemote.Haste: they are taken out while this is on
	local held = {}
	modifiers:AddToggle("AntiHasteJumpscare", { Text = "Anti Haste Jumpscare", Default = false, Callback = function(on)
		local client_remote = floor_replicated:FindFirstChild("ClientRemote")
		local folder = client_remote and client_remote:FindFirstChild("Haste")
		if not folder then
			return
		end
		if on then
			for _, r in folder:GetChildren() do
				if r.ClassName == "RemoteEvent" then
					r.Parent = nil
					table.insert(held, r)
				end
			end
		else
			for _, r in held do
				r.Parent = folder
			end
			table.clear(held)
		end
	end })

	-- DigitalTimer = seconds left until Haste (what the wall clocks show)
	local timer = floor_replicated:WaitForChild("DigitalTimer", 5)
	if timer then
		local clock, clock_conn
		local function show_time(v)
			v = math.max(math.floor(v), 0)
			clock.Text = ("Haste: %d:%02d"):format(v // 60, v % 60)
		end
		modifiers:AddToggle("HasteClock", { Text = "Haste Clock", Default = false, Callback = function(on)
			if on and not clock then
				clock = Instance.new("TextLabel")
				clock.AnchorPoint = Vector2.new(0.5, 1)
				clock.Position = UDim2.new(0.5, 0, 1, -100)
				clock.Size = UDim2.fromOffset(200, 30)
				clock.BackgroundTransparency = 1
				clock.Font = Enum.Font.Oswald
				clock.TextSize = 28
				clock.TextColor3 = Color3.new(1, 1, 1)
				clock.TextStrokeTransparency = 0
				show_time(timer.Value)
				clock.Parent = Library.ScreenGui
				clock_conn = timer.Changed:Connect(show_time)
			elseif not on and clock then
				clock_conn:Disconnect()
				clock:Destroy()
				clock, clock_conn = nil, nil
			end
		end })
	end
end

local anti = (floor.fools or floor.party or floor.retro) and tabs.floor:AddLeftGroupbox(floor.fools and "Entity" or "Obstruction")
local peels = { BananaPeel = true, NannerPeel = true }

--[[ super hard mode: jeff ]]
if floor.fools then
	local jeffs = setmetatable({}, { __mode = "k" })
	local blocking = setmetatable({}, { __mode = "k" })

	local function jeff_touch(jeff, on)
		for _, d in jeff:GetDescendants() do
			if d:IsA("BasePart") then
				d.CanTouch = not on
			end
		end
	end

	-- once this client owns Jeff's physics, his humanoid dying replicates
	local function block_jeff(jeff)
		if blocking[jeff] then
			return
		end
		blocking[jeff] = true
		local t = Toggles.AntiJeffServer
		while t.Value and jeff.PrimaryPart and not isnetworkowner(jeff.PrimaryPart) do
			task.wait()
		end
		blocking[jeff] = nil
		local h = t.Value and jeff.PrimaryPart and jeff:FindFirstChildOfClass("Humanoid")
		if h then
			h.Health = 0
		end
	end

	anti:AddToggle("AntiJeffClient", { Text = "Anti Jeff (Client)", Default = false, Callback = function(on)
		for jeff in jeffs do
			if jeff.Parent then
				jeff_touch(jeff, on)
			end
		end
	end })
	if support.network_owner then
		anti:AddToggle("AntiJeffServer", { Text = "Anti Jeff (FE)", Default = false, Callback = function(on)
			if on then
				for jeff in jeffs do
					if jeff.Parent then
						task.spawn(block_jeff, jeff)
					end
				end
			end
		end })
	end
	on_entity(function(model)
		if model.Name ~= "JeffTheKiller" then
			return
		end
		jeffs[model] = true
		if support.network_owner and Toggles.AntiJeffServer.Value then
			block_jeff(model)
		elseif Toggles.AntiJeffClient.Value then
			jeff_touch(model, true)
		end
	end)
	anti:AddDivider()
end

--[[ banana peels ]]
if floor.fools or floor.party then
	local peel_conn
	local function peel(inst, on)
		if peels[inst.Name] then
			inst.CanTouch = not on
			local hitbox = inst:FindFirstChild("Hitbox")
			if hitbox then
				hitbox.CanTouch = not on
			end
		end
	end
	anti:AddToggle("AntiBananaPeel", { Text = "Anti Banana Peel", Default = false, Callback = function(on)
		for _, c in workspace:GetChildren() do
			peel(c, on)
		end
		if on and not peel_conn then
			peel_conn = workspace.ChildAdded:Connect(function(c)
				peel(c, true)
			end)
		elseif not on and peel_conn then
			peel_conn:Disconnect()
			peel_conn = nil
		end
	end })
end

--[[ super hard mode: trolling ]]
if floor.fools then
	local troll = tabs.floor:AddLeftGroupbox("Trolling")
	if support.network_owner then
		local holding, grab_conn, touch_conn
		local ray_params = RaycastParams.new()
		ray_params.FilterType = Enum.RaycastFilterType.Exclude

		-- a banana peel (or its hitbox) or Jeff, only while this client owns its physics
		local function grab(ray)
			ray_params.FilterDescendantsInstances = { character }
			local hit = workspace:Raycast(ray.Origin, ray.Direction * 500, ray_params)
			hit = hit and hit.Instance
			if not hit then
				return
			end
			local jeff = hit:FindFirstAncestor("JeffTheKiller")
			local part = jeff and jeff.PrimaryPart or peels[hit.Name] and hit or peels[hit.Parent.Name] and hit.Parent
			if part and isnetworkowner(part) then
				holding = part
			end
		end

		local function throw()
			holding.AssemblyLinearVelocity = workspace.CurrentCamera.CFrame.LookVector * 50 * Options.ThrowStrength.Value
			holding = nil
		end

		-- hold keys fire no callback: their state is read per frame. Touch: tap grabs what you tap / throws what you hold.
		troll:AddToggle("GrabBananaJeffToggle", { Text = "Grab Banana / Jeff", Default = false, Callback = function(on)
			if on and not grab_conn then
				grab_conn = Services.run_service.RenderStepped:Connect(function()
					if holding and not (holding.Parent and isnetworkowner(holding)) then
						holding = nil
						notify("You are no longer holding the item due to network owner change!", 4)
					end
					if holding then
						if Options.ThrowBananaJeff:GetState() and not Services.user_input:GetFocusedTextBox() then
							throw()
						else
							holding.CFrame = workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -6)
							holding.AssemblyLinearVelocity = Vector3.zero
						end
					elseif Options.GrabBananaJeff:GetState() and not Services.user_input:GetFocusedTextBox() then
						local m = Services.user_input:GetMouseLocation()
						grab(workspace.CurrentCamera:ViewportPointToRay(m.X, m.Y))
					end
				end)
				touch_conn = Services.user_input.InputBegan:Connect(function(input, processed)
					if not processed and input.UserInputType == Enum.UserInputType.Touch then
						if holding then
							throw()
						else
							grab(workspace.CurrentCamera:ScreenPointToRay(input.Position.X, input.Position.Y))
						end
					end
				end)
			elseif not on and grab_conn then
				grab_conn:Disconnect()
				touch_conn:Disconnect()
				grab_conn, touch_conn, holding = nil, nil, nil
			end
		end }):AddKeyPicker("GrabBananaJeff", { Default = "H", Mode = "Hold", Text = "Grab Banana / Jeff" })
		troll:AddLabel("Throw"):AddKeyPicker("ThrowBananaJeff", { Default = "G", Mode = "Hold", Text = "Throw" })
		troll:AddSlider("ThrowStrength", { Text = "Throw Strength", Default = 1, Min = 1, Max = 10, Rounding = 1, Compact = true })
	end

	-- die, then enter / leave the nearest closet from anywhere every frame (killed again on revive) until it unloads
	if support.prompt then
		local jack_conn
		troll:AddButton({ Text = "Infinite Jack", DoubleClick = true, Func = function()
			local prompt, best = nil, math.huge
			for p in prompts do
				local spot = p.Name == "HidePrompt" and p.Parent
				if spot and spot:FindFirstChild("HiddenPlayer") and spot:GetAttribute("LoadModule") ~= "Bed" then
					local d = distance(spot)
					if d < best then
						prompt, best = p, d
					end
				end
			end
			if not prompt then
				return notify("Infinite Jack: no closet loaded", 4)
			end
			local cam_lock = remotes:FindFirstChild("CamLock")
			prompt.MaxActivationDistance = 9999
			humanoid.Health = 0
			task.wait(0.075)
			if jack_conn then
				jack_conn:Disconnect()
			end
			jack_conn = signal(Services.run_service.RenderStepped:Connect(function()
				if not prompt.Parent then
					jack_conn:Disconnect()
					return
				end
				if humanoid and humanoid.Health > 0 then
					humanoid.Health = 0
				end
				fireproximityprompt(prompt)
				if cam_lock then
					cam_lock:FireServer()
				end
			end))
		end })
	end
end

--[[ retro ]]
if floor.retro then
	local function seek_wall(model, on)
		local wall = model:WaitForChild("TheWall", 10)
		if wall then
			wall.CanTouch = not on
			local collide = wall:WaitForChild("CollideWall", 10)
			if collide then
				collide.CanCollide = not on
			end
		end
	end
	watch("ScaryWall", function(model)
		if Toggles.AntiSeekWall.Value then
			seek_wall(model, true)
		end
	end)
	anti:AddToggle("AntiSeekWall", { Text = "Anti Seek Wall", Default = false, Callback = function(on)
		for model in each("ScaryWall") do
			task.spawn(seek_wall, model, on)
		end
	end })

	watch("Lava", function(lava)
		if Toggles.AntiLava.Value then
			lava.CanTouch = false
		end
	end)
	anti:AddToggle("AntiLava", { Text = "Anti Lava", Default = false, Callback = function(on)
		for lava in each("Lava") do
			lava.CanTouch = not on
		end
	end })

	if support.touch then
		tabs.floor:AddRightGroupbox("Automation"):AddButton({ Text = "Complete Ending Obby", Func = function()
			local giver = workspace:FindFirstChild("BadgeGiver")
			if not giver then
				return notify("Seems like the end obby has not been spawned yet.", 5)
			end
			giver = giver:IsA("Model") and giver.BadgeGiver or giver
			firetouchinterest(giver, root_part, 0)
			task.wait(0.5)
			firetouchinterest(giver, root_part, 1)
		end })
	end
end

--[[ battle mode ]]
if floor.party then
	esp_toggle(tabs.floor:AddRightGroupbox("Visuals"), "PowerupPad", "Powerup Pad ESP", Color3.fromRGB(0, 255, 128))

	local handle_pad
	if support.touch then
		local pad_conns = {}
		local function collect(pickup, hitbox)
			if pickup.Transparency < 1 and alive and root_part then
				firetouchinterest(root_part, hitbox, 0)
				task.wait()
				firetouchinterest(root_part, hitbox, 1)
			end
		end
		-- a pad's pickup parts are visible while it has a powerup: touch its hitbox then, and again whenever it refills
		function handle_pad(pad)
			local pickups, hitbox = pad:WaitForChild("Pickups", 5), pad:WaitForChild("Hitbox", 5)
			if not (pickups and hitbox and Toggles.AutoCollectPads.Value) then
				return
			end
			local function add(pickup)
				if pickup:IsA("BasePart") then
					table.insert(pad_conns, pickup:GetPropertyChangedSignal("Transparency"):Connect(function()
						collect(pickup, hitbox)
					end))
					collect(pickup, hitbox)
				end
			end
			for _, pickup in pickups:GetChildren() do
				task.spawn(add, pickup)
			end
			table.insert(pad_conns, pickups.ChildAdded:Connect(add))
		end
		tabs.floor:AddRightGroupbox("Automation"):AddToggle("AutoCollectPads", { Text = "Auto Collect Pads", Default = false, Callback = function(on)
			for _, c in pad_conns do
				c:Disconnect()
			end
			table.clear(pad_conns)
			if on then
				for pad in each("PowerupPad") do
					task.spawn(handle_pad, pad)
				end
			end
		end })
	end
	watch("PowerupPad", function(pad)
		esp_track("PowerupPad", pad, "Powerup Pad")
		if handle_pad and Toggles.AutoCollectPads.Value then
			handle_pad(pad)
		end
	end)

	-- the core namecall hook rewrites FireToolProjectile from these
	if support.hook then
		local exploits = tabs.floor:AddRightGroupbox("Exploits")
		exploits:AddToggle("AccurateProjectileThrow", { Text = "Accurate Projectile Throw", Default = false })
		exploits:AddDivider()
		exploits:AddToggle("FastProjectileThrow", { Text = "Fast Projectile Throw", Default = false })
		exploits:AddSlider("FastProjectileSpeed", { Text = "Projectile Speed", Default = 500, Min = 100, Max = 2000, Rounding = 0, Compact = true })
	end
end
end)
-- settings tab (menu, configs, themes; same as the other network builds), the config load, then the room watchers
-- start and the menu shows. Runs after every part built its controls.
do
	local menu = tabs.settings:AddLeftGroupbox("Menu")
	local configs = tabs.settings:AddLeftGroupbox("Configs")
	local themes = tabs.settings:AddRightGroupbox("Themes")
	SaveManager:SetLibrary(Library)
	SaveManager:SetFolder(FOLDER)
	ThemeManager:SetLibrary(Library)
	ThemeManager:SetFolder(FOLDER)

	menu:AddLabel("Menu Key"):AddKeyPicker("MenuKeybind", { Default = prefs.menu_keybind, Mode = "Toggle", Modes = { "Toggle" },
		NoUI = true, Text = "Menu", ChangedCallback = function()
			local key = Options.MenuKeybind.Value
			if key ~= "..." and pcall(function()
				return Enum.KeyCode[key]
			end) then
				prefs.menu_keybind = key
				save_prefs()
			else
				Options.MenuKeybind:SetValue({ prefs.menu_keybind, "Toggle" })
			end
		end })
	Library.ToggleKeybind = Options.MenuKeybind
	menu:AddToggle("UI_AutoShow", { Text = "Show Menu On Load", Default = prefs.auto_show, Callback = function(v)
		prefs.auto_show = v
		save_prefs()
	end })
	menu:AddToggle("UI_Notifications", { Text = "Notifications", Default = prefs.show_notification, Callback = function(v)
		prefs.show_notification = v
		save_prefs()
	end })
	menu:AddToggle("UI_KeybindList", { Text = "Keybind List", Default = prefs.show_keybind_states, Callback = function(v)
		prefs.show_keybind_states = v
		Library.KeypickerListVisible = v
		Library:UpdateKeybindFrame()
		save_prefs()
	end })
	menu:AddToggle("UI_Watermark", { Text = "FPS and Ping", Default = false, Tooltip = "Shows the menu watermark:\nnetwork | fps | ms." })
	menu:AddButton({ Text = "Unload", DoubleClick = true, Tooltip = "Stops every feature and removes the menu.", Func = function()
		Library:Unload()
	end })

	-- configs (SaveManager, NetworkDoors/settings/<name>.json)
	local function config_names()
		local list = {}
		pcall(function()
			for _, path in listfiles(FOLDER .. "/settings") do
				local n = path:match("([^/\\]+)%.json$")
				if n then
					table.insert(list, n)
				end
			end
		end)
		table.sort(list)
		if #list == 0 then
			list[1] = "Default"
		end
		return list
	end
	local names = config_names()
	local selected = table.find(names, prefs.load_config_name) and prefs.load_config_name or names[1]
	configs:AddDropdown("UI_ConfigList", { Text = "Config", Values = names, Default = selected, Callback = function(v)
		if v then
			selected = v
			prefs.load_config_name = v
			save_prefs()
		end
	end })
	configs:AddInput("UI_ConfigName", { Text = "New Config", Placeholder = "name", Default = "" })
	configs:AddButton({ Text = "Save", Func = function()
		local ok, err = SaveManager:Save(selected)
		notify(ok and ("Saved " .. selected) or ("Save failed: " .. tostring(err)), 3)
	end }):AddButton({ Text = "Load", Func = function()
		local ok, err = SaveManager:Load(selected)
		notify(ok and ("Loaded " .. selected) or ("Load failed: " .. tostring(err)), 3)
	end })
	configs:AddButton({ Text = "Create", Func = function()
		local n = tostring(Options.UI_ConfigName.Value or ""):gsub("^%s+", ""):gsub("%s+$", "")
		if n == "" or n:find("[/\\]") then
			return notify("Type a config name first", 3)
		end
		SaveManager:Save(n)
		Options.UI_ConfigList:SetValues(config_names())
		Options.UI_ConfigList:SetValue(n)
	end }):AddButton({ Text = "Delete", DoubleClick = true, Func = function()
		if SaveManager:Delete(selected) then
			local all = config_names()
			Options.UI_ConfigList:SetValues(all)
			Options.UI_ConfigList:SetValue(all[1])
		end
	end })
	configs:AddToggle("UI_AutoLoad", { Text = "Load On Start", Default = prefs.auto_load_config, Callback = function(v)
		prefs.auto_load_config = v
		save_prefs()
	end })
	configs:AddToggle("UI_AutoSave", { Text = "Auto Save", Default = prefs.auto_save_config, Tooltip = "Saves every change into the\nselected config.", Callback = function(v)
		prefs.auto_save_config = v
		save_prefs()
	end })
	local themed, theme_err = pcall(ThemeManager.ApplyToGroupbox, ThemeManager, themes)
	if not themed then
		warn("[network] themes: " .. tostring(theme_err))
	end

	SaveManager:SetIgnoreIndexes({ "MenuKeybind", "UI_AutoShow", "UI_Notifications", "UI_KeybindList", "UI_ConfigList",
		"UI_ConfigName", "UI_AutoLoad", "UI_AutoSave" })
	SaveManager:IgnoreThemeSettings()
	if prefs.auto_load_config and isfile(FOLDER .. "/settings/" .. selected .. ".json") then
		SaveManager:Load(selected)
	end
	-- toggles that are on by default never ran their callback (Linoria calls it on changes only)
	for _, t in Toggles do
		if t.Type == "Toggle" and t.Value and not t.Idx:find("^UI_") then
			Library:SafeCallback(t.Callback, true)
		end
	end
	start_watching()

	-- auto save: write the selected config whenever its contents change
	task.spawn(function()
		local last = select(2, SaveManager:Save(selected, true))
		while not Library.Unloaded do
			task.wait(3)
			if prefs.auto_save_config and selected and not Library.Unloaded then
				local ok, encoded = SaveManager:Save(selected, true)
				if ok and encoded ~= last then
					last = encoded
					pcall(writefile, FOLDER .. "/settings/" .. selected .. ".json", encoded)
				end
			end
		end
	end)

	-- FPS and Ping watermark
	task.spawn(function()
		local frames, since, shown = 0, os.clock(), nil
		signal(Services.run_service.RenderStepped:Connect(function()
			frames += 1
		end))
		while not Library.Unloaded do
			task.wait(0.5)
			local on = Toggles.UI_Watermark.Value
			local now = os.clock()
			if on then
				local ok, ping = pcall(local_player.GetNetworkPing, local_player)
				pcall(Library.SetWatermark, Library, ("network | %d fps | %d ms"):format(frames / math.max(now - since, 0.01) + 0.5,
					(ok and ping or 0) * 1000 + 0.5))
			end
			frames, since = 0, now
			if on ~= shown then
				shown = on
				pcall(Library.SetWatermarkVisibility, Library, on)
			end
		end
	end)

	local opens = Library.IsMobile and "Toggle UI" or tostring(Options.MenuKeybind.Value)
	notify(prefs.auto_show and "network loaded" or ("network loaded - " .. opens .. " opens the menu"), 5)
	if prefs.auto_show then
		task.spawn(Library.SetVisible, Library, true)
	end
end