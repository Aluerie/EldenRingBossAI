REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Guard_On_FailedPath, 0, "?p?X?`?F?b?N??u", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Guard_On_FailedPath, 1, "????????A????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Guard_On_FailedPath, 2, "?K?[?h???s????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Guard_On_FailedPath, 3, "?A?????E???p??", 0)

function GuardOnFailedPath_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    goal:SetTimer(0, f1_local0)
    goal:SetTimer(1, f1_local1)
    goal:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_ENE_0, GUARD_GOAL_DESIRE_RET_Continue, true)
end

function GuardOnFailedPath_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    local f2_local1 = goal:GetParam(3)
    if true == goal:IsFinishTimer(0) then
        if f2_local1 > 0 then
            local paramMaxHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__maxBackhomeDist)
            local paramHomeBattleDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeBattleDist)
            local paramHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeDist)
            local f2_local5 = ai:GetMovePointNumber()
            local f2_local6 = 0
            local f2_local7 = false
            if ai:GetDist(TARGET_ENE_0) < paramHomeBattleDist then
                f2_local0 = GOAL_RESULT_Success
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
                    f2_local0 = GOAL_RESULT_Success
                else
                    GuardOnFailedPath_AddInnerGoal(ai, goal)
                end
            end
        else
            if true == goal:IsFinishTimer(0) then
                local f2_local2 = ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_CENTER, 0)
                if true == f2_local2 then
                    f2_local0 = GOAL_RESULT_Success
                else
                    local f2_local3 = goal:GetParam(0)
                    goal:SetTimer(0, f2_local3)
                end
            end
            if goal:GetSubGoalNum() <= 0 then
                GuardOnFailedPath_AddInnerGoal(ai, goal)
            end
        end
    end
    return f2_local0
end

function GuardOnFailedPath_Terminate(ai, goal)
end

function GuardOnFailedPath_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Guard, goal:GetLife(), 9910, TARGET_ENE_0, GUARD_GOAL_DESIRE_RET_Continue, true)
        return true
    end
    return false
end

function GuardOnFailedPath_AddInnerGoal(ai, goal)
    local guardStateId = goal:GetParam(2)
    local goalLife = ai:GetRandam_Float(2, 4)
    if goal:IsFinishTimer(1) then
        goal:SetNumber(0, 1)
        local f5_local2 = ai:GetMovePointEffectRange()
        local f5_local3 = 2
        if f5_local2 < f5_local3 then
            goal:AddSubGoal(GOAL_COMMON_Guard, goalLife, 9910, TARGET_ENE_0, GUARD_GOAL_DESIRE_RET_Continue, true)
            goal:SetNumber(0, 2)
        else
            if ai:IsRiding(TARGET_SELF) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, POINT_INITIAL, 1, TARGET_SELF, true, guardStateId, GUARD_GOAL_DESIRE_RET_Continue, true):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
            else
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, POINT_INITIAL, 1, TARGET_ENE_0, true, guardStateId, GUARD_GOAL_DESIRE_RET_Continue, true):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
            end
            goal:SetNumber(0, 1)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_Guard, goalLife, 9910, TARGET_ENE_0, GUARD_GOAL_DESIRE_RET_Continue, true)
    end
end

