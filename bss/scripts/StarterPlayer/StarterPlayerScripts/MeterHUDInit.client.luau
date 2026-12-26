-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local MeterHUD = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("MeterHUD");
MeterHUD.Visible = true;

if require(game.ReplicatedStorage.Gui.GamepadUtil).IsXbox() then
    MeterHUD.Position = UDim2.new(0.5, 0, 0, 36);
end;

local u1 = {
    Stats = {}
};

function u1.Update(p2, p3, p4) -- Line: 39
    -- upvalues: u1 (copy)
    local v5 = u1.Stats[p2];

    if not v5 then
        local v6 = {
            Buffer = 0,
            LastTime = tick(),
            LastUpTime = tick(),
            Value = p3,
            TotalValue = p4
        };
        u1.Stats[p2] = v6;

        return;
    end;

    local v7 = tick();
    local v8 = (v7 - v5.LastTime) * 1;

    if v5.TotalValue <= p4 then
        local math_max_ret = math.max(p4 - v5.TotalValue, 0);
        local v9 = v7 - v5.LastTime;

        if v9 > 0 then
            local v10 = v8 * 1;
            v5.Buffer = (v5.Buffer * 9 + math_max_ret / v9 * v10) / (9 + v10);
        end;
    end;

    if v5.TotalValue < p4 then
        v5.LastUpTime = v7;
    elseif v7 - v5.LastUpTime > 3 then
        v5.Buffer = 0;
    end;

    v5.LastTime = v7;
    v5.Value = p3;
    v5.TotalValue = p4;
end;

function u1.Get(p11) -- Line: 96
    -- upvalues: u1 (copy)
    local v12 = u1.Stats[p11];

    return not v12 and 0 or (tick() - v12.LastUpTime > 4 and 0 or v12.Buffer);
end;

require(game.ReplicatedStorage.ScreenInfo).ResizeGui(MeterHUD);
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local CoreStats = LocalPlayer:WaitForChild("CoreStats");
local v13 = nil;
local v14 = nil;
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
ClientStatCache.WaitUntilLoad();
local Translate = require(game.ReplicatedStorage.Translate);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local HoneyMeter = MeterHUD:WaitForChild("HoneyMeter");
HoneyMeter.TitleLabel.Text = Translate("Honey");
MouseoverBox.Register(HoneyMeter, "Honey (Used to purchase things)", workspace.TranslationContexts.SystemMenu);
local Honey = CoreStats:WaitForChild("Honey");
local Value = Honey.Value;

local function setHoney(p15) -- Line: 150
    -- upvalues: NumberCommas (copy), Value (ref), u1 (copy), HoneyMeter (copy)
    math.max(0, p15);
    local v16 = NumberCommas(Value);
    local v17 = u1.Get("Honey") + 0.5;
    local math_floor_ret = math.floor(v17);

    if math_floor_ret > 0 then
        HoneyMeter.Bar.PerSecLabel.Text = "(+" .. NumberCommas(math_floor_ret) .. "/sec)";
    else
        HoneyMeter.Bar.PerSecLabel.Text = "";
    end;

    HoneyMeter.Bar.TextLabel.Text = v16;
end;

Honey:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 178
    -- upvalues: Value (ref), Honey (copy)
    Value = Honey.Value;
end);
local NumberCommas2 = require(game.ReplicatedStorage.NumberCommas);
local PollenMeter = MeterHUD:WaitForChild("PollenMeter");
PollenMeter.TitleLabel.Text = Translate("Pollen");
MouseoverBox.Register(PollenMeter, "Pollen (Converted to Honey at the Hive)");
local Pollen = CoreStats:WaitForChild("Pollen");
local Value2 = Pollen.Value;
local Capacity = CoreStats:WaitForChild("Capacity");
local Color3_fromRGB_ret = Color3.fromRGB(65, 255, 134);
local Color3_fromRGB_ret2 = Color3.fromRGB(247, 0, 23);

local function setPollen(p18) -- Line: 204
    -- upvalues: Capacity (copy), PollenMeter (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), NumberCommas2 (copy), u1 (copy)
    local math_max_ret = math.max(0, p18);
    local Value3 = Capacity.Value;
    local math_clamp_ret = math.clamp(math_max_ret / Value3, 0, 1);

    if math_clamp_ret >= 1 then
        PollenMeter.Bar.FillBar.BackgroundColor3 = Color3_fromRGB_ret2;
    else
        PollenMeter.Bar.FillBar.BackgroundColor3 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, math_clamp_ret * math_clamp_ret * 0.9);
    end;

    local v19 = NumberCommas2(math_max_ret) .. "/" .. NumberCommas2(Value3);
    local v20 = u1.Get("Pollen") + 0.5;
    local math_floor_ret = math.floor(v20);

    if math_floor_ret > 0 then
        PollenMeter.Bar.PerSecLabel.Text = "(+" .. NumberCommas2(math_floor_ret) .. "/sec)";
    else
        PollenMeter.Bar.PerSecLabel.Text = "";
    end;

    PollenMeter.Bar.TextLabel.Text = v19;
    PollenMeter.Bar.FillBar.Size = UDim2.new(math_clamp_ret, 0, 1, 0);
end;

Pollen:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 237
    -- upvalues: Value2 (ref), Pollen (copy)
    Value2 = Pollen.Value;
end);
setPollen(Pollen.Value);
local v21 = 0;

while true do
    if v21 > 100 and v21 % 10 == 0 then
        Value = Honey.Value;
        Value2 = Pollen.Value;
        local v22 = ClientStatCache:Get();

        if v22 then
            v13 = v22.Totals.Honey;
            v14 = v22.Totals.Pollen.All;
        end;

        u1.Update("Honey", Value, v13);
        u1.Update("Pollen", Value2, v14);
    end;

    v21 = v21 + 1;

    if Value then
        setHoney(Value);
        Value = nil;
    end;

    if Value2 then
        setPollen(Value2);
        Value2 = nil;
    end;

    task.wait(0.03333333333333333);
end;