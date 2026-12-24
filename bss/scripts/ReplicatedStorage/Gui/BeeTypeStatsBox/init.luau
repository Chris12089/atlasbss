-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local u2 = require(game.ReplicatedStorage.BeeAbilityDefs)();
require(game.ReplicatedStorage.Menus);
local BeeTypeInfoBox = script:WaitForChild("BeeTypeInfoBox");
local _ = BeeTypeInfoBox.Speed;
local Gathering = BeeTypeInfoBox.Gathering;
local Vector2_new_ret = Vector2.new(308, 20);
Gathering.Size = UDim2.new(0, Vector2_new_ret.X, 0, Vector2_new_ret.Y);
local u3 = Vector2_new_ret.Y * 0.3333333333333333;
local u4 = Vector2_new_ret.Y + u3;

function v1.GetBarPad() -- Line: 29
    -- upvalues: u3 (copy)
    return u3;
end;

local AbilitiesTitle = BeeTypeInfoBox.AbilitiesTitle;
AbilitiesTitle.Size = UDim2.new(0, Vector2_new_ret.X * 0.5, 0, Vector2_new_ret.Y * 1.25);
local _ = AbilitiesTitle.Size.Y.Offset;
local _ = Gathering.TextColor3;

local function makeLabel(p5, p6, p7, p8) -- Line: 42
    -- upvalues: u3 (copy), Vector2_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Font = "Highway";
    TextLabel.TextColor3 = Color3.fromRGB(27, 42, 53);
    TextLabel.TextSize = 18;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextWrapped = true;
    TextLabel.Size = UDim2.new(p6, -u3 * (2 * (p7 or 1)), 0, Vector2_new_ret.Y * (p8 or 1));
    TextLabel.Name = p5;
    TextLabel.TextXAlignment = "Left";
    TextLabel.BackgroundColor3 = Color3.new(1, 1, 1);
    TextLabel.BackgroundTransparency = 0.5;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Text = " " .. p5 .. ":";

    return TextLabel;
end;

function v1.MakeStatsBox() -- Line: 66
    -- upvalues: Vector2_new_ret (copy), u4 (copy), u3 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Stat Box";
    Frame.BackgroundColor3 = Color3.new(0, 255, 0);
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(0, Vector2_new_ret.X, 0, u4 * 8.75 - u3);
    local u9 = 0;

    local function appendStat(p10, p11, p12) -- Line: 80
        -- upvalues: Frame (copy), u3 (ref), Vector2_new_ret (ref), u4 (ref), u9 (ref)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Font = "Highway";
        TextLabel.TextColor3 = Color3.fromRGB(27, 42, 53);
        TextLabel.TextSize = 18;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextWrapped = true;
        TextLabel.Parent = Frame;
        TextLabel.Size = UDim2.new(p11, -u3 * 2, 0, Vector2_new_ret.Y * (p12 or 1));
        TextLabel.Name = p10;
        TextLabel.Position = UDim2.new(1 - p11, u3, 0, u4 * u9);
        TextLabel.TextXAlignment = "Left";
        TextLabel.BackgroundColor3 = Color3.new(1, 1, 1);
        TextLabel.BackgroundTransparency = 0.5;
        TextLabel.BorderSizePixel = 0;
        TextLabel.Text = " " .. p10 .. ":";
        u9 = u9 + 1;
    end;

    appendStat("Rarity", 0.3333333333333333);
    appendStat("Color", 0.3333333333333333);
    appendStat("Energy", 0.3333333333333333);
    appendStat("Speed", 0.3333333333333333);
    appendStat("Attack", 0.3333333333333333);
    appendStat("Gathering", 1);
    appendStat("Honeymaking", 1);
    appendStat("GiftedHiveBonus", 1, 2);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BeeImageBG";
    Frame2.Parent = Frame;
    Frame2.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundTransparency = 0.6;
    Frame2.Size = UDim2.new(1 - (0.3333333333333333 + u3 / Vector2_new_ret.X), u3, 0, u4 * 5 - u3);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "BeeImage";
    ImageLabel.Parent = Frame2;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundColor3 = Color3.new(0, 0, 0);
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.new(0.9, 0, 1, 0);
    ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(Frame);

    return Frame;
end;

