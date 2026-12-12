REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachAround, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachAround, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachAround, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachAround, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachAround, 4, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachAround, 5, "???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachAround, 6, "?w???????????", 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ApproachAround, true)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_ApproachAround, true)

function ApproachAround_Activate(ai, goal)
    local f1_local0 = goal:GetLife()
    local moveTarget = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local turnTarget = goal:GetParam(2)
    local walk = goal:GetParam(3)
    local f1_local5 = goal:GetParam(4)
    local directionFromTarget = goal:GetParam(5)
    local directionalDistance = goal:GetParam(6)
    local f1_local8 = nil
    local xzDistanceOnly = false
    local useDefaultArgs = true
    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, -1, moveTarget, directionFromTarget, stopDist, turnTarget, walk, directionalDistance, f1_local8, xzDistanceOnly, useDefaultArgs)
    if f1_local5 > 0 then
        local distance = ai:GetDist(moveTarget)
        if stopDist < distance then
            ai:DoEzAction(f1_local0, f1_local5)
        end
    end
end

function ApproachAround_Update(ai, goal, dT)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function ApproachAround_Terminate(ai, goal)
end

function ApproachAround_Interupt(ai, goal)
    return false
end

