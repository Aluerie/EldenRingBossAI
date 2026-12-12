RegisterTableGoal(GOAL_COMMON_MoveToMultiPoint, "GOAL_COMMON_MoveToMultiPoint")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_MoveToMultiPoint, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 0, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 1, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 3, "?K?[?h???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 4, "?|?C???g1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 5, "?|?C???g2", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 6, "?|?C???g3", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 7, "?|?C???g4", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 8, "?|?C???g5", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 9, "?|?C???g6", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 10, "?|?C???g7", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 11, "?|?C???g8", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 12, "?|?C???g9", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToMultiPoint, 13, "?|?C???g10", 0)

Goal.Activate = function (self, ai, goal)
    local f1_local0 = true
    for f1_local1 = 5, 13, 1 do
        if goal:GetParam(f1_local1) == nil or goal:GetParam(f1_local1) <= 0 then
            goal:SetNumber(0, f1_local1 - 1)
            f1_local0 = false
            break
        end
    end
    if f1_local0 == true then
        goal:SetNumber(0, 13)
    end
    local f1_local1 = 9999
    local f1_local2 = -1
    for f1_local3 = 4, goal:GetNumber(0) - 1, 1 do
        ai:SetEventMoveTarget(goal:GetParam(f1_local3))
        local distancePointEvent = ai:GetDist(POINT_EVENT)
        if distancePointEvent < f1_local1 then
            f1_local1 = distancePointEvent
            f1_local2 = f1_local3
        end
    end
    for f1_local3 = f1_local2, goal:GetNumber(0), 1 do
        goal:AddSubGoal(GOAL_COMMON_MoveToPoint, goal:GetLife(), goal:GetParam(f1_local3), goal:GetParam(0), goal:GetParam(1), goal:GetParam(2), goal:GetParam(3))
    end



end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        if ai:GetDist(goal:GetParam(goal:GetNumber(0))) <= goal:GetParam(0) then
            return GOAL_RESULT_Success
        else
            local f2_local0 = 9999
            local f2_local1 = -1
            for f2_local2 = 4, goal:GetNumber(0), 1 do
                ai:SetEventMoveTarget(goal:GetParam(f2_local2))
                local distancePointEvent = ai:GetDist(POINT_EVENT)
                if distancePointEvent < f2_local0 then
                    f2_local0 = distancePointEvent
                    f2_local1 = f2_local2
                end
            end
            for f2_local2 = f2_local1, goal:GetNumber(0), 1 do
                goal:AddSubGoal(GOAL_COMMON_MoveToPoint, goal:GetLife(), goal:GetParam(f2_local2), goal:GetParam(0), goal:GetParam(1), goal:GetParam(2), goal:GetParam(3))
            end

        end
    end
    return GOAL_RESULT_Continue
end

