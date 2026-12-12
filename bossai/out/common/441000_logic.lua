function GiantGolem441000_Logic(ai)
    COMMON_Initialize(ai)
    if COMMON_EasySetup_Initial(ai) == false then
        if ai:IsValidPlatoon() == true then
            local f1_local0 = ai:GetPlatoonCommand()
            local f1_local1 = f1_local0:GetCommandNo()
            local distanceFormation = ai:GetDist(TARGET_TEAM_FORMATION)
            if f1_local1 == PLAN_PLATOON_COMMAND__STOP then
                if ai:HasSpecialEffectId(TARGET_SELF, 5020) == false then
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, -1, 3020, TARGET_ENE_0, 0, 0, 180, 180, 180)
                else
                    ai:AddTopGoal(GOAL_COMMON_Stay, 10, 0, TARGET_TEAM_FORMATION)
                end
            elseif distanceFormation < 1 then
                ai:AddTopGoal(GOAL_COMMON_Stay, 0.5, 0, TARGET_TEAM_FORMATION)
            else
                ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, 10, TARGET_TEAM_FORMATION, AI_DIR_TYPE_CENTER, 0.1, TARGET_SELF, true)
            end
        else
            ai:AddTopGoal(GOAL_COMMON_Stay, 0.5, 0, TARGET_SELF)
        end
    end
end

function GiantGolem441000_Interupt(ai, goal)
    local f2_local0 = ai:GetPlatoonCommand()
    local f2_local1 = f2_local0:GetCommandNo()
    local f2_local2 = 12
    isChangedOrder = ai:IsInterupt(INTERUPT_PlatoonAiOrder)
    if isChangedOrder and f2_local1 == f2_local2 then
        goal:ClearSubGoal()
        ai:Replaning()
    end
end

