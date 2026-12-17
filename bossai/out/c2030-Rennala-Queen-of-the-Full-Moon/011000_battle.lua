function Nanimosinai11000Battle_Activate(ai, goal)
    goal:AddSubGoal(GOAL_COMMON_Wait, 5, TARGET_NONE, 0, 0, 0)
end

function Nanimosinai11000Battle_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function Nanimosinai11000Battle_Terminate(ai, goal)
end

function Nanimosinai11000Battle_Interupt(ai, goal)
    return false
end

