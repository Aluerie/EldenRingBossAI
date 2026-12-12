function Platoon000320_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    f1_arg0:SetFormationParam(1, 4, 4)
    f1_arg0:SetFormationParam(2, -4, 4)
    f1_arg0:SetFormationParam(3, 0, -10)
    f1_arg0:SetFormationParam(4, 0, -22)
    f1_arg0:SetFormationParam(5, -7, -17)
    f1_arg0:SetFormationParam(6, 7, -17)
    f1_arg0:SetFormationParam(30, 4.5, -20)
    f1_arg0:SetFormationParam(31, -4.5, -20)
    f1_arg0:SetFormationParam(28, -7, -17)
    f1_arg0:SetFormationParam(29, 7, -17)
    f1_arg0:SetFormationParam(7, 5, -8)
    f1_arg0:SetFormationParam(8, -5, -8)
    f1_arg0:SetFormationParam(9, 5, -12)
    f1_arg0:SetFormationParam(10, -5, -12)
    f1_arg0:SetFormationParam(11, 5, -16)
    f1_arg0:SetFormationParam(12, -5, -16)
    f1_arg0:SetFormationParam(13, 1, -25)
    f1_arg0:SetFormationParam(14, -2, -26)
    f1_arg0:SetFormationParam(15, 5, -27)
    f1_arg0:SetFormationParam(16, -1, -28)
    f1_arg0:SetFormationParam(17, 1, -28)
    f1_arg0:SetFormationParam(18, -2, -30)
    f1_arg0:SetFormationParam(19, 2, -31)
    f1_arg0:SetFormationParam(20, 1, -32)
    f1_arg0:SetFormationParam(21, 0, -33)
    f1_arg0:SetFormationParam(22, -5, -37)
    f1_arg0:SetFormationParam(23, 0, -37)
    f1_arg0:SetFormationParam(24, 5, -4)
    f1_arg0:SetFormationParam(25, -5, -4)
    f1_arg0:SetFormationParam(26, 40, 0)
    f1_arg0:SetFormationParam(27, 0, -70)
    f1_arg0:SetBaseMoveRate(0, 1)
    f1_arg0:SetBaseMoveRate(1, 0.35)
    f1_arg0:SetBaseMoveRate(2, 0.35)
    f1_arg0:SetBaseMoveRate(4, 0.5)
    f1_arg0:SetBaseMoveRate(5, 0.5)
    f1_arg0:SetBaseMoveRate(6, 0.5)
    f1_arg0:SetBaseMoveRate(30, 0.5)
    f1_arg0:SetBaseMoveRate(31, 0.5)
    f1_arg0:SetBaseMoveRate(28, 0.5)
    f1_arg0:SetBaseMoveRate(29, 0.5)
    f1_arg0:SetBaseMoveRate(7, 0.5)
    f1_arg0:SetBaseMoveRate(8, 0.5)
    f1_arg0:SetBaseMoveRate(9, 0.5)
    f1_arg0:SetBaseMoveRate(10, 0.5)
    f1_arg0:SetBaseMoveRate(11, 0.5)
    f1_arg0:SetBaseMoveRate(12, 0.5)
    f1_arg0:SetBaseMoveRate(13, 0.5)
    f1_arg0:SetBaseMoveRate(14, 0.5)
    f1_arg0:SetBaseMoveRate(15, 0.5)
    f1_arg0:SetBaseMoveRate(16, 0.5)
    f1_arg0:SetBaseMoveRate(17, 0.5)
    f1_arg0:SetBaseMoveRate(18, 0.5)
    f1_arg0:SetBaseMoveRate(19, 0.5)
    f1_arg0:SetBaseMoveRate(20, 0.5)
    f1_arg0:SetBaseMoveRate(21, 0.5)
    f1_arg0:SetBaseMoveRate(22, 0.5)
    f1_arg0:SetBaseMoveRate(23, 0.5)
    f1_arg0:SetBaseMoveRate(24, 0.5)
    f1_arg0:SetBaseMoveRate(25, 0.5)
    f1_arg0:SetBaseMoveRate(26, 0.8)
    f1_arg0:SetBaseMoveRate(27, 0.8)
end

function Platoon000320_Activate(ai)
end

function Platoon000320_Deactivate(f3_arg0)
end

