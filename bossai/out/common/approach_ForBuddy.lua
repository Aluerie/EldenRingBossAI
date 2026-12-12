REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachForBuddy, 0, "??]???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachForBuddy, 1, "?????u?????B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachForBuddy, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachForBuddy, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachForBuddy, 4, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachForBuddy, 5, "?????u???õT?p", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachForBuddy, 6, "?????u??p?x??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachForBuddy, 7, "?????u??????", 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ApproachForBuddy, true)

function ApproachForBuddy_Activate(ai, goal)
    local f1_local0 = goal:GetParam(7)
    ai:AddObserveAreaCustom(0, TARGET_HOSTPLAYER, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 180, 16)
    if ai:GetDist(TARGET_HOSTPLAYER) > f1_local0 + 4 then
        goal:SetNumber(0, 0)
    elseif ai:GetDist(TARGET_HOSTPLAYER) > f1_local0 + 2 then
        goal:SetNumber(0, 1)
    else
        goal:SetNumber(0, 2)
    end
    ApproachForBuddy_AddInnerGoal(ai, goal)
    if 0 < guardActionId then
        local distancetargetType = ai:GetDist(targetType)
        if distancetargetType > range then
            ai:DoEzAction(life_time, guardActionId)
        end
    end
end

function ApproachForBuddy_Update(ai, goal, dT)
    local distTarget = goal:GetParam(0)
    local f2_local1 = goal:GetParam(7)
    if goal:GetNumber(0) == 1 and ai:GetDist(distTarget) > f2_local1 + 4 then
        goal:SetNumber(0, 0)
        goal:ClearSubGoal()
        ApproachForBuddy_AddInnerGoal(ai, goal)
    end
    if goal:GetSubGoalNum() <= 0 then
        if goal:GetNumber(0) == 0 then
            goal:SetNumber(0, 1)
        elseif goal:GetNumber(0) == 1 then
            goal:SetNumber(0, 2)
        else
            return GOAL_RESULT_SUCCESS
        end
        ApproachForBuddy_AddInnerGoal(ai, goal)
    end
    return GOAL_RESULT_Continue
end

function ApproachForBuddy_Terminate(ai, goal)
    ai:DeleteObserve(0)
end

function ApproachForBuddy_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(0) then
        goal:ClearSubGoal()
        ai:Replaning()
        ai:DeleteObserve(0)
        return true
    end
    return false
end

function ApproachForBuddy_AddInnerGoal(ai, goal)
    local f5_local0 = goal:GetLife()
    local moveTarget = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local turnTarget = goal:GetParam(2)
    local walk = goal:GetParam(3)
    local guardStateId = goal:GetParam(4)
    local f5_local6 = goal:GetParam(5)
    local f5_local7 = goal:GetParam(6)
    local maxDistance = goal:GetParam(7)
    if goal:GetNumber(0) == 0 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, moveTarget, maxDistance + 2, turnTarget, walk, guardStateId)
    elseif goal:GetNumber(0) == 1 then
        local angle = ai:GetRandam_Int(f5_local6 - f5_local7, f5_local6 + f5_local7)
        local distToMesh = ai:GetExistMeshOnLineDistSpecifyAngle(moveTarget, angle, maxDistance, AI_SPA_DIR_TYPE_TargetF)
        ai:SetAIFixedMoveTargetSpecifyAngle(moveTarget, angle, distToMesh, AI_SPA_DIR_TYPE_TargetF)
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, POINT_AI_FIXED_POS, stopDist, turnTarget, true, guardStateId, -1, -1, AI_CALC_DIST_TYPE__XZ)
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF)
    end
end

