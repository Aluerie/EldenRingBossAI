function TopGoal_Activate(ai, goal)
    if (ai:HasSpecialEffectId(TARGET_SELF, 5005) or ai:HasSpecialEffectId(TARGET_SELF, 5008)) and ai:HasSpecialEffectId(TARGET_SELF, 5007) == false then
        goal:ClearSubGoal()
        ai:AddTopGoal(GOAL_COMMON_Wait, 1, TARGET_SELF)
    end
end

function TopGoal_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function TopGoal_Terminate(ai, goal)
end

function TopGoal_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_CANNOT_MOVE) then
        local animationId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__CannotMoveAction)
        if ai:IsTouchBreakableObject() and animationId >= 0 and ai:IsLookToTarget(POINT_CurrRequestPosition, 90) then
            local f4_local1 = 10
            if ai:IsHugeEnemy() == true or ai:HasSpecialEffectId(TARGET_SELF, 5016) == true then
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
        if ai:IsOnRideCostMesh() then
            ai:Replaning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_CANNOT_MOVE_DisableInterupt) then
        local paramCannotMoveAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__CannotMoveAction)
        if ai:IsTouchBreakableObject() and paramCannotMoveAct >= 0 and ai:IsLookToTarget(POINT_CurrRequestPosition, 90) then
            local f4_local1 = 10
            if ai:IsHugeEnemy() == true then
                f4_local1 = 100
            end
            if ai:GetTouchBreakableObjectDefense() <= f4_local1 then
                if ai:IsRiding(TARGET_SELF) == false then
                    local paramToggleWeapon = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__enableWeaponOnOff)
                    local effectId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOffSpecialEffectId)
                    local paramWeaponOnAnim = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOnAnimId)
                    local paramWeaponOffAnim = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__weaponOffAnimId)
                    if paramToggleWeapon > 0 and ai:HasSpecialEffectId(TARGET_SELF, effectId) == true then
                        goal:AddSubGoal_Front(GOAL_COMMON_AttackTunableSpin, 10, paramWeaponOnAnim, TARGET_SELF, 9999, 0, 0, 0, 0)
                        goal:AddSubGoal_Front(GOAL_COMMON_NonspinningAttack, -1, paramCannotMoveAct, TARGET_NONE, DIST_None)
                        goal:AddSubGoal_Front(GOAL_COMMON_AttackTunableSpin, 10, paramWeaponOffAnim, TARGET_SELF, 9999, 0, 0, 0, 0)
                        return true
                    end
                end
                goal:AddSubGoal_Front(GOAL_COMMON_NonspinningAttack, -1, paramCannotMoveAct, TARGET_NONE, DIST_None)
                return true
            end
        end
        if ai:IsOnRideCostMesh() then
            ai:Replaning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_HitEnemyWall) then
        local goalLife = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__BackHomeLife_OnHitEnemyWall)
        if goalLife > 0 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_BackToHome, goalLife, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_LadderWait) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_LadderWait, ai:GetRandam_Int(10, 15))
        return true
    end
    if ai:IsInterupt(INTERUPT_UnfavorableAttack) and ai:GetStringIndexedNumber("IsIgnore_Sideway_onFailedPath") ~= 1 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget_OnUnfavorableAttack, 15, TARGET_ENE_0, 10, TARGET_SELF, false, -1, -1)
        return true
    end
    return false
end

