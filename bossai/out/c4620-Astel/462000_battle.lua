RegisterTableGoal(GOAL_Astile462000_Battle, "Astile462000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Astile462000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
    ai:SetStringIndexedNumber("Warp_Bagworm", 0)
    ai:SetStringIndexedNumber("Warp_HU", 0)
    ai:SetNumber(10, 0)
    ai:SetNumber(9, 0)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    ai:SetStringIndexedNumber("Dist_SideStep", 5)
    ai:SetStringIndexedNumber("Dist_BackStep", 5)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 16720)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 16721)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5039)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16744)
    local eventRequest = ai:GetEventRequest()
    if ai:HasSpecialEffectId(TARGET_SELF, 16721) or ai:HasSpecialEffectId(TARGET_SELF, 16722) or ai:HasSpecialEffectId(TARGET_SELF, 16723) then
        if ai:GetLatestSoundBehaviorID() == 462000 or ai:GetLatestSoundBehaviorID() == 462010 or ai:GetLatestSoundBehaviorID() == 462010 then
            probabilities[35] = 999
        else
            probabilities[36] = 999
        end
    elseif distanceEnemy > 40 then
        probabilities[11] = 999
        probabilities[12] = 40
        probabilities[14] = 30
        probabilities[21] = 30
        probabilities[30] = 30
        probabilities[49] = 30
    elseif distanceEnemy > 20 then
        probabilities[12] = 50
        probabilities[14] = 20
        probabilities[21] = 30
        probabilities[30] = 30
    elseif distanceEnemy > 10 then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, 120, 50, 20) then
            probabilities[2] = 20
            probabilities[3] = 20
            probabilities[4] = 10
            probabilities[14] = 30
            probabilities[30] = 50
        else
            probabilities[14] = 30
            probabilities[30] = 20
            probabilities[41] = 10
        end
    elseif distanceEnemy > 6 then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, 120, 50, 20) then
            probabilities[2] = 20
            probabilities[3] = 20
            probabilities[4] = 10
            probabilities[14] = 30
            probabilities[24] = 20
            probabilities[30] = 20
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 50, 50) then
            probabilities[5] = 20
            probabilities[6] = 20
            probabilities[9] = 15
            probabilities[10] = 15
            probabilities[15] = 30
            probabilities[20] = 30
            probabilities[30] = 20
        else
            probabilities[5] = 20
            probabilities[6] = 20
            probabilities[15] = 30
            probabilities[20] = 30
            probabilities[30] = 20
        end
    elseif distanceEnemy > -2 then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, 120, 50, 20) then
            probabilities[2] = 10
            probabilities[3] = 10
            probabilities[4] = 5
            probabilities[9] = 15
            probabilities[10] = 15
            probabilities[24] = 20
            probabilities[30] = 30
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 50, 50) then
            probabilities[1] = 10
            probabilities[4] = 10
            probabilities[5] = 20
            probabilities[9] = 20
            probabilities[10] = 20
            probabilities[15] = 30
            probabilities[23] = 5
            probabilities[20] = 15
            probabilities[24] = 5
            probabilities[30] = 20
        else
            probabilities[2] = 10
            probabilities[3] = 10
            probabilities[4] = 5
            probabilities[9] = 15
            probabilities[10] = 15
            probabilities[20] = 15
            probabilities[24] = 15
            probabilities[30] = 20
        end
    else
        probabilities[2] = 15
        probabilities[3] = 15
        probabilities[4] = 10
        probabilities[9] = 20
        probabilities[24] = 20
        probabilities[30] = 45
    end
    local lineWidth = 8
    ai:SetStringIndexedNumber("ExistMeshOnLine_F", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_F, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_SELF_F", ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_F, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_SELF_B", ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_B, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_SELF_L", ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_L, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_SELF_R", ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_R, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_ToB", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToB, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_ToBL", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToBL, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_ToBR", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToBR, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_ToL", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToL, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_ToR", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToR, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_ToF", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToF, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_ToFL", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToFL, 25 + lineWidth, lineWidth, 0))
    ai:SetStringIndexedNumber("ExistMeshOnLine_ToFR", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToFR, 25 + lineWidth, lineWidth, 0))
    probabilities[1] = SetCoolTime(ai, goal, 3000, 5 + ai:GetRandam_Int(0, 10), probabilities[1], 0)
    probabilities[2] = SetCoolTime(ai, goal, 3001, 15 + ai:GetRandam_Int(0, 10), probabilities[2], 0)
    probabilities[3] = SetCoolTime(ai, goal, 3002, 15 + ai:GetRandam_Int(0, 10), probabilities[3], 0)
    probabilities[4] = SetCoolTime(ai, goal, 3024, 20 + ai:GetRandam_Int(0, 10), probabilities[4], 0)
    probabilities[9] = SetCoolTime(ai, goal, 3014, 10 + ai:GetRandam_Int(0, 10), probabilities[9], 0)
    probabilities[10] = SetCoolTime(ai, goal, 3019, 10 + ai:GetRandam_Int(0, 10), probabilities[10], 0)
    probabilities[11] = SetCoolTime(ai, goal, 3013, 20 + ai:GetRandam_Int(0, 10), probabilities[11], 0)
    probabilities[12] = SetCoolTime(ai, goal, 3012, 10 + ai:GetRandam_Int(0, 10), probabilities[12], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3026, 15 + ai:GetRandam_Int(0, 5), probabilities[14], 0)
    probabilities[20] = SetCoolTime(ai, goal, 3010, 15 + ai:GetRandam_Int(0, 10), probabilities[20], 0)
    probabilities[23] = SetCoolTime(ai, goal, 3015, 30 + ai:GetRandam_Int(0, 10), probabilities[23], 0)
    probabilities[24] = SetCoolTime(ai, goal, 3016, 60 + ai:GetRandam_Int(0, 10), probabilities[24], 0)
    probabilities[30] = SetCoolTime(ai, goal, 3003, 40 + ai:GetRandam_Int(0, 10), probabilities[30], 1)
    probabilities[30] = SetCoolTime(ai, goal, 20005, 40 + ai:GetRandam_Int(0, 10), probabilities[30], 1)
    probabilities[30] = SetCoolTime(ai, goal, 20015, 40 + ai:GetRandam_Int(0, 10), probabilities[30], 1)
    if distanceEnemy > 50 then
        probabilities[21] = 0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 16744) == false then
        probabilities[11] = 0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 16744) == false and ai:GetHpRate(TARGET_SELF) <= 0.6 then
        probabilities[30] = probabilities[30] * 80
    end
    if ai:GetHpRate(TARGET_SELF) >= 0.97 then
        probabilities[30] = 0
        probabilities[49] = 0
    end
    acts[1] = REGIST_FUNC(ai, goal, Astile462000_Act01)
    acts[2] = REGIST_FUNC(ai, goal, Astile462000_Act02)
    acts[3] = REGIST_FUNC(ai, goal, Astile462000_Act03)
    acts[4] = REGIST_FUNC(ai, goal, Astile462000_Act04)
    acts[5] = REGIST_FUNC(ai, goal, Astile462000_Act05)
    acts[6] = REGIST_FUNC(ai, goal, Astile462000_Act06)
    acts[9] = REGIST_FUNC(ai, goal, Astile462000_Act09)
    acts[10] = REGIST_FUNC(ai, goal, Astile462000_Act10)
    acts[11] = REGIST_FUNC(ai, goal, Astile462000_Act11)
    acts[12] = REGIST_FUNC(ai, goal, Astile462000_Act12)
    acts[14] = REGIST_FUNC(ai, goal, Astile462000_Act14)
    acts[15] = REGIST_FUNC(ai, goal, Astile462000_Act15)
    acts[20] = REGIST_FUNC(ai, goal, Astile462000_Act20)
    acts[21] = REGIST_FUNC(ai, goal, Astile462000_Act21)
    acts[23] = REGIST_FUNC(ai, goal, Astile462000_Act23)
    acts[24] = REGIST_FUNC(ai, goal, Astile462000_Act24)
    acts[30] = REGIST_FUNC(ai, goal, Astile462000_Act30)
    acts[35] = REGIST_FUNC(ai, goal, Astile462000_Act35)
    acts[36] = REGIST_FUNC(ai, goal, Astile462000_Act36)
    acts[39] = REGIST_FUNC(ai, goal, Astile462000_Act39)
    acts[40] = REGIST_FUNC(ai, goal, Astile462000_Act40)
    acts[41] = REGIST_FUNC(ai, goal, Astile462000_Act41)
    acts[42] = REGIST_FUNC(ai, goal, Astile462000_Act42)
    acts[43] = REGIST_FUNC(ai, goal, Astile462000_Act43)
    acts[44] = REGIST_FUNC(ai, goal, Astile462000_Act44)
    acts[45] = REGIST_FUNC(ai, goal, Astile462000_Act45)
    acts[49] = REGIST_FUNC(ai, goal, Astile462000_Act49)
    local actAfter = REGIST_FUNC(ai, goal, Astile462000_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

function Astile462000_Act01(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 2.5
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3000
    local f3_local10 = 3003
    local f3_local11 = 3002
    local f3_local12 = 3009
    local successDist = 4.5
    local f3_local14 = 0
    local f3_local15 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act02(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 2.5
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3001
    local successDist = 4.5
    local f4_local11 = 0
    local f4_local12 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act03(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3002
    local successDist = 4.5
    local f5_local4 = 0
    local f5_local5 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act04(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 6
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3024
    local successDist = 4.5
    local f6_local11 = 0
    local f6_local12 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act05(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3004
    local f7_local3 = 3006
    local f7_local4 = 3002
    local f7_local5 = 3009
    local successDist = 999
    local f7_local7 = 0
    local f7_local8 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act06(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3005
    local f8_local3 = 3001
    local f8_local4 = 3002
    local f8_local5 = 3009
    local successDist = 4.5
    local f8_local7 = 0
    local f8_local8 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act07(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3006
    local f9_local3 = 3001
    local f9_local4 = 3002
    local f9_local5 = 3009
    local successDist = 4.5
    local f9_local7 = 0
    local f9_local8 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act09(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3014
    local successDist = 4.5
    local f10_local4 = 0
    local f10_local5 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act10(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3019
    local successDist = 4.5
    local f11_local4 = 0
    local f11_local5 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act11(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3013
    local successDist = 4.5
    local turnTime = 2
    local turnFaceAngle = 30
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act12(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3012
    local successDist = 4.5
    local turnTime = 2
    local turnFaceAngle = 30
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act14(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 30
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3026
    local successDist = 4.5
    local f14_local11 = 0
    local f14_local12 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act15(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 8
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3008
    local successDist = 4.5
    local f15_local11 = 0
    local f15_local12 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act20(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 10
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 5
    local runLife = 5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3010
    local successDist = 3.5
    local f16_local11 = 0
    local f16_local12 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act21(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3011
    local successDist = 3.5
    local f17_local4 = 0
    local f17_local5 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act23(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 2.5
    local canRunDist = 999
    local forceRunMinDist = 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 5
    local runLife = 5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3015
    local successDist = 3.5
    local f18_local11 = 0
    local f18_local12 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    if random <= 30 then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId, TARGET_ENE_0, successDist, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act24(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3016
    local successDist = 3.5
    local f19_local4 = 0
    local f19_local5 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act30(ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3003
    local animationId_2 = 20005
    local animationId_3 = 20015
    local f20_local4 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local f20_local5 = 0
    local f20_local6 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5035)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5036)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5037)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16744)
    ai:SetStringIndexedNumber("Warp_Bagworm", 0)
    if ai:GetNumber(10) >= 4 then
        ai:SetNumber(10, 0)
    end
    if ai:GetHpRate(TARGET_SELF) <= 0.85 then
        if ai:HasSpecialEffectId(TARGET_SELF, 16744) == false and ai:GetHpRate(TARGET_SELF) <= 0.6 then
            ai:SetStringIndexedNumber("Warp_Bagworm", 0)
        elseif ai:GetNumber(10) == 0 then
            ai:SetStringIndexedNumber("Warp_Bagworm", 1)
            ai:SetNumber(10, ai:GetNumber(10) + 1)
        elseif random > 40 and ai:GetAttackPassedTime(3016) >= 60 then
            ai:SetStringIndexedNumber("Warp_Bagworm", 1)
        else
            ai:SetNumber(10, ai:GetNumber(10) + 1)
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 16744) == false and ai:GetHpRate(TARGET_SELF) <= 0.6 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_3, TARGET_ENE_0, 999, 0, 0, 0, 0)
    elseif ai:HasSpecialEffectId(TARGET_SELF, 16720) and ai:HasSpecialEffectId(TARGET_SELF, 16744) and ai:GetStringIndexedNumber("Warp_Bagworm") == 1 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, 999, 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 999, 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act35(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    ai:SetNumber(15, 0)
    goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Int(0, 0), TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3017, TARGET_ENE_0, SuccessDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act36(ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    local f22_local1 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local f22_local2 = 0
    local f22_local3 = 0
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.2, TARGET_ENE_0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act39(ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 20005
    local f23_local2 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local f23_local3 = 0
    local f23_local4 = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 999, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act40(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 3, TARGET_ENE_0, 1, TARGET_SELF, false, -1, AI_DIR_TYPE_ToR, 3)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act41(ai, goal, paramTbl)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 7, TARGET_SELF, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act42(ai, goal, paramTbl)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    if ai:HasSpecialEffectId(TARGET_SELF, 16500) and ai:GetHpRate(TARGET_SELF) >= 0.98 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 3, TARGET_SELF, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 3, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act43(ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2, TARGET_ENE_0, 7, TARGET_ENE_0, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.2, TARGET_ENE_0, 7, TARGET_ENE_0, true, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act44(ai, goal, paramTbl)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act45(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, ai:GetRandam_Int(90, 180), 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act46(ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    local f30_local1 = 3003
    local f30_local2 = 20016
    local f30_local3 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local f30_local4 = 0
    local f30_local5 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    goal:AddSubGoal(GOAL_COMMON_StepSafety, 5, -1, 1, -1, -1, TARGET_ENE_0, 0, 0, false)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act48(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_Act49(ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3003
    local animationId_2 = 20005
    local animationId_3 = 20015
    local f32_local4 = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local f32_local5 = 0
    local f32_local6 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16711)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16712)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16713)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5035)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5036)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5037)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16744)
    ai:SetStringIndexedNumber("Warp_Bagworm", 0)
    if ai:GetNumber(10) >= 4 then
        ai:SetNumber(10, 0)
    end
    if ai:GetHpRate(TARGET_SELF) <= 0.85 then
        if ai:HasSpecialEffectId(TARGET_SELF, 16744) == false and ai:GetHpRate(TARGET_SELF) <= 0.6 then
            ai:SetStringIndexedNumber("Warp_Bagworm", 0)
        elseif ai:GetNumber(10) == 0 then
            ai:SetStringIndexedNumber("Warp_Bagworm", 1)
            ai:SetNumber(10, ai:GetNumber(10) + 1)
        elseif random > 40 and ai:GetAttackPassedTime(3016) >= 60 then
            ai:SetStringIndexedNumber("Warp_Bagworm", 1)
        else
            ai:SetNumber(10, ai:GetNumber(10) + 1)
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 16744) == false and ai:GetHpRate(TARGET_SELF) <= 0.6 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_3, TARGET_ENE_0, 999, 0, 0, 0, 0)
    elseif ai:HasSpecialEffectId(TARGET_SELF, 16720) and ai:HasSpecialEffectId(TARGET_SELF, 16744) and ai:GetStringIndexedNumber("Warp_Bagworm") == 1 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, 999, 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 999, 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Astile462000_ActAfter_AdjustSpace(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_Astile462000_AfterAttackAct, 10)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local number0 = ai:GetNumber(0)
    local number1 = ai:GetNumber(1)
    local random_3 = ai:GetRandam_Int(0, 10)
    local random_4 = ai:GetRandam_Int(0, 5)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 16721) or ai:HasSpecialEffectId(TARGET_SELF, 16722) or ai:HasSpecialEffectId(TARGET_SELF, 16723) then
        return false
    end
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5035)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5036)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5037)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 16744)
    if ai:IsInterupt(INTERUPT_Shoot) and ai:HasSpecialEffectId(TARGET_SELF, 5039) == false then
        if distanceEnemy > 10 and distanceEnemy < 20 and ai:GetAttackPassedTime(3026) >= 10 + random_4 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        elseif distanceEnemy > 20 and ai:GetAttackPassedTime(3025) >= 15 + random_4 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if ai:HasSpecialEffectId(TARGET_SELF, 5035) or ai:HasSpecialEffectId(TARGET_SELF, 16713) then
            local directionFromTarget = AI_DIR_TYPE_F
            local warpTarget = TARGET_ENE_0
            local lineWidth = 8
            local distanceFromTarget = 55
            local warpPosMinDist = 10
            local random_5 = 0
            local f36_local14 = 0
            local f36_local15 = 0
            local f36_local16 = 0
            local f36_local17 = 0
            local f36_local18 = 0
            local f36_local19 = 0
            local f36_local20 = 0
            local f36_local21 = 0
            local f36_local22 = 0
            local f36_local23 = 0
            local f36_local24 = 0
            local f36_local25 = 0
            local f36_local26 = 0
            ai:SetStringIndexedNumber("ExistMeshOnLine_F", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_F, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_SELF_F", ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_F, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_SELF_B", ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_B, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_SELF_L", ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_L, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_SELF_R", ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_R, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_ToB", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToB, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_ToBL", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToBL, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_ToBR", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToBR, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_ToL", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToL, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_ToR", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToR, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_ToF", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToF, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_ToFL", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToFL, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("ExistMeshOnLine_ToFR", ai:GetExistMeshOnLineDistEx(TARGET_ENE_0, AI_DIR_TYPE_ToFR, 25 + lineWidth, lineWidth, 0))
            ai:SetStringIndexedNumber("Warp_Goal_F", 0)
            ai:SetStringIndexedNumber("Warp_Goal_B", 0)
            ai:SetStringIndexedNumber("Warp_Goal_L", 0)
            ai:SetStringIndexedNumber("Warp_Goal_R", 0)
            ai:SetStringIndexedNumber("Warp_Goal_ToB", 0)
            ai:SetStringIndexedNumber("Warp_Goal_ToBL", 0)
            ai:SetStringIndexedNumber("Warp_Goal_ToBR", 0)
            ai:SetStringIndexedNumber("Warp_Goal_ToL", 0)
            ai:SetStringIndexedNumber("Warp_Goal_ToR", 0)
            ai:SetStringIndexedNumber("Warp_Goal_ToF", 0)
            ai:SetStringIndexedNumber("Warp_Goal_ToFL", 0)
            ai:SetStringIndexedNumber("Warp_Goal_ToFR", 0)
            ai:SetStringIndexedNumber("Failed", 0)
            ai:SetStringIndexedNumber("Passed", 0)
            ai:SetNumber(13, 0)
            if ai:GetStringIndexedNumber("Warp_Bagworm") == 1 and ai:HasSpecialEffectId(TARGET_SELF, 16713) == false then
                local distanceFromTarget_2 = 13
                if ai:GetStringIndexedNumber("ExistMeshOnLine_SELF_F") <= 15 then
                    f36_local14 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_SELF_B") <= 15 then
                    f36_local15 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_SELF_L") <= 15 then
                    f36_local16 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_SELF_R") <= 15 then
                    f36_local17 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToB") <= 15 then
                    f36_local18 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToBL") <= 15 then
                    f36_local19 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToBR") <= 15 then
                    f36_local20 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToF") <= 15 then
                    f36_local23 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToFL") <= 15 then
                    f36_local24 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToFR") <= 15 then
                    f36_local25 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToL") <= 15 then
                    f36_local21 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToR") <= 15 then
                    f36_local22 = 0
                end
                f36_local14 = 0
                f36_local15 = 0
                f36_local16 = 0
                f36_local17 = 0
                f36_local18 = 0
                f36_local19 = 0
                f36_local20 = 0
                f36_local21 = 0
                f36_local22 = 0
                f36_local23 = 10
                f36_local24 = 10
                f36_local25 = 10
                f36_local26 = 0
                random_5 = ai:GetRandam_Int(0, f36_local21 + f36_local22 + f36_local23 + f36_local24 + f36_local25)
                if f36_local21 + f36_local22 + f36_local23 + f36_local25 == 0 then
                    ai:SetStringIndexedNumber("Failed", 1)
                    goal:ClearSubGoal()
                    return true
                elseif f36_local21 ~= 0 and random_5 <= f36_local21 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToL", 1)
                    directionFromTarget = AI_DIR_TYPE_ToL
                elseif f36_local22 ~= 0 and random_5 <= f36_local21 + f36_local22 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToR", 1)
                    directionFromTarget = AI_DIR_TYPE_ToR
                elseif f36_local23 ~= 0 and random_5 <= f36_local21 + f36_local22 + f36_local23 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToF", 1)
                    directionFromTarget = AI_DIR_TYPE_ToF
                elseif f36_local24 ~= 0 and random_5 <= f36_local21 + f36_local22 + f36_local23 + f36_local24 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToFL", 1)
                    directionFromTarget = AI_DIR_TYPE_ToFL
                elseif f36_local25 ~= 0 and random_5 <= f36_local21 + f36_local22 + f36_local23 + f36_local24 + f36_local25 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToFR", 1)
                    directionFromTarget = AI_DIR_TYPE_ToFR
                else
                    ai:SetStringIndexedNumber("Failed", 1)
                    warpTarget = TARGET_EVENT
                    local random_6 = ai:GetRandam_Int(0, 3)
                    if random_6 == 0 then
                        directionFromTarget = AI_DIR_TYPE_F
                    elseif random_6 == 0 then
                        directionFromTarget = AI_DIR_TYPE_B
                    elseif random_6 == 0 then
                        directionFromTarget = AI_DIR_TYPE_L
                    else
                        directionFromTarget = AI_DIR_TYPE_R
                    end
                    local random_7 = ai:GetRandam_Int(0, 30)
                    warpPosMinDist = 0
                end
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ToTargetWarp, 10, warpTarget, directionFromTarget, distanceFromTarget_2, TARGET_ENE_0, 0, 0, warpPosMinDist)
                goal:AddSubGoal(GOAL_COMMON_SetNumberRealtime, 0.1, 13, 1)
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3017, TARGET_ENE_0, 999, 0, 0, 0, 0)
            else
                if ai:GetStringIndexedNumber("ExistMeshOnLine_SELF_F") <= 25 then
                    f36_local14 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_SELF_B") <= 25 then
                    f36_local15 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_SELF_L") <= 25 then
                    f36_local16 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_SELF_R") <= 25 then
                    f36_local17 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToB") <= 25 then
                    f36_local18 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToBL") <= 25 then
                    f36_local19 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToBR") <= 25 then
                    f36_local20 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToF") <= 25 then
                    f36_local23 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToFL") <= 25 then
                    f36_local24 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToFR") <= 25 then
                    f36_local25 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToL") <= 25 then
                    f36_local21 = 0
                end
                if ai:GetStringIndexedNumber("ExistMeshOnLine_ToR") <= 25 then
                    f36_local22 = 0
                end
                f36_local14 = 0
                f36_local15 = 0
                f36_local16 = 0
                f36_local17 = 0
                f36_local18 = 0
                f36_local19 = 0
                f36_local20 = 0
                f36_local21 = 5
                f36_local22 = 5
                f36_local23 = 10
                f36_local24 = 10
                f36_local25 = 10
                f36_local26 = 0
                random_5 = ai:GetRandam_Int(0, f36_local21 + f36_local22 + f36_local23 + f36_local24 + f36_local25)
                if ai:HasSpecialEffectId(TARGET_SELF, 16744) == false then
                    local f36_local27 = 55
                end
                if f36_local21 + f36_local22 + f36_local23 + f36_local25 == 0 then
                    ai:SetStringIndexedNumber("Failed", 1)
                    goal:ClearSubGoal()
                    return true
                elseif f36_local21 ~= 0 and random_5 <= f36_local21 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToL", 1)
                    directionFromTarget = AI_DIR_TYPE_ToL
                elseif f36_local22 ~= 0 and random_5 <= f36_local21 + f36_local22 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToR", 1)
                    directionFromTarget = AI_DIR_TYPE_ToR
                elseif f36_local23 ~= 0 and random_5 <= f36_local21 + f36_local22 + f36_local23 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToF", 1)
                    directionFromTarget = AI_DIR_TYPE_ToF
                elseif f36_local24 ~= 0 and random_5 <= f36_local21 + f36_local22 + f36_local23 + f36_local24 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToFL", 1)
                    directionFromTarget = AI_DIR_TYPE_ToFL
                elseif f36_local25 ~= 0 and random_5 <= f36_local21 + f36_local22 + f36_local23 + f36_local24 + f36_local25 then
                    ai:SetStringIndexedNumber("Warp_Goal_ToFR", 1)
                    directionFromTarget = AI_DIR_TYPE_ToFR
                else
                    ai:SetStringIndexedNumber("Failed", 1)
                    warpTarget = TARGET_EVENT
                    local random_6 = ai:GetRandam_Int(0, 3)
                    if random_6 == 0 then
                        directionFromTarget = AI_DIR_TYPE_F
                    elseif random_6 == 0 then
                        directionFromTarget = AI_DIR_TYPE_B
                    elseif random_6 == 0 then
                        directionFromTarget = AI_DIR_TYPE_L
                    else
                        directionFromTarget = AI_DIR_TYPE_R
                    end
                    local random_7 = ai:GetRandam_Int(0, 30)
                    warpPosMinDist = 0
                end
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ToTargetWarp, 10, warpTarget, directionFromTarget, distanceFromTarget, TARGET_ENE_0, 0, 0, warpPosMinDist)
                goal:AddSubGoal(GOAL_COMMON_SetNumberRealtime, 0.1, 13, 1)
                if distanceEnemy < 20 then
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 20016, TARGET_ENE_0, 999, 0, 0, 0, 0)
                else
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 20016, TARGET_ENE_0, 999, 0, 0, 0, 0)
                end
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5036) and ai:GetNumber(13) ~= 1 then
            local directionFromTarget = AI_DIR_TYPE_F
            local f36_local9 = TARGET_ENE_0
            local f36_local10 = 8
            local distanceFromTarget = ai:GetRandam_Int(0, 30)
            local warpPosMinDist = 0
            local warpTarget = TARGET_EVENT
            local random_5 = ai:GetRandam_Int(0, 3)
            if random_5 == 0 then
                directionFromTarget = AI_DIR_TYPE_F
            elseif random_5 == 1 then
                directionFromTarget = AI_DIR_TYPE_B
            elseif random_5 == 2 then
                directionFromTarget = AI_DIR_TYPE_L
            else
                directionFromTarget = AI_DIR_TYPE_R
            end
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ToTargetWarp, 10, warpTarget, directionFromTarget, distanceFromTarget, TARGET_ENE_0, 0, 0, warpPosMinDist)
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 20016, TARGET_ENE_0, 999, 0, 0, 0, 0)
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5027) then
        if ai:HasSpecialEffectId(TARGET_SELF, 16744) then
            if ai:GetStringIndexedNumber("Warp_HU") == 0 then
                goal:ClearSubGoal()
                ai:SetStringIndexedNumber("Warp_HU", 1)
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            elseif distanceEnemy < 2 then
                if random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                end
            elseif distanceEnemy < 6 then
                if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 30, 50, 20) then
                    if random <= 50 then
                        goal:ClearSubGoal()
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, 999, 0, 0, 0, 0)
                        return true
                    else
                        goal:ClearSubGoal()
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 999, 0, 0, 0, 0)
                        return true
                    end
                elseif random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                end
            elseif distanceEnemy < 10 then
                if random <= 30 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                elseif random <= 60 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                end
            elseif distanceEnemy < 20 then
                if random < 70 and ai:GetAttackPassedTime(3013) >= 30 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                end
            elseif distanceEnemy < 30 then
                if random < 70 and ai:GetAttackPassedTime(3013) >= 30 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                end
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            end
        elseif distanceEnemy < 2 then
            if random <= 50 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            end
        elseif distanceEnemy < 6 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 30, 50, 20) then
                if random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                end
            elseif random <= 50 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            end
        elseif distanceEnemy < 10 then
            if random <= 30 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            elseif random <= 60 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            end
        elseif distanceEnemy < 20 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        elseif distanceEnemy < 30 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 16710) then
        if distanceEnemy > 5 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 50, 20) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 3, 0, 0)
            return true
        elseif distanceEnemy < 30 and random > 60 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 16711) then
        if distanceEnemy > -1 and distanceEnemy < 1.5 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 50, 20) and ai:GetAttackPassedTime(3015) >= 20 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 3, 0, 0)
            return true
        elseif distanceEnemy > 1.5 and distanceEnemy < 13 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 180, 50, 20) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3008, TARGET_ENE_0, 3, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5033) and distanceEnemy > -1 and distanceEnemy < 4 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 50, 20) and ai:GetAttackPassedTime(3015) >= 20 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 3, 0, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 16712) and distanceEnemy > 5 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 50, 20) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3009, TARGET_ENE_0, 999, 0, 0, 0, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5026) then
        if distanceEnemy < 10 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 180, 50, 20) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        elseif distanceEnemy < 30 and random > 60 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5030) then
        if random <= 50 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3028, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3027, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5025) then
        if distanceEnemy < -1 then
            if ai:GetAttackPassedTime(3003) >= 70 + random_4 and hpRatioSelf <= 0.1 then
                if ai:GetSA(TARGET_SELF) ~= 0 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, 999, 0, 0, 0, 0)
                    return true
                else
                    goal:ClearSubGoal()
                    return true
                end
            end
        elseif distanceEnemy < 2 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 50, 50) and ai:GetAttackPassedTime(3000) >= 10 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3000, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        end
    end
    return false
