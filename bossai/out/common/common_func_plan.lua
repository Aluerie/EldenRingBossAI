function RideRequest(ai, f1_arg1, f1_arg2)
    if ai:IsRiding(TARGET_SELF) == true then
        return false
    end
    if ai:GetTimer(13) > 0 then
        return false
    end
    local f1_local0 = ai:IsSearchTarget(TARGET_ENE_0)
    if f1_arg2 > 0 and f1_local0 == true and ai:GetDist(TARGET_ENE_0) <= f1_arg2 then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_HORSE_RIDE) == true then
        if ai:IsBattleState() == false and ai:IsSearchHighState() == false and ai:IsSearchLowState() == false and ai:IsCautionState() == false and ai:IsMemoryState() == false then
            return false
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_FACILITY_RIDE) == true then
        if ai:IsBattleState() == true or ai:IsSearchHighState() == true or ai:IsSearchLowState() == true or ai:IsCautionState() == true or ai:IsMemoryState() == true then
            return false
        end
    else
        return false
    end
    if ai:ReserveRide(f1_arg1) == true then
        return true
    end
    return false
end

function FearOfFire(ai, goal, f2_arg2)
    if ai:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_BEAST_REPELLENT) and ai:HasSpecialEffectAttribute(TARGET_SELF, SP_EFFECT_TYPE_ENABLE_BEAST_REPELLENT) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BEAST_REPELLENT_UNDAMAGED) and ai:GetStringIndexedNumber("DisableFearOfFire") == 0 then
        if f2_arg2 == nil then
            f2_arg2 = PLAN_SIDEWAYTYPE__NONE
        end
        if f2_arg2 == PLAN_SIDEWAYTYPE__NONE then
            goal:AddSubGoal(GOAL_COMMON_SideWay_For_Fear_Of_Fire, -1, 10, -1, false)
        elseif f2_arg2 == PLAN_SIDEWAYTYPE__DEFAULT then
            goal:AddSubGoal(GOAL_COMMON_SideWay_For_Fear_Of_Fire, -1, 7, -1, true)
        elseif f2_arg2 == PLAN_SIDEWAYTYPE__GUARD then
            goal:AddSubGoal(GOAL_COMMON_SideWay_For_Fear_Of_Fire, -1, 7, 9910, true)
        elseif f2_arg2 == PLAN_SIDEWAYTYPE__PARRY then
            goal:AddSubGoal(GOAL_COMMON_SideWay_For_Fear_Of_Fire, -1, 7, 9920, true)
        end
        return true
    end
    return false
end

function CommonNPC_ChangeWepL1(f3_arg0, goal)
    local f3_local0 = f3_arg0:GetEquipWeaponIndex(ARM_L)
    if WEP_Primary ~= f3_local0 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_L1, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepR1(f4_arg0, goal)
    local f4_local0 = f4_arg0:GetEquipWeaponIndex(ARM_R)
    if WEP_Primary ~= f4_local0 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_R1, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepL2(f5_arg0, goal)
    local f5_local0 = f5_arg0:GetEquipWeaponIndex(ARM_L)
    if WEP_Secondary ~= f5_local0 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_L2, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepR2(f6_arg0, goal)
    local f6_local0 = f6_arg0:GetEquipWeaponIndex(ARM_R)
    if WEP_Secondary ~= f6_local0 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_R2, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_SwitchBothHandMode(f7_arg0, goal)
    if not f7_arg0:IsBothHandMode(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeStyleR, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_SwitchOneHandMode(f8_arg0, goal)
    if f8_arg0:IsBothHandMode(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeStyleR, TARGET_NONE, DIST_None)
    end
end

function NPC_Approach_Act_Flex(ai, goal, stopDist, f9_arg3, f9_arg4, f9_arg5, f9_arg6, f9_arg7, f9_arg8)
    if f9_arg7 == nil then
        f9_arg7 = 3
    end
    if f9_arg8 == nil then
        f9_arg8 = 8
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local walk = true
    if f9_arg4 <= distanceEnemy then
        walk = false
    elseif f9_arg3 <= distanceEnemy and random <= f9_arg5 then
        walk = false
    end
    local guardStateId = -1
    local random_2 = ai:GetRandam_Int(1, 100)
    if random_2 <= f9_arg6 then
        guardStateId = 4
    end
    if walk == true then
        life = f9_arg7
    else
        life = f9_arg8
    end
    local f9_local5 = 0
    if stopDist <= distanceEnemy then
        if walk == true then
            stopDist = stopDist + ai:GetStringIndexedNumber("AddDistWalk") + f9_local5
        else
            stopDist = stopDist + ai:GetStringIndexedNumber("AddDistRun") + f9_local5
        end
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, life, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
    end
end

function NPC_KATATE_Switch(f10_arg0, goal)
    if f10_arg0:IsBothHandMode(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_NonspinningComboAttack, 10, NPC_ATK_ChangeStyleR, TARGET_ENE_0, DIST_None, 0)
    end
end

function NPC_RYOUTE_Switch(f11_arg0, goal)
    if not f11_arg0:IsBothHandMode(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_NonspinningComboAttack, 10, NPC_ATK_ChangeStyleR, TARGET_ENE_0, DIST_None, 0)
    end
end

function Damaged_StepCount_NPCPlayer(ai, goal, f12_arg2, f12_arg3, f12_arg4, animationId, f12_arg6, f12_arg7, f12_arg8)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy < f12_arg2 and random <= f12_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f12_arg6 then
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepB, TARGET_ENE_0, DIST_None, 0)
        elseif random_2 <= f12_arg6 + f12_arg7 then
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepL, TARGET_ENE_0, DIST_None, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepR, TARGET_ENE_0, DIST_None, 0)
        end
        if random_3 <= f12_arg4 then
            goal:AddSubGoal(GOAL_COMMON_ComboAttack, 10, animationId, TARGET_ENE_0, DIST_Middle, 0)
        end
        return true
    end
