function ProlificRenala203100_Logic(ai)
    COMMON_Initialize(ai)
    if COMMON_EasySetup_Initial(ai) == false then
        local eventRequest = ai:GetEventRequest()
        local f1_local1 = ai:IsSearchTarget(TARGET_ENE_0)
        if eventRequest == 100 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, true, -1)
        elseif eventRequest == 110 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_INITIAL, 0.5, TARGET_SELF, false, -1)
        elseif RideRequest(ai, 10, -1) then
            ai:AddTopGoal(GOAL_COMMON_Mount, 10, 1.2)
        elseif ai:GetHp(TARGET_HOSTPLAYER) == 0 then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 40, 20000, TARGET_HOSTPLAYER, 0, 5, 60, 0, 0)
        else
            COMMON_EasySetup3(ai)
        end
    end
end

function ProlificRenala203100_Interupt(ai, goal)
end

