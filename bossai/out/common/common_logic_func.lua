function COMMON_Initialize(ai)
    local f1_local0 = true
    if ai:IsBattleState() or ai:IsCautionState() or ai:IsSearchHighState() or ai:IsSearchLowState() or ai:IsMemoryState() then
        f1_local0 = false
    end
    COMMON_SoundBehavior_FlagInitialize(ai)
    COMMON_PatrolBehavior_FlagInitialize(ai)
    if ai:IsChangeState() and f1_local0 == true then
        ai:SetStringIndexedNumber("COMMON_WAA__isPointCreated", 0)
    end
    ai:SetStringIndexedNumber("NeglectTarget", 0)
    ai:SetStringIndexedNumber("IsEnableFadeWarp_OnFailedPath", 0)
    if ai:GetTimer(15) <= 0 then
        ai:SetNumber(15, 0)
    end
    if f1_local0 == true then
        ai:SetStringIndexedNumber("DisableFearOfFire", 0)
    end
    if ai:GetStringIndexedNumber("IsIgnore_Sideway_onFailedPath") == 1 then
        if ai:IsBattleState() then
            if ai:GetDist(TARGET_ENE_0) >= 8 then
                ai:SetStringIndexedNumber("IsIgnore_Sideway_onFailedPath", 0)
            end
        else
            ai:SetStringIndexedNumber("IsIgnore_Sideway_onFailedPath", 0)
        end
    end
    if ai:GetStringIndexedNumber("RepCount_Disable_FailedPath") >= 1 then
        ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", ai:GetStringIndexedNumber("RepCount_Disable_FailedPath") - 1)
    else
        ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", 0)
    end
    if ai:IsOmissionLevel30() or f1_local0 == false then
        ai:ClearMoveToSomewhereSmoothMemory()
    end
    return false
end