end

function FindAttack_Step_NPCPlayer(ai, goal, f13_arg2, f13_arg3, f13_arg4, f13_arg5, f13_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f13_arg2 and random <= f13_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f13_arg4 then
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepB, TARGET_ENE_0, DIST_None, 0)
        elseif random_2 <= f13_arg4 + f13_arg5 then
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepL, TARGET_ENE_0, DIST_None, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepR, TARGET_ENE_0, DIST_None, 0)
        end
        return true
    end
end

function FindAttack_Act(ai, f14_arg1, f14_arg2, f14_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f14_arg2 and random <= f14_arg3 then
        f14_arg1:ClearSubGoal()
        return true
    end
    return false
end

function FindAttack_Step(ai, goal, f15_arg2, f15_arg3, f15_arg4, f15_arg5, f15_arg6, f15_arg7)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f15_local3 = GET_PARAM_IF_NIL_DEF(f15_arg4, 50)
    local f15_local4 = GET_PARAM_IF_NIL_DEF(f15_arg5, 25)
    local f15_local5 = GET_PARAM_IF_NIL_DEF(f15_arg6, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f15_arg7, 3)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f15_arg2 and random <= f15_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f15_local3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
        elseif random_2 <= f15_local3 + f15_local4 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
        end
        return true
    end
end

function FindAttack_Guard(ai, goal, f16_arg2, f16_arg3, f16_arg4, f16_arg5, f16_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f16_local3 = GET_PARAM_IF_NIL_DEF(f16_arg4, 40)
    local goalLife = GET_PARAM_IF_NIL_DEF(f16_arg5, 4)
    local stopDist = GET_PARAM_IF_NIL_DEF(f16_arg6, 3)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f16_arg2 and random <= f16_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f16_local3 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
        else
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, 9910)
        end
        return true
    end
end

function FindAttack_Step_or_Guard(ai, goal, f17_arg2, f17_arg3, f17_arg4, f17_arg5, f17_arg6, f17_arg7, f17_arg8, f17_arg9, f17_arg10, f17_arg11)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local f17_local4 = GET_PARAM_IF_NIL_DEF(f17_arg5, 50)
    local f17_local5 = GET_PARAM_IF_NIL_DEF(f17_arg6, 25)
    local f17_local6 = GET_PARAM_IF_NIL_DEF(f17_arg7, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f17_arg8, 3)
    local f17_local8 = GET_PARAM_IF_NIL_DEF(f17_arg9, 40)
    local goalLife = GET_PARAM_IF_NIL_DEF(f17_arg10, 4)
    local stopDist = GET_PARAM_IF_NIL_DEF(f17_arg11, 3)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f17_arg2 and random <= f17_arg3 then
        if random_2 <= f17_arg4 then
            goal:ClearSubGoal()
            if random_3 <= f17_local4 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
            elseif random_3 <= f17_local4 + f17_local5 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
            end
            return true
        else
            goal:ClearSubGoal()
            if random_3 <= f17_local8 then
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
            else
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
                goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, 9910)
            end
            return true
        end
    end
end

function Damaged_Act(ai, f18_arg1, f18_arg2, f18_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy < f18_arg2 and random <= f18_arg3 then
        f18_arg1:ClearSubGoal()
        return true
    end
    return false
end

function Damaged_Guard(ai, goal, f19_arg2, f19_arg3, f19_arg4, f19_arg5, f19_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f19_local3 = GET_PARAM_IF_NIL_DEF(f19_arg4, 40)
    local goalLife = GET_PARAM_IF_NIL_DEF(f19_arg5, 4)
    local stopDist = GET_PARAM_IF_NIL_DEF(f19_arg6, 3)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy <= f19_arg2 and random <= f19_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f19_local3 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
        else
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, 9910)
        end
        return true
    end
end

function Damaged_Step(ai, goal, f20_arg2, f20_arg3, f20_arg4, f20_arg5, f20_arg6, f20_arg7)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f20_local3 = GET_PARAM_IF_NIL_DEF(f20_arg4, 50)
    local f20_local4 = GET_PARAM_IF_NIL_DEF(f20_arg5, 25)
    local f20_local5 = GET_PARAM_IF_NIL_DEF(f20_arg6, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f20_arg7, 3)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy <= f20_arg2 and random <= f20_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f20_local3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
        elseif random_2 <= f20_local3 + f20_local4 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
        end
        return true
    end
end

function Damaged_Step_or_Guard(ai, goal, f21_arg2, f21_arg3, f21_arg4, f21_arg5, f21_arg6, f21_arg7, f21_arg8, f21_arg9, f21_arg10, f21_arg11)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local f21_local4 = GET_PARAM_IF_NIL_DEF(f21_arg5, 50)
    local f21_local5 = GET_PARAM_IF_NIL_DEF(f21_arg6, 25)
    local f21_local6 = GET_PARAM_IF_NIL_DEF(f21_arg7, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f21_arg8, 3)
    local f21_local8 = GET_PARAM_IF_NIL_DEF(f21_arg9, 40)
    local goalLife = GET_PARAM_IF_NIL_DEF(f21_arg10, 4)
    local stopDist = GET_PARAM_IF_NIL_DEF(f21_arg11, 3)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy <= f21_arg2 and random <= f21_arg3 then
        if random_2 <= f21_arg4 then
            goal:ClearSubGoal()
            if random_3 <= f21_local4 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
            elseif random_3 <= f21_local4 + f21_local5 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
            end
            return true
        else
            goal:ClearSubGoal()
            if random_3 <= f21_local8 then
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
            else
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
                goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, 9910)
            end
            return true
        end
    end
