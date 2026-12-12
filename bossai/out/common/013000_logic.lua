function common13000_Logic(ai)
    COMMON_Initialize(ai)
    if COMMON_EasySetup_Initial(ai) == false then
        local eventRequest = ai:GetEventRequest()
        local f1_local1 = ai:IsSearchTarget(TARGET_ENE_0)
        local currTargetingState = ai:GetCurrTargetType()
        local prevTargetingState = ai:GetPrevTargetState()
        if eventRequest == 100 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, true, -1)
        elseif eventRequest == 110 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, false, -1)
        elseif RideRequest(ai, 10, -1) then
            ai:AddTopGoal(GOAL_COMMON_Mount, 10, 1.2)
        else
            if ai:IsChangeState() then
                if ai:IsFindState() or ai:IsBattleState() then
                    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
                    local f1_local5 = 8
                    local f1_local6 = 30
                    local animationId = 3030
                    if distanceEnemy <= f1_local5 and ai:GetTimer(10) <= 0 then
                        ai:SetTimer(10, f1_local6)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, 0, 180, 0, 0)
                    end
                elseif ai:IsCautionState() or prevTargetingState == AI_TARGET_STATE__CAUTION then
                    local f1_local4 = 10
                    local animationId = 3031
                    if ai:GetTimer(11) <= 0 then
                        ai:SetTimer(11, f1_local4)
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 3), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                    else
                    end
                end
            end
            COMMON_EasySetup3(ai)
        end
    end
end

function common13000_Interupt(ai, goal)
end

