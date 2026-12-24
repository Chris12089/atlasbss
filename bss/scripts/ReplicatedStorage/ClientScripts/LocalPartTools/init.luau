-- Decompiled with Potassium's decompiler.

return {
    UpdateNightPlatforms = function(p1) -- Line: 3, Name: UpdateNightPlatforms
        local Children = game.Workspace.Platforms.NightPlatforms:GetChildren();
        local v2 = require(game.ReplicatedStorage.ClientStatCache).Get();

        for _, v in ipairs(Children) do
            local v3;

            if p1 or not v:FindFirstChild("OwnToReveal") then
                v3 = p1;
            else
                local Value = v.OwnToReveal.Value;

                if require(game.ReplicatedStorage.ItemPackages.Accessory).PlayerHas({
                    Category = "Accessory",
                    Type = Value
                }, v2) then
                    v3 = true;

                    if Value == "Diamond Mask" then
                        v.Color = Color3.fromRGB(47, 100, 136);
                    end;
                else
                    v3 = p1;
                end;
            end;

            v.CanCollide = v3;
            v.Transparency = v3 and 0 or 0.9;
        end;
    end,

    AnimateEventToken = function(u4, u5) -- Line: 57, Name: AnimateEventToken
        local RunService = game:GetService("RunService");
        local u6 = script:WaitForChild("Token_Elite"):Clone();
        u6.Parent = workspace;

        if not u6.PrimaryPart then
            warn("Token_Elite model has no PrimaryPart set. Please set it before using this tool.");

            return;
        end;

        u6:SetPrimaryPartCFrame(CFrame.new(u4));
        local u7 = tick();
        local u8 = false;
        local u9 = nil;
        RunService.RenderStepped:Connect(function() -- Line: 94
            -- upvalues: u7 (copy), u8 (ref), u7 (copy), u4 (copy), u5 (copy), u9 (ref), u6 (copy)
            local v10 = tick();
            local math_rad_ret = math.rad(50 * (v10 - u7));
            local v11;

            if u8 then
                local v12 = math.sin((v10 - u9) * 2) * 1.5;
                v11 = Vector3.new(u5.X, u5.Y + v12, u5.Z);
            else
                local math_clamp_ret = math.clamp((v10 - u7) / 1.5, 0, 1);
                v11 = u4:Lerp(u5, math_clamp_ret);

                if math_clamp_ret >= 1 then
                    u8 = true;
                    u9 = v10;
                end;
            end;

            u6:SetPrimaryPartCFrame(CFrame.new(v11) * CFrame.Angles(0, math_rad_ret, 0));
        end);
    end,

    AnimatePresentOpening = function(p13) -- Line: 131, Name: AnimatePresentOpening
        local Lid = p13.Lid;
        local PrimaryPartCFrame = Lid:GetPrimaryPartCFrame();
        local v14 = (PrimaryPartCFrame + PrimaryPartCFrame.UpVector * 8 + PrimaryPartCFrame.LookVector * -4):ToWorldSpace((CFrame.Angles(0.7853981633974483, 0, 0)));
        local CFrameValue = Instance.new("CFrameValue");
        CFrameValue.Value = PrimaryPartCFrame;
        CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 148
            -- upvalues: Lid (copy), CFrameValue (copy)
            if not (Lid and Lid.Parent) then
                return;
            end;

            Lid:SetPrimaryPartCFrame(CFrameValue.Value);
        end);
        local TweenService = game:GetService("TweenService");
        TweenService:Create(CFrameValue, TweenInfo.new(1.8, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Value = v14
        }):Play();
        task.wait(0.1);
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Radius = 8,
            Dur = 1.5,
            Pos = PrimaryPartCFrame.Position + PrimaryPartCFrame.UpVector * 4,
            Color = Color3.fromRGB(251, 232, 145)
        });
        task.wait(0.9);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 0;
        NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 195
            -- upvalues: Lid (copy), NumberValue (copy)
            if not (Lid and Lid.Parent) then
                return;
            end;

            Lid.Lid.Transparency = NumberValue.Value;
            Lid.Bow.Transparency = NumberValue.Value;
        end);
        local v15 = TweenService:Create(NumberValue, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Value = 1
        });
        v15:Play();
        v15.Completed:Connect(function() -- Line: 205
            -- upvalues: CFrameValue (copy), NumberValue (copy)
            CFrameValue:Destroy();
            NumberValue:Destroy();
        end);
    end,

    InitLocalPartsPostLoad = function() -- Line: 217, Name: InitLocalPartsPostLoad
        require(game.ReplicatedStorage.RainbowPartAnimator).Init();
        local v16 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if not v16 then
            return;
        end;

        if require(game.ReplicatedStorage.StatTools).HasFlag(v16, "CutVines") and game.Workspace.Toys:FindFirstChild("Vines") then
            game.Workspace.Toys.Vines.Vines:Destroy();
        end;
    end,

    HideSproutsOnLoad = function() -- Line: 237, Name: HideSproutsOnLoad
        if require(game.ReplicatedFirst.PlaceInfo).PlaceType ~= "Main" then
            return;
        end;

        local workspace_Sprouts = workspace.Sprouts;
        local WTs = game.Workspace.Particles:WaitForChild("WTs");

        local function makeInvisible(p17) -- Line: 255
            p17.Transparency = 1;

            if p17.Name ~= "Sprout" then
                return;
            end;

            p17.PointLight.Enabled = false;
            p17.GuiPos.Gui.Enabled = false;
            p17.Sparkles.Enabled = false;
        end;

        local function makeVisible(p18, p19) -- Line: 263
            p18.Transparency = p19;

            if p18.Name ~= "Sprout" then
                return;
            end;

            p18.PointLight.Enabled = true;
            p18.GuiPos.Gui.Enabled = true;
            p18.Sparkles.Enabled = true;
        end;

        local u20 = {};

        for _, child in ipairs(workspace_Sprouts:GetChildren()) do
            if not child:FindFirstChild("RainbowTag") then
                u20[child] = child.Transparency;
                child.Transparency = 1;

                if child.Name == "Sprout" then
                    child.PointLight.Enabled = false;
                    child.GuiPos.Gui.Enabled = false;
                    child.Sparkles.Enabled = false;
                end;
            end;
        end;

        for _, child in ipairs(WTs:GetChildren()) do
            u20[child] = child.Transparency;
            child.Transparency = 1;

            if child.Name == "Sprout" then
                child.PointLight.Enabled = false;
                child.GuiPos.Gui.Enabled = false;
                child.Sparkles.Enabled = false;
            end;
        end;

        local u21 = tick() + 300;
        task.spawn(function() -- Line: 286
            -- upvalues: u21 (copy), u20 (copy)
            while true do
                task.wait(0.05);

                if u21 < tick() then
                    break;
                end;

                for i, _ in pairs(u20) do
                    if i.Parent then
                        i.Transparency = 1;

                        if i.Name == "Sprout" then
                            i.PointLight.Enabled = false;
                            i.GuiPos.Gui.Enabled = false;
                            i.Sparkles.Enabled = false;
                        end;
                    end;
                end;
            end;

            for i, v in pairs(u20) do
                if i.Parent then
                    i.Transparency = v;

                    if i.Name == "Sprout" then
                        i.PointLight.Enabled = true;
                        i.GuiPos.Gui.Enabled = true;
                        i.Sparkles.Enabled = true;
                    end;
                end;
            end;
        end);
    end
};