end

function GuardBreak_Act(ai, f22_arg1, f22_arg2, f22_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_GuardBreak) and distanceEnemy <= f22_arg2 and random <= f22_arg3 then
        f22_arg1:ClearSubGoal()
        return true
    end
    return false
end

function GuardBreak_Attack(ai, goal, f23_arg2, f23_arg3, animationId)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_GuardBreak) and distanceEnemy <= f23_arg2 and random <= f23_arg3 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_Middle, 0)
        return true
    end
    return false
end

function MissSwing_Int(ai, f24_arg1, f24_arg2, f24_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_MissSwing) and distanceEnemy <= f24_arg2 and random <= f24_arg3 then
        f24_arg1:ClearSubGoal()
        return true
    end
    return false
end

function MissSwing_Attack(ai, goal, f25_arg2, f25_arg3, animationId)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_MissSwing) and distanceEnemy <= f25_arg2 and random <= f25_arg3 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_Middle, 0)
        return true
    end
    return false
end

function UseItem_Act(ai, f26_arg1, f26_arg2, f26_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_UseItem) and distanceEnemy <= f26_arg2 and random <= f26_arg3 then
        f26_arg1:ClearSubGoal()
        return true
    end
    return false
end

function Shoot_1kind(ai, f27_arg1, f27_arg2, f27_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local f27_local2 = GET_PARAM_IF_NIL_DEF(bkStepPer, 50)
    local f27_local3 = GET_PARAM_IF_NIL_DEF(leftStepPer, 25)
    local f27_local4 = GET_PARAM_IF_NIL_DEF(rightStepPer, 25)
    local f27_local5 = GET_PARAM_IF_NIL_DEF(safetyDist, 3)
    if ai:IsInterupt(INTERUPT_Shoot) and distanceEnemy <= f27_arg2 and random <= f27_arg3 then
        f27_arg1:ClearSubGoal()
        return true
    end
    return false
end

function Shoot_2dist(ai, f28_arg1, f28_arg2, f28_arg3, f28_arg4, f28_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Shoot) then
        if distanceEnemy <= f28_arg2 then
            if random <= f28_arg4 then
                f28_arg1:ClearSubGoal()
                return 1
            end
        elseif distanceEnemy <= f28_arg3 then
            if random <= f28_arg5 then
                f28_arg1:ClearSubGoal()
                return 2
            end
        else
            return 0
        end
    end
    return 0
end

function MissSwingSelf_Step(ai, goal, f29_arg2, f29_arg3, f29_arg4, f29_arg5, f29_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f29_local3 = GET_PARAM_IF_NIL_DEF(f29_arg3, 50)
    local f29_local4 = GET_PARAM_IF_NIL_DEF(f29_arg4, 25)
    local f29_local5 = GET_PARAM_IF_NIL_DEF(f29_arg5, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f29_arg6, 3)
    if ai:IsInterupt(INTERUPT_MissSwingSelf) and random <= f29_arg2 then
        goal:ClearSubGoal()
        if random_2 <= f29_local3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
        elseif random_2 <= f29_local3 + f29_local4 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
        end
        return true
    end
end

function RebByOpGuard_Step(ai, goal, f30_arg2, f30_arg3, f30_arg4, f30_arg5, f30_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f30_local3 = GET_PARAM_IF_NIL_DEF(f30_arg3, 50)
    local f30_local4 = GET_PARAM_IF_NIL_DEF(f30_arg4, 25)
    local f30_local5 = GET_PARAM_IF_NIL_DEF(f30_arg5, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f30_arg6, 3)
    if ai:IsInterupt(INTERUPT_ReboundByOpponentGuard) and random <= f30_arg2 then
        goal:ClearSubGoal()
        if random_2 <= f30_local3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
        elseif random_2 <= f30_local3 + f30_local4 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
        end
        return true
    end
end

function SuccessGuard_Act(ai, f31_arg1, f31_arg2, f31_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_SuccessGuard) and distanceEnemy <= f31_arg2 and random <= f31_arg3 then
        f31_arg1:ClearSubGoal()
        return true
    end
    return false
end

function SuccessGuard_Attack(ai, goal, f32_arg2, f32_arg3, animationId)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_SuccessGuard) and distanceEnemy <= f32_arg2 and random <= f32_arg3 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_Middle, 0)
        return true
    end
    return false
end

function FarDamaged_Act(ai, f33_arg1, f33_arg2, f33_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Damaged) and f33_arg2 <= distanceEnemy and random <= f33_arg3 then
        f33_arg1:ClearSubGoal()
        return true
    end
    return false
end

function MissSwing_Act(ai, f34_arg1, f34_arg2, f34_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_MissSwing) and distanceEnemy <= f34_arg2 and random <= f34_arg3 then
        f34_arg1:ClearSubGoal()
        return true
    end
    return false
end

function FindGuardBreak_Act(ai, f35_arg1, f35_arg2, f35_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_GuardBreak) and distanceEnemy <= f35_arg2 and random <= f35_arg3 then
        f35_arg1:ClearSubGoal()
        return true
    end
    return false
end

function FindGuardFinish_Act(ai, f36_arg1, f36_arg2, f36_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_GuardFinish) and distanceEnemy <= f36_arg2 and random <= f36_arg3 then
        f36_arg1:ClearSubGoal()
        return true
    end
    return false
end

function FindShoot_Act(ai, f37_arg1, f37_arg2, f37_arg3, f37_arg4, f37_arg5, f37_arg6, f37_arg7)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Shoot) then
        if distanceEnemy <= f37_arg5 and random <= f37_arg2 then
            f37_arg1:ClearSubGoal()
            return 1
        elseif distanceEnemy <= f37_arg6 and random <= f37_arg3 then
            f37_arg1:ClearSubGoal()
            return 2
        elseif distanceEnemy <= f37_arg7 and random <= f37_arg4 then
            f37_arg1:ClearSubGoal()
            return 3
        else
            f37_arg1:ClearSubGoal()
            return 0
        end
    end
    return 0
