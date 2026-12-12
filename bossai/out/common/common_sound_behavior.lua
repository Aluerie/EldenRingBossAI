function COMMON_SoundBehavior_FlagInitialize(f1_arg0)
    if f1_arg0:IsSearchLowState() == false and f1_arg0:IsSearchHighState() == false and f1_arg0:IsCautionState() == false and f1_arg0:IsBattleState() == false then
        f1_arg0:SetStringIndexedNumber("COMMON_SoundBehavior_Arrived", 0)
        f1_arg0:SetStringIndexedNumber("COMMON_SoundBehavior_DoneFirstAct", 0)
    end
end

function COMMON_SoundBehavior(ai, f2_arg1)
    if f2_arg1 == 300000 then
        if ai:IsFinishTimer(1) then
            local distanceSound = ai:GetDist(TARGET_SOUND)
            local random = ai:GetRandam_Int(5, 20)
            local stopDist = 1
            local f2_local3 = 5
            local f2_local4 = true
            local f2_local5 = 3031
            local f2_local6 = 5
            local f2_local7 = -1
            local f2_local8 = true
            local f2_local9 = false
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, stopDist, TARGET_SELF, false, -1):TimingSetTimer(1, 999, AI_TIMING_SET__UPDATE_SUCCESS)
            return true
        elseif ai:IsBattleState() == false then
        else
        end
    end
    local distanceSound = ai:GetDist(TARGET_SOUND)
    local random = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 307000 and ai:IsBattleState() == false then
        if distanceSound >= 5 then
            if random <= 70 then
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_SOUND, 5, TARGET_SELF, false, -1)
            else
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_SOUND, 7, TARGET_SELF, true, -1)
            end
        else
            ai:AddTopGoal(GOAL_COMMON_Turn, 10, TARGET_SOUND, 0, 0, 0)
        end
    end
    if f2_arg1 == 337000 and ai:IsBattleState() == false and ai:HasSpecialEffectId(13156) then
        local distanceSound_2 = ai:GetDist(TARGET_SOUND)
        local random_2 = ai:GetRandam_Int(5, 20)
        local stopDist = 1
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_SOUND, stopDist, TARGET_SELF, false, -1)
        return true
    else
    end
    local random_2 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 356000 and ai:IsBattleState() == true and ai:HasSpecialEffectId(TARGET_SELF, 5039) == false then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 5) then
            if random_2 <= 50 then
                ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3031, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                return true
            else
                return false
            end
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 10) then
            if random_2 <= 50 then
                ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3032, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                return true
            else
                return false
            end
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 15) then
            if random_2 <= 40 then
                if ai:IsInsideTargetCustom(TARGET_FRI_0, TARGET_SELF, AI_DIR_TYPE_BL, 90, 180, 100) then
                    ai:AddTopGoal(GOAL_COMMON_StepSafety, 2, -1, -1, 1, -1, TARGET_ENE_0, 0, 0, true)
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                elseif ai:IsInsideTargetCustom(TARGET_FRI_0, TARGET_SELF, AI_DIR_TYPE_BR, 90, 180, 100) then
                    ai:AddTopGoal(GOAL_COMMON_StepSafety, 2, -1, -1, -1, 1, TARGET_ENE_0, 0, 0, true)
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                end
            else
                return false
            end
        end
    end
    local random_3 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 357000 and ai:IsBattleState() == true and ai:HasSpecialEffectId(TARGET_SELF, 5039) == false then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 5) then
            if random_3 <= 50 then
                ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3034, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                return true
            else
                return false
            end
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 10) then
            if random_3 <= 40 then
                if ai:IsInsideTargetCustom(TARGET_FRI_0, TARGET_SELF, AI_DIR_TYPE_BL, 90, 180, 100) then
                    ai:AddTopGoal(GOAL_COMMON_StepSafety, 2, -1, -1, 1, -1, TARGET_ENE_0, 0, 0, true)
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                elseif ai:IsInsideTargetCustom(TARGET_FRI_0, TARGET_SELF, AI_DIR_TYPE_BR, 90, 180, 100) then
                    ai:AddTopGoal(GOAL_COMMON_StepSafety, 2, -1, -1, -1, 1, TARGET_ENE_0, 0, 0, true)
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                end
            else
                return false
            end
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 15) then
            if random_3 <= 40 then
                if ai:IsInsideTargetCustom(TARGET_FRI_0, TARGET_SELF, AI_DIR_TYPE_BL, 90, 180, 100) then
                    ai:AddTopGoal(GOAL_COMMON_StepSafety, 2, -1, -1, 1, -1, TARGET_ENE_0, 0, 0, true)
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                elseif ai:IsInsideTargetCustom(TARGET_FRI_0, TARGET_SELF, AI_DIR_TYPE_BR, 90, 180, 100) then
                    ai:AddTopGoal(GOAL_COMMON_StepSafety, 2, -1, -1, -1, 1, TARGET_ENE_0, 0, 0, true)
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_ComboFinal, 3, 3027, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                end
            else
                return false
            end
        end
    end
    local random_4 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 357001 and ai:IsBattleState() == true and ai:HasSpecialEffectId(TARGET_SELF, 5039) == false and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 180, 30) then
        if random_4 <= 99 then
            ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 2.5), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
            return true
        else
            return false
        end
    end
    if f2_arg1 == 365000 and ai:HasSpecialEffectId(TARGET_SELF, 13301) == false and ai:HasSpecialEffectId(TARGET_SELF, 13302) == false and ai:HasSpecialEffectId(TARGET_SELF, 13303) == false then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3031, TARGET_NONE, DIST_None, 0, 0)
    end
    local random_5 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 366000 and ai:IsBattleState() == true and ai:HasSpecialEffectId(TARGET_SELF, 5039) == false then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 5) then
            return false
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 15) then
            if random_5 <= 70 then
                if ai:HasSpecialEffectId(TARGET_SELF, 14704) == true then
                    if ai:HasSpecialEffectId(TARGET_SELF, 14702) == true then
                        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                        return true
                    elseif ai:HasSpecialEffectId(TARGET_SELF, 14705) == true then
                        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                        return true
                    elseif ai:HasSpecialEffectId(TARGET_SELF, 14706) == true then
                        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                        return true
                    else
                        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3023, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                        return true
                    end
                elseif ai:HasSpecialEffectId(TARGET_SELF, 14704) == false then
                    if ai:HasSpecialEffectId(TARGET_SELF, 14702) == true then
                        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                        return true
                    elseif ai:HasSpecialEffectId(TARGET_SELF, 14705) == true then
                        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                        return true
                    elseif ai:HasSpecialEffectId(TARGET_SELF, 14706) == true then
                        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                        return true
                    else
                        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3020, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                        return true
                    end
                end
            else
                return false
            end
        end
    end
    local distanceSound_2 = ai:GetDist(TARGET_SOUND)
    local random_6 = ai:GetRandam_Int(1, 100)
    if (f2_arg1 == 367000 or f2_arg1 == 367001 or f2_arg1 == 367002) and ai:IsBattleState() == false then
        if ai:HasSpecialEffectId(TARGET_SELF, 17100) == true then
            if distanceSound_2 >= 5 then
                if random_6 <= 35 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_SOUND, 3, TARGET_SELF, false, -1)
                elseif random_6 <= 70 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_SOUND, 5, TARGET_SELF, false, -1)
                else
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_SOUND, 7, TARGET_SELF, false, -1)
                end
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 17100) == false and distanceSound_2 >= 3 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_SOUND, 3, TARGET_SELF, false, -1)
        end
    end
    local random_7 = ai:GetRandam_Int(1, 100)
    local lineWidth = ai:GetMapHitRadius(TARGET_SELF)
    if f2_arg1 == 375000 and ai:IsBattleState() == true and ai:HasSpecialEffectId(TARGET_SELF, 5039) == false and ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 180, 30) then
        if ai:GetExistMeshOnLineDistEx(TARGET_SELF, AI_DIR_TYPE_B, 2, lineWidth, 0) >= 2 then
            ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 2, TARGET_ENE_0, 10, TARGET_ENE_0, false, -1)
        else
            ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 2.5), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
        end
    end
    if f2_arg1 == 395000 and ai:IsBattleState() == false then
        local distanceSound_3 = ai:GetDist(TARGET_SOUND)
        local random_8 = ai:GetRandam_Int(5, 20)
        local stopDist = 1
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_SOUND, stopDist, TARGET_SELF, false, -1)
        return true
    else
    end
    if f2_arg1 == 400000 and ai:IsBattleState() == false then
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, false, false)
    end
    if f2_arg1 == 400001 then
        local distanceEnemy = ai:GetDist(TARGET_ENE_0)
        local directionFromTarget = ai:GetRandam_Int(AI_DIR_TYPE_ToBL, AI_DIR_TYPE_ToBR)
        local hasEffect10721 = ai:HasSpecialEffectId(TARGET_SELF, 10721)
        local hasEffect10700 = ai:HasSpecialEffectId(TARGET_SELF, 10700)
        if hasEffect10721 == false and hasEffect10700 == true then
            if distanceEnemy <= 10 then
                ai:AddTopGoal(GOAL_COMMON_ApproachSettingDirection, 5, TARGET_ENE_0, 2, TARGET_SELF, false, -1, directionFromTarget, 25)
            end
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 200) then
                ai:AddTopGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90, 0, 0)
            end
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, DIST_None, 0, 90)
        elseif hasEffect10700 == false then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, DIST_None, 0, 90)
        end
    end
    if f2_arg1 == 400002 then
        local distanceSound_3 = ai:GetDist(TARGET_SOUND)
        if ai:IsInsideTarget(TARGET_SOUND, AI_DIR_TYPE_B, 90) then
            ai:AddTopGoal(GOAL_COMMON_Turn, 2, TARGET_SOUND, 90, 0, 0)
        end
        if distanceSound_3 >= 20 then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_SOUND, 10, TARGET_SELF, false, -1)
        end
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_SOUND, DIST_None, 0, 90)
    end
    if f2_arg1 == 407000 and ai:HasSpecialEffectId(TARGET_SELF, 14570) == false then
        local random_8 = ai:GetRandam_Int(1, 100)
        local goaLife = ai:GetRandam_Float(0, 3)
        ai:AddTopGoal(GOAL_COMMON_Wait, goaLife, TARGET_NONE)
        if random_8 <= 50 then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 20, 3006, TARGET_SOUND, 9999, 0, 0, 0, 0)
        else
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 20, 3009, TARGET_SOUND, 9999, 0, 0, 0, 0)
        end
        return true
    end
    if f2_arg1 == 407001 and ai:IsBattleState() == false then
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, false, false)
    end
    local distanceSound_3 = ai:GetDist(TARGET_SOUND)
    local random_8 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 410000 and ai:IsBattleState() == false then
        if distanceSound_3 >= 5 then
            if random_8 <= 70 then
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_SOUND, 5, TARGET_SELF, false, -1)
            else
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_SOUND, 7, TARGET_SELF, true, -1)
            end
        else
            ai:AddTopGoal(GOAL_COMMON_Turn, 10, TARGET_SOUND, 0, 0, 0)
        end
    end
    if f2_arg1 == 413000 and ai:HasSpecialEffectId(TARGET_SELF, 10553) == false then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, DIST_None, 0, 0)
    end
    if f2_arg1 == 413001 and ai:HasSpecialEffectId(TARGET_SELF, 10573) == false then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, DIST_None, 0, 0)
    end
    local random_9 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 413002 and ai:HasSpecialEffectId(TARGET_SELF, 10554) == false then
        if random_9 <= 35 then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3031, TARGET_SOUND, 999, 0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3037, TARGET_SOUND, 999, 0, 0)
            ai:ClearSubGoal()
        elseif random_9 <= 70 then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3032, TARGET_SOUND, 999, 0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3037, TARGET_SOUND, 999, 0, 0)
            ai:ClearSubGoal()
        else
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3033, TARGET_SOUND, 999, 0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3037, TARGET_SOUND, 999, 0, 0)
            ai:ClearSubGoal()
        end
    end
    local random_10 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 413003 and ai:HasSpecialEffectId(TARGET_SELF, 10574) == false then
        if random_10 <= 35 then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3031, TARGET_SOUND, 999, 0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3037, TARGET_SOUND, 999, 0, 0)
            ai:ClearSubGoal()
        elseif random_10 <= 70 then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3032, TARGET_SOUND, 999, 0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3037, TARGET_SOUND, 999, 0, 0)
            ai:ClearSubGoal()
        else
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3033, TARGET_SOUND, 999, 0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3037, TARGET_SOUND, 999, 0, 0)
            ai:ClearSubGoal()
        end
    end
    if f2_arg1 == 413004 and ai:HasSpecialEffectId(TARGET_SELF, 10543) == false then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, DIST_None, 0, 0)
    end
    local random_11 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 413005 and ai:HasSpecialEffectId(TARGET_SELF, 10544) == false then
        if random_11 <= 50 then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3032, TARGET_SOUND, 999, 0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3037, TARGET_SOUND, 999, 0, 0)
            ai:ClearSubGoal()
        else
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3033, TARGET_SOUND, 999, 0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3037, TARGET_SOUND, 999, 0, 0)
            ai:ClearSubGoal()
        end
    end
    local random_12 = ai:GetRandam_Int(1, 100)
    if f2_arg1 == 413006 and ai:IsBattleState() == true and ai:HasSpecialEffectId(TARGET_SELF, 5039) == false then
        if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 5) then
            return false
        elseif ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 10) then
            if random_12 <= 50 then
                ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                return true
            else
                ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(0.5, 1), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
                return true
            end
        end
    end
    if f2_arg1 == 418000 and ai:HasSpecialEffectId(TARGET_SELF, 14201) == true then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_SOUND, DIST_None, 0, 0)
        return true
    end
    if f2_arg1 == 420000 and ai:IsBattleState() == false then
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 15, TARGET_SOUND, 10, TARGET_SELF, false, false)
    end
    if f2_arg1 == 420001 then
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 15, TARGET_SOUND, 10, TARGET_SELF, false, false)
    end
    if (f2_arg1 == 420100 or f2_arg1 == 420101 or f2_arg1 == 420102) and ai:IsBattleState() == true then
        if ai:HasSpecialEffectId(TARGET_SELF, 5400) == true then
            ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.1, 0.8), TARGET_ENE_0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 3.5, 3001, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5401) == true then
            ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.1, 0.8), TARGET_ENE_0, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 3.5, 3007, TARGET_ENE_0, 999, 0, 0, 0, 0)
            return true
        else
        end
    end
    local distanceSound_4 = ai:GetDist(TARGET_SOUND)
    local random_13 = ai:GetRandam_Int(1, 100)
    if (f2_arg1 == 430000 or f2_arg1 == 430001 or f2_arg1 == 430002 or f2_arg1 == 430003 or f2_arg1 == 430004 or f2_arg1 == 430005) and ai:IsBattleState() == false then
        if ai:HasSpecialEffectId(TARGET_SELF, 10101) == true then
            ai:AddTopGoal(GOAL_COMMON_Turn, 30, TARGET_SOUND, 0, 0, 0)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 10101) == false then
            if distanceSound_4 >= 50 then
                if random_13 <= 90 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, false, -1)
                else
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, true, -1)
                end
            elseif distanceSound_4 >= 40 then
                if random_13 <= 80 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, false, -1)
                else
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, true, -1)
                end
            elseif distanceSound_4 >= 30 then
                if random_13 <= 70 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, false, -1)
                else
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, true, -1)
                end
            elseif distanceSound_4 >= 20 then
                if random_13 <= 60 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, false, -1)
                else
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, true, -1)
                end
            elseif distanceSound_4 >= 10 then
                if random_13 <= 50 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, false, -1)
                else
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, true, -1)
                end
            elseif random_13 <= 40 then
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, false, -1)
            else
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, 5, TARGET_SELF, true, -1)
            end
        end
    end
    if f2_arg1 == 431000 then
        local distanceEnemy = ai:GetDist(TARGET_ENE_0)
        local stopDist = 50
        local runDist = 12
        local guardProb = 60
        local random_14 = ai:GetRandam_Int(1, 100)
        local guardStateId = -1
        if random_14 <= guardProb then
            guardStateId = 9910
        end
        if stopDist <= distanceEnemy then
            Approach_Act(ai, goal, stopDist, runDist, guardProb, 3)
        end
        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 20, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId)
        return true
    end
    if f2_arg1 == 431001 and ai:IsBattleState() == false then
        local distanceSound_5 = ai:GetDist(TARGET_SOUND)
        local random_14 = ai:GetRandam_Int(5, 20)
        local stopDist = 1
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_SOUND, stopDist, TARGET_SELF, false, -1)
        return true
    else
    end
    if f2_arg1 == 431002 then
        if ai:IsFinishTimer(1) then
            local distanceSound_5 = ai:GetDist(TARGET_SOUND)
            local random_14 = ai:GetRandam_Int(5, 20)
            local stopDist = 1
            local f2_local21 = 5
            local f2_local22 = true
            local f2_local23 = 3031
            local f2_local24 = 5
            local f2_local25 = -1
            local f2_local26 = true
            local f2_local27 = false
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, stopDist, TARGET_SELF, false, -1):TimingSetTimer(1, 999, AI_TIMING_SET__UPDATE_SUCCESS)
            return true
        elseif ai:IsBattleState() == false then
        else
        end
    end
    if f2_arg1 == 432100 and ai:IsCautionState() then
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 15, TARGET_SOUND, 3, TARGET_SELF, false, false)
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 15, 3030, TARGET_NONE, DIST_None, 0, 0)
    end
    local distanceSound_5 = ai:GetDist(TARGET_SOUND)
    local random_14 = ai:GetRandam_Int(1, 100)
    if (f2_arg1 == 438300 or f2_arg1 == 438301 or f2_arg1 == 438302) and ai:IsBattleState() == false then
        if distanceSound_5 >= 5 then
            if random_14 <= 70 then
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_SOUND, 5, TARGET_SELF, false, -1)
            else
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_SOUND, 7, TARGET_SELF, true, -1)
            end
        else
            ai:AddTopGoal(GOAL_COMMON_Turn, 10, TARGET_SOUND, 0, 0, 0)
        end
    end
    if f2_arg1 == 450000 then
        if ai:GetStringIndexedNumber("COMMON_SoundBehavior_DoneFirstAct") ~= 1 then
            local stopDist = 10
            local distanceSound_6 = ai:GetDist(TARGET_SOUND)
            if distanceSound_6 < stopDist then
                ai:AddTopGoal(GOAL_COMMON_Turn, 5, TARGET_SOUND, 0, 0, 0)
            else
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_SOUND, stopDist, TARGET_SELF, false, false)
            end
            ai:SetStringIndexedNumber("COMMON_SoundBehavior_DoneFirstAct", 1)
            return true
        else
            return false
        end
    end
    local random_15 = ai:GetRandam_Int(1, 100)
    local f2_local21 = 999
    local f2_local22 = 0
    local f2_local23 = 0
    if f2_arg1 == 450001 and ai:HasSpecialEffectId(TARGET_SELF, 10292) == false then
        ai:AddTopGoal(GOAL_COMMON_Turn, 5, TARGET_SOUND, 10, 0, 0)
        ai:AddTopGoal(GOAL_COMMON_Wait, 0.1, TARGET_SOUND, 0, 0, 0)
        ai:SetAIFixedMoveTargetSpecifyAngle(TARGET_SOUND, 60, 1, AI_SPA_DIR_TYPE_TargetF)
        if ai:HasSpecialEffectId(TARGET_SELF, 5400) == true or ai:HasSpecialEffectId(TARGET_SELF, 5405) == true then
            if random_15 >= 25 then
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_SOUND, 999, 0, 0, 0, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3024, TARGET_SOUND, 999, 0, 0)
                if random_15 <= 30 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                elseif random_15 <= 65 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                end
            elseif random_15 >= 50 then
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_SOUND, 999, 0, 0, 0, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3025, TARGET_SOUND, 999, 0, 0)
                if random_15 <= 30 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                elseif random_15 <= 65 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                end
            elseif random_15 >= 75 then
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3023, TARGET_SOUND, 999, 0, 0, 0, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3025, TARGET_SOUND, 999, 0, 0)
                if random_15 <= 30 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                elseif random_15 <= 65 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                end
            else
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3023, TARGET_SOUND, 999, 0, 0, 0, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3024, TARGET_SOUND, 999, 0, 0)
                if random_15 <= 30 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                elseif random_15 <= 65 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                end
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5402) == true then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3021, TARGET_SOUND, 999, 0, 0, 0, 0)
            if random_15 <= 30 then
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
            elseif random_15 <= 65 then
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
            else
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5404) == true then
            ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_SOUND, 999, 0, 0, 0, 0)
            if random_15 <= 30 then
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
            elseif random_15 <= 65 then
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
            else
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
            end
        end
        return true
    end
    if f2_arg1 == 430050 then
        if ai:HasSpecialEffectId(TARGET_SELF, 10292) == false then
            ai:SetAIFixedMoveTargetSpecifyAngle(TARGET_SOUND, 60, 1, AI_SPA_DIR_TYPE_TargetF)
            if ai:HasSpecialEffectId(TARGET_SELF, 5400) == true or ai:HasSpecialEffectId(TARGET_SELF, 5405) == true then
                if random_15 >= 25 then
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_SOUND, 999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3024, TARGET_SOUND, 999, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(60, 65), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                elseif random_15 >= 50 then
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_SOUND, 999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3025, TARGET_SOUND, 999, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(60, 65), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                elseif random_15 >= 75 then
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3023, TARGET_SOUND, 999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3025, TARGET_SOUND, 999, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(60, 65), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                else
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3023, TARGET_SOUND, 999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3024, TARGET_SOUND, 999, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(60, 65), TARGET_SELF, false, -1)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
                end
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5402) == true then
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3021, TARGET_SOUND, 999, 0, 0, 0, 0)
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(60, 65), TARGET_SELF, false, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5404) == true then
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_SOUND, 999, 0, 0, 0, 0)
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(60, 65), TARGET_SELF, false, -1)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3027, TARGET_SOUND, 999, 0, 0, 0, 0)
            end
        end
        return true
    end
    if f2_arg1 == 450002 and ai:HasSpecialEffectId(TARGET_SELF, 14570) == false then
        local f2_local24 = ATT_SUCCESSDIST
        local f2_local25 = -1
        local f2_local26 = 180
        ai:SetAIFixedMoveTargetSpecifyAngle(TARGET_SOUND, 60, 1, AI_SPA_DIR_TYPE_TargetF)
        if ai:HasSpecialEffectId(TARGET_SELF, 5160) then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget_Continuous, 2, TARGET_ENE_0, 200, TARGET_SELF, false, -1, GUARD_GOAL_DESIRE_RET_Continue, false, 2)
        else
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget_Escape, 2, TARGET_ENE_0, 200, TARGET_SELF, false, 1.5)
        end
        return true
    end
    local random_16 = ai:GetRandam_Int(1, 100)
    local f2_local25 = 999
    local turnTime = 0
    local turnFaceAngle = 0
    if f2_arg1 == 450003 then
        if ai:HasSpecialEffectId(TARGET_SELF, 14722) == false then
            ai:AddTopGoal(GOAL_COMMON_Turn, 5, TARGET_SOUND, 10, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_Wait, 0.1, TARGET_SOUND, 0, 0, 0)
            ai:SetAIFixedMoveTargetSpecifyAngle(TARGET_SOUND, 60, 1, AI_SPA_DIR_TYPE_TargetF)
            if ai:HasSpecialEffectId(TARGET_SELF, 5400) == true or ai:HasSpecialEffectId(TARGET_SELF, 5401) == true then
                if random_16 >= 25 then
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3007, TARGET_SOUND, 999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3013, TARGET_SOUND, 999, 0, 0)
                    if random_16 <= 30 then
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    elseif random_16 <= 65 then
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    else
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    end
                elseif random_16 >= 50 then
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3007, TARGET_SOUND, 999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3014, TARGET_SOUND, 999, 0, 0)
                    if random_16 <= 30 then
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    elseif random_16 <= 65 then
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    else
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    end
                elseif random_16 >= 75 then
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3008, TARGET_SOUND, 999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3013, TARGET_SOUND, 999, 0, 0)
                    if random_16 <= 30 then
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    elseif random_16 <= 65 then
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    else
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    end
                else
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3008, TARGET_SOUND, 999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3014, TARGET_SOUND, 999, 0, 0)
                    if random_16 <= 30 then
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(20, 30), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    elseif random_16 <= 65 then
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(30, 40), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    else
                        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 999, TARGET_SOUND, ai:GetRandam_Float(40, 50), TARGET_SELF, false, -1)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_SOUND, 999, 0, 0, 0, 0)
                    end
                end
            end
        end
        return true
    end
    if f2_arg1 == 455000 and ai:IsBattleState() == false then
        if ai:HasSpecialEffectId(TARGET_SELF, 14028) == true then
            local distanceSound_6 = ai:GetDist(TARGET_SOUND)
            local random_17 = ai:GetRandam_Int(5, 20)
            local stopDist = ai:GetRandam_Float(5, 15)
            local f2_local31 = 999
            local f2_local32 = 0
            local f2_local33 = 0
            local animationId = 3023
            if ai:HasSpecialEffectId(TARGET_SELF, 14013) == false then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 15, animationId, TARGET_SOUND, DIST_None, 3, 60)
            end
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, stopDist, TARGET_SELF, false, -1)
            ai:AddTopGoal(GOAL_COMMON_WalkAround_Anywhere, 999, 10, 8, true, -1, 1.5, 10, true, false, true)
        end
        return true
    else
    end
    if f2_arg1 == 455001 and ai:IsBattleState() == false then
        local distanceSound_6 = ai:GetDist(TARGET_SOUND)
        local random_17 = ai:GetRandam_Int(5, 20)
        local random_18 = ai:GetRandam_Float(5, 15)
        local f2_local31 = 999
        local f2_local32 = 0
        local f2_local33 = 0
        local animationId = 20000
        local goaLife = 1
        local turnTarget = TARGET_SOUND
        local random_19 = ai:GetRandam_Int(0, 100)
        if random_19 <= 50 then
            animationId = 20007
        end
        if ai:HasSpecialEffectId(TARGET_SELF, 14007) == false and ai:HasSpecialEffectId(TARGET_SELF, 5031) == false then
            ai:AddTopGoal(GOAL_COMMON_Turn, 5, TARGET_SOUND, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 15, animationId, TARGET_NONE, DIST_None, 0, 0)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5031) == true and ai:HasSpecialEffectId(TARGET_SELF, 14010) == true then
            ai:AddTopGoal(GOAL_COMMON_Wait, goaLife, turnTarget)
        end
        return true
    else
    end
    if f2_arg1 == 463000 and ai:IsCautionState() then
        local goaLife = 15
        local animationId = 3030
        local successDist = 999
        local turnTime_2 = 0
        local turnFaceAngle_2 = 360
        local f2_local33 = 180
        local upAngleThreshold = 180
        local goaLife_2 = 80
        local stopDist = 999
        local walk = true
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, goaLife, animationId, TARGET_SOUND, successDist, turnTime_2, turnFaceAngle_2, upAngleThreshold, upAngleThreshold)
        ai:AddTopGoal(GOAL_COMMON_LeaveTarget, goaLife_2, TARGET_SOUND, stopDist, TARGET_SELF, walk, -1)
        return true
    end
    if f2_arg1 == 506100 and ai:IsBattleState() == false then
        if ai:HasSpecialEffectId(TARGET_SELF, 20011073) == true and ai:HasSpecialEffectId(TARGET_SELF, 20011075) == false then
            local distanceFromTarget = 2
            local directionFromTarget = AI_DIR_TYPE_F
            local warpTarget = TARGET_SOUND
            local turnTarget = TARGET_SOUND
            local f2_local32 = false
            local lineWidth_2 = ai:GetMapHitRadius(TARGET_SELF)
            if ai:GetExistMeshOnLineDistEx(TARGET_SOUND, AI_DIR_TYPE_B, 1 + lineWidth_2, lineWidth_2, 0) >= 3 then
                directionFromTarget = AI_DIR_TYPE_B
                distanceFromTarget = 1
                f2_local32 = true
            elseif ai:GetExistMeshOnLineDistEx(TARGET_SOUND, AI_DIR_TYPE_BR, 1 + lineWidth_2, lineWidth_2, 0) >= 3 then
                directionFromTarget = AI_DIR_TYPE_BR
                distanceFromTarget = 1
                f2_local32 = true
            elseif ai:GetExistMeshOnLineDistEx(TARGET_SOUND, AI_DIR_TYPE_BL, 1 + lineWidth_2, lineWidth_2, 0) >= 3 then
                directionFromTarget = AI_DIR_TYPE_BL
                distanceFromTarget = 1
                f2_local32 = true
            elseif ai:GetExistMeshOnLineDistEx(TARGET_SOUND, AI_DIR_TYPE_L, 1 + lineWidth_2, lineWidth_2, 0) >= 3 then
                directionFromTarget = AI_DIR_TYPE_L
                distanceFromTarget = 1
                f2_local32 = true
            elseif ai:GetExistMeshOnLineDistEx(TARGET_SOUND, AI_DIR_TYPE_R, 1 + lineWidth_2, lineWidth_2, 0) >= 3 then
                directionFromTarget = AI_DIR_TYPE_R
                distanceFromTarget = 1
                f2_local32 = true
            elseif ai:GetExistMeshOnLineDistEx(TARGET_SOUND, AI_DIR_TYPE_F, 1 + lineWidth_2, lineWidth_2, 0) >= 3 then
                directionFromTarget = AI_DIR_TYPE_F
                distanceFromTarget = 1
                f2_local32 = true
            elseif ai:GetExistMeshOnLineDistEx(TARGET_SOUND, AI_DIR_TYPE_B, 1 + lineWidth_2, lineWidth_2, 0) >= 1 then
                directionFromTarget = AI_DIR_TYPE_B
                distanceFromTarget = 0.5
                f2_local32 = true
            elseif ai:GetExistMeshOnLineDistEx(TARGET_SOUND, AI_DIR_TYPE_F, 1 + lineWidth_2, lineWidth_2, 0) >= 1 then
                directionFromTarget = AI_DIR_TYPE_F
                distanceFromTarget = 0.5
                f2_local32 = true
            else
                f2_local32 = false
            end
            if f2_local32 == true then
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_NONE, DIST_None, 0, 180, 180, 180)
                ai:AddTopGoal(GOAL_COMMON_ToTargetWarp, 10, warpTarget, directionFromTarget, distanceFromTarget, turnTarget, -1, -1, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3013, TARGET_SOUND, DIST_None, 0, 180, 180, 180)
                return true
            else
                return false
            end
        elseif ai:IsSearchLowState() == false or ai:IsSearchHighState() == false then
            ai:AddTopGoal(GOAL_COMMON_Wait, 0.1, TARGET_NONE)
            return true
        else
            return false
        end
    end
    if f2_arg1 == 508000 then
        local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
        local distanceEnemy = ai:GetDist(TARGET_ENE_0)
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            return false
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            if ai:HasSpecialEffectId(TARGET_SELF, 20010769) == true then
                return false
            else
                if distanceEnemy < 5.5 then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, ai:GetRandam_Int(0.3, 1.3), TARGET_ENE_0, 10.5, appDist, true, -1)
                end
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 5, 3037, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 20010770) == true or ai:HasSpecialEffectId(TARGET_SELF, 20010776) == true then
            if ai:HasSpecialEffectId(TARGET_SELF, 20010768) == true then
                return false
            else
                if distanceEnemy >= 5.5 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 5.5, appDist, false, -1)
                end
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 5, 3007, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 20010771) == true or ai:HasSpecialEffectId(TARGET_SELF, 20010777) == true then
            if ai:HasSpecialEffectId(TARGET_SELF, 20010768) == true then
                return false
            else
                if distanceEnemy >= 10.5 then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 10.5, appDist, false, -1)
                end
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 5, 3012, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            end
        end
    end
    if f2_arg1 == 502000 then
        if ai:HasSpecialEffectId(TARGET_SELF, 20010081) then
            return false
        else
            local directionFromTarget = AI_DIR_TYPE_FR
            local distanceFromTarget = 10.5
            local animationId = 3003
            local random_17 = ai:GetRandam_Int(1, 100)
            if ai:HasSpecialEffectId(TARGET_SELF, 5401) == true then
                if ai:IsInsideTargetCustom(TARGET_FRI_0, TARGET_ENE_0, AI_DIR_TYPE_R, 180, 180, 100) then
                    directionFromTarget = AI_DIR_TYPE_F
                    distanceFromTarget = 11.5
                    animationId = 3004
                else
                    directionFromTarget = AI_DIR_TYPE_F
                    distanceFromTarget = 11.5
                    animationId = 3006
                end
                ai:AddTopGoal(GOAL_COMMON_ToTargetWarp, 10, TARGET_FRI_0, directionFromTarget, distanceFromTarget, TARGET_ENE_0, -1, -1, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 5, animationId, TARGET_ENE_0, 999, 0, 0, 0, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 5, 3000, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            else
                return false
            end
        end
    end
    if f2_arg1 == 502001 then
        if ai:HasSpecialEffectId(TARGET_SELF, 20010081) then
            return false
        else
            local directionFromTarget = AI_DIR_TYPE_F
            local distanceFromTarget = 10.5
            local animationId = 3005
            local random_17 = ai:GetRandam_Int(1, 100)
            if ai:HasSpecialEffectId(TARGET_SELF, 5401) == true then
                if ai:IsInsideTargetCustom(TARGET_FRI_0, TARGET_ENE_0, AI_DIR_TYPE_R, 180, 180, 100) then
                    directionFromTarget = AI_DIR_TYPE_F
                    distanceFromTarget = 0
                    animationId = 3005
                else
                    directionFromTarget = AI_DIR_TYPE_F
                    distanceFromTarget = 0
                    animationId = 3003
                end
                ai:AddTopGoal(GOAL_COMMON_ToTargetWarp, 10, TARGET_FRI_0, directionFromTarget, distanceFromTarget, TARGET_ENE_0, -1, -1, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 5, animationId, TARGET_ENE_0, 999, 0, 0, 0, 0)
                ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 5, 3000, TARGET_ENE_0, 999, 0, 0, 0, 0)
                return true
            else
                return false
            end
        end
    end
    if f2_arg1 == 502002 and ai:HasSpecialEffectId(TARGET_SELF, 5400) then
        ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 5, 3037, TARGET_ENE_0, 999, 0, 0, 0, 0)
        return true
    else
    end
    if f2_arg1 == 531000 then
        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(10, 12), TARGET_ENE_0, ai:GetRandam_Int(0, 1), 180, true, true, -1)
        return true
    end
    if f2_arg1 == 532000 then
        ai:AddTopGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 2), TARGET_ENE_0, ai:GetRandam_Int(0, 1), 180, true, true, -1)
        return true
    end
    if f2_arg1 == 545000 and ai:HasSpecialEffectId(TARGET_SELF, 20011150) == true then
        local distanceSound_6 = ai:GetDist(TARGET_SOUND)
        local f2_local29 = 0
        local f2_local30 = 1.5
        local random_17 = ai:GetRandam_Float(1, 3)
        ai:AddTopGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_SOUND, DIST_None, 1, 0)
        return true
    end
    if f2_arg1 == 900000 and ai:IsCautionState() then
        local distanceSound_6 = ai:GetDist(TARGET_SOUND)
        local stopDist = ai:GetRandam_Int(5, 20)
        local stopDist_2 = 1
        local moveLife = 5
        local walk = true
        local lookAroundAnimId = 3031
        local lookAroundLife = 5
        local lookAroundAmount = -1
        local lookAroundBeforeMove = true
        local resetMovementPoints = false
        local waitWithLookAround = false
        if ai:GetStringIndexedNumber("COMMON_SoundBehavior_Arrived") == 1 or distanceSound_6 < stopDist then
            ai:AddTopGoal(GOAL_COMMON_WalkAround_Anywhere, -1, stopDist_2, moveLife, walk, lookAroundAnimId, lookAroundLife, lookAroundAmount, lookAroundBeforeMove, resetMovementPoints, waitWithLookAround)
            ai:SetStringIndexedNumber("COMMON_SoundBehavior_Arrived", 1)
        else
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 30, TARGET_SOUND, stopDist, TARGET_SELF, true, false)
        end
        return true
    end
    if f2_arg1 == 901000 and ai:HasSpecialEffectId(TARGET_SELF, 297103) == false then
        if ai:HasSpecialEffectId(TARGET_SELF, 297100) == true then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 8, TARGET_SOUND, ai:GetRandam_Float(1.5, 3), TARGET_SELF, true, false)
            return true
        else
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 8, TARGET_SOUND, ai:GetRandam_Float(1.5, 3), TARGET_SELF, false, false)
            return true
        end
    end
    if f2_arg1 == 902000 then
        if ai:IsBattleState() == true then
            if ai:HasSpecialEffectId(TARGET_SELF, 14476) == true and ai:HasSpecialEffectId(TARGET_SELF, 14473) == true then
                if ai:HasSpecialEffectId(TARGET_SELF, 14458) == true then
                    if ai:HasSpecialEffectId(TARGET_SELF, 14454) == true then
                        return false
                    else
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 4, 3032, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
                        return true
                    end
                elseif ai:HasSpecialEffectId(TARGET_SELF, 14458) == false then
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, 3032, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, 3035, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
                    return true
                end
            elseif ai:HasSpecialEffectId(TARGET_SELF, 14476) == true and ai:HasSpecialEffectId(TARGET_SELF, 14474) == true then
                if ai:IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, 180, 5) then
                    if ai:HasSpecialEffectId(TARGET_SELF, 14454) == true then
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, 3033, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
                        return true
                    else
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 4, 3032, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
                        ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, 3033, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
                        return true
                    end
                elseif ai:HasSpecialEffectId(TARGET_SELF, 14454) == true then
                    return false
                else
                    ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 4, 3032, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
                    return true
                end
            end
        elseif ai:IsBattleState() == false then
            if ai:HasSpecialEffectId(TARGET_SELF, 14454) == true then
                return false
            else
                ai:AddTopGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 4, 3032, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
                return false
            end
        end
    end
    return false
end

