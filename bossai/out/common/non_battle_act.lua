REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 0, "?G????????ûÐ???ym?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 1, "?G??????I???H", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 2, "????H", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 3, "????yTYPE?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 4, "????????????ym?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 5, "??@???S?[??", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_NonBattleAct, 0.1, 0.2)

function _IsWalk_ForNonBattleAct(ai, f1_arg1)
    local f1_local0 = 1
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_SPIRIT_CANDLE) then
        if ai:HasSpecialEffectAttribute(TARGET_SELF, SP_EFFECT_TYPE_HIDDEN) then
            f1_local0 = 0
        else
            f1_local0 = 1
        end
        return f1_local0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5000) then
        f1_local0 = 0
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5004) then
        if ai:IsRiding(TARGET_SELF) then
            f1_local0 = 0
        else
            f1_local0 = 1
        end
    elseif f1_arg1:GetParam(2) == 0 then
        f1_local0 = 1
    else
        f1_local0 = 0
    end
    return f1_local0
end

function NonBattleAct_Activate(ai, goal)
    local walk = true
    if _IsWalk_ForNonBattleAct(ai, goal) == 0 then
        walk = false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5011) then
        goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, TARGET_SELF)
    elseif ai:GetStringIndexedNumber("NonBattleAct_FailedPathMove") > 0 then
        local f2_local1 = ai:GetActTypeOnNonBattleFailedPathEnd()
        ai:SetStringIndexedNumber("NonBattleAct_FailedPathMove", 0)
        if AI_FAILED_PATH_NONBTL_ACT_TYPE__STAY == f2_local1 then
            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, TARGET_SELF)
        elseif AI_FAILED_PATH_NONBTL_ACT_TYPE__WALK_AROUND == f2_local1 then
            goal:AddSubGoal(GOAL_COMMON_WalkAround, -1, 0.5, walk)
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) then
        local f2_local1 = ai:GetPlatoonCommand()
        local f2_local2 = f2_local1:GetCommandNo()
        local f2_local3 = ai:GetBuddyFollowType()
        if ai:GetTeamDefeatEntityId() > 0 and ai:IsExistTargetTeamDefeat() == false then
            local animationId = 1840
            if ai:IsNpcPlayer() == true then
                animationId = NPC_ATK_BuddyReturn
            end
            ai:NotifyBuddyUnsummon()
            goal:AddSubGoal(GOAL_COMMON_Wait, 1.5, TARGET_SELF)
            goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, -1, animationId, TARGET_SELF)
        elseif f2_local3 == PLAN_BUDDYFOLLOWTYPE_NOFOLLOW_WAIT then
            goal:AddSubGoal(GOAL_COMMON_Wait, 1.5, TARGET_SELF)
        elseif f2_local3 == PLAN_BUDDYFOLLOWTYPE_NOFOLLOW_WALKAROUND or ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_AGGRESSIVE) or ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_AGGRESSIVE_DEMIHUMAN) then
            goal:AddSubGoal(GOAL_COMMON_WalkAround_Anywhere, goal:GetLife(), 2, 10, true, -1, ai:GetRandam_Float(4, 8), -1, false, false, false)
        else
            local distanceHost = ai:GetDist(TARGET_HOSTPLAYER)
            local f2_local5 = TARGET_HOSTPLAYER
            local walk_2 = false
            local searchAngleStart = 45
            local needsApproachDist = 3
            local f2_local9 = 1.5
            if ai:IsBattleState() then
                f2_local5 = TARGET_ENE_0
            end
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_WALK_FOLLOW) then
                walk_2 = true
            end
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_REAR_FOLLOW) then
                needsApproachDist = 1.5
                searchAngleStart = 135
                f2_local9 = 1
            end
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_FLY_FOLLOW) then
                needsApproachDist = 5.5
                searchAngleStart = 60
                f2_local9 = 0.3
            end
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_NO_FOLLOW) then
                goal:AddSubGoal(GOAL_COMMON_Wait, 10, TARGET_SELF)
                return true
            end
            if distanceHost < 0.5 then
                goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(1.5, 2.5), TARGET_SELF)
                goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 10, TARGET_HOSTPLAYER, 1, TARGET_SELF, true, -1, AI_DIR_TYPE_ToB, 4)
            else
                goal:AddSubGoal(GOAL_COMMON_ApproachForBuddy, 30, TARGET_HOSTPLAYER, 2, TARGET_SELF, walk_2, -1, searchAngleStart, 15, needsApproachDist)
            end
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_STRAGGLER_DEACT) then
        goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF)
    elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_STRAGGLER_ACT) or ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_STRAGGLER_ACT_HOSTILE) then
        local f2_local1 = 15
        if f2_local1 <= ai:GetDist(POINT_StragglerAfterDefeat) then
            local random = ai:GetRandam_Int(0, 5)
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_StragglerAfterDefeat, f2_local1 - random, TARGET_SELF, true, -1)
        else
            goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF)
        end
    elseif ai:IsValidPlatoon() == true and ai:IsPlatoonLeader() == false then
        local f2_local1 = ai:GetPlatoonCommand()
        local f2_local2 = f2_local1:GetCommandNo()
        local distanceFormation = ai:GetDist(TARGET_TEAM_FORMATION)
        local stopDist = 1
        if f2_local2 == PLAN_PLATOON_COMMAND__MOVE or f2_local2 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR or f2_local2 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR_RESET then
            local f2_local5 = f2_local1:GetParam(0)
            local f2_local6 = f2_local1:GetParam(1)
            if ai:IsSearchTarget(TARGET_ENE_0) then
                local forceBattleGoalOnHit = goal:GetParam(6)
                goal:AddSubGoal(GOAL_COMMON_BackToHome, goal:GetLife(), 0, forceBattleGoalOnHit, 0, 0, TARGET_TEAM_FORMATION)
            elseif ai:GetStringIndexedNumber("COMMON_PatrolBehavior_DoneAct") ~= 1 and COMMON_PatrolBehavior(ai, goal, f2_local5, f2_local6) then
                ai:SetStringIndexedNumber("COMMON_PatrolBehavior_DoneAct", 1)
            elseif distanceFormation < stopDist then
                goal:AddSubGoal(GOAL_COMMON_Stay, 0.5, 0, TARGET_SELF)
            else
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), TARGET_TEAM_FORMATION, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk)
            end
        elseif f2_local2 == PLAN_PLATOON_COMMAND__DEF then
            if distanceFormation < stopDist then
                goal:AddSubGoal(GOAL_COMMON_Stay, 0.5, 0, TARGET_SELF)
            else
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), TARGET_TEAM_FORMATION, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk)
            end
        elseif f2_local2 == PLAN_PLATOON_COMMAND__RUN then
            goal:AddSubGoal(GOAL_COMMON_LeaveTargetToPathEnd, -1, TARGET_TEAM_LEADER, 80, TARGET_SELF, false, -1, GOAL_RESULT_Continue, false, 2)
            goal:AddSubGoal(GOAL_COMMON_Stay, 10, 0, TARGET_TEAM_LEADER)
        elseif f2_local2 == PLAN_PLATOON_COMMAND__PATROLEND or f2_local2 == PLAN_PLATOON_COMMAND__PATROLEND_WITHWALKAROUND or f2_local2 == PLAN_PLATOON_COMMAND__STOPEND or f2_local2 == PLAN_PLATOON_COMMAND__STOPEND_WITHWALKAROUND then
            local distanceTARGET_TEAM_MEMBER_3 = ai:GetDist(TARGET_TEAM_MEMBER_3)
            if distanceTARGET_TEAM_MEMBER_3 < 35 then
                if f2_local2 == PLAN_PLATOON_COMMAND__PATROLEND_WITHWALKAROUND or f2_local2 == PLAN_PLATOON_COMMAND__STOPEND_WITHWALKAROUND then
                    if ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__caravanRole) == 1 then
                        local f2_local6 = ai:GetToTargetAngle(TARGET_TEAM_MEMBER_3) - 180
                        ai:SetAIFixedMoveTargetSpecifyAngle(TARGET_SELF, f2_local6, 10, AI_SPA_DIR_TYPE_TargetF)
                        goal:AddSubGoal(GOAL_COMMON_Stay, 3, 5, POINT_AI_FIXED_POS)
                    else
                        goal:AddSubGoal(GOAL_COMMON_WalkAround_Anywhere, -1, -1, 10, true, -1, -1, -1, false, false, false)
                    end
                else
                    goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_SELF)
                end
            else
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_TEAM_MEMBER_3, ai:GetRandam_Float(15, 35), TARGET_SELF, true, -1)
            end
        elseif f2_local2 == PLAN_PLATOON_COMMAND__STOP and ai:HasSpecialEffectId(TARGET_SELF, 5551) then
            if distanceFormation < 5 then
                goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_SELF)
            else
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), TARGET_TEAM_FORMATION, AI_DIR_TYPE_CENTER, 5, TARGET_SELF, true)
            end
        else
            NonBattleAct_Common(ai, goal)
        end
    elseif ai:IsValidPlatoon() == true and ai:IsPlatoonLeader() == true then
        local f2_local1 = ai:GetPlatoonCommand()
        local f2_local2 = f2_local1:GetCommandNo()
        if f2_local2 == PLAN_PLATOON_COMMAND__WAIT or f2_local2 == PLAN_PLATOON_COMMAND__PATROLEND then
            goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF)
        else
            NonBattleAct_Common(ai, goal)
        end
    else
        NonBattleAct_Common(ai, goal)
    end
