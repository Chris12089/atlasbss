-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: twinkleLights
    task.spawn(function() -- Line: 4
        local v1 = {};

        for _, child in ipairs(game.Workspace.Decorations["Beesmas Decorations"].Lights:GetChildren()) do
            if child.Name == "Bulb" then
                local v2 = {
                    Bulb = child,
                    On = math.random(2) == 1
                };

                if v2.On then
                    v2.Offset = tick() + math.random() * 2;
                    v2.Bulb.Material = Enum.Material.Neon;
                else
                    v2.Offset = tick() + math.random() * 1;
                    v2.Bulb.Material = Enum.Material.Glass;
                end;

                table.insert(v1, v2);
            end;
        end;

        while task.wait(0.1) do
            local v3 = tick();

            for _, v in ipairs(v1) do
                if v.Offset <= v3 then
                    v.On = not v.On;

                    if v.On then
                        v.Offset = v.Offset + 2 + math.random() * 2;
                        v.Bulb.Material = Enum.Material.Neon;
                    else
                        v.Offset = v.Offset + 0.5 + math.random() * 0.25;
                        v.Bulb.Material = Enum.Material.Glass;
                    end;
                end;
            end;
        end;
    end);
end;