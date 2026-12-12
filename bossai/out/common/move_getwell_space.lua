RegisterTableGoal(GOAL_COMMON_MoveGetwellSpace, "MoveGetwellSpace")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_MoveGetwellSpace, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 0, "???D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 1, "??????D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 2, "?E????D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 3, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 4, "???S?`?F?b?N????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 5, "????s??????????????", 0)

Goal.Activate = function (self, ai, goal)
    local f1_local0 = {}
    local f1_local1 = {}
    local f1_local2 = {AI_DIR_TYPE_B, AI_DIR_TYPE_L, AI_DIR_TYPE_R}
    local f1_local3 = {180, -90, 90}
    local f1_local4 = goal:GetParam(3)
    local maxDistance = goal:GetParam(4)
    local stopDist = goal:GetParam(5)
    local f1_local7 = goal:GetParam(6)
    for f1_local8 = 0, 2, 1 do
        if goal:GetParam(f1_local8) >= 0 then
            local f1_local11 = table.getn(f1_local0) + 1
            for f1_local12 = 1, f1_local11 - 1, 1 do
                if f1_local0[f1_local12] < goal:GetParam(f1_local8) then
                    f1_local11 = f1_local12
                    break
                end
            end
            table.insert(f1_local0, f1_local11, goal:GetParam(f1_local8))
            table.insert(f1_local1, f1_local11, f1_local8 + 1)

        end
    end
    for f1_local8 = 1, 2, 1 do
        for f1_local11 = 1, table.getn(f1_local0), 1 do
            local angle = f1_local2[f1_local1[f1_local11]]
            if ai:IsExistMeshOnLine(TARGET_SELF, angle, maxDistance) and (not ai:IsExistChrOnLineSpecifyAngle(TARGET_SELF, f1_local3[f1_local1[f1_local11]], maxDistance, AI_SPA_DIR_TYPE_TargetF) or f1_local8 == 2) then
                if angle == AI_DIR_TYPE_B then
                    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goal:GetLife(), TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
                elseif angle == AI_DIR_TYPE_L then
                    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goal:GetLife(), TARGET_ENE_0, 0, ai:GetRandam_Int(30, 45), true, true, -1)
                elseif angle == AI_DIR_TYPE_R then
                    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goal:GetLife(), TARGET_ENE_0, 1, ai:GetRandam_Int(30, 45), true, true, -1)
                end
                return
            end
        end
    end


end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        if goal:GetParam(5) then
            return GOAL_RESULT_Success
        else
            return GOAL_RESULT_Failed
        end
    end
    return GOAL_RESULT_Continue
end

