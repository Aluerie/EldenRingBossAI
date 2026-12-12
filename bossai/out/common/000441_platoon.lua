function Platoon000441_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    f1_arg0:SetFormationParam(1, -1.1, -2)
    f1_arg0:SetFormationParam(2, 1.1, -2)
    f1_arg0:SetFormationParam(3, 0, -5)
    f1_arg0:SetFormationParam(4, 0, -8.5)
    f1_arg0:SetBaseMoveRate(0, 1.5)
end

function Platoon000441_Activate(ai)
end

function Platoon000441_Deactivate(f3_arg0)
end

function Platoon000441_Update(ai)
    Platoon_Common_Act(ai, 1)
end

