function Platoon002000_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(false)
    f1_arg0:SetTimer(0, 2)
end

function Platoon002000_Activate(ai)
end

function Platoon002000_Deactivate(f3_arg0)
end

function Platoon002000_Update(ai)
    ai:SetEnablePlatoonMove(false)
    if ai:GetTeamDefeatEntityId() > 0 and ai:IsExistTargetTeamDefeat() == false then
        ai:SendCommandAll(PLAN_PLATOON_COMMAND__BUDDY_RETURN)
    else
        ai:SendCommandAll(PLAN_PLATOON_COMMAND__BUDDY_BATTLE)
    end
end

