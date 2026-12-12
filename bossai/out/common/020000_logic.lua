function PatrolLeader20000_Logic(ai)
    COMMON_Initialize(ai)
    ai:AddTopGoal(GOAL_COMMON_NonBattleAct, 10, 100, false, false, TARGET_SELF, 1)
end

function PatrolLeader20000_Interupt(ai, goal)
    return false
end

