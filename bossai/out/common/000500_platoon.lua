function Platoon000500_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    local f1_local0 = 0
    for f1_local1 = 1, f1_arg0:GetMemberNum() - 1, 1 do
        f1_local0 = f1_local1
        f1_arg0:SetFormationParam(f1_local1, 0, -(f1_local0 * 3))
    end
    f1_arg0:SetBaseMoveRate(0, 1.5)
    for f1_local1 = 1, f1_arg0:GetMemberNum() - 1, 1 do
        f1_arg0:SetBaseMoveRate(f1_local1, 1)
    end
    if f1_arg0:GetMemberNum() > 7 then
        for f1_local1 = f1_arg0:GetMemberNum() - 2, f1_arg0:GetMemberNum() - 1, 1 do
            f1_arg0:SetBaseMoveRate(f1_local1, 3)
        end
    end


end

function Platoon000500_Activate(ai)
end

function Platoon000500_Deactivate(f3_arg0)
end

function Platoon000500_Update(ai)
    local ai_2 = ai:GetMemberAI(0)
    local eventRequest = ai_2:GetEventRequest()
    if eventRequest == 4599 then
        for f4_local2 = 0, ai:GetMemberNum() - 1, 1 do
            ai:SetBaseMoveRate(f4_local2, 5)
        end
    end
    Platoon_Common_Act(ai, 1)
end

