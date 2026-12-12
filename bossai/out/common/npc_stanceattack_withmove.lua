REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcStanceAttack_WithMove, 0, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcStanceAttack_WithMove, 1, "???????{?^??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcStanceAttack_WithMove, 2, "???b?V?????????ûÐ??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcStanceAttack_WithMove, 3, "?U???O??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcStanceAttack_WithMove, 4, "????????????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcStanceAttack_WithMove, 5, "??U?????s?????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcStanceAttack_WithMove, 6, "???U?????s?????p?x", 0)

function NpcStanceAttackWithMove_Activate(ai, goal)
    if NpcStanceAttackWithMove_AddInnerGoal(ai, goal) == false then
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, attackTarget)
    end
end

function NpcStanceAttackWithMove_Update(ai, goal)
    local distTarget = goal:GetParam(0)
    if ai:GetDist(distTarget) <= 5 then
        return GOAL_RESULT_Failed
    end
    if goal:GetSubGoalNum() <= 0 and NpcStanceAttackWithMove_AddInnerGoal(ai, goal) == false then
        return GOAL_RESULT_Failed
    end
    return GOAL_RESULT_Continue
end

function NpcStanceAttackWithMove_Terminate(ai, goal)
end

function NpcStanceAttackWithMove_Interupt(ai, goal)
    return false
end

function NpcStanceAttackWithMove_AddInnerGoal(ai, goal)
    local distTarget = goal:GetParam(0)
    local animationId = goal:GetParam(1)
    local f5_local2 = goal:GetParam(2)
    local turnTime = goal:GetParam(3)
    if turnTime < 0 then
        turnTime = 1.5
    end
    local turnFaceAngle = goal:GetParam(4)
    local upAngleThreshold = goal:GetParam(5)
    local downAngleThreshold = goal:GetParam(6)
    local f5_local7 = false
    local f5_local8 = false
    local distance = ai:GetDist(distTarget)
    local f5_local10 = {}
    local f5_local11 = {AI_DIR_TYPE_F, AI_DIR_TYPE_B, AI_DIR_TYPE_L, AI_DIR_TYPE_R}
    if distance <= 5 then
        return false
    elseif distance <= 7 then
        f5_local10[1] = 0
        f5_local10[2] = 80
        f5_local10[3] = 10
        f5_local10[4] = 10
    elseif distance <= 10 then
        f5_local10[1] = 10
        f5_local10[2] = 10
        f5_local10[3] = 40
        f5_local10[4] = 40
    elseif distance <= 15 then
        f5_local10[1] = 80
        f5_local10[2] = 0
        f5_local10[3] = 10
        f5_local10[4] = 10
    else
        return false
    end
    if ai:GetExistMeshOnLineDist(TARGET_SELF, f5_local11[1], f5_local2 + 0.5) < f5_local2 then
        f5_local10[1] = 0
    end
    if ai:GetExistMeshOnLineDist(TARGET_SELF, f5_local11[2], f5_local2 + 0.5) < f5_local2 then
        f5_local10[2] = 0
    end
    if ai:GetExistMeshOnLineDist(TARGET_SELF, f5_local11[3], f5_local2 + 0.5) < f5_local2 then
        f5_local10[3] = 0
    end
    if ai:GetExistMeshOnLineDist(TARGET_SELF, f5_local11[4], f5_local2 + 0.5) < f5_local2 then
        f5_local10[4] = 0
    end
    local max = f5_local10[1] + f5_local10[2] + f5_local10[3] + f5_local10[4]
    if max <= 0 then
        return false
    end
    local random = ai:GetRandam_Int(1, max)
    local f5_local14 = NPC_ATK_L2Hold
    local f5_local15 = 1
    local f5_local16 = 0
    for f5_local17 = 1, 4, 1 do
        f5_local16 = f5_local16 + f5_local10[f5_local17]
        if random <= f5_local16 then
            MoveDir = f5_local11[f5_local17]
            f5_local17 = 4
        end
    end
    if MoveDir == AI_DIR_TYPE_F then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, distTarget, 0, distTarget, true, NPC_ATK_L2Hold, GUARD_GOAL_DESIRE_RET_Failed, false):SetLifeEndSuccess(true)
    elseif MoveDir == AI_DIR_TYPE_B then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2, distTarget, 999, distTarget, true, NPC_ATK_L2Hold, GUARD_GOAL_DESIRE_RET_Failed, false):SetLifeEndSuccess(true)
    elseif MoveDir == AI_DIR_TYPE_L then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 2, distTarget, false, 45, true, true, NPC_ATK_L2Hold, GUARD_GOAL_DESIRE_RET_Failed, false):SetLifeEndSuccess(true)
    else
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 2, distTarget, true, 45, true, true, NPC_ATK_L2Hold, GUARD_GOAL_DESIRE_RET_Failed, false):SetLifeEndSuccess(true)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, animationId, distTarget, 999, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold):SetLifeEndSuccess(true)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, NPC_ATK_L2Hold, distTarget, 999, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold):SetLifeEndSuccess(true)
    return true

end

