function COMMON_PatrolBehavior_FlagInitialize(f1_arg0, f1_arg1)
    local f1_local0 = f1_arg0:GetMovePointNumber()
    if f1_arg0:GetStringIndexedNumber("COMMON_PatrolBehavior_MovePointIdx") ~= f1_local0 or f1_arg1 then
        f1_arg0:SetStringIndexedNumber("COMMON_PatrolBehavior_DoneAct", 0)
    end
    if f1_arg0:IsSearchLowState() or f1_arg0:IsSearchHighState() or f1_arg0:IsCautionState() or f1_arg0:IsBattleState() then
        f1_arg0:SetStringIndexedNumber("COMMON_PatrolBehavior_DoneAct", 1)
    end
    f1_arg0:SetStringIndexedNumber("COMMON_PatrolBehavior_MovePointIdx", f1_local0)
end

function COMMON_PatrolBehavior(f2_arg0, goal, f2_arg2)
    local f2_local0 = f2_arg0:GetPrevMovePointNumber()
    local f2_local1 = f2_arg0:GetMovePointActionId(f2_local0)
    if f2_arg2 ~= nil and f2_arg2 ~= -1 then
        f2_local1 = f2_arg2
    end
    if f2_local1 == 402000 then
        goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, -1, 3037, TARGET_SELF)
        return true
    end
    if f2_local1 == 405099 then
        goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, -1, 3031, TARGET_SELF)
        return true
    end
    if f2_local1 == 449100 then
        goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, -1, 20020, TARGET_SELF)
        return true
    end
    if f2_local1 == 455001 then
        goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, -1, 20002, TARGET_SELF)
        return true
    end
    if f2_local1 == 460000 then
        goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, -1, 3033, TARGET_SELF)
        return true
    end
    if f2_local1 >= 900001 and f2_local1 <= 900099 then
        local goalLife = f2_local1 - 900000
        goal:AddSubGoal(GOAL_COMMON_Wait, goalLife, TARGET_SELF)
        return true
    end
    if f2_local1 >= 910001 and f2_local1 <= 919999 then
        local goalLife = (f2_local1 - 910000) / 100
        goal:AddSubGoal(GOAL_COMMON_Wait, goalLife, TARGET_SELF)
        return true
    end
    if f2_local1 >= 1000000 and f2_local1 <= 1099999 then
        local animationId = f2_local1 - 1000000
        if animationId >= 3000 and animationId <= 3039 then
        elseif animationId >= 3100 and animationId <= 3104 then
        elseif animationId >= 3200 and animationId <= 3204 then
        elseif animationId >= 20000 and animationId <= 20029 then
        else
            return false
        end
        goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, -1, animationId, TARGET_SELF)
        return true
    end
    return false
end