function COMMON_EasySetup_Initial(ai)
    if ai:IsLadderAct(TARGET_SELF) then
        ai:AddTopGoal(GOAL_COMMON_LadderMove, -1, 3000, TARGET_SELF, ai:GetLadderDirMove(TARGET_SELF))
        return true
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5019) then
        ai:SetAIFixedMoveTargetSpecifyAngle(TARGET_SELF, 180, 3, AI_SPA_DIR_TYPE_TargetF)
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, ai:GetRandam_Float(0.5, 4), POINT_AI_FIXED_POS, 0, TARGET_SELF, true, -1)
        return true
    end
    if ai:IsAiJumping() then
        ai:AddTopGoal(GOAL_COMMON_JumpEndWait, 10)
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_ANIME_COLLECTSLEEPING) then
        ai:AddTopGoal(GOAL_COMMON_Wait, 2, TARGET_SELF, 0, 0, 0)
        return true
    end
    if ai:IsRiding(TARGET_SELF) == false then
        if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_ANIME_SLEEPING) == false then
            if ai:HasSpecialEffectAttribute(TARGET_SELF, SP_EFFECT_TYPE_SLEEP) and ai:HasSpecialEffectId(TARGET_SELF, 5851) == false and ai:HasSpecialEffectId(TARGET_SELF, 5852) == false and ai:HasSpecialEffectId(TARGET_SELF, 5853) == false then
                ai:AddTopGoal(GOAL_COMMON_Fall_Asleep, 10, true)
                return true
            end
        elseif ai:HasSpecialEffectAttribute(TARGET_SELF, SP_EFFECT_TYPE_SLEEP) == true then
            ai:AddTopGoal(GOAL_COMMON_Fall_Asleep, 10, true)
            return true
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_FACILITY_RIDE) == true and ai:HasSpecialEffectAttribute(TARGET_SELF, SP_EFFECT_TYPE_SLEEP) == true then
        ai:AddTopGoal(GOAL_COMMON_Dismount, 10)
        return true
    end
    if ai:IsRiding(TARGET_SELF) == false and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_ANIME_SLEEPING) == true then
        if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP) and (IsTargetTimeZone(ai, PLAN_TIME_TYPE_NIGHT) or IsTargetTimeZone(ai, PLAN_TIME_TYPE_MIDNIGHT)) and (ai:GetCurrTargetState() == AI_TARGET_STATE__NONE or ai:GetCurrTargetState() == AI_TARGET_STATE__AWARE) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_GUARD) == false then
            ai:AddTopGoal(GOAL_COMMON_Fall_Asleep, 10, false)
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_MORNING) and (IsTargetTimeZone(ai, PLAN_TIME_TYPE_MORNING) or IsTargetTimeZone(ai, PLAN_TIME_TYPE_DAYTIME)) and (ai:GetCurrTargetState() == AI_TARGET_STATE__NONE or ai:GetCurrTargetState() == AI_TARGET_STATE__AWARE) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_GUARD) == false then
            ai:AddTopGoal(GOAL_COMMON_Fall_Asleep, 10, false)
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_DAYTIME) and (IsTargetTimeZone(ai, PLAN_TIME_TYPE_MORNING) or IsTargetTimeZone(ai, PLAN_TIME_TYPE_DAYTIME) or IsTargetTimeZone(ai, PLAN_TIME_TYPE_EVENING)) and (ai:GetCurrTargetState() == AI_TARGET_STATE__NONE or ai:GetCurrTargetState() == AI_TARGET_STATE__AWARE) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_GUARD) == false then
            ai:AddTopGoal(GOAL_COMMON_Fall_Asleep, 10, false)
            return true
        else
            local animationId = PLAN_ANIMEID_SLEEP_END
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            return true
        end
    end
    if ai:IsRiding(TARGET_SELF) == false then
        local animationId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__surpriseAnimId)
        if animationId > 0 and ai:IsChangeState() == true and ai:GetPrevTargetState() == AI_TARGET_STATE__NONE and ai:GetCurrTargetState() == AI_TARGET_STATE__BATTLE then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 1, animationId, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            return true
        end
    end
    if ai:IsRiding(TARGET_SELF) == false then
        local paramToggleWeapon = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__enableWeaponOnOff)
        local effectId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOffSpecialEffectId)
        local effectId_2 = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOnSpecialEffectId)
        local animationId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOffAnimId)
        local animationId_2 = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOnAnimId)
        if paramToggleWeapon > 0 then
            if ai:HasSpecialEffectId(TARGET_SELF, effectId_2) == true then
                if ai:IsBattleState() == false and ai:IsCautionState() == false and ai:IsSearchHighState() == false and ai:IsSearchLowState() == false and ai:IsMemoryState() == false then
                    ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_SELF, 9999, 0, 0, 0, 0)
                    return true
                end
            elseif ai:HasSpecialEffectId(TARGET_SELF, effectId) == true and (ai:IsBattleState() == true or ai:IsCautionState() == true or ai:IsSearchHighState() == true or ai:IsSearchLowState() == true or ai:IsMemoryState() == true) then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_SELF, 9999, 0, 0, 0, 0)
                return true
            end
        end
    end
    if ai:IsRiding(TARGET_SELF) == false and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_ANIME_SLEEPING) == false then
        if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP) and (IsTargetTimeZone(ai, PLAN_TIME_TYPE_NIGHT) or IsTargetTimeZone(ai, PLAN_TIME_TYPE_MIDNIGHT)) and (ai:GetCurrTargetState() == AI_TARGET_STATE__NONE or ai:GetCurrTargetState() == AI_TARGET_STATE__AWARE) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_GUARD) == false then
            ai:AddTopGoal(GOAL_COMMON_Fall_Asleep, 10, false)
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_MORNING) and (IsTargetTimeZone(ai, PLAN_TIME_TYPE_MORNING) or IsTargetTimeZone(ai, PLAN_TIME_TYPE_DAYTIME)) and (ai:GetCurrTargetState() == AI_TARGET_STATE__NONE or ai:GetCurrTargetState() == AI_TARGET_STATE__AWARE) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_GUARD) == false then
            ai:AddTopGoal(GOAL_COMMON_Fall_Asleep, 10, false)
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_DAYTIME) and (IsTargetTimeZone(ai, PLAN_TIME_TYPE_MORNING) or IsTargetTimeZone(ai, PLAN_TIME_TYPE_DAYTIME) or IsTargetTimeZone(ai, PLAN_TIME_TYPE_EVENING)) and (ai:GetCurrTargetState() == AI_TARGET_STATE__NONE or ai:GetCurrTargetState() == AI_TARGET_STATE__AWARE) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_NATURAL_SLEEP_GUARD) == false then
            ai:AddTopGoal(GOAL_COMMON_Fall_Asleep, 10, false)
            return true
        end
    end
    if ai:IsRiding(TARGET_SELF) == true and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_FACILITY_RIDE) and ai:GetTimer(12) <= 0 then
        if ai:IsBattleState() == true then
            local distanceEnemy = ai:GetDist(TARGET_ENE_0)
            if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, 180, 180, 999) then
                ai:AddTopGoal(GOAL_COMMON_Dismount, 10)
                return true
            end
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_FLAMETHROWER_RIDE) then
                if distanceEnemy <= 1.5 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 20, 180, 99) == false then
                    ai:AddTopGoal(GOAL_COMMON_Dismount, 10)
                    return true
                end
            elseif ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_L_BARISTA_RIDE) then
                if distanceEnemy <= 3 then
                    ai:AddTopGoal(GOAL_COMMON_Dismount, 10)
                    return true
                end
            elseif distanceEnemy <= 3 and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 20, 180, 99) == false then
                ai:AddTopGoal(GOAL_COMMON_Dismount, 10)
                return true
            end
        elseif (ai:IsCautionState() == true or ai:IsSearchHighState() == true or ai:IsSearchLowState() == true) and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, 180, 180, 6) then
            ai:AddTopGoal(GOAL_COMMON_Dismount, 10)
            return true
        end
    end
    return false
