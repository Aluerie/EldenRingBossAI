REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_UnfavorableAttack, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_UnfavorableAttack, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_UnfavorableAttack, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_UnfavorableAttack, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_UnfavorableAttack, 4, "?K?[?hEzState???", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_ApproachTarget_UnfavorableAttack, 0, 0)

function ApproachTarget_UnfavorableAttack_Activate(ai, goal)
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
    local useDefaultArgs = false
    local closeProximityMode = true
    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goalLife, moveTarget, directionFromTarget, stopDist, turnTarget, walk, directionalDistance, nil, xzDistanceOnly, useDefaultArgs, closeProximityMode)
    local distance = ai:GetDist(moveTarget)
    if stopDist < distance then
        GuardGoalSubFunc_Activate(ai, goalLife, f1_local5)
    end
end

function ApproachTarget_UnfavorableAttack_Update(ai, goal, dT)
    local f2_local0 = goal:GetParam(4)
    local f2_local1 = goal:GetParam(5)
    local f2_local2 = goal:GetParam(6)
    return GuardGoalSubFunc_Update(ai, goal, f2_local0, f2_local1, f2_local2)
end

function ApproachTarget_UnfavorableAttack_Terminate(ai, goal)
end

function ApproachTarget_UnfavorableAttack_Interupt(ai, goal)
    local f4_local0 = goal:GetParam(4)
    local f4_local1 = goal:GetParam(5)
    return GuardGoalSubFunc_Interrupt(ai, goal, f4_local0, f4_local1)
end

