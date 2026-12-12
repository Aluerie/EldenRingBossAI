REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_On_FailedPath, 0, "?p?X?`?F?b?N??u", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_On_FailedPath, 1, "?r???s????A?j??ID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_On_FailedPath, 2, "?r???s?????s??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_On_FailedPath, 3, "?r???s?????s????u", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_On_FailedPath, 4, "????????A????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_On_FailedPath, 5, "?K?[?h???s????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_On_FailedPath, 6, "?A?????E???p??", 0)

function SideWayOnFailedPath_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    local f1_local1 = goal:GetParam(4)
    goal:SetTimer(0, f1_local0)
    goal:SetTimer(1, f1_local1)
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) then
        goal:SetNumber(1, 1)
    else
        goal:SetNumber(1, 0)
    end
    SideWayOnFailedPath_AddInnerGoal(ai, goal)
end

function SideWayOnFailedPath_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    local f2_local1 = goal:GetParam(6)
    if f2_local1 > 0 then
        local paramMaxHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__maxBackhomeDist)
        local paramHomeBattleDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeBattleDist)
        local paramHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeDist)
        local f2_local5 = ai:GetMovePointNumber()
        local f2_local6 = 0
        local f2_local7 = false
        if ai:IsBattleState() == true and ai:GetDist(TARGET_ENE_0) < paramHomeBattleDist then
            return GOAL_RESULT_Failed
        end
        if goal:GetNumber(1) == 1 and ai:GetDist(TARGET_HOSTPLAYER) >= 23 then
            return GOAL_RESULT_Success
        end
        if ai:IsValidPlatoon() == true and ai:IsPlatoonLeader() == false then
            local f2_local8 = ai:GetPlatoonCommand()
            local f2_local9 = f2_local8:GetCommandNo()
            if f2_local9 == PLAN_PLATOON_COMMAND__MOVE or f2_local9 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR or f2_local9 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR_RESET or f2_local9 == PLAN_PLATOON_COMMAND__DEF or f2_local9 == PLAN_PLATOON_COMMAND__SCOUT_MOVE then
                f2_local7 = true
            end
        end
        if f2_local7 == true then
            f2_local6 = ai:GetDistAtoB(TARGET_ENE_0, TARGET_TEAM_FORMATION)
        elseif f2_local5 >= 0 then
            f2_local6 = ai:GetDistAtoB(TARGET_ENE_0, POINT_MOVE_POINT)
        else
            f2_local6 = ai:GetDistAtoB(TARGET_ENE_0, POINT_INITIAL)
        end
        if goal:GetSubGoalNum() <= 0 then
            if f2_local6 < ai:GetMovePointEffectRange() or paramMaxHomeDist < ai:GetMovePointEffectRange() or ai:GetMovePointEffectRange() < paramHomeDist then
                return GOAL_RESULT_Success
            else
                SideWayOnFailedPath_AddInnerGoal(ai, goal)
            end
        end
    else
        if ai:IsBattleState() == true then
            local f2_local2 = 6
            if ai:GetDist(TARGET_ENE_0) < f2_local2 then
                ai:SetStringIndexedNumber("IsIgnore_Sideway_onFailedPath", 1)
                return GOAL_RESULT_Success
            end
        end
        if goal:GetNumber(1) == 1 and ai:GetDist(TARGET_HOSTPLAYER) >= 23 then
            return GOAL_RESULT_Success
        end
        local f2_local2 = TARGET_ENE_0
        if ai:IsSearchLowState() == true or ai:IsSearchHighState() == true then
            f2_local2 = TARGET_SEARCH
        end
        if goal:GetNumber(0) == 2 then
            local f2_local3 = 0
            f2_local3 = ai:GetDistAtoB(f2_local2, POINT_INITIAL)
            if f2_local3 < 30 then
                return GOAL_RESULT_Success
            end
        end
        if true == goal:IsFinishTimer(0) then
            local f2_local3 = ai:CheckDoesExistPath(f2_local2, AI_DIR_TYPE_CENTER, 0)
            if true == f2_local3 then
                return GOAL_RESULT_Success
            else
                local f2_local4 = goal:GetParam(0)
                goal:SetTimer(0, f2_local4)
            end
        end
        if goal:GetSubGoalNum() <= 0 then
            SideWayOnFailedPath_AddInnerGoal(ai, goal)
        end
    end
    return f2_local0
