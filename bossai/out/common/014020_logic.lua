function common14020_Logic(ai)
    COMMON_Initialize(ai)
    if COMMON_EasySetup_Initial(ai) == false then
        local random = ai:GetRandam_Int(1, 100)
        local eventRequest = ai:GetEventRequest()
        local f1_local2 = ai:IsSearchTarget(TARGET_ENE_0)
        ai:GetStringIndexedNumber("TimerStart_a")
        if ai:GetStringIndexedNumber("TimerStart_a") == 0 then
            ai:SetTimer(0, 100)
            ai:SetTimer(1, 30)
            ai:SetTimer(2, 30)
            ai:SetTimer(2, 30)
            ai:SetStringIndexedNumber("TimerStart_a", 1)
        end
        if ai:IsChangeState() and ai:IsCautionState() then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3031, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        end
        if ai:IsChangeState() and ai:IsSearchLowState() == false and ai:IsSearchHighState() == false and ai:IsCautionState() == false and ai:IsBattleState() == false and ai:GetNumber(6) == 1 then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3033, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            ai:SetNumber(6, 0)
        end
        if ai:IsFinishTimer(1) == true then
            if ai:IsBattleState() then
                ai:SetTimer(1, 30)
            else
                local distanceEnemy = ai:GetDist(TARGET_ENE_0)
                local random_2 = ai:GetRandam_Int(1, 100)
                if random_2 <= 40 and distanceEnemy <= 20 then
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3030, TARGET_SELF, 9999, 0, 0, 0, 0)
                    ai:SetTimer(1, 45)
                end
            end
        end
        if ai:IsFinishTimer(0) == true then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_SELF, DIST_Middle, 0, -1)
            ai:SetStringIndexedNumber("TimerStart_a", 0)
        end
        if ai:IsBattleState() then
            ai:SetTimer(0, 100)
            ai:SetTimer(2, 30)
        end
        if ai:IsFinishTimer(2) == true then
            ai:SetAIFixedMoveTargetSpecifyAngle(TARGET_LOCALPLAYER, 30, 1, AI_SPA_DIR_TYPE_TargetF)
            local f1_local3 = ai:GetDist(TARGET_LOCALPLAYER) - 10
            if random <= 50 then
                ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, 10, POINT_AI_FIXED_POS, AI_DIR_TYPE_CENTER, 15, POINT_AI_FIXED_POS, false)
            else
            end
            ai:SetTimer(2, 10)
        end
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

function common14020_Interupt(ai, goal)
end

