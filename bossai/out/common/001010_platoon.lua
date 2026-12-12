function Platoon001010_Initialize(f1_arg0)
end

function Platoon001010_Activate(ai)
end

function Platoon001010_Deactivate(f3_arg0)
end

function Platoon001010_Update(ai)
    local ai_2 = ai:GetMemberAI(0)
    ai_2:SetNumber(15, 10)
    if ai_2:IsEventFlag(13002821) == false and ai_2:HasSpecialEffectId(TARGET_SELF, 15259) == false then
        local f4_local1 = 0
        local f4_local2 = 0
        ai_2:SetNumber(15, 11)
        local f4_local3 = {}
        local f4_local4 = 1
        local f4_local5 = 3
        local distanceLeader = nil
        for f4_local7 = f4_local4, f4_local5, 1 do
            ai_2 = ai:GetMemberAI(f4_local7)
            if ai_2 ~= nil then
                distanceLeader = ai_2:GetDist(TARGET_TEAM_LEADER)
                if distanceLeader >= 3 and ai_2:IsInsideTargetCustom(TARGET_TEAM_LEADER, TARGET_SELF, AI_DIR_TYPE_B, 180, -1, 16) then
                    f4_local3[f4_local7] = 1
                else
                    f4_local3[f4_local7] = 0
                end
            end
        end
        ai_2 = ai:GetMemberAI(0)
        if f4_local3[1] == 1 then
            if ai_2:IsEventFlag(13002822) == false then
                ai_2:SetEventFlag(13002822, true)
                ai_2:SetEventFlag(13002821, true)
            end
        elseif ai_2:IsEventFlag(13002822) == true then
            ai_2:SetEventFlag(13002822, false)
            ai_2:SetEventFlag(13002821, true)
        end
        if f4_local3[2] == 1 then
            if ai_2:IsEventFlag(13002823) == false then
                ai_2:SetEventFlag(13002823, true)
                ai_2:SetEventFlag(13002821, true)
            end
        elseif ai_2:IsEventFlag(13002823) == true then
            ai_2:SetEventFlag(13002823, false)
            ai_2:SetEventFlag(13002821, true)
        end
        if f4_local3[3] == 1 then
            if ai_2:IsEventFlag(13002824) == false then
                ai_2:SetEventFlag(13002824, true)
                ai_2:SetEventFlag(13002821, true)
            end
        elseif ai_2:IsEventFlag(13002824) == true then
            ai_2:SetEventFlag(13002824, false)
            ai_2:SetEventFlag(13002821, true)
        end
        if f4_local3[4] == 1 then
            if ai_2:IsEventFlag(13002825) == false then
                ai_2:SetEventFlag(13002825, true)
                ai_2:SetEventFlag(13002821, true)
            end
        elseif ai_2:IsEventFlag(13002825) == true then
            ai_2:SetEventFlag(13002825, false)
            ai_2:SetEventFlag(13002821, true)
        end
        if f4_local3[5] == 1 then
            if ai_2:IsEventFlag(13002826) == false then
                ai_2:SetEventFlag(13002826, true)
                ai_2:SetEventFlag(13002821, true)
            end
        elseif ai_2:IsEventFlag(13002826) == true then
            ai_2:SetEventFlag(13002826, false)
            ai_2:SetEventFlag(13002821, true)
        end
        if f4_local3[6] == 1 then
            if ai_2:IsEventFlag(13002827) == false then
                ai_2:SetEventFlag(13002827, true)
                ai_2:SetEventFlag(13002821, true)
            end
        elseif ai_2:IsEventFlag(13002827) == true then
            ai_2:SetEventFlag(13002827, false)
            ai_2:SetEventFlag(13002821, true)
        end

    end
end

