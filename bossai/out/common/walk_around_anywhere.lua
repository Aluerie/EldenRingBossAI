REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 0, "?????????B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 1, "???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 3, "?????A?j????ID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 4, "?????A?j?????s??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 5, "????????????s???Z?b?g??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 6, "?????????A?j?????????????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 7, "???????|?C???g???????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround_Anywhere, 8, "?????A?j????S?[?????A?j???I????????", 0)

function WalkAroundAnywhere_Activate(ai, goal)
    local f1_local0 = goal:GetParam(6)
    if ai:GetStringIndexedNumber("COMMON_WAA__isPointCreated") == 0 then
        ai:BeginWalkAroundFree()
        ai:SetStringIndexedNumber("COMMON_WAA__isPointCreated", 1)
    end
    ai:ChangeWalkAroundFreePoint()
    if f1_local0 == 1 then
        goal:SetNumber(0, 1)
    else
        goal:SetNumber(0, 0)
    end
    WalkAroundAnyWhere_InnerGoal(ai, goal)
end

function WalkAroundAnywhere_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    local f2_local1 = goal:GetParam(5)
    if goal:GetSubGoalNum() <= 0 and (f2_local1 == -1 or goal:GetNumber(1) < f2_local1) then
        WalkAroundAnyWhere_InnerGoal(ai, goal)
    end
    return f2_local0
end

function WalkAroundAnywhere_Terminate(ai, goal)
end

function WalkAroundAnywhere_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        goal:ClearSubGoal()
        WalkAroundAnyWhere_InnerGoal(ai, goal)
        return true
    end
    return false
end

function WalkAroundAnyWhere_InnerGoal(ai, goal)
    local stopDist = goal:GetParam(0)
    local goalLife = goal:GetParam(1)
    local walk = goal:GetParam(2)
    local animationId = goal:GetParam(3)
    local goalLife_2 = goal:GetParam(4)
    local f5_local5 = goal:GetParam(5)
    local f5_local6 = goal:GetParam(7)
    local f5_local7 = goal:GetParam(8)
    local distTarget = POINT_WalkAroundPosition_Free
    local distance = ai:GetDist(distTarget)
    if goal:GetNumber(0) == 0 then
        goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goalLife, distTarget, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk):SetLifeEndSuccess(true)
        goal:SetNumber(0, 1)
    else
        if f5_local5 ~= -1 then
            goal:SetNumber(1, goal:GetNumber(1) + 1)
        end
        if animationId == -1 then
            goal:AddSubGoal(GOAL_COMMON_Wait, goalLife_2, TARGET_SELF, 0, 0, 0)
        elseif f5_local7 == 1 then
            goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, goalLife_2, animationId, TARGET_SELF)
        else
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, goalLife_2, animationId, TARGET_SELF, 9999, 0, -1)
        end
        goal:SetNumber(0, 0)
        if f5_local6 == 1 then
            ai:EndWalkAroundFree()
            ai:BeginWalkAroundFree()
        end
        ai:ChangeWalkAroundFreePoint()
    end
    return false
end