end

function COMMON_EasySetup3(f3_arg0)
    COMMON_EzSetup(f3_arg0)
end

function COMMON_EzSetup(ai)
    local f4_local0 = ai:GetLatestSoundBehaviorID()
    if ai:GetLatestSoundTargetRank() == AI_SOUND_RANK__BEHAVIOR and COMMON_SoundBehavior(ai, f4_local0) ~= false then
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) == true then
        _COMMON_SetBuddyBattleActLogic(ai)
    else
        _COMMON_SetBattleActLogic(ai)
    end
end

function _COMMON_SetBattleActLogic(ai)
    local paramMaxHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__maxBackhomeDist)
    local paramHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeDist)
    local paramHomeBattleDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeBattleDist)
    local paramNonBattleActLife = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__nonBattleActLife)
    local goaLife = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_ForgetTimeByArrival)
    local paramHomeStuckAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backToHomeStuckAct)
    local f5_local6 = 1
    local f5_local7 = ai:IsSearchTarget(TARGET_ENE_0)
    local f5_local8 = ai:GetMovePointEffectRange()
    local f5_local9 = TARGET_ENE_0
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsSearchHighState() or ai:IsSearchLowState() then
        f5_local9 = TARGET_SEARCH
        distanceEnemy = ai:GetDist(TARGET_SEARCH)
    end
    if f5_local7 == true and ai:HasSpecialEffectId(TARGET_ENE_0, 13945) == true then
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_HOSTPLAYER, 10, TARGET_SELF, false, -1)
        return true
    end
    if ai:GetFlyRouteState() ~= AI_FLY_ROUTE_STATE_NOT_USE_FLY_ROUTE then
        if ai:IsBattleState() and ai:GetFlyRouteState() == AI_FLY_ROUTE_STATE_ON_GROUND then
            _COMMON_AddBattleGoal(ai)
        else
            _COMMON_AddNonBattleGoal(ai, 30, 0, false)
        end
    elseif ai:TeamHelp_IsValidReply() then
        ai:AddTopGoal(GOAL_COMMON_TeamReplyHelp, goaLife)
        return true
    elseif ai:IsForceBattleGoal() then
        ai:ClearForceBattleGoal()
        ai:ReqPlatoonState(PLATOON_STATE_Battle)
        _COMMON_AddBattleGoal(ai)
    elseif f5_local7 == true or ai:IsSearchLowState() or ai:IsSearchHighState() then
        if paramMaxHomeDist < f5_local8 then
            if paramHomeStuckAct == f5_local6 then
                ai:AddTopGoal(GOAL_COMMON_MoveToSomewhereSmooth, 1.5, POINT_INITIAL, AI_DIR_TYPE_CENTER, 0, TARGET_SELF, true):SetLifeEndSuccess(true)
                ai:AddTopGoal(GOAL_COMMON_FadeWarpToInitPos, 10, 2, 4)
                ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", 1)
                return true
            else
                local f5_local11 = 2
                if distanceEnemy < f5_local11 then
                    _COMMON_AddBattleGoal(ai)
                    return true
                else
                    _COMMON_AddNonBattleGoal(ai, paramNonBattleActLife, 2, false)
                    return true
                end
            end
        elseif paramHomeDist < f5_local8 then
            if distanceEnemy < paramHomeBattleDist then
                ai:ReqPlatoonState(PLATOON_STATE_Battle)
                _COMMON_AddBattleGoal(ai)
                return true
            else
                local f5_local11 = ai:GetActTypeOnFailedPathEnd()
                local paramAI_EXCEL_THINK_PARAM_TYPE__failedPath_AttackId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__failedPath_AttackId)
                local f5_local13 = ai:GetMovePointNumber()
                local f5_local14 = 0
                local f5_local15 = false
                if ai:IsValidPlatoon() == true and ai:IsPlatoonLeader() == false then
                    local f5_local16 = ai:GetPlatoonCommand()
                    local f5_local17 = f5_local16:GetCommandNo()
                    if f5_local17 == PLAN_PLATOON_COMMAND__MOVE or f5_local17 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR or f5_local17 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR_RESET or f5_local17 == PLAN_PLATOON_COMMAND__DEF or f5_local17 == PLAN_PLATOON_COMMAND__SCOUT_MOVE then
                        f5_local15 = true
                    end
                end
                if f5_local15 == true then
                    f5_local14 = ai:GetDistAtoB(f5_local9, TARGET_TEAM_FORMATION)
                elseif f5_local13 >= 0 then
                    f5_local14 = ai:GetDistAtoB(f5_local9, POINT_MOVE_POINT)
                else
                    f5_local14 = ai:GetDistAtoB(f5_local9, POINT_INITIAL)
                end
                if ai:GetMovePointEffectRange() < f5_local14 then
                    _COMMON_AddReturnLimitGoal(ai)
                    return true
                else
                    _COMMON_AddBattleGoal(ai)
                    return true
                end
            end
        else
            _COMMON_AddBattleGoal(ai)
            return true
        end
    else
        if paramHomeStuckAct == f5_local6 then
            ai:SetStringIndexedNumber("IsEnableFadeWarp_OnFailedPath", 1)
        end
        _COMMON_AddNonBattleGoal(ai, 30, -1, true)
        return true
    end
    return false
