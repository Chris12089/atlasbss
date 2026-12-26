-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Workspace = game:GetService("Workspace");
local Cubs = Workspace:WaitForChild("Cubs");
local u1 = nil;
local u2 = nil;
local u3 = 0;
local u4 = 0;
local u5 = false;

local function ensureLoopRunning() -- Line: 36
    -- upvalues: u5 (ref), RunService (copy), u3 (ref), u4 (ref), u1 (ref), u2 (ref), Workspace (copy)
    if u5 then
        return;
    end;

    u5 = true;
    RunService.RenderStepped:Connect(function(p6) -- Line: 40
        -- upvalues: u3 (ref), u4 (ref), u1 (ref), u2 (ref), Workspace (ref)
        u3 = u3 + p6;
        u4 = u4 + p6;

        if u1 then
            local v7 = u3 * 1.5707963267948966;
            local CFrame_Angles_ret = CFrame.Angles(0, v7, 0);
            local CFrame_Angles_ret2 = CFrame.Angles(0, -v7, 0);

            for i, v in pairs(u1) do
                local v8;

                if v.RotDir > 0 then
                    v8 = CFrame_Angles_ret;
                else
                    v8 = CFrame_Angles_ret2;
                end;

                i.CFrame = v.Attach.WorldCFrame * v.Rot * v8;
            end;
        end;

        if u2 then
            local v9 = nil;

            for i, v in pairs(u2) do
                local Attachment = v.Attachment;

                if Attachment and Attachment:IsDescendantOf(Workspace) then
                    local v10 = math.sin(u4 * 2.5) * 0.4 + 1.5;
                    local v11 = Attachment.WorldPosition + Vector3.new(0, v10, 0);
                    local Position = i.CFrame.Position;
                    local v12 = Attachment.WorldPosition - Position;

                    if v12:Dot(v12) <= 2500 then
                        v11 = Position:Lerp(v11, (math.clamp(p6 * 6, 0, 1)));
                    end;

                    local LookVector = Attachment.Parent.CFrame.LookVector;
                    local CFrame_new_ret = CFrame.new(v11, v11 + Vector3.new(LookVector.X, 0, LookVector.Z));
                    i.CFrame = CFrame.new(v11, v11 + i.CFrame.LookVector):Lerp(CFrame_new_ret, (math.clamp(p6 * 2, 0, 1)));
                else
                    i:Destroy();
                    v9 = v9 or {};
                    v9[i] = true;
                end;
            end;

            if v9 then
                for i in pairs(v9) do
                    u2[i] = nil;
                end;
            end;
        end;
    end);
end;

local function createCogs(p13) -- Line: 102
    -- upvalues: u1 (ref), Workspace (copy), u5 (ref), RunService (copy), u3 (ref), u4 (ref), u2 (ref)
    for _, descendant in ipairs(p13:GetDescendants()) do
        if descendant.Name == "CogAttach" then
            if not u1 then
                u1 = {};
            end;

            local Value = descendant:WaitForChild("CogName").Value;
            local v14 = script.Cogs:FindFirstChild(Value);

            if v14 then
                local u15 = v14:Clone();
                u15.Parent = Workspace;
                local Value2 = descendant:WaitForChild("CogRotation").Value;
                local v16 = not descendant:FindFirstChild("CogRotDir") and 1 or descendant:FindFirstChild("CogRotDir").Value;
                u1[u15] = {
                    Attach = descendant,
                    Rot = CFrame.Angles(math.rad(Value2.X), math.rad(Value2.Y), (math.rad(Value2.Z))),
                    RotDir = v16
                };
                descendant.AncestryChanged:Connect(function() -- Line: 129
                    -- upvalues: descendant (copy), u1 (ref), u15 (copy)
                    if not descendant:IsDescendantOf(game) then
                        if u1 then
                            u1[u15] = nil;
                        end;

                        u15:Destroy();
                    end;
                end);

                if not u5 then
                    u5 = true;
                    RunService.RenderStepped:Connect(function(p17) -- Line: 40
                        -- upvalues: u3 (ref), u4 (ref), u1 (ref), u2 (ref), Workspace (ref)
                        u3 = u3 + p17;
                        u4 = u4 + p17;

                        if u1 then
                            local v18 = u3 * 1.5707963267948966;
                            local CFrame_Angles_ret = CFrame.Angles(0, v18, 0);
                            local CFrame_Angles_ret2 = CFrame.Angles(0, -v18, 0);

                            for i, v in pairs(u1) do
                                local v19;

                                if v.RotDir > 0 then
                                    v19 = CFrame_Angles_ret;
                                else
                                    v19 = CFrame_Angles_ret2;
                                end;

                                i.CFrame = v.Attach.WorldCFrame * v.Rot * v19;
                            end;
                        end;

                        if u2 then
                            local v20 = nil;

                            for i, v in pairs(u2) do
                                local Attachment = v.Attachment;

                                if Attachment and Attachment:IsDescendantOf(Workspace) then
                                    local v21 = math.sin(u4 * 2.5) * 0.4 + 1.5;
                                    local v22 = Attachment.WorldPosition + Vector3.new(0, v21, 0);
                                    local Position = i.CFrame.Position;
                                    local v23 = Attachment.WorldPosition - Position;

                                    if v23:Dot(v23) <= 2500 then
                                        v22 = Position:Lerp(v22, (math.clamp(p17 * 6, 0, 1)));
                                    end;

                                    local LookVector = Attachment.Parent.CFrame.LookVector;
                                    local CFrame_new_ret = CFrame.new(v22, v22 + Vector3.new(LookVector.X, 0, LookVector.Z));
                                    i.CFrame = CFrame.new(v22, v22 + i.CFrame.LookVector):Lerp(CFrame_new_ret, (math.clamp(p17 * 2, 0, 1)));
                                else
                                    i:Destroy();
                                    v20 = v20 or {};
                                    v20[i] = true;
                                end;
                            end;

                            if v20 then
                                for i in pairs(v20) do
                                    u2[i] = nil;
                                end;
                            end;
                        end;
                    end);
                end;
            else
                warn("LocalCubs: No cog template found for CogName \'" .. Value .. "\'");
            end;
        end;
    end;
