RegisterTableGoal(GOAL_NPC_WhiteGhost_Battle, "GOAL_NPC_WhiteGhost_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_WhiteGhost_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local random = ai:GetRandam_Int(1, 100)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f2_local5 = ai:IsSearchTarget(TARGET_ENE_0)
    local eventRequest = ai:GetEventRequest()
    local eventRequest_2 = ai:GetEventRequest(3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceLocal = ai:GetDist(TARGET_LOCALPLAYER)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    if ai:IsTargetWeakSoulCoin(TARGET_ENE_0) then
        probabilities[4] = 100
    elseif eventRequest == 10 then
        if distanceLocal <= 5 then
            probabilities[2] = 100
        else
            probabilities[3] = 100
        end
    elseif distanceLocal >= 70 then
        if f2_local5 == false then
            probabilities[1] = 100
        elseif distanceEnemy >= 25 then
            probabilities[1] = 100
        else
            probabilities[1] = 100
        end
    elseif distanceLocal >= 5 then
        if f2_local5 == false then
            probabilities[1] = 100
        elseif distanceEnemy >= 30 then
            probabilities[1] = 100
        else
            probabilities[4] = 100
        end
    elseif distanceLocal >= 2 then
        if f2_local5 == false then
            probabilities[5] = 100
        elseif distanceEnemy >= 45 then
            probabilities[5] = 100
        else
            probabilities[4] = 100
        end
    elseif f2_local5 == false then
        probabilities[2] = 100
    elseif distanceEnemy >= 15 then
        probabilities[2] = 100
    else
        probabilities[4] = 100
    end
    acts[1] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act01)
    acts[2] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act02)
    acts[3] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act03)
    acts[4] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act04)
    acts[5] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act05)
    acts[6] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act06)
    acts[7] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act07)
    acts[8] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act08)
    acts[9] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act09)
    acts[10] = REGIST_FUNC(ai, goal, GOAL_NPC_WhiteGhost_Battle_Act10)
    local actAfter = REGIST_FUNC(ai, goal, WhiteGhost_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

function GOAL_NPC_WhiteGhost_Battle_Act01(ai, goal, paramTbl)
    local distanceLocal = ai:GetDist(TARGET_LOCALPLAYER)
    if distanceLocal <= 4 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 2, TARGET_SELF, true, -1)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_LOCALPLAYER, -1, 0, 0)
    else
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_LOCALPLAYER, 2, TARGET_SELF, false, -1)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_LOCALPLAYER, -1, 0, 0)
    end
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act02(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2, TARGET_LOCALPLAYER, 999, TARGET_SELF, true, -1)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_SELF, -1, 0, 0)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act03(ai, goal, paramTbl)
    local f5_local0 = ai:GetStringIndexedNumber("NPC_PointFrontWall")
    local f5_local1 = POINT_EVENT
    ai:SetEventMoveTarget(f5_local0)
    if f5_local1 <= 0.3 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.3, 141, TARGET_SELF, -1, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, POINT_EVENT, 0.3, TARGET_SELF, false, -1)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_SELF, -1, 0, 0)
    end
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act04(ai, goal, paramTbl)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act05(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.3, 141, TARGET_SELF, -1, 0, 0)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act06(ai, goal, paramTbl)
    local f8_local0 = ai:GetStringIndexedNumber("NPC_PointFrontWall")
    local f8_local1 = POINT_EVENT
    ai:SetEventMoveTarget(f8_local0)
    if f8_local1 <= 0.3 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.3, 141, TARGET_SELF, -1, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, POINT_EVENT, 0.3, TARGET_SELF, false, -1)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 141, TARGET_SELF, -1, 0, 0)
    end
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act07(ai, goal, paramTbl)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act08(ai, goal, paramTbl)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act09(ai, goal, paramTbl)
    return 0
end

function GOAL_NPC_WhiteGhost_Battle_Act10(ai, goal, paramTbl)
    return 0
end

function WhiteGhost_ActAfter_AdjustSpace(ai, goal, paramTbl)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    return false
end