end

function _COMMON_SetBuddyBattleActLogic(ai)
    local paramMaxHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__maxBackhomeDist)
    local paramHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeDist)
    local paramHomeBattleDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeBattleDist)
    local paramNonBattleActLife = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__nonBattleActLife)
    local paramCallForgetTime = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_ForgetTimeByArrival)
    local paramIsGuard = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__IsGuard_Act)
    local f6_local6 = ai:IsSearchTarget(TARGET_ENE_0)
    local f6_local7 = ai:GetMovePointEffectRange()
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceHost = ai:GetDist(TARGET_HOSTPLAYER)
    local f6_local10 = 23
    local f6_local11 = false
    local f6_local12 = ai:GetBuddyFollowType()
    local f6_local13 = false
    local guardStateId = -1
    if paramIsGuard > 0 then
        guardStateId = 9910
    end
    if f6_local6 == true or ai:IsSearchHighState() or ai:IsSearchLowState() then
        f6_local11 = true
    end
    if f6_local11 == true and (ai:HasSpecialEffectId(TARGET_ENE_0, 297800) == true or ai:HasSpecialEffectId(TARGET_ENE_0, 297810) == true) then
        f6_local11 = false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) == true and ai:GetBuddyActiveRange() >= 0 then
        paramHomeDist = ai:GetBuddyActiveRange() + 10
        paramMaxHomeDist = ai:GetBuddyActiveRange() + 30
    end
    if f6_local12 == PLAN_BUDDYFOLLOWTYPE_FOLLOW and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_AGGRESSIVE) == false and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_AGGRESSIVE_DEMIHUMAN) == false then
        f6_local13 = true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_NO_FOLLOW) then
        if f6_local11 == true then
            _COMMON_AddBattleGoal(ai)
        else
            _COMMON_AddNonBattleGoal(ai, 30, -1, true)
            return true
        end
    elseif paramMaxHomeDist < f6_local7 then
        ai:AddTopGoal(GOAL_COMMON_BackToHome, 2, 0, false, 0, 0, TARGET_SELF)
        return true
    elseif paramHomeDist < f6_local7 then
        local f6_local15 = ai:GetDistAtoB(TARGET_HOSTPLAYER, POINT_INITIAL)
        if f6_local10 <= distanceHost and f6_local15 < ai:GetMovePointEffectRange() and f6_local13 == true then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_HOSTPLAYER, f6_local10 - 3, TARGET_SELF, false, -1)
            return true
        elseif f6_local11 == true then
            if distanceEnemy < paramHomeBattleDist then
                _COMMON_AddBattleGoal(ai)
                return true
            else
                local f6_local16 = ai:GetDistAtoB(TARGET_ENE_0, POINT_INITIAL)
                if f6_local16 < ai:GetMovePointEffectRange() then
                    _COMMON_AddBattleGoal(ai)
                    return true
                else
                    _COMMON_AddReturnLimitGoal(ai)
                    return true
                end
            end
        elseif f6_local15 < ai:GetMovePointEffectRange() then
            _COMMON_AddNonBattleGoal(ai, 30, -1, true)
            return true
        else
            ai:AddTopGoal(GOAL_COMMON_Wait, 2, TARGET_HOSTPLAYER)
            return true
        end
    elseif f6_local11 == true then
        if f6_local13 == false then
            _COMMON_AddBattleGoal(ai)
            return true
        elseif f6_local10 <= distanceHost then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_HOSTPLAYER, f6_local10 - 3, TARGET_SELF, false, -1)
            return true
        else
            local f6_local15 = true
            local enemyReactDist = 5
            if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_INTERCEPT_LONGRANGE) == true then
            elseif ai:GetDistAtoB(TARGET_HOSTPLAYER, TARGET_ENE_0) > f6_local10 + enemyReactDist then
                f6_local15 = false
            end
            if f6_local15 == true then
                _COMMON_AddBattleGoal(ai)
                return true
            else
                local maxDistance = 3
                local existMesh = ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, maxDistance)
                local existMesh_2 = ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, maxDistance)
                local right = 0
                if existMesh == false and existMesh_2 == false then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, ai:GetRandam_Float(2, 4), TARGET_HOSTPLAYER, 2, TARGET_ENE_0, true, guardStateId)
                else
                    if existMesh == true and existMesh_2 == true then
                        right = ai:GetRandam_Int(0, 1)
                    elseif existMesh == true then
                        right = 1
                    else
                        right = 0
                    end
                    ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 3), TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, guardStateId, GUARD_GOAL_DESIRE_RET_Failed, true)
                    if paramIsGuard > 0 then
                        ai:AddTopGoal(GOAL_COMMON_Guard, ai:GetRandam_Float(0.7, 1.5), guardStateId, TARGET_ENE_0, GUARD_GOAL_DESIRE_RET_Failed, false)
                    else
                        ai:AddTopGoal(GOAL_COMMON_Stay, ai:GetRandam_Float(0.7, 1.5), enemyReactDist, TARGET_ENE_0)
                    end
                    return true
                end
            end
        end
    else
        _COMMON_AddNonBattleGoal(ai, 30, -1, true)
        return true
    end
    return true