function Platoon000320_Update(ai)
    local f4_local0 = 10
    local f4_local1 = 5
    local f4_local2 = 5
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 1.7
    local f4_local6 = 0.5
    local f4_local7 = 4
    local f4_local8 = 6
    local f4_local9 = 0
    local f4_local10 = 0
    local f4_local11 = 0
    local f4_local12 = 0
    local f4_local13 = 0
    local f4_local14 = 0
    local f4_local15 = 0
    local f4_local16 = 0
    local f4_local17 = 0
    local f4_local18 = 0
    local f4_local19 = 0
    for target = ai:GetMemberNum() - 1, 0, -1 do
        local ai_2 = ai:GetMemberAI(target)
        if ai_2 == nil or target == 0 then
        else
            local distanceFormation = ai_2:GetDist(TARGET_TEAM_FORMATION)
            f4_local3 = f4_local3 + 1
            if f4_local7 < distanceFormation then
                f4_local4 = f4_local4 + 1
                if target == 3 then
                    if ai_2:HasSpecialEffectId(TARGET_SELF, 11501) then
                        distanceFormation = distanceFormation - 8.4
                    end
                    if f4_local8 < distanceFormation then
                        f4_local10 = 1
                    end
                end
            end
        end
        if target == 0 then
            if ai:HasSpecialEffectId(target, 5555) == true then
                f4_local9 = 1
            end
        elseif target == 1 or target == 2 then
            if ai:GetHpRate(target) <= 0 then
                f4_local15 = 1
            end
            if ai:HasSpecialEffectId(target, 5551) == true then
                f4_local14 = 1
            end
            if ai:HasSpecialEffectId(target, 5550) == false then
                f4_local13 = 1
            end
        elseif target == 3 then
            if ai:GetHpRate(target) <= 0 then
                f4_local11 = 1
            end
            if ai:HasSpecialEffectId(target, 5558) == false then
                f4_local12 = 1
            end
        elseif ai:HasSpecialEffectId(target, 5560) == false then
            f4_local16 = f4_local16 + 1
            if ai:GetHpRate(target) <= 0 then
                f4_local17 = f4_local17 + 1
            end
        end
    end
    if f4_local16 > 0 and f4_local17 == f4_local16 then
        f4_local18 = 1
    end
    if f4_local15 == 1 or f4_local11 == 1 or f4_local14 == 1 then
        f4_local19 = 1
        f4_local18 = 1
    end
    for target = ai:GetMemberNum() - 1, 0, -1 do
        local ai_2 = ai:GetMemberAI(target)
        if ai_2 ~= nill then
            if target == 0 then
                if f4_local9 == 1 then
                    ai:SendCommand(target, PLAN_PLATOON_COMMAND__PATROLEND)
                elseif f4_local4 == f4_local3 or f4_local10 == 1 or f4_local12 == 1 then
                    ai:SendCommand(target, PLAN_PLATOON_COMMAND__WAIT)
                elseif f4_local19 == 1 then
                    ai:SendCommand(target, PLAN_PLATOON_COMMAND__WAIT)
                    ai:SetEnableDeactiveMove(false)
                elseif f4_local13 == 1 then
                    ai:SendCommand(target, PLAN_PLATOON_COMMAND__WAIT)
                elseif f4_local3 == 0 then
                    ai:SendCommand(target, PLAN_PLATOON_COMMAND__WAIT)
                else
                    ai:SetMoveRate(target, 1)
                    ai:SendCommand(target, PLAN_PLATOON_COMMAND__MOVE)
                end
            else
                local f4_local24 = 0
                if target == 1 or target == 2 then
                    if f4_local9 == 1 then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__PATROLEND)
                        ai:SetNumber(12, PLAN_PLATOON_COMMAND__PATROLEND)
                    elseif f4_local19 == 1 then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__STOP)
                        ai:SetNumber(12, PLAN_PLATOON_COMMAND__STOP)
                    elseif f4_local13 == 1 or f4_local12 == 1 then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__WAIT)
                        ai:SetNumber(12, PLAN_PLATOON_COMMAND__WAIT)
                    else
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__MOVE)
                        ai:SetNumber(12, PLAN_PLATOON_COMMAND__MOVE)
                        f4_local24 = 1
                    end
                elseif target == 3 then
                    if f4_local9 == 1 then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__PATROLEND)
                        ai:SetNumber(13, PLAN_PLATOON_COMMAND__PATROLEND)
                    elseif f4_local19 == 1 then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__STOP)
                        ai:SetNumber(13, PLAN_PLATOON_COMMAND__STOP)
                    elseif f4_local13 == 1 then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__WAIT)
                        ai:SetNumber(13, PLAN_PLATOON_COMMAND__WAIT)
                    else
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__MOVE)
                        ai:SetNumber(13, PLAN_PLATOON_COMMAND__MOVE)
                        f4_local24 = 1
                    end
                else
                    if f4_local18 == 1 and ai_2:HasSpecialEffectId(TARGET_SELF, 5560) then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__RUN)
                        ai:SetNumber(14, 1)
                    elseif f4_local9 == 1 then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__PATROLEND_WITHWALKAROUND)
                        ai:SetNumber(14, PLAN_PLATOON_COMMAND__PATROLEND_WITHWALKAROUND)
                    elseif f4_local19 == 1 then
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__STOPEND_WITHWALKAROUND)
                        ai:SetNumber(15, PLAN_PLATOON_COMMAND__STOPEND_WITHWALKAROUND)
                    else
                        ai:SendCommand(target, PLAN_PLATOON_COMMAND__MOVE)
                        ai:SetNumber(15, PLAN_PLATOON_COMMAND__MOVE)
                        f4_local24 = 1
                    end
                    if f4_local18 == 0 then
                        ai:SetNumber(14, 0)
                    end
                end
                if f4_local24 == 1 then
                    local distanceFormation = ai_2:GetDist(TARGET_TEAM_FORMATION)
                    local f4_local26 = 0
                    if ai_2:HasSpecialEffectId(TARGET_SELF, 5002) then
                        ai:SetMoveRate(target, 1)
                    elseif f4_local0 < distanceFormation then
                        ai:SetMoveRate(target, f4_local5)
                    elseif f4_local1 < distanceFormation then
                        f4_local26 = 1 + (distanceFormation - f4_local1) / (f4_local0 - f4_local1) * (f4_local5 - 1)
                        ai:SetMoveRate(target, f4_local26)
                    elseif distanceFormation < f4_local2 then
                        f4_local26 = 1 + (f4_local2 - distanceFormation) / f4_local2 * (f4_local6 - 1)
                        ai:SetMoveRate(target, f4_local26)
                    else
                        ai:SetMoveRate(target, 1)
                    end
                end
            end
        end
    end
    ai:SetNumber(0, f4_local16)
    ai:SetNumber(1, f4_local17)
    ai:SetNumber(2, f4_local18)
    ai:SetNumber(3, f4_local19)
    ai:SetNumber(4, f4_local15)
    ai:SetNumber(5, f4_local11)
    ai:SetNumber(6, f4_local13)
    ai:SetNumber(7, f4_local3)
    ai:SetNumber(8, f4_local4)
    ai:SetNumber(9, f4_local12)


end