end

function BusyApproach_Act(ai, goal, stopDist, f38_arg3, f38_arg4)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f38_arg4 then
        guardStateId = 9910
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if f38_arg3 <= distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, false, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, stopDist, TARGET_SELF, true, guardStateId)
    end
end

function Approach_and_Attack_Act(ai, goal, stopDist, f39_arg3, f39_arg4, animationId, successDist, f39_arg7, f39_arg8)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f39_arg3 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f39_arg4 then
        guardStateId = 9910
    end
    local turnTime = GET_PARAM_IF_NIL_DEF(f39_arg7, 1.5)
    local turnFaceAngle = GET_PARAM_IF_NIL_DEF(f39_arg8, 20)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle)
end

function KeepDist_and_Attack_Act(ai, goal, minDist, maxDist, f40_arg4, f40_arg5, animationId, successDistance)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f40_arg4 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f40_arg5 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_KeepDist, 10, TARGET_ENE_0, minDist, maxDist, TARGET_ENE_0, walk, guardStateId)
    goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, successDistance, 0)
end

function Approach_and_GuardBreak_Act(ai, goal, stopDist, f41_arg3, f41_arg4, animationId, successDist, animationId_2, successDist_2)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f41_arg3 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f41_arg4 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
    goal:AddSubGoal(GOAL_COMMON_GuardBreakAttack, 10, animationId, TARGET_ENE_0, successDist, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, successDist_2, 0)
end

function GetWellSpace_Act(ai, goal, f42_arg2, f42_arg3, f42_arg4, f42_arg5, f42_arg6, f42_arg7)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f42_arg2 then
        guardStateId = 9910
    end
    local random_2 = ai:GetRandam_Int(1, 100)
    local right = ai:GetRandam_Int(0, 1)
    local f42_local4 = ai:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L + right, TARGET_ENE_0, 2)
    if random_2 <= f42_arg3 then
    elseif random_2 <= f42_arg3 + f42_arg4 and f42_local4 < 2 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 2, TARGET_ENE_0, true, guardStateId)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, guardStateId)
    elseif random_2 <= f42_arg3 + f42_arg4 + f42_arg5 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 3, TARGET_ENE_0, true, guardStateId)
    elseif random_2 <= f42_arg3 + f42_arg4 + f42_arg5 + f42_arg6 then
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.5, 1), 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 4)
    end
end

function GetWellSpace_Act_IncludeSidestep(ai, goal, f43_arg2, f43_arg3, f43_arg4, f43_arg5, f43_arg6, f43_arg7, f43_arg8)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f43_arg2 then
        guardStateId = 9910
    end
    local random_2 = ai:GetRandam_Int(1, 100)
    local right = ai:GetRandam_Int(0, 1)
    local f43_local4 = ai:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L + right, TARGET_ENE_0, 2)
    if random_2 <= f43_arg3 then
    elseif random_2 <= f43_arg3 + f43_arg4 and f43_local4 < 2 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 2, TARGET_ENE_0, true, guardStateId)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, guardStateId)
    elseif random_2 <= f43_arg3 + f43_arg4 + f43_arg5 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 3, TARGET_ENE_0, true, guardStateId)
    elseif random_2 <= f43_arg3 + f43_arg4 + f43_arg5 + f43_arg6 then
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.5, 1), 0, 0, 0, 0)
    elseif random_2 <= f43_arg3 + f43_arg4 + f43_arg5 + f43_arg6 + f43_arg7 then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 4)
    else
        local random_3 = ai:GetRandam_Int(1, 100)
        if random_3 <= 50 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 4)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 4)
        end
    end
end

