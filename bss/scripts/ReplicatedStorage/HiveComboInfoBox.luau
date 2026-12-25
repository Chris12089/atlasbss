-- Decompiled with Potassium's decompiler.

local u1 = {};
local TextService = game:GetService("TextService");
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local HiveComboText = require(game.ReplicatedStorage.HiveComboText);
local Color3_fromRGB_ret = Color3.fromRGB(210, 230, 243);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 165, 173);
local Color3_fromRGB_ret3 = Color3.fromRGB(52, 62, 72);
local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(190, 190, 190);
local SourceSansBold = Enum.Font.SourceSansBold;

local function measure(p2, p3, p4) -- Line: 100
    -- upvalues: TextService (copy), SourceSansBold (copy)
    return TextService:GetTextSize(p2, p3, SourceSansBold, Vector2.new(p4, 100000));
end;

function u1.GetColor(p5) -- Line: 105
    -- upvalues: Color3_fromRGB_ret4 (copy)
    return (p5 and p5.Color or Color3_fromRGB_ret4):Lerp(Color3.new(1, 1, 1), 0.3);
end;

function u1.ColorWord(p6, p7, p8, p9) -- Line: 114
    local string_find_ret, v10 = string.find(p6, p7, 1, true);

    if not string_find_ret then
        return nil;
    end;

    local function plain(p11) -- Line: 124
        return string.gsub(p11, "[&<>\"\']", {
            ["&"] = "&amp;",
            ["<"] = "&lt;",
            [">"] = "&gt;",
            ["\""] = "&quot;",
            ["\'"] = "&apos;"
        });
    end;

    local v12 = "<font color=\"#" .. p8:ToHex() .. "\">" .. string.gsub(p7, "[&<>\"\']", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;",
        ["\""] = "&quot;",
        ["\'"] = "&apos;"
    }) .. "</font>";

    if p9 then
        v12 = "<stroke color=\"#" .. p9:ToHex() .. "\" thickness=\"1\">" .. v12 .. "</stroke>";
    end;

    local string_sub_ret = string.sub(p6, 1, string_find_ret - 1);
    local string_gsub_ret = string.gsub(string_sub_ret, "[&<>\"\']", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;",
        ["\""] = "&quot;",
        ["\'"] = "&apos;"
    });
    local string_sub_ret2 = string.sub(p6, v10 + 1);

    return string_gsub_ret .. v12 .. string.gsub(string_sub_ret2, "[&<>\"\']", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;",
        ["\""] = "&quot;",
        ["\'"] = "&apos;"
    });
end;