end

function _COMMON_AddReturnLimitGoal(ai)
    local paramHomeStuckAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backToHomeStuckAct)
    local f7_local1 = 1
    if paramHomeStuckAct == f7_local1 then
        ai:SetStringIndexedNumber("IsEnableFadeWarp_OnFailedPath", 1)
    end
    local f7_local2 = ai:GetActTypeOnFailedPathEnd()
    local giveupAction = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__rangedAttackId)
    local paramIsGuard = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__IsGuard_Act)
    local isGuard = -1
    if paramIsGuard > 0 then
        isGuard = 9910
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 13799) then
        local moveTarget = POINT_INITIAL
        local f7_local7 = ai:GetMovePointNumber()
        local f7_local8 = false
        if ai:IsValidPlatoon() == true and ai:IsPlatoonLeader() == false then
            local f7_local9 = ai:GetPlatoonCommand()
            local f7_local10 = f7_local9:GetCommandNo()
            if f7_local10 == PLAN_PLATOON_COMMAND__MOVE or f7_local10 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR or f7_local10 == PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR_RESET or f7_local10 == PLAN_PLATOON_COMMAND__DEF or f7_local10 == PLAN_PLATOON_COMMAND__SCOUT_MOVE then
                f7_local8 = true
            end
        end
        if f7_local8 == true then
            moveTarget = TARGET_TEAM_FORMATION
        elseif f7_local7 >= 0 then
            moveTarget = POINT_MOVE_POINT
        end
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 45, moveTarget, 10, TARGET_SELF, false, -1, 0, 0)
        ai:AddTopGoal(GOAL_COMMON_Wait, 2, TARGET_ENE_0)
        return true
    end
    if 0 == f7_local2 then
        ai:AddTopGoal(GOAL_COMMON_BackToHome, 10, 0, false, 0, 0, TARGET_ENE_0)
    elseif 1 == f7_local2 then
        ai:AddTopGoal(GOAL_COMMON_BackToHome, 10, 0, false, 0, 0, TARGET_ENE_0)
    elseif 2 == f7_local2 then
        ai:AddTopGoal(GOAL_COMMON_SideWay_On_FailedPath, 30, 1, giveupAction, 10, 8, 8, isGuard, true)
    elseif 3 == f7_local2 then
        ai:AddTopGoal(GOAL_COMMON_SideWay_On_FailedPath, 30, 1, -1, 3, 8, 8, isGuard, true)
    end
    return true
