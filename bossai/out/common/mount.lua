REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Mount, 0, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Mount, 1, "?????????????N?[???^?C???b??", 0)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_Mount, true)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Mount, 0, 0)
local f0_local0 = 90000

function _GetRequestId_forMount(f1_arg0, f1_arg1)
    local f1_local0 = f1_arg0
    if f1_arg1:IsNpcPlayer() == true and f1_arg0 == f0_local0 then
        f1_local0 = NPC_ATK_RideMount
    end
    return f1_local0
end

function _GetCoolTime_forMount(f2_arg0, f2_arg1)
    local f2_local0 = 300
    if f2_arg1:GetParam(1) ~= nil and f2_arg1:GetParam(1) > 0 then
        f2_local0 = f2_arg1:GetParam(1)
    end
    return f2_local0
end

function Mount_Activate(ai, goal)
    if ai:IsRiding(TARGET_SELF) then
        goal:SetNumber(0, -1)
        return
    end
    local f3_local0 = ai:IsSearchTarget(TARGET_RIDE_0)
    if f3_local0 == false and ai:ReserveRide(10) == true then
        f3_local0 = ai:IsSearchTarget(TARGET_RIDE_0)
    end
    if f3_local0 == true then
        local goalLife = goal:GetLife()
        local target = TARGET_RIDE_0
        local stopDist = goal:GetParam(0)
        local turnTarget = TARGET_SELF
        local maxDistance = 0
        local directionFromTarget = AI_DIR_TYPE_CENTER
        if ai:HasSpecialEffectId(target, 5210) then
            maxDistance = 2
            directionFromTarget = AI_DIR_TYPE_B
            stopDist = 0.5
        elseif ai:HasSpecialEffectId(target, 5211) then
            maxDistance = 1.5
            directionFromTarget = AI_DIR_TYPE_B
            stopDist = 0.5
        elseif ai:HasSpecialEffectId(target, 5212) then
            maxDistance = 3
            directionFromTarget = AI_DIR_TYPE_B
            stopDist = 0.5
        elseif ai:HasSpecialEffectId(target, 5213) then
            maxDistance = 1
            directionFromTarget = AI_DIR_TYPE_B
            stopDist = 0.5
        end
        if ai:HasSpecialEffectId(TARGET_SELF, 5225) then
            maxDistance = 1.5
            directionFromTarget = AI_DIR_TYPE_B
            stopDist = 0.5
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5226) then
            maxDistance = 1.5
            directionFromTarget = AI_DIR_TYPE_R
            stopDist = 0.5
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5227) then
            maxDistance = 1.5
            directionFromTarget = AI_DIR_TYPE_L
            stopDist = 0.5
        end
        local distToMesh = ai:GetExistMeshOnLineDistEx(target, directionFromTarget, maxDistance, 1, 0)
        if distToMesh < maxDistance then
            ai:SetTimer(13, _GetCoolTime_forMount(ai, goal))
            goal:SetNumber(0, -1)
        else
            goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife, target, stopDist, turnTarget, false, -1, directionFromTarget, maxDistance)
            goal:AddSubGoal(GOAL_COMMON_MountSub, 4)
            goal:SetNumber(0, 0)
        end
    else
        goal:SetNumber(0, -1)
    end
end

function Mount_Update(ai, goal)
    local number0 = goal:GetNumber(0)
    if goal:GetLife() <= 0 and ai:IsRiding(TARGET_SELF) == false then
        ai:SetTimer(13, _GetCoolTime_forMount(ai, goal))
        return GOAL_RESULT_Failed
    end
    if number0 == 0 then
        if goal:GetSubGoalNum() <= 0 then
            local f4_local1 = goal:GetLastSubGoalResult()
            if f4_local1 == GOAL_RESULT_Success then
                return GOAL_RESULT_Success
            else
                return GOAL_RESULT_Failed
            end
        end
    else
        return GOAL_RESULT_Failed
    end
    return GOAL_RESULT_Continue
end

function Mount_Terminate(ai, goal)
end

function Mount_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        goal:ClearSubGoal()
        ai:SetTimer(13, _GetCoolTime_forMount(ai, goal))
        return true
    end
    return false
end

REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_MountSub, true)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_MountSub, 0, 0)

function MountSub_Activate(ai, goal)
    local f7_local0 = goal:GetLife()
    ai:ClearMoveRequest()
    ai:TurnTo(TARGET_RIDE_0)
    ai:SetAttackRequest(_GetRequestId_forMount(f0_local0, ai))
end

function MountSub_Update(ai, goal)
    if goal:GetLife() <= 0 and ai:IsRiding(TARGET_SELF) == false then
        ai:SetTimer(13, _GetCoolTime_forMount(ai, goal))
        return GOAL_RESULT_Failed
    end
    if ai:IsEnableComboAttack() then
        return GOAL_RESULT_Success
    elseif ai:IsEnableCancelMove() then
        return GOAL_RESULT_Success
    elseif ai:IsEnableCancelAttack() then
        return GOAL_RESULT_Success
    elseif ai:IsFinishAttack_CheckAttackNo(_GetRequestId_forMount(f0_local0, ai)) then
        return GOAL_RESULT_Success
    end
    if ai:IsStartAttack_CheckAttackNo(_GetRequestId_forMount(f0_local0, ai)) == false then
        ai:SetAttackRequest(_GetRequestId_forMount(f0_local0, ai))
    end
    return GOAL_RESULT_Continue
end

function MountSub_Terminate(ai, goal)
end

function MountSub_Interupt(ai, goal)
    return false
end