end

function SideWayOnFailedPath_Terminate(ai, goal)
end

function SideWayOnFailedPath_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_Shoot) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_FINDSHOOT_STEP_ON_FAILED_PATHGOAL) then
        local f4_local0 = 3
        local distToMesh = ai:GetExistMeshOnLineDist(TARGET_SELF, AI_DIR_TYPE_R, f4_local0 + 1)
        local distToMesh_2 = ai:GetExistMeshOnLineDist(TARGET_SELF, AI_DIR_TYPE_L, f4_local0 + 1)
        local f4_local3 = false
        local f4_local4 = false
        local animationId = 0
        local max = 6003
        local min = 6002
        if f4_local0 <= distToMesh then
            f4_local3 = true
        end
        if f4_local0 <= distToMesh_2 then
            f4_local4 = true
        end
        if f4_local3 == true and f4_local4 == true then
            animationId = ai:GetRandam_Int(min, max)
        elseif f4_local3 == false and f4_local4 == false then
            animationId = ai:GetRandam_Int(min, max)
        elseif f4_local3 == true then
            animationId = max
        else
            animationId = min
        end
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 2, animationId, TARGET_ENE_0, 0, AI_DIR_TYPE_CENTER, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_CANNOT_MOVE) and goal:GetNumber(0) >= 1 then
        local animationId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__CannotMoveAction)
        if ai:IsTouchBreakableObject() and animationId >= 0 and ai:IsLookToTarget(POINT_CurrRequestPosition, 90) then
            local f4_local1 = 10
            if ai:IsHugeEnemy() == true then
                f4_local1 = 100
            end
            if ai:GetTouchBreakableObjectDefense() <= f4_local1 then
                goal:ClearSubGoal()
                if ai:IsRiding(TARGET_SELF) == false then
                    local paramToggleWeapon = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__enableWeaponOnOff)
                    local effectId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOffSpecialEffectId)
                    local animationId_2 = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOnAnimId)
                    local animationId_3 = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOffAnimId)
                    if paramToggleWeapon > 0 and ai:HasSpecialEffectId(TARGET_SELF, effectId) == true then
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_SELF, 9999, 0, 0, 0, 0)
                        goal:AddSubGoal(GOAL_COMMON_NonspinningAttack, -1, animationId, TARGET_NONE, DIST_None)
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_3, TARGET_SELF, 9999, 0, 0, 0, 0)
                        return true
                    end
                end
                goal:AddSubGoal(GOAL_COMMON_NonspinningAttack, -1, animationId, TARGET_NONE, DIST_None)
                return true
            end
        end
        local paramHomeStuckAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backToHomeStuckAct)
        local f4_local2 = 1
        if goal:GetNumber(1) == 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_ENE_0)
            return true
        end
        if paramHomeStuckAct == f4_local2 and ai:GetStringIndexedNumber("RepCount_Disable_FailedPath") == 0 then
            goal:ClearSubGoal()
            ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", 1)
            goal:AddSubGoal(GOAL_COMMON_FadeWarpToInitPos, 10, 2, 4)
        else
            goal:SetNumber(0, 2)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, goal:GetLife(), TARGET_ENE_0)
        end
        return true
    end
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    end
    if goal:GetNumber(0) == 2 and (ai:IsInterupt(INTERUPT_Damaged) or ai:IsInterupt(INTERUPT_SuccessGuard)) then
        goal:ClearSubGoal()
        SideWayOnFailedPath_AddShootGoal(ai, goal)
        return true
    end
    return false
end

