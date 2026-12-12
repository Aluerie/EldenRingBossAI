function Platoon000700_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    f1_arg0:SetFormationParam(1, 0, -5)
    f1_arg0:SetFormationParam(2, 3, -6)
    f1_arg0:SetFormationParam(3, -2, -8)
    f1_arg0:SetFormationParam(4, 1, -11)
    f1_arg0:SetFormationParam(5, -4, -15)
    f1_arg0:SetFormationParam(6, 2, -17)
    f1_arg0:SetBaseMoveRate(0, 8)
end

function Platoon000700_Activate(ai)
end

function Platoon000700_Deactivate(f3_arg0)
end

function Platoon000700_Update(ai)
    Platoon_Common_Act(ai, 1)
end

