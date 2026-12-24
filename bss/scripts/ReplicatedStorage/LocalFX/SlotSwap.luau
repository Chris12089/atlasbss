-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u1 = {};

local function getCell(p2, p3, p4) -- Line: 54
    local Cells = p2:FindFirstChild("Cells");

    if Cells then
        return Cells:FindFirstChild("C" .. tostring(p3) .. "," .. tostring(p4));
    end;

    return nil;
end;

local function lookHasArrived(p5, p6) -- Line: 60
    if type(p6) ~= "string" then
        return true;
    end;

    local CellType = p5:FindFirstChild("CellType");

    if CellType and CellType.Value == p6 then
        return p5:FindFirstChild("Faceplate") ~= nil == (p6 ~= "Empty");
    end;

    return false;
end;

local function makeUntouchable(p7) -- Line: 70
    p7.Anchored = true;
    p7.CanCollide = false;
    p7.CanTouch = false;
    p7.CanQuery = false;
    p7.LocalTransparencyModifier = 0;
end;

local function copySlot(p8) -- Line: 78
    local v9 = p8:Clone();

    if not v9 then
        return nil;
    end;

    v9.Name = "SlotSwapCopy";

    for _, descendant in ipairs(v9:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanTouch = false;
            descendant.CanQuery = false;
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("ValueBase") or descendant:IsA("LuaSourceContainer") then
            descendant:Destroy();
        end;
    end;

    return v9;
end;

local function emptyPlate(p10, p11) -- Line: 101
    local Backplate = p10:FindFirstChild("Backplate");

    if not Backplate then
        return nil;
    end;

    local v12 = Backplate:Clone();

    if not v12 then
        return nil;
    end;

    v12:ClearAllChildren();
    v12.Name = "SlotSwapEmptyPlate";
    v12.Anchored = true;
    v12.CanCollide = false;
    v12.CanTouch = false;
    v12.CanQuery = false;
    v12.LocalTransparencyModifier = 0;
    local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
    v12.Material = Enum.Material.Plastic;
    v12.Color = HCCellTypes:GetColor("Empty");
    v12.Transparency = HCCellTypes:GetTransparency("Empty");
    v12.CFrame = v12.CFrame + p11 * -0.03;

    return v12;
end;

local function hideSlot(p13, p14) -- Line: 126
    for _, descendant in ipairs(p13:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            if descendant.LocalTransparencyModifier ~= 1 then
                descendant.LocalTransparencyModifier = 1;
                p14[descendant] = "Look";
            end;
        elseif (descendant:IsA("SurfaceGui") or (descendant:IsA("ParticleEmitter") or descendant:IsA("Light"))) and descendant.Enabled then
            descendant.Enabled = false;
            p14[descendant] = "Enabled";
        end;
    end;
end;

local function showAgain(p15) -- Line: 147
    for i, v in pairs(p15) do
        pcall(function() -- Line: 152
            -- upvalues: v (copy), i (copy)
            if v == "Look" then
                i.LocalTransparencyModifier = 0;

                return;
            end;

            i.Enabled = true;
        end);
    end;

    table.clear(p15);
end;

local function play(p16) -- Line: 169
    -- upvalues: RunService (copy), u1 (copy), showAgain (copy), copySlot (copy), TweenService (copy), emptyPlate (copy), hideSlot (copy)
    if type(p16) ~= "table" then
        return;
    end;

    if not require(game.ReplicatedStorage.SlotSwapper).AnimationEnabled then
        return;
    end;

    local Hive = p16.Hive;

    if typeof(Hive) ~= "Instance" or not Hive:IsDescendantOf(workspace) then
        return;
    end;

    local X1 = p16.X1;
    local Y1 = p16.Y1;
    local Cells = Hive:FindFirstChild("Cells");
    local u17;

    if Cells then
        u17 = Cells:FindFirstChild("C" .. tostring(X1) .. "," .. tostring(Y1));
    else
        u17 = nil;
    end;

    local X2 = p16.X2;
    local Y2 = p16.Y2;
    local Cells2 = Hive:FindFirstChild("Cells");
    local u18;

    if Cells2 then
        u18 = Cells2:FindFirstChild("C" .. tostring(X2) .. "," .. tostring(Y2));
    else
        u18 = nil;
    end;

    if not (u17 and (u18 and u17 ~= u18)) then
        return;
    end;

    local BeeCFrame = u17:FindFirstChild("BeeCFrame");
    local BeeCFrame2 = u18:FindFirstChild("BeeCFrame");

    if not (BeeCFrame and BeeCFrame2) then
        return;
    end;

    local Position = BeeCFrame.Value.Position;
    local Position2 = BeeCFrame2.Value.Position;
    local LookVector = BeeCFrame.Value.LookVector;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and (workspace_CurrentCamera.CFrame.Position - Position).Magnitude > 300 then
        return;
    end;

    local v19 = tonumber(p16.Time) or 0.4;
    local math_clamp_ret = math.clamp(v19 ~= v19 and 0.4 or v19, 0.05, 30);
    local Owner = Hive:FindFirstChild("Owner");
    local u20;

    if Owner then
        u20 = Owner.Value;
    else
        u20 = Owner;
    end;

    local v21 = 0;

    while true do
        local Type1 = p16.Type1;
        local v22;

        if type(Type1) == "string" then
            local CellType = u17:FindFirstChild("CellType");

            if CellType and CellType.Value == Type1 then
                v22 = u17:FindFirstChild("Faceplate") ~= nil == (Type1 ~= "Empty");
            else
                v22 = false;
            end;
        else
            v22 = true;
        end;

        if v22 then
            local Type2 = p16.Type2;
            local v23;

            if type(Type2) == "string" then
                local CellType = u18:FindFirstChild("CellType");

                if CellType and CellType.Value == Type2 then
                    v23 = u18:FindFirstChild("Faceplate") ~= nil == (Type2 ~= "Empty");
                else
                    v23 = false;
                end;
            else
                v23 = true;
            end;

            if v23 then
                if u1[Hive] then
                    u1[Hive]();
                end;

                local Folder = Instance.new("Folder");
                Folder.Name = "SlotSwapAnimation";
                local u24 = {};
                local u25 = nil;
                local u26 = false;

                local function finish() -- Line: 225
                    -- upvalues: u26 (ref), u25 (ref), u1 (ref), Hive (copy), finish (copy), Folder (copy), showAgain (ref), u24 (copy)
                    if u26 then
                        return;
                    end;

                    u26 = true;

                    if u25 then
                        u25:Disconnect();
                    end;

                    if u1[Hive] == finish then
                        u1[Hive] = nil;
                    end;

                    Folder:Destroy();
                    showAgain(u24);
                end;

                u1[Hive] = finish;
                task.delay(math_clamp_ret + 0.5, finish);
                local success, result = pcall(function() -- Line: 250
                    -- upvalues: copySlot (ref), u18 (copy), u17 (copy), Position2 (copy), Position (copy), TweenService (ref), LookVector (copy), emptyPlate (ref), Folder (copy), hideSlot (ref), u24 (copy), u25 (ref), RunService (ref), u26 (ref), math_clamp_ret (ref), Hive (copy), Owner (copy), u20 (copy), u1 (ref), finish (copy), showAgain (ref)
                    local u27 = copySlot(u18);
                    local u28 = copySlot(u17);

                    if not (u27 and u28) then
                        error("a slot could not be copied");
                    end;

                    local Pivot = u27:GetPivot();
                    local Pivot2 = u28:GetPivot();
                    local u29 = Position2 - Position;

                    local function place(p30) -- Line: 263
                        -- upvalues: TweenService (ref), u27 (copy), Pivot (copy), u29 (copy), LookVector (ref), u28 (copy), Pivot2 (copy)
                        local Value = TweenService:GetValue(p30, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                        local math_sin_ret = math.sin(3.141592653589793 * p30);
                        u27:PivotTo(Pivot + u29 * (Value - 1) + LookVector * (math_sin_ret * 2.5));
                        u28:PivotTo(Pivot2 + u29 * (1 - Value) + LookVector * (math_sin_ret * 5));
                    end;

                    local v31 = emptyPlate(u17, LookVector);
                    local v32 = emptyPlate(u18, LookVector);

                    if v31 then
                        v31.Parent = Folder;
                    end;

                    if v32 then
                        v32.Parent = Folder;
                    end;

                    u27.Parent = Folder;
                    u28.Parent = Folder;
                    local Value = TweenService:GetValue(0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                    u27:PivotTo(Pivot + u29 * (Value - 1) + LookVector * 0);
                    u28:PivotTo(Pivot2 + u29 * (1 - Value) + LookVector * 0);
                    hideSlot(u17, u24);
                    hideSlot(u18, u24);
                    Folder.Parent = workspace:FindFirstChild("Particles") or workspace;
                    local os_clock_ret = os.clock();
                    u25 = RunService.RenderStepped:Connect(function() -- Line: 292
                        -- upvalues: u26 (ref), os_clock_ret (copy), math_clamp_ret (ref), u17 (ref), u18 (ref), Hive (ref), Owner (ref), u20 (ref), u25 (ref), u1 (ref), finish (ref), Folder (ref), showAgain (ref), u24 (ref), hideSlot (ref), place (copy)
                        if u26 then
                            return;
                        end;

                        if not pcall(function() -- Line: 296
                            -- upvalues: os_clock_ret (ref), math_clamp_ret (ref), u17 (ref), u18 (ref), Hive (ref), Owner (ref), u20 (ref), u26 (ref), u25 (ref), u1 (ref), finish (ref), Folder (ref), showAgain (ref), u24 (ref), hideSlot (ref), place (ref)
                            local v33 = (os.clock() - os_clock_ret) / math_clamp_ret;
                            local v34;

                            if u17.Parent == nil or u18.Parent == nil then
                                v34 = false;
                            else
                                v34 = Hive:IsDescendantOf(workspace) and (Owner == nil and true or Owner.Value == u20);
                            end;

                            if v33 < 1 and v34 then
                                hideSlot(u17, u24);
                                hideSlot(u18, u24);
                                place(v33);

                                return;
                            end;

                            if u26 then
                                return;
                            end;

                            u26 = true;

                            if u25 then
                                u25:Disconnect();
                            end;

                            if u1[Hive] == finish then
                                u1[Hive] = nil;
                            end;

                            Folder:Destroy();
                            showAgain(u24);
                        end) then
                            if u26 then
                                return;
                            end;

                            u26 = true;

                            if u25 then
                                u25:Disconnect();
                            end;

                            if u1[Hive] == finish then
                                u1[Hive] = nil;
                            end;

                            Folder:Destroy();
                            showAgain(u24);
                        end;
                    end);
                end);

                if not success then
                    if not u26 then
                        u26 = true;

                        if u25 then
                            u25:Disconnect();
                        end;

                        if u1[Hive] == finish then
                            u1[Hive] = nil;
                        end;

                        Folder:Destroy();
                        showAgain(u24);
                    end;

                    error(result, 0);
                end;

                return;
            end;
        end;

        v21 = v21 + RunService.RenderStepped:Wait();

        if v21 > 0.25 then
            return;
        end;

        if u17.Parent == nil or u18.Parent == nil then
            return;
        end;
    end;
end;

return function(u35) -- Line: 335
    -- upvalues: play (copy)
    task.spawn(function() -- Line: 336
        -- upvalues: play (ref), u35 (copy)
        local success, result = pcall(play, u35);

        if not success then
            warn("Slot-Swapper: the swap\'s animation stopped early: " .. tostring(result));
        end;
    end);
end;