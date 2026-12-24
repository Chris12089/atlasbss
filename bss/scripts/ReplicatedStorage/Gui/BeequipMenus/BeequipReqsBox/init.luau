-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local script_BeequipReqProtoRow = script.BeequipReqProtoRow;
script_BeequipReqProtoRow.StatRow.BackgroundTransparency = 1;
local u2 = script_BeequipReqProtoRow:Clone();
require(game.ReplicatedStorage.ScreenInfo);
local script_OnlyFor = script.OnlyFor;
local u3 = script_OnlyFor:Clone();
Color3.fromRGB(197, 255, 202);
Color3.fromRGB(45, 80, 59);
Color3.fromRGB(255, 211, 211);
Color3.fromRGB(80, 19, 19);
Color3.fromRGB(255, 236, 137);
Color3.fromRGB(126, 116, 69);

function u1.new(p4, p5) -- Line: 56
    -- upvalues: u1 (copy)
    local v6 = {
        File = nil,
        Gui = nil,
        Unscaled = p5
    };
    setmetatable(v6, u1);
    v6:SetBeequipFile(p4);

    return v6;
end;

function u1.SetBeequipFile(p7, p8) -- Line: 72
    if p7.File == p8 then
        return;
    end;

    p7.File = p8;
    p7:UpdateGui();
end;

function u1.FetchGui(p9) -- Line: 79
    if p9.Gui then
        return p9.Gui;
    end;

    return p9:UpdateGui();
end;

function u1.GetProtos(p10) -- Line: 88
    -- upvalues: script_BeequipReqProtoRow (copy), u3 (copy), u2 (copy), script_OnlyFor (copy)
    if p10.Unscaled then
        return script_BeequipReqProtoRow.StatRow, u3;
    end;

    return u2.StatRow, script_OnlyFor;
end;

function u1.GetRowDimensions(p11) -- Line: 96
    local Protos = p11:GetProtos();
    local Offset = Protos.Size.Y.Offset;

    return Protos.Size.X.Offset, Offset, Protos.Size.X.Offset, Offset * 0.5, Protos.Position.X.Offset, Offset * 0.1;
end;

function u1.CreateTypesRow(p12) -- Line: 111
    local File = p12.File;

    if not File then
        return nil;
    end;

    local EligableBeeTypes = File:GetEligableBeeTypes();

    if not EligableBeeTypes or #EligableBeeTypes <= 0 then
        return nil;
    end;

    local v13 = #EligableBeeTypes * 32.592592592592595 - 5.9259259259259265;
    local Frame = Instance.new("Frame");
    Frame.Name = "EligableBeeRow";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 1;
    local v14 = Frame:Clone();
    Frame.Size = UDim2.new(0, v13, 0, 26.666666666666668);
    local BeeFaceGui = require(game.ReplicatedStorage.Gui.BeeFaceGui);

    for i, v in ipairs(EligableBeeTypes) do
        local Face = BeeFaceGui.GetFace(v, 26.666666666666668);
        Face.Position = UDim2.new(0, (i - 1) * 32.592592592592595, 0, 0);
        Face.Parent = Frame;
    end;

    local _, v15 = p12:GetProtos();
    local v16 = v15:Clone();
    v14.Size = UDim2.new(0, v16.Size.X.Offset + v13, 0, 26.666666666666668);
    v16.Position = UDim2.new(0, 0, 0, 0);
    v16.Parent = v14;
    Frame.Position = UDim2.new(0, v16.Size.X.Offset, 0, 0);
    Frame.Parent = v14;
    local BoolValue = Instance.new("BoolValue");
    BoolValue.Name = "MenuCenterX";
    BoolValue.Value = true;
    BoolValue.Parent = v14;

    return v14;
end;

function u1.UpdateGui(p17) -- Line: 168
    -- upvalues: script_BeequipReqProtoRow (copy)
    if not p17.File then
        p17.Gui = nil;

        return nil;
    end;

    local File = p17.File;
    local Requirements = File:GetTypeDef().Requirements;

    if not Requirements then
        p17.Gui = nil;

        return nil;
    end;

    local _, _ = File:GenerateModifiers();
    local RowDimensions, v18, _, v19, v20, v21 = p17:GetRowDimensions();
    local Protos, _ = p17:GetProtos();
    local v22 = {};

    if Requirements.Rarities then
        local Rarities = Requirements.Rarities;

        if #Rarities == 1 then
            table.insert(v22, "Bee must be " .. Rarities[1]);
        elseif #Rarities == 2 then
            table.insert(v22, "Bee must be " .. Rarities[1] .. " or " .. Rarities[2]);
        else
            local v23 = "Bee Must be ";

            for i = 1, #Rarities - 1 do
                v23 = v23 .. Rarities[i] .. ", ";
                local _ = i;
            end;

            table.insert(v22, v23 .. "or " .. Rarities[#Rarities]);
        end;
    end;

    if Requirements.Gifted then
        table.insert(v22, "Bee must be Gifted");
    end;

    local v24 = Requirements.Mutation or Requirements.MutationGroup;

    if v24 then
        local v25 = typeof(v24);

        if v25 == "boolean" then
            table.insert(v22, "Bee must have a Mutation");
        elseif v25 == "string" then
            local string_sub_ret = string.sub(v24, 1, 1);
            local v26 = ({
                A = true,
                E = true,
                I = true,
                O = true
            })[string.upper(string_sub_ret)] and "an " or "a ";
            table.insert(v22, "Bee must have " .. v26 .. v24 .. " Mutation");
        end;
    end;

    if Requirements.AbilityTags then
        for _, v in ipairs(Requirements.AbilityTags) do
            table.insert(v22, "Bee must know \"" .. v .. "\" ability");
        end;
    end;

    local v27 = {};
    local v28 = p17:CreateTypesRow();
    local v29;

    if v28 then
        v28.Position = UDim2.new(0, v20, 0, v19);
        v29 = v19 + (v28.Size.Y.Offset + v21 + v19);
        table.insert(v27, v28);
    else
        v29 = v19;
    end;

    if #v22 > 0 then
        for _, v in ipairs(v22) do
            local v30 = Protos:Clone();
            local v31 = "• " .. v;
            v30.TextLabel.Text = v31;
            v30.Position = UDim2.new(0, v20, 0, v29);
            local v32 = string.len(v31) / 48;
            local v33 = math.ceil(v32) * v18;

            if v33 > 1 then
                v30.Size = UDim2.new(0, RowDimensions, 0, v33);
            end;

            v29 = v29 + (v33 + v21);
            table.insert(v27, v30);
        end;

        v29 = v29 - v21 + v19;
    end;

    if #v27 <= 0 then
        p17.Gui = nil;

        return nil;
    end;

    local v34 = script_BeequipReqProtoRow:Clone();
    v34:FindFirstChild("StatRow"):Destroy();
    v34.Size = UDim2.new(0, script_BeequipReqProtoRow.Size.X.Offset, 0, v29);
    local v35 = v34:Clone();
    v35.Size = UDim2.new(1, -3 * v20, 1, -3 * v19);
    v35.AnchorPoint = Vector2.new(0.5, 0.5);
    v35.Position = UDim2.new(0.5, 0, 0.5, 0);
    v35.BackgroundTransparency = 1;
    v35.BackgroundColor3 = Protos.BackgroundColor3;
    v35.Parent = v34;

    for _, v in ipairs(v27) do
        v.Parent = v34;
    end;

    p17.Gui = v34;

    return v34;
end;

return u1;