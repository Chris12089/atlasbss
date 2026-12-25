-- Decompiled with Potassium's decompiler.

local u1 = {};
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local Highway = Enum.Font.Highway;
local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local TileScale = ScreenInfo.GetTileScale();

local function px(p2) -- Line: 47
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local function textPx(p3) -- Line: 51
    -- upvalues: TileScale (copy)
    local math_floor_ret = math.floor(p3 * TileScale + 0.5);

    return math.max(8, math_floor_ret);
end;

local math_floor_ret = math.floor(28 * TileScale + 0.5);
local math_floor_ret2 = math.floor(30 * TileScale + 0.5);
local math_max_ret = math.max(8, math_floor_ret2);
local math_floor_ret3 = math.floor(2 * TileScale + 0.5);
local math_max_ret2 = math.max(1, math_floor_ret3);

local function newLabel(p4, p5) -- Line: 63
    -- upvalues: Highway (copy), math_max_ret (copy), Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p4;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = p5;

    return TextLabel;
end;

function u1.Make(p6, p7, p8) -- Line: 78
    -- upvalues: Highway (copy), math_max_ret (copy), Color3_fromRGB_ret (copy), math_floor_ret (copy), math_max_ret2 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "MenuTitle";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = nil;
    TextLabel.Size = UDim2.new(0, p8, 0, math_floor_ret);
    TextLabel.TextTransparency = 0.4;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.Text = p6;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Words";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = Highway;
    TextLabel2.TextSize = math_max_ret;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel2.Text = "";
    TextLabel2.AutoLocalize = false;
    TextLabel2.Parent = TextLabel;
    TextLabel2.Position = UDim2.new(0, -math_max_ret2, 0, -math_max_ret2);
    TextLabel2.Size = UDim2.new(1, 0, 1, 0);
    TextLabel2.TextColor3 = p7;
    TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.Text = p6;

    return TextLabel;
end;

function u1.AddTo(u9, u10, u11) -- Line: 101
    -- upvalues: u1 (copy), Translate (copy)
    u9.TitleRow = nil;
    u9.AddRow(function() -- Line: 111
        -- upvalues: u1 (ref), Translate (ref), u10 (copy), u11 (copy), u9 (copy)
        local v12 = u1.Make(Translate(u10), u11, u9.RowSize.X.Offset - u9.ScrollBarThickness - 2);
        u9.TitleRow = v12;

        return v12;
    end, {
        Center = true
    });
end;

return u1;