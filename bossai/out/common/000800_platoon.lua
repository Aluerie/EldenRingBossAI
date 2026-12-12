function Platoon000800_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    f1_arg0:SetFormationParam(1, 0, 0)
    f1_arg0:SetFormationParam(2, 3, -3)
    f1_arg0:SetFormationParam(3, -2, -6)
    f1_arg0:SetFormationParam(4, 1, -9)
    f1_arg0:SetFormationParam(5, -1, -12)
    f1_arg0:SetBaseMoveRate(0, 7.5)
end

function Platoon000800_Activate(ai)
end

function Platoon000800_Deactivate(f3_arg0)
end

function Platoon000800_Update(ai)
    Platoon_Common_Act(ai, 1)
end

