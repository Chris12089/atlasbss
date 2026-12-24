-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 5, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 10, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = v4 .. "+" .. Value;
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        elseif p2.Op == "Set" then
            v4 = v4 .. Value;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4 .. " Movement Collection", p2);
    end,

    Effect = function(p5, p6, u7, p8, u9) -- Line: 32, Name: Effect
        if u7 == nil then
            return;
        end;

        local Character = u7.Character;

        if Character == nil then
            return nil;
        end;

        local LowerTorso = Character:WaitForChild("LowerTorso", 5);

        if not LowerTorso then
            return;
        end;

        local CollectorActions = require(game.ServerStorage.CollectorActions);

        if u9 <= 0 then
            CollectorActions.DisableMovementGather(LowerTorso);

            return;
        end;

        task.spawn(function() -- Line: 55
            -- upvalues: u7 (copy), Character (copy), u9 (copy)
            task.wait(1);

            if not (u7 and u7.Parent) then
                return;
            end;

            local LowerTorso2 = Character:WaitForChild("LowerTorso");

            if not LowerTorso2 then
                return;
            end;

            local CollectorActions2 = require(game.ServerStorage.CollectorActions);

            if u9 <= 0 then
                CollectorActions2.DisableMovementGather(LowerTorso2);

                return;
            end;

            local v10 = {
                Red = u9,
                White = u9,
                Blue = u9
            };
            local StatModManager = require(game.ServerStorage.StatModManager);
            CollectorActions2.EnableMovementGather(LowerTorso2, u7, v10, nil, nil, nil, 12, function() -- Line: 78
                -- upvalues: StatModManager (copy), u7 (ref)
                local v11 = StatModManager.Get(u7, "MovementGoo");
                local v12;

                if v11 == nil then
                    v12 = false;
                else
                    v12 = v11 > 0.00001;
                end;

                if v12 then
                    return 5, "Point";
                end;

                return nil;
            end, { "Movement Collection" });
        end);
    end,

    ForceEffect = true
};