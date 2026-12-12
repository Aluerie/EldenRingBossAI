RegisterTableGoal(GOAL_Wyvern450010_Battle, "Wyvern450010_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Wyvern450010_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local eventRequest = ai:GetEventRequest()
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[2] = 30
    elseif eventRequest == 10 then
        probabilities[12] = 50
    elseif eventRequest == 20 then
        probabilities[11] = 50
    elseif distanceEnemy <= 5 then
        probabilities[6] = 50
    else
        probabilities[10] = 50
    end
    acts[1] = REGIST_FUNC(ai, goal, Wyvern450010_Act01)
    acts[2] = REGIST_FUNC(ai, goal, Wyvern450010_Act02)
    acts[3] = REGIST_FUNC(ai, goal, Wyvern450010_Act03)
    acts[4] = REGIST_FUNC(ai, goal, Wyvern450010_Act04)
    acts[5] = REGIST_FUNC(ai, goal, Wyvern450010_Act05)
    acts[6] = REGIST_FUNC(ai, goal, Wyvern450010_Act06)
    acts[7] = REGIST_FUNC(ai, goal, Wyvern450010_Act07)
    acts[8] = REGIST_FUNC(ai, goal, Wyvern450010_Act08)
    acts[9] = REGIST_FUNC(ai, goal, Wyvern450010_Act09)
    acts[10] = REGIST_FUNC(ai, goal, Wyvern450010_Act10)
    acts[11] = REGIST_FUNC(ai, goal, Wyvern450010_Act11)
    acts[12] = REGIST_FUNC(ai, goal, Wyvern450010_Act12)
    acts[20] = REGIST_FUNC(ai, goal, Wyvern450010_Act20)
    acts[21] = REGIST_FUNC(ai, goal, Wyvern450010_Act21)
    local actAfter = REGIST_FUNC(ai, goal, Wyvern450010_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

function Wyvern450010_Act01(ai, goal, paramTbl)
    local animationId = 3002
    local animationId_2 = 3003
    local successDist = 15 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 20 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 5, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, animationId_2, TARGET_ENE_0, successDist_2, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act02(ai, goal, paramTbl)
    local animationId = 3004
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act03(ai, goal, paramTbl)
    local animationId = 3005
    local animationId_2 = 3006
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local angleToEnemy = ai:GetRelativeAngleFromTarget(TARGET_ENE_0)
    if angleToEnemy >= 5 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act04(ai, goal, paramTbl)
    local animationId = 3007
    local animationId_2 = 3008
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local angleToEnemy = ai:GetRelativeAngleFromTarget(TARGET_ENE_0)
    if angleToEnemy <= -5 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act05(ai, goal, paramTbl)
    local animationId = 3009
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 15, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act06(ai, goal, paramTbl)
    local animationId = 3010
    local animationId_2 = 3011
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local angleToEnemy = ai:GetRelativeAngleFromTarget(TARGET_ENE_0)
    if angleToEnemy <= -5 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act07(ai, goal, paramTbl)
    local animationId = 3012
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act08(ai, goal, paramTbl)
    local animationId = 3004
    local animationId_2 = 3001
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act09(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 15, 3000, TARGET_ENE_0, DIST_None, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act10(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, DIST_None, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act11(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, DIST_None, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act12(ai, goal, paramTbl)
    local f14_local0 = 3012
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_Act20(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 8
    local runDist = 8
    local guardProb = 0
    local random = ai:GetRandam_Int(1, 100)
    local f15_local5 = -1
    if random <= guardProb then
        f15_local5 = 9910
    end
    if stopDist <= distanceEnemy then
        Approach_Act(ai, goal, stopDist, runDist, guardProb, 3)
    end
end

function Wyvern450010_Act21(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450010_ActAfter_AdjustSpace(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_Wyvern450010_AfterAttackAct, 10)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    if ai:IsInterupt(INTERUPT_ForgetTarget) and ai:GetAttackPassedTime(3023) >= 12 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, DIST_None, 0, 90)
        return true
    end
    return false
end

RegisterTableGoal(GOAL_Wyvern450010_AfterAttackAct, "Wyvern450010_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Wyvern450010_AfterAttackAct, true)

Goal.Activate = function (self, ai, goal)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

