REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 4, "?K?[?hEzState???", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_ApproachTarget, 0, 0)

function ApproachTarget_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local moveTarget = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local turnTarget = goal:GetParam(2)
    local walk = goal:GetParam(3)
    local f1_local5 = goal:GetParam(4)
    local directionFromTarget = AI_DIR_TYPE_CENTER
    local directionalDistance = 0
    local f1_local8 = goal:GetParam(5)
    local f1_local9 = goal:GetParam(6)
    local xzDistanceOnly = goal:GetParam(7)
    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goalLife, moveTarget, directionFromTarget, stopDist, turnTarget, walk, directionalDistance, nil, xzDistanceOnly)
    local distance = ai:GetDist(moveTarget)
    if stopDist < distance or ai:GetBehaviorStateId(0) >= PLAN_STYLE_GUARD then
        GuardGoalSubFunc_Activate(ai, goalLife, f1_local5)
    end
end

function ApproachTarget_Update(ai, goal, dT)
    local f2_local0 = goal:GetParam(4)
    local f2_local1 = goal:GetParam(5)
    local f2_local2 = goal:GetParam(6)
    return GuardGoalSubFunc_Update(ai, goal, f2_local0, f2_local1, f2_local2)
end

function ApproachTarget_Terminate(ai, goal)
end

function ApproachTarget_Interupt(ai, goal)
    local f4_local0 = goal:GetParam(4)
    local f4_local1 = goal:GetParam(5)
    return GuardGoalSubFunc_Interrupt(ai, goal, f4_local0, f4_local1)
end

