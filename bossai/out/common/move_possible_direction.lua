RegisterTableGoal(GOAL_COMMON_MoveToPossibleDirection, "MoveToPossibleDirection")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_MoveToPossibleDirection, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 0, "?õT?^?[?Q?b?g", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 1, "????^?[?Q?b?g", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 2, "??????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 3, "????????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 4, "?p?x????x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 5, "????m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 6, "?K?[?h????m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 7, "???B???•c??", 0)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local turnTarget = goal:GetParam(1)
    local f1_local2 = goal:GetParam(2)
    local f1_local3 = goal:GetParam(3)
    local f1_local4 = goal:GetParam(4)
    local f1_local5 = goal:GetParam(5)
    local f1_local6 = goal:GetParam(6)
    local stopDist = goal:GetParam(7)
    local f1_local8 = goal:GetParam(7)
    local angle = nil
    local spatialDirection = nil
    local f1_local11 = nil
    local f1_local12 = 10
    local f1_local13 = {}
    local f1_local14 = {}
    local f1_local15 = nil
    local f1_local16 = 1
    if target == TARGET_SELF then
        spatialDirection = AI_SPA_DIR_TYPE_TargetF
    else
        spatialDirection = AI_SPA_DIR_TYPE_TargetF
        f1_local8 = f1_local8 + ai:GetToTargetAngle(target)
    end
    for f1_local17 = 0, f1_local3, f1_local4 do
        for f1_local20 = 1, 2, 1 do
            if f1_local20 == 1 then
                angle = f1_local8 - 180 + f1_local17
            else
                angle = f1_local8 + 180 - f1_local17
            end
            f1_local16 = table.getn(f1_local13) + 1
            f1_local15 = math.floor(ai:GetExistMeshOnLineDistSpecifyAngle(target, angle, f1_local2 + 0.5, spatialDirection))
            if f1_local2 < f1_local15 then
                f1_local15 = f1_local2
            end
            for f1_local23 = 1, table.getn(f1_local13), 1 do
                if f1_local13[f1_local23] < f1_local15 then
                    f1_local16 = f1_local23
                    break
                end
            end
            table.insert(f1_local13, f1_local16, f1_local15)
            table.insert(f1_local14, f1_local16, angle)

        end
    end
    local f1_local17 = table.getn(f1_local14)
    local f1_local18 = false
    for walk = 1, f1_local17, 1 do
        if not ai:IsExistChrOnLineSpecifyAngle(target, f1_local14[walk], f1_local2, spatialDirection) then
            f1_local18 = true
            ai:SetAIFixedMoveTargetSpecifyAngle(target, f1_local14[walk], f1_local13[walk], spatialDirection)
            break
        end
    end
    if f1_local17 > 1 and not f1_local18 then
        f1_local18 = true
        ai:SetAIFixedMoveTargetSpecifyAngle(target, f1_local14[1], f1_local13[1], spatialDirection)
    end
    local walk = true
    local f1_local20 = false
    if ai:GetRandam_Int(0, 100) <= f1_local5 then
        walk = false
    end
    local guardStateId = -1
    if ai:GetRandam_Int(0, 100) <= f1_local6 then
        guardStateId = 9910
    end
    if ai:GetDist(target) < f1_local2 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goal:GetLife(), POINT_AI_FIXED_POS, stopDist, turnTarget, walk, guardStateId)
    end


end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

