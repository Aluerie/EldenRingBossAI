function Wyvern450010_Logic(ai)
    COMMON_Initialize(ai)
    local f1_local0 = GetCurrentTimeType(ai)
    if ai:IsChangeState() and ai:GetCurrTargetState() == AI_TARGET_STATE__NONE then
        ai:GetStringIndexedNumber("Wyvern450010_FistActDone")
    end
    if not ai:IsUseFlyRoute() and ai:IsChangeState() then
        local prevTargetingState = ai:GetPrevTargetState()
        if ai:IsBattleState() then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, DIST_NONE, 0, 90)
        elseif ai:IsSearchLowState() and prevTargetingState == AI_TARGET_STATE__NONE then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_SEARCH, DIST_NONE, 0, 90)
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
    if ai:IsBattleState() then
        ai:AddTopGoal(ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__battleGoalID), -1)
    elseif ai:IsSearchLowState() then
        ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
    elseif ai:IsCautionState() then
        ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
    elseif ai:GetStringIndexedNumber("Wyvern450010_FistActDone") ~= 1 then
        ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, -1, 3021, TARGET_SELF)
        ai:SetStringIndexedNumber("Wyvern450010_FistActDone", 1)
    else
        local stopDist = 2
        local moveLife = 10
        local walk = true
        local lookAroundAnimId = 3020
        local lookAroundLife = 18
        local lookAroundAmount = -1
        local lookAroundBeforeMove = false
        local resetMovementPoints = true
        ai:AddTopGoal(GOAL_COMMON_WalkAround_Anywhere, -1, stopDist, moveLife, walk, lookAroundAnimId, lookAroundLife, lookAroundAmount, lookAroundBeforeMove, resetMovementPoints)
    end
end

function Wyvern450010_Interupt(ai, goal)
    return false
end

