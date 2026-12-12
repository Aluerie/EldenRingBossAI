function Platoon010000_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    f1_arg0:SetFormationParam(1, 0, -0.8)
    f1_arg0:SetFormationParam(2, 2, -2)
    f1_arg0:SetFormationParam(3, -2, -3)
    f1_arg0:SetFormationParam(4, 1, -5)
    f1_arg0:SetFormationParam(5, -1, -6)
end

function Platoon010000_Activate(ai)
end

function Platoon010000_Deactivate(f3_arg0)
end

function Platoon010000_Update(ai)
    Platoon_Common_Act(ai, 0)
end

