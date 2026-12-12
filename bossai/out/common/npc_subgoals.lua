REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack, 0, "??????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack, 1, "?U???J?n?????ym?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack, 2, "?U??EzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack, 3, "?K?[?hEzState???", 0)
REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_DashAttack, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_DashAttack, true)

function DashAttack_Activate(ai, goal)
    ai:StartDash()
    local moveTarget = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local guardStateId = goal:GetParam(3)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, moveTarget, stopDist, TARGET_SELF, false, guardStateId)
    local animationId = goal:GetParam(2)
    goal:AddSubGoal(GOAL_COMMON_DashAttack_Attack, 10, moveTarget, animationId)
end

function DashAttack_Terminate(ai, goal)
    ai:EndDash()
end

function DashAttack_Update(ai, goal, dT)
    return GOAL_RESULT_Continue
end

function DashAttack_Interupt(ai, goal)
    return false
end

REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack_Attack, 0, "??????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashAttack_Attack, 1, "?U??EzState???", 0)
REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_DashAttack_Attack, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_DashAttack_Attack, true)

function DashAttack_Attack_Activate(ai, goal)
    local target = goal:GetParam(0)
    local animationId = goal:GetParam(1)
    ai:MoveTo(target, AI_DIR_TYPE_CENTER, 0, false)
    goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, target, DIST_None)
end

function DashAttack_Attack_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function DashAttack_Attack_Terminate(ai, goal)
end

function DashAttack_Attack_Interupt(ai, goal)
    return false
end

REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 3, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 4, "?K?[?h?S?[???I???^?C?v", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_DashTarget, 5, "?K?[?h???????s?????????????", 0)
REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_DashTarget, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_DashTarget, true)

function DashTarget_Activate(ai, goal)
    ai:StartDash()
    local goalLife = goal:GetLife()
    local moveTarget = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local turnTarget = goal:GetParam(2)
    local guardStateId = goal:GetParam(3)
    local onGuardResult = goal:GetParam(4)
    local guardSuccessOnEnd = goal:GetParam(5)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, moveTarget, stopDist, turnTarget, false, guardStateId, onGuardResult, guardSuccessOnEnd)
end

function DashTarget_Terminate(ai, goal)
    ai:EndDash()
end

function DashTarget_Update(ai, goal, dT)
    return GOAL_RESULT_Continue
end

function DashTarget_Interupt(ai, goal)
    return false
end

