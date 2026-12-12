function common13010_Logic(ai)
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
        COMMON_EasySetup3(ai)
    end
end

function common13010_Interupt(ai, goal)
end

