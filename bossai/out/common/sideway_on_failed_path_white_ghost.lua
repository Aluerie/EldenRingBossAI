REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SideWay_On_FailedPath_WhiteGhost, 0, "?p?X?`?F?b?N??u", 0)

function SideWayOnFailedPathWhiteGhost_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    goal:SetTimer(0, f1_local0)
    SideWayOnFailedPathWhiteGhost_AddInnerGoal(ai, goal)
end

function SideWayOnFailedPathWhiteGhost_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    if true == goal:IsFinishTimer(0) then
        local f2_local1 = ai:CheckDoesExistPath(TARGET_HOSTPLAYER, AI_DIR_TYPE_CENTER, 0)
        if true == f2_local1 then
            return GOAL_RESULT_Success
        else
            local f2_local2 = goal:GetParam(0)
            goal:SetTimer(0, f2_local2)
        end
    end
    if ai:IsBattleState() then
        return GOAL_RESULT_Success
    end
    if goal:GetSubGoalNum() <= 0 then
        SideWayOnFailedPathWhiteGhost_AddInnerGoal(ai, goal)
    end
    return f2_local0
end

function SideWayOnFailedPathWhiteGhost_Terminate(ai, goal)
end

function SideWayOnFailedPathWhiteGhost_Interupt(ai, goal)
    return false
end

function SideWayOnFailedPathWhiteGhost_AddInnerGoal(ai, goal)
    local f5_local0 = goal:GetParam(1)
    local walk = true
    if ai:GetRandam_Int(0, 9) == 0 and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_B, 2) then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, LeaveTime, TARGET_HOSTPLAYER, 9999, TARGET_HOSTPLAYER, walk, -1, GUARD_GOAL_DESIRE_RET_Continue, true):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    else
        local goalLife = ai:GetRandam_Float(2, 4)
        local goalLife_2 = ai:GetRandam_Float(0.5, 1.5)
        local f5_local4 = 2
        local angleToHost = ai:GetToTargetAngle(TARGET_HOSTPLAYER)
        local distToMesh = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 90 + angleToHost, f5_local4 + 2, AI_SPA_DIR_TYPE_TargetF)
        local distToMesh_2 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, -90 + angleToHost, f5_local4 + 2, AI_SPA_DIR_TYPE_TargetF)
        local f5_local8 = false
        local f5_local9 = false
        local right = 0
        if f5_local4 <= distToMesh then
            f5_local8 = true
        end
        if f5_local4 <= distToMesh_2 then
            f5_local9 = true
        end
        if f5_local8 == false and f5_local9 == false or f5_local8 == true and f5_local9 == true then
            right = ai:GetRandam_Int(0, 1)
        elseif f5_local8 == true then
            right = 1
        else
            right = 0
        end
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_HOSTPLAYER, right, ai:GetRandam_Int(30, 45), walk, true, -1, GUARD_GOAL_DESIRE_RET_Continue, true)
        goal:AddSubGoal(GOAL_COMMON_Wait, goalLife_2, TARGET_SELF)
    end
end

