function GodSkinFatherSlim356000_Logic(ai)
    COMMON_Initialize(ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 15502)
    if COMMON_EasySetup_Initial(ai) == false then
        local eventRequest = ai:GetEventRequest()
        local f1_local1 = ai:IsSearchTarget(TARGET_ENE_0)
        if eventRequest == 100 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, true, -1)
        elseif eventRequest == 110 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, false, -1)
        elseif RideRequest(ai, 10, -1) then
            ai:AddTopGoal(GOAL_COMMON_Mount, 10, 1.2)
        else
            COMMON_EasySetup3(ai)
        end
    end
end

function GodSkinFatherSlim356000_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:GetSpecialEffectActivateInterruptId(15502) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_ANIME_SLEEPING) == true then
        goal:ClearSubGoal()
        ai:AddTopGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 12002, TARGET_SELF, 999, 0, 0, 0, 0)
        return true
    end
    return false
end

