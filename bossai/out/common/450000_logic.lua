function Wyvern450000_Logic(ai)
    COMMON_Initialize(ai)
    local prevTargetingState = ai:GetPrevTargetState()
    if COMMON_EasySetup_Initial(ai) == false then
        local f1_local1 = ai:GetMovePointNumber()
        local eventRequest = ai:GetEventRequest()
        local f1_local3 = ai:IsSearchTarget(TARGET_ENE_0)
        local random = ai:GetRandam_Int(1, 100)
        if eventRequest == 100 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, true, -1)
        elseif eventRequest == 110 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, false, -1)
        else
            if not ai:IsUseFlyRoute() and ai:IsChangeState() then
                local prevTargetingState_2 = ai:GetPrevTargetState()
                if ai:IsSearchLowState() and prevTargetingState_2 == AI_TARGET_STATE__NONE then
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_SEARCH, DIST_NONE, 0, 90)
                elseif ai:IsSearchHighState() and prevTargetingState_2 == AI_TARGET_STATE__SEARCH then
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 4, 3025, TARGET_SEARCH, DIST_NONE, 0, 90)
                    ai:SetTimer(2, 6)
                elseif ai:IsCautionState() and prevTargetingState_2 == AI_TARGET_STATE__NONE then
                    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3028, TARGET_ENE_0, DIST_None, 0, 90)
                    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3029, TARGET_ENE_0, DIST_None, 0, 90)
                    end
                elseif (prevTargetingState_2 == AI_TARGET_STATE__SEARCH or prevTargetingState_2 == AI_TARGET_STATE__SEARCH2) and ai:IsSearchLowState() == false and ai:IsSearchHighState() == false and ai:IsCautionState() == false and ai:IsBattleState() == false then
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, DIST_NONE, 0, 90)
                else
                    COMMON_EasySetup3(ai)
                end
                return
            end
            if ai:IsBattleState() == false and ai:IsSearchLowState() == false and ai:IsSearchHighState() == false and ai:IsCautionState() == false and ai:IsMemoryState() == false and ai:HasSpecialEffectId(TARGET_SELF, 10247) == false then
                if ai:GetNumber(5) == 0 and ai:GetAttackPassedTime(3023) >= 12 then
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, DIST_NONE, 0, 90)
                    ai:SetNumber(5, 1)
                    ai:SetTimer(1, 10)
                elseif ai:IsFinishTimer(1) then
                    local stopDist = -5
                    local moveLife = 10
                    local walk = true
                    local lookAroundAnimId = 3020
                    local lookAroundLife = 18
                    local lookAroundAmount = -1
                    local lookAroundBeforeMove = false
                    local resetMovementPoints = true
                    local waitWithLookAround = true
                    ai:AddTopGoal(GOAL_COMMON_WalkAround_Anywhere, -1, stopDist, moveLife, walk, lookAroundAnimId, lookAroundLife, lookAroundAmount, lookAroundBeforeMove, resetMovementPoints, waitWithLookAround)
                else
                    COMMON_EasySetup3(ai)
                end
            else
                COMMON_EasySetup3(ai)
            end
        end
    end
end

function Wyvern450000_Interupt(ai, goal)
    return false
end

