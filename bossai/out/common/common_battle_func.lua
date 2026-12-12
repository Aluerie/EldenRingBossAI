function Common_Clear_Param(f1_arg0, f1_arg1)
    local f1_local0 = 1
    for f1_local1 = 1, 50, 1 do
        f1_arg0[f1_local1] = 0
        f1_arg1[f1_local1] = nil
    end

end

function Common_Battle_Activate(ai, goal, f2_arg2, f2_arg3, f2_arg4)
    local f2_local0 = {}
    local f2_local1 = {}
    local max = 0
    local f2_local3 = 1
    for f2_local4 = 1, 50, 1 do
        if f2_arg3[f2_local4] ~= nil then
            f2_local0[f2_local4] = f2_arg3[f2_local4]
        else
            f2_local0[f2_local4] = REGIST_FUNC(ai, goal, errorAct)
        end
        f2_local1[f2_local4] = f2_arg2[f2_local4]
        max = max + f2_local1[f2_local4]
    end
    local f2_local4 = 0
    local f2_local5 = ai:DbgGetForceActIdx()
    if 0 < f2_local5 and f2_local5 <= 50 then
        f2_local4 = f2_local0[f2_local5]()
        ai:DbgSetLastActIdx(f2_local5)
    else
        local random = ai:GetRandam_Int(1, max)
        local f2_local7 = 0
        local f2_local8 = 1
        for f2_local9 = 1, 50, 1 do
            f2_local7 = f2_local7 + f2_local1[f2_local9]
            if random <= f2_local7 then
                f2_local4 = f2_local0[f2_local9]()
                ai:DbgSetLastActIdx(f2_local9)
                f2_local9 = 50
            end
        end
    end
    local random = ai:GetRandam_Int(1, 100)
    if f2_local4 == nil or f2_arg4 == nil then
        f2_local4 = 0
    end
    if random <= f2_local4 then
        f2_arg4()
    end

end

function errorAct(f3_arg0, goal, f3_arg2)
    goal:AddSubGoal(GOAL_COMMON_ErrorNotification, 5, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Common_Battle_Activate_ForCommonNPC(ai, f4_arg1, f4_arg2, f4_arg3, f4_arg4)
    local f4_local0 = {}
    local f4_local1 = {}
    local max = 0
    local f4_local3 = 1
    for f4_local4 = 1, 500, 1 do
        if f4_arg3[f4_local4] ~= nil then
            f4_local0[f4_local4] = f4_arg3[f4_local4]
        else
            f4_local0[f4_local4] = REGIST_FUNC(ai, f4_arg1, errorAct)
        end
        if f4_arg2[f4_local4] ~= nil then
            if f4_arg2[f4_local4] < 0 then
                f4_local1[f4_local4] = 0
            else
                f4_local1[f4_local4] = f4_arg2[f4_local4]
                max = max + f4_local1[f4_local4]
            end
        else
        end
    end
    local f4_local4 = 0
    local f4_local5 = ai:DbgGetForceActIdx()
    if 0 < f4_local5 and f4_local5 <= 500 then
        f4_local4 = f4_local0[f4_local5]()
        ai:DbgSetLastActIdx(f4_local5)
    else
        local random = ai:GetRandam_Int(1, max)
        local f4_local7 = 0
        local f4_local8 = 1
        for f4_local9 = 1, 500, 1 do
            if f4_local1[f4_local9] ~= nil then
                f4_local7 = f4_local7 + f4_local1[f4_local9]
                if random <= f4_local7 then
                    f4_local4 = f4_local0[f4_local9]()
                    ai:DbgSetLastActIdx(f4_local9)
                    f4_local9 = 500
                else
                end
            end
        end
    end
    local random = ai:GetRandam_Int(1, 100)
    if f4_local4 == nil or f4_arg4 == nil then
        f4_local4 = 0
    end
    if random <= f4_local4 then
        f4_arg4()
    end

end

function ResetActPerArr_ForCommonNPC(f5_arg0)
    local f5_local0 = 1
    for f5_local1 = 1, 500, 1 do
        if f5_arg0[f5_local1] ~= nil then
            f5_arg0[f5_local1] = 0
        else
        end
    end
    return f5_arg0

end

