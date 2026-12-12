function UncoverTombNobleMan430000_Logic(ai)
    COMMON_Initialize(ai)
    if COMMON_EasySetup_Initial(ai) == false then
        local stopDist = ai:GetDist(TARGET_ENE_0)
        local eventRequest = ai:GetEventRequest()
        local f1_local2 = ai:IsSearchTarget(TARGET_ENE_0)
        local currTargetingState = ai:GetCurrTargetType()
        local prevTargetingState = ai:GetPrevTargetState()
        local f1_local5 = ai:GetPlatoonCommand()
        local f1_local6 = f1_local5:GetCommandNo()
        local f1_local7 = 9
        if ai:IsBattleState() == false and ai:IsCautionState() == false and ai:IsSearchLowState() == false and ai:IsSearchHighState() == false then
            ai:SetNumber(f1_local7, 0)
        end
        if eventRequest == 100 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, true, -1)
        elseif eventRequest == 110 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, false, -1)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 10293) == true then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3026, TARGET_ENE_0, 999, 0, 0, 0, 0)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 10111) == true then
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 4) then
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, 3002, TARGET_ENE_0, 999, 0, 0, 0, 0)
            elseif ai:IsBattleState() == false and ai:IsMemoryState() == false and ai:IsCautionState() == false and ai:IsFindState() == false and ai:IsSearchLowState() == false and ai:IsSearchHighState() == false then
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, 3002, TARGET_ENE_0, 999, 0, 0, 0, 0)
            else
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, 3001, TARGET_ENE_0, 999, 0, 0, 0, 0)
            end
        else
            if ai:IsChangeState() and ai:IsCautionState() then
                if ai:GetNumber(8) == 0 then
                    local f1_local8 = 10
                    local animationId = 3031
                    if ai:GetTimer(11) <= 0 and (stopDist >= 10 or ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 200)) then
                        ai:SetTimer(11, f1_local8)
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 3), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                    end
                else
                    local f1_local8 = 10
                    local animationId = 3031
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, ai:GetRandam_Float(4, 5.5), TARGET_ENE_0, 0, TARGET_SELF, true, -1):SetLifeEndSuccess(true)
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_SELF, 9999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_Wait, 3, TARGET_NONE, 0, 0, 0)
                    ai:SetNumber(8, 0)
                end
            else
            end
            COMMON_EasySetup3(ai)
        end
    end
end

function UncoverTombNobleMan430000_Interupt(ai, goal)
    local f2_local0 = ai:GetPlatoonCommand()
    local f2_local1 = f2_local0:GetCommandNo()
    local f2_local2 = 14
    isChangedOrder = ai:IsInterupt(INTERUPT_PlatoonAiOrder)
    if isChangedOrder and f2_local1 == f2_local2 then
        goal:ClearSubGoal()
        ai:Replaning()
    end
end