function Shoot_Act(f44_arg0, goal, animationId, animationId_2, f44_arg4)
    if f44_arg4 == 1 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_None, 0)
    elseif f44_arg4 >= 2 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttack, 10, animationId, TARGET_ENE_0, DIST_None, 0)
        if f44_arg4 >= 3 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, DIST_None, 0)
            if f44_arg4 >= 4 then
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, DIST_None, 0)
                if f44_arg4 >= 5 then
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, DIST_None, 0)
                end
            end
        end
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, DIST_None, 0)
    end
end

function Approach_Act(ai, goal, stopDist, f45_arg3, f45_arg4, goalLife)
    if goalLife == nil then
        goalLife = 10
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f45_arg3 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f45_arg4 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
end

function Approach_or_Leave_Act(ai, goal, stopDist, stopDist_2, f46_arg4, f46_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f46_arg4 ~= -1 and f46_arg4 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f46_arg5 then
        guardStateId = 9910
    end
    if stopDist <= distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, stopDist_2, TARGET_SELF, walk, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId)
    end
end

function Watching_Parry_Chance_Act(ai, goal)
    FirstDist = ai:GetRandam_Float(2, 4)
    SecondDist = ai:GetRandam_Float(2, 4)
    goal:AddSubGoal(GOAL_COMMON_KeepDist, 5, TARGET_ENE_0, FirstDist, FirstDist + 0.5, TARGET_ENE_0, true, 9920)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(3, 5), TARGET_ENE_0, ai:GetRandam_Int(0, 1), 180, true, true, 9920)
    goal:AddSubGoal(GOAL_COMMON_KeepDist, 5, TARGET_ENE_0, SecondDist, SecondDist + 0.5, TARGET_ENE_0, true, 9920)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(3, 5), TARGET_ENE_0, ai:GetRandam_Int(0, 1), 180, true, true, 9920)
end

function Parry_Act(ai, goal, f48_arg2, f48_arg3, f48_arg4, f48_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        if distanceEnemy <= f48_arg2 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, f48_arg3) and not ai:IsActiveGoal(GOAL_COMMON_Parry) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Parry, 1.25, 4000, TARGET_SELF, 0)
            return true
        end
    elseif ai:IsInterupt(INTERUPT_SuccessParry) and distanceEnemy <= f48_arg4 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, f48_arg5) then
        goal:ClearSubGoal()
        if distanceEnemy > 1 then
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
        else
            local goalLife = 1
            goal:AddSubGoal(GOAL_COMMON_Wait, goalLife, TARGET_ENE_0)
        end
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 3110, TARGET_ENE_0, 3, 0, -1)
        return true
    end
end

function ObserveAreaForBackstab(f49_arg0, f49_arg1, f49_arg2, f49_arg3, f49_arg4)
    f49_arg0:AddObserveArea(f49_arg2, TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_B, f49_arg4, f49_arg3)
end

function Backstab_Act(ai, goal, f50_arg2, stopDist, f50_arg4, f50_arg5)
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsThrowing() == false and ai:IsFinishTimer(f50_arg4) == true and ai:IsInsideObserve(f50_arg2) then
        ai:SetTimer(f50_arg4, f50_arg5)
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, 3110, TARGET_ENE_0, 3, 0)
        return true
    end
end

function Torimaki_Act(ai, goal, f51_arg2)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f51_arg2 then
        guardStateId = 9910
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy >= 15 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 4.5, TARGET_SELF, true, -1)
    elseif distanceEnemy >= 6 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 4.5, TARGET_SELF, true, -1)
    elseif distanceEnemy >= 3 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 4, TARGET_ENE_0, true, guardStateId)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
end

function Kankyaku_Act(ai, goal, f52_arg2)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f52_arg2 then
        guardStateId = 9910
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy >= 15 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 6.5, TARGET_SELF, true, -1)
    elseif distanceEnemy >= 8 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 6.5, TARGET_SELF, true, -1)
    elseif distanceEnemy >= 4 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 6, TARGET_ENE_0, true, guardStateId)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
end

function ClearTableParam(f53_arg0, f53_arg1)
    local f53_local0 = 50
    local f53_local1 = 1
    for f53_local2 = 1, f53_local0, 1 do
        f53_arg0[f53_local2] = 0
        f53_arg1[f53_local2] = {}
    end

end

function SelectOddsIndex(ai, f54_arg1)
    local f54_local0 = table.getn(f54_arg1)
    local f54_local1 = 0
    for f54_local2 = 1, f54_local0, 1 do
        f54_local1 = f54_local1 + f54_arg1[f54_local2]
    end
    local random = ai:GetRandam_Int(0, f54_local1 - 1)
    for f54_local3 = 1, f54_local0, 1 do
        local f54_local6 = f54_arg1[f54_local3]
        if random < f54_local6 then
            return f54_local3
        end
        random = random - f54_local6
    end
    return -1


end

function SelectFunc(ai, weightArray, f55_arg2)
    local selectedIndex = SelectOddsIndex(ai, weightArray)
    if selectedIndex < 1 then
        return nil
    end
    return f55_arg2[selectedIndex]
end

function SelectGoalFunc(f56_arg0, f56_arg1, f56_arg2)
    local f56_local0 = _GetGoalActFuncTable(f56_arg0)
    return SelectFunc(f56_arg1, f56_arg2, f56_local0)
end

