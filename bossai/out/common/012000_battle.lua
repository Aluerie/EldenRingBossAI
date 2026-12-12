RegisterTableGoal(GOAL_CatapultDummy12000_Battle, "CatapultDummy12000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_CatapultDummy12000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local eventRequest = ai:GetEventRequest(0)
    if ai:HasSpecialEffectId(TARGET_SELF, 16600) then
        probabilities[1] = 100
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
    elseif eventRequest == AI_EVENT_CATAPULT_FIRE_MIDDLE_ENE then
        probabilities[1] = 0
        probabilities[2] = 100
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
    elseif eventRequest == AI_EVENT_CATAPULT_FIRE_MIDDLE_PC then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 100
        probabilities[4] = 0
        probabilities[5] = 0
    elseif eventRequest == AI_EVENT_CATAPULT_FIRE_LONG_ENE then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 100
        probabilities[5] = 0
    elseif eventRequest == AI_EVENT_CATAPULT_FIRE_LONG_PC then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 100
    else
        probabilities[1] = 100
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
    end
    acts[1] = REGIST_FUNC(ai, goal, CatapultDummy12000_Act01)
    acts[2] = REGIST_FUNC(ai, goal, CatapultDummy12000_Act02)
    acts[3] = REGIST_FUNC(ai, goal, CatapultDummy12000_Act03)
    acts[4] = REGIST_FUNC(ai, goal, CatapultDummy12000_Act04)
    acts[5] = REGIST_FUNC(ai, goal, CatapultDummy12000_Act05)
    local actAfter = REGIST_FUNC(ai, goal, CatapultDummy12000_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter)
end

function CatapultDummy12000_Act01(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function CatapultDummy12000_Act02(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 1.3, TARGET_ENE_0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, 9999, 0, 180, -1, -1)
    goal:AddSubGoal(GOAL_COMMON_Wait, 9999999, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function CatapultDummy12000_Act03(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 1.3, TARGET_ENE_0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, 9999, 0, 180, -1, -1)
    goal:AddSubGoal(GOAL_COMMON_Wait, 9999999, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function CatapultDummy12000_Act04(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 1.3, TARGET_ENE_0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3002, TARGET_ENE_0, 9999, 0, 180, -1, -1)
    goal:AddSubGoal(GOAL_COMMON_Wait, 9999999, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function CatapultDummy12000_Act05(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 1.3, TARGET_ENE_0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, 0, 180, -1, -1)
    goal:AddSubGoal(GOAL_COMMON_Wait, 9999999, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function CatapultDummy12000_ActAfter_AdjustSpace(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_CatapultDummy12000_AfterAttackAct, 10)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    return false
end

RegisterTableGoal(GOAL_CatapultDummy12000_AfterAttackAct, "CatapultDummy12000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_CatapultDummy12000_AfterAttackAct, true)

Goal.Activate = function (self, ai, goal)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

