REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_For_Fear_Of_Fire, 0, "???????ûÐ??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_For_Fear_Of_Fire, 1, "?K?[?hID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_For_Fear_Of_Fire, 2, "?T?C?h?E?F?C?????", 0)

function SideWayForFearOfFire_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    if f1_local0 <= 4 then
        f1_local0 = 4
    end
    goal:SetNumber(1, f1_local0)
    goal:SetNumber(2, 4)
    goal:SetNumber(3, ai:GetRandam_Float(0.5, 5))
    goal:SetNumber(4, ai:GetRandam_Int(0, 1))
    SideWayForFearOfFire_AddInnerGoal(ai, goal, 1)
end

function SideWayForFearOfFire_Update(ai, goal)
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BEAST_REPELLENT_UNDAMAGED) == false then
        return GOAL_RESULT_SUCCESS
    end
    if goal:GetNumber(6) == 1 then
        if ai:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_BEAST_REPELLENT) == true then
            goal:SetNumber(6, 0)
        end
        if goal:GetTimer(2) <= 0 then
            return GOAL_RESULT_SUCCESS
        end
    elseif ai:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_BEAST_REPELLENT) == false then
        goal:SetNumber(6, 1)
        goal:SetTimer(2, ai:GetRandam_Float(0.5, 3.5))
    end
    if goal:GetNumber(7) == 1 then
        if ai:GetDist(TARGET_ENE_0) >= 2.5 then
            goal:SetTimer(1, 4.5)
        end
        if goal:GetTimer(1) <= 0 then
            ai:SetStringIndexedNumber("DisableFearOfFire", 1)
            return GOAL_RESULT_SUCCESS
        end
    end
    local f2_local0 = goal:GetParam(1)
    local f2_local1 = goal:GetParam(2)
    local number2 = goal:GetNumber(2)
    local number3 = goal:GetNumber(3)
    local timer0 = goal:GetTimer(0)
    if goal:GetNumber(0) == 1 and (f2_local1 == 0 and ai:GetDist(TARGET_ENE_0) <= number2 or f2_local1 == 1 and ai:GetDist(TARGET_ENE_0) <= number3 and timer0 <= 0) then
        goal:SetNumber(0, 0)
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Wait, waitTime, TARGET_SELF)
    end
    if goal:GetSubGoalNum() <= 0 then
        SideWayForFearOfFire_AddInnerGoal(ai, goal, 0)
    end
    return GOAL_RESULT_Continue
end

function SideWayForFearOfFire_Terminate(ai, goal)
end

function SideWayForFearOfFire_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        SideWayForFearOfFire_AddWaitGoal(ai, goal, 1)
        return true
    end
    return false
end

function SideWayForFearOfFire_AddInnerGoal(ai, goal, f5_arg2)
    goal:SetNumber(0, 0)
    local number1 = goal:GetNumber(1)
    local number2 = goal:GetNumber(2)
    local number3 = goal:GetNumber(3)
    local right = goal:GetNumber(4)
    local number5 = goal:GetNumber(5)
    local guardStateId = goal:GetParam(1)
    local f5_local6 = goal:GetParam(2)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local timer0 = goal:GetTimer(0)
    if f5_local6 == 0 then
        if distanceEnemy <= number2 or number5 == 1 then
            goal:SetNumber(5, 1)
            if ai:HasSpecialEffectId(TARGET_SELF, 5160) then
                goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF)
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget_Continuous, 20, TARGET_ENE_0, 999, TARGET_SELF, false, guardStateId, GUARD_GOAL_DESIRE_RET_Success, false, 1)
            else
                goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF)
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget_Escape, 20, TARGET_ENE_0, 999, TARGET_SELF, false, 2)
            end
        elseif distanceEnemy <= number1 then
            goal:SetNumber(2, ai:GetRandam_Float(1, 4))
            goal:SetNumber(0, 1)
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, number1 + 2, TARGET_ENE_0, true, guardStateId)
        else
            goal:SetNumber(2, ai:GetRandam_Float(1, 4))
            goal:SetNumber(0, 1)
            SideWayForFearOfFire_AddWaitGoal(ai, goal, 1)
        end
    elseif guardStateId > 0 then
        if f5_arg2 == 1 and distanceEnemy <= number3 then
            if ai:GetExistMeshOnLineDist(TARGET_SELF, AI_DIR_TYPE_B, 4.5) > 3 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 4)
            else
                SideWayForFearOfFire_AddWaitGoal(ai, goal, 1)
            end
        else
            goal:SetNumber(7, 1)
            if goal:GetTimer(1) <= 0 then
                goal:SetTimer(1, 4.5)
            end
            local goalLife = 20
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, guardStateId, GUARD_GOAL_DESIRE_RET_Continue, true):SetLifeEndSuccess(true)
        end
    elseif distanceEnemy <= number3 and timer0 <= 0 then
        if ai:GetExistMeshOnLineDist(TARGET_SELF, AI_DIR_TYPE_B, 4.5) > 3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 4)
            goal:SetTimer(0, ai:GetRandam_Float(0.5, 2.5))
        else
            SideWayForFearOfFire_AddWaitGoal(ai, goal, 1)
        end
    else
        goal:SetNumber(7, 1)
        if goal:GetTimer(1) <= 0 then
            goal:SetTimer(1, 4.5)
        end
        goal:SetNumber(3, ai:GetRandam_Float(0.5, 5))
        local goalLife = 20
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, guardStateId, GUARD_GOAL_DESIRE_RET_Continue, true):SetLifeEndSuccess(true)
    end
end

function SideWayForFearOfFire_AddWaitGoal(f6_arg0, goal, goalLife)
    local guardStateId = goal:GetParam(1)
    if guardStateId == -1 then
        goal:AddSubGoal(GOAL_COMMON_Wait, goalLife, TARGET_ENE_0)
    else
        goal:AddSubGoal(GOAL_COMMON_Guard, goalLife, guardStateId, TARGET_ENE_0, GUARD_GOAL_DESIRE_RET_Success, true)
    end
end

