Goal = {}; goals = {}; undefined = {}
function RegisterTableGoal(id, name) Goal = {name=name}; goals[#goals+1] = Goal end
function REGISTER_GOAL_NO_SUB_GOAL() end
function REGISTER_GOAL() end
function REGIST_FUNC(ai, goal, f, t) return {f=f, t=t or {}} end
function Init_Pseudo_Global() end
function Update_Default_NoSubGoal() return 0 end
function Common_Clear_Param(p, a, t) for i=1,100 do p[i]=0; a[i]=nil; t[i]={} end end
function SetCoolTime(ai, goal, anim, secs, w, soft)
  local p = cfg.passed and cfg.passed[anim]
  if p and p < secs then if w > 0 then return soft end end
  return w
end
out = {}; weights = {}; vars = {}; obs = {}; dels = {}; verbose = false
local function add(s) out[#out+1] = s end
function Common_Battle_Activate(ai, goal, p, acts) weights = {}; for i=1,100 do if p[i] and p[i] ~= 0 then weights[i]=p[i] end end; allacts = acts end
-- common_func_plan.lua's Approach_Act_Flex, same rolls in the same order: it runs from alwaysRun on, or from runDist on
-- by a chance in percent, and walks otherwise. It adds nothing when you are already within stop. The approach lasts
-- at most walkLife or runLife seconds: "walk<5 3s".
function Approach_Act_Flex(ai, goal, stop, runDist, alwaysRun, runPct, guardPct, walkLife, runLife)
  local d = ai:GetDist(TARGET_ENE_0)
  local roll = ai:GetRandam_Int(1, 100)
  local walk = not (alwaysRun <= d or (runDist <= d and roll <= runPct))
  ai:GetRandam_Int(1, 100)  -- whether he guards on the way
  if stop <= d then
    stop = stop + ai:GetStringIndexedNumber(walk and "AddDistWalk" or "AddDistRun")
    local life = walk and (walkLife or 3) or (runLife or 8)
    add((walk and "walk" or "run") .. "<" .. string.format("%g", stop) .. " " .. string.format("%g", life) .. "s")
  end
end
-- common_func_plan.lua's cone check: angle (0 in front, 90 right, 270 left), its full width, and a distance range
function InsideRange(ai, goal, angle, width, lo, hi)
  local d = ai:GetDist(TARGET_ENE_0)
  if d < lo or d > hi then return false end
  local a, s = ai:GetToTargetAngle(TARGET_ENE_0), angle < 0 and -1 or 1
  return (angle - width / 2 <= a and a <= angle + width / 2) or (angle - width / 2 <= a + 360 * s and a + 360 * s <= angle + width / 2)
end
function InsideDir(ai, goal, angle, width) return InsideRange(ai, goal, angle, width, -999, 999) end
-- rng: the k-th of n stratified draws, a different permutation per call
K, NN, calls = 0, 400, 0
local mult = {1,3,7,9,11,13,17,19,21,23,27,29,31,33,37,39}
local function u()
  calls = calls + 1
  if calls > 24 then return math.random() end
  return (((K * mult[calls % 16 + 1] * 61 + calls * 37) % NN) + 0.5) / NN
end
local function rint(a, b) if not b then a, b = 0, a end; a = math.floor(a); b = math.floor(b); if b <= a then return a end; return a + math.floor(u() * (b - a + 1)) end
local base = {AI_DIR_TYPE_F=0, AI_DIR_TYPE_R=90, AI_DIR_TYPE_B=180, AI_DIR_TYPE_L=-90, AI_DIR_TYPE_FR=45, AI_DIR_TYPE_FL=-45, AI_DIR_TYPE_BR=135, AI_DIR_TYPE_BL=-135}
local function inside(d, w, mx)
  local diff = math.abs(((cfg.ang or 0) - (base[d] or 0) + 180) % 360 - 180)
  return diff <= w / 2 and (not mx or cfg.d <= mx)
end
local M = {}
function M.HasSpecialEffectId(_, t, i) local s = t=="TARGET_SELF" and cfg.me or t=="TARGET_ENE_0" and cfg.you or cfg.ev; return s ~= nil and s[i] == true end
function M.GetSpecialEffectActivateInterruptId(_, i) return cfg.sig ~= nil and cfg.sig[i] == true end
function M.GetSpecialEffectInactivateInterruptId(_, i) return false end
function M.GetDist(_, t) if t == "TARGET_FRI_0" and cfg.fd then return cfg.fd end; return cfg.d end
M.GetDistXZ = M.GetDist; M.GetDistAtoB = M.GetDist
-- group fights: thinkAttr_doAdmirer is on whenever a role is given
function M.GetTeamOrder() return cfg.role or "ROLE_TYPE_None" end
function M.GetExcelParam(_, k) if k == "AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer" and cfg.role then return 1 end; return 0 end
function M.GetDistYSigned() return cfg.dy or 0 end
M.GetDistY = M.GetDistYSigned
function M.GetMovePointNumber() return cfg.mp or 0 end
function M.GetRemainingAttackCoolTime() return 0 end
function M.GetRandam_Int(_, a, b) return rint(a, b) end
function M.GetRandam_Float(_, a, b) return a + (b - a) * u() end
function M.GetHpRate() return cfg.hp or 1 end
function M.IsTargetGuard() return cfg.guard == true end
function M.IsInterupt(_, k) return cfg.int ~= nil and cfg.int[k] == true end
function M.GetAttackPassedTime(_, a) return cfg.passed and cfg.passed[a] or 999 end
function M.IsInsideTarget(_, t, d, w) return inside(d, w) end
function M.IsInsideTargetCustom(_, a, t, d, w, x, mx) if a == "TARGET_SELF" then return inside(d, w, mx) end; return cfg.youface ~= false end
function M.IsInsideTargetEx(_, a, t, d, w, mx) if a == "TARGET_SELF" then return inside(d, w, mx) end; return cfg.youface ~= false end
function M.IsFinishTimer(_, i) return not (cfg.timers and (cfg.timers[i] or 0) > 0) end
function M.GetTimer(_, i) return cfg.timers and cfg.timers[i] or 0 end
function M.GetNumber(_, i) return cfg.num and cfg.num[i] or 0 end
function M.GetStringIndexedNumber(_, k) return vars[k] or cfg.var and cfg.var[k] or 0 end
function M.SetNumber(_, i, v) if verbose then add("[num"..i.."="..v.."]") end end
function M.SetStringIndexedNumber(_, k, v) vars[k] = v end
function M.SetTimer(_, i, v) if verbose then add("[timer"..i.."="..v.."]") end end
function M.AddObserveSpecialEffectAttribute(_, t, i) if t == "TARGET_SELF" then obs[i] = true end end
function M.Replaning() add("REPLAN") end
M.Replanning = M.Replaning
function M.DeleteObserveSpecialEffectAttribute(_, t, i) if t == "TARGET_SELF" then obs[i] = nil; dels[i] = true end end
function M.DeleteObserve() end
function M.GetMapHitRadius() return cfg.r or 0.4 end
for _, k in ipairs{"GetExistMeshOnLineDistEx","GetExistMeshOnLineDistSpecifyAngleEx","GetExistMeshOnLineDistSpecifyAngle"} do M[k] = function() return 99 end end
function M.IsExistMeshOnLine() return true end  -- open ground all round, like the distances above
function M.GetToTargetAngle() return cfg.ang or 0 end
function M.IsInsideObserve() return cfg.area == true end
function M.GetEventRequest() return cfg.event or -1 end
function M.GetSA() return 10 end
function M.GetSp() return 100 end
function M.GetSpRate() return 1 end
function M.CheckDoesExistPath() return true end
function M.IsLookToTarget() return true end
unknown = {}
ai = setmetatable({}, {__index = function(t, k) if M[k] then return M[k] end; unknown[k] = true; return function() return false end end})
-- What AddSubGoal returns: chained setters (TimingSetNumber, SetTargetRange) change nothing counted.
local subgoal = setmetatable({}, {__index = function() return function(self) return self end end})
local dirs = {"F","B","L","R"}
goal = setmetatable({}, {__index = function(t, k)
  if k == "AddSubGoal" then return function(_, kind, ...)
    local a = {...}; kind = string.gsub(tostring(kind), "GOAL_COMMON_", "")
    if kind == "StepSafety" then local s = ""; for i = 1, 4 do if type(a[i+1])=="number" and a[i+1] > 0 then s = s .. dirs[i] end end; add("step" .. s)
    elseif (string.find(kind, "Attack") or string.find(kind, "Combo") or string.find(kind, "Guard")) and type(a[2]) == "number" then
      add("a" .. a[2] .. ((verbose and type(a[4])=="number") and ("(<=" .. string.format("%g", a[4]) .. ")") or ""))
    else add(kind .. (verbose and "(" .. tostring(a[1]) .. "," .. tostring(a[2]) .. "," .. tostring(a[3]) .. ")" or "")) end
    return subgoal
  end end
  return function() return 0 end end})
setmetatable(_G, {__index = function(t, k)
  if string.find(k, "^AI_") or string.find(k, "^TARGET_") or string.find(k, "^INTERUPT_") or string.find(k, "^GOAL_") or string.find(k, "^GUARD_") or string.find(k, "^ROLE_TYPE_") or string.find(k, "^ORDER_TYPE_") or string.find(k, "^AI") then return k end
  undefined[k] = true; return nil end})
function simrun(what, n, idx)
  NN = n; local res, errs, ob, dl = {}, {}, {}, {}
  for k = 0, n - 1 do
    K, calls, out, vars, obs, dels = k, 0, {}, {}, {}, {}
    local g = goals[1]; local ok, e
    if what == "int" then ok, e = pcall(function() return g.Interrupt(g, ai, goal) end)
    elseif what == "act" then ok, e = pcall(function() g.Activate(g, ai, goal); out = {}; local x = allacts[idx]; return x.f(ai, goal, x.t) end)
    else ok, e = pcall(function() return g.Activate(g, ai, goal) end) end
    if not ok then errs[tostring(e)] = (errs[tostring(e)] or 0) + 1; out[#out+1] = "ERROR" end
    local key = #out > 0 and table.concat(out, " > ") or "-"
    res[key] = (res[key] or 0) + 1; ob[key] = ob[key] or {}; for i in pairs(obs) do ob[key][i] = true end
    dl[key] = dl[key] or {}; for i in pairs(dels) do dl[key][i] = true end
  end
  return res, errs, ob, dl
end