end

function _COMMON_AddBattleGoal(ai)
    local goalId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__battleGoalID)
    local prevTargetingState = ai:GetPrevTargetState()
    local f8_local2 = 0
    if ai:HasSpecialEffectId(TARGET_SELF, 5015) then
        ai:AddTopGoal(goalId, -1)
    elseif ai:IsBattleState() then
        ai:ReqPlatoonState(PLATOON_STATE_Battle)
        local topGoal = nil
        if ai:HasSpecialEffectId(TARGET_SELF, 5060) == true and ai:HasSpecialEffectId(TARGET_SELF, 5061) == false then
            ai:Replaning()
        elseif ai:IsValidPlatoon() == true then
            local f8_local4 = ai:GetPlatoonCommand()
            local f8_local5 = f8_local4:GetCommandNo()
            local distanceFormation = ai:GetDist(TARGET_TEAM_FORMATION)
            if f8_local5 == PLAN_PLATOON_COMMAND__ATK then
                topGoal = ai:AddTopGoal(goalId, -1)
            elseif f8_local5 == PLAN_PLATOON_COMMAND__DEF then
                _COMMON_AddNonBattleGoal(ai, -1, -1, true)
            elseif f8_local5 == PLAN_PLATOON_COMMAND__RUN then
                if ai:GetDist(TARGET_ENE_0) <= 4 then
                    topGoal = ai:AddTopGoal(goalId, -1)
                else
                    ai:AddTopGoal(GOAL_COMMON_LeaveTargetToPathEnd, -1, TARGET_TEAM_LEADER, 80, TARGET_SELF, false, -1, GOAL_RESULT_Continue, false, 2)
                end
            elseif f8_local5 == PLAN_PLATOON_COMMAND__STOP then
                topGoal = ai:AddTopGoal(goalId, -1)
            else
                topGoal = ai:AddTopGoal(goalId, -1)
            end
        else
            topGoal = ai:AddTopGoal(goalId, -1)
        end
        if topGoal then
            topGoal:SetManagementGoal()
        end
    elseif ai:IsCautionState() then
        ai:ReqPlatoonState(PLATOON_STATE_Caution)
        f8_local2 = 1
        _COMMON_AddCautionAndFindGoal(ai, f8_local2)
    elseif ai:IsSearchHighState() then
        f8_local2 = 4
        _COMMON_AddCautionAndFindGoal(ai, f8_local2)
    elseif ai:IsSearchLowState() then
        f8_local2 = 3
        _COMMON_AddCautionAndFindGoal(ai, f8_local2)
    elseif ai:IsMemoryState() then
        f8_local2 = 0
        _COMMON_AddCautionAndFindGoal(ai, f8_local2)
    else
        _COMMON_AddNonBattleGoal(ai, -1, -1, true)
    end
end

function _COMMON_AddChangeStateActionGoal(ai, f9_arg1)
    local paramToNormalAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__changeStateAction_ToNormal)
    local f9_local1 = 0
    local f9_local2 = 1
    local f9_local3 = 2
    local f9_local4 = 0
    local target = TARGET_NONE
    local animationId = 1810
    local random = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if f9_arg1 == 0 then
        f9_local4 = paramToNormalAct
        target = POINT_INITIAL
    else
        f9_local4 = 0
        target = TARGET_ENE_0
    end
    if f9_local4 == f9_local2 then
        if distanceEnemy >= 10 or distanceEnemy == -1 then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, target, DIST_NONE, 0, -1)
        else
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, target)
        end
    elseif f9_local4 == f9_local3 then
        if distanceEnemy >= 10 or distanceEnemy == -1 then
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, target)
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, target, DIST_NONE, 0, -1)
        else
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, target)
        end
    else
    end
end

