function Platoon000443_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    f1_arg0:SetFormationParam(1, 0, -2)
    f1_arg0:SetFormationParam(2, 0, -4)
    f1_arg0:SetFormationParam(3, 0, -6)
    f1_arg0:SetFormationParam(4, 0, -8)
    f1_arg0:SetBaseMoveRate(0, 1.5)
end

function Platoon000443_Activate(ai)
end

function Platoon000443_Deactivate(f3_arg0)
end

function Platoon000443_Update(ai)
    Platoon_Common_Act(ai, 1)
end

