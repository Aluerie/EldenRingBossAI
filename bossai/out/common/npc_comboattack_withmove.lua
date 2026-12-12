REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 0, "?A?j??ID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 1, "?A?j??ID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 2, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 3, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 4, "???b?V???`?F?b?N???1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 5, "???b?V???`?F?b?N???2", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 6, "?R???{?i??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 7, "???b?V?????????ûÐ??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 8, "?U???O??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 9, "????????????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 10, "??U?????s?????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NpcComboAttack_WithMove, 11, "???U?????s?????p?x", 0)

function NpcComboAttackWithMove_Activate(ai, goal)
    goal:SetNumber(0, 0)
    if NpcComboAttackWithMove_AddInnerGoal(ai, goal) == 0 then
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, attackTarget)
    end
end

function NpcComboAttackWithMove_Update(ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        if goal:GetNumber(0) >= goal:GetParam(6) then
            return GOAL_RESULT_Success
        elseif NpcComboAttackWithMove_AddInnerGoal(ai, goal) == 0 then
            return GOAL_RESULT_Failed
        end
    end
    return GOAL_RESULT_Continue
end

function NpcComboAttackWithMove_Terminate(ai, goal)
end

function NpcComboAttackWithMove_Interupt(ai, goal)
    return false
end

function NpcComboAttackWithMove_AddInnerGoal(ai, goal)
    local f5_local0 = goal:GetParam(0)
    local f5_local1 = goal:GetParam(1)
    local target = goal:GetParam(2)
    local successDist = goal:GetParam(3)
    local directionFromTarget = goal:GetParam(4)
    local directionFromTarget_2 = goal:GetParam(5)
    local f5_local6 = goal:GetParam(6)
    local f5_local7 = goal:GetParam(7)
    local turnTime = goal:GetParam(8)
    if turnTime < 0 then
        turnTime = 1.5
    end
    local turnFaceAngle = goal:GetParam(9)
    local upAngleThreshold = goal:GetParam(10)
    local downAngleThreshold = goal:GetParam(11)
    local f5_local12 = false
    local f5_local13 = false
    local animationId = -1
    if directionFromTarget ~= -1 and f5_local7 <= ai:GetExistMeshOnLineDist(TARGET_SELF, directionFromTarget, f5_local7 + 0.5) then
        f5_local12 = true
    end
    if directionFromTarget_2 ~= -1 and f5_local7 <= ai:GetExistMeshOnLineDist(TARGET_SELF, directionFromTarget_2, f5_local7 + 0.5) then
        f5_local13 = true
    end
    if f5_local12 == true and f5_local13 == true then
        if ai:GetRandam_Int(0, 1) == 1 then
            animationId = f5_local0
        else
            animationId = f5_local1
        end
    elseif f5_local12 == true and f5_local13 == false then
        animationId = f5_local0
    elseif f5_local12 == false and f5_local13 == true then
        animationId = f5_local1
    else
        return 0
    end
    local number0 = goal:GetNumber(0)
    if number0 == 0 then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, animationId, target, successDist, turnTime, turnFaceAngle, upAngleThreshold, downAngleThreshold)
    elseif number0 == f5_local6 - 1 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId, target, successDist, upAngleThreshold, downAngleThreshold)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, animationId, target, successDist, upAngleThreshold, downAngleThreshold)
    end
    goal:SetNumber(0, number0 + 1)
    return 1
end