end

function NonBattleAct_Common(ai, goal)
    local f3_local0 = ai:GetMovePointNumber()
    local walk = true
    if _IsWalk_ForNonBattleAct(ai, goal) == 0 then
        walk = false
    end
    if f3_local0 >= 0 then
        if ai:GetFlyRouteState() ~= AI_FLY_ROUTE_STATE_NOT_USE_FLY_ROUTE then
            local distanceMovePoint = ai:GetDist(POINT_MOVE_POINT)
            ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
            if ai:GetFlyRouteState() == AI_FLY_ROUTE_STATE_ON_GROUND then
                local stopDist = 2
                local moveLife = 10
                local walk_2 = true
                local lookAroundAnimId = 3020
                local lookAroundLife = 18
                local lookAroundAmount = -1
                local lookAroundBeforeMove = false
                local resetMovementPoints = true
                goal:AddSubGoal(GOAL_COMMON_WalkAround_Anywhere, -1, stopDist, moveLife, walk_2, lookAroundAnimId, lookAroundLife, lookAroundAmount, lookAroundBeforeMove, resetMovementPoints)
            elseif ai:GetFlyRouteState() == AI_FLY_ROUTE_STATE_ON_GROUND_TAKEOFF_REQUESTED then
                if distanceMovePoint < 2 then
                    goal:AddSubGoal(GOAL_COMMON_Turn, 5, POINT_FlyRoute_CruiseBoundary, 0)
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20008, POINT_FlyRoute_CruiseBoundary, 0, 0, 0, 0, 0)
                else
                    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhereSmooth, goal:GetLife(), POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, 0, TARGET_SELF, false)
                end
            else
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhereSmoothFly, goal:GetLife(), POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, 0, TARGET_SELF, false, 0, 45)
            end
        elseif ai:IsSearchTarget(TARGET_ENE_0) and ai:GetStringIndexedNumber("NeglectTarget") == 0 then
            local forceBattleGoalOnHit = goal:GetParam(6)
            goal:AddSubGoal(GOAL_COMMON_BackToHome, goal:GetLife(), 0, forceBattleGoalOnHit, 0, 0)
        elseif ai:GetStringIndexedNumber("COMMON_PatrolBehavior_DoneAct") ~= 1 and COMMON_PatrolBehavior(ai, goal) then
            ai:SetStringIndexedNumber("COMMON_PatrolBehavior_DoneAct", 1)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5003) and ai:IsNpcPlayer() then
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goal:GetLife(), POINT_MOVE_POINT, 0, TARGET_SELF, false, NPC_ATK_DashHold)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5001) or ai:GetMovePointActionId(f3_local0) ~= -1 and ai:IsPlatoonLeader() == false then
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, 0, TARGET_SELF, walk)
        else
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhereSmooth, goal:GetLife(), POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, 0, TARGET_SELF, walk)
        end
    elseif ai:GetMovePointType() == 6 then
        local forceBattleGoalOnHit = goal:GetParam(6)
        if ai:GetMovePointEffectRange() >= 12 then
            goal:AddSubGoal(GOAL_COMMON_BackToHome, goal:GetLife(), 0, forceBattleGoalOnHit, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_WalkAround, -1, 0.5, walk)
        end
    else
        local f3_local2 = ai:GetMovePointEffectRange()
        local turnTarget = goal:GetParam(3)
        local f3_local4 = goal:GetParam(4)
        if f3_local4 == 0 then
            f3_local4 = 2
        end
        if ai:GetStringIndexedNumber("COMMON_PatrolBehavior_DoneAct") ~= 1 and COMMON_PatrolBehavior(ai, goal) then
            ai:SetStringIndexedNumber("COMMON_PatrolBehavior_DoneAct", 1)
        elseif f3_local4 < f3_local2 and ai:IsGotHome() == false then
            local forceBattleGoalOnHit = goal:GetParam(6)
            goal:AddSubGoal(GOAL_COMMON_BackToHome, goal:GetLife(), 0, forceBattleGoalOnHit, 0, 0)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 11710) then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3020, TARGET_NONE)
        elseif goal:IsExistParam(5) and goal:GetParam(5) ~= 0 then
            local goalId = goal:GetParam(5)
            if goalId > 0 then
                goal:AddSubGoal(goalId, goal:GetLife())
            else
                goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, turnTarget)
            end
        elseif ai:IsUpdateFirstAnimation() == true then
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_INITIAL_STANDBY) == false then
                if ai:IsBattleState() or ai:IsSearchHighState() or ai:IsSearchLowState() or ai:IsCautionState() then
                    goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, turnTarget)
                elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_RETURN_INITIAL_STANDBY) then
                    goal:AddSubGoal(GOAL_COMMON_Turn, 2, POINT_INIT_POSE, 0, -1, GUARD_GOAL_DESIRE_RET_Continue, true)
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, ai:GetInitStayId() + 1050, TARGET_SELF, 0, 0, 0, 0, 0)
                else
                    local f3_local5 = 9
                    for f3_local6 = 0, f3_local5, 1 do
                        if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_RETURN_INITIAL_STANDBY_WITHANIM + f3_local6) then
                            goal:AddSubGoal(GOAL_COMMON_Turn, 2, POINT_INIT_POSE, 0, -1, GUARD_GOAL_DESIRE_RET_Continue, true)
                            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, PLAN_ANIMEID_RETURN_INITIAL_STANBY + f3_local6, TARGET_SELF, 0, 0, 0, 0, 0)
                            break
                        end
                        if f3_local6 == f3_local5 then
                            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, turnTarget)
                        end
                    end
                end
            else
                goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, TARGET_SELF)
            end
        else
            goal:AddSubGoal(GOAL_COMMON_Stay, 0.1, 0, TARGET_SELF)
        end
    end
