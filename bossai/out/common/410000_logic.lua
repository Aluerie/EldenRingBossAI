function DemiHuman_SongsswordShield_410000_Logic(ai)
    COMMON_Initialize(ai)
    if COMMON_EasySetup_Initial(ai) == false then
        local eventRequest = ai:GetEventRequest()
        local f1_local1 = ai:IsSearchTarget(TARGET_ENE_0)
        local distanceInitial = ai:GetDist(POINT_INITIAL)
        local f1_local3 = GetCurrentTimeType(ai)
        local prevTargetingState = ai:GetPrevTargetState()
        local f1_local5 = ai:IsBattleState()
        if ai:HasSpecialEffectId(TARGET_SELF, 10555) == true then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, 3038, TARGET_SELF, 999, 0, 0, 0, 0)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 10554) == true then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3037, TARGET_ENE_0, 999, 0, 0, 0, 0)
        elseif f1_local3 == PLAN_TIME_TYPE_NIGHT or f1_local3 == PLAN_TIME_TYPE_MIDNIGHT then
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) == true then
                if ai:HasSpecialEffectId(TARGET_SELF, 10551) == true then
                    COMMON_EasySetup3(ai)
                elseif ai:HasSpecialEffectId(TARGET_SELF, 10551) == false then
                    if ai:IsBattleState() == true then
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 0.25), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, DIST_None, 0, 0)
                    else
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 2.5), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, DIST_None, 0, 0)
                    end
                end
            elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) == false then
                if ai:HasSpecialEffectId(TARGET_SELF, 10553) == true then
                    if ai:IsBattleState() == true or ai:IsSearchLowState() == true or ai:IsSearchHighState() == true or ai:IsCautionState() == true then
                        COMMON_EasySetup3(ai)
                    else
                        ai:AddTopGoal(GOAL_COMMON_WalkAround_Anywhere, -1, 2, 10, true, -1, 3, 1, false, false)
                    end
                elseif ai:HasSpecialEffectId(TARGET_SELF, 10551) == true then
                    if ai:IsBattleState() == true or ai:IsSearchLowState() == true or ai:IsSearchHighState() == true or ai:IsCautionState() == true then
                        COMMON_EasySetup3(ai)
                    else
                        ai:AddTopGoal(GOAL_COMMON_WalkAround_Anywhere, -1, 2, 10, true, -1, 3, 1, false, false)
                    end
                elseif ai:HasSpecialEffectId(TARGET_SELF, 10551) == false then
                    if ai:IsBattleState() == true then
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 0.25), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, DIST_None, 0, 0)
                    else
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 2.5), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, DIST_None, 0, 0)
                    end
                end
            end
        elseif f1_local3 == PLAN_TIME_TYPE_MORNING or f1_local3 == PLAN_TIME_TYPE_DAYTIME or f1_local3 == PLAN_TIME_TYPE_EVENING then
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) == true then
                if ai:HasSpecialEffectId(TARGET_SELF, 10551) == true then
                    if ai:IsBattleState() == true then
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 0.25), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, DIST_None, 0, 0)
                    else
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 2.5), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, DIST_None, 0, 0)
                    end
                elseif ai:HasSpecialEffectId(TARGET_SELF, 10551) == false then
                    COMMON_EasySetup3(ai)
                end
            elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) == false then
                if ai:HasSpecialEffectId(TARGET_SELF, 10551) == true then
                    if ai:IsBattleState() == true then
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 0.25), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, DIST_None, 0, 0)
                    else
                        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 2.5), TARGET_ENE_0, 0, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, DIST_None, 0, 0)
                    end
                elseif ai:HasSpecialEffectId(TARGET_SELF, 10551) == false then
                    COMMON_EasySetup3(ai)
                end
            end
        else
            COMMON_EasySetup3(ai)
        end
    end
end

function DemiHuman_SongsswordShield_410000_Interupt(ai, goal)
end

function DemiHuman_SongsswordShield_410000_NoneBattleCheck(f3_arg0)
    if f3_arg0:IsBattleState() == false and f3_arg0:IsCautionState() == false and f3_arg0:IsFindState() == false and f3_arg0:IsSearchLowState() == false and f3_arg0:IsSearchHighState() == false then
        return true
    else
        return false
    end
end

