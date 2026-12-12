RegisterTableGoal(GOAL_Wyvern450000_Battle, "Wyvern450000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Wyvern450000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:HasSpecialEffectId(TARGET_SELF, 14570) == true then
        if ai:HasSpecialEffectId(TARGET_SELF, 14572) == true then
            probabilities[35] = 100
        elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 120) then
            if distanceEnemy >= 10 then
                probabilities[31] = 100
            else
                probabilities[18] = 100
            end
        else
            probabilities[36] = 100
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 10205) == true then
        if distanceEnemy > 50 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 0
                probabilities[9] = 30
                probabilities[10] = 50
                probabilities[13] = 0
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 20
                probabilities[31] = 0
                probabilities[32] = 0
            else
                probabilities[30] = 100
                probabilities[31] = 0
                probabilities[32] = 0
            end
        elseif distanceEnemy > 40 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 0
                probabilities[9] = 40
                probabilities[10] = 40
                probabilities[13] = 0
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 20
                probabilities[31] = 0
                probabilities[32] = 0
            else
                probabilities[30] = 100
                probabilities[31] = 0
                probabilities[32] = 0
            end
        elseif distanceEnemy > 30 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 0
                probabilities[9] = 40
                probabilities[10] = 40
                probabilities[13] = 0
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 20
                probabilities[31] = 0
                probabilities[32] = 0
            else
                probabilities[30] = 100
                probabilities[31] = 0
                probabilities[32] = 0
            end
        elseif distanceEnemy > 20 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 30
                probabilities[6] = 0
                probabilities[7] = 0
                probabilities[9] = 30
                probabilities[10] = 20
                probabilities[13] = 0
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 20
                probabilities[31] = 0
                probabilities[32] = 0
            else
                probabilities[30] = 100
                probabilities[31] = 0
                probabilities[32] = 0
            end
        elseif distanceEnemy > 10 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 20
                probabilities[6] = 0
                probabilities[7] = 0
                probabilities[9] = 20
                probabilities[10] = 20
                probabilities[13] = 20
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 20
                probabilities[31] = 0
                probabilities[32] = 0
            else
                probabilities[30] = 100
                probabilities[31] = 0
                probabilities[32] = 0
            end
        elseif distanceEnemy > 5 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
                probabilities[1] = 20
                probabilities[2] = 0
                probabilities[3] = 20
                probabilities[4] = 20
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 20
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 20
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_L, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 30
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 50
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 20
                probabilities[31] = 0
                probabilities[32] = 0
            elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_R, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 30
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 50
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 20
                probabilities[31] = 0
                probabilities[32] = 0
            else
                probabilities[1] = 0
                probabilities[2] = 70
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 0
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 0
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 30
                probabilities[31] = 0
                probabilities[32] = 0
            end
        elseif distanceEnemy > 0 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
                probabilities[1] = 10
                probabilities[2] = 0
                probabilities[3] = 10
                probabilities[4] = 10
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 10
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 20
                probabilities[14] = 0
                probabilities[15] = 20
                probabilities[16] = 20
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_L, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 20
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 30
                probabilities[14] = 0
                probabilities[15] = 30
                probabilities[16] = 0
                probabilities[18] = 20
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_R, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 20
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 30
                probabilities[14] = 0
                probabilities[15] = 30
                probabilities[16] = 0
                probabilities[18] = 20
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            else
                probabilities[1] = 0
                probabilities[2] = 30
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 0
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 0
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 20
                probabilities[19] = 30
                probabilities[20] = 20
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            end
        elseif distanceEnemy > -5 then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 10
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 10
                probabilities[14] = 30
                probabilities[15] = 10
                probabilities[16] = 40
                probabilities[18] = 0
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_L, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 10
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 10
                probabilities[14] = 30
                probabilities[15] = 10
                probabilities[16] = 30
                probabilities[18] = 10
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_R, 120, 180, 100) then
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 10
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 10
                probabilities[14] = 30
                probabilities[15] = 10
                probabilities[16] = 30
                probabilities[18] = 10
                probabilities[19] = 0
                probabilities[20] = 0
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            else
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 0
                probabilities[9] = 0
                probabilities[10] = 0
                probabilities[13] = 0
                probabilities[14] = 0
                probabilities[15] = 0
                probabilities[16] = 0
                probabilities[18] = 20
                probabilities[19] = 40
                probabilities[20] = 40
                probabilities[30] = 0
                probabilities[31] = 0
                probabilities[32] = 0
            end
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[6] = 20
            probabilities[7] = 10
            probabilities[9] = 0
            probabilities[10] = 0
            probabilities[13] = 10
            probabilities[14] = 20
            probabilities[15] = 20
            probabilities[16] = 20
            probabilities[18] = 0
            probabilities[19] = 0
            probabilities[20] = 0
            probabilities[30] = 0
            probabilities[31] = 0
            probabilities[32] = 0
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_L, 120, 180, 100) then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[6] = 30
            probabilities[7] = 10
            probabilities[9] = 0
            probabilities[10] = 0
            probabilities[13] = 10
            probabilities[14] = 30
            probabilities[15] = 10
            probabilities[16] = 0
            probabilities[18] = 10
            probabilities[19] = 0
            probabilities[20] = 0
            probabilities[30] = 0
            probabilities[31] = 0
            probabilities[32] = 0
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_R, 120, 180, 100) then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[6] = 30
            probabilities[7] = 10
            probabilities[9] = 0
            probabilities[10] = 0
            probabilities[13] = 10
            probabilities[14] = 30
            probabilities[15] = 10
            probabilities[16] = 0
            probabilities[18] = 10
            probabilities[19] = 0
            probabilities[20] = 0
            probabilities[30] = 0
            probabilities[31] = 0
            probabilities[32] = 0
        else
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[6] = 0
            probabilities[7] = 0
            probabilities[9] = 0
            probabilities[10] = 0
            probabilities[13] = 0
            probabilities[14] = 0
            probabilities[15] = 0
            probabilities[16] = 0
            probabilities[18] = 20
            probabilities[19] = 40
            probabilities[20] = 40
            probabilities[30] = 0
            probabilities[31] = 0
            probabilities[32] = 0
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 10205) == false then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 100) then
            probabilities[25] = 100
        else
            probabilities[19] = 40
            probabilities[20] = 40
            probabilities[31] = 20
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 10285) then
        probabilities[11] = 0
        probabilities[13] = 0
        probabilities[18] = 0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 10286) then
        probabilities[32] = 1000
    end
    local distToMesh = ai:GetExistMeshOnLineDist(TARGET_SELF, AI_DIR_TYPE_F, 50)
    local distToMesh_2 = ai:GetExistMeshOnLineDist(TARGET_SELF, AI_DIR_TYPE_F, 80)
    local distToMesh_3 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 44, 100, AI_SPA_DIR_TYPE_TargetF)
    probabilities[1] = SetCoolTime(ai, goal, 3002, 15, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3016, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3005, 10, probabilities[3], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3006, 10, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3007, 10, probabilities[4], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3008, 10, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3009, 15, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3010, 10, probabilities[6], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3011, 10, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3012, 20, probabilities[7], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3016, 30, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3001, 30, probabilities[10], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3016, 30, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3030, 15, probabilities[14], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3031, 15, probabilities[14], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3032, 30, probabilities[15], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3033, 15, probabilities[16], 1)
    probabilities[18] = SetCoolTime(ai, goal, 3034, 40, probabilities[18], 1)
    probabilities[19] = SetCoolTime(ai, goal, 3017, 15, probabilities[19], 1)
    probabilities[20] = SetCoolTime(ai, goal, 3018, 15, probabilities[20], 1)
    acts[1] = REGIST_FUNC(ai, goal, Wyvern450000_Act01)
    acts[2] = REGIST_FUNC(ai, goal, Wyvern450000_Act02)
    acts[3] = REGIST_FUNC(ai, goal, Wyvern450000_Act03)
    acts[4] = REGIST_FUNC(ai, goal, Wyvern450000_Act04)
    acts[5] = REGIST_FUNC(ai, goal, Wyvern450000_Act05)
    acts[6] = REGIST_FUNC(ai, goal, Wyvern450000_Act06)
    acts[7] = REGIST_FUNC(ai, goal, Wyvern450000_Act07)
    acts[8] = REGIST_FUNC(ai, goal, Wyvern450000_Act08)
    acts[9] = REGIST_FUNC(ai, goal, Wyvern450000_Act09)
    acts[10] = REGIST_FUNC(ai, goal, Wyvern450000_Act10)
    acts[11] = REGIST_FUNC(ai, goal, Wyvern450000_Act11)
    acts[12] = REGIST_FUNC(ai, goal, Wyvern450000_Act12)
    acts[13] = REGIST_FUNC(ai, goal, Wyvern450000_Act13)
    acts[14] = REGIST_FUNC(ai, goal, Wyvern450000_Act14)
    acts[15] = REGIST_FUNC(ai, goal, Wyvern450000_Act15)
    acts[16] = REGIST_FUNC(ai, goal, Wyvern450000_Act16)
    acts[17] = REGIST_FUNC(ai, goal, Wyvern450000_Act17)
    acts[18] = REGIST_FUNC(ai, goal, Wyvern450000_Act18)
    acts[19] = REGIST_FUNC(ai, goal, Wyvern450000_Act19)
    acts[20] = REGIST_FUNC(ai, goal, Wyvern450000_Act20)
    acts[25] = REGIST_FUNC(ai, goal, Wyvern450000_Act25)
    acts[30] = REGIST_FUNC(ai, goal, Wyvern450000_Act30)
    acts[31] = REGIST_FUNC(ai, goal, Wyvern450000_Act31)
    acts[32] = REGIST_FUNC(ai, goal, Wyvern450000_Act32)
    acts[35] = REGIST_FUNC(ai, goal, Wyvern450000_Act35)
    acts[36] = REGIST_FUNC(ai, goal, Wyvern450000_Act36)
    local actAfter = REGIST_FUNC(ai, goal, Wyvern450000_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

function Wyvern450000_Act01(ai, goal, paramTbl)
    local stopDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = stopDist + 0
    local forceRunMinDist = stopDist + 10
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    local animationId = 3002
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act02(ai, goal, paramTbl)
    local f4_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = f4_local0 + 0
    local f4_local2 = f4_local0 + 10
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3004
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act03(ai, goal, paramTbl)
    local stopDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = stopDist + 0
    local forceRunMinDist = stopDist + 10
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3005
    local animationId_2 = 3006
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    local angleToEnemy = ai:GetRelativeAngleFromTarget(TARGET_ENE_0)
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId_2, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act04(ai, goal, paramTbl)
    local stopDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = stopDist + 0
    local forceRunMinDist = stopDist + 0
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3007
    local animationId_2 = 3008
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    local angleToEnemy = ai:GetRelativeAngleFromTarget(TARGET_ENE_0)
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId_2, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act05(ai, goal, paramTbl)
    local stopDist = 40 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = stopDist + 0
    local forceRunMinDist = stopDist + 10
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3009
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act06(ai, goal, paramTbl)
    local f8_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = f8_local0 + 0
    local f8_local2 = f8_local0 + 10
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 3
    local f8_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3010
    local animationId_2 = 3011
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    local angleToEnemy = ai:GetRelativeAngleFromTarget(TARGET_ENE_0)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId_2, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act07(ai, goal, paramTbl)
    local f9_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = f9_local0 + 0
    local f9_local2 = f9_local0 + 10
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 3
    local f9_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3012
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act08(ai, goal, paramTbl)
    local animationId = 3004
    local animationId_2 = 3001
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, successDist, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act09(ai, goal, paramTbl)
    local stopDist = 45 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = stopDist + 0
    local forceRunMinDist = stopDist + 10
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3000
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act10(ai, goal, paramTbl)
    local stopDist = 50 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = stopDist + 0
    local forceRunMinDist = stopDist + 10
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3001
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act11(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, DIST_None, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act12(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3014, TARGET_ENE_0, DIST_None, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act13(ai, goal, paramTbl)
    local f15_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f15_local1 = f15_local0 + 0
    local f15_local2 = f15_local0 + 10
    local f15_local3 = 0
    local f15_local4 = 0
    local f15_local5 = 3
    local f15_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3016
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act14(ai, goal, paramTbl)
    local f16_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f16_local1 = f16_local0 + 0
    local f16_local2 = f16_local0 + 10
    local f16_local3 = 0
    local f16_local4 = 0
    local f16_local5 = 3
    local f16_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3030
    local animationId_2 = 3031
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId_2, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act15(ai, goal, paramTbl)
    local f17_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f17_local1 = f17_local0 + 0
    local f17_local2 = f17_local0 + 10
    local f17_local3 = 0
    local f17_local4 = 0
    local f17_local5 = 3
    local f17_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3032
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act16(ai, goal, paramTbl)
    local f18_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f18_local1 = f18_local0 + 0
    local f18_local2 = f18_local0 + 10
    local f18_local3 = 0
    local f18_local4 = 0
    local f18_local5 = 3
    local f18_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3033
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act17(ai, goal, paramTbl)
    local goalLife = 5
    local animationId = 3035
    local target = TARGET_ENE_0
    local successDist = 10
    local f19_local4 = 0
    local f19_local5 = 0
    local f19_local6 = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goalLife, animationId, target, successDist, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act18(ai, goal, paramTbl)
    local f20_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f20_local1 = f20_local0 + 0
    local f20_local2 = f20_local0 + 10
    local f20_local3 = 0
    local f20_local4 = 0
    local f20_local5 = 3
    local f20_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    local animationId = 3034
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act19(ai, goal, paramTbl)
    local f21_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f21_local1 = f21_local0 + 0
    local f21_local2 = f21_local0 + 10
    local f21_local3 = 0
    local f21_local4 = 0
    local f21_local5 = 3
    local f21_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3017
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act20(ai, goal, paramTbl)
    local f22_local0 = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local f22_local1 = f22_local0 + 0
    local f22_local2 = f22_local0 + 10
    local f22_local3 = 0
    local f22_local4 = 0
    local f22_local5 = 3
    local f22_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3018
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act25(ai, goal, paramTbl)
    local stopDist = 99 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = stopDist + 0
    local forceRunMinDist = stopDist + 10
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3022
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act30(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 2.5, TARGET_ENE_0, 10, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act31(ai, goal, paramTbl)
    local goalLife = 1
    local turnTarget = TARGET_ENE_0
    local stopAngleWidth = 45
    local onGuardResult = GUARD_GOAL_DESIRE_RET_Continue
    local guardSuccessOnEnd = true
    local f25_local5 = 0
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if random <= f25_local5 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, turnTarget, stopAngleWidth, guardStateId, onGuardResult, guardSuccessOnEnd)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act32(ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Int(1, 3)
    local moveTarget = TARGET_ENE_0
    local stopDist = 10
    local turnTarget = TARGET_ENE_0
    local walk = true
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f26_local6 = 0
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if random <= f26_local6 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, moveTarget, stopDist, turnTarget, walk, guardStateId)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act35(ai, goal, paramTbl)
    local goalLife = 20
    local animationId = 20027
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, goalLife, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_Act36(ai, goal, paramTbl)
    local goalLife = 20
    local animationId = 3037
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, goalLife, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Wyvern450000_ActAfter_AdjustSpace(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_Wyvern450000_AfterAttackAct, 10)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f32_local1 = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local f32_local2 = 0
    local f32_local3 = 0
    local random = ai:GetRandam_Int(1, 100)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    if ai:HasSpecialEffectId(TARGET_SELF, 5110) == true or ai:HasSpecialEffectAttribute(TARGET_SELF, SP_EFFECT_TYPE_SLEEP) == true then
        return false
    end
    if ai:IsInterupt(INTERUPT_ForgetTarget) and ai:GetAttackPassedTime(3023) >= 12 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, DIST_None, 0, 90)
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5025) and distanceEnemy < 0 then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            return true
        elseif random <= 90 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 15, 3030, TARGET_ENE_0, 999, 0, 0)
            return true
        else
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5027) and distanceEnemy < 0 then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            if random <= 90 then
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 15, 3031, TARGET_ENE_0, 999, 0, 0)
                return true
            else
                return true
            end
        else
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5026) then
        goal:ClearSubGoal()
        local distanceEnemy_2 = ai:GetDist(TARGET_ENE_0)
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 120) and distanceEnemy_2 >= 20 then
            local goalLife = 5
            local animationId = 3001
            local target = TARGET_ENE_0
            local f32_local10 = TARGET_SELF
            local f32_local11 = 10
            local f32_local12 = 0
            local f32_local13 = 0
            local f32_local14 = 0
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, goalLife, animationId, target, successDist2)
        end
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:GetSpecialEffectActivateInterruptId(5029) then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 160, 180, 5) then
            return true
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 160, 180, 17.5) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3003, TARGET_ENE_0, 999, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:HasSpecialEffectId(TARGET_SELF, 5033) then
        goal:ClearSubGoal()
        ai:Replaning()
        return true
    end
    return false
end

RegisterTableGoal(GOAL_Wyvern450000_AfterAttackAct, "Wyvern450000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Wyvern450000_AfterAttackAct, true)

Goal.Activate = function (self, ai, goal)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