end

function NonBattleAct_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function NonBattleAct_Terminate(ai, goal)
end

function NonBattleAct_Interupt(ai, goal)
    local isInterrupt = false
    if not isInterrupt then
        isInterrupt = ai:IsInterupt(INTERUPT_Damaged_Stranger)
    end
    if not isInterrupt then
        isInterrupt = ai:IsInterupt(INTERUPT_Damaged)
    end
    if isInterrupt then
        goal:SetTimer(1, 99999)
        return true
    end
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) and ai:GetStringIndexedNumber("RepCount_Disable_FailedPath") == 0 then
        if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) == true then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 1.5, TARGET_SELF)
            return true
        end
        if ai:GetStringIndexedNumber("IsEnableFadeWarp_OnFailedPath") == 1 then
            ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", 1)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_FadeWarpToInitPos, 10, 2, 4)
            return true
        end
        ai:SetStringIndexedNumber("NonBattleAct_FailedPathMove", 1)
        local f6_local1 = ai:GetActTypeOnNonBattleFailedPathEnd()
        if AI_FAILED_PATH_NONBTL_ACT_TYPE__WALK_AROUND == f6_local1 then
            ai:SetNonBattleWalkAroundMode(true)
        end
        goal:ClearSubGoal()
        ai:Replaning()
        return true
    end
    if ai:IsInterupt(INTERUPT_PlatoonAiOrder) then
        local f6_local1 = ai:GetPlatoonCommand()
        local f6_local2 = f6_local1:GetCommandNo()
        if f6_local2 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR then
            goal:ClearSubGoal()
            ai:Replaning()
            return true
        elseif f6_local2 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR_RESET then
            COMMON_PatrolBehavior_FlagInitialize(ai, true)
        elseif f6_local2 == PLAN_PLATOON_COMMAND__PATROLEND or f6_local2 == PLAN_PLATOON_COMMAND__PATROLEND_WITHWALKAROUND or f6_local2 == PLAN_PLATOON_COMMAND__STOPEND or f6_local2 == PLAN_PLATOON_COMMAND__STOPEND_WITHWALKAROUND then
            goal:ClearSubGoal()
            ai:Replaning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and (ai:GetSpecialEffectActivateInterruptId(5025) or ai:GetSpecialEffectDeActivateInterruptId(5025)) then
        goal:ClearSubGoal()
        return true
    end
    return false
end

