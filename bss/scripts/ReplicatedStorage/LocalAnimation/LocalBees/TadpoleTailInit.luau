-- Decompiled with Potassium's decompiler.

function tadpoleTailInit(u1)
    local Body = u1.Body;
    task.spawn(function() -- Line: 5
        -- upvalues: Body (copy), u1 (copy)
        task.wait(0.1);

        if Body.Parent == nil then
            return;
        end;

        if not u1.Body or u1.Body ~= Body then
            return;
        end;

        local u2 = {};
        local u3 = {};

        local function initSegment(p4) -- Line: 18
            -- upvalues: Body (ref), u2 (copy), u3 (copy)
            local v5 = Body:FindFirstChild("TailSeg" .. p4);
            v5.Parent = game.Workspace.Particles;
            v5.Transparency = 1;
            v5.CustomPhysicalProperties = nil;
            v5.Massless = true;

            for _, child in ipairs(v5:GetChildren()) do
                if child:IsA("Weld") then
                    child:Destroy();
                end;
            end;

            u2[v5] = true;
            table.insert(u3, v5);
        end;

        local u6 = {};

        local function destroyWelds(p7) -- Line: 35
            -- upvalues: u2 (copy), u6 (copy), destroyWelds (copy)
            if p7:IsA("Weld") and (u2[p7.Part0] or u2[p7.Part1]) then
                table.insert(u6, p7);
            end;

            for _, child in ipairs(p7:GetChildren()) do
                destroyWelds(child);
            end;
        end;

        initSegment(1);
        initSegment(2);
        destroyWelds(Body);

        for _, v in ipairs(u6) do
            v:Destroy();
        end;

        Body:GetPropertyChangedSignal("Parent"):connect(function() -- Line: 54
            -- upvalues: Body (ref), u3 (copy)
            if Body.Parent == nil then
                for _, v in ipairs(u3) do
                    v:Destroy();
                end;
            end;
        end);

        local function monitorSegments() -- Line: 62
            -- upvalues: Body (ref), u3 (copy)
            while task.wait(2) do
                if Body.Parent == nil then
                    return;
                end;

                local Position = Body.Position;

                for _, v in ipairs(u3) do
                    if v.Parent == nil then
                        return;
                    end;

                    local v8 = v.Position - Position;

                    if v8:Dot(v8) > 576 then
                        v.Position = Position;
                    end;
                end;
            end;
        end;
    end);
end;

return tadpoleTailInit;