RegisterTableGoal(GOAL_KingOfChaos505000_Battle, "KingOfChaos505000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_KingOfChaos505000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    ai:DeleteObserve(0)
    ai:DeleteObserve(1)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:HasSpecialEffectId(TARGET_SELF, 20010260) == false then
        probabilities[8] = 100
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        if distanceEnemy <= 4 then
            probabilities[1] = 20
            probabilities[4] = 70
            probabilities[5] = 10
        else
            probabilities[43] = 100
        end
    elseif distanceEnemy >= 15 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 50
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 50
    elseif distanceEnemy >= 7 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 60
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 0
    elseif distanceEnemy >= 2 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 30
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 20
    else
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[6] = 0
        probabilities[7] = 40
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3002, 8, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3004, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3007, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3008, 15, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3009, 25, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3011, 15, probabilities[7], 1)
    acts[1] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act01)
    acts[2] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act02)
    acts[3] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act03)
    acts[4] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act04)
    acts[5] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act05)
    acts[6] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act06)
    acts[7] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act07)
    acts[8] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act08)
    acts[40] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act40)
    acts[41] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act41)
    acts[42] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act42)
    acts[43] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act43)
    acts[44] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act44)
    acts[45] = REGIST_FUNC(ai, goal, KingOfChaos505000_Act45)
    local actAfter = REGIST_FUNC(ai, goal, KingOfChaos505000_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

function KingOfChaos505000_Act01(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 2.7
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 0
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 20010200)
    local goalLife = 5
    local animationId = 3000
    local target = TARGET_ENE_0
    local successDist = 10
    local turnTime = 0
    local turnFaceAngle = 360
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act02(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 2.5
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 0
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 20010201)
    local goalLife = 5
    local animationId = 3002
    local target = TARGET_ENE_0
    local successDist = 10
    local turnTime = 0
    local turnFaceAngle = 360
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act03(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 0
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 20010202)
    local goalLife = 5
    local animationId = 3004
    local target = TARGET_ENE_0
    local successDist = 10
    local turnTime = 0
    local turnFaceAngle = 360
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act04(ai, goal, paramTbl)
    local goalLife = 5
    local animationId = 3007
    local target = TARGET_ENE_0
    local successDist = 10
    local turnTime = 0
    local turnFaceAngle = 360
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act05(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 0
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local goalLife = 5
    local animationId = 3008
    local target = TARGET_ENE_0
    local successDist = 10
    local turnTime = 0
    local turnFaceAngle = 360
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act06(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 0
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local goalLife = 5
    local animationId = 3009
    local target = TARGET_ENE_0
    local successDist = 10
    local turnTime = 0
    local turnFaceAngle = 360
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act07(ai, goal, paramTbl)
    local goalLife = 5
    local animationId = 3011
    local f9_local2 = 3012
    local target = TARGET_ENE_0
    local successDist = 10
    local turnTime = 0
    local turnFaceAngle = 360
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act08(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 7
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 0
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local goalLife = 5
    local animationId = 3009
    local target = TARGET_ENE_0
    local successDist = 10
    local turnTime = 0
    local turnFaceAngle = 360
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act40(ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Int(1, 3)
    local moveTarget = TARGET_ENE_0
    local stopDist = 0.1
    local turnTarget = TARGET_SELF
    local walk = true
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local onGuardResult = GUARD_GOAL_DESIRE_RET_Continue
    local guardSuccessOnEnd = true
    local xzDistanceOnly = AI_CALC_DIST_TYPE__XYZ
    local f11_local9 = 0
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if random <= f11_local9 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, moveTarget, stopDist, turnTarget, walk, guardStateId, onGuardResult, guardSuccessOnEnd, xzDistanceOnly)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act41(ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Int(1, 3)
    local moveTarget = TARGET_ENE_0
    local stopDist = 10
    local turnTarget = TARGET_ENE_0
    local walk = true
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f12_local6 = 0
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if random <= f12_local6 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, moveTarget, stopDist, turnTarget, walk, guardStateId)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act42(ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(0.8, 1.5)
    local moveTarget = TARGET_ENE_0
    local right = 1
    local angleThreshold = 90
    local f13_local4 = 0
    local f13_local5 = TARGET_SELF
    local isWalk = true
    local successOnEnd = true
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f13_local9 = 0
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if random <= f13_local9 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, moveTarget, right, angleThreshold, isWalk, successOnEnd, guardStateId)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act43(ai, goal, paramTbl)
    local goalLife = 2
    local turnTarget = TARGET_ENE_0
    local stopAngleWidth = 90
    local onGuardResult = GUARD_GOAL_DESIRE_RET_Continue
    local guardSuccessOnEnd = true
    local f14_local5 = 0
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if random <= f14_local5 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, turnTarget, stopAngleWidth, guardStateId, onGuardResult, guardSuccessOnEnd)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act44(ai, goal, paramTbl)
    local goalLife = 5
    local frontPriority = -1
    local backPriority = -1
    local leftPriority = 1
    local rightPriority = 1
    local target = TARGET_ENE_0
    local distSpaceCheck = 3
    local turnTime = 0
    local alwaysSuccess = true
    if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 15) then
        goal:AddSubGoal(GOAL_COMMON_StepSafety, goalLife, frontPriority, 2, leftPriority, rightPriority, target, distSpaceCheck, turnTime, alwaysSuccess)
    elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_R, 180, 180, 15) then
        goal:AddSubGoal(GOAL_COMMON_StepSafety, goalLife, frontPriority, backPriority, 1, -1, target, distSpaceCheck, turnTime, alwaysSuccess)
    elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_L, 180, 180, 15) then
        goal:AddSubGoal(GOAL_COMMON_StepSafety, goalLife, frontPriority, backPriority, -1, 1, target, distSpaceCheck, turnTime, alwaysSuccess)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_Act45(ai, goal, paramTbl)
    local goalLife = 5
    local frontPriority = -1
    local backPriority = -1
    local leftPriority = 1
    local rightPriority = 1
    local target = TARGET_ENE_0
    local distSpaceCheck = 3
    local turnTime = 0
    local alwaysSuccess = true
    local random = ai:GetRandam_Int(1, 2)
    if random == 1 then
        rightPriority = 1
        leftPriority = -1
    end
    goal:AddSubGoal(GOAL_COMMON_StepSafety, goalLife, frontPriority, backPriority, leftPriority, rightPriority, target, distSpaceCheck, turnTime, alwaysSuccess)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingOfChaos505000_ActAfter_AdjustSpace(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_KingOfChaos505000_AfterAttackAct, 10)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if ai:HasSpecialEffectId(TARGET_SELF, 20010200) then
            ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 20010200)
            local distanceEnemy = ai:GetDist(TARGET_ENE_0)
            local random = ai:GetRandam_Int(1, 100)
            if distanceEnemy <= 5 then
                goal:ClearSubGoal()
                local goalLife = 5
                local animationId = 3001
                local target = TARGET_ENE_0
                local successDist = 10
                local upAngleThreshold = 0
                local downAngleThreshold = 360
                local f20_local8 = 0
                local f20_local9 = 0
                if random <= 50 then
                    animationId = 3010
                end
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, goalLife, animationId, target, successDist, upAngleThreshold, downAngleThreshold, f20_local8, f20_local9)
            end
            return true
        end
        if ai:HasSpecialEffectId(TARGET_SELF, 20010201) then
            ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 20010201)
            local distanceEnemy = ai:GetDist(TARGET_ENE_0)
            local random = ai:GetRandam_Int(1, 100)
            if distanceEnemy <= 5 and random <= 50 then
                goal:ClearSubGoal()
                local goalLife = 5
                local animationId = 3003
                local target = TARGET_ENE_0
                local successDist = 10
                local upAngleThreshold = 0
                local downAngleThreshold = 360
                local f20_local8 = 0
                local f20_local9 = 0
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, goalLife, animationId, target, successDist, upAngleThreshold, downAngleThreshold, f20_local8, f20_local9)
            end
            return true
        end
        if ai:HasSpecialEffectId(TARGET_SELF, 20010202) then
            ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 20010202)
            local distanceEnemy = ai:GetDist(TARGET_ENE_0)
            local random = ai:GetRandam_Int(1, 100)
            if distanceEnemy <= 5 and random <= 50 then
                goal:ClearSubGoal()
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
                    local goalLife = 5
                    local animationId = 3005
                    local target = TARGET_ENE_0
                    local successDist = 10
                    local upAngleThreshold = 0
                    local downAngleThreshold = 360
                    local f20_local8 = 0
                    local f20_local9 = 0
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, goalLife, animationId, target, successDist, upAngleThreshold, downAngleThreshold, f20_local8, f20_local9)
                else
                    local goalLife = 5
                    local animationId = 3007
                    local target = TARGET_ENE_0
                    local successDist = 10
                    local upAngleThreshold = 0
                    local downAngleThreshold = 360
                    local f20_local8 = 0
                    local f20_local9 = 0
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, goalLife, animationId, target, successDist, upAngleThreshold, downAngleThreshold, f20_local8, f20_local9)
                end
            end
            return true
        end
    end
    return false
end

RegisterTableGoal(GOAL_KingOfChaos505000_AfterAttackAct, "KingOfChaos505000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_KingOfChaos505000_AfterAttackAct, true)

Goal.Activate = function (self, ai, goal)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