function CallAttackAndAfterFunc(f57_arg0, ai, f57_arg2, weightArray, f57_arg4, f57_arg5)
    local selectedIndex = SelectOddsIndex(ai, weightArray)
    local f57_local1 = 0
    if selectedIndex >= 1 then
        local f57_local2 = _GetGoalActFuncTable(f57_arg0)
        local f57_local3 = nil
        if f57_arg4 ~= nil then
            f57_local3 = f57_arg4[selectedIndex]
        end
        f57_local1 = f57_local2[selectedIndex](f57_arg0, ai, f57_arg2, f57_local3)
    end
    local random = ai:GetRandam_Int(1, 100)
    if random <= f57_local1 then
        if f57_arg0.ActAfter ~= nil then
            f57_arg0.ActAfter(f57_arg0, ai, f57_arg2, f57_arg5)
        else
            HumanCommon_ActAfter_AdjustSpace(ai, f57_arg2, f57_arg5)
        end
    end
end

function _GetGoalActFuncTable(f58_arg0)
    return {f58_arg0.Act01, f58_arg0.Act02, f58_arg0.Act03, f58_arg0.Act04, f58_arg0.Act05, f58_arg0.Act06, f58_arg0.Act07, f58_arg0.Act08, f58_arg0.Act09, f58_arg0.Act10, f58_arg0.Act11, f58_arg0.Act12, f58_arg0.Act13, f58_arg0.Act14, f58_arg0.Act15, f58_arg0.Act16, f58_arg0.Act17, f58_arg0.Act18, f58_arg0.Act19, f58_arg0.Act20}
end

function GetTargetAngle(f59_arg0, f59_arg1)
    if f59_arg0:IsInsideTarget(f59_arg1, AI_DIR_TYPE_F, 90) then
        if f59_arg0:IsInsideTarget(f59_arg1, AI_DIR_TYPE_F, 90) then
            return TARGET_ANGLE_FRONT
        elseif f59_arg0:IsInsideTarget(f59_arg1, AI_DIR_TYPE_L, 180) then
            return TARGET_ANGLE_LEFT
        else
            return TARGET_ANGLE_RIGHT
        end
    end
    if f59_arg0:IsInsideTarget(f59_arg1, AI_DIR_TYPE_L, 90) then
        return TARGET_ANGLE_LEFT
    elseif f59_arg0:IsInsideTarget(f59_arg1, AI_DIR_TYPE_R, 90) then
        return TARGET_ANGLE_RIGHT
    else
        return TARGET_ANGLE_BACK
    end
end

function GetCurrentTimeType(f60_arg0)
    local f60_local0 = 360
    local f60_local1 = 600
    local f60_local2 = 1080
    local f60_local3 = 1200
    local f60_local4 = 180
    local f60_local5 = f60_arg0:GetAreaMinute() + f60_arg0:GetAreaHour() * 60
    if f60_local0 <= f60_local5 and f60_local5 < f60_local1 then
        return PLAN_TIME_TYPE_MORNING
    elseif f60_local1 <= f60_local5 and f60_local5 < f60_local2 then
        return PLAN_TIME_TYPE_DAYTIME
    elseif f60_local2 <= f60_local5 and f60_local5 < f60_local3 then
        return PLAN_TIME_TYPE_EVENING
    elseif f60_local3 <= f60_local5 and f60_local5 < 1440 or f60_local5 >= 0 and f60_local5 < f60_local4 then
        return PLAN_TIME_TYPE_NIGHT
    elseif f60_local4 <= f60_local5 and f60_local5 < f60_local0 then
        return PLAN_TIME_TYPE_MIDNIGHT
    else
        return nil
    end
end

function IsTargetTimeZone(f61_arg0, f61_arg1)
    local f61_local0 = 360
    local f61_local1 = 600
    local f61_local2 = 1080
    local f61_local3 = 1200
    local f61_local4 = 180
    local f61_local5 = f61_arg0:GetAreaMinute() + f61_arg0:GetAreaHour() * 60
    if f61_arg1 == PLAN_TIME_TYPE_MORNING then
        if f61_local0 <= f61_local5 and f61_local5 < f61_local1 then
            return true
        else
            return false
        end
    elseif f61_arg1 == PLAN_TIME_TYPE_DAYTIME then
        if f61_local1 <= f61_local5 and f61_local5 < f61_local2 then
            return true
        else
            return false
        end
    elseif f61_arg1 == PLAN_TIME_TYPE_EVENING then
        if f61_local2 <= f61_local5 and f61_local5 < f61_local3 then
            return true
        else
            return false
        end
    elseif f61_arg1 == PLAN_TIME_TYPE_NIGHT then
        if f61_local3 <= f61_local5 and f61_local5 < 1440 or f61_local5 >= 0 and f61_local5 < f61_local4 then
            return true
        else
            return false
        end
    elseif f61_arg1 == PLAN_TIME_TYPE_MIDNIGHT then
        if f61_local4 <= f61_local5 and f61_local5 < f61_local0 then
            return true
        else
            return false
        end
    else
        return false
    end
end

