function common14500_Logic(ai)
    COMMON_Initialize(ai)
    if not ai:IsUseFlyRoute() and ai:IsChangeState() then
        local prevTargetingState = ai:GetPrevTargetState()
        if ai:IsBattleState() then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, DIST_NONE, 0, 90)
        elseif ai:IsSearchLowState() and prevTargetingState == AI_TARGET_STATE__NONE then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_SEARCH, DIST_NONE, 0, 90)
        elseif ai:IsSearchHighState() and prevTargetingState == AI_TARGET_STATE__SEARCH then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 4, 3025, TARGET_SEARCH, DIST_NONE, 0, 90)
            ai:SetTimer(2, 6)
        elseif ai:IsCautionState() and prevTargetingState == AI_TARGET_STATE__NONE then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3028, TARGET_ENE_0, DIST_None, 0, 90)
            elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3029, TARGET_ENE_0, DIST_None, 0, 90)
            end
        elseif (prevTargetingState == AI_TARGET_STATE__SEARCH or prevTargetingState == AI_TARGET_STATE__SEARCH2) and ai:IsSearchLowState() == false and ai:IsSearchHighState() == false and ai:IsCautionState() == false and ai:IsBattleState() == false then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, DIST_NONE, 0, 90)
        end
    end
    if not ai:IsUseFlyRoute() then
        if ai:IsBattleState() then
            ai:AddTopGoal(ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__battleGoalID), -1)
            ai:SetNumber(5, 0)
        elseif ai:IsSearchLowState() then
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
            ai:SetNumber(5, 0)
        elseif ai:IsSearchHighState() then
            if ai:IsFinishTimer(2) and ai:GetRandam_Int(1, 100) < 20 and ai:GetAttackPassedTime(3027) >= 20 then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 9, 3027, TARGET_SEARCH, DIST_NONE, 0, -1)
            else
                ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, 1, TARGET_SEARCH, AI_DIR_TYPE_CENTER, 1, TARGET_SELF, true)
            end
            ai:SetNumber(5, 0)
        elseif ai:IsCautionState() then
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
            ai:SetNumber(5, 0)
        elseif ai:GetNumber(5) == 0 and ai:GetAttackPassedTime(3023) >= 12 then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, DIST_NONE, 0, 90)
            ai:SetNumber(5, 1)
            ai:SetTimer(1, 10)
        elseif ai:IsFinishTimer(1) then
            ai:AddTopGoal(GOAL_COMMON_WalkAround_Anywhere, -1)
        else
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
        end
    end
end

function common14500_Interupt(ai, goal)
end

