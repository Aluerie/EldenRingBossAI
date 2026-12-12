REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WaypointAnimTrial, 0, "waypointAttribute", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_WaypointAnimTrial, 0, 0)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_WaypointAnimTrial, true)

function WaypointAnimTrial_Activate(ai, goal)
    local f1_local0 = goal:GetLife()
    local f1_local1 = goal:GetParam(0)
    ai:WaypointAnimTrial_PlayAnim(f1_local1)
end

function WaypointAnimTrial_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function WaypointAnimTrial_Terminate(ai, goal)
    ai:WaypointAnimTrial_ResetAnim()
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_WaypointAnimTrial, true)

function WaypointAnimTrial_Interupt(ai, goal)
    return false
end

