function AutoTest1542_Logic(ai)
    ai:StartDash()
    ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, 5, POINT_AutoWalkAroundTest, AI_DIR_TYPE_CENTER, 1, TARGET_SELF, true)
end

function AutoTest1542_Interupt(ai, goal)
    if ai:DbgAutoRemo_IsWaitCommand() then
        goal:ClearSubGoal()
        local goaLife = ai:DbgAutoRemo_GetWaitCommandTime()
        ai:AddTopGoal(GOAL_COMMON_Wait, goaLife, TARGET_NONE, 0, 0, 0)
        ai:DbgAutoRemo_ResetWaitCommand()
        return true
    end
    return false
end

