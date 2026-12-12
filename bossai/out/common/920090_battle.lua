RegisterTableGoal(GOAL_GHOST_920090_Battle, "MoujaSoldier_Sword_110005_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_GHOST_920090_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    Init_Pseudo_Global(ai, goal)
    ai:SetStringIndexedNumber("Dist_SideStep", 2.7 + 1)
    ai:SetStringIndexedNumber("Dist_BackStep", 2.5 + 1)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local eventRequest = ai:GetEventRequest()
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    probabilities[1] = 50
    probabilities[4] = 0
    probabilities[7] = 50
    probabilities[8] = 0
    probabilities[14] = 0
    acts[1] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act01)
    acts[2] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act02)
    acts[4] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act04)
    acts[5] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act05)
    acts[6] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act06)
    acts[7] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act07)
    acts[8] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act08)
    acts[9] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act09)
    acts[11] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act11)
    acts[12] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act12)
    acts[13] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act13)
    acts[14] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act14)
    acts[15] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act15)
    acts[16] = REGIST_FUNC(ai, goal, MoujaSoldier110005_Act16)
    local actAfter = REGIST_FUNC(ai, goal, MoujaSoldier110005_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

function MoujaSoldier110005_Act01(ai, goal, paramTbl)
    local stopDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3000
    local animationId_2 = 3001
    local animationId_3 = 3002
    local successDist = 2.4 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local successDist_2 = 3.9 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local successDist_3 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 35 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist_3, turnTime, turnFaceAngle, 0, 0)
    elseif random <= 75 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, successDist_3, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, successDist_2, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, successDist_3, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act02(ai, goal, paramTbl)
    local stopDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3003
    local animationId_2 = 3001
    local successDist = 2.4 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local successDist_2 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 90 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist_2, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, successDist_2, 0, 0)
    end
end

function MoujaSoldier110005_Act04(ai, goal, paramTbl)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3005
    local successDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act05(ai, goal, paramTbl)
    local stopDist = 2.3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.3 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 2.3 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3006
    local successDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act06(ai, goal, paramTbl)
    local stopDist = 12.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 12.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 12.5 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3007
    local successDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = -1
    local turnFaceAngle = 45
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act07(ai, goal, paramTbl)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3008
    local animationId_2 = 3005
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local successDist_2 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 30 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist_2, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, successDist_2, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act08(ai, goal, paramTbl)
    local stopDist = 2.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.2 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 2.2 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3009
    local animationId_2 = 3005
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local successDist_2 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 30 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist_2, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, successDist_2, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act09(ai, goal, paramTbl)
    local stopDist = 13.4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 13.4 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 13.4 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3011
    local successDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = -1
    local turnFaceAngle = 45
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act11(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 10
    local runDist = 12
    local guardProb = 0
    local distanceEnemy_2 = ai:GetDist(TARGET_ENE_0)
    if stopDist <= distanceEnemy_2 then
        Approach_Act(ai, goal, stopDist, runDist, guardProb, 3)
    end
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 10, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act12(ai, goal, paramTbl)
    local f12_local0 = 0
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if random <= f12_local0 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 4, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act13(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, ai:GetRandam_Int(15, 20))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act14(ai, goal, paramTbl)
    local stopDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3000
    local animationId_2 = 3009
    local successDist = 2.2 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local successDist_2 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 20 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist_2, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, successDist_2, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MoujaSoldier110000_Act15(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    local f15_local2 = math.abs(distanceYEnemy)
    local random = ai:GetRandam_Int(1, 100)
    if distanceEnemy >= 12 then
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.7, 1.3), TARGET_ENE_0, 0, 0, 0)
    else
        local animationId = 3011
        local successDist = 999
        local turnTime = -1
        local turnFaceAngle = 45
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.7, 1.3), TARGET_ENE_0, 0, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.7, 1.3), TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldier110005_Act16(ai, goal, paramTbl)
    local stopDist = 999
    local canRunDist = 13.4 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 13.4 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 50
    local guardProbability = 0
    local walkLife = 4
    local runLife = 8
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3011
    local successDist = 999
    local turnTime = -1
    local turnFaceAngle = 45
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(1.3, 2.2), TARGET_ENE_0):SetTargetRange(0, 7, 999)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MoujaSoldier110005_ActAfter_AdjustSpace(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_MoujaSoldier_Sword_110005_AfterAttackAct, 10)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    return false
end

