function NonActPatrolMember20010_Logic(ai)
    COMMON_Initialize(ai)
    if COMMON_EasySetup_Initial(ai) == false then
        if ai:IsValidPlatoon() == true then
            local f1_local0 = ai:GetPlatoonCommand()
            local f1_local1 = f1_local0:GetCommandNo()
            local distanceFormation = ai:GetDist(TARGET_TEAM_FORMATION)
            local animationId = 20000
            ai:SetEnableUsePath(true)
            if f1_local1 == PLAN_PLATOON_COMMAND__STOP or f1_local1 == PLAN_PLATOON_COMMAND__WAIT or f1_local1 == PLAN_PLATOON_COMMAND__PATROLEND then
                if ai:HasSpecialEffectId(TARGET_SELF, 11500) == false then
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_SELF, 0, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_Stay, 2, 0, TARGET_SELF)
                end
            elseif distanceFormation < 2 then
                ai:AddTopGoal(GOAL_COMMON_Stay, 0.5, 0, TARGET_SELF)
            elseif ai:HasSpecialEffectId(TARGET_SELF, 11501) then
                if ai:GetDist(TARGET_TEAM_LEADER) < 10 then
                    ai:AddTopGoal(GOAL_COMMON_Stay, 0.5, 0, TARGET_SELF)
                else
                    ai:SetEnableUsePath(false)
                    ai:AddTopGoal(GOAL_COMMON_ApproachSettingDirection, 0.3, TARGET_SELF, 0, TARGET_SELF, true, -1, AI_DIR_TYPE_F, 3)
                end
            else
                ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, 2, TARGET_TEAM_FORMATION, AI_DIR_TYPE_CENTER, 0.1, TARGET_SELF, true)
            end
        else
            ai:AddTopGoal(GOAL_COMMON_Wait, 20, TARGET_SELF)
        end
    end
end

function NonActPatrolMember20010_Interupt(ai, goal)
    if ai:IsValidPlatoon() == true then
        isChangedOrder = ai:IsInterupt(INTERUPT_PlatoonAiOrder)
        if isChangedOrder then
            goal:ClearSubGoal()
            ai:Replaning()
        end
    end
end

