REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Fall_Asleep, 0, "????????????", 0)

function FallAsleep_Activate(ai, goal)
    local f1_local0 = goal:GetParamBool(0)
    local animationId = PLAN_ANIMEID_SLEEP_START
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_GUARD)
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_ANIME_SLEEPING) then
        goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_SELF, 0, 0, 0)
    elseif f1_local0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_SELF, 9999, 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_INIT_POSE, 1, TARGET_SELF, true, -1)
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 8), POINT_INIT_POSE)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, POINT_INIT_POSE, 9999, 5, 10, 0, 0)
    end
end

function FallAsleep_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    local f2_local1 = goal:GetParamBool(0)
    if f2_local1 == true and ai:HasSpecialEffectAttribute(TARGET_SELF, SP_EFFECT_TYPE_SLEEP) == false then
        return GOAL_RESULT_Failed
    end
    return f2_local0
end

function FallAsleep_Terminate(ai, goal)
end

function FallAsleep_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:GetSpecialEffectActivateInterruptId(PLAN_SP_EFFECT_NATURAL_SLEEP_GUARD) then
        goal:ClearSubGoal()
        ai:Replaning()
        return true
    end
    return false
end