function IsInsideTargetTimeZone(f62_arg0, f62_arg1, f62_arg2)
    local f62_local0 = false
    local f62_local1 = false
    local f62_local2 = {}
    local f62_local3 = 5
    f62_local2[PLAN_TIME_TYPE_MORNING] = false
    f62_local2[PLAN_TIME_TYPE_DAYTIME] = false
    f62_local2[PLAN_TIME_TYPE_EVENING] = false
    f62_local2[PLAN_TIME_TYPE_NIGHT] = false
    f62_local2[PLAN_TIME_TYPE_MIDNIGHT] = false
    local f62_local4 = 0
    repeat
        if f62_local4 == f62_arg1 then
            f62_local0 = true
        end
        if f62_local0 then
            f62_local2[f62_local4] = true
            if f62_local4 == f62_arg2 then
                f62_local1 = true
            end
        end
        if f62_local4 == f62_local3 - 1 then
            f62_local4 = 0
        else
            f62_local4 = f62_local4 + 1
        end
    until f62_local1
    return f62_local2[GetCurrentTimeType(f62_arg0)]

end

function GET_PARAM_IF_NIL_DEF(f63_arg0, f63_arg1)
    if f63_arg0 ~= nil then
        return f63_arg0
    end
    return f63_arg1
end

function REGIST_FUNC(f64_arg0, f64_arg1, f64_arg2, f64_arg3)
    return function ()
        return f64_arg2(f64_arg0, f64_arg1, f64_arg3)
    end

end

function Approach_Act_Flex(ai, goal, stopDist, f66_arg3, f66_arg4, f66_arg5, f66_arg6, f66_arg7, f66_arg8)
    if f66_arg7 == nil then
        f66_arg7 = 3
    end
    if f66_arg8 == nil then
        f66_arg8 = 8
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local walk = true
    if f66_arg4 <= distanceEnemy then
        walk = false
    elseif f66_arg3 <= distanceEnemy and random <= f66_arg5 then
        walk = false
    end
    local guardStateId = -1
    local random_2 = ai:GetRandam_Int(1, 100)
    if random_2 <= f66_arg6 then
        guardStateId = 9910
    end
    if walk == true then
        life = f66_arg7
    else
        life = f66_arg8
    end
    local f66_local5 = 0
    if stopDist <= distanceEnemy then
        if walk == true then
            stopDist = stopDist + ai:GetStringIndexedNumber("AddDistWalk") + f66_local5
        else
            stopDist = stopDist + ai:GetStringIndexedNumber("AddDistRun") + f66_local5
        end
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, life, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
    end
end

function SpaceCheck(ai, f67_arg1, angle, f67_arg3)
    local lineWidth = ai:GetMapHitRadius(TARGET_SELF)
    local distToMesh = ai:GetExistMeshOnLineDistSpecifyAngleEx(TARGET_SELF, angle, f67_arg3 + lineWidth, AI_SPA_DIR_TYPE_TargetF, lineWidth, 0)
    if f67_arg3 * 0.95 <= distToMesh then
        return true
    else
        return false
    end
end

function InsideRange(f68_arg0, f68_arg1, f68_arg2, f68_arg3, f68_arg4, f68_arg5)
    return YSD_InsideRangeEx(f68_arg0, f68_arg1, f68_arg2, f68_arg3, f68_arg4, f68_arg5)
end

function InsideDir(f69_arg0, f69_arg1, f69_arg2, f69_arg3)
    return YSD_InsideRangeEx(f69_arg0, f69_arg1, f69_arg2, f69_arg3, -999, 999)
end

function YSD_InsideRangeEx(ai, f70_arg1, f70_arg2, f70_arg3, f70_arg4, f70_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if f70_arg4 <= distanceEnemy and distanceEnemy <= f70_arg5 then
        local angleToEnemy = ai:GetToTargetAngle(TARGET_ENE_0)
        local f70_local2 = 0
        if f70_arg2 < 0 then
            f70_local2 = -1
        else
            f70_local2 = 1
        end
        if f70_arg2 + f70_arg3 / -2 <= angleToEnemy and angleToEnemy <= f70_arg2 + f70_arg3 / 2 or f70_arg2 + f70_arg3 / -2 <= angleToEnemy + 360 * f70_local2 and angleToEnemy + 360 * f70_local2 <= f70_arg2 + f70_arg3 / 2 then
            return true
        else
            return false
        end
    else
        return false
    end
end

function SetCoolTime(f71_arg0, f71_arg1, f71_arg2, f71_arg3, f71_arg4, f71_arg5)
    f71_arg3 = f71_arg0:RegistAttackTimeInterval(f71_arg2, f71_arg3)
    if f71_arg4 <= 0 then
        return 0
    elseif f71_arg0:GetAttackPassedTime(f71_arg2) <= f71_arg3 then
        return f71_arg5
    end
    return f71_arg4
end

function Counter_Act(ai, goal, f72_arg2, f72_arg3)
    local goalLife = 0.5
    if f72_arg2 == nil then
        f72_arg2 = 4
    end
    local random = ai:GetRandam_Int(1, 100)
    local number15 = ai:GetNumber(15)
    if ai:IsInterupt(INTERUPT_Damaged) then
        ai:SetTimer(15, 5)
        if number15 == 0 then
            number15 = f72_arg2
        end
        ai:SetNumber(15, number15 * 2)
    end
    if number15 >= 100 then
        ai:SetNumber(15, 100)
    end
    if ai:IsInterupt(INTERUPT_Damaged) and random <= ai:GetNumber(15) and ai:GetTimer(14) <= 0 then
        ai:SetTimer(14, 3)
        ai:SetNumber(15, 0)
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, goalLife, f72_arg3, TARGET_ENE_0, DIST_None, 0, 180, 0, 0)
        return true
    end
    return false
