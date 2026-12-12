RegisterTableGoal(GOAL_ishijunTest10000_Battle, "ishijunTest10000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_ishijunTest10000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    ai:SetStringIndexedNumber("Dist_SideStep", 5)
    ai:SetStringIndexedNumber("Dist_BackStep", 5)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    ai:SetNumber(1, 0)
    ai:SetTimer(1, 0)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_ENE_0, 150)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    probabilities[1] = 0
    probabilities[2] = 0
    probabilities[3] = 0
    probabilities[4] = 0
    probabilities[5] = 0
    probabilities[6] = 100
    probabilities[7] = 0
    probabilities[8] = 0
    probabilities[9] = 0
    probabilities[10] = 0
    probabilities[11] = 0
    probabilities[12] = 0
    probabilities[13] = 0
    probabilities[14] = 0
    probabilities[15] = 0
    probabilities[16] = 0
    probabilities[17] = 0
    probabilities[18] = 0
    probabilities[20] = 0
    probabilities[21] = 0
    probabilities[22] = 0
    probabilities[23] = 0
    probabilities[25] = 0
    probabilities[26] = 0
    probabilities[30] = 0
    probabilities[31] = 0
    probabilities[32] = 0
    probabilities[33] = 0
    probabilities[34] = 0
    probabilities[35] = 0
    probabilities[36] = 0
    probabilities[37] = 0
    probabilities[38] = 0
    probabilities[39] = 0
    probabilities[40] = 0
    acts[1] = REGIST_FUNC(ai, goal, ishijunTest10000_Act01)
    acts[2] = REGIST_FUNC(ai, goal, ishijunTest10000_Act02)
    acts[3] = REGIST_FUNC(ai, goal, ishijunTest10000_Act03)
    acts[4] = REGIST_FUNC(ai, goal, ishijunTest10000_Act04)
    acts[5] = REGIST_FUNC(ai, goal, ishijunTest10000_Act05)
    acts[6] = REGIST_FUNC(ai, goal, ishijunTest10000_Act06)
    acts[7] = REGIST_FUNC(ai, goal, ishijunTest10000_Act07)
    acts[8] = REGIST_FUNC(ai, goal, ishijunTest10000_Act08)
    acts[9] = REGIST_FUNC(ai, goal, ishijunTest10000_Act09)
    acts[10] = REGIST_FUNC(ai, goal, ishijunTest10000_Act10)
    acts[11] = REGIST_FUNC(ai, goal, ishijunTest10000_Act11)
    acts[12] = REGIST_FUNC(ai, goal, ishijunTest10000_Act12)
    acts[13] = REGIST_FUNC(ai, goal, ishijunTest10000_Act13)
    acts[14] = REGIST_FUNC(ai, goal, ishijunTest10000_Act14)
    acts[15] = REGIST_FUNC(ai, goal, ishijunTest10000_Act15)
    acts[16] = REGIST_FUNC(ai, goal, ishijunTest10000_Act16)
    acts[17] = REGIST_FUNC(ai, goal, ishijunTest10000_Act17)
    acts[18] = REGIST_FUNC(ai, goal, ishijunTest10000_Act18)
    acts[20] = REGIST_FUNC(ai, goal, ishijunTest10000_Act20)
    acts[21] = REGIST_FUNC(ai, goal, ishijunTest10000_Act21)
    acts[22] = REGIST_FUNC(ai, goal, ishijunTest10000_Act22)
    acts[23] = REGIST_FUNC(ai, goal, ishijunTest10000_Act23)
    acts[25] = REGIST_FUNC(ai, goal, ishijunTest10000_Act25)
    acts[26] = REGIST_FUNC(ai, goal, ishijunTest10000_Act26)
    acts[30] = REGIST_FUNC(ai, goal, ishijunTest10000_Act30)
    acts[31] = REGIST_FUNC(ai, goal, ishijunTest10000_Act31)
    acts[32] = REGIST_FUNC(ai, goal, ishijunTest10000_Act32)
    acts[33] = REGIST_FUNC(ai, goal, ishijunTest10000_Act33)
    acts[34] = REGIST_FUNC(ai, goal, ishijunTest10000_Act34)
    acts[35] = REGIST_FUNC(ai, goal, ishijunTest10000_Act35)
    acts[36] = REGIST_FUNC(ai, goal, ishijunTest10000_Act36)
    acts[37] = REGIST_FUNC(ai, goal, ishijunTest10000_Act37)
    acts[38] = REGIST_FUNC(ai, goal, ishijunTest10000_Act38)
    acts[39] = REGIST_FUNC(ai, goal, ishijunTest10000_Act39)
    acts[40] = REGIST_FUNC(ai, goal, ishijunTest10000_Act40)
    local actAfter = REGIST_FUNC(ai, goal, ishijunTest10000_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter)
