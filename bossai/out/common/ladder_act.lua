REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_LadderAct, true)

function _GetId(f1_arg0, f1_arg1)
    local f1_local0 = false
    if f1_arg1:IsNpcPlayer() or f1_arg1:IsLocalPlayer() then
        f1_local0 = true
    end
    local f1_local1 = f1_arg0
    if f1_local0 == true then
        if f1_arg0 == 7210 then
            f1_local1 = NPC_ATK_LadderUp
        elseif f1_arg0 == 7220 then
            f1_local1 = NPC_ATK_LadderDown
        end
    end
    return f1_local1
end

local f0_local0 = -1
local f0_local1 = 0
local f0_local2 = 1
local f0_local3 = 2
local f0_local4 = 3
local f0_local5 = 4
local f0_local6 = 5
local f0_local7 = 6
local f0_local8 = 7
local f0_local9 = 8
local f0_local10 = 9
local f0_local11 = 23
local f0_local12 = 7210
local f0_local13 = 7220
local f0_local14 = 7230

function LadderAct_Activate(ai, goal)
    local f2_local0 = goal:GetParam(0)
    local f2_local1 = goal:GetParam(1)
    local f2_local2 = goal:GetParam(2)
    local f2_local3 = f2_local2
    local f2_local4 = 0
    local f2_local5 = ai:CalcGetNearestLadderActDmyIdByLadder()
    if f2_local5 == 191 then
        f2_local4 = _GetId(7210, ai)
    else
        f2_local4 = _GetId(7220, ai)
    end
    local f2_local6 = ai:GetLadderActState(TARGET_SELF)
    if f2_local6 == f0_local0 then
        if ai:IsChrAroundLadderEdge(2, f2_local5) == false then
            local f2_local7 = ai:CanStartLadderAttach()
            if f2_local7 then
                goal:AddSubGoal(GOAL_COMMON_HoverAdjust, -1)
                goal:AddSubGoal(GOAL_COMMON_LadderMove, -1, 3000, TARGET_SELF, ai:GetLadderDirMove(TARGET_SELF))
            end
        else
            ai:RequestLadderWait()
            if f2_local5 == 192 then
            elseif f2_local5 == 191 then
            end
        end
    end
end

function LadderAct_Update(ai, goal)
    goal:AddLifeParentSubGoal(0.3)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function LadderAct_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_LadderAct, true)

function LadderAct_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_Damaged) then
        return false
    end
    return false
end

