REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_Dismount, true)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Dismount, 0, 0)
local f0_local0 = 90010

function _GetRequestId_forDismount(f1_arg0, f1_arg1)
    local f1_local0 = f1_arg0
    if f1_arg1:IsNpcPlayer() == true and f1_arg0 == f0_local0 then
        f1_local0 = NPC_ATK_RideDismount
    end
    return f1_local0
end

function Dismount_Activate(ai, goal)
    local f2_local0 = goal:GetLife()
    local f2_local1 = f0_local0
    local f2_local2 = 2
    goal:SetTimer(0, f2_local2)
    goal:SetTimer(1, 5)
    ai:SetAttackRequest(_GetRequestId_forDismount(f2_local1, ai))
end

function Dismount_Update(ai, goal)
    local f3_local0 = f0_local0
    if ai:IsRiding(TARGET_SELF) == false then
        return GOAL_RESULT_Success
    end
    if goal:GetTimer(1) <= 0 then
        ai:SetTimer(12, 900)
        return GOAL_RESULT_Failed
    end
    if ai:IsEnableComboAttack() then
        return GOAL_RESULT_Success
    elseif ai:IsEnableCancelMove() then
        return GOAL_RESULT_Success
    elseif ai:IsEnableCancelAttack() then
        return GOAL_RESULT_Success
    elseif ai:IsFinishAttack_CheckAttackNo(_GetRequestId_forDismount(f3_local0, ai)) then
        return GOAL_RESULT_Success
    end
    if ai:IsStartAttack_CheckAttackNo(_GetRequestId_forDismount(f3_local0, ai)) then
        if goal:IsFinishTimer(0) then
        else
            ai:SetAttackRequest(_GetRequestId_forDismount(f3_local0, ai))
        end
    else
        ai:SetAttackRequest(_GetRequestId_forDismount(f3_local0, ai))
    end
    return GOAL_RESULT_Continue
end

function Dismount_Terminate(ai, goal)
end

function Dismount_Interupt(ai, goal)
    return false
end

