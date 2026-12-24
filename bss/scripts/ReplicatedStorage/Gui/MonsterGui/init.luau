-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};

local function getTime() -- Line: 10
    return workspace:GetServerTimeNow();
end;

function u1.ClientInit() -- Line: 14
    -- upvalues: u1 (copy)
    local u3 = 0;
    game:GetService("RunService").Stepped:Connect(function(p4, p5) -- Line: 20
        -- upvalues: u3 (ref), u1 (ref)
        u3 = u3 + p5;

        if u3 > 0.06666666666666667 then
            u3 = 0;
            u1.UpdateGuis();
        end;
    end);
end;

function u1.UpdateGuis() -- Line: 32
    -- upvalues: u2 (copy), u1 (copy)
    local v6 = 0;

    for _, v in pairs(u2) do
        u1.Update(v);
        v6 = v6 + 1;
    end;
end;

function u1.CacheChanges(p7) -- Line: 48
    -- upvalues: u2 (copy)
    local v8 = u2[p7.ID];

    if not v8 then
        return;
    end;

    for i, v in pairs(p7) do
        v8[i] = v;
    end;

    v8.Dirty = true;
end;

function u1.Update(p9) -- Line: 61
    -- upvalues: u2 (copy)
    if p9.FlyingEntityID then
        local Entity = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(p9.FlyingEntityID);

        if not (Entity and Entity:IsActive()) then
            p9.Alive = false;
        end;
    end;

    if not p9.Alive then
        if p9.Gui then
            p9.Gui:Destroy();
        end;

        u2[p9.ID] = nil;

        return;
    end;

    if not (p9.Dirty or p9.ShowTime) then
        return;
    end;

    p9.Dirty = nil;
    local v10 = not p9.HideHP;
    local Gui = p9.Gui;

    if p9.Visible ~= v10 then
        if v10 then
            Gui.Size = p9.GuiSize;
        else
            Gui.Size = UDim2.new(0, 0, 0, 0);
        end;

        p9.Visible = v10;
    end;

    for _, v in ipairs(p9.Rows) do
        if v.Update then
            p9.ChangeActive = v.Update(v) or p9.ChangeActive;
        end;
    end;

    if p9.ChangeActive then
        local v11 = 0;

        for _, v in ipairs(p9.Rows) do
            if v.Active then
                v.Frame:TweenPosition(UDim2.new(0, 0, 1 - v11, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.25, true, nil);
                v11 = v11 + v.Frame.Size.Y.Scale * 0.8;
            end;
        end;

        p9.ChangeActive = false;
    end;
end;

function u1.Create(u12) -- Line: 132
    -- upvalues: u2 (copy), u1 (copy)
    u2[u12.ID] = u12;
    local u13 = script.MonsterGui:Clone();
    local v14 = u13.Size:Lerp(UDim2.new(0, 0, 0, 0), 0.5);
    u12.GuiSize = v14;
    u13.Size = v14;

    if u12.FlyingEntityID then
        local Entity = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(u12.FlyingEntityID);

        if Entity and Entity.Part then
            local Attachment = Instance.new("Attachment");
            Attachment.Position = Vector3.new(0, 2, 0);
            u13.Parent = Attachment;
            Attachment.Parent = Entity.Part;
        end;
    end;

    local Type = u12.Type;
    local u15 = require(game.ReplicatedStorage.MonsterTypes).Get(Type);
    local v16 = Type .. " (Lvl " .. u12.Lvl .. ")";

    if u15.SaveHP then
        v16 = v16 .. " (HP Saves)";
    end;

    u13.NameRow.TextLabel.Text = v16;
    local u17 = u13.BarRow:Clone();
    u13.BarRow.Visible = false;
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

    local function makeBarFrame(p18, p19, p20, p21) -- Line: 221
        -- upvalues: u17 (copy), u13 (copy)
        local v22 = u17:Clone();
        v22.Visible = p21;
        v22.Parent = u13;
        v22.Bar.BackgroundColor3 = p20;
        v22.Bar.FillBar.BackgroundColor3 = p19;

        return v22;
    end;

    local function updateBar(p23, p24) -- Line: 235
        -- upvalues: NumberCommas (copy)
        local Bar = p23.Frame.Bar;
        local FillBar = Bar.FillBar;
        local v25, v26 = p23.ValueFetcher();

        if v25 <= 0 then
            return false;
        end;

        Bar.NumberLabel.Text = p23.Prefix .. " " .. (p24 or NumberCommas)(v25);
        local math_clamp_ret = math.clamp(v25 / v26, 0, 1);
        FillBar.Size = UDim2.new(math_clamp_ret, 0, 1, 0);

        return true;
    end;

    local UDim2_new_ret = UDim2.new(1, 0, 0.125, 0);

    local function updateBarChanged(p27) -- Line: 256
        -- upvalues: updateBar (copy), UDim2_new_ret (copy)
        local v28 = updateBar(p27, p27.ToString);
        local v29 = v28 ~= p27.Active;

        if v29 then
            p27.Active = v28;
            p27.Frame.Visible = v28;

            if v28 then
                p27.Frame.Size = UDim2.new(0, 0, 0.125, 0);
                p27.Frame:TweenSize(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.25, true, nil);
            end;
        end;

        return v29;
    end;

    local v30 = {};
    local v31 = {
        Name = "Health",
        Active = true,
        Prefix = "HP:"
    };
    local Color3_fromRGB_ret = Color3.fromRGB(31, 231, 68);
    local Color3_fromRGB_ret2 = Color3.fromRGB(107, 19, 26);
    local v32 = u17:Clone();
    v32.Visible = true;
    v32.Parent = u13;
    v32.Bar.BackgroundColor3 = Color3_fromRGB_ret2;
    v32.Bar.FillBar.BackgroundColor3 = Color3_fromRGB_ret;
    v31.Frame = v32;

    function v31.ValueFetcher() -- Line: 282
        -- upvalues: u12 (copy)
        return u12.Health, u12.MaxHealth;
    end;

    v31.Update = updateBarChanged;
    table.insert(v30, v31);

    if u15.ShowTimer then
        u12.ShowTime = true;
        local v33 = {
            Name = "Timer",
            Active = true,
            Prefix = "Time:"
        };
        local Color3_fromRGB_ret3 = Color3.fromRGB(157, 114, 73);
        local Color3_fromRGB_ret4 = Color3.fromRGB(83, 62, 41);
        local v34 = u17:Clone();
        v34.Visible = true;
        v34.Parent = u13;
        v34.Bar.BackgroundColor3 = Color3_fromRGB_ret4;
        v34.Bar.FillBar.BackgroundColor3 = Color3_fromRGB_ret3;
        v33.Frame = v34;

        function v33.ValueFetcher() -- Line: 324
            -- upvalues: u12 (copy), u15 (copy)
            return u12.StartTime + u12.Timeout - workspace:GetServerTimeNow(), u15.Timeout;
        end;

        function v33.ToString(p35) -- Line: 332
            return require(game.ReplicatedStorage.TimeString)(math.floor(p35) + 1);
        end;

        v33.Update = updateBarChanged;
        table.insert(v30, v33);
    end;

    table.insert(v30, {
        Name = "Name",
        Active = true,
        Frame = u13.NameRow
    });
    u12.Rows = v30;
    u12.Gui = u13;
    u12.IsVisible = false;
    u12.ChangeActive = true;
    u12.Visible = false;
    u12.Dirty = true;
    u1.Update(u12);
end;

function u1.Destroy(p36) -- Line: 365
    -- upvalues: u2 (copy)
    local v37 = u2[p36];

    if not v37 then
        return;
    end;

    v37.Alive = nil;
    v37.Gui:Destroy();
    u2[p36] = nil;
end;

return u1;