local u13 = makeLabel("name", 1, 1, 4);
u13.BackgroundColor3 = Color3.new(1, 1, 1);
u13.BackgroundTransparency = 0.5;
u13.TextXAlignment = "Center";
u13.TextSize = 15;
u13.Font = "ArialBold";
u13.RichText = true;
local v14 = makeLabel("name", 1, 1, 1);
v14.BackgroundColor3 = Color3.new(1, 1, 1);
v14.BackgroundTransparency = 0.5;
v14.TextXAlignment = "Center";
v14.TextSize = 15;
v14.Font = "ArialBold";

function v1.MakeAbilitiesBox(p15, p16) -- Line: 158
    -- upvalues: BeeTypes (copy), u2 (copy), u13 (copy), u3 (copy), Vector2_new_ret (copy)
    local Stat = BeeTypes:GetStat(p15, "Abilities");
    local v17 = BeeTypes:GetStat(p15, "PassiveAbilityDescriptions") or {};
    local v18 = 0;

    for _, v in ipairs(Stat) do
        local _ = v[2];

        if not u2[v[1]].HideInfo then
            v18 = v18 + 1;
        end;
    end;

    local _ = v18 + #v17;
    local Offset = u13.Size.Y.Offset;
    local u19 = 0;
    local u20 = {};

    local function pushRowDef(p21, p22, p23) -- Line: 200
        -- upvalues: Offset (copy), u19 (ref), u20 (copy)
        local v24 = {
            Text = p21,
            TextTrans = p22 or 0
        };

        if not p23 then
            local string_len_ret = string.len(p21);

            if string_len_ret > 175 then
                p23 = Offset + (string_len_ret - 175) / 175 * Offset + Offset * 0.2;

                if Offset * 8 < p23 then
                    p23 = Offset * 8;
                end;
            else
                p23 = Offset;
            end;
        end;

        v24.Height = p23;
        u19 = u19 + p23;
        table.insert(u20, v24);
    end;

    local Stat2 = BeeTypes:GetStat(p15, "BonusesDesc");

    if Stat2:len() > 0 then
        pushRowDef(Stat2);
    end;

    for _, v in ipairs(Stat) do
        local v25 = v[1];
        local v26 = v[2];
        local v27 = v[3];

        if v27 == nil then
            v27 = false;
        end;

        local v28 = u2[v25];

        if not v28 then
            error("no ability named " .. v25);
        end;

        if not v28.HideInfo then
            local v29 = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ ";

            if v27 then
                v29 = v29 .. "⭐ Gifted Ability: ";
            end;

            local v30 = v29 .. v25;

            if v26 > 1 then
                v30 = v30 .. " (Lvl " .. v26 .. "+)";
            end;

            pushRowDef(v30 .. " ]</font></stroke>\n" .. u2[v25].Description);
        end;
    end;

    for _, v in ipairs(v17) do
        pushRowDef(v);
    end;

    if #u20 == 0 then
        local v31 = {
            Text = "No Abilities",
            TextTrans = 0.5
        };
        local v32 = Offset * 0.75 or Offset;
        v31.Height = v32;
        u19 = u19 + v32;
        table.insert(u20, v31);
    end;

    local _ = u3 + u13.Size.Y.Offset;
    local v33 = 0 + u3 * #u20 + u19 + u3;
    local Frame = Instance.new("Frame");
    Frame.Name = "Abilities Box";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(0, Vector2_new_ret.X, 0, v33);
    Frame.Position = UDim2.new(0, 308 - Vector2_new_ret.X / 2, 0, 0);
    local Frame2 = Instance.new("Frame");
    Frame2.Parent = Frame;
    Frame2.BackgroundColor3 = p16;
    Frame2.BackgroundTransparency = 0.25;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.new(0, Vector2_new_ret.X - 2 * u3, 0, v33);
    Frame2.Position = UDim2.new(0, u3, 0, 0);
    local v34 = 0 + u3;

    for _, v in ipairs(u20) do
        local v35 = u13:Clone();
        v35.TextTransparency = v.TextTrans;
        v35.Text = v.Text;
        v35.RichText = true;
        local v36 = v34 + u3 + v.Height;
        v35.Position = UDim2.new(0, 0, 0, v34);
        v35.Size = UDim2.new(1, 0, 0, v.Height);
        v35.Parent = Frame2;
        v34 = v36;
    end;

    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(Frame);

    return Frame;
end;

return v1;