function _COMMON_AddCautionAndFindGoal(ai, f10_arg1)
    local paramCautionAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCaution)
    local paramCautionImportantAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionImportant)
    local paramDisappearAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToDisappear)
    local paramSearch1Act = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToSearchLv1)
    local paramSearch2Act = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToSearchLv2)
    local f10_local5 = 0
    local f10_local6 = 1
    local f10_local7 = 2
    local f10_local8 = 3
    local f10_local9 = 4
    local f10_local10 = 5
    local f10_local11 = 6
    local f10_local12 = 7
    local f10_local13 = 8
    local f10_local14 = 9
    local f10_local15 = 10
    local f10_local16 = 11
    local f10_local17 = 12
    local f10_local18 = 13
    local f10_local19 = 14
    local f10_local20 = 15
    local f10_local21 = 16
    local f10_local22 = 0
    local goaLife = 10
    local f10_local24 = ai:GetLatestSoundTargetRank()
    local stopDist = 1.2
    local stopDist_2 = 1.2
    local stopDist_3 = 20
    local animationId = 3500
    local animationId_2 = 3501
    local animationId_3 = 3502
    local distTarget = TARGET_ENE_0
    local f10_local32 = false
    if f10_arg1 == 0 then
        f10_local22 = paramDisappearAct
        f10_local32 = ai:IsForgettingMemoryTarget()
    elseif f10_arg1 == 1 and f10_local24 == AI_SOUND_RANK__IMPORTANT then
        f10_local22 = paramCautionImportantAct
        f10_local32 = ai:IsForgettingSoundTarget()
    elseif f10_arg1 == 1 then
        f10_local22 = paramCautionAct
        f10_local32 = ai:IsForgettingSoundTarget()
    elseif f10_arg1 == 3 then
        f10_local22 = paramSearch1Act
        f10_local32 = ai:IsForgettingTopSearchTarget()
        distTarget = TARGET_SEARCH
    elseif f10_arg1 == 4 then
        f10_local22 = paramSearch2Act
        f10_local32 = ai:IsForgettingTopSearchTarget()
        distTarget = TARGET_SEARCH
    end
    local distance = ai:GetDist(distTarget)
    if f10_local22 == f10_local6 then
        ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, distTarget)
    elseif f10_local22 == f10_local7 then
        if f10_local32 == true then
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, distTarget)
        else
            ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, distTarget, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, true)
        end
    elseif f10_local22 == f10_local8 then
        if f10_local32 == true then
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, distTarget)
        else
            ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, distTarget, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, false)
        end
    elseif f10_local22 == f10_local9 then
        ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, distTarget)
    elseif f10_local22 == f10_local10 then
        ai:AddTopGoal(GOAL_COMMON_LeaveTarget_Continuous, 10, distTarget, 15, TARGET_SELF, false, -1, GUARD_GOAL_DESIRE_RET_Continue, false, 2)
    elseif f10_local22 == f10_local11 then
        ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, distTarget, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, false)
        ai:AddTopGoal(GOAL_COMMON_WalkAround_On_FailedPath, 1000)
    elseif f10_local22 == f10_local12 then
        if f10_local32 == true then
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, distTarget)
        else
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, goaLife, distTarget, stopDist, distTarget, true, 9910)
        end
    elseif f10_local22 == 99 then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 5, 3008, TARGET_ENE_0, DIST_NONE, 0, 90)
    elseif f10_local22 == 98 then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 5, 3006, TARGET_ENE_0, DIST_NONE, 0, 90)
    elseif f10_local22 == f10_local13 then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, -1, 3503, TARGET_SELF, 9999, 0, 90)
    elseif f10_local22 == f10_local14 then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, -1, animationId, distTarget, 9999, 0, 90)
        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Int(2, 5), distTarget, 0, 0, 0)
    elseif f10_local22 == f10_local15 then
        ai:AddTopGoal(GOAL_COMMON_Turn, 3, distTarget)
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, -1, animationId, distTarget, 9999, 0, 90)
        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Int(2, 5), distTarget, 0, 0, 0)
    elseif f10_local22 == f10_local16 then
        if f10_local32 == true then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, -1, animationId, distTarget, 9999, 0, 90)
            ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Int(2, 5), distTarget, 0, 0, 0)
        else
            ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, distTarget, AI_DIR_TYPE_CENTER, stopDist_2, TARGET_SELF, true)
        end
    elseif f10_local22 == f10_local17 then
        if f10_local32 == true then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, -1, animationId, distTarget, 9999, 0, 90)
            ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Int(2, 5), distTarget, 0, 0, 0)
        else
            ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, distTarget, AI_DIR_TYPE_CENTER, stopDist_2, TARGET_SELF, false)
        end
    elseif f10_local22 == f10_local18 then
        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, goaLife, distTarget, stopDist_3, distTarget, true, -1)
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, -1, animationId, distTarget, 9999, 0, 90)
        ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Int(2, 5), distTarget, 0, 0, 0)
    elseif f10_local22 == f10_local19 then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, distTarget, 9999, 0, 90)
    elseif f10_local22 == f10_local20 then
        if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_DETECT_ANIM_COOLTIME) == false then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_3, distTarget, 9999, 0, 90)
        else
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, distTarget)
        end
    elseif f10_local22 == f10_local21 then
        if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_DETECT_ANIM_COOLTIME) == false then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_3, distTarget, 9999, 0, 90)
        elseif f10_local32 == true then
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, distTarget)
        else
            ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, distTarget, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, true)
        end
    else
        ai:SetStringIndexedNumber("NeglectTarget", 1)
        _COMMON_AddNonBattleGoal(ai, 5, -1, false)
    end