end

function ReactBackstab_Act(ai, goal, f73_arg2, f73_arg3, f73_arg4)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local goalLife = 3
    local animationId = 6000
    local animationId_2 = 6002
    local animationId_3 = 6003
    if f73_arg3 == nil then
        f73_arg4 = 0
    end
    if ai:IsInterupt(INTERUPT_BackstabRisk) then
        if random <= f73_arg4 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_StabCounterAttack, goalLife, f73_arg3, TARGET_ENE_0, DIST_None, 0, 180, 0, 0)
        elseif f73_arg2 == 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_SELF, 0, AI_DIR_TYPE_F, 0)
        elseif f73_arg2 == 2 then
            goal:ClearSubGoal()
            if random_2 <= 50 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId_2, TARGET_SELF, 0, AI_DIR_TYPE_L, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId_3, TARGET_SELF, 0, AI_DIR_TYPE_R, 0)
            end
        elseif f73_arg2 == 3 then
            goal:ClearSubGoal()
            if random_2 <= 33 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_SELF, 0, AI_DIR_TYPE_F, 0)
            elseif random_2 <= 66 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId_2, TARGET_SELF, 0, AI_DIR_TYPE_L, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId_3, TARGET_SELF, 0, AI_DIR_TYPE_R, 0)
            end
        end
        return false
    end
end

function Init_Pseudo_Global(f74_arg0, f74_arg1)
    f74_arg0:SetStringIndexedNumber("Dist_SideStep", 5)
    f74_arg0:SetStringIndexedNumber("Dist_BackStep", 5)
    f74_arg0:SetStringIndexedNumber("AddDistWalk", 0)
    f74_arg0:SetStringIndexedNumber("AddDistRun", 0)
    Init_AfterAttackAct(f74_arg0, f74_arg1)
end

function Init_AfterAttackAct(ai, f75_arg1)
    ai:SetStringIndexedNumber("DistMin_AAA", -999)
    ai:SetStringIndexedNumber("DistMax_AAA", 999)
    ai:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    ai:SetStringIndexedNumber("Angle_AAA", 360)
    ai:SetStringIndexedNumber("Odds_Guard_AAA", 0)
    ai:SetStringIndexedNumber("Odds_NoAct_AAA", 0)
    ai:SetStringIndexedNumber("Odds_BackAndSide_AAA", 0)
    ai:SetStringIndexedNumber("Odds_Back_AAA", 0)
    ai:SetStringIndexedNumber("Odds_Backstep_AAA", 0)
    ai:SetStringIndexedNumber("Odds_Sidestep_AAA", 0)
    ai:SetStringIndexedNumber("Odds_BitWait_AAA", 0)
    ai:SetStringIndexedNumber("Odds_BsAndSide_AAA", 0)
    ai:SetStringIndexedNumber("Odds_BsAndSs_AAA", 0)
    ai:SetStringIndexedNumber("DistMin_Inter_AAA", -999)
    ai:SetStringIndexedNumber("DistMax_Inter_AAA", 999)
    ai:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    ai:SetStringIndexedNumber("Ang_Inter_AAA", 360)
    ai:SetStringIndexedNumber("BackAndSide_BackLife_AAA", 2)
    ai:SetStringIndexedNumber("BackAndSide_SideLife_AAA", ai:GetRandam_Float(2.5, 3.5))
    ai:SetStringIndexedNumber("BackLife_AAA", ai:GetRandam_Float(2, 3))
    ai:SetStringIndexedNumber("BsAndSide_SideLife_AAA", ai:GetRandam_Float(2.5, 3.5))
    ai:SetStringIndexedNumber("BackAndSide_BackDist_AAA", 1.5)
    ai:SetStringIndexedNumber("BackDist_AAA", ai:GetRandam_Float(2.5, 3.5))
    ai:SetStringIndexedNumber("BackAndSide_SideDir_AAA", ai:GetRandam_Int(45, 60))
    ai:SetStringIndexedNumber("BsAndSide_SideDir_AAA", ai:GetRandam_Int(45, 60))
end

function Update_Default_NoSubGoal(f76_arg0, f76_arg1, f76_arg2)
    if f76_arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function GuardGoalSubFunc_Activate(ai, goal, f77_arg2)
    if 0 < f77_arg2 then
        ai:DoEzAction(goal, f77_arg2)
    end
end

function GuardGoalSubFunc_Update(ai, goal, dT, f78_arg3, f78_arg4)
    if 0 < dT then
        if goal:GetNumber(0) ~= 0 then
            return GOAL_RESULT_Failed
        elseif goal:GetNumber(1) ~= 0 then
            return f78_arg3
        end
    end
    if goal:GetLife() <= 0 then
        if f78_arg4 then
            return GOAL_RESULT_Success
        else
            return GOAL_RESULT_Failed
        end
    end
    return GOAL_RESULT_Continue
end

function GuardGoalSubFunc_Interrupt(ai, f79_arg1, f79_arg2, f79_arg3)
    if 0 < f79_arg2 then
        if ai:IsInterupt(INTERUPT_Damaged) then
            f79_arg1:SetNumber(0, 1)
        elseif ai:IsInterupt(INTERUPT_SuccessGuard) and f79_arg3 ~= GOAL_RESULT_Continue then
            f79_arg1:SetNumber(1, 1)
        end
    end
    return false
end