function u1.Make(p13, p14) -- Line: 139
    -- upvalues: ScreenInfo (copy), Translate (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret5 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u1 (copy), HiveComboText (copy), TextService (copy), SourceSansBold (copy)
    local v15 = p14 or {};
    local u16 = ScreenInfo.GetTileScale() * (v15.Scale or 1);

    local function px(p17) -- Line: 166
        -- upvalues: u16 (copy)
        local math_floor_ret = math.floor(p17 * u16 + 0.5);

        return math.max(1, math_floor_ret);
    end;

    local function textPx(p18) -- Line: 170
        -- upvalues: u16 (copy)
        local math_floor_ret = math.floor(p18 * u16 + 0.5);

        return math.max(9, math_floor_ret);
    end;

    local math_floor_ret = math.floor(7 * u16 + 0.5);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_floor_ret2 = math.floor(4 * u16 + 0.5);
    local math_max_ret2 = math.max(1, math_floor_ret2);
    local math_floor_ret3 = math.floor(8 * u16 + 0.5);
    local math_max_ret3 = math.max(1, math_floor_ret3);
    local math_floor_ret4 = math.floor(3 * u16 + 0.5);
    local math_max_ret4 = math.max(1, math_floor_ret4);
    local u19 = {};

    if v15.Undiscovered or not p13 then
        local v20 = {
            BarTransparency = 0,
            Text = Translate("(Undiscovered)")
        };
        local math_floor_ret5 = math.floor(20 * u16 + 0.5);
        v20.Size = math.max(9, math_floor_ret5);
        v20.Bar = Color3_fromRGB_ret3;
        v20.Color = Color3_fromRGB_ret5;
        v20.Outline = Color3_new_ret;
        table.insert(u19, v20);
    else
        local u21;

        if type(v15.Shaded) == "number" then
            u21 = math.clamp(v15.Shaded, 0, 1) or nil;
        else
            u21 = nil;
        end;

        local u22 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, 0.5);

        local function faded(p23, p24) -- Line: 187
            -- upvalues: u21 (copy)
            if u21 then
                return p23:Lerp(p24, u21);
            end;

            return p23;
        end;

        local v25 = {
            BarTransparency = 0,
            Text = type(v15.Name) == "string" and v15.Name or Translate(p13.DisplayName or p13.Name)
        };
        local math_floor_ret5 = math.floor(20 * u16 + 0.5);
        v25.Size = math.max(9, math_floor_ret5);
        v25.Bar = Color3_fromRGB_ret3;
        local Color = u1.GetColor(p13);
        local v26 = Color3_fromRGB_ret3;

        if u21 then
            Color = Color:Lerp(v26, u21);
        end;

        v25.Color = Color;
        v25.Outline = Color3_new_ret;
        table.insert(u19, v25);

        if u21 then
            local LineColors, v27 = HiveComboText.GetLineColors({
                Kind = "Level"
            });
            local v28 = {
                BarTransparency = 0.5,
                Text = Translate("(Undiscovered)")
            };
            local math_floor_ret6 = math.floor(17 * u16 + 0.5);
            v28.Size = math.max(9, math_floor_ret6);
            v28.Bar = Color3_fromRGB_ret2;
            v28.Color = LineColors;
            v28.Outline = v27;
            table.insert(u19, v28);
        end;

        local u29;

        if type(v15.Mutation) == "table" and type(v15.Mutation.Text) == "string" then
            u29 = v15.Mutation or nil;
        else
            u29 = nil;
        end;

        local function addMutationRow() -- Line: 209
            -- upvalues: u29 (ref), HiveComboText (ref), u22 (copy), u21 (copy), u1 (ref), u19 (copy), u16 (copy), Color3_fromRGB_ret2 (ref)
            if not u29 then
                return;
            end;

            local LineColors, v30 = HiveComboText.GetLineColors({
                Kind = "Level"
            });
            local v31;

            if typeof(u29.Color) == "Color3" then
                LineColors = u29.Color;
                v31 = true;
            else
                v31 = false;
            end;

            local v32;

            if type(u29.Word) == "string" and typeof(u29.WordColor) == "Color3" then
                local v33;

                if typeof(u29.WordOutline) == "Color3" then
                    local WordOutline = u29.WordOutline;
                    local v34 = u22;

                    if u21 then
                        WordOutline = WordOutline:Lerp(v34, u21);
                    end;

                    v33 = WordOutline or nil;
                else
                    v33 = nil;
                end;

                local ColorWord = u1.ColorWord;
                local Text = u29.Text;
                local Word = u29.Word;
                local WordColor = u29.WordColor;
                local v35 = u22;

                if u21 then
                    WordColor = WordColor:Lerp(v35, u21);
                end;

                v32 = ColorWord(Text, Word, WordColor, v33);
            else
                v32 = nil;
            end;

            local v36 = {
                BarTransparency = 0.5,
                Text = u29.Text,
                Rich = v32
            };
            local math_floor_ret6 = math.floor(17 * u16 + 0.5);
            v36.Size = math.max(9, math_floor_ret6);
            v36.Bar = Color3_fromRGB_ret2;
            local v37 = u22;

            if u21 then
                LineColors = LineColors:Lerp(v37, u21);
            end;

            v36.Color = LineColors;
            local v38 = u22;

            if u21 then
                v30 = v30:Lerp(v38, u21);
            end;

            v36.Outline = v30;
            v36.NoOutline = v31;
            table.insert(u19, v36);
            u29 = nil;
        end;

        for _, v in ipairs(HiveComboText.GetLines(p13, v15.Locked == true)) do
            if v.Kind ~= "Level" and v.Kind ~= "Locked" then
                addMutationRow();
            end;

            local LineColors, v39 = HiveComboText.GetLineColors(v);
            local v40 = {
                BarTransparency = 0.5,
                Text = Translate(v.Text)
            };
            local math_floor_ret6 = math.floor(17 * u16 + 0.5);
            v40.Size = math.max(9, math_floor_ret6);
            v40.Bar = Color3_fromRGB_ret2;

            if u21 then
                LineColors = LineColors:Lerp(u22, u21);
            end;

            v40.Color = LineColors;

            if u21 then
                v39 = v39:Lerp(u22, u21);
            end;

            v40.Outline = v39;
            table.insert(u19, v40);
        end;

        addMutationRow();
    end;

    local v41 = 0;

    for _, v in ipairs(u19) do
        local X = TextService:GetTextSize(v.Text, v.Size, SourceSansBold, Vector2.new(100000, 100000)).X;
        v41 = math.max(v41, X);
    end;

    local v42 = math.ceil(v41) + 2 + (math_max_ret + math_max_ret3) * 2;
    local math_floor_ret5 = math.floor(170 * u16 + 0.5);
    local math_max_ret5 = math.max(1, math_floor_ret5);
    local math_floor_ret6 = math.floor(290 * u16 + 0.5);
    local math_max_ret6 = math.max(1, math_floor_ret6);
    local math_clamp_ret = math.clamp(v42, math_max_ret5, math_max_ret6);
    local v43 = math_clamp_ret + math_clamp_ret % 2;
    local v44 = v43 - (math_max_ret + math_max_ret3) * 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "HiveComboBox";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BorderSizePixel = 0;
    local UICorner = Instance.new("UICorner");
    local UDim_new = UDim.new;
    local math_floor_ret7 = math.floor(5 * u16 + 0.5);
    UICorner.CornerRadius = UDim_new(0, (math.max(1, math_floor_ret7)));
    UICorner.Parent = Frame;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "Scale";
    UIScale.Parent = Frame;
    local v45 = math_max_ret;

    for i, v in ipairs(u19) do
        local Y = TextService:GetTextSize(v.Text, v.Size, SourceSansBold, Vector2.new(v44 - 2, 100000)).Y;
        local v46 = Y + math_max_ret4 * 2;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = i == 1 and "Name" or "Line" .. i - 1;
        Frame2.BackgroundColor3 = v.Bar;
        Frame2.BackgroundTransparency = v.BarTransparency;
        Frame2.BorderSizePixel = 0;
        Frame2.Position = UDim2.new(0, math_max_ret, 0, v45);
        Frame2.Size = UDim2.new(1, -math_max_ret * 2, 0, v46);
        Frame2.Parent = Frame;
        local UICorner2 = Instance.new("UICorner");
        local UDim_new2 = UDim.new;
        local math_floor_ret8 = math.floor(4 * u16 + 0.5);
        UICorner2.CornerRadius = UDim_new2(0, (math.max(1, math_floor_ret8)));
        UICorner2.Parent = Frame2;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Text";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.AutoLocalize = false;
        local math_ceil_ret = math.ceil(v.Size * 1);
        TextLabel.Position = UDim2.new(0, math_max_ret3, 0, math_max_ret4 - math_ceil_ret);
        TextLabel.Size = UDim2.new(1, -math_max_ret3 * 2, 0, Y + math_ceil_ret * 2);
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.Font = SourceSansBold;
        TextLabel.TextSize = v.Size;
        TextLabel.TextWrapped = true;
        TextLabel.Text = v.Text;

        if v.Rich then
            TextLabel.RichText = true;
            TextLabel.Text = v.Rich;
        end;

        TextLabel.TextColor3 = v.Color;
        TextLabel.TextStrokeColor3 = v.Outline;
        TextLabel.TextStrokeTransparency = v.NoOutline and 1 or 0;
        TextLabel.Parent = Frame2;
        v45 = v45 + v46 + math_max_ret2;
    end;

    local v47 = v45 - math_max_ret2 + math_max_ret;
    local v48 = v47 + v47 % 2;
    Frame.Size = UDim2.new(0, v43, 0, v48);

    return {
        Obj = Frame,
        Width = v43,
        Height = v48
    };
end;

return u1;