end

function _COMMON_AddNonBattleGoal(ai, goaLife, enemyReactDist, reactToEnemy)
    ai:TeamHelp_ValidateCall()
    ai:TeamHelp_ValidateReply()
    if ai:IsChangeState() and not ai:IsBattleState() and not ai:IsCautionState() then
        local f11_local0 = 0
        f11_local0 = 0
        _COMMON_AddChangeStateActionGoal(ai, f11_local0)
    end
    ai:AddTopGoal(GOAL_COMMON_NonBattleAct, goaLife, enemyReactDist, reactToEnemy, false, POINT_INIT_POSE, 0, 0)
end

function COMMON_Interrupt(ai, goal)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if ai:IsInterupt(INTERUPT_FindUnfavorableFailedPoint) and ai:GetStringIndexedNumber("RepCount_Disable_FailedPath") == 0 and (ai:IsBattleState() == true or ai:IsSearchHighState() == true or ai:IsSearchLowState() == true or ai:IsCautionState() == true) then
        local f12_local0 = ai:GetActTypeOnFailedPathEnd()
        if ai:GetStringIndexedNumber("IsIgnore_Sideway_onFailedPath") == 1 then
            f12_local0 = 0
        end
        if f12_local0 ~= 0 then
            if ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_CENTER, 0) then
                ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", 2)
                goal:ClearSubGoal()
                ai:Replaning()
            elseif ai:CalcSetPointWaitAndSee() then
                local walk = true
                if ai:IsRiding(TARGET_SELF) == true then
                    walk = false
                end
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_MoveToWaitandSee, 30, 2, TARGET_SELF, walk, 1, -1)
                _COMMON_Add_On_FailedPathGoal(ai, goal)
            else
                goal:ClearSubGoal()
                _COMMON_Add_On_FailedPathGoal(ai, goal)
            end
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) and ai:GetStringIndexedNumber("RepCount_Disable_FailedPath") == 0 then
        if ai:IsBattleState() == true and ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_CENTER, 0) == true then
            ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", 2)
            goal:ClearSubGoal()
            return true
        else
            local f12_local0 = ai:GetActTypeOnFailedPathEnd()
            if ai:GetStringIndexedNumber("IsEnableFadeWarp_OnFailedPath") == 1 then
                goal:ClearSubGoal()
                ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", 1)
                goal:AddSubGoal(GOAL_COMMON_FadeWarpToInitPos, 10, 2, 4)
                return true
            end
            if ai:GetStringIndexedNumber("IsIgnore_Sideway_onFailedPath") == 1 then
                f12_local0 = 0
            end
            if f12_local0 ~= 0 then
                goal:ClearSubGoal()
                _COMMON_Add_On_FailedPathGoal(ai, goal)
                return true
            end
        end
    end
    return false
end

function _COMMON_Add_On_FailedPathGoal(ai, goal)
    ai:DecideWalkAroundPos()
    local f13_local0 = ai:GetActTypeOnFailedPathEnd()
    local giveupAction = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__rangedAttackId)
    local paramIsGuard = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__IsGuard_Act)
    local isGuard = -1
    if paramIsGuard > 0 then
        isGuard = 9910
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 13799) then
        goal:AddSubGoal(GOAL_COMMON_Guard_On_FailedPath, 30, 1, 15)
        return true
    end
    if 0 == f13_local0 then
    elseif 1 == f13_local0 then
        goal:AddSubGoal(GOAL_COMMON_BackToHome_On_FailedPath, 100, 1)
    elseif 2 == f13_local0 then
        goal:AddSubGoal(GOAL_COMMON_SideWay_On_FailedPath, 30, 1, giveupAction, 10, 8, 8, isGuard, false)
    elseif 3 == f13_local0 then
        goal:AddSubGoal(GOAL_COMMON_SideWay_On_FailedPath, 30, 1, -1, 3, 8, 8, isGuard, false)
    end
end