end

function ishijunTest10000_Act01(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act02(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act03(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 10, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act04(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, 0, ai:GetRandam_Int(30, 45), true, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act05(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, 1, ai:GetRandam_Int(30, 45), true, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act06(ai, goal, paramTbl)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 150)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act07(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 10, TARGET_ENE_0, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act08(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, 0, ai:GetRandam_Int(30, 45), false, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act09(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, 1, ai:GetRandam_Int(30, 45), false, true, -1)
end

function ishijunTest10000_Act10(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act11(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act12(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3002, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act13(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act14(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act15(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, false, -1)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act16(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act17(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act18(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, DIST_None, 0)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act20(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act21(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act22(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act23(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act25(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_NONE, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act26(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 10, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_Wait, 5, TARGET_NONE, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act30(ai, goal, paramTbl)
    if ai:IsBothHandMode(TARGET_ENE_0) == true then
        walk = true
    else
        walk = false
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, walk, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act31(ai, goal, paramTbl)
    if ai:IsBothHandMode(TARGET_ENE_0) == true then
        walk = true
    else
        walk = false
    end
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 10, TARGET_ENE_0, walk, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act32(ai, goal, paramTbl)
    if ai:IsBothHandMode(TARGET_ENE_0) == true then
        walk = true
    else
        walk = false
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, 0, ai:GetRandam_Int(30, 45), walk, true, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act33(ai, goal, paramTbl)
    if ai:IsBothHandMode(TARGET_ENE_0) == true then
        walk = true
    else
        walk = false
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, 1, ai:GetRandam_Int(30, 45), walk, true, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act34(ai, goal, paramTbl)
    if ai:IsBothHandMode(TARGET_ENE_0) == true then
        goal:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_ENE_0, true, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act35(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_ENE_0, true, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act36(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    goal:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_SELF, true, 0):TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act37(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    goal:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_SELF, true, 0):TimingSetNumber(1, 2, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act38(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    goal:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_SELF, true, 0):TimingSetNumber(1, 3, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act39(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    goal:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_SELF, true, 0):TimingSetNumber(1, 4, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act40(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 3, TARGET_SELF, true, -1)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3015, TARGET_ENE_0, DIST_None, 0, 0):TimingSetTimer(1, 24, AI_TIMING_SET__UPDATE_SUCCESS)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, DIST_None, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 4, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_ActAfter_AdjustSpace(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_ishijunTest10000_AfterAttackAct, 10)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsInterupt(INTERUPT_FindAttack) and ai:GetNumber(1) == 1 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_Shoot) and ai:GetNumber(1) == 2 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_OnCreateDamage) and ai:GetNumber(1) == 3 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2, TARGET_ENE_0, 20, TARGET_ENE_0, true, -1)
        return true
    end
    if ai:IsInterupt(INTERUPT_UseItem) and ai:GetNumber(1) == 4 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:GetSpecialEffectActivateInterruptId(150) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 10, TARGET_SELF, false, -1)
        return true
    end
    return false
end

RegisterTableGoal(GOAL_ishijunTest10000_AfterAttackAct, "ishijunTest10000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_ishijunTest10000_AfterAttackAct, true)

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

