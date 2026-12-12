function Platoon214010_Initialize(f1_arg0)
    f1_arg0:SetEnablePlatoonMove(true)
    f1_arg0:SetFormationType(0, 2)
    f1_arg0:SetFormationParam(0, 0, 0)
    f1_arg0:SetFormationParam(1, 0, 0)
    f1_arg0:SetFormationParam(2, -0.6, -3)
    f1_arg0:SetFormationParam(3, -0.3, -4.5)
    f1_arg0:SetBaseMoveRate(0, 1.5)
    f1_arg0:SetBaseMoveRate(1, 1)
    f1_arg0:SetBaseMoveRate(2, 1)
    f1_arg0:SetBaseMoveRate(3, 1)
end

function Platoon214010_Activate(ai)
end

function Platoon214010_Deactivate(f3_arg0)
end

function Platoon214010_Update(ai)
    Platoon_Common_Act(ai, 1)
end

