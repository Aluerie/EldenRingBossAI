function Platoon_Common_Act(f1_arg0, f1_arg1, f1_arg2)
    local f1_local0 = 10
    local f1_local1 = 5
    local f1_local2 = 5
    local f1_local3 = 1.5
    local f1_local4 = 0.7
    local f1_local5 = 4
    if f1_arg2 ~= nil then
        f1_local0 = f1_local0 * f1_arg2
        f1_local1 = f1_local1 * f1_arg2
        f1_local2 = f1_local2 * f1_arg2
        f1_local5 = f1_local5 * f1_arg2
    end
    local f1_local6 = 0
    local f1_local7 = 0
    local f1_local8 = -1
    local f1_local9 = 0
    for f1_local10 = f1_arg0:GetMemberNum() - 1, 0, -1 do
        local ai = f1_arg0:GetMemberAI(f1_local10)
        if ai ~= nill then
            if f1_local10 == 0 then
                local f1_local14 = ai:GetPrevMovePointNumber()
                if f1_arg0:GetNumber(50) ~= f1_local14 then
                    f1_local9 = 1
                end
                f1_arg0:SetNumber(50, f1_local14)
                f1_local8 = ai:GetMovePointActionId(f1_local14)
            else
                local distanceFormation = ai:GetDist(TARGET_TEAM_FORMATION)
                f1_local6 = f1_local6 + 1
                if f1_local5 < distanceFormation then
                    f1_local7 = f1_local7 + 1
                end
            end
        end
    end
    for f1_local10 = f1_arg0:GetMemberNum() - 1, 0, -1 do
        local ai = f1_arg0:GetMemberAI(f1_local10)
        if ai ~= nill then
            if f1_local10 == 0 then
                if f1_local7 == f1_local6 and f1_arg1 == 1 then
                    f1_arg0:SendCommand(f1_local10, PLAN_PLATOON_COMMAND__WAIT)
                elseif f1_local6 == 0 and f1_arg1 == 1 then
                    f1_arg0:SendCommand(f1_local10, PLAN_PLATOON_COMMAND__WAIT)
                else
                    f1_arg0:SetMoveRate(f1_local10, 1)
                    f1_arg0:SendCommand(f1_local10, PLAN_PLATOON_COMMAND__MOVE)
                end
            else
                local distanceFormation = ai:GetDist(TARGET_TEAM_FORMATION)
                local f1_local15 = 0
                if ai:HasSpecialEffectId(TARGET_SELF, 5002) then
                    f1_arg0:SetMoveRate(f1_local10, 1)
                elseif f1_local0 < distanceFormation then
                    f1_arg0:SetMoveRate(f1_local10, f1_local3)
                elseif f1_local1 < distanceFormation then
                    f1_local15 = 1 + (distanceFormation - f1_local1) / (f1_local0 - f1_local1) * (f1_local3 - 1)
                    f1_arg0:SetMoveRate(f1_local10, f1_local15)
                elseif distanceFormation < f1_local2 then
                    f1_local15 = 1 + (f1_local2 - distanceFormation) / f1_local2 * (f1_local4 - 1)
                    f1_arg0:SetMoveRate(f1_local10, f1_local15)
                else
                    f1_arg0:SetMoveRate(f1_local10, 1)
                end
                if f1_local9 == 1 then
                    f1_arg0:SendCommand(f1_local10, PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR_RESET, f1_local8)
                elseif f1_local8 ~= -1 then
                    math.randomseed(f1_local10 + f1_arg0:GetNumber(50) + f1_local8)
                    local f1_local16 = math.random()
                    f1_arg0:SendCommand(f1_local10, PLAN_PLATOON_COMMAND__PATROL_BEHAVIOR, f1_local8, f1_local16)
                else
                    f1_arg0:SendCommand(f1_local10, PLAN_PLATOON_COMMAND__MOVE, f1_local8)
                end
            end
        end
    end


end

function Platoon_Common_SpeedControl(f2_arg0, f2_arg1)
    for f2_local0 = f2_arg0:GetMemberNum() - 1, 0, -1 do
        local ai = f2_arg0:GetMemberAI(f2_local0)
        if ai ~= nill then
            if f2_local0 == 0 then
                if distantChara == activeChara then
                    f2_arg0:SetMoveRate(f2_local0, 0)
                elseif activeChara == 0 then
                    f2_arg0:SetMoveRate(f2_local0, 0)
                elseif f2_arg1 then
                    f2_arg0:SetMoveRate(f2_local0, 0)
                else
                    f2_arg0:SetMoveRate(f2_local0, 1)
                end
            else
                local distanceFormation = ai:GetDist(TARGET_TEAM_FORMATION)
                local f2_local5 = 0
                if ai:HasSpecialEffectId(TARGET_SELF, 5002) then
                    f2_arg0:SetMoveRate(f2_local0, 1)
                elseif distanceFormation > maxMoveRateThresholdDist then
                    f2_arg0:SetMoveRate(f2_local0, maxMoveRate)
                elseif distanceFormation > increaseMoveRateThresholdDist then
                    f2_local5 = 1 + (distanceFormation - increaseMoveRateThresholdDist) / (maxMoveRateThresholdDist - increaseMoveRateThresholdDist) * (maxMoveRate - 1)
                    f2_arg0:SetMoveRate(f2_local0, f2_local5)
                elseif distanceFormation < decreaseMoveRateThresholdDist then
                    f2_local5 = 1 + (decreaseMoveRateThresholdDist - distanceFormation) / decreaseMoveRateThresholdDist * (minMoveRate - 1)
                    f2_arg0:SetMoveRate(f2_local0, f2_local5)
                else
                    f2_arg0:SetMoveRate(f2_local0, 1)
                end
            end
        end
    end

end

