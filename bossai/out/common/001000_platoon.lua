function Platoon001000_Initialize(f1_arg0)
end

function Platoon001000_Activate(ai)
end

function Platoon001000_Deactivate(f3_arg0)
end

function Platoon001000_Update(ai)
    local ai_2 = ai:GetMemberAI(0)
    local f4_local1 = false
    local f4_local2 = 0
    local f4_local3 = 0
    if ai_2 ~= nil then
        if ai_2:HasSpecialEffectId(TARGET_SELF, 13600) == true and ai:GetNumber(0) ~= 1 then
            f4_local1 = true
            if ai_2:HasSpecialEffectId(TARGET_SELF, 13601) == true then
                f4_local2 = 1
                f4_local3 = 7
            elseif ai_2:HasSpecialEffectId(TARGET_SELF, 13602) == true then
                f4_local2 = 8
                f4_local3 = 14
            elseif ai_2:HasSpecialEffectId(TARGET_SELF, 13603) == true then
                f4_local2 = 15
                f4_local3 = 21
            elseif ai_2:HasSpecialEffectId(TARGET_SELF, 13604) == true then
                f4_local2 = 22
                f4_local3 = 28
            elseif ai_2:HasSpecialEffectId(TARGET_SELF, 5024) == true then
                f4_local2 = 29
                f4_local3 = 31
            else
                f4_local2 = 0
                f4_local3 = 0
            end
            ai:SetNumber(0, 1)
        elseif ai_2:HasSpecialEffectId(TARGET_SELF, 13600) == false then
            ai:SetNumber(0, 0)
        end
    end
    if f4_local1 == true then
        local f4_local4 = 0
        local distanceLeader = 0
        local f4_local6 = 0
        local f4_local7 = 0
        local f4_local8 = {}
        local f4_local9 = 0
        local f4_local10 = {}
        local f4_local11 = 0
        for f4_local12 = f4_local2, f4_local3, 1 do
            ai_2 = ai:GetMemberAI(f4_local12)
            if ai_2 ~= nil and ai_2:HasSpecialEffectId(TARGET_SELF, 13605) == true and ai_2:GetHp(TARGET_SELF) > 0 then
                distanceLeader = ai_2:GetDist(TARGET_TEAM_LEADER)
                f4_local8[f4_local9] = f4_local12
                f4_local9 = f4_local9 + 1
                if ai_2:HasSpecialEffectId(TARGET_TEAM_LEADER, 13602) == true then
                    if ai_2:GetDist(TARGET_LOCALPLAYER) > 30 and ai_2:GetDist(TARGET_LOCALPLAYER) < 60 then
                        f4_local10[f4_local11] = f4_local12
                        f4_local11 = f4_local11 + 1
                    end
                elseif ai_2:GetDist(TARGET_LOCALPLAYER) > 15 and ai_2:GetDist(TARGET_LOCALPLAYER) < 30 then
                    f4_local10[f4_local11] = f4_local12
                    f4_local11 = f4_local11 + 1
                end
            end
        end
        ai_2 = ai:GetMemberAI(0)
        if ai_2 ~= nil then
            if f4_local11 > 0 then
                f4_local7 = f4_local10[ai_2:GetRandam_Int(0, f4_local11 - 1)]
            else
                f4_local7 = f4_local8[ai_2:GetRandam_Int(0, f4_local9 - 1)]
            end
        end
        local f4_local12 = nil
        if f4_local7 == 1 then
            f4_local12 = 12092870
        elseif f4_local7 == 2 then
            f4_local12 = 12092871
        elseif f4_local7 == 3 then
            f4_local12 = 12092872
        elseif f4_local7 == 4 then
            f4_local12 = 12092873
        elseif f4_local7 == 5 then
            f4_local12 = 12092874
        elseif f4_local7 == 6 then
            f4_local12 = 12092875
        elseif f4_local7 == 7 then
            f4_local12 = 12092876
        elseif f4_local7 == 8 then
            f4_local12 = 12092877
        elseif f4_local7 == 9 then
            f4_local12 = 12092878
        elseif f4_local7 == 10 then
            f4_local12 = 12092879
        elseif f4_local7 == 11 then
            f4_local12 = 12092880
        elseif f4_local7 == 12 then
            f4_local12 = 12092881
        elseif f4_local7 == 13 then
            f4_local12 = 12092882
        elseif f4_local7 == 14 then
            f4_local12 = 12092883
        elseif f4_local7 == 15 then
            f4_local12 = 12092884
        elseif f4_local7 == 16 then
            f4_local12 = 12092885
        elseif f4_local7 == 17 then
            f4_local12 = 12092886
        elseif f4_local7 == 18 then
            f4_local12 = 12092887
        elseif f4_local7 == 19 then
            f4_local12 = 12092888
        elseif f4_local7 == 20 then
            f4_local12 = 12092889
        elseif f4_local7 == 21 then
            f4_local12 = 12092890
        elseif f4_local7 == 22 then
            f4_local12 = 12092891
        elseif f4_local7 == 23 then
            f4_local12 = 12092892
        elseif f4_local7 == 24 then
            f4_local12 = 12092893
        elseif f4_local7 == 25 then
            f4_local12 = 12092894
        elseif f4_local7 == 26 then
            f4_local12 = 12092895
        elseif f4_local7 == 27 then
            f4_local12 = 12092896
        elseif f4_local7 == 28 then
            f4_local12 = 12092897
        elseif f4_local7 == 29 then
            f4_local12 = 12092898
        elseif f4_local7 == 30 then
            f4_local12 = 12092899
        elseif f4_local7 == 31 then
            f4_local12 = 12092900
        else
            f4_local12 = 12092901
        end
        if f4_local12 ~= 0 then
            ai_2:SetEventFlag(f4_local12, true)
        end

    end
end