end

RegisterTableGoal(GOAL_Astile462000_AfterAttackAct, "Astile462000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Astile462000_AfterAttackAct, true)

Goal.Activate = function (self, ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local angleToEnemy = ai:GetToTargetAngle(TARGET_ENE_0)
    ai:SetStringIndexedNumber("DistMin_AAA", -999)
    ai:SetStringIndexedNumber("DistMax_AAA", 7)
    ai:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    ai:SetStringIndexedNumber("Angle_AAA", 180)
    ai:SetStringIndexedNumber("DistMin_Inter_AAA", 1)
    ai:SetStringIndexedNumber("DistMax_Inter_AAA", 10)
    ai:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    ai:SetStringIndexedNumber("Ang_Inter_AAA", 180)
    if distanceEnemy >= 5 then
        ai:SetStringIndexedNumber("Odds_Guard_AAA", 80)
        ai:SetStringIndexedNumber("Odds_NoAct_AAA", 70)
        ai:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
    elseif distanceEnemy >= 2 then
        ai:SetStringIndexedNumber("Odds_Guard_AAA", 80)
        ai:SetStringIndexedNumber("Odds_NoAct_AAA", 50)
        ai:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
        ai:SetStringIndexedNumber("Odds_Back_AAA", 10)
        ai:SetStringIndexedNumber("Odds_Backstep_AAA", 10)
    else
        ai:SetStringIndexedNumber("Odds_Guard_AAA", 80)
        ai:SetStringIndexedNumber("Odds_NoAct_AAA", 50)
        ai:SetStringIndexedNumber("Odds_BackAndSide_AAA", 10)
        ai:SetStringIndexedNumber("Odds_Back_AAA", 10)
        ai:SetStringIndexedNumber("Odds_Backstep_AAA", 5)
        ai:SetStringIndexedNumber("Odds_Sidestep_AAA", 10)
        ai:SetStringIndexedNumber("Odds_BsAndSide_AAA", 15)
    end
    goal:AddSubGoal(GOAL_COMMON_AfterAttackAct, 10)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

