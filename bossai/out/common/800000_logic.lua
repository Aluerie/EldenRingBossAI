function Horse_800000_Logic(ai)
    if ai:IsSearchTarget(TARGET_LOCALPLAYER) == true then
        local distanceLocal = ai:GetDist(TARGET_LOCALPLAYER)
        local stopDist = 6
        local walk = false
        local guardStateId = -1
        if distanceLocal >= 30 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 15, TARGET_LOCALPLAYER, stopDist, TARGET_SELF, walk, guardStateId)
        else
            ai:AddTopGoal(GOAL_COMMON_Wait, 1, TARGET_NONE)
        end
    end
end

function Horse_800000_Interupt(ai, goal)
    return false
end

