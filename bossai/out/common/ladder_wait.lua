function LadderWait_Activate(ai, goal)
    LadderWait_AddInnerGoal(ai, goal)
    goal:SetNumber(0, 0)
end

function LadderWait_Update(ai, goal)
    if goal:GetNumber(0) == 1 then
        if ai:GetTimer(0) <= 0 then
            if ai:IsChrAroundLadderEdge(2.5, dmyStartId) == false then
                return GOAL_RESULT_Success
            else
                goal:SetTimer(0, ai:GetRandam_Float(0, 2))
            end
        end
    else
        local f2_local0 = ai:CalcGetNearestLadderActDmyIdByLadder()
        if ai:IsChrAroundLadderEdge(2.5, f2_local0) == false then
            local random = ai:GetRandam_Float(0, 2)
            goal:SetTimer(0, random)
            goal:SetNumber(0, 1)
        end
    end
    if goal:GetSubGoalNum() <= 0 then
        LadderWait_AddInnerGoal(ai, goal)
    end
    return GOAL_RESULT_Continue
end

function LadderWait_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_LadderAct, true)

function LadderWait_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_Damaged) then
        return false
    end
    return false
end

function LadderWait_AddInnerGoal(ai, goal)
    local distanceXZEnemy = ai:GetDistXZ(TARGET_ENE_0)
    if distanceXZEnemy <= 1 then
    elseif distanceXZEnemy <= 3 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2, TARGET_ENE_0, 999, TARGET_ENE_0, true, -1):SetLifeEndSuccess(true)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 4), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1):SetLifeEndSuccess(true)
    goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0)
end

