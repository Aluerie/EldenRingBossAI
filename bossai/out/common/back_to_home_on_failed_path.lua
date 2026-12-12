REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_BackToHome_On_FailedPath, 0, "?p?X?`?F?b?N??u", 0)

function BackToHomeOnFailedPath_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    goal:SetTimer(0, f1_local0)
    local enemyReactDist = goal:GetParam(1)
    if ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_BUDDY_DECLARE) then
        goal:SetNumber(1, 1)
        goal:SetNumber(0, 1)
    else
        goal:SetNumber(1, 0)
        goal:SetNumber(0, 0)
    end
    if ai:IsRiding(TARGET_SELF) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 100, POINT_INITIAL, 1, TARGET_SELF, true, -1, -1, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_BackToHome, 100, enemyReactDist)
    end
end

function BackToHomeOnFailedPath_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    if ai:IsBattleState() == true then
        local f2_local1 = 6
        if ai:GetDist(TARGET_ENE_0) < f2_local1 then
            ai:SetStringIndexedNumber("IsIgnore_Sideway_onFailedPath", 1)
            return GOAL_RESULT_Success
        end
    end
    local f2_local1 = TARGET_ENE_0
    if ai:IsSearchLowState() == true or ai:IsSearchHighState() == true then
        f2_local1 = TARGET_SEARCH
    end
    if true == goal:IsFinishTimer(0) then
        local f2_local2 = false
        f2_local2 = ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_CENTER, 0)
        if true == f2_local2 then
            f2_local0 = GOAL_RESULT_Success
        else
            local f2_local3 = goal:GetParam(0)
            goal:SetTimer(0, f2_local3)
        end
    end
    if goal:GetNumber(1) == 1 and ai:GetDist(TARGET_HOSTPLAYER) >= 23 then
        return GOAL_RESULT_Success
    end
    if goal:GetNumber(0) == 1 and ai:GetDist(POINT_INITIAL) <= 2 then
        goal:SetNumber(0, 0)
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Wait, 2, TARGET_NONE)
    end
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return f2_local0
end

function BackToHomeOnFailedPath_Terminate(ai, goal)
end

function BackToHomeOnFailedPath_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_Shoot) and ai:HasSpecialEffectId(TARGET_SELF, PLAN_SP_EFFECT_FINDSHOOT_STEP_ON_FAILED_PATHGOAL) then
        local f4_local0 = 3
        local distToMesh = ai:GetExistMeshOnLineDist(TARGET_SELF, AI_DIR_TYPE_R, f4_local0 + 1)
        local distToMesh_2 = ai:GetExistMeshOnLineDist(TARGET_SELF, AI_DIR_TYPE_L, f4_local0 + 1)
        local f4_local3 = false
        local f4_local4 = false
        local animationId = 0
        local max = 6003
        local min = 6002
        if f4_local0 <= distToMesh then
            f4_local3 = true
        end
        if f4_local0 <= distToMesh_2 then
            f4_local4 = true
        end
        if f4_local3 == true and f4_local4 == true then
            animationId = ai:GetRandam_Int(min, max)
        elseif f4_local3 == false and f4_local4 == false then
            animationId = ai:GetRandam_Int(min, max)
        elseif f4_local3 == true then
            animationId = max
        else
            animationId = min
        end
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 2, animationId, TARGET_ENE_0, 0, AI_DIR_TYPE_CENTER, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_CANNOT_MOVE) then
        local animationId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__CannotMoveAction)
        if ai:IsTouchBreakableObject() and animationId >= 0 and ai:IsLookToTarget(POINT_CurrRequestPosition, 90) then
            local f4_local1 = 10
            if ai:IsHugeEnemy() == true then
                f4_local1 = 100
            end
            if ai:GetTouchBreakableObjectDefense() <= f4_local1 then
                goal:ClearSubGoal()
                if ai:IsRiding(TARGET_SELF) == false then
                    local paramToggleWeapon = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__enableWeaponOnOff)
                    local effectId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOffSpecialEffectId)
                    local animationId_2 = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOnAnimId)
                    local animationId_3 = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOffAnimId)
                    if paramToggleWeapon > 0 and ai:HasSpecialEffectId(TARGET_SELF, effectId) == true then
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_SELF, 9999, 0, 0, 0, 0)
                        goal:AddSubGoal(GOAL_COMMON_NonspinningAttack, -1, animationId, TARGET_NONE, DIST_None)
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_3, TARGET_SELF, 9999, 0, 0, 0, 0)
                        return true
                    end
                end
                goal:AddSubGoal(GOAL_COMMON_NonspinningAttack, -1, animationId, TARGET_NONE, DIST_None)
                return true
            end
        end
        local paramHomeStuckAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backToHomeStuckAct)
        local f4_local2 = 1
        if goal:GetNumber(1) == 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_ENE_0)
            return true
        end
        if paramHomeStuckAct == f4_local2 and ai:GetStringIndexedNumber("mRepCount_Disable_FailedPath") == 0 then
            goal:ClearSubGoal()
            ai:SetStringIndexedNumber("RepCount_Disable_FailedPath", 1)
            goal:AddSubGoal(GOAL_COMMON_FadeWarpToInitPos, 10, 2, 4)
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, goal:GetLife(), TARGET_ENE_0)
        end
        return true
    end
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    end
    return false
end

