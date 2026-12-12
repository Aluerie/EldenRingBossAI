function Platoon000600_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    f1_arg0:SetFormationParam(1, 5, 9)
    f1_arg0:SetFormationParam(2, -5, 9)
    f1_arg0:SetFormationParam(3, 0, -4)
    f1_arg0:SetBaseMoveRate(0, 1.6)
    f1_arg0:SetBaseMoveRate(3, 0.8)
    f1_arg0:SetBaseMoveRate(1, 1.2)
    f1_arg0:SetBaseMoveRate(2, 1.2)
end

function Platoon000600_Activate(ai)
end

function Platoon000600_Deactivate(f3_arg0)
end

function Platoon000600_Update(ai)
    Platoon_Common_Act(ai, 1)
end

