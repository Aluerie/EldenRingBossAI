function Platoon410000_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(false)
end

function Platoon410000_Activate(ai)
end

function Platoon410000_Deactivate(f3_arg0)
end

function Platoon410000_Update(ai)
    local f4_local0 = 100
    local f4_local1 = 101
    local f4_local2 = 0
    for f4_local3 = ai:GetMemberNum() - 1, 0, -1 do
        local ai_2 = ai:GetMemberAI(f4_local3)
        if ai_2 ~= nill and ai_2:GetHpRate(TARGET_SELF) <= 0 then
            f4_local2 = f4_local2 + 1
        end
    end
    local f4_local3 = ai:GetMemberNum() / 2
    if math.floor(ai:GetMemberNum() / 2) <= f4_local2 then
        ai:SendCommandAll(f4_local1)
    else
        ai:SendCommandAll(f4_local0)
    end

end

