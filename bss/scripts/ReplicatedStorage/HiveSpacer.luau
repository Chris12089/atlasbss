-- Decompiled with Potassium's decompiler.

return {
    Run = function() -- Line: 3, Name: Run
        local Honeycombs = game.Workspace.Honeycombs;
        local BackPillars = game.Workspace.HiveDeco.BackPillars;
        local Hive1 = Honeycombs:FindFirstChild("Hive1");
        local v1 = Honeycombs:FindFirstChild("Hive" .. 6);
        local X = Hive1.PrimaryPart.Position.X;
        local v2 = (v1.PrimaryPart.Position.X - X) / 5;

        for i = 2, 5 do
            local v3 = Honeycombs:FindFirstChild("Hive" .. i);
            local v4 = BackPillars:FindFirstChild("HoneycombBackpillar" .. i);
            local v5 = X + (i - 1) * v2 - v3.PrimaryPart.Position.X;
            v4.Position = v4.Position + Vector3.new(v5, 0, 0);
            local Cell = v3.Cell;
            Cell.Position = Cell.Position + Vector3.new(v5, 0, 0);
            local Backplate = v3.Backplate;
            Backplate.Position = Backplate.Position + Vector3.new(v5, 0, 0);
            local _ = i;
        end;
    end,

    AlignBackpillars = function() -- Line: 38, Name: AlignBackpillars
        for _, child in pairs(game.Workspace.HivePlatforms:GetChildren()) do
            local string_sub_ret = string.sub(child.Hive.Value.Name, 5);
            local v6 = game.Workspace.HiveDeco.BackPillars:FindFirstChild("HoneycombBackpillar" .. string_sub_ret);
            v6.Position = Vector3.new(child.Platform.Position.X, v6.Position.Y, v6.Position.Z);
        end;
    end
};