function SideWayOnFailedPath_AddInnerGoal(ai, goal)
    local f5_local0 = goal:GetParam(1)
    local f5_local1 = goal:GetParam(2)
    local f5_local2 = goal:GetParam(3)
    local guardStateId = goal:GetParam(5)
    local animationId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__shiftAnimeId_RangedAttack)
    local effectId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__spEffectId_RangedAttack)
    if effectId > 0 and animationId > 0 and ai:HasSpecialEffectId(TARGET_SELF, effectId) == false then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, 0, -1)
        return
    end
    local walk = true
    if ai:IsRiding(TARGET_SELF) then
        walk = false
    end
    if goal:IsFinishTimer(1) then
        goal:SetNumber(0, 1)
        local f5_local7 = ai:GetMovePointEffectRange()
        local f5_local8 = 2
        if f5_local7 < f5_local8 then
            SideWayOnFailedPath_AddWaitGoal(ai, goal, 3)
            goal:SetNumber(0, 2)
        else
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, POINT_INITIAL, 1, TARGET_ENE_0, walk, guardStateId, GUARD_GOAL_DESIRE_RET_Continue, true):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
            goal:SetNumber(0, 1)
        end
    elseif goal:IsFinishTimer(2) and f5_local0 ~= -1 and goal:GetNumber(0) ~= 1 and goal:GetNumber(1) ~= 1 and goal:GetNumber(2) ~= 1 then
        SideWayOnFailedPath_AddShootGoal(ai, goal)
        goal:SetTimer(2, f5_local2)
    elseif ai:GetRandam_Int(0, 9) == 0 and ai:IsRiding(TARGET_SELF) == false and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_B, 2) then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, LeaveTime, TARGET_ENE_0, 9999, TARGET_ENE_0, walk, guardStateId, GUARD_GOAL_DESIRE_RET_Continue, true):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    else
        local goalLife = ai:GetRandam_Float(2, 4)
        local f5_local8 = 2
        if ai:IsRiding(TARGET_SELF) then
            f5_local8 = 3
        end
        local angleToEnemy = ai:GetToTargetAngle(TARGET_ENE_0)
        local distToMesh = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 90 + angleToEnemy, f5_local8 + 2, AI_SPA_DIR_TYPE_TargetF)
        local distToMesh_2 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, -90 + angleToEnemy, f5_local8 + 2, AI_SPA_DIR_TYPE_TargetF)
        local f5_local12 = false
        local f5_local13 = false
        local right = 0
        if f5_local8 <= distToMesh then
            f5_local12 = true
        end
        if f5_local8 <= distToMesh_2 then
            f5_local13 = true
        end
        if f5_local12 == false and f5_local13 == false then
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, POINT_INITIAL, 1, TARGET_ENE_0, walk, guardStateId, GUARD_GOAL_DESIRE_RET_Continue, true):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
            goal:SetNumber(0, 1)
            goal:SetTimer(1, 0)
        else
            if f5_local12 == true and f5_local13 == true then
                right = ai:GetRandam_Int(0, 1)
            elseif f5_local12 == true then
                right = 1
            else
                right = 0
            end
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), walk, true, guardStateId, GUARD_GOAL_DESIRE_RET_Continue, true)
        end
    end
end

function SideWayOnFailedPath_AddShootGoal(f6_arg0, goal)
    local animationId = goal:GetParam(1)
    local goalLife = goal:GetParam(2)
    if animationId == -1 or f6_arg0:IsBattleState() == false then
        SideWayOnFailedPath_AddWaitGoal(f6_arg0, goal, 2)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, goalLife, animationId, TARGET_ENE_0, 9999, 0, -1)
    end
end

function SideWayOnFailedPath_AddWaitGoal(f7_arg0, goal, goalLife)
    local guardStateId = goal:GetParam(5)
    if guardStateId == -1 then
        goal:AddSubGoal(GOAL_COMMON_Wait, goalLife, TARGET_ENE_0)
    else
        goal:AddSubGoal(GOAL_COMMON_Guard, goalLife, guardStateId, TARGET_ENE_0, GUARD_GOAL_DESIRE_RET_Success, true)
    end
end

