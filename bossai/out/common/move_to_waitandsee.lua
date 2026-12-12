REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToWaitandSee, 0, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToWaitandSee, 1, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToWaitandSee, 2, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToWaitandSee, 3, "?p?X?`?F?b?N??C???^?[?o??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToWaitandSee, 4, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToWaitandSee, 5, "?K?[?h?S?[???I???^?C?v", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToWaitandSee, 6, "?K?[?h?S?[??:?????t?????????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToWaitandSee, 7, "???B?????XZ??????????g?p?????H", 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_MoveToWaitandSee, true)

function MoveToWaitandSee_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local moveTarget = POINT_WaitAndSee
    local stopDist = goal:GetParam(0)
    local turnTarget = goal:GetParam(1)
    local walk = goal:GetParam(2)
    local f1_local5 = goal:GetParam(3)
    local f1_local6 = goal:GetParam(4)
    local directionFromTarget = AI_DIR_TYPE_CENTER
    local directionalDistance = 0
    local f1_local9 = goal:GetParam(5)
    local f1_local10 = goal:GetParam(6)
    local xzDistanceOnly = goal:GetParam(7)
    goal:SetTimer(0, f1_local5)
    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goalLife, moveTarget, directionFromTarget, stopDist, turnTarget, walk, directionalDistance, nil, xzDistanceOnly)
end

function MoveToWaitandSee_Update(ai, goal, dT)
    local f2_local0 = goal:GetParam(3)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    if true == goal:IsFinishTimer(0) then
        if ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_CENTER, 0) then
            return GOAL_RESULT_Failed
        else
            goal:SetTimer(0, f2_local0)
        end
    end
    return GOAL_RESULT_Continue
end

function MoveToWaitandSee_Terminate(ai, goal)
end

function MoveToWaitandSee_Interupt(ai, goal)
    return false
end

