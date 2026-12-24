-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local script_BeequipStatsBoxProto = script.BeequipStatsBoxProto;
local u2 = script_BeequipStatsBoxProto:Clone();
local StatRow = u2.StatRow;
local StatRow2 = script_BeequipStatsBoxProto.StatRow;
StatRow2.BackgroundTransparency = 0;
local _ = StatRow2.Size.X.Offset;
local _ = StatRow2.Position.X.Offset;
local _ = StatRow2.Size.X.Offset;
local _ = StatRow2.Size.Y.Offset;
local _ = StatRow2.Position.Y.Offset * 0.5;
local Color3_fromRGB_ret = Color3.fromRGB(197, 255, 202);
local Color3_fromRGB_ret2 = Color3.fromRGB(45, 80, 59);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 211, 211);
local Color3_fromRGB_ret4 = Color3.fromRGB(80, 19, 19);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 236, 137);
local Color3_fromRGB_ret6 = Color3.fromRGB(126, 116, 69);

function u1.new(p3, p4) -- Line: 55
    -- upvalues: u1 (copy)
    local v5 = {
        File = nil,
        Gui = nil,
        Unscaled = p4
    };
    setmetatable(v5, u1);
    v5:SetBeequipFile(p3);

    return v5;
end;

function u1.GetProtoGui(p6) -- Line: 73
    -- upvalues: u2 (copy), script_BeequipStatsBoxProto (copy)
    if p6.Unscaled then
        return u2;
    end;

    return script_BeequipStatsBoxProto;
end;

function u1.GetProtoRow(p7) -- Line: 82
    -- upvalues: StatRow (copy), StatRow2 (copy)
    if p7.Unscaled then
        return StatRow;
    end;

    return StatRow2;
end;

function u1.SetBeequipFile(p8, p9) -- Line: 91
    if p8.File == p9 then
        return;
    end;

    p8.File = p9;
    p8:UpdateGui();
end;

function u1.GetRowDimensions(p10) -- Line: 98
    local ProtoRow = p10:GetProtoRow();
    ProtoRow.BackgroundTransparency = 0;
    local Offset = ProtoRow.Position.Y.Offset;

    return ProtoRow.Size.X.Offset, Offset, ProtoRow.Position.X.Offset, ProtoRow.Size.X.Offset, ProtoRow.Size.Y.Offset, Offset * 0.5;
end;

function u1.FetchGui(p11, p12) -- Line: 113
    if p11.Gui then
        return p11.Gui, p11.AbilityRows;
    end;

    return p11:UpdateGui(p12);
end;

function u1.UpdateGui(p13, p14) -- Line: 121
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), script_BeequipStatsBoxProto (copy), StatRow2 (copy)
    if not p13.File then
        p13.Gui = nil;
        p13.AbilityRows = nil;

        return nil;
    end;

    local File = p13.File;
    File:GetTypeDef();
    local v15, v16, v17 = File:GenerateModifiers();
    local _, v18, v19, v20, v21, v22 = p13:GetRowDimensions();
    local BeeStatMods = require(game.ReplicatedStorage.BeeStats.BeeStatMods);
    local v23 = v18;
    local v24 = {};

    for _, v in ipairs(v15) do
        local Type = BeeStatMods.GetType(v.Stat);

        if Type then
            local v25 = p13:GetProtoRow():Clone();
            v25.Name = v.Stat .. " Row";
            local v26, v27 = Type.Desc(v);
            v25.TextLabel.Text = v26;

            if v27 then
                v25.TextLabel.TextColor3 = Color3_fromRGB_ret;
                v25.TextLabel.TextStrokeColor3 = Color3_fromRGB_ret2;
            else
                v25.TextLabel.TextColor3 = Color3_fromRGB_ret3;
                v25.TextLabel.TextStrokeColor3 = Color3_fromRGB_ret4;
            end;

            v25.Position = UDim2.new(0, v19, 0, v18);
            local v28 = string.len(v26) / 27;
            local v29 = math.ceil(v28) * v21;

            if v29 > 1 then
                v25.Size = UDim2.new(0, v20, 0, v29);
            end;

            v18 = v18 + (v29 + v22);
            table.insert(v24, v25);
        else
            warn("there is no BeequipStatMod for " .. tostring(v.Stat));
        end;
    end;

    local v30;

    if v17 and #v17 > 0 then
        v30 = {};

        for _, v in ipairs(v17) do
            local v31 = v[1];
            local v32 = v[2];
            local v33 = p13:GetProtoRow():Clone();
            v33.Name = "Ability " .. v31 .. " Row";
            local v34 = "+Ability: " .. v31;

            if v32 then
                v34 = v34 .. " (from Wax)";
            end;

            v33.TextLabel.Text = v34;
            v30[v31] = v33;
            v33.TextLabel.TextColor3 = Color3_fromRGB_ret;
            v33.TextLabel.TextStrokeColor3 = Color3_fromRGB_ret2;
            v33.ButtonOverlay.Visible = true;
            v33.Position = UDim2.new(0, v19, 0, v18);
            local v35 = string.len(v34) / 25;
            local v36 = math.ceil(v35) * v21;

            if v36 > 1 then
                v33.Size = UDim2.new(0, v20, 0, v36);
            end;

            v18 = v18 + (v36 + v22);
            table.insert(v24, v33);
        end;
    else
        v30 = nil;
    end;

    if v16 then
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);

        for _, v in ipairs(v16) do
            local v37 = p13:GetProtoRow():Clone();
            v37.Name = v.Type .. " Row";
            local v38, v39 = StatModifiers.Description(v);
            local v40 = "[Hive Bonus] " .. v38;

            if v.FromUpgrade and v.FromUpgrade > 0 then
                local _ = v.Value;
                local _ = v.FromUpgrade;
                local _ = v.Op == "Add";
            end;

            v37.TextLabel.Text = v40;
            v37.TextLabel.TextSize = v37.TextLabel.TextSize * 0.85;

            if v39 then
                v37.TextLabel.TextColor3 = Color3_fromRGB_ret3;
                v37.TextLabel.TextStrokeColor3 = Color3_fromRGB_ret4;
            else
                v37.TextLabel.TextColor3 = Color3_fromRGB_ret5;
                v37.TextLabel.TextStrokeColor3 = Color3_fromRGB_ret6;
            end;

            v37.Position = UDim2.new(0, v19, 0, v18);
            local v41 = string.len(v40) / 32;
            local v42 = math.ceil(v41) * v21;

            if v42 > 1 then
                v37.Size = UDim2.new(0, v20, 0, v42);
            end;

            v18 = v18 + (v42 + v22);
            table.insert(v24, v37);
        end;
    end;

    local v43 = p13:GetProtoGui():Clone();
    v43:FindFirstChild("StatRow"):Destroy();
    v43.Size = UDim2.new(0, script_BeequipStatsBoxProto.Size.X.Offset, 0, v18 - v22 + v23);
    local v44 = v43:Clone();
    v44.Size = UDim2.new(1, -3 * v19, 1, -3 * v23);
    v44.AnchorPoint = Vector2.new(0.5, 0.5);
    v44.Position = UDim2.new(0.5, 0, 0.5, 0);
    v44.BackgroundTransparency = 0;
    v44.BackgroundColor3 = StatRow2.BackgroundColor3;
    v44.Parent = v43;

    for _, v in ipairs(v24) do
        v.Parent = v43;
        v.ZIndex = 2;
    end;

    p13.Gui = v43;
    p13.AbilityRows = v30;

    return v43, v30;
end;

return u1;