end;

local function createClouds(p24) -- Line: 147
    -- upvalues: u2 (ref), Workspace (copy), u5 (ref), RunService (copy), u3 (ref), u4 (ref), u1 (ref)
    for _, descendant in ipairs(p24:GetDescendants()) do
        if descendant.Name == "CloudAttach" then
            if not u2 then
                u2 = {};
            end;

            local v25 = script.CloudPart:Clone();
            v25.Parent = Workspace;
            u2[v25] = {
                Attachment = descendant
            };

            if not u5 then
                u5 = true;
                RunService.RenderStepped:Connect(function(p26) -- Line: 40
                    -- upvalues: u3 (ref), u4 (ref), u1 (ref), u2 (ref), Workspace (ref)
                    u3 = u3 + p26;
                    u4 = u4 + p26;

                    if u1 then
                        local v27 = u3 * 1.5707963267948966;
                        local CFrame_Angles_ret = CFrame.Angles(0, v27, 0);
                        local CFrame_Angles_ret2 = CFrame.Angles(0, -v27, 0);

                        for i, v in pairs(u1) do
                            local v28;

                            if v.RotDir > 0 then
                                v28 = CFrame_Angles_ret;
                            else
                                v28 = CFrame_Angles_ret2;
                            end;

                            i.CFrame = v.Attach.WorldCFrame * v.Rot * v28;
                        end;
                    end;

                    if u2 then
                        local v29 = nil;

                        for i, v in pairs(u2) do
                            local Attachment = v.Attachment;

                            if Attachment and Attachment:IsDescendantOf(Workspace) then
                                local v30 = math.sin(u4 * 2.5) * 0.4 + 1.5;
                                local v31 = Attachment.WorldPosition + Vector3.new(0, v30, 0);
                                local Position = i.CFrame.Position;
                                local v32 = Attachment.WorldPosition - Position;

                                if v32:Dot(v32) <= 2500 then
                                    v31 = Position:Lerp(v31, (math.clamp(p26 * 6, 0, 1)));
                                end;

                                local LookVector = Attachment.Parent.CFrame.LookVector;
                                local CFrame_new_ret = CFrame.new(v31, v31 + Vector3.new(LookVector.X, 0, LookVector.Z));
                                i.CFrame = CFrame.new(v31, v31 + i.CFrame.LookVector):Lerp(CFrame_new_ret, (math.clamp(p26 * 2, 0, 1)));
                            else
                                i:Destroy();
                                v29 = v29 or {};
                                v29[i] = true;
                            end;
                        end;

                        if v29 then
                            for i in pairs(v29) do
                                u2[i] = nil;
                            end;
                        end;
                    end;
                end);
            end;
        end;
    end;
end;

task.wait(0.1);

for _, child in ipairs(Cubs:GetChildren()) do
    createCogs(child);
    createClouds(child);
end;

Cubs.ChildAdded:Connect(function(p33) -- Line: 178
    -- upvalues: Cubs (copy), createCogs (copy), createClouds (copy)
    task.wait(0.1);

    if p33.Parent ~= Cubs then
        return;
    end;

    createCogs(p33);
    createClouds(p33);
end);